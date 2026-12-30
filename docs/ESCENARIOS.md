# Escenarios configurados

Generado por `tools/vio_build.py doc` desde `tools/vio_catalog.json` y `LAUNCH_OPTIONS.txt`.

Las rutas `C:/Users/<usuario>/m/...` son la carpeta `~/m` vista desde el juego (el puerto de Mac la ve como `C:/Users/<tu usuario del Mac>`): cambia `<usuario>` por tu usuario. Plantillas en `docs/launch/`.

## Cómo lanzar el juego (líneas de Steam)

En **Steam → Arma 3 → Propiedades → General → Opciones de lanzamiento** pega **una** línea, según lo que vayas a jugar. Después de cambiarla, cierra y vuelve a abrir el juego. Para jugar sin mods, borra el texto. Las mismas líneas están en `docs/launch/LAUNCH_OPTIONS.txt`.

Las rutas usan nombres cortos (carpeta ~/m, leyenda al final): el Mac no carga bien los mods si la línea es muy larga (con 912 caracteres fallaba: sin mapas de CUP y soldados sin equipo; con 592 funcionaba). Mantener cada línea por debajo de ~600 caracteres. Las líneas 6 y 10 ("-par=") leen la lista de mods de un archivo en ~/m (copia en la carpeta par/ del proyecto): así la línea de Steam es corta y no hay límite (-par probado en el Mac el 2026-10-13). Los Creator DLC se cargan con el nombre de su carpeta: GM, vn, CSLA, WS, SPE, RF, EF. Toda línea con JSRS lleva también WS: JSRS declara el mapa Sefrou-Ramal y sin WS el juego avisa "No entry ...CfgWorlds/sefrouramal.description".

**1V) SELVA 2026 (569 caracteres)**

CUP, RHS y los mods de la antigua línea 1, más S.O.G. Prairie Fire. SOLO para "CW: Selva 2026" en Cam Lao Nam: con S.O.G. y CUP cargados, cualquier misión CW arranca con los pueblos repartidos 50:50 (error del autor).

```
-mod=vn;WS;C:/Users/<usuario>/m/@cba;C:/Users/<usuario>/m/@cupc;C:/Users/<usuario>/m/@cupm;C:/Users/<usuario>/m/@cupw;C:/Users/<usuario>/m/@cupu;C:/Users/<usuario>/m/@cupv;C:/Users/<usuario>/m/@rhsr;C:/Users/<usuario>/m/@rhsu;C:/Users/<usuario>/m/@rhsg;C:/Users/<usuario>/m/@jsrs;C:/Users/<usuario>/m/@fpv;C:/Users/<usuario>/m/@mav;C:/Users/<usuario>/m/@dro;C:/Users/<usuario>/m/@cld;C:/Users/<usuario>/m/@inv;C:/Users/<usuario>/m/@war;C:/Users/<usuario>/m/@pir;C:/Users/<usuario>/m/@wbk;C:/Users/<usuario>/m/@ser;C:/Users/<usuario>/m/@dhr;C:/Users/<usuario>/m/@pdc;C:/Users/<usuario>/m/@fal
```

**2) UKRAINE WAR (386 caracteres)**

Un jugador > Escenarios > "Ukraine war". RHS + el mapa Krayina y sus objetos, audio y sangre, más granadas SER y Blastcore. Sin CUP (no lo necesita) y sin PiR (la misión tiene su propio sistema de reaparición).

```
-mod=WS;C:/Users/<usuario>/m/@cba;C:/Users/<usuario>/m/@rhsr;C:/Users/<usuario>/m/@rhsu;C:/Users/<usuario>/m/@rhst;C:/Users/<usuario>/m/@hag;C:/Users/<usuario>/m/@kra;C:/Users/<usuario>/m/@sua;C:/Users/<usuario>/m/@arm;C:/Users/<usuario>/m/@jsrs;C:/Users/<usuario>/m/@wbk;C:/Users/<usuario>/m/@ser;C:/Users/<usuario>/m/@dhr;C:/Users/<usuario>/m/@sgr;C:/Users/<usuario>/m/@cob
```

**2b) UKRAINE WAR CON DRONES EXTRA (486 caracteres)**

Igual que la 2, más los mods de drones. La misión ya trae sus propios drones (tu cuadricóptero con granada y carga explosiva; drones suicidas, bombarderos y el Pchela de reconocimiento rusos). Con esta línea además tienes el FPV y el Mavic en el arsenal, y la IA (de los dos bandos) puede llevar mochilas FPV. Combinación sin probar: más drones y más difícil.

```
-mod=WS;C:/Users/<usuario>/m/@cba;C:/Users/<usuario>/m/@rhsr;C:/Users/<usuario>/m/@rhsu;C:/Users/<usuario>/m/@rhst;C:/Users/<usuario>/m/@hag;C:/Users/<usuario>/m/@kra;C:/Users/<usuario>/m/@sua;C:/Users/<usuario>/m/@arm;C:/Users/<usuario>/m/@jsrs;C:/Users/<usuario>/m/@fpv;C:/Users/<usuario>/m/@mav;C:/Users/<usuario>/m/@dro;C:/Users/<usuario>/m/@cld;C:/Users/<usuario>/m/@wbk;C:/Users/<usuario>/m/@ser;C:/Users/<usuario>/m/@dhr;C:/Users/<usuario>/m/@sgr;C:/Users/<usuario>/m/@cob
```

**5) ANTISTASI (438 caracteres)**

MULTIPLAYER > Host Server (LAN) > mapa > Antistasi Ultimate. Tú diriges la guerrilla. CUP y sus mapas, Isla Pera, Antistasi Ultimate, audio y sangre, más granadas SER, HLS y Blastcore. Sin RHS (Antistasi pide CUP o RHS, no los dos) y sin PiR (Antistasi no lo admite). Con los Creator DLC, usa la 9.

```
-mod=WS;C:/Users/<usuario>/m/@cba;C:/Users/<usuario>/m/@cupc;C:/Users/<usuario>/m/@cupm;C:/Users/<usuario>/m/@cupw;C:/Users/<usuario>/m/@cupu;C:/Users/<usuario>/m/@cupv;C:/Users/<usuario>/m/@got;C:/Users/<usuario>/m/@ant;C:/Users/<usuario>/m/@jsrs;C:/Users/<usuario>/m/@inv;C:/Users/<usuario>/m/@wbk;C:/Users/<usuario>/m/@ser;C:/Users/<usuario>/m/@dhr;C:/Users/<usuario>/m/@sgr;C:/Users/<usuario>/m/@hls;C:/Users/<usuario>/m/@cob
```

**6) CW CON TODO (archivo -par)**

Las misiones CW, también las de Weferlingen (Global Mobilization), con los vehículos de Western Sahara, Reaction Forces y Expeditionary Forces. CUP, RHS, JSRS, drones, inventario 3D, Wardrobe, PiR y sangre, mapa Fallujah, Blackthorn, UK y QAV (@nue), IA LAMBS, segunda arma KJW (tecla 4), inhibidor Sania, granadas SER (con su parche PiR), iluminación HLS, Blastcore y los mapas CWA (Everon, Nogova, Kolgujev, Malden 1985). Lista en ~/m/p_cw.txt.

```
-par=C:/Users/<usuario>/m/p_cw.txt
```

**7) CREATOR DLC (435 caracteres)**

Campañas y escenarios oficiales de los 7 Creator DLC y misiones del Workshop en sus mapas (DRO, Impasse, HWS, Desert Ocean...). Con CUP y RHS para las misiones que los usan, audio, sangre y efectos; sin PiR.

```
-mod=GM;vn;CSLA;WS;SPE;RF;EF;C:/Users/<usuario>/m/@cba;C:/Users/<usuario>/m/@cupw;C:/Users/<usuario>/m/@cupu;C:/Users/<usuario>/m/@cupv;C:/Users/<usuario>/m/@rhsr;C:/Users/<usuario>/m/@rhsu;C:/Users/<usuario>/m/@rhsg;C:/Users/<usuario>/m/@jsrs;C:/Users/<usuario>/m/@inv;C:/Users/<usuario>/m/@wbk;C:/Users/<usuario>/m/@ser;C:/Users/<usuario>/m/@dhr;C:/Users/<usuario>/m/@sgr;C:/Users/<usuario>/m/@hls;C:/Users/<usuario>/m/@cob
```

**8) VIETNAM (361 caracteres)**

S.O.G. Prairie Fire, "CW: Vietnam 1968" en Cam Lao Nam (los dos bandos), Insurgency Vietnam y DRO Cam Lao Nam. Sin CUP ni RHS (con S.O.G. cargado la misión CW fuerza pueblos 50:50 si hay CUP o RHS).

```
-mod=vn;WS;C:/Users/<usuario>/m/@cba;C:/Users/<usuario>/m/@jsrs;C:/Users/<usuario>/m/@inv;C:/Users/<usuario>/m/@war;C:/Users/<usuario>/m/@pir;C:/Users/<usuario>/m/@wbk;C:/Users/<usuario>/m/@ser;C:/Users/<usuario>/m/@dhr;C:/Users/<usuario>/m/@pdc;C:/Users/<usuario>/m/@sgr;C:/Users/<usuario>/m/@psc;C:/Users/<usuario>/m/@hls;C:/Users/<usuario>/m/@cob
```

**9) ANTISTASI CON CREATOR DLC (455 caracteres)**

Antistasi Ultimate también en Weferlingen, Cam Lao Nam, Khe Sanh, Gabreta y Sefrou-Ramal. Las facciones se eligen a mano al empezar (lista en work/vio_cdlc/solo_modes.md).

```
-mod=GM;vn;CSLA;WS;RF;EF;C:/Users/<usuario>/m/@cba;C:/Users/<usuario>/m/@cupc;C:/Users/<usuario>/m/@cupm;C:/Users/<usuario>/m/@cupw;C:/Users/<usuario>/m/@cupu;C:/Users/<usuario>/m/@cupv;C:/Users/<usuario>/m/@got;C:/Users/<usuario>/m/@ant;C:/Users/<usuario>/m/@jsrs;C:/Users/<usuario>/m/@inv;C:/Users/<usuario>/m/@wbk;C:/Users/<usuario>/m/@ser;C:/Users/<usuario>/m/@dhr;C:/Users/<usuario>/m/@sgr;C:/Users/<usuario>/m/@hls;C:/Users/<usuario>/m/@cob
```

**10) TROPICAL, TANOA V6 (archivo -par, con tope de memoria)**

Misiones CW de Tanoa. Como la 6 pero sin GM, sin los mapas de CUP, CWA ni Fallujah (no hacen falta en Tanoa y ocupan memoria). -maxMem=16383 le pide al motor no pasar de 16 GB (sin esto se da hasta el 80 % de la RAM, unos 28.6 GB en este Mac); -maxVRAM=8191 limita las texturas, aunque puede que el motor lo ignore. Por probar (2026-10-16): mide con tools/arma_memlog.sh. Lista en ~/m/p_tropical.txt. Desde el 2026-10-16 también trae Enhanced Movement Rework (saltar y trepar), WBK Immersive Animations, DUI Squad Radar (radar de tu escuadra) y Advanced Towing (remolcar vehículos). ACSTG y el ejército colombiano todavía no.

```
-par=C:/Users/<usuario>/m/p_tropical.txt -maxMem=16383 -maxVRAM=8191
```

**11) EDITOR TROPICAL (archivo -par)**

Para el Editor (Eden) con mapas tropicales (Tanoa, Isla Pera, Cam Lao Nam) y todas las facciones: CUP, RHS, S.O.G., el ejército colombiano, 3den Enhanced (herramientas del Editor), LAMBS, ACSTG (la IA no ve a través de la hierba), movimiento, animaciones, radar de escuadra, remolque, audio y efectos. No es para las misiones CW: con S.O.G. cargado, los pueblos salen 50:50. Lista en ~/m/p_eden_tropical.txt.

```
-par=C:/Users/<usuario>/m/p_eden_tropical.txt -maxMem=16383
```

**12) MISION B, COLOMBIA CONTRA EL NARCO (archivo -par, con tope de memoria)**

"CW: Colombia y EE.UU. contra la narcoinsurgencia (Tanoa)". La línea 10 más el ejército colombiano (@col) y las voces de radio en español (@esp). Solo para esta misión: @col cambia piezas internas del juego (los obuses dejan de contar como armas fijas), así que no se usa en las demás. Lista en ~/m/p_tropical_col.txt.

```
-par=C:/Users/<usuario>/m/p_tropical_col.txt -maxMem=16383 -maxVRAM=8191
```

**12b) MISION B CON ACSTG (prueba corta, archivo -par)**

Igual que la 12 más ACSTG (la IA no ve a través de la hierba). Sirve para probar ACSTG en una partida real unos 30 min. Si la IA se comporta bien, se suma a las líneas 10 y 12. Lista en ~/m/p_tropical_col_acs.txt.

```
-par=C:/Users/<usuario>/m/p_tropical_col_acs.txt -maxMem=16383 -maxVRAM=8191
```

**LEYENDA de nombres cortos (~/m/@corto apunta a la misma carpeta que ~/ArmaMods/@largo)**

