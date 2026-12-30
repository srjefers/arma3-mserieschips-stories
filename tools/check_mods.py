#!/usr/bin/env python3
"""check_mods.py - revisa los mods que Arma 3 carga en la bottle de CrossOver, antes de jugar. Solo lectura.

Los mods de C:\\m son enlaces a las carpetas que Steam mantiene al dia. Este script dice:
  - que mods actualizo Steam desde la ultima revision (y guarda el estado en work/mods_state.json);
  - si falta alguno de los de los archivos -par, si hay enlaces rotos o descargas pendientes;
  - si alguno trae una DLL (regla del proyecto: no se usan mods con DLL).
Uso: python3 tools/check_mods.py [--no-save]     Sale con 1 si hay algo que resolver antes de jugar.
La bottle se puede cambiar con ARMA_BOTTLE (por defecto "Arma 3")."""
import datetime
import json
import os
import re
import sys

PROJECT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
STATE = os.path.join(PROJECT, "work", "mods_state.json")
DRIVE = os.path.join(os.path.expanduser("~/Library/Application Support/CrossOver/Bottles"),
                     os.environ.get("ARMA_BOTTLE", "Arma 3"), "drive_c")
APPS = os.path.join(DRIVE, "Program Files (x86)", "Steam", "steamapps")
MODS = os.path.join(DRIVE, "m")


def block(text, name):
    i = text.find(f'"{name}"')
    if i < 0:
        return ""
    j = text.find("{", i)
    depth = 0
    for k in range(j, len(text)):
        depth += (text[k] == "{") - (text[k] == "}")
        if depth == 0:
            return text[j:k]
    return ""


def snapshot(folder):
    """{ruta: [tamano, mtime]} siguiendo enlaces; None si un enlace no lleva a ningun lado."""
    res = {}
    for dp, _, fs in os.walk(folder, followlinks=True):
        for f in fs:
            p = os.path.join(dp, f)
            if f == ".DS_Store":
                continue
            rel = os.path.relpath(p, folder)
            res[rel] = [os.stat(p).st_size, int(os.stat(p).st_mtime)] if os.path.exists(p) else None
    return res


def main():
    problems, now = [], {}
    pars = sorted(f for f in os.listdir(MODS) if f.startswith("p_") and f.endswith(".txt"))
    wanted = {}
    for f in pars:
        for m in re.findall(r"C:[/\\]m[/\\]([^;\s\"]+)", open(os.path.join(MODS, f), encoding="utf-8").read()):
            wanted.setdefault(m, []).append(f)
    names = sorted(set(wanted) | {n for n in os.listdir(MODS) if os.path.isdir(os.path.join(MODS, n))
                                  or os.path.islink(os.path.join(MODS, n))})
    for n in names:
        p = os.path.join(MODS, n)
        if not os.path.isdir(p):
            problems.append(f"FALTA {n} (lo piden: {', '.join(wanted.get(n, [])) or 'ninguno'})")
            continue
        now[n] = snapshot(p)
        broken = [r for r, v in now[n].items() if v is None]
        if broken:
            problems.append(f"ENLACE ROTO en {n}: {', '.join(broken[:4])}")
        if not any(r.lower().endswith((".pbo", ".ebo")) for r in now[n]):
            problems.append(f"SIN PBO en {n}")
        dll = [r for r in now[n] if r.lower().endswith(".dll")]
        if dll:
            problems.append(f"DLL en {n}: {', '.join(dll[:4])}")
    acf = open(os.path.join(APPS, "workshop", "appworkshop_107410.acf"), encoding="utf-8", errors="replace").read()
    subs, inst = (set(re.findall(r'"(\d{6,})"\s*\{', block(acf, b))) for b in ("WorkshopItemDetails", "WorkshopItemsInstalled"))
    if subs - inst or re.search(r'"NeedsDownload"\s+"1"', acf):
        problems.append(f"STEAM aun tiene descargas pendientes del Workshop ({len(subs - inst)} mods sin instalar)")
    print(f"{len(names)} mods revisados ({', '.join(pars)})")
    if os.path.exists(STATE):
        old = json.load(open(STATE, encoding="utf-8"))
        changed = [n for n in now if n in old["mods"] and now[n] != old["mods"][n]]
        print(f"Desde {old['fecha']}: " + (f"{len(changed)} con cambios" if changed else "ningun mod cambio"))
        for n in changed:
            a, b = old["mods"][n], now[n]
            print(f"  {n}: {sum(a[r] != b[r] for r in set(a) & set(b))} archivos cambiados, "
                  f"{len(set(b) - set(a))} nuevos, {len(set(a) - set(b))} quitados")
    else:
        print("Primera revision: guardo el estado para comparar la proxima vez")
    for x in problems:
        print("REVISAR:", x)
    if not problems:
        print("Todo listo para jugar")
    if "--no-save" not in sys.argv:
        os.makedirs(os.path.dirname(STATE), exist_ok=True)
        json.dump({"fecha": datetime.datetime.now().strftime("%Y-%m-%d %H:%M"), "mods": now}, open(STATE, "w", encoding="utf-8"))
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
