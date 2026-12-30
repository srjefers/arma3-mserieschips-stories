#!/bin/bash
# arma_memlog.sh — registra la memoria REAL del proceso de Arma 3 medida por macOS (no por el juego).
# Solo lectura: no toca el juego ni Steam. Pensado para correr mientras juegas.
# Uso: tools/arma_memlog.sh [segundos_entre_muestras]   (por defecto 30)
#      Espera a que Arma arranque, mide hasta que se cierra y deja un CSV en work/perf/.
# Columnas:
#   footprint_mb  = memoria del proceso según macOS (la columna "Memoria" del Monitor de Actividad)
#   peak_mb       = máximo de footprint desde que arrancó el proceso
#   graphics_mb   = parte de footprint que son texturas y búferes de la GPU (IOAccelerator); en Apple Silicon es la misma RAM
#   rss_mb        = memoria residente (ps)
#   swap_used_mb  = swap usado por todo el sistema
#   free_pct      = memoria libre del sistema según memory_pressure (bajo = presión)
#   compressed_mb = parte de la memoria del proceso que macOS tiene comprimida (top)
#   sys_compressor_mb = memoria física que ocupa el compresor de macOS, de todos los procesos (vm_stat)
# ARMA_MEMLOG_PID=<pid> mide ese proceso sin buscarlo.
set -u
EVERY="${1:-30}"
PROJECT="$(cd "$(dirname "$0")/.." && pwd)"
OUTDIR="$PROJECT/work/perf"
mkdir -p "$OUTDIR"

# Port nativo de Mac: proceso ArmA3. En CrossOver el juego es el exe de Windows dentro de Wine y se busca por su nombre en
# la línea de órdenes. Ese nombre sale también en la línea de cualquier herramienta que lea el exe (strings, grep...), así que
# solo vale un proceso con más de MIN_RSS_MB residentes; si hay varios, el mayor.
MIN_RSS_MB=800
find_pid() {
  local p r q
  if [ -n "${ARMA_MEMLOG_PID:-}" ]; then
    kill -0 "$ARMA_MEMLOG_PID" 2>/dev/null && echo "$ARMA_MEMLOG_PID"
    return
  fi
  p="$(pgrep -x ArmA3 | head -1)"
  if [ -z "$p" ]; then
    p="$(pgrep -f -i 'arma3(_x64)?\.exe' | while read -r q; do
           r="$(ps -o rss= -p "$q" 2>/dev/null | tr -d ' ')"
           [ -n "$r" ] && echo "$r $q"
         done | sort -rn | awk -v m="$MIN_RSS_MB" 'NR==1 && $1 > m*1024 {print $2}')"
  fi
  echo "$p"
}

# "916M", "12G", "1024K" de top, a MB.
to_mb() {
  awk -v v="$1" 'BEGIN {
    gsub(/[+-]$/, "", v); if (v == "") exit
    u = substr(v, length(v)); n = substr(v, 1, length(v) - 1)
    if (u == "G") n *= 1024; else if (u == "K") n /= 1024; else if (u == "B") n /= 1048576; else if (u != "M") n = v / 1048576
    printf "%.0f", n }'
}

echo "Esperando a que Arma 3 arranque (Ctrl+C para salir)..."
PID="$(find_pid)"
while [ -z "$PID" ]; do sleep 5; PID="$(find_pid)"; done
OUT="$OUTDIR/memlog_$(date +%Y%m%d_%H%M).csv"
echo "Arma 3 encontrado (pid $PID). Registro cada ${EVERY}s en: $OUT"
echo "  proceso: $(ps -o rss=,command= -p "$PID" 2>/dev/null | awk '{printf "%.0f MB residentes, ", $1/1024; $1=""; print substr($0, 2, 90)}')"
echo "hora,footprint_mb,peak_mb,graphics_mb,rss_mb,swap_used_mb,free_pct,compressed_mb,sys_compressor_mb" > "$OUT"

while kill -0 "$PID" 2>/dev/null; do
  FP="$(footprint -p "$PID" -f bytes 2>/dev/null)"
  fp=$(printf '%s\n' "$FP" | awk '/phys_footprint:/ {printf "%.0f", $2/1048576}')
  peak=$(printf '%s\n' "$FP" | awk '/phys_footprint_peak:/ {printf "%.0f", $2/1048576}')
  gfx=$(printf '%s\n' "$FP" | awk '/IOAccelerator/ && $2=="B" {s+=$1} END {printf "%.0f", s/1048576}')
  rss=$(ps -o rss= -p "$PID" 2>/dev/null | awk '{printf "%.0f", $1/1024}')
  swap=$(sysctl -n vm.swapusage | awk '{v=$6; u=substr(v,length(v)); n=substr(v,1,length(v)-1); if (u=="G") n*=1024; printf "%.0f", n}')
  free=$(memory_pressure -Q 2>/dev/null | awk -F': ' '/free percentage/ {gsub("%","",$2); print $2}')
  TOPL="$(top -l 1 -pid "$PID" -stats mem,cmprs 2>/dev/null | tail -1)"
  cmp=$(to_mb "$(printf '%s' "$TOPL" | awk '{print $2}')")
  [ -z "$fp" ] && fp=$(to_mb "$(printf '%s' "$TOPL" | awk '{print $1}')")   # footprint no pudo: la memoria que da top
  sysc=$(vm_stat | awk '/page size of/ {ps=$8} /Pages occupied by compressor/ {n=$NF; gsub("\\.","",n); printf "%.0f", n*ps/1048576}')
  echo "$(date +%H:%M:%S),${fp:-},${peak:-},${gfx:-},${rss:-},${swap:-},${free:-},${cmp:-},${sysc:-}" >> "$OUT"
  sleep "$EVERY"
done
echo "Arma 3 se cerró. Registro en: $OUT"