| Nombre corto | Mod |
|---|---|
| `@cba` | CBA_A3 |
| `@cupc` | CUP_Terrains_Core |
| `@cupm` | CUP_Terrains_Maps |
| `@cupw` | CUP_Weapons |
| `@cupu` | CUP_Units |
| `@cupv` | CUP_Vehicles |
| `@rhsr` | RHSAFRF |
| `@rhsu` | RHSUSAF |
| `@rhsg` | RHSGREF |
| `@rhst` | RHSTERRACORE |
| `@jsrs` | JSRS_SOUNDMOD_2025 |
| `@fpv` | ArmaFPV |
| `@mav` | Mavic3_Improved |
| `@dro` | Drongos_Drone_Tweaks |
| `@cld` | CL_AI_Drone_Warfare |
| `@inv` | Inventory_Preview |
| `@war` | Wardrobe |
| `@pir` | PiR |
| `@wbk` | WBK_Simple_Blood |
| `@ser` | SER_Impacts |
| `@dhr` | Death_Hit_Reactions |
| `@pdc` | PiR_DHR_Compat |
| `@fal` | Fallujah_2 |
| `@hag` | HAG_Objects |
| `@kra` | Krayina |
| `@sua` | Squad_Ukraine |
| `@arm` | Simple_Armbands |
| `@got` | Global_Ops_Terrains |
| `@ant` | Antistasi_Ultimate |
| `@nue` | Nuevos_TRF_QAV |
| `@lmb` | LAMBS_Danger |
| `@kjw` | KJW_TwoPrimaryWeapons |
| `@san` | Sania_Volnorez_EW |
| `@sgr` | SER_Grenades |
| `@psc` | PiR_SER_Compat |
| `@hls` | HLS_Lighting |
| `@cob` | Blastcore_CoB |
| `@cwa` | CUP_Terrains_CWA |
| `@em` | Enhanced_Movement |
| `@emr` | Enhanced_Movement_Rework |
| `@wia` | WBK_Immersive_Animations |
| `@dui` | DUI_Squad_Radar |
| `@tow` | Advanced_Towing |
| `@3de` | 3den_Enhanced |
| `@acs` | ACSTG |
| `@col` | Colombian_Armed_Forces_RHS |
| `@esp` | Spanish_Voice_Overs |
| `@umb` | UMB_Colombia |
| `@tyc` | ToW_Core |
| `@thx` | ToW_Hilux2016 |
| `@tlc` | ToW_LandCruiser (Toyota's Of War: técnicas Hilux 2016 y Land Cruiser; líneas 10, 12 y 12b) |
| `GM` | Global Mobilization |
| `vn` | S.O.G. Prairie Fire |
| `CSLA` | CSLA Iron Curtain |
| `WS` | Western Sahara |
| `SPE` | Spearhead 1944 |
| `RF` | Reaction Forces |
| `EF` | Expeditionary Forces |

## Parámetros útiles del lobby (misiones CW)

Se cambian en **MULTIPLAYER → Host Server → (eliges la misión) → PARAMETERS**, en la pantalla de elegir puesto. Solo funcionan si hospedas: en "Un jugador" la misión los ignora. Los valores de la columna "Por defecto" son los de nuestras copias configuradas; cada partida nueva vuelve a ellos.

| Parámetro (como sale en el lobby) | Por defecto | Para qué sirve y cuándo cambiarlo |
|---|---|---|
| BASE: Start-up Placement | 6 KM | Distancia mínima entre las dos bases al empezar. En las misiones "frente" no decide nada mientras "VIOC: Bases cerca del frente" esté en "Si". Sin esa opción, en Malden conviene "Use Default": tu base sale en el norte y tu primer pueblo enemigo queda a 3.2 km. Bajarlo a 4 KM no acerca tu lado del frente, solo la base enemiga. |
| VIOC: Bases cerca del frente | Si: frente a 1.5-3 km | Solo en las misiones "frente" (TOWNS: 50% East, 50% West). Elige puntos de arranque en los que el primer pueblo enemigo de cada base queda a 1.5-3 km y reparte los pueblos mitad y mitad entre las dos bases. "Mas variedad" = 1.2-3.5 km, con más disposiciones posibles; "No" = sorteo original. Con una partida guardada no cambia nada hasta empezar con PERSIST en "Disabled" o "Reset". |
| BASE: Start Near towns | 2 KM | Distancia máxima entre el punto de inicio de una base y el pueblo más cercano. Más bajo = la base arranca pegada a un pueblo. En las misiones "frente" déjalo en 2 KM: con 1 KM, en Malden y Livonia no queda ninguna pareja de bases que cumpla. |
| BASE: FOB Limit | 6 | Cuántos FOB (bases avanzadas) puede construir cada bando. Un FOB cerca del frente sirve para reaparecer ahí. |
| VIOC: Estilo de bases y estructuras | Nuevo (estilo Reforger) | Cambia el aspecto de lo que construye la misión. Este (soviético/ruso): caseta de guardia como HQ, cuartel de ladrillo, garajes, radar móvil, torre de control. Oeste (OTAN): tienda de mando, Cargo HQ, red de camuflaje, radar de cúpula, torre Cargo. El FOB es una tienda médica con las puertas abiertas: entras para abrir el equipo y te curas dentro. Depósito y campamento de pueblo de sacos terreros; el campamento ya no se puede destruir. Agrega 19 fortificaciones al menú de construcción (categorías "Fortification" y "Camo"). Precios, tiempos y resistencia no cambian. "Original" = los edificios de Arma 2 de siempre. Con CUP, el depósito de munición conserva el edificio de antes, que rearma, repara y reposta gratis a 15 m. Si cambias de estilo con una partida guardada, la base vuelve con los modelos del estilo elegido, pero los FOB y las fortificaciones guardados no vuelven. |
| TOWNS: Starting Mode | según la misión | "Resistance" = todos los pueblos empiezan en manos de la guerrilla (misiones "pueblos con guerrilla"). "50% East, 50% West" = el mapa empieza repartido mitad y mitad (misiones "frente"). Los modos "Coop" ponen a los jugadores juntos en un bando. |
| TOWNS: Independent / TOWNS: Occupation | Normal | Dureza de los defensores de los pueblos (guerrilla / ocupación). |
| TOWNS: Amount | Full | Cuántos pueblos hay en juego. "Small" o "Medium" = partidas más cortas. |
| TOWNS: Vehicle Lock | Unlocked | Si puedes usar los vehículos de los pueblos. En nuestras copias están desbloqueados. |
| TOWNS: Max Time before town units despawn | 5 min | Cuánto tardan en desaparecer los defensores de un pueblo cuando te alejas. |
| TOWNS: Purchase Units | Unarmed cars only | Qué se puede comprar en el depósito de tus pueblos. "Cars, basic infantry and support trucks" = también infantería básica y camiones, útil para reforzar el frente sin volver a la base. |
| AI: Skill (all AI units) | 30% Novice | Habilidad de **toda** la IA, de los dos bandos. Déjalo en 30%: desde 40% la IA de los dos bandos deja de comprar al 1% del precio y sus escuadras quedan casi vacías. Para mejorar solo a tus aliados usa "VIOC: Habilidad de la IA de tu bando". |
| VIOC: Operaciones especiales de la IA (paracaidistas y fuerzas especiales) | Si, los dos bandos | Cada bando con IA puede lanzar, si le alcanza el dinero, una operación especial contra un pueblo enemigo del frente (o para reforzar uno propio atacado): paracaidistas desde avión o helicóptero (82.ª Aerotransportada, VDV rusos, paracaidistas de la CDF, Fallschirmjäger de 1985), un equipo de fuerzas especiales en helicóptero (Delta, MARSOC, Force Recon, operadores navales estilo SEAL, Spetsnaz del GRU, Spetsnaz naval, SSO ucranianas, Legión Internacional, saboteadores del ChDKZ; Viper y Spetsnaz en la clásica) o, de noche, una incursión a pie. Llevan supresor y, de noche, visión nocturna. Toman el pueblo, lo mantienen 15 min y se retiran. Paga el comandante IA (unos 7 000-12 000, sin bajar de 5000); si el comandante eres tú, paga el equipo IA más rico de tu bando y tu dinero no se toca. Avisos en el chat y en pantalla si el enemigo salta cerca de tus pueblos. "Solo el bando enemigo (IA)" = solo el bando sin jugadores; "No" = original. No está en Vietnam 1968. |
| VIOC: Operaciones especiales, una como maximo cada (por bando) | 20 min | Separación mínima entre operaciones de un mismo bando (10, 15, 20 o 30 min); la primera llega entre el 60 % y el 100 % de ese tiempo. Nunca hay dos a la vez por bando ni más de 16 soldados especiales vivos. |
| VIOC: Fortificaciones | Si | Cada estática de pueblo tiene su nido, orientado hacia donde dispara: sacos terreros abiertos por detrás para ametralladoras y antitanques (a veces con red de camuflaje, o dentro de un búnker pequeño), y anillos de barreras H para antiaéreos y cañones. Las defensas de base con dotación automática reciben lo mismo; las que compra la IA miran hacia afuera de su base. Verde en mapas boscosos (también Everon, Weferlingen y Cam Lao Nam) y arena en el resto. Nada tapa la línea de tiro ni atraviesa casas o rocas, y todo desaparece junto con su estática. Si la IA dirige un bando y ve venir un ataque a un pueblo suyo o a su base, paga de su dinero (sin bajar de 5000) entre 1 y 3 nidos extra con tirador, del lado del enemigo; nunca a menos de 250 m de ti ni a tu vista, y se retiran 3 min después de la calma. Los sacos no se pueden quitar con la herramienta de quitar defensas. En Vietnam 1968 solo hay nidos en la base. "No (original)" = como antes. |
| VIOC: Armamento de la IA (armas segun rol, nacion y epoca; escuadras con sus especialistas) | Variado (recomendado) | Cada soldado IA nuevo (equipos IA de los dos bandos, guerrilla y guarniciones de los pueblos, tripulaciones, artilleros y también los soldados que compras tú; nunca un jugador) recibe un arma de su ejército, su época y su función: EE.UU. M4A1, HK416, M27, M249, M240, Mk48, M110, M2010; Rusia AK-74M, AK-12, RPK, Pecheneg, SVD, T-5000; Ucrania AK-74, Fort, Bren 2, Minimi, MG3; guerrilla AKM, SKS, Mosin, FAL, PKM; en 1985 M16A2, M60, AK-74, SVD (sin miras modernas). Con su munición y el primer cargador puesto; a veces una mira de su ejército. Los antitanque y antiaéreos cambian de lanzador dentro de su tipo (los guiados como Javelin o Metis no se tocan); a veces cambian pistola y casco. Una parte conserva el arma de fábrica. No toca uniformes, chalecos, mochilas, fuerzas especiales ni escopetas; si algo no cabe, el soldado se queda con lo que traía. Además, al comprar infantería los equipos IA prefieren el médico, ametrallador, antitanque o tirador que les falta, y ya no pierden turnos eligiendo unidades que no pueden pagar (mismas unidades, niveles y precios del autor). "Original" = como antes. |
| VIOC: Taller de armas | Si | Acción "TALLER: Accesorios de armas" donde sale "MENU: Equipment" (cuartel, camión de munición, FOB o campamento) y botón "Taller de armas" abajo en el menú de equipo. Abre el Arsenal con tu soldado en 3D, solo con tus armas: eliges mira, boca, lateral y bípode entre los accesorios que vende tu tienda y que le quedan a esa arma. Arriba ves el costo y un botón "Cancelar (sin cambios)". Al salir con Esc se cobra el precio de tienda de cada accesorio nuevo (lo que ya llevabas no cuesta, y lo que tengas en la mochila se monta gratis); lo que quitas va a tu mochila si cabe y el resto de tu equipo no cambia. Si no te alcanza, se deshace todo. Mientras estás en el taller no te pueden herir. La primera vez en cada partida tarda unos segundos en cargar. El segundo fusil de KJW se cambia primero con la tecla 4. Además, la pestaña de accesorios del menú de equipo solo muestra los que le quedan a las armas de la unidad que editas, ordenados por tipo (miras, bocas, laterales, bípodes). "No" = como antes. |
| VIOC: Habilidad de la IA de tu bando (el enemigo no cambia) | Mejorada (recomendado) | Sube la detección, reacción, valor y recarga de la IA de tu bando, y un poco su puntería. El enemigo queda igual. Si tus aliados quedan demasiado fuertes, baja a "Un poco mejor"; "Igual que el enemigo" = original. |
| VIOC: La IA de tu bando nunca huye | Si (recomendado) | Las escuadras IA de tu bando no salen corriendo, igual que los defensores de los pueblos. "No" = original. |
| VIOC: Refuerzos de la IA en el frente | Si | Cuando un equipo de IA está a más de 1.5 km de su fábrica, los soldados y vehículos de tierra que compra aparecen en el punto propio seguro más cercano al líder (pueblo, campamento, FOB o estructura; sin enemigos a 400 m y sin mar de por medio). Mismo precio. Los líderes que mueren reaparecen cerca del frente. Aviones y lanchas siguen saliendo de su fábrica. Vale para los dos bandos. "No (original)" = todo sale de la base. |
| VIOC: Vehiculos QAV en las fabricas del Oeste | Si (EE.UU. u OTAN) | Solo con la carpeta @nue cargada (línea 6 o 10). Suma al menú de compra del Oeste el AMV-7 Marshall APC, MGS y MGS-UP y el AMV-7A Guardian (antiaéreo con radar) en la fábrica ligera, y el MV-35 Phantom (transporte de 20 asientos) en la aérea, al nivel de su equivalente (Stryker, M1128, MV-22). Son vehículos ficticios de 2035: en las misiones históricas (Chernarus 2009, Donbás 2015) ponlo en "No". "Si, tambien si el Oeste es Ucrania" los suma en las misiones de Ucrania. La IA no los compra. |
| VIOC: Vehiculos de Arma 3 y sus DLC | Si | OTAN al Oeste y CSAT al Este en las fábricas (Hunter, Prowler, Marshall, Slammer, Panther, Ghost Hawk, Blackfoot, Black Wasp, Blackfish... / Ifrit, Qilin, Marid, Varsuk, Angara, Kajman, Taru, Shikra, Xi'an...), al nivel y precio de su equivalente; verde en mapas boscosos y arena en el resto. "Si, y ademas AAF/LDF" suma Kuma, Mora, Gorgon, Strider, Nyx, Hellcat, Mohawk, Gryphon, Buzzard y Zamak MRL al Oeste. Con Western Sahara, Reaction Forces o Expeditionary Forces cargados (la línea 6 los carga) suma también sus vehículos. La IA no los compra. No está en las misiones de 1985 ni de Vietnam. |
| AI: Teams | 8 Slots | Cuántas escuadras de IA tiene cada bando (antes 6). Más escuadras = más tropas y vehículos en el mapa, pero menos FPS: si el juego va lento, bájalo a 6. |
| INCOME: Delay | 1 min | Cada cuánto cobran los dos bandos (antes 2 min). Más rápido = la IA compra soldados y vehículos más seguido. |
| UPGRADE: Max Time needed for upgrades | 400 s | Tope de tiempo de cada investigación (antes 600 s): el comandante (tú o la IA) llega antes a tanques, helicópteros de ataque y aviones. |
| AI: Team Size (AI) / (Player) | 12 / 12 | Soldados por escuadra de IA y máximo de soldados en tu propia escuadra. |
| AI: Commander | Enabled | La IA dirige tu bando (compra, construye, manda escuadras) si tú no eres el comandante. |
| RESPAWN: Structure Range (FOB/Town camps) | dice 1 KM | En nuestras copias un parche lo deja **sin límite**: al morir puedes reaparecer en cualquier FOB de tu bando, aunque el lobby diga 1 KM. Para los campamentos de pueblo manda "RESPAWN: Camps". |
| RESPAWN: Camps | Classic | "Classic" = solo puedes reaparecer en los campamentos del pueblo más cercano a donde moriste. "Nearby Camps" = en el campamento de cualquier pueblo tuyo, también el más cercano al frente. Deja "RESPAWN: Enemy near" como está: en "Disabled" no ofrece ningún campamento. En Malden evita los campamentos de Cancon: uno está mal puesto en la misión original, a casi 3 km de altura. |
| RESPAWN: Mobile Range (AI/Medical vehicles) | 2000 m | Distancia a la que puedes reaparecer junto a un vehículo médico o tomar el control de un soldado de IA de tu escuadra. |
| RESPAWN: Penalty | Start with last Gear | Reapareces gratis con el mismo equipo con el que moriste, incluidas las armas recogidas del suelo (la escopeta de KJW colgada a la espalda se cae con el cuerpo). "Full Gear Price" = pagas otra vez tu última compra y, si no te alcanza, sales con el equipo básico; "Disabled" = gratis con tu última compra. |
| RESPAWN: AI Members | Enabled only near units | Cuándo reaparecen los soldados de IA de tu escuadra. |
| INCOME: Starting Funds / Supply (East / West) | iguales: 15000 / S10000 (BECTI clásica: 20000 / S25000; invasiones: Este 30000 / S25000, comandante 40000) | Los dos bandos arrancan con lo mismo, salvo en las invasiones (ahí el Este, normalmente tu bando, arranca con más). Para un enemigo más difícil, sube los del Este; si te parece muy fuerte, bájalos o sube los del Oeste. |
| PERSIST: Mode / Save periode | Enabled, 10 min | La partida se guarda sola cada 10 min (una partida guardada por misión) y al volver a entrar se carga, con las bases y los pueblos donde estaban. "Disabled" = partida suelta: no carga ni guarda y no toca tu partida guardada. "Reset (1 Save for each mission)" = empieza de cero y borra la partida guardada en el primer guardado, a los 10 min; en esa primera partida no salen los vehículos iniciales. |
| WEATHER: Inital Time / Day Duration / Night Duration | 5 AM / 12 h / 1 h | Hora de inicio y cuánto duran el día y la noche (en horas reales). |
| WEATHER: Simple presets | Sunny | Clima fijo soleado, aleatorio "normal" o totalmente aleatorio. |
| VISUAL: View Distance / Terrain Grid | 3 KM / Free | Distancia de visión máxima que permite la misión y detalle del terreno. |
| Main Camo | auto | Camuflaje del equipo: desierto en Altis, Stratis y Takistán; invierno en Chernarus invierno; selva en Tanoa; estándar en el resto. Se puede forzar. |
| ADDON: CUP Support / ADDON: RHS Support | según la misión | "set as main" = esa fuente manda en unidades y vehículos. Las misiones "con RHS" ya lo traen así. |
| US / Soviet / Ukrainian / CDF / CHDKZ Side | según la misión | Qué naciones juegan y en qué bando. Cambiarlo cambia la misión entera; mejor usar otra misión del catálogo. |

### Solo en las misiones de Tanoa (V6, 2026-10-16)

Las misiones de Tanoa (A: línea 10; B: línea 12) son la versión de prueba de la V6. Cuando estén pulidas, esto se pasará a los demás mapas.
Los vehículos de pueblos y grupos salen solo con conductor y artilleros: nadie en los puestos FFV de la caja (2026-10-21).

**Valores por defecto distintos a las otras misiones:**
- AI: Teams 6, con escuadras de 10.
- TOWNS: Independent y Occupation en "Easier".
- TOWNS: Amount "Large" (44 pueblos).
- Vehicles Recycling Delay 10 min.
- RESPAWN: Camps "Nearby Camps".
- TOWNS: Purchase Units "Cars, basic infantry and support trucks".

| Parámetro (como sale en el lobby) | Por defecto | Para qué sirve y cuándo cambiarlo |
|---|---|---|
| VIOC rendimiento: Borrar vehiculos abandonados | Lejos de jugadores y fuera de bases | Borra los vehículos vacíos que nadie usa. Nunca toca el HQ, uno con un jugador a menos de 1 km, uno que tu grupo usó en los últimos 30 min ni tus camiones de apoyo. Para conservar uno, quédate cerca o marca `cursorObject setVariable ["VIOC_KEEP", true, true];` en la consola. |
| VIOC rendimiento: Tiempo de los restos de vehiculos destruidos | 3 min | Si hay un jugador a menos de 100 m, el resto se queda. |
| VIOC rendimiento: Tiempo de los cuerpos en el suelo | 5 min | Las armas tiradas duran lo mismo. |
| VIOC rendimiento: Maximo de cuerpos a la vez | 120 | Por encima del tope se retiran los cuerpos más viejos que no tengan jugadores a 300 m. |
| VIOC rendimiento: Limpiar armas tiradas en el suelo | Si | "No" = las armas no se borran nunca (original). |
| VIOC rendimiento: Aviones y helicopteros de ataque en las guarniciones | No | En el original, los pueblos grandes sacaban cazas ya en vuelo; ahora los aviones están estacionados en los aeródromos. |
| VIOC rendimiento: Un pueblo se activa con enemigos por debajo de esta altura | 20 m | Un avión que pasa no despierta pueblos. Un helicóptero que baja o la infantería los activan unos 5 s más tarde. 50 m = original. |
| VIOC rendimiento: Tope de soldados IA en el mapa | 500 | Si se pasa, las guarniciones nuevas salen más chicas (nunca menos del 40 %) y las escuadras de IA esperan para comprar. Nunca afecta a tus compras ni a tu escuadra. |
| VIOC rendimiento: Crear las guarniciones repartidas en varios frames | Si | Evita los tirones al activar un pueblo grande. |
| VIOC rendimiento: Monitor en pantalla | No | FPS, cantidad de IA, vehículos, cuerpos, armas y pueblos activos. También se enciende con `VIOC_PERF_HUD = true;` en la consola. |
| VIOC: Bases avanzadas | Si | En los pueblos tomados compras infantería y vehículos ligeros; en las bases militares, también pesados; junto a un aeródromo, también helicópteros y aviones. Lo comprado aparece allí. Abre el menú de compra a menos de 200 m del centro, de un campamento o de la plataforma del aeródromo. Con el Centro de Control, la lista muestra primero las bases avanzadas más cercanas. Nada se cobra si hay enemigos a 300 m o se pierde el sitio. |
| VIOC: Bases avanzadas: exigir esa misma fabrica viva en la base principal | Si | Para comprar blindados en una base avanzada hace falta la fábrica pesada en tu base. Lo mismo con el cuartel, la fábrica ligera y la de aviones. |
| VIOC: Bases avanzadas: recargo sobre el precio normal | 0 % | Para hacer más caro comprar en el frente (10, 25 o 50 %). |
| VIOC: Bases avanzadas: reaparecer en las mas cercanas sin enemigos | Si | El menú de reaparición suma las 6 bases avanzadas más cercanas. |
| VIOC: Tu espera al reaparecer (solo jugadores; la IA usa RESPAWN: Delay) | 7 s | Segundos que esperas en el menú de reaparición (antes 20), más unos 3 s del motor antes de que salga. Al acabar la cuenta sales en el lugar elegido. "Igual que RESPAWN: Delay" = como el original. La IA de los dos bandos sigue con RESPAWN: Delay (20 s). |
| VIOC: Aerodromos capturados | Si | Tus aviones y helicópteros, y los de la IA aliada, cargan combustible, se reparan y se rearman gratis si se paran en un aeródromo tuyo sin enemigos a 300 m. La IA vuelve sola cuando le falta combustible o munición. |
| VIOC: Aerodromos: antiaereas, antitanque y ametralladora extra | Si | Hasta 2 antiaéreos, 1 antitanque y 1 ametralladora por aeródromo, del bando dueño. |
| VIOC: Aerodromos enemigos: aviones y helicopteros estacionados | Si, y un helicóptero despega si atacas | Aviones vacíos y cerrados en los aeródromos de los bandos sin jugadores (máximo 10 en el mapa). Al capturar el aeródromo desaparecen. |
| VIOC: Pedir operaciones especiales a la IA | Si | Acción "PEDIR: Operacion especial (IA)", aunque no seas el comandante. En el mapa eliges el tipo (paracaidistas, helicóptero, Little Bird o, de noche, a pie), 4, 6 u 8 soldados y si se unen a tu grupo. Haces clic en el objetivo y lo pagas con tus fondos. "Si a mitad de precio" la abarata. **Little Bird** (2026-11-05): un MH-6 aterriza con 4 de fuerzas especiales sentados en los bancos, bajan y se va. EE. UU. y Colombia usan el MH-6; Rusia, el Ka-60 Kasatka. La IA también lo usa en sus propias operaciones. |
| VIOC: Operaciones especiales pedidas: espera minima entre un pedido y el siguiente | 2 min | Espera entre pedidos de un mismo jugador ("Sin espera" a 30 min). |
| VIOC: Operaciones especiales simultaneas | 5 | Máximo de operaciones a la vez: por bando para la IA y por jugador para tus pedidos. Ningún pueblo recibe dos operaciones del mismo bando a la vez. Para que la IA llegue a 5, baja "una como maximo cada" a 10 min; con 20 min llega a unas 2-3. "1" = como antes. |
| VIOC: Info del arma en el menu de equipo | Si | Botón "Info del arma" en el menú de equipo. Muestra para qué sirve el arma, su munición compatible (con precio si la vende tu tienda), los accesorios por ranura, los modos de fuego y cómo se usa un lanzador. |
| VIOC: Ropa de selva en mapas tropicales | Si | En Tanoa todos los bandos y los pueblos van con camuflaje de selva o verano, y la guerrilla con ropa tropical. Además, la IA no usa armas de 2035 ni de la Segunda Guerra Mundial. |
| VIOC: Solo vehiculos contemporaneos | Si | Quita de fábricas, escuadras de IA, pueblos, defensas y partidas guardadas los vehículos de la Segunda Guerra Mundial y los futuristas de 2035. En Tanoa salen 44: Marshall, Slammer, Panther, Ghost Hawk, Blackfoot, Black Wasp, Blackfish, C-47/AC-47; Qilin, Marid, Varsuk, Kajman, Shikra, Xi'an... El T-34-85 de la guerrilla pasa a ser un T-55. Se quedan los reales de RHS y CUP (UH-60, AH-64, M1, Bradley, BMP, HMMWV...). "Estricto" también quita Hunter, Prowler, Ifrit, MH-9, Orca, Tempest y el SAM/radar de Arma. "Si, pero conservar WS/RF/EF" deja los vehículos de Western Sahara, Reaction Forces y Expeditionary Forces que pasen las reglas. |
| VIOC: Transporte de la IA | Si | Las escuadras de infantería de la IA suben a un camión o blindado cuando el objetivo está lejos. Bajan cerca del objetivo o al ser atacadas, y el vehículo se queda de apoyo. Primero usan vehículos abandonados de su bando; si no hay, compran uno (máximo 6 por bando). Los vehículos con asientos libres llevan infantería. "Si, pero sin compras" = solo sus vehículos y los abandonados. Tú no puedes subir a los transportes que maneja la IA. |
| VIOC: Transporte de la IA: subir si el objetivo esta a mas de | 900 m | Distancia al objetivo desde la que la infantería sube. |
| VIOC: Transporte de la IA: bajar a esta distancia del objetivo | 500 m | Antes, la misión bajaba a los pasajeros a 850 m. |
| VIOC: Tripulacion de los vehiculos comprados | Si: como en el editor | Antes, la misión creaba tripulantes para puestos que RHS y CUP bloquean o que no existen. En un M1A2 SEP sobraban 2 o 3 soldados que se quedaban de pie fuera, y pasaba en 57 de los 621 vehículos que se venden. Ahora cada vehículo trae su tripulación real (un M1: conductor, artillero, jefe y cargador). Si alguno no logra subir, se borra a los 3 s y se te devuelve su costo. "Turrets" ya no llena los asientos de pasajero: para eso compra infantería. |
| VIOC: Pedir dron de reconocimiento (UAV) | Si | Acción "PEDIR: Dron de reconocimiento (UAV)": marcas una zona en el mapa y llega un dron que da vueltas sobre ella (EE.UU.: MQ-9 Reaper sin armas a ~1500 m; Rusia: Pchela-1T a ~500 m). Si no tienes terminal de UAV, te dan una conectada al dron; "VER CAMARA DEL DRON" te pasa a su cámara (N = térmica). Uno por jugador y 3 por bando. Si lo derriban, no se devuelve el dinero. |
| VIOC: Dron: precio / duracion / espera entre drones | 2500 / 20 min / 5 min | Se ajustan en el lobby. La espera empieza cuando el dron anterior se retira. |
| VIOC: Dron: marcar en tu mapa los enemigos que detecta | Si | Cada 15 s, los enemigos que ve el dron (a menos de 1.5 km del centro) aparecen como marcadores solo para ti. |
| VIOC: Escuadras aereas de la IA por bando | 2 | Cuántas escuadras de IA de cada bando, aliado y enemigo, usan helicópteros y aviones. El original era el 5 % de las escuadras: 1 con 6. Siempre quedan al menos 2 escuadras de tierra. Necesitan la fábrica de aviones y sus mejoras. |
| VIOC: Ir con los paracaidistas o en el helicóptero | Solo en mis pedidos | En el panel de PEDIR, "Ir con ellos (yo tambien)", con tipo Paracaidistas, Helicóptero o Little Bird (en el Little Bird van 3 de la IA y tú, y pagas 3 soldados; 2026-11-08). En helicóptero vas con tu propio equipo y bajas con ellos al aterrizar; el helicóptero espera hasta 10 s a que bajes (2026-11-04). Con paracaidistas viajas en el avión con un equipo como el de ellos y un paracaídas dirigible, y saltas con el equipo. Los paracaidistas que pides caen en el punto que marcaste (o en la tierra más cercana, a menos de 300 m): el avión pasa recto sobre él y cada uno se dirige a su sitio en fila (2026-11-04). Si no lo abres (ESPACIO o rueda: Abrir paracaídas), se abre solo a 160 m. Tu equipo anterior vuelve con "Recuperar mi equipo anterior" en la base, un FOB, un camión de munición o un pueblo tuyo. Con las otras opciones también puedes unirte a los saltos de la IA ("UNIRSE AL SALTO", 60 s): estando a 500 m de su base de salida, o desde cualquier parte. Las inserciones en helicóptero y Little Bird (tuyas y de la IA) llevan un helicóptero de ataque de escolta (AH-64D; Rusia Ka-52 o Mi-24; Colombia Arpía IV) que da vueltas sobre la zona hasta 2,5 min después del aterrizaje (sale siempre, aunque tu bando no tenga desbloqueado el helicóptero de ataque; no cuesta más); parámetro "VIOC: Operaciones especiales: escolta" (2026-11-12). |
| VIOC: Pueblos en juego (lista curada) | Solo islas con puente (24) | En Tanoa quedan 24 pueblos: la capital, las ciudades grandes, los aeródromos, los puertos y los sitios militares e industriales de la isla principal y de la isla sureste (unida por un puente). "Todas las islas" deja 27. "No" usa TOWNS: Amount como antes. Cambiarla invalida la partida guardada. |
| VIOC: Bloqueos de la IA enemiga en sus pueblos del frente | 2 por pueblo | En las entradas de los pueblos enemigos del frente (primero los que te quitó, también aeródromos y sitios militares), 3 min después de tomarlos y nunca contigo a menos de 600 m: barreras en las banquinas, neumáticos y un coche ardiendo que cierra un carril. El otro carril queda libre para que la IA no se atasque, y si un vehículo de la IA se queda parado junto al coche 40 s, el coche se quita. Hasta 8 pueblos a la vez; se quitan al perder el pueblo. Aviso cuando bloquea un pueblo que te quitó (2026-11-04). |
| VIOC: Campamentos avanzados de la IA enemiga / escuadra cada | 2 por bando / 8 min | Un camión con tiendas, red y fogata fuera de los caminos, a 400–900 m de un pueblo enemigo del frente y lejos de lo tuyo. Saca una escuadra de 6 soldados de infantería que ataca tu pueblo más cercano, con un tope de 12 vivos por campamento. Queda destruido cuando un soldado de tu bando llega a pie a 30 m o se destruye el camión; entonces el camión queda libre. No cuesta dinero al enemigo (2026-11-04). |
| VIOC: Rastreadores enemigos | 1 equipo por jugador | Como en S.O.G.: si pasas 3 min a menos de 1,5 km de un pueblo enemigo, a veces sale un equipo de 5 que sigue tu rastro (va por donde pasaste hace 2,5 min) y, cuando está a 250 m o te ve, va a por ti. Te pierde si te alejas 2,5 km, subes a una aeronave o tu rastro cruza el agua. Después de cada equipo hay 10 min de espera (2026-11-04). |
| VIOC: Drones aliados en el mapa | Mapa e icono en pantalla | Los drones de tu bando o de un bando amigo (de la IA, FPV o pedidos) aparecen en el mapa y el GPS como "Dron aliado" y llevan un icono en pantalla hasta 2 km. Los enemigos no se marcan (2026-11-04). |
| VIOC: Capital fortificada | Si | Georgetown lleva 3 veces la guarnición normal (hasta 8 grupos) y 6 estáticas extra (2 antiaéreas, 2 antitanque y 2 ametralladoras). Ninguna base arranca a menos de 2.5 km de ella. |
| VIOC: Controles en las entradas de la capital | 4 | Controles de carretera a 280–450 m del centro: barreras, señal, bandera y ametralladora, y un antitanque en uno de cada dos. Son del dueño de la capital (la insurgencia al empezar) y cambian de dueño 3 min después de una captura. El carril queda libre para los convoyes. |
| VIOC: Victoria por la capital y los aerodromos | Si | Gana quien mantenga la capital y todos los pueblos de aeródromo en juego (en Tanoa: Aeroport de Tanoa, Lijnhaven y La Rochelle Aerodrome) durante el tiempo elegido. Vale también para el enemigo. Siguen las victorias originales. |
| VIOC: Victoria: tiempo manteniendo la capital y los aerodromos | 5 min | 2, 5 o 10 min. Se avisa a todos cada minuto. |
| VIOC: Ordenes de fuego (artillero y artilleria) | Si | Acciones "ORDEN: Atacar donde miro" y "ORDEN: Atacar punto (mapa)". El artillero de tu vehículo, o los vehículos de tu grupo, disparan sin que digas "fire". Contra un enemigo disparan directo; contra un punto o un edificio, fuego de supresión. Con el M1128 usan munición explosiva para puntos e infantería, AP para blindados y HEAT para vehículos ligeros. Con artillería (M109, HIMARS, M270, 2S1, 2S3, BM-21) eliges munición y disparos (1/3/5/10) y ves el alcance y el tiempo de llegada. No disparan con tropas propias a menos de 50 m (fuego directo) o de 150 m (artillería). "Artillero: disparar a discreción" deja a la tripulación en fuego libre. |
| VIOC: Ordenes de fuego: duracion del fuego directo / artilleria | 20 s / sin demora | El fuego directo dura de 10 a 45 s. La artillería puede ir sin demora o con la demora de "ARTILLERY: Delay". Respeta "ARTILLERY: Setup". |
| VIOC: Apoyo aereo a pedido (A-10 y Ghostrider) | Si | Acción "PEDIR: Apoyo aereo (A-10 / Ghostrider)". **A-10:** marcas el blanco y eliges cañón, cohetes, bombas guiadas o mixto. Llega, hace una pasada en picado y se va. Si juegas en el Este, es un Su-25 sin bombas guiadas. **Ghostrider:** un C-130J da vueltas a 2.5 km de altura y durante 5 min dispara 105 mm y ráfagas de 30 mm sobre los enemigos del punto. Con "GHOSTRIDER: nuevo blanco" lo mueves. El Este no tiene Ghostrider. Ninguno dispara con tropas propias a menos de 75 m (100 m las bombas). Si el ataque no sale, se devuelve el dinero; si lo derriban, no. |
| VIOC: A-10: precio / espera | 6000 / 10 min | Por bando. |
| VIOC: Apoyo aéreo: helicópteros de ataque | Sí | Botón **HELICÓPTEROS** en el mismo panel (2026-11-05). Llegan 3 helicópteros de ataque de tu bando: AH-64D Apache (Colombia también usa el de EE. UU.); en el Este, Mi-28N, Ka-52 o Mi-24. Durante 5 min atacan a los enemigos a menos de 300 m del punto (círculo naranja), primero la infantería, y se van. Se les puede derribar. No se pueden pedir con tropas propias a menos de 40 m del punto, y la IA elige sus blancos, así que cuidado si estás cerca. Desde el 2026-12-30 un vigilante mira que cada uno avance: si alguno se queda parado, se le repite la orden (y, a la tercera, se le cambia la tripulación); si no hay manera, se retira en alrededor de un minuto y se te devuelve su parte (todo, si no llega ninguno a tiempo o se quedan parados los tres). Los derribados no se devuelven. Si ninguno llegó y alguno se quedó parado, puedes volver a pedirlos sin esperar. Si durante el ataque derriban a todos los demás, la espera es la larga. El vigilante está sin probar en el juego. |
| VIOC: Helicópteros: precio / minutos / espera / espera si caen los 3 | 9000 / 5 min / 12 min / 30 min | Por bando. La espera larga solo cuenta si derriban a los tres. |
| VIOC: Apoyo aéreo de la IA | Sí | La IA de un bando sin jugadores (Rusia contra ti) pide lo mismo que tú: avión de ataque (Su-25), helicópteros (Mi-28N, Ka-52 o Mi-24) y, si fuera EE. UU., Ghostrider y Apache (2026-11-05). Lo hace cuando un grupo tuyo de 5 o más hombres, o con un blindado, está cerca de un pueblo suyo o de sus tropas. Contra blindados manda el avión y contra mucha infantería los helicópteros. Las reglas son las mismas que las tuyas: el mismo precio, que paga su comandante sin bajar de su reserva, la misma espera, uno de cada tipo a la vez y no dispara con sus tropas a menos de 75 m. Si los derribas, le toca la espera larga. Empieza a los 10 min y deja al menos 4 min entre dos pedidos. En la misión B, la narcoinsurgencia no tiene aviación. |
| VIOC: Ghostrider: precio / fuego / espera / espera si lo derriban | 12000 / 5 min / 15 min / 30 min | Si lo derriban, el siguiente tarda 30 min (se puede cambiar). |
| VIOC: Ghostrider: tomar el cañón | Sí, cañón real | El que pidió el Ghostrider tiene la acción **"GHOSTRIDER: Tomar el canon"**. Al usarla dispara él desde una pantalla de artillero: 3 zooms, visión nocturna y térmica, 105 y 20 mm en un puesto y 40 mm en el otro. También cambia la órbita desde el mapa (altura, radio, centro) y suelta el cañón cuando quiere. Mientras tanto la órbita baja a 1500 m. Por fuera se sigue viendo el C-130; en la misión B, con colores de la Fuerza Aérea Colombiana. Al terminar o si lo derriban, vuelves sano al lugar donde estabas. "Sí, cámara" es el plan B, con cámara propia y teclas. Prueba rápida con LOCAL EXEC: `[1] call VIOC_GRG_fnc_test;` (modo cámara: `[2]`). |
| VIOC: Tacticas de la IA | Si | La IA de los dos bandos coordina varias escuadras: contraataques, pinzas y defensa en pinza (abajo). LAMBS sigue manejando las tácticas dentro de cada escuadra. |
| VIOC: Contraataques de la IA | Todos los pueblos | Si un bando pierde un pueblo, entre 2 y 5 min después lo contraataca con 2 escuadras (3 si es la capital o un aeródromo). La capital y los aeródromos siempre; los demás pueblos según su valor. "Solo pueblos importantes" deja nada más la capital y los aeródromos. |
| VIOC: Contraataques: insistencia | Cada 10 min durante 30 min | Cuántas veces reintenta un contraataque fallido. "Un solo intento" o "cada 6 min durante 45 min". |
| VIOC: Ataques en pinza | Ataques y defensa | Si varias escuadras atacan el mismo pueblo, se reúnen en los flancos (en camión si hace falta) y entran a la vez, suprimiendo. En defensa, hasta 2 patrullas de la guarnición rodean a los atacantes; la capital conserva al menos la mitad de sus grupos. |
| VIOC: Contraataques: aviso vago al bando atacado | No | "Si" avisa sin detalles que hay movimiento enemigo hacia un pueblo. |
| VIOC: Historia de la guerra | Si | Graba quién domina cada pueblo, los avisos importantes (capital, aeródromos, bases, apoyo aéreo) y dónde están las escuadras. Con la acción "Ver historia de la guerra" se ve en el mapa en cualquier momento, acelerada y con los colores de cada bando. Se guarda en tu perfil (las 3 últimas partidas de cada misión). Se puede exportar a HTML o GIF con `python3 tools/war_replay.py export --html ~/Desktop/guerra.html --gif ~/Desktop/guerra.gif`. |
| VIOC: Historia de la guerra: mostrarla sola al terminar | Si | Al acabar la partida se abre el mapa con la repetición. Se puede cerrar antes con Esc. |
| VIOC: Historia de la guerra: duración de la repetición | 60 s | 30, 60 o 120 s para toda la guerra. |
| VIOC: Guerra irregular | Auto | Activa durmientes, halcones, IED, emboscadas, coche bomba y castigo por matar civiles. "Auto" la activa solo en la misión B; en la A se elige "Si". En la B los insurgentes son la narcoinsurgencia y la milicia; en la A, solo la guerrilla local. |
| VIOC: Guerra irregular: civiles durmientes | Normal | Algunos civiles de los pueblos insurgentes (o recién tomados) llevan una pistola escondida y atacan cuando pasan pocos soldados cerca; algunos huyen después. Otros son **halcones**: te siguen de lejos y avisan tu posición a los insurgentes. Pista: con disparos cerca no huyen como los demás. "Pocos", "Normal" o "Muchos" (1 de cada 12, 8 o 5 civiles). |
| VIOC: Guerra irregular: IED en carreteras (máximo a la vez) | 6 | Desde el minuto 10, un insurgente pone un explosivo en una carretera que usa tu bando y un hombre lo detona desde 100-200 m al pasar un vehículo. Mata al que lo planta o al detonador, míralo con el dron, o detéctalo con el detector de minas y desactívalo con un especialista en explosivos. Caducan a los 40 min. Nunca a menos de 500 m de tu base. |
| VIOC: Guerra irregular: emboscadas | Si | La mitad de los IED tienen una escuadra escondida (4-8 hombres) que ataca tras la explosión 2-3 min y se retira. Dos a la vez como mucho. |
| VIOC: Guerra irregular: coche bomba | Raro | Un coche civil con un insurgente se lanza contra un control, una defensa, una base avanzada o un grupo quieto de soldados a menos de 1.5 km de ti (nunca a menos de 400 m de tu base). A 200 m acelera: dispárale al conductor. Si destruyes el coche, explota donde está. "Raro" = el primero desde el minuto 20 y luego uno cada 30 min como mínimo; "Frecuente" = cada 15 min. |
| VIOC: Castigo por matar civiles desarmados | 1000 | Si tú (o tu escuadra, tu artillería o el apoyo aéreo que pediste) matas a un civil desarmado, pierdes ese dinero y el pueblo apoya más a la insurgencia 30 min (más durmientes e IED cerca). Si era un insurgente encubierto, no hay castigo. Va con la guerra irregular. |
| VIOC: Drones FPV en escuadras del bando del jugador | Sí | 1 operador con mochila FPV en las escuadras de IA de tu bando de 6 o más hombres, 2 en las de 10 o más. Los drones los lanzan solos los mods Drongo Drone Tweaks y CL AI Drone Warfare. Se reponen 5 min después de gastarse. Tu propio grupo no los lanza solo: usa la orden de abajo. |
| VIOC: Drones FPV de la IA: AT o AP | Según blindados | AT (antitanque) si hay blindados enemigos a menos de 3 km; si no, AP (contra personal). "Al azar": 60 % AP y 40 % AT. |
| VIOC: Drones FPV en operaciones especiales | Sí | 1 o 2 drones por equipo de EE.UU. y de Colombia, también en las que pides tú (salvo si se unen a tu grupo). |
| VIOC: FPV: orden de lanzar para la IA de tu grupo | Sí | Acción **"ORDEN: Lanzar dron FPV"**: el soldado seleccionado de tu grupo (o el primero que lleve dron) lo lanza si ve un objetivo. Compra mochilas FPV en el menú de equipo (pestaña Equipo; los objetos sueltos están en Munición): de $1200 a $2100. Para pilotarlo tú, usa la terminal UAV. |
| VIOC: Drones FPV también en el enemigo | No | Además del reparto al azar que ya hace CL AI Drone Warfare. |
| VIOC: Alcance de los drones FPV de la IA | 1500 m | De fábrica es 750 m, y así la IA casi nunca tiene blanco. |
| VIOC: Mercenarios ION | Auto | Un jefe de zona de la empresa militar ION (CUP) con una escolta de élite de 8 a 12 hombres: francotirador, ametralladores, médico, antitanque y 1 o 2 vehículos con ruedas (SUV, Hilux o Land Cruiser, artillados o no; nunca tanques ni antiaéreos). Están en el cuartel general de la insurgencia (en la misión A, del ejército enemigo) y, con la opción, en la capital y los aeródromos que tenga. El jefe se esconde en un edificio y viste como su escolta. Solo aparecen con un jugador a menos de 1.5 km. |
| VIOC: Mercenarios: recompensa por el jefe | 5000 | Para el jugador que lo mata. Esa zona queda 45 min sin mercenarios. |
| VIOC: Mercenarios: aeródromos y capital tomados | Sí | Además del cuartel general. |
| VIOC: Mercenarios: a quién sirven en la misión A | Ejército enemigo | En la misión B siempre sirven a la insurgencia. |
| VIOC: Mercenarios: ataque inicial contra la capital | Sí | Una vez, entre los 10 y los 45 min, el bando al que sirven manda 8 a 12 mercenarios en 1 o 2 vehículos contra la capital, si no es suya y es frente. Sale lejos de tu vista y solo si cabe en el tope de IA. |
| VIOC: Mercenarios: defienden los últimos 2 pueblos | Sí | Si ese bando se queda con 1 o 2 pueblos, aparecen un jefe y su escolta en ellos, como en la capital. |
| VIOC rendimiento: Vehículos de la IA atascados | Sí | Vehículos militares de la IA averiados sin poder moverse, sin combustible, sin munición o aeronaves dañadas en tierra (helicópteros caídos): a los 5 min, sin jugadores cerca ni a la vista, la tripulación baja y sigue a pie, y el vehículo vacío se borra. Nunca tus vehículos ni los de otros sistemas. Los aviones y helicópteros en vuelo con poco combustible, munición o salud ya vuelven solos a un aeródromo propio a repararse (opción de aeródromos). |
| VIOC drones: Cámara post-impacto | Sí | Acción en el dron conectado (Crocus de ArmaFPV, Mavic 3): "Cámara post-impacto: activar". Si el dron estalla, 1 s después otro dron ficticio (una cámara: nadie lo ve ni lo ataca) gira a 40 m sobre el impacto con interfaz de dron y el resultado: vehículos destruidos o dañados, bajas, o FALLO. ESPACIO sale; N cambia la visión (normal, nocturna, térmica). Se corta si te hieren. |
| VIOC drones: Duración de la cámara post-impacto | 1 min | 1, 1.5 o 2 min. |
| VIOC drones: Inhibidores en escuadras IA | 50 por ciento | Ese porcentaje de las escuadras IA del oeste y del este (de 6 o más hombres) lleva un soldado con la mochila "Drone Jammer Pack" (Drongo's Drone Tweaks): a pie, tumba los drones enemigos a menos de 100 m (también tus FPV). No afecta a los drones de su propio bando. Si el portador muere no se repone; si sube a un vehículo deja de inhibir hasta que baja. 0 = ninguno. Consola: `hint (call VIOC_EW_fnc_info);` (2026-11-12). |
| VIOC drones: Antena repetidora FPV | Sí | En el menú de construcción de defensas, categoría **Drones**: "FPV Signal Booster" (ArmaFPV). A menos de 1,5 km del dron o de ti: +2,5 km de alcance y mucha menos pérdida de señal detrás de colinas (2026-11-12). |
| VIOC: Asalto aéreo de la IA: cada | 15 min | Tu bando manda un Black Hawk con 8 soldados regulares (a veces un Chinook con 14 a 16) a 400-600 m de un pueblo del frente; bajan y atacan. Le cuesta dinero al bando: si eres comandante, lo paga el equipo de IA más rico. La zona de aterrizaje se elige plana y sin antiaérea cerca. |
| VIOC: Asalto aéreo: probabilidad de escolta / de Chinook | 50 % / 30 % | La escolta es un AH-64D Apache o un Arpía IV que da vueltas unos 5 min sobre la zona de aterrizaje. En la misión B, los aparatos de EE.UU. requieren el nivel aéreo 2. |
| VIOC: Asalto aéreo: también el bando enemigo | No | La insurgencia con su Mi-8; en la misión A, Rusia. |
| VIOC: Capital: refuerzos periódicos | Cada 10 min | Si el dueño de la capital (cualquier bando) tiene menos defensores que el mínimo, llega un grupo de 6 a 8 hombres en camión o a pie, entrando por sitios distintos, que ocupa edificios, controles o armas fijas vacías. |
| VIOC: Capital: mínimo de defensores / grupos de refuerzo a la vez | 20 / 3 | Por debajo del mínimo llegan refuerzos, con este tope de grupos vivos a la vez. |
| VIOC: Capital: prioridad para las escuadras IA | Defenderla y atacarla | Si la amenazan, su dueño manda una escuadra a defenderla. Desde el minuto 20, el otro bando la ataca con hasta 2 escuadras libres. |
| VIOC: Frente: retaguardia protegida | Sí | Cada pueblo tuyo es **frente** si tiene un pueblo de otro dueño (o una base enemiga) cerca por tierra; si no, es **retaguardia**. La IA enemiga no ataca ni captura la retaguardia, y ahí no queda IA de guarnición. Sí puedes reaparecer y comprar en ella. Tú, en cambio, puedes atacar cualquier pueblo, y las escuadras que mandas como comandante también capturan. Un pueblo bajo ataque sigue siendo frente, y si el enemigo avanza, la retaguardia vuelve a ser frente. Vale también para la capital y los aeródromos. |
| VIOC: Frente: distancia / marcar en el mapa | 2500 m / Sí | Con 2500 m, en el ejemplo A-B-C el pueblo A queda en la retaguardia. Con 3500 o 5000 m el frente es más ancho. Los pueblos del frente se marcan con un aro naranja y sale el aviso "X queda en la retaguardia". |
| VIOC: Pueblos tomados: limpieza de rezagados | Sí, a los 6 min | Al tomar un pueblo, los restos de la guarnición enemiga reciben orden de retirada al minuto. A los 3 min se marcan en tu mapa ("Rezagados enemigos"), y a los 4, 6 o 10 min se borran o se rinden si nadie los está viendo (tampoco desde el Ghostrider o un dron). Así desaparece el "(Enemys N)", y vuelves a poder comprar y reaparecer ahí. Al terminar avisa "X despejado". |
| VIOC: Tu cuerpo al reaparecer: borrarlo | 30 s | Se borra 30 s después de terminar de reaparecer (o al momento, o a los 2 min). Si reapareciste en un soldado de tu grupo y tu equipo quedó en el cuerpo, espera al menos 5 min. No se borra mientras estés a menos de 10 m. |
| VIOC: Eliminar vehículos vacíos (acción) | Sí | Acción **"ELIMINAR VEHICULO"**: mantén pulsado 2,5 s mirando un vehículo vacío a menos de 15 m. Antes te dice cuál es. Sirve para coches, blindados, motos, botes y helicópteros de tu bando o capturados. No sirve para el HQ, edificios, defensas, vehículos de otro jugador ni los que usan otros sistemas. Si lo compraste tú, recuperas el 25 % del precio, descontado el daño. |
| VIOC: Voces de radio en español | Auto | Con el mod de voces en español (líneas 12 y 12b): el ejército colombiano, la insurgencia, la milicia, los civiles y tú hablan español por radio. EE.UU. sigue en inglés. "Auto" solo lo activa si Colombia está en juego (misión B). Es una sola voz con distinto tono por soldado. Los gritos de dolor no cambian. |
| VIOC: Operaciones especiales pedidas por ti: máximo a la vez | 8 | Cuántas operaciones especiales pedidas por ti pueden estar en curso a la vez. Es aparte del máximo de la IA por bando ("Operaciones especiales simultáneas", 5), que no cambia para no subir la memoria. |

### Solo en la misión B: "CW: Colombia y EE.UU. contra la narcoinsurgencia" (Tanoa, 2026-10-17)

- Se juega con la **línea 12**. El Oeste es Colombia, con apoyo de EE.UU. desde el nivel medio. El Este es la narcoinsurgencia.
- Valores por defecto: los mismos de las misiones de Tanoa, salvo "TOWNS: Independent" en **Easy**: los pueblos libres tienen poca milicia.
- Dinero inicial más alto para los dos bandos, para que la IA despliegue tropas desde el principio: $40000 por jugador o equipo, $60000 para el comandante y S25000 de suministros. Las mejoras (por ejemplo, el cuartel de nivel 2) se siguen investigando con el tiempo.

| Parámetro (como sale en el lobby) | Por defecto | Para qué sirve y cuándo cambiarlo |
|---|---|---|
| VIOC: Mision B: inicio fijo | Si | El gobierno empieza con Georgetown, Georgetown Port, Regina, Nicolet y los 3 aeródromos. La insurgencia, con Tanouka y los aserraderos Norte y Sur. El resto es de la milicia local. Las bases quedan fijas: la tuya junto a la capital y la insurgente en el centro. Solo cuenta al empezar una partida nueva. |
| VIOC: Mision B: ofensiva insurgente inicial | Si | Hacia el minuto 2.5 la insurgencia lanza **solo contra Georgetown** unos 50 hombres en 5 grupos, con 3 técnicas, un camión y un blindado capturado, entrando por 3 direcciones. Los aeródromos y Lijnhaven siguen siendo puntos clave, pero no reciben esta ofensiva. Llegan entre los minutos 5 y 10. En tu mapa salen marcadores de los pueblos atacados y avisos de "¡La insurgencia entra en…!" y "Ofensiva rechazada en…". Después, las escuadras insurgentes ya completas atacan en una segunda oleada. **Solo en partida nueva**: al cargar un guardado no se repite. Con LOCAL EXEC se fuerza con `call VIOC_MB_fnc_forceOpening`. |
| VIOC: Mision B: ofensiva inicial al cargar un guardado que nunca la tuvo | No | Con "Si", al cargar un guardado en el que la ofensiva nunca salió (por ejemplo, uno anterior a esta versión), sale una sola vez. Nunca se repite en la misma partida. |
| VIOC: Mision B: defensa de la capital y los aeródromos | Si | Georgetown, los dos aeródromos y Lijnhaven del gobierno tienen defensores (grupos de 5), Humvee armados y armas fijas tripuladas desde el inicio, sin comprar la mejora. Se mantienen 30 min y después mientras estés cerca o haya una ofensiva contra ellos. Si pierdes uno y lo recuperas, la guarnición se vuelve a crear. |
| VIOC: Mision B: reglas de victoria | Si | Ganas si dominas todos los pueblos. Pierdes si la insurgencia mantiene Georgetown y Aeroport de Tanoa a la vez durante el tiempo de "Victoria: tiempo" (5 min), en cualquier momento. Si la insurgencia se queda sin pueblos, corre la cuenta de abajo. |
| VIOC: Mision B: minutos para la insurgencia acorralada | 8 | Con 0 pueblos, la insurgencia tiene este tiempo para tomar uno. Si no lo logra, ganas. |
| VIOC: Apoyo de EE.UU. para Colombia | Si | Desde el nivel medio: vehículos, aeronaves y armas de EE.UU. en la fábrica y la tienda, 4 especialistas (Javelin, Stinger, M107, M240) y sus fuerzas especiales en las operaciones especiales. |
| VIOC: Estilo narco en mapas tropicales | Si | La insurgencia (ChDKZ) se viste y se arma como narco tropical: Hilux artilladas, blindado viejo capturado, Mi-8, UH-1H y An-2, lanchas. Sus operaciones especiales son "Sicarios" y "Selva". |

### Solo en la misión de Invasión: "CW: Invasion - Colombia contra la narcoinsurgencia" (Tanoa, 2026-12-28)

**Instalada el 2026-12-29. Solo hay una partida de prueba, de 22 minutos**: apertura, preparación y las dos primeras oleadas; el juego se cerró con un fallo, todavía sin explicar, antes de la primera captura. Con 150 a 160 IA dio de 35 a 40 fotogramas por segundo de media. **El 2026-12-30 se instaló la guardia del cabecilla** (7 guerrilleros, 12 mercenarios de ION y 2 vehículos con ametralladora), que nadie ha visto todavía en el juego. La represalia contra tu cuartel, instalada ese mismo día, **está apagada**: la invasión empieza al morir el cabecilla. En su lugar hay **camionetas con ametralladora en la carretera** que va a la primera base: dos paradas en la orilla, que salen detrás de ti si pasas de largo conduciendo, y alguna más que puede salir por detrás, hasta que tomas esa base o pasan 30 minutos. Es igual en los tres niveles de guerrilla; con la guerrilla en "No" no las hay. Tampoco las ha visto nadie en el juego. **Ese mismo día se instalaron las huellas de la guerrilla en los pueblos** (coches quemados, un coche de policía quemado y civiles muertos; parámetro «INVASION: huellas de la guerrilla en los pueblos»), que tampoco ha visto nadie. **Y la defensa mixta de los puntos** (en cada base enemiga hay insurgentes, guerrilleros y mercenarios de ION, aliados entre ellos; parámetro «INVASION: quien defiende los puntos»), también sin ver en el juego. Cómo se juega, qué trae y qué le falta está en `docs/MODO_INVASION_TANOA.md`.

- Se arranca con su propia línea: `-noLauncher -nosplash -par=C:\m\p_invasion_col.txt -maxMem=16383 -maxVRAM=8191`.
- Esa lista de mods es **solo para esta misión**: es la única que lleva ACE. No la uses para las demás. Las partidas guardadas de la misión de Colombia no se abren con ella: para seguirlas, arranca con la línea de siempre.
- Para jugar Invasión sin ACE ni los mods nuevos, cambia el archivo por `C:\m\p_tropical_col.txt`. La tienda sale entonces con lo de antes.
- **No se guarda la partida.** Si la dejas a medias, apunta la línea y empieza la siguiente ahí ("linea inicial").
- **No dejes el juego mucho rato en segundo plano.** Con otra ventana delante baja a unos 19 fotogramas por segundo, y el modo, que frena por debajo de 20, deja de mandar escuadras hasta que vuelves (visto en la primera partida, 2026-12-29).
- Dinero inicial: $40000 por jugador o equipo, $60000 para el comandante y S25000 de suministros, como en la misión de Colombia.
- Los parámetros del modo están juntos en la sala, bajo el título "Invasion". Los de "Guerra irregular" sobre bombas, durmientes, coche bomba y emboscadas **no hacen nada aquí**: manda "INVASION: guerrilla". El de castigo por matar civiles sí cuenta: en "No" quita el castigo de dinero y también el de la guerrilla.

| Parámetro (como sale en el lobby) | Valores | Por defecto | Para qué sirve y cuándo cambiarlo |
|---|---|---|---|
| INVASION: modo | Apagado (Warfare normal) / Encendido | Encendido | Enciende o apaga el modo entero. |
| INVASION: cadena de bases | Campana 1, acaba en la capital (6 lineas, 9 bases) / Corta, frentes del oeste (4 lineas, 6 bases) / Campana 2, del sur al centro (6 lineas, 9 bases) | Campana 1 | Qué bases se juegan y en qué orden. La corta es la opción para una tarde. |
| INVASION: linea inicial (las anteriores ya son tuyas) | Linea 1 (campania entera) a Linea 6 | Linea 1 | Empieza la campaña más adelante. Con la 2 o más no hay operación del cabecilla, y el enemigo sale con puntos solo por las líneas que le quedan. |
| INVASION: bases opcionales (muelle, fabrica, Lobaka...) | No (partida mas corta) / Si | Si | En "No" se quita la segunda base de algunas líneas: la campaña 1 baja de 9 bases a 6. |
| INVASION: director de la IA | No (escuadras de BECTI y guarnicion provisional) / Si | Si | En "Si", el modo crea las escuadras de los dos ejércitos y las manda en oleadas. "No" solo sirve para comparar. |
| INVASION: radio de la zona activa | 800, 1000, 1200 o 1500 m | 1200 m | Fuera de ese círculo, alrededor de las bases en disputa, no aparece nadie. Con menos de 1200 m, algunos puntos de salida y de la guerrilla quedan fuera. El círculo de tu cuartel no baja de 1000 m, para que quepa la operación del cabecilla. |
| INVASION: soldados a pie del defensor, tope | 20, 30, 40 o 50 | 40 | Cuántos enemigos a pie puede haber vivos a la vez. Bájalo junto con el siguiente si el juego va a tirones: 30 y 45. |
| INVASION: soldados a pie del invasor, tope | 30, 45, 60 o 75 | 60 | Lo mismo para tu ejército. |
| INVASION: puntos del invasor al empezar | 300, 500, 750 o 1000 | 500 | Cada baja de tu ejército cuesta uno. Súbelo si pierdes antes de tomar la primera base. |
| INVASION: puntos del defensor por linea | 150, 200, 300 o 400 | 300 | El enemigo empieza con esta cifra por cada línea: 1800 en la campaña 1. Bájalo para partidas más cortas. |
| INVASION: guerrilla | No / Poca / Normal / Mucha | Normal | Cuántos guerrilleros hay y cada cuánto actúan. En "No" tampoco hay operación del cabecilla: la invasión empieza enseguida. |
| INVASION: huellas de la guerrilla en los pueblos (destruccion y civiles muertos) | No / Pocas / Normal / Muchas | Normal | Coches y controles quemados, un coche de policía quemado, un local saqueado y civiles muertos en los pueblos que tomó la guerrilla. En "Normal", 4 a 7 muertos por pueblo; en "Pocas", 4; en "Muchas", 6 a 8. Es solo ambiente: no pelean, no cuestan puntos y no se castigan. Ponlo en "No" si no quieres ver muertos o si el juego va justo. |
| INVASION: quien defiende los puntos | Solo la insurgencia / Insurgencia, guerrilla y mercenarios de ION / Sobre todo guerrilla y mercenarios | Insurgencia, guerrilla y mercenarios de ION | Quiénes son los soldados que defienden cada base. No cambia cuántos hay. Con "Solo la insurgencia" queda como antes del 2026-12-30. Los de ION solo salen si el parámetro de los mercenarios está encendido; llevan mejor chaleco y aguantan más. Los guerrilleros de las bases no dependen de "INVASION: guerrilla": con ella en "No" siguen saliendo, y para quitarlos hay que poner aquí "Solo la insurgencia". Al matar a cualquiera de ellos, el aviso de la recompensa dice "insurgente". |
| INVASION: dinero por minuto | 0, 200, 400 u 800 | 400 | Paga fija para los dos bandos, además de la de los pueblos. |
| INVASION: suministro por minuto | 0, 100, 200 o 400 | 200 | Lo mismo con el suministro, que es lo que cuesta construir en el cuartel. |
| INVASION: no mandar mas escuadras por debajo de | Sin freno, 15, 20, 25 o 30 fps | 20 fps | Si la media de fotogramas baja de ahí, no llegan escuadras de ataque ni guerrilla nueva hasta que se recupera. |
| INVASION: marcas de prueba en el mapa | No / Si | No | Dibuja los círculos de la zona activa y los puntos de los que salen las escuadras. Solo para probar. |

**Teclas de ACE, una sola vez.** La rueda de acciones de ACE se abre con la tecla Windows, que con un teclado de Mac probablemente no llega al juego. Hay que hacerlo con el juego arrancado con la línea de Invasión, porque sin ACE cargado el apartado no sale:

1. Opciones → Controles → **Configurar los addons**, y arriba, en la lista, **ACE3 Common**.
2. "Tecla de interacción": pon **Y**. Es la rueda para lo que tienes delante.
3. "Tecla de interacción propia": pon **Ctrl+Y**. Es la rueda para ti mismo.
4. Borra la tecla de **abrir puerta** (Ctrl+Espacio): el juego la usa para cambiar de mando de tropa.
5. Borra la tecla de **tocar el hombro** (Mayús+T): es la marca táctica del juego.

**Sin voz (2026-12-30).** En esta misión la voz de los canales de bando, mando, grupo, vehículo y directo está apagada; el chat de texto sigue
igual. Es para que el juego no abra el micrófono, que bajo CrossOver cerraba la partida a los pocos minutos. En el registro deja dos líneas
`[VIOC] sin_microfono`, una de `preInit` y otra de `init`; la segunda tiene que decir un canal actual entre 1 y 5. En el canal Global el anfitrión
conserva la voz: no hables por él (la tecla de hablar es Bloq Mayús, en OPTIONS → CONTROLS → Multiplayer → Push To Talk) y no abras el menú de
opciones de audio durante la partida. Para volver a tener voz, por ejemplo con amigos, hay que quitar el parche `sin_microfono`.

**Órdenes de consola para probar.** Se escriben en la consola del anfitrión y se lanzan con LOCAL EXEC. Las que llevan `hint` enseñan la respuesta en pantalla.

| Orden | Qué hace |
|---|---|
| **Base del modo** | |
| `hint (call VIOC_INV_fnc_estado)` | Resumen de la partida: líneas, puntos, bases en disputa y zona. También va al registro y al portapapeles. |
| `hint (call VIOC_INV_fnc_vuelca)` | Escribe en el registro todo el estado interno. Para cuando algo no cuadra. |
| `hint (call VIOC_INV_fnc_pruebaRegla)` | Dice, base a base, quién la puede atacar ahora. |
| `hint ([40, 60] call VIOC_INV_fnc_pruebaCombate)` | Crea 40 defensores contra 60 atacantes en la base en disputa, para medir fotogramas. No cuestan puntos, pero sí cuentan para tomar la base. |
| `hint (call VIOC_INV_fnc_pruebaLimpia)` | Borra los soldados de esa prueba. |
| `hint ([200, 60] call VIOC_INV_fnc_ponPuntos)` | Cambia los puntos: primero los del invasor, después los del defensor. Con -1 no toca esa cifra. |
| `hint ([] call VIOC_INV_fnc_fuerzaCaida)` | Hace caer la base que toca. Con nombre: `hint (["Regina"] call VIOC_INV_fnc_fuerzaCaida)`. |
| `hint ([true] call VIOC_INV_fnc_adelantada)` | Abre la posición adelantada aunque haya enemigos cerca o dure la apertura. Con `false` la cierra y con `nil` vuelve a ser automática. |
| **Director de la IA** | |
| `hint (call VIOC_INV_fnc_dirEstado)` | Qué hace cada ejército, sus escuadras y a dónde va cada una. |
| `hint ([west] call VIOC_INV_fnc_dirFuerza)` | La oleada de tu ejército sale ya, con las escuadras que estén esperando. Con `[east]`, la del enemigo. |
| `VIOC_INV_DIR_CALMA_OLA = false` | El enemigo vuelve antes a por lo que ha perdido: la oleada que aún no ha llegado deja de contar como ataque y solo se quedan dos escuadras defendiendo cada base. Con `true` vuelve a lo normal. |
| `VIOC_INV_DIR_ANILLO = 0` | Los seis soldados que guardan una base ya no aparecen a 150-450 m de ella, solo dentro o en los puntos fijos. |
| **Quién defiende los puntos** | |
| `hint (call VIOC_INV_fnc_mezEstado)` | Cuántas escuadras enemigas hay de cada origen, si faltan los de ION o la guerrilla, a quién le toca en cada base y cuántos guerrilleros llevan su uniforme. |
| `hint (["ion"] call VIOC_INV_fnc_mezFuerza)` | La próxima escuadra enemiga, o unidad de base, será de ION. Vale también `"guerrilla"`, `"insurgencia"` y `"mixta"`; con `""` se quita. No crea a nadie: espera a que toque. |
| `VIOC_INV_MEZCLA = 2` | Cambia el reparto con la partida en marcha, para las escuadras nuevas. Con `0`, solo insurgentes; con `1`, lo normal. |
| **Guerrilla y apertura** | |
| `hint (call VIOC_INV_fnc_guerEstado)` | Nivel, alianza, acción en marcha, bombas y puntos de la carretera que sirven ahora. |
| `hint (["bloqueo"] call VIOC_INV_fnc_guerFuerza)` | Lanza una acción cerca de ti. Vale también `"emboscada"`, `"bomba"`, `"golpe"`, `"coche"` y `"durmiente"`. Solo cuando la apertura ha terminado. |
| `hint (call VIOC_INV_fnc_guerMataCabecilla)` | Mata al cabecilla, como en un asalto. En el acto empieza la invasión, y salen las camionetas de la carretera. |
| `hint (call VIOC_INV_fnc_guerRepresalia)` | Durante la apertura: mata al cabecilla y lanza la represalia contra tu cuartel, que está apagada en los ajustes. Con una base ya tomada, no. Los de a pie salen a los 2 minutos. |
| `hint (call VIOC_INV_fnc_guerSaltaApertura)` | Da la apertura por hecha y empieza la invasión, con las camionetas de la carretera. Si la represalia está en marcha, la acaba. |
| `hint (call VIOC_INV_fnc_carEstado)` | Cómo va la carretera: camionetas, qué hacen, persecuciones que quedan, qué se quedó fuera, y en qué metro de la ruta estás. |
| `hint (["acecho"] call VIOC_INV_fnc_carFuerza)` | Una camioneta más al acecho. Con `"persecucion"`, una detrás de ti: hay que ir conduciendo por la carretera hacia la base, con 1 km recorrido. Lo intenta durante un minuto. La persecución pedida así no lo deja aunque te ataque otra. Si la carretera estaba cerrada, la abre otra vez. |
| `hint (call VIOC_INV_fnc_guerPruebaAlianza)` | Comprueba en unos 3 minutos que la guerrilla y el enemigo no se disparan. Hay que estar a pie, a más de 1 km de tu cuartel y de las bases en disputa. |
| `call VIOC_IW_fnc_markers` | Pone en tu mapa las bombas, las emboscadas y los durmientes. Quita la gracia: solo para probar. |
| **Huellas de la guerrilla** | |
| `hint (call VIOC_INV_fnc_escEstado)` | Qué escenas hay en cada base, en qué cuadrícula, cuántos objetos y cuerpos, y qué falta o se omitió. |
| `hint (["Regina"] call VIOC_INV_fnc_escPrueba)` | Pone las escenas de esa base ya, aunque no le toque y aunque las veas aparecer. Tarda unos segundos por escena. |
| `hint (["Regina", "borra"] call VIOC_INV_fnc_escPrueba)` | Las quita, y no vuelven solas. |

**Primera prueba, en orden.** El registro es el archivo `.rpt` más reciente de `%LOCALAPPDATA%\Arma 3`. Casi todo lo del modo lleva `[VIOC INV]` delante. En cada paso, lo que hay que encontrar:

1. **Arrancar.** `CallExtension loaded: ace` y `[VIOC invasion_ace] ACE presente (18 modulos ace_). CBA listo: true. Ajustes sin aplicar: ninguno`. Si en su lugar sale la ventana "[ACE] ERROR" y se cierra la misión, la DLL no ha cargado: arranca con `C:\m\p_tropical_col.txt`.
2. **Entrar con todo por defecto.** `mapa: 6 lineas, 9 bases, avisos=1 (cadena campana_1)`. Ese aviso es conocido: el ingenio está lejos de Vagalala. También `pueblo Port-Boise movido 8253 m … (queda a 0 m), prestado`: si no queda a 0 m, el ingenio no funciona. No tiene que salir ningún `AVISO: no existe VIOC_…`.
3. **Esperar un minuto.** `director: archivo visto …`, `guerrilla: archivo visto …` y `guer: alianza puesta: …`.
4. **Mirar la tarea.** `guer: apertura: una casa en …, a 892 m del cuartel; escolta 7 de 7; ION a pie 12 de 12 en 3 grupos; soldados del defensor en su lugar 0; vehiculos 2 de 2 ["…","…"]; limite 1080 s; omitido: nada`, y la marca naranja en el mapa. Lo que falte sale detrás de `omitido:`, con su motivo.
5. **Matar a su guardia y acercarse al cabecilla.** Son 7 guerrilleros, 12 mercenarios de ION y 2 vehículos parados con ametralladora. Se pega un tiro: `guer: apertura: el cabecilla ha muerto (captura) a los … s; escolta en pie …; ION en pie … a pie y … artilleros; …`. En el acto, `guer: la guerrilla se levanta (captura), nivel 2` y `guer: carretera: empieza: ruta a Vagalala de 3260 m …` (en esa línea, `sin nada encima, alguna orilla en … y el centro en …` tiene que dar cerca de 151 y 175; en las cadenas de Lami, 129 y 172. Mucho menos quiere decir que el juego ve más objetos que el mapa exportado, y que habrá menos sitios); después, dos líneas `guer: carretera: al acecho: … de …` y `ya estan los del acecho: 2 vehiculos …; omitido: nada`. No tiene que salir ninguna línea `guer: represalia:`. **Volver al cuartel, coger un vehículo y bajar por la carretera**: `al acecho: el de … pelea: el invasor esta a … m`, o `persecucion 1: …` si ya llevas un kilómetro. En unos segundos, aunque quede alguno vivo cerca, `posicion adelantada de Vagalala para Colombia: abierta`. En menos de 8 minutos, y cuando no quede nadie junto a los vehículos, `guer: apertura: recogido lo que quedaba a los … s`.
6. **Esperar la primera oleada.** `dir: preparacion terminada` y `dir: sale la oleada 1 de Colombia hacia Vagalala: …`. Si solo salen líneas `No pude (dir …): sin sitio …`, apártate del punto del que salen los tuyos.
7. **Morir y aceptar el sitio que sale elegido**, "Posicion adelantada - Vagalala". `despliegue de … en …`. ¿Apareces donde los tuyos?
8. **Mirar las huellas de la guerrilla al llegar.** Después del paso 5, `escenas: puestas en Vagalala (linea 1): … escenas (…), … objetos, … cuerpos, … coches de policia; omitidas …`. Con `hint (call VIOC_INV_fnc_escEstado)` sale dónde está cada una. Mira que nada flote ni corte la calle, que los muertos estén en el suelo y que el coche de policía parezca quemado. Luego, **tomar Vagalala**, o `hint ([] call VIOC_INV_fnc_fuerzaCaida)`. `captura: Vagalala pasa de …`, con 250 puntos más para ti, y la línea 2 en disputa. Mira quién la defendía: en el registro, `escuadra creada: base, 6 de Insurgencia en … para Vagalala; origen mixta (insurgencia 2, ion 2, guerrilla 2)`, y después escuadras con `; origen ion` y `; origen guerrilla`. Si sale `AVISO: sin soldados de origen …`, la línea dice por qué faltan.
9. **Medir.** `hint ([40, 60] call VIOC_INV_fnc_pruebaCombate)`, 15 minutos mirando la base desde 200 m y 15 dentro. Cada 30 s sale `fps min=… med=… ia=…`: con una media por debajo de 20, hay que bajar los topes.
10. **Probar la alianza y el final.** `hint (call VIOC_INV_fnc_guerPruebaAlianza)` tiene que decir `Alianza: PASA`. Después, `hint ([-1, 0] call VIOC_INV_fnc_ponPuntos)`: `fin: gana Colombia; …`, el parte durante 15 s y el cierre de la misión hasta 15 s más tarde.

## Misiones CW (Warfare)

Se juegan con la **línea 6** (las de Tanoa, con la **10**; "CW: Selva 2026", con la **1V**), en **MULTIPLAYER → SERVER BROWSER → Host Server (LAN)**: eliges el mapa a la izquierda y la misión a la derecha. Todas empiezan por "CW:" (o "BECTI clásica") para encontrarlas juntas. Cada una guarda su partida por separado. Las marcadas "Requiere CUP y RHS" también: esas líneas ya traen RHS.

### Malden 2035

- **CW: EE.UU. vs Rusia (pueblos con guerrilla)**
  - Warfare clásico. EE.UU. contra Rusia por los pueblos de Malden, que al inicio defiende la guerrilla local. 6 escuadras IA de 12 por bando y guardado cada 10 min. Requiere CUP.
  - Se arma desde: [VIO-BECTI-CW Malden V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974799676)
  - Carpeta: `mpmissions/VIOBECTICW_US_RU.Malden`
- **CW: EE.UU. vs Rusia (frente)**
  - El mapa arranca partido a la mitad: los pueblos cercanos a tu base son tuyos y el resto es ruso. Sin guerrilla; peleas contra rusos desde el primer minuto. Requiere CUP.
  - Se arma desde: [VIO-BECTI-CW Malden V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974799676)
  - Carpeta: `mpmissions/VIOBECTICW_US_RU_frente.Malden`
- **CW: Ucrania vs Rusia (pueblos con guerrilla)**
  - Ucrania (Oeste) contra Rusia (Este) por los pueblos de Malden, que al inicio defiende la guerrilla local. Fuerzas ucranianas de CUP con camuflaje MM-14. Requiere CUP.
  - Se arma desde: [VIO-BECTI-CW Malden V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974799676)
  - Carpeta: `mpmissions/VIOBECTICW_UA_RU.Malden`
- **CW: Ucrania vs Rusia (frente)**
  - Ucrania contra Rusia con el mapa partido a la mitad desde el inicio, sin guerrilla. Requiere CUP.
  - Se arma desde: [VIO-BECTI-CW Malden V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974799676)
  - Carpeta: `mpmissions/VIOBECTICW_UA_RU_frente.Malden`
- **CW: OTAN y Ucrania vs Rusia (frente)**
  - Escalada hipotética: EE.UU. y Ucrania en el mismo bando contra Rusia, con el mapa partido a la mitad. Las fábricas mezclan vehículos de las dos naciones. Sin probar todavía. Requiere CUP.
  - Se arma desde: [VIO-BECTI-CW Malden V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974799676)
  - Carpeta: `mpmissions/VIOBECTICW_OTANUA_RU_frente.Malden`
- **BECTI clásica: más enemigos (equipo 2035)**
  - VIO-BECTI original con el equipo futurista del juego (OTAN contra CSAT). Más escuadras IA y pueblos más defendidos. No necesita mods.
  - Se arma desde: [VIO-BECTI Vanilla Malden 2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2484718479)
  - Carpeta: `mpmissions/VIOBECTI_config.Malden`
- **CW: EE.UU. vs Rusia con RHS (frente)**
  - Ejércitos completos de RHS: EE.UU. (M1A2, Bradley, Stryker, Apache, Black Hawk) contra Rusia (T-72B3, T-90, BMP-3, Ka-52), con el mapa partido a la mitad. La guerrilla de los pueblos sigue siendo de CUP. Requiere CUP y RHS (USAF, AFRF y GREF).
  - Se arma desde: [VIO-BECTI-CW Malden V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974799676)
  - Carpeta: `mpmissions/VIOBECTICW_RHS_US_RU_frente.Malden`

### Livonia

- **CW: Báltico 2026 (OTAN vs Rusia)**
  - Livonia, bosques y pueblos tipo Polonia o Lituania. La OTAN (representada por el Ejército de EE.UU.) contra Rusia con el frente partido, como un choque en la brecha de Suwałki. Requiere CUP y el DLC Contact.
  - Se arma desde: [VIO-BECTI-CW Livonia V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974800207)
  - Carpeta: `mpmissions/VIOBECTICW_OTAN_RU_baltico.Enoch`
- **CW: Bosques de Járkov (Ucrania vs Rusia, frente)**
  - Livonia, bosques y pueblos de Europa del Este: Ucrania contra Rusia con el frente partido a la mitad, como en los bosques de Járkov e Izium. Requiere CUP y el DLC Contact.
  - Se arma desde: [VIO-BECTI-CW Livonia V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974800207)
  - Carpeta: `mpmissions/VIOBECTICW_UA_RU_livonia.Enoch`

### Takistan

- **CW: Desierto, Siria 2018 (EE.UU. vs Rusia)**
  - Takistán con camuflaje desértico automático. EE.UU. contra fuerzas rusas con el frente partido, como el choque de Khasham en Siria (2018). Requiere CUP.
  - Se arma desde: [VIO-BECTI-CW Takistan V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=3180125933)
  - Carpeta: `mpmissions/VIOBECTICW_US_RU_desierto.Takistan`
- **CW: Desierto con RHS (EE.UU. vs Rusia, frente)**
  - Takistán con los ejércitos completos de RHS: EE.UU. (M1A2, Bradley, Stryker, Apache, Black Hawk) contra Rusia (T-72B3, T-90, BMP-3, Ka-52), frente partido y camuflaje desértico. Requiere CUP y RHS.
  - Se arma desde: [VIO-BECTI-CW Takistan V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=3180125933)
  - Carpeta: `mpmissions/VIOBECTICW_RHS_US_RU_takistan.Takistan`

### Tanoa

- **CW: Crisis en el Pacífico (EE.UU. vs Rusia)**
  - Tanoa con camuflaje de selva automático. EE.UU. contra Rusia por islas cuyos pueblos defiende al inicio la guerrilla local. Requiere CUP y el DLC Apex.
  - Se arma desde: [VIO-BECTI-CW Tanoa V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974799271)
  - Carpeta: `mpmissions/VIOBECTICW_US_RU_pacifico.Tanoa`
- **CW: Pacífico con RHS (OTAN vs Rusia)**
  - Tanoa con los ejércitos completos de RHS: la OTAN (Ejército de EE.UU.) contra Rusia por islas cuyos pueblos defiende al inicio la guerrilla local. Camuflaje de selva automático. Requiere CUP, RHS y el DLC Apex.
  - Se arma desde: [VIO-BECTI-CW Tanoa V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974799271)
  - Carpeta: `mpmissions/VIOBECTICW_RHS_US_RU_tanoa.Tanoa`
- **CW: Colombia y EE.UU. contra la narcoinsurgencia (Tanoa)**
  - Tanoa. El Oeste es Colombia (Ejercito Nacional, Infanteria de Marina, Fuerza Aerea y Policia) con apoyo de EE. UU. (blindados, artilleria, AH-64, A-10, drones) contra la narcoinsurgencia. Requiere CUP, RHS, el mod Colombian Armed Forces RHS y los DLC Apex y Jets.
  - Se arma desde: [VIO-BECTI-CW Tanoa V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974799271)
  - Carpeta: `mpmissions/VIOBECTICW_COL_tanoa.Tanoa`
- **CW: Invasion - Colombia contra la narcoinsurgencia (Tanoa)**
  - Tanoa. Colombia avanza por lineas, de base en base, desde una base militar hasta el cuartel de la narcoinsurgencia. Solo se puede atacar la linea que toca; cada baja cuesta un punto y pierde quien se queda sin ellos. Sin guardado: se puede empezar en una linea mas avanzada. Requiere CUP, RHS, el mod Colombian Armed Forces RHS y los DLC Apex y Jets.
  - Se arma desde: [VIO-BECTI-CW Tanoa V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974799271)
  - Carpeta: `mpmissions/VIOBECTICW_INV_COL_tanoa.Tanoa`

### Altis

- **CW: Guerra en el Mediterráneo (EE.UU. vs Rusia)**
  - Altis, el mapa más grande, con camuflaje desértico automático. EE.UU. contra Rusia por los pueblos, que al inicio defiende la guerrilla local. Más pueblos significa más IA: vigila los FPS. Requiere CUP.
  - Se arma desde: [VIO-BECTI-CW Altis 2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=1758094892)
  - Carpeta: `mpmissions/VIOBECTICW_US_RU_mediterraneo.Altis`
- **CW: Invasión rusa del Mediterráneo (con guerrilla local)**
  - Rusia (Este) desembarca en Altis con poca tierra y más dinero inicial. Los pueblos cercanos los defiende la guerrilla local y el resto, EE.UU. (Oeste). Puedes jugar de invasor o de defensor; las escuadras IA quedan activas en los dos bandos. Requiere CUP.
  - Se arma desde: [VIO-BECTI-CW Altis 2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=1758094892)
  - Carpeta: `mpmissions/VIOBECTICW_INVASION_RU_altis.Altis`

### Stratis

- **CW: Stratis, partida rápida (EE.UU. vs Rusia, frente)**
  - Isla chica para partidas cortas e intensas: EE.UU. contra Rusia con el frente partido desde el inicio. Requiere CUP.
  - Se arma desde: [VIO-BECTI-CW Stratis V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2974798605)
  - Carpeta: `mpmissions/VIOBECTICW_US_RU_stratis.Stratis`

### Weferlingen (verano)

- **CW: Alemania 1985, Bundeswehr vs NVA (frente)**
  - Guerra Fría en Weferlingen, junto a la frontera interalemana: la Bundeswehr (Leopard 1, Marder, G3) contra el ejército de Alemania Oriental (T-55, BMP-1, AK). El mapa arranca partido a la mitad y el frente queda a 1.5-3 km de cada base. Requiere el DLC Global Mobilization (línea 6).
  - Se arma desde: [VIO-BECTI-CW Wefferlingen V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2994391699)
  - Carpeta: `mpmissions/VIOBECTICW_GM_BW_NVA_frente.gm_weferlingen_summer`
- **CW: Alemania 1985, invasión del Pacto de Varsovia (con partisanos)**
  - El ejército de Alemania Oriental cruza la frontera: empieza con los pueblos a menos de 3 km de su base y con más dinero. Los pueblos siguientes los defienden partisanos (guerrilla de CUP) y los del fondo la Bundeswehr. Elige el Oeste para defender o el Este para invadir. Requiere Global Mobilization y CUP (línea 6).
  - Se arma desde: [VIO-BECTI-CW Wefferlingen V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2994391699)
  - Carpeta: `mpmissions/VIOBECTICW_GM_INVASION_NVA.gm_weferlingen_summer`
- **CW: Alemania 2026, EE.UU. vs Rusia (pueblos con guerrilla)**
  - Warfare clásico, estilo War Welcome, en los campos y pueblos alemanes de Weferlingen: EE.UU. contra Rusia por pueblos que al inicio defiende la guerrilla local. Requiere CUP y el DLC Global Mobilization para el mapa (línea 6).
  - Se arma desde: [VIO-BECTI-CW Wefferlingen V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2994391699)
  - Carpeta: `mpmissions/VIOBECTICW_US_RU_weferlingen.gm_weferlingen_summer`
- **CW: Ucrania 2026 en campo abierto (Ucrania vs Rusia, frente)**
  - Llanuras de cultivo, bosquecillos y pueblos pequeños, como en el frente del este de Ucrania. Fuerzas ucranianas de CUP contra Rusia, con el mapa partido a la mitad y el frente a 1.5-3 km de cada base. Requiere CUP y el DLC Global Mobilization para el mapa (línea 6).
  - Se arma desde: [VIO-BECTI-CW Wefferlingen V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2994391699)
  - Carpeta: `mpmissions/VIOBECTICW_UA_RU_weferlingen.gm_weferlingen_summer`
- **CW: OTAN vs Pacto de Varsovia, 1985 y moderno mezclados (experimental)**
  - Bundeswehr y EE.UU. contra Alemania Oriental y Rusia en Weferlingen. Las dos Alemanias son de 1985 (Global Mobilization) y EE.UU. y Rusia son modernos (CUP), así que conviven épocas: Leopard 1 junto a M1A2. Es la variante que funciona de 'Bundeswehr y EE.UU. contra los soviéticos'. Requiere Global Mobilization y CUP (línea 6).
  - Se arma desde: [VIO-BECTI-CW Wefferlingen V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2994391699)
  - Carpeta: `mpmissions/VIOBECTICW_GM_OTAN_PACTO.gm_weferlingen_summer`
- **CW: Alemania con RHS (EE.UU. vs Rusia, frente)**
  - EE.UU. contra Rusia con unidades y vehículos de RHS en Weferlingen, mapa partido a la mitad y frente cerca de las bases. Requiere CUP, RHS y el DLC Global Mobilization para el mapa (línea 6).
  - Se arma desde: [VIO-BECTI-CW Wefferlingen V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2994391699)
  - Carpeta: `mpmissions/VIOBECTICW_RHS_US_RU_weferlingen.gm_weferlingen_summer`

### Weferlingen (invierno)

- **CW: Invierno de 1985, Bundeswehr vs NVA (frente)**
  - Lo mismo en Weferlingen nevado: las dos Alemanias con uniformes de invierno (parka) y vehículos blancos, que la misión elige sola en este mapa. El mapa arranca partido a la mitad. Requiere el DLC Global Mobilization (línea 6).
  - Se arma desde: [VIO-BECTI-CW Wefferlingen W V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2994392454)
  - Carpeta: `mpmissions/VIOBECTICW_GM_BW_NVA_invierno.gm_weferlingen_winter`
- **CW: Invierno en campo abierto (Ucrania vs Rusia, frente)**
  - Los mismos campos de Weferlingen, nevados: Ucrania contra Rusia con ropa de invierno, mapa partido a la mitad y frente cerca de las bases. Requiere CUP y el DLC Global Mobilization para el mapa (línea 6).
  - Se arma desde: [VIO-BECTI-CW Wefferlingen W V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=2994392454)
  - Carpeta: `mpmissions/VIOBECTICW_UA_RU_wef_invierno.gm_weferlingen_winter`

### Cam Lao Nam

- **CW: Vietnam 1968, EE.UU. vs Vietnam del Norte (frente)**
  - Selva, arrozales y ríos de Cam Lao Nam: el ejército de EE.UU. (con milicias CIDG; M113, M48, Huey, Cobra, F-4) contra el ejército de Vietnam del Norte (PT-76, T-54, MiG-21). Con S.O.G. la misión siempre arranca con el mapa partido a la mitad. Se juega con la línea 8 (Vietnam), en cualquiera de los dos bandos. Requiere el DLC S.O.G. Prairie Fire.
  - Se arma desde: [VIO-BECTI-CW Cam Lao Nam V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=3180139142)
  - Carpeta: `mpmissions/VIOBECTICW_SOG_US_PAVN_frente.Cam_Lao_Nam`
- **CW: Selva 2026, EE.UU. vs Rusia (frente)**
  - Guerra moderna en la selva y los arrozales de Cam Lao Nam: EE.UU. contra Rusia (CUP) con camuflaje de selva. Con S.O.G. cargado la misión siempre arranca con el mapa partido a la mitad. Requiere CUP y el DLC S.O.G. Prairie Fire para el mapa (línea 1V).
  - Se arma desde: [VIO-BECTI-CW Cam Lao Nam V2.0.6](https://steamcommunity.com/sharedfiles/filedetails/?id=3180139142)
  - Carpeta: `mpmissions/VIOBECTICW_US_RU_selva.Cam_Lao_Nam`

### Everon (CWA)

- **CW: Everon 1985, Bundeswehr vs NVA (frente)**
  - Guerra Fría en Everon, la isla de Operation Flashpoint: la Bundeswehr (Leopard 1, Marder, G3) contra el ejército de Alemania Oriental (T-55, BMP-1, AK). El mapa arranca partido a la mitad y el frente queda a 1.5-3 km de cada base, en el centro de la isla. Misión generada por nosotros, todavía sin probar en el juego. Requiere el DLC Global Mobilization, CUP y CUP Terrains - CWA (línea 6).
  - Se arma desde: `work/vio_port/VIOBECTICW_EVERON.Eden` (`tools/vio_port.py build`)
  - Carpeta: `mpmissions/VIOBECTICW_GM_BW_NVA_everon.Eden`
- **CW: Everon 2026, EE.UU. vs Rusia (pueblos con guerrilla)**
  - Warfare clásico en Everon, la isla de Operation Flashpoint: EE.UU. contra Rusia por 23 pueblos que al inicio defiende la guerrilla local, del aeródromo del norte a Saint Pierre en el sureste. Las bases suelen arrancar en el norte y en un valle del sureste. 6 escuadras IA de 12 por bando y guardado cada 10 min. Misión generada por nosotros, todavía sin probar en el juego. Requiere CUP y CUP Terrains - CWA (línea 6).
  - Se arma desde: `work/vio_port/VIOBECTICW_EVERON.Eden` (`tools/vio_port.py build`)
  - Carpeta: `mpmissions/VIOBECTICW_US_RU_everon.Eden`
- **CW: Everon 2026, EE.UU. vs Rusia (frente)**
  - Everon partido a la mitad desde el primer minuto: los pueblos cercanos a tu base son tuyos y el resto es ruso, sin guerrilla. Las bases arrancan en el centro de la isla con el primer pueblo enemigo a 1.5-3 km. Misión generada por nosotros, todavía sin probar en el juego. Requiere CUP y CUP Terrains - CWA (línea 6).
  - Se arma desde: `work/vio_port/VIOBECTICW_EVERON.Eden` (`tools/vio_port.py build`)
  - Carpeta: `mpmissions/VIOBECTICW_US_RU_everon_frente.Eden`
- **CW: Everon 1985, invasión del Pacto de Varsovia (con partisanos)**
  - Como en la campaña de Operation Flashpoint, el Pacto de Varsovia (aquí el ejército de Alemania Oriental) desembarca en Everon: empieza con los pueblos a menos de 3 km de su base y con más dinero. Los pueblos siguientes los defienden partisanos (guerrilla de CUP) y los del fondo la Bundeswehr. Elige el Oeste para defender o el Este para invadir. Misión generada por nosotros, todavía sin probar en el juego. Requiere Global Mobilization, CUP y CUP Terrains - CWA (línea 6).
  - Se arma desde: `work/vio_port/VIOBECTICW_EVERON.Eden` (`tools/vio_port.py build`)
  - Carpeta: `mpmissions/VIOBECTICW_GM_INVASION_everon.Eden`

## Otras misiones y campañas

- **Ukraine war (29 misiones, guerra de Ucrania en el mapa Krayina)**
  - Dónde: Un jugador → Escenarios → "Ukraine war"; eliges la misión en un tablero. La 26 "Glory Ukraine" es la campaña larga que se guarda sola.
  - Línea de lanzamiento: 2 (o 2b, con drones extra)
  - Ojo: Al arrancar el juego sale el aviso "No entry ... land_guardhouse_03_gate_f.scope": viene del mapa Krayina (gc_krayina.pbo) y el autor de la misión dice que se ignore. Pulsa CLOSE y luego CONTINUE.
- **Antistasi Ultimate (tú diriges la guerrilla)**
  - Dónde: MULTIPLAYER → Host Server (LAN) → mapa → Antistasi Ultimate → puesto de comandante → New game → Parameters → Factions. Combinaciones: Chernarus (Ocupante CUP CDF, Invasor CUP AFRF, Rebeldes CUP NAPA, Rivales CUP ChDKZ); Takistán (Ocupante CUP Takistani Army, Invasor CUP US Army Arid, Rebeldes milicia takistaní, Game Mode "Reb. vs Occ. and Inv."); Livonia ("Switch enemy sides", Ocupante CUP AFRF, Invasor OTAN, Rebeldes NAPA); narcos en Tanoa o Isla Pera.
  - Línea de lanzamiento: 5
  - Ojo: Se guarda solo; igual guarda en el mapa del cuartel antes de salir. No uses la línea 6 (trae PiR y RHS).
