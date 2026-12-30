# Modo «Invasión» en Tanoa: diseño y estado

Describe el modo como está construido e instalado (primera entrega del 2026-12-28, instalada el 2026-12-29, y los cambios del 2026-12-30) y,
marcado como tal, lo que todavía es solo diseño. **Se ha jugado una sola vez, 22 minutos: casi nada de lo que describe se ha visto en el
juego** ([Estado](#estado-2026-12-30)). Recoge las respuestas del dueño a las preguntas que había abiertas
([apartado 15](#15-preguntas-para-el-dueño-y-decisiones-nuestras)).

Une tres cosas: el modo «Invasión» que el dueño ya construyó en Arma Reforger, los sistemas que nuestra Tanoa ya tiene, y
una capa de guerrilla que ataca y corta la carretera. Los apartados 1 a 9 están escritos para quien va a jugar y decidir;
del 10 en adelante, para quien lo construya.

| Apartado | Qué responde |
|---|---|
| [Estado](#estado-2026-12-30) | Qué está construido, qué no, y qué toca ahora |
| [1. Resumen](#1-resumen-en-una-página) | Qué es, qué cambia, qué está decidido |
| [2. Cómo leerlo](#2-cómo-leer-este-documento) | Palabras, procedencia y estados |
| [3. Una partida](#3-una-partida-de-principio-a-fin) | Qué vive el jugador |
| [4. El mapa](#4-el-mapa-la-cadena-de-bases) | Bases, distancias, puntos intermedios y qué recorrer antes |
| [5. Las reglas](#5-las-reglas-que-se-heredan) | Líneas, captura, puntos, despliegue, director, zona activa, apertura |
| [6. Los bandos](#6-los-bandos) | Quién lucha y cómo se distingue |
| [7. Guerrilla y carretera](#7-guerrilla-y-carretera) | Emboscadas, bloqueos, bombas, golpes, campamento |
| [8. Los sistemas de Tanoa](#8-los-55-sistemas-de-tanoa-dentro-del-modo) | Qué se queda, qué cambia, qué se apaga |
| [9. Dinero, guardado y victoria](#9-dinero-guardado-y-victoria) | Las tres reglas de fondo |
| [10. Presupuesto de IA](#10-presupuesto-de-ia-y-rendimiento) | Cuántos soldados y quién los cuenta |
| [11. Cómo se construye](#11-cómo-se-construye) | Archivos, ganchos, parámetros, mapa, registro |
| [12. Plan por pasos](#12-plan-por-pasos) | Qué trae la primera entrega, sus limitaciones, qué se recibe después y cómo se prueba |
| [13. Mejoras](#13-mejoras-que-añadiríamos) | Lo que añadiríamos, ordenado |
| [14. HAL, ALiVE y mods](#14-hal-nr6-alive-y-mods) | Por qué no se añaden los dos primeros, y qué mods de equipo hay |
| [15. Preguntas y decisiones](#15-preguntas-para-el-dueño-y-decisiones-nuestras) | Qué contestó el dueño, qué hemos decidido y qué falta por decidir |
| [16. Sin comprobar](#16-lo-que-no-está-comprobado) | Lo que nadie ha visto funcionar |

---

## Estado (2026-12-30)

**La primera entrega está construida e instalada (2026-12-29). Se ha jugado una sola vez, 22 minutos**, hasta la segunda oleada sobre la primera
línea (lo que se vio está en el apartado 16). El constructor arma el escenario entero, con sus seis
parches nuevos, y la lógica se ha ensayado fuera del juego con un motor de mentira. Eso demuestra que las piezas encajan, no que el modo
funcione: no dice nada de cómo se mueve la IA, de los fotogramas por segundo ni de lo que se ve en pantalla.

**La casa del cabecilla, más lejos (encargo 4A, instalado el 2026-12-30, sin jugar):** estaba a 619 m de Vagalala y ahora está a 2711 m, a 892 m de tu cuartel
([4.7](#47-la-casa-del-cabecilla)). Lo pidió el dueño: el pueblo invadido se metía en la pelea. Va en el parche `invasion_modo`. Lo revisó un tercero junto con
la carretera (R1) y no pidió cambios en esta parte.

**Cambio del 2026-12-30, instalado y sin jugar:** la guardia del cabecilla en la operación de apertura (7 guerrilleros, 12 mercenarios de
ION y 2 vehículos con ametralladora, [5.13](#513-la-operación-de-apertura)) y la posición adelantada, que ya no espera a que se vayan los
que quedan de esa guardia. Pasó una revisión independiente y sus arreglos; nadie lo ha visto en el juego.

**Segundo cambio del 2026-12-30, instalado y sin jugar:** las huellas de la guerrilla en los pueblos (coches y controles quemados, un coche de la
policía local quemado, un local saqueado y vecinos y funcionarios muertos, [7.10](#710-huellas-de-la-guerrilla-en-los-pueblos)), con su parámetro
de sala y su parche, `invasion_escenas`. Pasó una revisión independiente y sus arreglos; nadie lo ha visto en el juego.

**Tercer cambio del 2026-12-30, instalado y sin jugar:** la defensa mixta de los puntos: en cada base en disputa del enemigo hay insurgentes,
guerrilleros y mercenarios de ION, aliados entre ellos ([5.6](#56-el-director-cuántos-soldados-cuándo-y-dónde)), con su parámetro de sala,
`VIOC_INV_MEZCLA`. Cambia los parches `invasion_params`, `invasion_modo` e `invasion_director`. Pasó una revisión independiente y sus arreglos;
nadie lo ha visto en el juego.

**Cuarto cambio del 2026-12-30, instalado y sin jugar:** la represalia ([5.14](#514-la-represalia-el-ataque-a-tu-cuartel)). Al morir el cabecilla, los
suyos atacan tu cuartel (12 guerrilleros, 7 mercenarios de ION, 2 camionetas con ametralladora y un coche bomba), y la invasión empieza al
rechazarlos. Va en el parche `invasion_guerrilla`. Pasó dos revisiones independientes y sus arreglos; la última ronda de arreglos no la vio un
tercero. En el juego solo se vio empezar. **El dueño pidió quitarla ese mismo día: está apagada** (encargo 4B, aquí abajo).

**La carretera, en lugar de la represalia (encargo 4B, instalado el 2026-12-30, sin jugar):** al morir el cabecilla, por la causa que sea, la invasión empieza en el
acto y nadie ataca tu cuartel. Lo que hay ahora son camionetas con ametralladora, sin blindaje, en la carretera que va del cuartel a la primera base: dos
paradas en la orilla, que salen detrás de ti si pasas de largo conduciendo, y alguna más que puede salir por detrás ([5.15](#515-la-carretera-camionetas-al-acecho-y-persecución)). Se acaba al tomar la primera base, o a los 30 minutos. Va en el
parche `invasion_guerrilla`. Ha pasado dos revisiones de un tercero (R1 y su delta, R1b) y sus arreglos. Lo único que no ha visto un tercero es la última
ronda: la línea que impide que LAMBS esconda a la camioneta que te dispara, que propuso y probó el propio revisor, y un recuento en el registro. Falta verlo
en el juego.

**Primera partida con los cuatro cambios (2026-12-30, 41 minutos, con un reinicio de la misión en medio):** el registro no trae errores de los
guiones de la misión. Se vieron la guardia del cabecilla completa (las dos veces), la defensa mixta en Vagalala y el arranque de la represalia
(las dos veces). No llegaron a verse el final de la represalia, el coche bomba ni las huellas ya colocadas, que salen cuando la guerrilla se alza.

**Quinto cambio del 2026-12-30, instalado y sin probar:** la voz de los canales queda apagada en esta misión (parche `sin_microfono`; el chat
de texto sigue igual). Con el juego de Windows bajo CrossOver, la partida se cerró tres veces en el hilo que lee el micrófono, que el juego abre
por su cuenta al alojar; con la voz apagada antes de empezar, no lo abre. Sale de leer el ejecutable y los registros: falta verlo aguantar una
partida larga.

**Sexto cambio del 2026-12-30, instalado y sin probar:** un vigilante para los helicópteros de ataque que pides (parche `heli_attack`, también en
las otras tres misiones de Tanoa). En la partida de la mañana, los tres de un pedido se quedaron en el aire sin avanzar y la misión tardó cuatro
minutos en cancelarlo. Ahora mira cada pocos segundos si cada aparato se acerca al blanco: al que no, le repite la orden, luego se la da de otra
manera y, a la tercera, le cambia la tripulación; si sigue parado, lo retira en alrededor de un minuto y te devuelve su parte. No se sabe por qué
se quedaron parados: el vigilante deja en el registro el estado del piloto para averiguarlo si vuelve a pasar. Pasó dos revisiones independientes
fuera del juego; falta verlo en una partida.

| Pieza | Qué trae | Parche | Cómo está |
|---|---|---|---|
| Base | Tres cadenas de bases, líneas, captura por recuento, puntos y final, zona activa, despliegue, marcas y avisos, quién defiende los puntos, y dieciséis parámetros en la sala | `invasion_params`, `invasion_modo` | Construida. Pasó una revisión independiente y los fallos que encontró están corregidos |
| Director de oleadas | Escuadras a pie de los dos ejércitos, oleadas, unidades de base, alarmas y contraataques | `invasion_director` | Construido, revisado y corregido |
| Guerrilla y apertura | El cabecilla y su guardia, las camionetas de la carretera hasta la primera base, la alianza con el enemigo, emboscadas, bloqueos, bombas, golpes, coche bomba y durmientes. La represalia contra tu cuartel está hecha, y apagada | `invasion_guerrilla` | Construida. La carretera (encargo 4B), instalada el 2026-12-30, sin jugar: ha pasado dos revisiones de un tercero (R1 y su delta, R1b) y sus arreglos; sin revisar, solo la última ronda (una línea que propuso y probó el propio revisor, y un recuento del registro). Lo demás, revisado y corregido |
| ACE a medida | Una carpeta con 18 de los archivos de ACE, en lugar de ACE entero, y los ajustes que mantienen el juego como estaba | `invasion_ace` | Construido. Solo se carga con el archivo de arranque de esta misión ([14.1](#141-mods-de-equipo)) |
| Tienda | 171 artículos de equipo y 5 aeronaves nuevas para el jugador | `invasion_tienda` | Construida ([14.1](#141-mods-de-equipo)) |
| Huellas de la guerrilla | Coches y controles quemados, un coche de la policía local quemado, un local saqueado y vecinos y funcionarios muertos en los pueblos ([7.10](#710-huellas-de-la-guerrilla-en-los-pueblos)) | `invasion_escenas` | Construida, revisada y corregida. Instalada el 2026-12-30; nadie la ha visto en el juego |
| Sin micrófono | La voz apagada en los canales de bando, mando, grupo, vehículo y directo, antes de que el juego abra el micrófono | `sin_microfono` | Instalado el 2026-12-30, sin revisión independiente (no toca la IA, el dinero ni el final). Sin probar en el juego |

**Qué queda fuera de esta entrega:** los vehículos y los helicópteros con tropa, los apoyos del director, el equipo de élite que guarda una base,
los sucesos, el campamento de la guerrilla y jugar de defensor. La lista completa, con lo que se notará al jugar, está en
[12.3](#123-limitaciones-conocidas-de-la-primera-entrega).

**Qué toca ahora.** Una primera prueba corta y, después, una partida. Del arranque ya se sabe algo: con el archivo de arranque de esta misión el
juego llega al menú principal con sus 52 mods y con ACE y su DLL cargados, sin errores de ACE (registro del 2026-12-29). Los parámetros de la sala, las
órdenes de consola y los pasos de esa prueba están en `tools/vio_doc_params.md`, en el apartado de la misión de Invasión. Lo que tiene que
decidir el dueño está en [15.4](#154-decisiones-abiertas-para-el-dueño).

---

## 1. Resumen en una página

**Qué es.** Una guerra por líneas. Dos cuarteles, uno en cada extremo, y entre ellos una cadena de bases que se toman en
orden. El enemigo empieza con todas. Solo se lucha por una o dos bases a la vez, así que los soldados de los dos bandos se
juntan ahí en lugar de repartirse por la isla. Cada muerto cuesta un punto a su ejército, y pierde quien se queda sin puntos.

**Qué se juega en Tanoa.** Sales de una base militar, el radar Bravo, en lo alto del norte de la isla. Tu primera misión es capturar al
cabecilla de la guerrilla; muere en el intento, la guerrilla se levanta contra los pueblos y empieza la invasión de Colombia y Estados
Unidos. Son seis líneas y nueve bases: Vagalala; Tanouka y el ingenio de azúcar; la central eléctrica; el aeropuerto; Regina y Lobaka; y
al final la capital, Georgetown, con su puerto. Todas están unidas por carretera, como pidió el dueño. Mientras avanzas, la guerrilla
embosca vehículos, corta la carretera, entierra explosivos y ataca los pueblos recién tomados.

**Qué cambia respecto a la Tanoa de hoy.**

| Hoy (misión B) | En Invasión |
|---|---|
| 24 pueblos en juego en una caja de 10,3 x 10,8 km | 9 bases en 6,0 x 5,3 km (6 si se quitan las opcionales), y solo una parte en juego cada vez |
| Los soldados aparecen por toda la isla | Nadie aparece fuera de la **zona activa**: un círculo de 1200 m alrededor de cada base que se puede atacar ahora ([5.11](#511-la-zona-activa-nadie-aparece-fuera)) |
| Para volver al frente hay que recorrer la carretera, o pagar una base avanzada | Puedes desplegar en la **posición adelantada**, el mismo sitio, a unos 700 m de la base, del que salen tus escuadras ([5.4](#54-dónde-despliega-el-jugador)) |
| Cada escuadra de la IA elige sola el pueblo enemigo más cercano | Un director elige **una** base por ejército y manda oleadas de escuadras que salen juntas |
| Lo normal es ver menos de dos escuadras por pueblo (1,8 de media en el mayor grupo; es un cálculo sobre tres partidas grabadas que no se ha repetido) | Hasta 40 defensores y 60 atacantes a pie, todos dentro de la zona activa |
| Los pueblos se toman bajando un valor; un vehículo lleno cuenta como uno | Se cuentan hombres en 50 m; manda quien tenga más |
| Se gana por pueblos, capital o comandante | Se gana solo por puntos |
| Las emboscadas en carretera existen, pero solo al lado de una bomba, y nadie ha confirmado haberlas visto | Emboscadas también sin bomba, en puntos elegidos de la carretera de la línea que se ataca |
| Los bloqueos los pone el ejército enemigo y son objetos sin nadie | Bloqueos de la guerrilla con hombres |
| La partida se guarda | **No se guarda**, por decisión del dueño. A cambio se puede empezar en una línea más avanzada ([apartado 9](#9-dinero-guardado-y-victoria)) |

**Qué se conserva.** La tienda, el dinero, el arsenal, el comandante, el A-10, el Ghostrider, los helicópteros de ataque, los drones, las operaciones
especiales, los mercenarios, las voces y la ropa de selva. La tienda gana equipo y cinco aeronaves. La misión B y sus partidas guardadas no se tocan:
este modo es un escenario aparte.

**Qué está decidido.** El dueño contestó las nueve preguntas el 2026-12-28 ([15.1](#151-preguntas-y-respuestas-del-dueño-2026-12-28)).
Las que más cambian el diseño son tres: la campaña pasa por la capital, el aeropuerto, los pueblos grandes, el muelle, la central y la
fábrica, siempre por carretera; nadie aparece fuera de la zona activa, sin excepciones; y se puede desplegar en el punto intermedio del que
salen los aliados. Después aceptó ACE, solo para esta misión. Lo que queda por decidir está en
[15.4](#154-decisiones-abiertas-para-el-dueño), y nada de ello impide la primera partida.

**Lo que más dudas deja.** El tamaño: al ritmo de la única partida que se midió, en otro juego, la campaña entera son unas 6,6 horas y no se
guarda. Y el rendimiento: hoy la misión de Colombia se movió entre 15 y 27 fotogramas por segundo ([10.4](#104-fotogramas)).

---

## 2. Cómo leer este documento

### Palabras

| Palabra | Qué quiere decir aquí |
|---|---|
| Cadena / campaña | La lista ordenada de líneas entre dos cuarteles. Hay tres en el archivo de mapa; la que se juega por defecto es la «campaña 1» |
| Línea | Una etapa de la cadena: una base, o dos en paralelo. Se numeran **en el orden en que se atacan**: la 1 es la primera que ataca el invasor y la última es la pegada al cuartel del defensor |
| Base | Un lugar que se toma. Tiene un centro, y casi todo se mide desde ese centro |
| Base opcional | La segunda base de una línea (ingenio, Lobaka, puerto). Se puede quitar en la sala para acortar la partida |
| Cuartel | La base fija de cada ejército, en un extremo. No se puede tomar |
| Invasor / defensor | El invasor empieza solo con su cuartel; el defensor, con todas las bases. El invasor es siempre Colombia, tu ejército |
| Base en disputa | La que el otro ejército puede atacar **ahora mismo**. Cuando el invasor avanza hay dos frentes pegados: lo que ataca y lo que acaba de tomar, que el defensor puede recuperar |
| Zona activa | La unión de los círculos de 1200 m alrededor de las bases en disputa. Fuera de ella el modo no crea a nadie |
| Punto intermedio | Sitio fijo entre dos bases, oculto desde la base que se ataca, donde aparecen los soldados. Cada base tiene los del invasor (del lado por el que se llega) y los del defensor (por detrás) |
| Posición adelantada | El punto intermedio del invasor cuando lo usas **tú** para desplegar |
| Tramo | La carretera entre un cuartel y una base, o entre dos bases vecinas |
| Cabecilla | El jefe de la guerrilla. Su captura es la primera operación de la partida |
| Director | La parte del programa que decide, cada 10 s, qué soldados llegan, en qué punto intermedio aparecen y a dónde van |
| Escuadra | Grupo de 6 soldados de la IA |
| Oleada | Varias escuadras que se reúnen y salen juntas |
| Unidad de base | Los 6 soldados que guardan una base en disputa (la guarnición) |
| Tope 40/60 | Máximo de soldados a pie vivos: 40 del defensor y 60 del invasor |
| Bando | Arma 3 tiene tres bandos armados: Oeste (tú), Este (el ejército enemigo) y un tercero, `resistance`, que aquí es la guerrilla. Los civiles van aparte |
| Suceso | Algo distinto del ataque normal, uno a la vez: infiltrados, un asalto en helicóptero |
| IED | Bomba casera en la carretera |
| Durmiente / halcón | Civil que esconde una pistola / civil que delata la posición del jugador |
| ION | La empresa de mercenarios que trabaja para la narcoinsurgencia |
| BECTI | La misión de base sobre la que está hecho todo (VIO-BECTI-CW 2.0.6): tienda, cuartel, comandante, dinero |
| Misión B | Nuestra Tanoa actual con Colombia: carpeta `VIOBECTICW_COL_tanoa`, 76 parches sobre BECTI |
| Registro | El archivo `.rpt` donde el juego y el modo escriben lo que hacen |

### De dónde sale cada cosa

- **INV L530** es la línea 530 del documento `MODO_INVASION_Arma3.md`, la descripción completa del modo de Reforger. Aquí se
  resume; allí está el detalle, el motivo y las constantes. Es un documento **local, que no está en este repositorio**.
- **Cuidado al comparar las líneas:** el documento de Reforger las cuenta al revés, con la L1 pegada al cuartel del defensor. Aquí la 1 es
  la primera que se ataca, como en el código.
- **Un nombre `VIOC_algo.sqf`** es un archivo de nuestra misión de Tanoa. Su parche está en `tools/vio_patches/`.
- **Medido en los datos** quiere decir calculado sobre los archivos del mapa (relieve, casas, carreteras), no visto en el juego.
- **Propuesta** es algo que no existe en ninguno de los dos sitios. Los números de una propuesta son nuestros.

También resume varios informes de trabajo que tampoco se publican. Se puede leer sin ninguno de ellos.

### Estados

| Estado | Qué garantiza |
|---|---|
| Jugado en Reforger | Funcionó allí, en otro juego y otro mapa. En Arma 3 está sin probar |
| Reforger, sin jugar | Está escrito en aquel modo, pero nadie lo había visto en una partida cuando se redactó su documento |
| Tanoa, bien | El dueño dijo que funciona |
| Tanoa, visto | Hay una nota de haberlo visto en una partida |
| Tanoa, sin confirmar | Estuvo encendido en partidas largas, pero ninguna nota dice que se viera funcionar |
| Tanoa, sin probar | Se instaló después de esas partidas |
| Propuesta sin probar | Idea o número de este documento |
| Construido, sin probar | Está escrito en los parches de la primera entrega y pasa las comprobaciones fuera del juego. Nadie lo ha visto en una partida |
| Sin construir | Solo diseño. Dice en qué paso llega ([apartado 12](#12-plan-por-pasos)) |

Las tablas de los apartados 5 y 8 dicen de dónde viene cada regla y si funcionó **allí**. Aquí, todo lo de la primera entrega está construido y sin
probar; lo que no lo está lleva escrito «sin construir».

---

## 3. Una partida de principio a fin

El orden y las reglas son los del modo de Reforger, con la apertura y la zona que pidió el dueño. Los minutos son orientativos: allí cada
base costó entre 15 y 63 minutos, y no hay ninguna medida en Tanoa. Los textos en pantalla van sin acentos porque así los escribe la
misión.

**Antes de empezar.** Eliges plaza en el lado de Colombia y Estados Unidos. En la sala puedes cambiar los topes de soldados, los puntos y
cuánta guerrilla quieres. Si no tienes seis horas, puedes quitar las bases opcionales o empezar en una línea más avanzada.

**Minuto 0. Base de radar Bravo.** Un recinto militar vallado, en una meseta a 350 m de altura. El mapa enseña nueve bases, todas del
enemigo, y dos números arriba: 500 para ti y 1800 para ellos. Compras equipo y un vehículo, como hoy.

**La primera operación. El cabecilla.** El jefe de la guerrilla se esconde en una casa de la aldea de Nasua, a 900 m del radar, ladera abajo y del lado
contrario a Vagalala, con siete guerrilleros, doce mercenarios de ION y dos vehículos con ametralladora. Vas a por él a pie, en vehículo o en helicóptero, y tienes 18 minutos. No sale vivo: cae en el asalto o se pega un
tiro, cuando llegas hasta él o cuando se acaba el tiempo. Un aviso lo cuenta y dice qué viene: `El cabecilla se pego un tiro antes de que lo
cogieran. La guerrilla se levanta contra los pueblos. Empieza la invasion: ataca Vagalala.`

**La vuelta.** Nadie ataca tu cuartel. Vuelves a él a pie, en helicóptero o reapareciendo, y eliges cómo ir al frente. Unos segundos después del primer aviso,
en cuanto hay una puesta, llega otro: `La carretera a Vagalala no es segura: hay camionetas artilladas. Ve despacio y mira las orillas.`

**La invasión. Vagalala.** Tus escuadras aparecen a 720 m al norte del pueblo, en un pliegue del terreno que el pueblo no ve, y se juntan. Tú puedes
desplegar en ese mismo sitio: sale elegido en el menú como `Posicion adelantada - Vagalala`. Tres minutos después salen cinco escuadras a la vez:
`Sale la oleada 1 hacia Vagalala, 5 escuadras. Entra con ella.` En el centro del pueblo se cuenta: `Atacantes 9 | Defensores 6`. Con tres hombres de
ventaja tarda algo más de minuto y medio; con doce, 30 segundos.

**La carretera.** Si prefieres bajar en un blindado, son 3,3 km desde el radar, casi todos de tierra y con cuestas fuertes. Desde que murió el
cabecilla ya no es un paseo: hasta que cae Vagalala hay dos camionetas con ametralladora paradas en la orilla. Si pasas de largo conduciendo, salen detrás de ti,
una cada vez y sin otro aviso; en los viajes siguientes puede salir otra por detrás, y esa sí avisa (`Te persiguen por la carretera, desde atras.`). Pasado el primer cuarto de hora puede haber además un bloqueo con hombres, una bomba enterrada o gente entre los árboles. `Emboscada en la ruta a Vagalala: te
disparan desde el oeste. Baja del vehiculo, cubrete y rodealos.` Son entre cuatro y seis. Si los aguantas dos o tres minutos, se retiran a la selva.

**Cae Vagalala.** Ganas 250 puntos y ellos pierden 50. Desde ese momento puedes desplegar en el pueblo. Llegan seis soldados para
guardarlo, porque el enemigo lo puede recuperar, y la guerrilla empieza a castigarlo: un coche que viene muy deprisa, un grupo que entra
disparando, un vecino que saca una pistola. `Revisa las casas de Vagalala: puede quedar gente armada entre los civiles.`

**Segunda línea. Tanouka y el ingenio.** Dos bases a la vez, a 763 m una de otra. Tu ejército va a la que tú vayas. Una es la entrada de un
pueblo; la otra, una fábrica con naves y tuberías donde se pelea a corta distancia.

**Tercera y cuarta. La central y el aeropuerto.** El camino gira al sur. La central es un patio entre tanques de combustible. El aeropuerto
es campo abierto, y cuando es tuyo tienes dónde rearmar aeronaves a mitad de la guerra. Un aviso dice que la guerrilla ha cortado un tramo:
puedes despejarlo, rodearlo por la selva o dejarlo.

**Quinta. Regina y Lobaka.** Otra vez dos bases. A Regina se llega casi entera por asfalto; a Lobaka, por una pista de tierra entre la
selva.

**Sexta. Georgetown y su puerto.** La capital: calles entre edificios altos, controles con ametralladoras y los mercenarios de ION. Cuando
caen las dos bases, al defensor se le dejan como mucho 100 puntos: sigue luchando por recuperarlas, pero el final ya está cerca.

**El final.** Un ejército llega a cero. Aparece el parte durante 15 s (quién gana, puntos, bases y tiempo) y después la repetición de la
guerra que ya tiene Tanoa.

**Los puntos en esa partida, con bajas inventadas** para que se vean todas las reglas del [apartado 5](#5-las-reglas-que-se-heredan):

| Qué pasa | Bajas defensor / invasor | Defensor | Invasor | Regla que actúa |
|---|---|---|---|---|
| Empieza | | 1800 | 500 | 6 líneas x 300; 500 fijos |
| Cae Vagalala (línea 1 entera) | 110 / 80 | 1640 | 670 | +250 / −50. Mínimo 1500: tiene más |
| Cae el ingenio | 120 / 90 | 1470 | 830 | La línea 2 no está entera |
| Cae Tanouka (línea 2 entera) | 130 / 100 | 1290 | 980 | Mínimo 1200: tiene más |
| Cae la central (línea 3 entera) | 260 / 170 | 980 | 1060 | Mínimo 900: tiene más |
| Cae el aeropuerto (línea 4 entera) | 340 / 230 | 590 → **600** | 1080 | Reservas: se le sube a 600 |
| Cae Lobaka | 80 / 70 | 470 | 1260 | La línea 5 no está entera |
| Cae Regina (línea 5 entera) | 90 / 80 | 330 | 1430 | Mínimo 300: tiene más |
| Cae el puerto | 60 / 60 | 220 | 1620 | La línea 6 no está entera |
| Cae Georgetown (línea 6 entera) | 60 / 70 | 110 → **100** | 1800 | Última defensa: se le recorta a 100 |
| El defensor pierde 100 hombres más | 100 / 80 | 0 | 1720 | Gana el invasor |

---

## 4. El mapa: la cadena de bases

Hay tres cadenas en el archivo de mapa y una se elige en la sala. Los apartados 4.1 a 4.3 describen la que se juega por defecto, la
**campaña 1**; las otras dos se comparan en [4.5](#45-las-tres-cadenas). Todo está medido en los datos del mapa (relieve, casas,
carreteras); **nadie lo ha recorrido en el juego**.

### 4.1 Las nueve bases y los dos cuarteles

En el orden en que se atacan. «Centro» es el punto que manda en este modo; «pueblo de BECTI», el que tiene hoy la misión.

| Línea | Base | Centro | Pueblo de BECTI | Qué hay en los 50 m | Avisos |
|---|---|---|---|---|---|
| — | **Cuartel del invasor**, base de radar Bravo | [11101,11501] | `Comms Bravo`, dentro del recinto | Recinto vallado de unos 270 x 150 m en una meseta a 350 m: radar, 12 antenas, 3 naves, garita y contenedores. No tiene barracones | Radio libre de 27 a 30 m. El asfalto está a 1555 m |
| **1** | **Vagalala** | [10991,9660] | `Vagalala`, a 43 m | Calle central de un pueblo en alto: 14 edificios, 11 % de pendiente; asfalto a 2 m | Está despejado: ve venir a quien llega por el norte y el oeste |
| **2** | **Tanouka (salida este)** | [9142,10116] | `Tanouka`, a 237 m | Patio vallado con dos naves y garita junto a la carretera; 3 edificios, 8 % | El círculo pisa un patio y campo abierto, no la plaza. El pueblo queda entre las dos bases de la línea |
| **2** | **Ingenio Tanoa Sugar Company** (opcional) | [8390,10244] | **No existe** | Dentro de la fábrica, entre la nave de molienda, cobertizos y tuberías altas; 26 edificios, 0 % | Tuberías y techos ocupan el 44 % del círculo. ¿Se mueve la IA ahí dentro? |
| **3** | **Central eléctrica de diésel** | [7425,8525] | `Diesel Power Plant`, a 36 m | Patio entre tanques y tuberías; 17 edificios, 0 %; asfalto a 12 m | ¿Se mueve la IA entre las tuberías? |
| **4** | **Aéroport de Tanoa** | [6822,7388] | `Aeroport de Tanoa`, a 88 m | Rotonda de la terminal, con contenedores; 7 edificios, 2 %; asfalto a 6 m | Mucho campo abierto alrededor |
| **5** | **Regina** | [5113,8716] | `Regina`, a 14 m | Plaza con tiendas; 14 edificios, 5 %; asfalto a 83 m | Quien vuelve del norte tiene poco terreno oculto |
| **5** | **Lobaka** (opcional) | [6129,8641] | `Lobaka`, a 73 m | Caserío en una loma; 11 edificios, 12 % | Solo llega una pista de tierra; asfalto a 812 m. ¿Suben los blindados? |
| **6** | **Georgetown** | [5790,10620] | `Georgetown`, a 252 m | Cruce del centro, entre edificios altos, oficinas y tiendas; 9 edificios, 3 %; asfalto a 3 m | El pueblo de BECTI cae en una ladera que no sirve |
| **6** | **Georgetown Port** (opcional) | [5210,10040] | `Georgetown Port`, a 55 m | Esquina oeste del puerto: garita, oficinas y contenedores, con el muelle al norte; 8 edificios, 8 % | El mar cierra el norte: se llega a pie por 16 de 24 direcciones |
| — | **Cuartel del defensor**, Nicolet | [6525,12716] | — | Llano a las afueras de Nicolet, junto a una pista de tierra | Radio libre de 32 m, 72 % llano |

Cuatro cosas que conviene saber:

- **`Comms Bravo` se apaga.** Es un pueblo de BECTI en [11043,11554], dentro del recinto del cuartel. Solo entran en juego los pueblos de la
  cadena, así que este queda fuera.
- **El ingenio no es pueblo de BECTI.** El modo usa la lógica de otro pueblo que no se juega (`Port-Boise`, en la otra punta de la isla), la
  lleva a la fábrica al arrancar y le cambia el nombre. En el código se llama «pueblo prestado». Sin probar en el juego.
- **Tanouka tiene dos centros posibles.** Con el ingenio en juego se usa la salida este, para dejar 763 m entre las dos bases. Si se quitan
  las opcionales, la base pasa a la plaza, [8926,10164]: 14 edificios en los 50 m y un pueblo de verdad alrededor.
- **El centro de Georgetown se ha movido.** En la primera versión de este documento estaba en [5720,10075]; ahora está 550 m más al norte para
  que quepa el puerto, que queda a 820 m. La cadena corta conserva el antiguo.

Vagalala y Lobaka **no** están en la lista de 24 pueblos que usa hoy la misión B, y el ingenio en ninguna: el modo lleva su propia lista.

### 4.2 Distancias

| Tramo | En recta | A pie | Por carretera | Firme y cuesta máxima | Nota |
|---|---|---|---|---|---|
| Radar Bravo – Vagalala | 1844 | 2278 | 3278 | 2882 m de tierra; 21 % | Cruza el puente [10841,9979]. Es la bajada de la montaña |
| Vagalala – Tanouka | 1904 | 2044 | 2079 | Asfalto; 15 % | |
| Vagalala – Ingenio | **2666** | 2844 | 2977 | Asfalto; 15 % | Pasa de 2400. Se puede atacar antes Tanouka, a 763 m |
| Tanouka – Central | 2341 | 2661 | 3210 | Asfalto; 7 % | |
| Ingenio – Central | 1971 | 2160 | 2939 | Asfalto; 7 % | |
| Central – Aeropuerto | 1287 | 1395 | 1579 | Asfalto; 7 % | El más corto |
| Aeropuerto – Regina | 2164 | 2550 | 2736 | Casi todo asfalto; 6 % | |
| Aeropuerto – Lobaka | 1432 | 1546 | 2006 | 1375 m de tierra; 15 % | |
| Regina – Georgetown | 2021 | 2253 | 3523 | Casi todo asfalto; 6 % | Por la costa |
| Regina – Puerto | 1328 | 1509 | 2472 | Casi todo asfalto; 5 % | |
| Lobaka – Georgetown | 2008 | 2250 | 4562 | 981 m de tierra; 10 % | |
| Lobaka – Puerto | 1674 | 1904 | 3511 | 981 m de tierra; 10 % | |
| Georgetown – Nicolet | 2221 | 2545 | 3860 | Casi todo asfalto; 9 % | Cruza el puente de Saint-Julien. El 16 % de la carretera queda fuera de la zona activa |
| Puerto – Nicolet | **2982** | 3539 | 4876 | Casi todo asfalto; 9 % | Pasa de 2400. Es solo la retirada del enemigo |

Dentro de cada línea: Tanouka – ingenio, 763 m; Regina – Lobaka, 1019 m; Georgetown – puerto, 820 m. Todas las separaciones superan el
mínimo práctico de 750 m (INV L447-488).

**Por qué importa el 2400.** Con el radio por defecto, 1200 m, los círculos de dos bases a menos de 2400 m se tocan y la zona activa no tiene
huecos entre ellas. Los dos tramos que se pasan no dejan a nadie en el vacío: en la línea 2 la zona la completa Tanouka, y la carretera
entera sigue dentro; el otro es la retirada del enemigo desde el puerto, que no se juega.

**Dónde se atasca la gente.** Hay dos cuellos de botella en la carretera: el puente de tierra [10841,9979], de 21 m, entre el radar y
Vagalala; y el de Saint-Julien [5862,10928], de 143 m con sus rampas, por el que pasa todo refuerzo enemigo con vehículo en la última línea.
A pie, el río de Saint-Julien se vadea, según el cálculo. La bajada a pie desde el radar tiene un paso del 70 % en [11228,11468].

### 4.3 Puntos intermedios y claros de helicóptero

Es la pieza que hace posible lo que pidió el dueño: no volver a recorrer toda la carretera. Cada base tiene dos puntos por ejército, el
principal y el de repuesto. Con el invasor atacando una línea, sus escuadras salen en los puntos del invasor de las bases de esa línea, y los
defensores en los puntos del defensor de esas mismas bases. Cómo se usan está en [5.6](#56-el-director-cuántos-soldados-cuándo-y-dónde).

| Línea | Base | Invasor: principal | De repuesto | Defensor: principal | De repuesto |
|---|---|---|---|---|---|
| 1 | Vagalala | [11071,10375], 720 m al N | [10786,10308], 680 m | [10134,9733], 860 m al O | [10311,9682], 680 m |
| 2 | Tanouka | [9716,9942], 600 m al E | [9842,9821], 760 m | [8361,9755], 860 m al SO | [8488,9931], 680 m |
| 2 | Ingenio | [8965,10567], 660 m al NE | [9043,10707], 800 m | [8158,9499], 780 m al S | [8237,9643], 620 m |
| 3 | Central | [7953,9126], 800 m al NE | [7933,8947], 660 m | [7171,7894]\*, 680 m al S | [7333,7771], 760 m |
| 4 | Aeropuerto | [7312,7915]\*, 720 m al NE | [7100,7986], 660 m | [5995,7535], 840 m al O | [6144,7436], 680 m |
| 5 | Regina | [5434,8116], 680 m al SE | [5470,7956], 840 m | [5539,9220], 660 m al NE | [5719,9239], 800 m |
| 5 | Lobaka | [6729,8321], 680 m al SE | [6889,8333], 820 m | [5712,9276], 760 m al NO | [5890,9363], 760 m |
| 6 | Georgetown | [5695,9967], 660 m al S | [5949,9918], 720 m | [5541,11317], 740 m al N | [6403,10998], 720 m |
| 6 | Puerto | [5639,9487], 700 m al SE | [4823,9530], 640 m | [5569,11016]\*, 1040 m al N | [5817,10463], 740 m |

Los puntos principales no se ven desde ninguno de los 9 sitios de la base que se miraron (el centro y ocho a 35 m). A casi todos los tapa el
terreno; a los tres del asterisco, **solo las casas**, y eso es más flojo: el cálculo trata cada casa como un bloque de 5 m.

Tres detalles medidos en los datos:

- **Los del defensor de la central y los del invasor del aeropuerto casi coinciden**, a 142 m. No se estorban porque los puntos del defensor
  de una base tomada no se usan mientras siga tomada: con la central en tus manos, ese sitio solo lo usas tú.
- **El de repuesto puede quedar cerca del principal.** Entre los del invasor hay de 160 a 290 m, salvo en el puerto (817 m). Si tú estás en la
  posición adelantada, tus escuadras tienen que salir por un puesto más lejano o por el otro punto, y a 160 m es fácil que lo veas. Si lo ves todo,
  no sale nadie en ese turno ([5.6](#56-el-director-cuántos-soldados-cuándo-y-dónde)).
- **El del puerto está más lejos de lo normal**, a 1040 m, porque los sitios más cercanos caían en medio de Georgetown. Su repuesto,
  [5817,10463], queda a 159 m del centro de la capital: con Georgetown en tus manos casi nunca servirá, porque habrá soldados tuyos cerca.

**Claros de helicóptero**, uno por lado. Son los que se recomiendan; el modo los usará en el paso 10.

| Línea | Base | Claro del invasor | Radio libre | Claro del defensor | Radio libre |
|---|---|---|---|---|---|
| 1 | Vagalala | [11024,10209], a 550 m | 27 m | [10776,10139], a 525 m | 27 m |
| 2 | Tanouka | [9456,10685], a 650 m | 23 m | [8380,9871], a 800 m | 19 m |
| 2 | Ingenio | [8860,10530], a 550 m | 34 m | [8219,9939], a 350 m | 30 m |
| 3 | Central | [7609,8852], a 375 m | 16 m, justo | [7396,8101], a 425 m | 32 m |
| 4 | Aeropuerto | [7071,7732], a 425 m | 35 m | [7003,7688], a 350 m | 39 m |
| 5 | Regina | [5538,8732], a 425 m | 22 m | [5848,9190], a 875 m | 30 m |
| 5 | Lobaka | [6457,8459], a 375 m | 34 m | [6090,9064], a 425 m | 25 m |
| 6 | Georgetown | [5800,10295], a 325 m | 15 m, justo | [5506,11001], a 475 m | 31 m |
| 6 | Puerto | [5001,9825], a 300 m | 32 m | [5472,11005], a 1000 m | 30 m |

También hay calculadas zonas de reunión a 400-600 m de cada base, como en Reforger. En la primera entrega no se usan: la oleada se junta en el
propio punto intermedio, que ya está oculto.

### 4.4 Por qué este recorrido y en este sentido

**Lo que pidió el dueño** ([pregunta 4](#151-preguntas-y-respuestas-del-dueño-2026-12-28)): la capital, los aeropuertos, los pueblos grandes,
quizá un muelle, la energía eléctrica y el pueblo grande del centro que tiene una fábrica, sin usar bases que no estén unidas por un puente.
Y salir de una base militar.

**Qué queda fuera por no tener carretera.** La isla principal y la del Sureste forman una sola red. Tuvanaka, Ravi-ta, y Katkoula con Balavu
tienen redes sueltas: no se usan. La del Sureste sí está unida, por un puente de 599 m, pero su pista y su puerto quedan a entre 13 y 17 km
por carretera de la capital; añadirlos alargaría la campaña más de lo que ya es. Por eso hay **un** aeropuerto y no dos.

**Por qué se sale del norte.** En la costa sur y en la isla del Sureste no hay ningún recinto militar aprovechable. Los dos que sirven están en
las montañas del norte: el radar Bravo, con sitio, y el radar Alpha, más inclinado y con peor carretera. El mejor recinto del mapa, las
oficinas militares de Saint-Julien, está a 437 m del centro de Georgetown: no puede ser la salida de una campaña que acaba allí.

**El sentido va con la cadena.** El invasor es siempre Colombia y cada cadena dice de dónde sale y a dónde llega. No hay un parámetro para
invertirla: si algún día se quiere al revés, es otra entrada en el archivo de mapa.

### 4.5 Las tres cadenas

Se elige con `VIOC_INV_CADENA`.

| | **0. Campaña 1 (por defecto)** | 1. Corta del oeste | 2. Campaña 2 |
|---|---|---|---|
| Recorrido | Radar Bravo, Vagalala, Tanouka e ingenio, central, aeropuerto, Regina y Lobaka, Georgetown y puerto | Costa sur, Lami, aeropuerto y central, Regina y Lobaka, Georgetown | Costa sur, Lami, aeropuerto y central, Regina y Lobaka, Georgetown y puerto, barrio del ingenio, Tanouka |
| Líneas / bases | 6 / 9 (6 sin opcionales) | 4 / 6 (4 sin opcionales) | 6 / 9 (6 sin opcionales) |
| Tamaño | 6,0 x 5,3 km | 4,6 x 5,3 km | 4,9 x 5,2 km |
| Duración estimada | 6,6 h (2,2 a 9,4); sin opcionales, 4,4 h | 4,4 h (1,5 a 6,3); sin opcionales, 2,9 h | 6,6 h (2,2 a 9,4); sin opcionales, 4,4 h |
| Cuartel del jugador | **Militar de verdad** (radar Bravo) | Llano sin edificios, [9742,6589]; hay que montarlo | El mismo llano |
| Cuartel enemigo | Llano junto a Nicolet | Llano junto al almacén de madera, [5606,11858] | **Militar de verdad** (radar Alpha, [9966,11798]) |
| Final | La capital y su puerto | La capital, sin el puerto | Tanouka |
| De la lista del dueño falta | Nada, con un solo aeropuerto | El puerto, Tanouka y la fábrica | Nada; la fábrica entra por su barrio obrero |
| Lo peor | Es larga, y se baja del radar por 2,9 km de tierra | No sale de una base militar | La capital cae a mitad; el último cuartel está a 5,7 km de carretera de la última base |

La **corta del oeste** es la cadena que describía la primera versión de este documento, con las mismas seis bases y los mismos cuarteles,
contada desde el sur. Queda como la opción para una tarde.

**De dónde sale la duración, y lo poco que vale.** De multiplicar el número de bases por 44 minutos, la media de **una sola partida, en otro
juego y otro mapa** (5 bases en 219 minutos; la más rápida costó 15 y la más lenta 63). Aquí los tramos son más largos, pero la posición
adelantada ahorra viajes. Es el dato más flojo de todo el documento.

**Lo que se descartó.** Una cadena por la costa norte hasta la capital: deja fuera el aeropuerto grande, la central y la fábrica, y el primer
tramo son 6,1 km de carretera para 1,7 en recta.

### 4.6 Qué recorrer en el juego antes de la primera campaña

El modo ya está construido, pero las bases son datos: cambiar una sigue costando poco. En un vehículo, sobre la Tanoa de hoy, por orden de
importancia:

1. **La bajada del radar**, de [11101,11501] a Vagalala: 3,3 km, 2,9 de ellos de tierra, con cuestas del 21 %. ¿Baja un blindado sin volcar?
   ¿La baja un vehículo conducido por la IA? Es el tramo con más dudas de toda la campaña.
2. **El recinto del radar Bravo**: ¿caben el cuartel, una fila de vehículos y un helicóptero? El mayor claro tiene de 27 a 30 m de radio.
3. **Los puentes** [10841,9979] y de Saint-Julien [5862,10928]: ¿los cruza un grupo de vehículos de la IA sin atascarse?
4. **La central y el ingenio**: ¿se mueve la IA entre las tuberías? ¿Se puede pelear ahí o es un laberinto?
5. **Georgetown** [5790,10620]: ¿se puede pelear en la calle? ¿Se entra en los edificios? ¿Y en la esquina del puerto?
6. **La casa del cabecilla**, [11406,12339] ([4.7](#47-la-casa-del-cabecilla)): ¿se puede entrar? ¿Gusta la aldea? ¿Se oye o se ve algo de Vagalala desde allí?
7. **Tanouka**: ¿vale la salida este como base, o se echa de menos la plaza?
8. **Lobaka**: ¿suben los blindados por la tierra?
9. **Los puntos intermedios**, sobre todo los tres que solo tapan las casas: ponte en el centro de la base y mira hacia ellos.
10. **En general**: ¿las distancias se sienten bien? ¿Sobra o falta alguna base?

### 4.7 La casa del cabecilla

La primera operación ocurre en un edificio cerca de tu cuartel y **lejos del pueblo invadido**. El modo toma **el más cercano al cuartel del invasor**
que encuentre en el mapa y que caiga en la zona activa: es siempre el primero de cada cadena; el otro es de repuesto, por si el juego no encuentra ese edificio.

| Cadena | Sitio | Qué es | Desde la primera base | Desde el cuartel |
|---|---|---|---|---|
| **Campaña 1** | [11406,12339] | Casa pequeña a la entrada de la aldea de Nasua, en la ladera | 2711 m de Vagalala | 892 m en recta, 1,1 km a pie cuesta abajo, 6,6 km por carretera |
| Campaña 1, repuesto | [11368,12362] | Cabaña de la misma aldea | 2728 m | 902 m |
| **Las otras dos** | [10654,6631] | Tienda de dos plantas junto a un cruce, a las afueras de Kotomo | 2877 m de Lami | 913 m en recta, 1,2 km a pie o por asfalto |
| Las otras dos, repuesto | [10655,6611] | Casa pequeña en el patio de detrás, a 20 m | 2885 m | 914 m |

**La regla**, y de dónde sale cada número:

| Regla | Por qué |
|---|---|
| A 1600 m o más de toda base enemiga | Sus drones llegan a 1500 m; se suman los 45 m que se aparta su unidad del centro y los 55 m que ocupa la guardia de la casa |
| A 1000 m o más de los puntos de los que salen los defensores, y a 150 m de los tuyos y de los de la guerrilla | Que nadie aparezca encima de la operación |
| Entre 600 y 945 m de tu cuartel | Ni pegada a él, ni fuera de su círculo, que mide 1000 m como mínimo |
| Tapada por el terreno desde todo el cuartel y desde la primera base | A menos de 900 m, lo que ves no aparece. Y desde el cuartel no se le puede disparar |
| Con un camino a 80 m o menos, y sin pasar a menos de 1000 m de la primera base por carretera | Que se pueda ir en vehículo |
| Con 6 sitios o más dentro, y suelo seco | El cabecilla va dentro; los 2 vehículos, fuera |

**Lo que se perdió:** la casa ya no está sola en la selva. En la campaña 1 no hay ninguna vivienda aislada que cumpla lo demás, así que está en una aldea de 21
viviendas. Está vacía: ni Nasua ni Kotomo entran en juego en estas cadenas, así que no tienen guarnición ni vecinos.

**Con la zona activa en 800 m también hay operación de apertura**: el círculo de tu cuartel no baja de 1000 m, para que quepan la casa y su guardia
([5.11](#511-la-zona-activa-nadie-aparece-fuera)).

**Antes** estaba en una nave a 619 m de Vagalala y a 111 m del punto del que salen tus escuadras. En las dos partidas del 2026-12-30, los drones de
Vagalala salieron contra tus aeronaves y los que bajaban en paracaídas, y el pueblo montó un antiaéreo y una ametralladora por esas aeronaves.

**¿Se puede entrar?** Según los modelos del juego, sí: la casa pequeña y la cabaña tienen 9 posiciones interiores, y la tienda, 12.
El modo pone al cabecilla dentro y bajo techo si puede, y pegado al edificio si no. En el juego no lo ha visto nadie.

---

## 5. Las reglas que se heredan

Resumen con números. El detalle y el motivo de cada regla están en el documento de Reforger, en la línea citada. Salvo que se
diga otra cosa, todo está **jugado en Reforger** y sin probar en Arma 3. Lo que cambia por lo que ha pedido el dueño está sobre todo en 5.4,
5.6, 5.11 y 5.13.

### 5.1 Quién puede atacar qué

**Qué ve el jugador.** Una o dos bases marcadas. Si entra en otra, no pasa nada con ella y un aviso le dice cuál falta.

**Regla** (INV L530-571). El invasor puede atacar una base de una línea si tiene **todas** las de la línea anterior;
para la primera, basta con su cuartel. El defensor puede atacar con la regla espejo, y así recupera lo perdido. Se mira con
el estado del momento: si a un ejército le quitan una base de su espalda, deja de poder atacar en ese instante. Quien no puede
atacar una base **no cuenta** en ella: ni la toma ni estorba, tampoco el jugador.

**Campaña 1**, tomando las bases en este orden:

| Bases del invasor | Puede atacar | El defensor puede recuperar |
|---|---|---|
| ninguna | Vagalala | nada |
| Vagalala | Tanouka e ingenio | Vagalala |
| + Tanouka | Ingenio | Tanouka; Vagalala ya no |
| + Ingenio | Central | Tanouka e ingenio |
| + Central | Aeropuerto | Central; Tanouka e ingenio ya no |
| + Aeropuerto | Regina y Lobaka | Aeropuerto; la central ya no |
| + Regina | Lobaka | Regina; el aeropuerto ya no |
| + Lobaka | Georgetown y puerto | Regina y Lobaka |
| + Georgetown | Puerto | Georgetown; Regina y Lobaka ya no |
| + Puerto | nada: las tiene todas | Georgetown y puerto |

**Corta del oeste:**

| Bases del invasor | Puede atacar | El defensor puede recuperar |
|---|---|---|
| ninguna | Lami | nada |
| Lami | Aeropuerto y Central | Lami |
| + Aeropuerto | Central | Aeropuerto; Lami ya no |
| + Central | Regina y Lobaka | Aeropuerto y Central |
| + Regina | Lobaka | Regina; Aeropuerto y Central ya no |
| + Lobaka | Georgetown | Regina y Lobaka |
| + Georgetown | nada: las tiene todas | Georgetown |

Estas dos tablas son la prueba de aceptación de la regla.

**Con dos bases abiertas** (INV L587-598), el ejército del jugador va a la que tenga al jugador a menos de 500 m; si no hay
ninguna, a la más cercana a lo que ya es suyo. Cambia si el jugador lleva 60 s a menos de 350 m de la otra. El ejército sin jugadores va también a
la más cercana a lo suyo, y no cambia mientras la pueda atacar.

**Qué cambia en Tanoa.** Nada en la regla. Sustituye al sistema de frente de hoy (`VIOC_front_line.sqf`), que decide por distancia
de 2500 m y deja contar al jugador en cualquier pueblo.

### 5.2 Cómo cae una base

**Qué ve el jugador.** Una barra de progreso y cuántos hay de cada bando. Si no cae, el aviso dice cuántos faltan.

**Regla** (INV L602-633). Círculo de **50 m**. Cada segundo se cuentan los hombres vivos y conscientes, a pie o en vehículo; el
jugador vale uno. Hace falta tener **más** que el otro; el empate no da nada. No cuentan los inconscientes, los que van en una
aeronave a más de 7 m del suelo ni el jugador en los 20 s siguientes a desplegar.

| Ventaja en hombres | 1 | 2 | 4 | 6 | 8 | 10 | 12 o más |
|---|---|---|---|---|---|---|---|
| Segundos | 120 | 112 | 95 | 79 | 63 | 46 | 30 |

Lo avanzado se guarda en segundos y se gasta poco a poco si se interrumpe.

**Qué cambia en Tanoa.** La guerrilla no cuenta ni estorba, y tampoco los obreros y los jefes quietos de BECTI. Los hombres de las operaciones que
pide el jugador y los de su grupo sí cuentan. No se copia el alargamiento por servicios construidos en la base, que era una regla heredada de
Reforger.

### 5.3 Los puntos y el final

| Hecho | Invasor | Defensor | INV |
|---|---|---|---|
| Al empezar | 500 | 300 por línea: **1800** en la campaña 1 y 1200 en la corta | L678-699 |
| Un muerto, IA o jugador | −1 si es suyo | −1 si es suyo | L701-723 |
| El invasor toma una base por primera vez | +250 | −50 | L725-740 |
| El defensor la recupera | 0 | 0 | L725-740 |
| El invasor la vuelve a tomar | 0 | −50 | L725-740 |
| Cae entera una línea que no es la última (una vez por línea) | | Reservas: si tiene menos, se le sube a 300 por cada línea que le queda entera. En la campaña 1: 1500, 1200, 900, 600 y 300 al caer las líneas 1 a 5 | L742-758 |
| Cae entera la última línea | | Se le recorta a 100 si tiene más | L760-771 |

Si la partida empieza en la línea N, el defensor sale con 300 por cada línea que le queda, y las bases que ya eran tuyas no dan premio.

Los avisos de pocos puntos salen a 200 y a 50 (L773-782). Pierde quien está a cero al mirarlo, **después** de sumar premios: un
invasor a cero que toma una base en ese turno se salva. En el modo se mira una vez por segundo, después de las capturas. El parte dura 15 s
(L784-816). Tener todas las bases no acaba la partida.

Cuatro límites conocidos. En Reforger **ninguna partida llegó a acabar por puntos**, así que reservas, recorte y parte final no se
han visto. Al invasor lo que le puede hacer perder es la **primera** base; una vez tomada, cada una le da más puntos de los que
gasta. Los 1800 del defensor son el resultado de la fórmula, no algo medido en este mapa. Y como la última línea tiene dos bases, el
defensor puede llegar a ella con 300 justos: si allí pierde 250 hombres, la partida acaba sin que caiga la segunda.

**Qué cambia en Tanoa.** Quién paga cada muerto:

| Muere | Paga |
|---|---|
| Soldado del director, tripulante, francotirador, escuadra del jugador | Su ejército |
| Hombre de una operación que pidió el jugador | El ejército del jugador. Pedir equipos y perderlos cuesta puntos |
| Mercenario de ION (también los de su camioneta de la carretera), artillero de un arma fija | El defensor |
| Los ocho soldados que guardan tu cuartel en la represalia (hoy apagada) | Tu ejército |
| Guerrillero, durmiente, plantador de bombas, conductor del coche bomba, el cabecilla y sus siete guerrilleros, los de la camioneta guerrillera de la carretera, los de la represalia | **Nadie**. En dinero es otra cuenta ([apartado 7.8](#78-cómo-encaja-con-las-demás-reglas)) |
| Civil | Nadie. Tiene su propio castigo ([apartado 7.9](#79-matar-civiles)) |
| Jefe de grupo que BECTI deja quieto en el borde del mapa, y obreros del cuartel | Nadie. Tampoco cuentan en el círculo ni gastan tope |

### 5.4 Dónde despliega el jugador

Es lo que el dueño pidió con más detalle: no salir siempre de la última base y recorrer todo el camino, sino poder aparecer donde aparecen los
soldados aliados que atacan.

**Qué ve el jugador.** Su cuartel, las bases de la cadena que son suyas y, por cada base que se puede atacar, un sitio más:
`Posicion adelantada - Lobaka`. Ese sale ya elegido: para volver al frente basta con aceptar. La base en disputa sale señalada.

| Sitio | Regla | INV | Estado |
|---|---|---|---|
| Cuartel | Siempre: el cuartel y lo que construyas a menos de 500 m. Si no queda nada en pie, su sitio en el mapa | — | Tanoa, bien |
| Bases propias | Todas, desde el instante en que se toman y también mientras se las están quitando. Se cierran al perderlas | L919-936 | Jugado en Reforger |
| **Posición adelantada** | El punto intermedio del invasor de la base que se ataca ([4.3](#43-puntos-intermedios-y-claros-de-helicóptero)): a 600-800 m de ella, el mismo sitio del que salen tus escuadras | L938-976 | Reforger, sin jugar; el sitio fijo es nuevo |
| Se cierra / se reabre | Con un enemigo a menos de 250 m, del ejército o de la guerrilla / sin ninguno a menos de 300 m. No cuentan los que quedan de la apertura, que ya se van, ni los de las camionetas de la carretera, que nunca esperan a menos de 310 m del camino de tus escuadras. Si el principal está ocupado se abre el de repuesto | L938-976 | Reforger, sin jugar |
| Aviso al abrirse | Uno por base, separados 180 s o más | L938-976 | Reforger, sin jugar |
| Lo demás de BECTI: FOB, vehículo médico, cuartel móvil y soldado de tu grupo | Solo si está dentro de la zona activa, con 100 m de margen | — | Cambiado: hoy sale siempre |

Con dos bases abiertas hay dos posiciones adelantadas; sale elegida la de la base a la que va tu ejército. **Mientras dura la operación de apertura
no hay ninguna**: se abre cuando termina, sea como sea. El menú sale al reaparecer, así que para usarla la primera vez hay que
reaparecer una vez: la partida empieza siempre en el cuartel, también si se elige una línea avanzada.

En los 20 s siguientes a desplegar no cuentas en el círculo de la base, tampoco si apareces en un soldado de tu grupo.

**Qué cambia en Tanoa.** Se reaparece en los **7 s** que ya tiene la misión (Reforger usa 5). Desaparecen de la lista los campamentos
y las bases sueltas de hoy, para que manden los sitios del modo. En Reforger la posición adelantada salía la última de la lista y nunca elegida;
aquí es al revés, porque es lo que el dueño quiere usar.

**Comprar cerca del frente** se sigue pudiendo, en las bases avanzadas (sistema 44) y en los depósitos de los pueblos de BECTI. Según el código, en
cualquier base propia hay infantería y vehículos ligeros a los 120 s de tomarla; pesados y aeronaves, solo en el cuartel y en el aeropuerto. Hace
falta que no haya enemigos, tampoco guerrilla, a menos de 300 m. En la posición adelantada no hay tienda: sales con el último equipo.

### 5.5 Avisos y marcas

**Regla.** Cada aviso dura al menos 7 s, se guardan cinco en cola y caducan a los 90 s (INV L980-1005). Todos dicen **qué hacer**. Los
cambios de base, el progreso atascado, los puntos y las oleadas tienen el suyo (L1007-1079). La base que toca lleva `ATACA` en
naranja o `DEFIENDE` en azul claro, con un letrero que se oculta a menos de 75 m (L1081-1108).

**Qué cambia en Tanoa.** Los avisos van en español. Se callan los del frente antiguo («queda en la retaguardia»), porque dirían lo
contrario que las marcas nuevas.

### 5.6 El director: cuántos soldados, cuándo y dónde

Se puede apagar en la sala (`VIOC_INV_DIRECTOR` = 0). Entonces quedan las 6 escuadras por bando de BECTI, una guarnición de 6 hombres en cada
base en disputa y sus artilleros. Sirve para comparar las dos formas en la misma misión, no para jugar en serio.

El director de la primera entrega manda solo gente a pie. Las filas que faltan por construir lo dicen en la última columna. Los tiempos y las
distancias están en variables `VIOC_INV_DIR_*`, que se pueden cambiar desde la consola con la partida en marcha.

| Pieza | Regla | INV | Estado |
|---|---|---|---|
| Turno | Cada 10 s, en un orden fijo | L1389-1423 | Jugado |
| Topes | 40 defensores y 60 invasores **a pie**; se cuentan hombres, no escuadras. En la sala, 20, 30, 40 o 50 y 30, 45, 60 o 75 | L1481-1518 | Jugado |
| Ritmo | Una escuadra cada 45 s el defensor y cada 20 s el invasor, si caben. El defensor va también a 20 s durante la preparación y en los 120 s siguientes a que una base cambie de manos | L1539-1562 | Jugado |
| A quién le toca | Primero las unidades de base, una por ejército y turno, y después las escuadras. Los vehículos irán detrás | L1565-1590 | Jugado; los vehículos, sin construir (paso 9) |
| Nadie fuera de la zona | Solo hay soldados en las bases en disputa y en los puntos intermedios de esas bases. Sin guardia en los cuarteles y **sin guarnición detrás** ([5.11](#511-la-zona-activa-nadie-aparece-fuera)) | L1608-1621 | Cambiado: Reforger sí guardaba la línea siguiente del defensor |
| Nada aparece a la vista | A más de 150 m del jugador si es de los suyos y 300 m si es enemigo; a menos de 900 m, solo si no hay línea de vista | L1629-1670 | Jugado |
| Dónde sale la que ataca | En el punto del invasor de la base que se ataca: a 600-800 m, oculto, del lado por el que se llega. Un sitio no vale con soldados del otro ejército a menos de 250 m, ni con cualquier enemigo, guerrilla incluida, a menos de 100 m | L1693-1726 | **Cambiado**: Reforger buscaba el sitio en cada asalto |
| Dónde sale la que defiende | En el punto del defensor de esa misma base: a 660-1040 m, oculto, por detrás de ella | L1728-1754 | **Cambiado**: era a unos 800 m, también buscado |
| Sin sitio oculto | Cada punto tiene cinco puestos en corro. Se prueban los de todos los puntos de esa base, primero los libres y después los ocupados. Si no vale ninguno, no aparece nadie en ese turno | L1773-1784 | Cambiado: Reforger hacía cuatro intentos |
| Qué base ataca el enemigo | La más cercana a lo que todavía es suyo. No cambia mientras la pueda atacar ([5.1](#51-quién-puede-atacar-qué)) | L1808-1820 | **Cambiado**: Reforger elegía la que tuviera menos hombres tuyos cerca |
| Oleada | Se junta en el punto intermedio y sale con 5 escuadras listas (3 el defensor), cuando están todas listas y no cabe otra, o a los 180 s de estar lista la primera | L1880-1913 | Jugado, con zona de reunión aparte |
| Preparación | La primera oleada del invasor espera 3 min desde que acaba la apertura (en Reforger, desde que el jugador está en el campo). Si tu ejército ya tiene una base, no hay espera | L859-871 | Cambiado |
| El defensor no espera | Manda escuadras a la base atacada siempre que quepan, también durante la preparación y sin que suene la alarma. Van directas, sin juntarse en oleada | — | Cambiado |
| Ayuda al que ataca | Si una base tuya tiene alarma, tu ejército le manda hasta 2 escuadras antes de seguir atacando | — | Cambiado |
| Entrar en el centro | A 80 m del centro empieza la última orden: buscar en 35 m durante 120 s y después quedarse. A quien pasa de 45 m se le repite la orden. Si la orden sale del círculo de 50 m, la base no cae nunca | L1941-1956 | Jugado |
| Hasta dónde persigue | De camino, a un enemigo a menos de 300 m (600 si le acaban de disparar); guardando un sitio, solo 45 m; entrando a tomar una base, 100 m **sin excepción**. Disparar, dispara siempre | L1958-1981 | **Sin construir**, salvo los 45 m alrededor del centro |
| Unidad de base | 6 en cada base en disputa, nadie en el resto. La del enemigo es mixta: 2 insurgentes, 2 de ION y 2 guerrilleros. Aparece dentro si no la ves; si la verías, a 150-450 m, por el lado de sus puntos intermedios; y si ahí tampoco se puede, en uno de esos puntos. Desde fuera entra andando. Se repone cuando quedan menos de 3 en pie y no hay alarma. Si no consigue llegar en tres intentos, deja de ser la unidad de esa base y entra otra | L1756-1771, L2068-2098 | Jugado |
| Equipo que guarda una base | Uno de 5 hombres de élite por ejército, a pie, en una base suya en disputa. El primero a los 90 s (tuyo) y 120 s (enemigo); después cada 10 min, 6 de cada 10 veces | L2942-2962 | **Sin construir** |
| Alarma de una base | Empieza con atacantes a 250 m (base enemiga) o 300 m (tuya), si la están tomando o si ha salido una oleada hacia la enemiga (esa dura 6 min). Acaba tras 300 s o 180 s sin ver a nadie. Mientras suena **no se repone** la unidad de esa base. La guerrilla no la dispara | L2100-2122 | Jugado |
| Mantener lo tomado | Los que la tomaron se quedan mientras haya enemigos cerca, 8 min como mucho. Dentro de ese plazo, la última escuadra no se va hasta que la unidad de base está dentro, si la base sigue en disputa | L2178-2194 | Jugado; la espera es nueva |
| La línea se mueve | Cuando una base queda atrás, su unidad se retira sin que nadie la vea y entra otra en la base nueva. Hay una unidad por base | L2196-2253 | Reforger, sin jugar |
| Escuadra lejana | Al recibir otra base (o quedarse sin vehículo), si está a más de 600 m de su destino se borra cuando nadie la ve y no hay un jugador a menos de 350 m; entra otra cerca. No se hace con unidades de base, sucesos ni equipos del jugador | L2023-2042 | Jugado |
| Recuperar | El defensor aguanta lo que tiene en disputa. Va a por lo perdido en dos casos: 6 min sin que ataquen lo suyo, o no le queda ninguna base en disputa. Sale de sus bases de la línea que se ataca, no del punto de la base perdida. **Excepción**: perdida la última línea ya no tiene otra, y sale de los puntos del defensor de esa misma base | L2151-2176 | Jugado. Reforger tenía un tercer caso, que solo vale cuando defiende tu ejército: sin construir |
| Atascados | Una escuadra que no avanza 120 m en 180 s da un rodeo; la segunda vez se retira y entra otra. Si está combatiendo se le dan hasta 480 s | L2044-2066 | Jugado |

**Quién defiende los puntos.** En cada base en disputa del enemigo hay insurgentes, guerrilleros y mercenarios de ION, aliados entre ellos. Va por
turno y por base, no por azar: la primera escuadra es de ION, la segunda de guerrilla, y de cada ocho, cuatro son de insurgentes, dos de ION y dos de
guerrilla. No hay más soldados que antes: son las mismas escuadras, con las mismas órdenes, dentro del tope de 40, y cada baja cuesta un punto. Se
cambia en la sala con `VIOC_INV_MEZCLA`. Si no hay mercenarios (`VIOC_MERC` en «No» o faltan sus clases), sale insurgencia y queda anotado.

- *Cómo se distinguen.* Los de ION, por el equipo occidental. Los guerrilleros, por el camuflaje alemán (Flecktarn) en la chaqueta o en el pantalón: es un
  uniforme solo suyo, y nunca van de civil. Chaleco, gorra y armas se parecen a los de la insurgencia.
- *Los de ION aguantan más.* Jefe, ametrallador, antitanque y médico llevan chaleco con blindaje 20; los de la insurgencia van de 0 a 8. Y la primera
  escuadra de cada base es de ION. Si resulta duro, se quitan o se retrasan en `VIOC_INV_MEZ_TURNO`.
- *El aviso de la recompensa dice siempre «insurgente»*, también cuando matas a uno de ION o a un guerrillero de estas escuadras.
- *Con «INVASION: guerrilla» en «No»* siguen saliendo guerrilleros dentro de las bases. Para quitarlos, `VIOC_INV_MEZCLA` en 0.

Construido y probado fuera del juego. Instalado el 2026-12-30; nadie lo ha visto en una partida.

**Los puntos fijos sustituyen a la búsqueda de sitios.** En Reforger el modo buscaba un sitio oculto cada vez, con cuatro intentos. Aquí cada base
trae los suyos medidos de antemano; solo la unidad de base puede aparecer fuera de ellos. Es más sencillo, y el jugador sabe de dónde salen los suyos
porque sale del mismo sitio. A cambio es más previsible: quien conozca el punto del enemigo puede esperarlo. Contra eso están el punto de repuesto y
la regla de no aparecer con soldados del otro ejército cerca.

**Un riesgo que hay que vigilar.** Tú y tus escuadras compartís el punto, y las tuyas no aparecen a menos de 150 m de ti. En Reforger, un
jugador parado justo donde salían los suyos los dejó 13 minutos sin refuerzos (INV L1719-1720). Por eso el director prueba también los puestos
lejanos y el punto de repuesto, que a veces está a solo 160 m. Si lleva 60 s sin encontrar sitio porque estás tú, te lo dice, cada 3 minutos como
mucho: `Tus escuadras no pueden salir mientras estes en su punto: avanza unos 200 m hacia la base.`
Medido solo por distancia, con el jugador quieto en el punto queda al menos un puesto libre en todas las bases: uno en el aeropuerto de la cadena
corta y de la campaña 2, y dos en el ingenio, Regina, Lobaka (campaña 1) y Tanouka sin bases opcionales. Si se mueve 25 m hacia el otro punto, en esas bases no
queda ninguno, y ahí es donde sale el aviso. La línea de vista real solo puede quitar puestos a esa cuenta. Si aun así pasa a menudo, la salida es
dejar que nazcan más atrás ([15.4](#154-decisiones-abiertas-para-el-dueño)).

**El contraataque casi no se verá.** Los 6 minutos sin ataques se cuentan desde la última oleada enviada contra el defensor, también si aún no ha
llegado, y tu ejército manda una cada pocos minutos. Es a propósito: el defensor se dedica a defender. Para probar lo contrario basta con
`VIOC_INV_DIR_CALMA_OLA = false` en la consola: entonces solo cuentan los atacantes que ya están a 250 o 300 m y, aunque venga una oleada, en
cada base atacada se quedan dos escuadras a defender y las demás pueden salir al contraataque. Con `true` vuelve a lo de siempre.

**El anillo de 150 a 450 m** es lo único que aparece fuera de los puntos fijos: es de donde entra la unidad de base cuando no puede nacer dentro. Se
quita con `VIOC_INV_DIR_ANILLO = 0`, y entonces sale de los puntos intermedios.

**Dónde salen los defensores: cómo lo hemos entendido.** El dueño dijo que los enemigos que defienden su base también aparecen en un punto
intermedio entre la base que atacas y la que tienes. Lo interpretamos con lo que ya se jugó en Reforger: allí los defensores salen **por detrás**
de su base, a unos 800 m, en el camino desde su base de retaguardia. Él preguntó justo por esto el 2026-12-26, se le explicó y no pidió cambios
(INV L1728-1760). **Si lo que quiere es que salgan por delante, entre tu base y la suya, basta con cambiar esos puntos en el archivo de mapa.**
El inconveniente es que los dos ejércitos aparecerían en la misma franja, a unos cientos de metros uno de otro.

**Qué cambia en Tanoa, además.**

1. La visión desde un helicóptero, una loma o una mira pasa de 900 m, y ahí la comprobación no llega: algo puede aparecer a la vista de lejos. Desde
   el dron que manejes sí se mira, hasta 900 m del dron.
2. LAMBS, el mod de comportamiento de la IA que ya usamos, puede sacar a una escuadra del círculo. Se apaga para ese grupo
   (`lambs_danger_disableGroupAI`) en los últimos 80 m.
3. Los soldados del modo no huyen: se les pone el miedo a cero al crearlos, como hace el resto de la misión.
4. Los metros de persecución son de la IA de Reforger. En Arma 3 habrá que medirlos de nuevo, mirando en el registro cuántos hombres de cada bando
   hay dentro del círculo.

### 5.7 Vehículos y helicópteros con tropa

**Sin construir.** Los vehículos llegan en el paso 9 y los helicópteros con tropa en el 10.

| Pieza | Regla | INV |
|---|---|---|
| Cuántos | 3 vehículos de combate por ejército, uno cada 100 s; 20 % tanques, 40 % blindados, el resto coches armados | L2585-2621 |
| Dónde salen | En carretera, ya en marcha, entre 800 y 2500 m de la base atacada y **siempre dentro de la zona activa** | L2623-2652 |
| Con tropa | La mitad de las veces la escuadra llega dentro, baja al ver enemigos a 300 m o al primer impacto, y el vehículo sigue peleando | L2684-2720 |
| Atascos | Si no avanza 50 m en 120 s se retira; 120 m en 180 s, la dotación sigue a pie | L2736-2754 |
| Helicóptero con tropa | Uno en el aire a la vez. El del jugador a los 4 min y cada 10; el enemigo a los 5 y cada 8. Aterriza a unos 425 m, en los claros de [4.3](#43-puntos-intermedios-y-claros-de-helicóptero) | L2801-2899 |
| **Quien viene a por el jugador** | **Siempre un helicóptero, nunca un vehículo de tierra** | L2964-2984 |

**Qué cambia en Tanoa.** Los modelos salen del catálogo que ya existe. El vuelo y la zona de aterrizaje reutilizan los de
`VIOC_air_assault.sqf` y `VIOC_specops.sqf`. El transporte de hoy (`VIOC_ai_transport.sqf`) se apaga como sistema, porque trabaja con
las escuadras de BECTI, y se aprovechan sus funciones de subir y bajar gente. Un detalle importa para la guerrilla: como los
vehículos aparecen **a mitad de camino**, casi nunca recorren la carretera entera. El [apartado 7.3](#73-quién-pasa-por-la-carretera)
dice qué hacer con eso.

### 5.8 Apoyos

**Sin construir**, salvo lo que pide el jugador, que es lo que ya tiene la misión. Lo demás llega en el paso 10.

| Pieza | Regla heredada | Qué se hace en Tanoa |
|---|---|---|
| Apoyo de la IA | Llega 10 s, 20 s o 1 min después de una oleada, nunca suelto (INV L2503-2526) | Tu ejército usa los vuelos que ya existen. **El del enemigo es código nuevo** (ver debajo de la tabla) |
| Golpe de apertura | Uno por ejército y por línea, a más de 300 m del jugador (L873-895) | Igual |
| Último esfuerzo | Una vez por ejército, cuando está acorralado: **un** equipo de 5 y **un** apoyo aéreo (L897-915, L3101-3104) | Igual. Colombia: un equipo suyo y helicópteros de ataque. La narcoinsurgencia: 5 hombres de sus comandos y un UH-1H artillado |
| Lo que pide el jugador | Gratis, con marcador (L3157-3192) | **Se queda lo nuestro**, que es más rico: A-10, Ghostrider con cañón, helicópteros de ataque, MQ-9 y equipos, con precio y espera |
| Equipos especiales pedidos | 5 a la vez (L3121-3155) | Panel actual, solo contra bases que se puedan atacar: 5 equipos y 25 hombres como mucho, en vez de 8 equipos |
| Drones de la IA | Parejas con un piloto al que se puede matar; 2 enemigas y 1 propia (L3196-3232) | Se añade; hoy el enemigo los tiene apagados |
| Francotiradores | Parejas a 230-450 m, desde el minuto 6 (L3234-3285) | Se crean; hoy no existen |

**El enemigo no tiene hoy apoyo aéreo.** El sistema que lo pide deja fuera a la narcoinsurgencia y a cualquier bando con jugadores
(`VIOC_ai_air_support.sqf`), y su asalto en helicóptero viene apagado de fábrica (`VIOC_AIR_ASSAULT_ENEMY` = 0). Con el jugador en
Colombia no lo usa nadie. En el paso 10 el director pide los vuelos de los dos ejércitos; a la insurgencia se le da lo que ya hay en
su lista: el Mi-8 para traer gente y el UH-1H artillado. No tiene aviones.

### 5.9 Construir y limpiar

**Sin construir**: paso 11. Lo que el jugador construye con el menú de BECTI funciona como hoy.

El enemigo fortifica la base que se le ataca: 7 piezas como mucho, una cada 180 s, con 6 dotaciones en total (INV L3312-3362). En
Tanoa ese turno se suma a las fortificaciones que ya plantan los soldados cuando los atacas (`VIOC_fortifications.sqf`). El jugador
sigue construyendo con el menú de BECTI, en cualquier base propia.

Lo construido por el jugador detrás del frente se retira cuando la línea entera de la base siguiente es suya, a los 120 s, a más de
350 m y sin que lo vea (INV L1154-1207; Reforger, sin jugar). **Las fábricas y el cuartel no se tocan nunca** (cambio nuestro).

### 5.10 Sucesos

**Sin construir**: paso 12.

En Reforger sale uno a la vez, entre 15 y 30 minutos después de que acabe el anterior (INV L3434-3457). Se heredan tres:

- **Infiltrados** con tu uniforme que llegan andando a una base tuya **que el enemigo puede atacar**, tranquila y contigo a menos de
  350 m. Aviso cuando están a 220 m; disparan al tener a un jugador a 30 m (L3459-3501). Se quedan por decisión fija del dueño.
- **Asalto en helicóptero** que te espera en tu base (L3503-3532).
- **Rescate de tripulación** cuando cae un helicóptero tuyo (L3534-3565).

El documento de Reforger deja fuera a propósito el bloqueo de carretera y la emboscada, porque «ponen soldados lejos de
las bases en disputa, y allí solo le costarían puntos a su ejército» (L3567-3580). En Tanoa se piden de forma expresa, y ese
motivo se resuelve así: los pone la guerrilla, sus muertos no cuestan puntos y nunca salen de la zona activa. También pide que cualquier
suceso nuevo ocurra **en** una base en disputa; aquí esa condición pasa a ser «dentro de la zona activa».

**No hay convoy.** Reforger tuvo uno que esperaba tres minutos a que el jugador **condujera** el camión. El aviso no se lo decía, nadie
condujo, y se quitó (L2964-2984). Aquí sigue quitado, y queda su lección: todo aviso dice qué hay que hacer. El otro convoy, uno de suministro
que habíamos propuesto para dar vida a la carretera, el dueño no lo quiere por ahora ([mejora 7](#132-guerrilla-y-carretera)).

### 5.11 La zona activa: nadie aparece fuera

En Reforger la regla era «nadie más atrás», con soldados en las bases en disputa y en la línea siguiente del defensor (INV L1608-1621).
Preguntamos qué excepciones aceptaba el dueño, y la respuesta fue que ninguna, con una idea más clara: un círculo alrededor de la base que
atacas y de la que ya tomaste, y solo ahí aparecen aliados, enemigos y vehículos. La guerrilla sale en las carreteras y los puntos
de alrededor, siempre dentro.

**Regla.** La zona activa es la unión de círculos de **1200 m** de radio alrededor del centro de cada base que alguno de los dos ejércitos
puede atacar ahora: las de la línea que ataca el invasor y las que el defensor puede recuperar. Son, en cada momento, las bases de las dos
columnas de la derecha de las tablas de [5.1](#51-quién-puede-atacar-qué). Mientras el invasor no tiene ninguna base, cuenta también su
cuartel, con un círculo que no baja de 1000 m aunque en la sala se elijan 800: dentro tiene que caber la casa del cabecilla
([4.7](#47-la-casa-del-cabecilla)). Lo normal son dos o tres círculos; el máximo, cuatro, con Regina y Lobaka tomadas y Georgetown y el puerto por tomar.

**Fuera no aparece nada de lo que crea el modo**: soldados de los dos ejércitos, vehículos, guerrilla, bloqueos, bombas ni gente de los
sucesos. Tampoco hay guarnición en la línea de detrás del defensor. Cuando el frente se mueve, lo que queda fuera se retira sin que lo
veas. **Sin excepciones.**

| Quién | Qué se pensó antes | Qué pasa ahora |
|---|---|---|
| Guarnición de la línea de detrás del defensor | 5 hombres | **No existe.** Una base se guarda cuando entra en disputa |
| Campamento del ejército enemigo | Uno, pegado a la línea de detrás | **No sale**: se ha quedado sin sitio |
| Guerrilla de la carretera | A 1500 m del frente como mucho | Dentro de los círculos |
| Campamento guerrillero | Hasta 2000 m del frente | Solo en un claro de selva que caiga dentro ([7.7](#77-el-campamento)). Sin construir |
| ION y controles de Georgetown | También con la capital en la línea de detrás | Solo cuando la capital se disputa |
| Guardia de ION en el cuartel enemigo, rastreadores | Fuera desde el principio | Fuera |
| Operaciones colombianas, reclutador y depósito ([13](#13-mejoras-que-añadiríamos)) | Excepciones por decidir | Si se hacen, dentro de la zona |

**Qué no crea el modo, y por tanto no sigue la regla.** Lo que traes tú (tu grupo, tus vehículos, los apoyos que llamas, que además solo se
pueden pedir contra bases atacables), lo que el comandante enemigo construya en su cuartel, y los vecinos y coches civiles, que la misión pone
cerca de ti como hoy. Un vehículo del modo pasa a ser tuyo en cuanto subes, aunque sea de pasajero, y ya no se retira.

**El radio se cambia en la sala** (`VIOC_INV_ZONA`). Lo que pasa con cada valor en la campaña 1, medido en los datos:

| Radio | Consecuencia |
|---|---|
| 800 m | Muy concentrado, pero corto: quedan fuera los puntos principales del defensor de Vagalala y del aeropuerto (se usan los de repuesto), 12 de los 54 puntos de la guerrilla (el registro dice 13) y todos los campamentos. El círculo de tu cuartel se queda en 1000 m |
| 1000 m | Fuera quedan 2 de los 54 puntos de la guerrilla. En los tramos de más de 2 km hay un hueco entre círculos, de hasta 320 m |
| **1200 m** | Caben todos los puntos intermedios y los 54 de la guerrilla |
| 1500 m | Igual, con más sitio para perderse |

### 5.12 Lo que no se trae de Reforger, o se aplaza, y por qué

El dueño ha confirmado que de esta lista no necesita nada desde el principio ([pregunta 9](#151-preguntas-y-respuestas-del-dueño-2026-12-28)).

| Pedido | INV | Qué pasa aquí | Por qué |
|---|---|---|---|
| Elegir ejército, papel y enemigo | L498-520 | **Se aplaza** al paso 13, con el visto bueno del dueño | Se empieza solo con «Colombia invade» ([pregunta 7](#151-preguntas-y-respuestas-del-dueño-2026-12-28)) |
| Brazaletes de color | L3890-3933 | **No se traen.** Confirmado por el dueño | Aquí los ejércitos ya visten distinto |
| Buscar el sitio de aparición en cada asalto | L1693-1784 | **Se cambia** por puntos fijos con repuesto | Es más simple, y es lo que permite que el jugador salga del mismo sitio que los suyos |
| Guarnición en la línea de detrás del defensor | L1608-1621 | **No se trae** | La zona activa no la admite |
| Convoy de suministro (era propuesta nuestra) | — | **Se aplaza**: el dueño no lo quiere por ahora | Queda descrito en la [mejora 7](#132-guerrilla-y-carretera) |
| Contratistas en los dos ejércitos | L3809-3843 | **Solo en el enemigo**: ION pone 2 de cada 8 escuadras y 2 hombres en cada unidad de base ([5.6](#56-el-director-cuántos-soldados-cuándo-y-dónde)) | Su propia regla los prohíbe en el ejército del jugador si no hay brazaletes: dispararías a los tuyos |
| Ningún modelo de vehículo en los dos ejércitos | L2552-2583 | **Se trae**, paso 8 | Se comparan las dos listas al arrancar y se escribe en el registro lo repetido. Nadie ha mirado aún si hoy hay alguno |
| Un lanzacohetes en 7 de cada 10 escuadras | L3287-3308 | **Se trae la proporción**, paso 8 | Las listas de Tanoa ya tienen soldados antitanque y `VIOC_AI_Loadout.sqf` les cambia el lanzador. Antiaéreo, en una de cada diez: en Arma 3 acierta mucho más |
| Línea de alambre entre dos piezas | L3384-3412 | **Se aplaza**; opcional en el paso 11 | El menú de BECTI ya tiene vallas de 16 m que se alinean solas (`Auto-Align Walls`). Falta tender la línea entera |
| Plantillas de equipo al desplegar | L4286-4306 | **Lo cubre lo que hay**, en parte | La tienda guarda plantillas en el perfil y se reaparece con el último equipo. Diferencia: se pagan y se eligen en la tienda, no al desplegar |
| Cada ejército, sus armas | L4380-4430 | **Lo cubre lo que hay** | Cada nación tiene su tienda (parche `gear_extra`); algunas comparten una lista de armas viejas |
| Aviones y bombas enemigos con su reloj | L3043-3084 | **Se cambia**: helicóptero artillado, a los 9 min y cada 9, paso 10 | La narcoinsurgencia no tiene aviación. Se conserva la prohibición: nada cae a menos de 300 m de ti |

### 5.13 La operación de apertura

No viene de Reforger: la pidió el dueño. Se jugó una vez, el 2026-12-29, con la primera escolta, de cinco guerrilleros. La guardia de ahora (7 guerrilleros, 12 de ION y 2 vehículos) la pidió el dueño después de esa partida y **nadie la ha visto en el juego**.

| | |
|---|---|
| **Qué ves** | Una sola tarea al empezar, `Captura al cabecilla`, con su marca y un círculo de 100 m en el mapa. Todavía no hay invasión. Lo dice un aviso: `Antes de la invasion, captura al cabecilla de la guerrilla: esta en una casa, a 900 m, marcada en el mapa.` Y detrás otro: `Lo protegen sus guerrilleros y mercenarios de ION con 2 vehiculos armados. Eliminalos y acercate.` El segundo dice lo que de verdad ha salido |
| **Dónde** | En la casa de [4.7](#47-la-casa-del-cabecilla), a 892 m del cuartel y a 2711 m de Vagalala. El cabecilla lleva boina y pistola |
| **Quién lo protege** | **7 guerrilleros**, en todos los niveles de guerrilla, pegados a la casa. **12 mercenarios de ION a pie**, en tres grupos de cuatro alrededor, a unos 25 m de las paredes: tres jefes de equipo, un francotirador, dos ametralladores, un médico, un antitanque, un tirador con RPG-75 y tres tiradores. **2 vehículos con ametralladora** de la lista de ION, cada uno con su artillero y sin conductor: no se mueven. Los de lanzagranadas y antitanque no salen, para que no maten al cabecilla al disparar hacia la casa. Uno mira hacia tu cuartel y el otro hacia un camino, o hacia el lado contrario. ION es del bando enemigo y aliado de la guerrilla |
| **Regla** | **Muere siempre.** Si lo matas, o si queda inconsciente 3 s, cae en el asalto. Se pega un tiro cuando un soldado de tu ejército, tú o la IA, llega a menos de 8 m y lo ve sin nadie de su guardia en pie a 60 m (cuentan guerrilleros, ION y artilleros; los inconscientes, no); a menos de 3 m, aunque quede alguno. También a los **18 minutos**, y si tu ejército toma una base antes de pasar por aquí |
| **Mientras dura** | No llegan escuadras de ataque, la posición adelantada está cerrada y la guerrilla no hace nada más. Vagalala sí tiene ya su unidad de base y sus artilleros |
| **Cómo termina** | Con su muerte pasan tres cosas a la vez: la guerrilla se levanta y manda camionetas a la carretera ([5.15](#515-la-carretera-camionetas-al-acecho-y-persecución)); se abre la posición adelantada; y empieza la preparación de las escuadras. Los que queden de la guardia se van corriendo a la selva: dejan de contar para capturar y no cierran la posición adelantada, que se abre en unos segundos aunque alguno siga cerca. Tus escuadras solo evitan el punto que tenga a uno a menos de 100 m. Se borran en cuanto nadie los ve. A los 150 s se borra a los que no tengan un jugador a menos de 150 m, y a los 7 minutos a todos. Los artilleros se bajan. Los vehículos se quitan cuando no hay nadie cerca; si te subes a uno, es tuyo |
| **Avisos** | Empieza según cómo muera: `El cabecilla ha muerto en el asalto.`, `El cabecilla se pego un tiro antes de que lo cogieran.`, `Tardamos demasiado: el cabecilla se pego un tiro para no caer vivo.` o `Con su pueblo perdido, el cabecilla se pego un tiro.` Y sigue siempre igual: `La guerrilla se levanta contra los pueblos. Empieza la invasion: ataca Vagalala.` |
| **Si la ignoras** | A los 18 minutos se acaba sola y empieza la invasión. No se pierde nada |
| **Si algo falla** | Si el juego no consigue crear al cabecilla, el modo lo intenta 5 minutos y después empieza la invasión sin él. Si faltan los mercenarios (mod ausente, o `VIOC_MERC` en No), salen en su lugar 12 soldados de la insurgencia. Si un vehículo no tiene un sitio llano y libre, o no queda sitio de IA, salen menos y el registro dice cuáles y por qué: la operación empieza igual. Un vigilante aparte la da por acabada a los 20 minutos, pase lo que pase |
| **Puntos** | El cabecilla y sus guerrilleros no le cuestan a nadie. Cada mercenario de ION que matas le cuesta 1 punto al enemigo: 14 de 1800 como mucho. Tus bajas, a ti |
| **Cuándo no hay** | Si la partida empieza en la línea 2 o más adelante (la guerrilla está entonces levantada desde el principio), o si la guerrilla está apagada en la sala |

**«Contra la población»**, en palabras del dueño, son las acciones de la guerrilla en los pueblos que ya has tomado y que caen dentro de la
zona: golpes, coche bomba y durmientes ([7.6](#76-las-acciones-una-por-una)). Hasta que cae Vagalala no hay ninguno, así que al principio solo
la notas en la carretera.

### 5.14 La represalia: el ataque a tu cuartel

**Está apagada.** La pidió el dueño, se instaló el 2026-12-30, se la vio empezar en una partida y ese mismo día pidió quitarla. El código y sus pruebas siguen
ahí. Para volver a tenerla: `VIOC_INV_REP_CAUSAS = ["asalto", "captura", "tiempo"]` en `VIOC_INV_guerrilla.sqf` (es la lista de finales de la apertura que la
traen), y construir otra vez la misión. Una sola vez, sin construir nada: `call VIOC_INV_fnc_guerRepresalia` durante la apertura. Con ella, la invasión y las
camionetas de la carretera ([5.15](#515-la-carretera-camionetas-al-acecho-y-persecución)) empiezan cuando acaba, no cuando muere el cabecilla.

Lo que sigue cuenta cómo es si se enciende. Los minutos van desde la muerte del cabecilla.

| | |
|---|---|
| **Cuándo** | En cuanto muere el cabecilla: en el asalto, por su mano o al acabarse el tiempo. No la hay si ya tienes una base, si el modo no consiguió crearlo, si se salta la apertura por consola, si la guerrilla está apagada o si se empieza en una línea avanzada: entonces la invasión empieza directamente |
| **Qué ves** | `Los suyos van a atacar tu cuartel: vuelve a defenderlo.` y `Tu cuartel esta a 900 m hacia el sur, marcado en el mapa. Llegaran en unos minutos: a pie, en vehiculos y con un coche bomba.` La tarea `Defiende tu cuartel`, una marca azul y, arriba, `DEFIENDE tu cuartel - 890 m` |
| **Quién ataca** | Los mismos en todos los niveles de guerrilla. **12 guerrilleros** en dos grupos y **7 mercenarios de ION** en uno: jefe, dos ametralladoras, médico, un RPG-75 y dos tiradores. **2 camionetas con ametralladora**, sin blindaje, con conductor y artillero: una de ION y otra de la guerrilla. **1 coche bomba** contra la carretera de la entrada |
| **Cuándo llegan** | A los 2 minutos salen los de a pie, de 550 a 850 m, por dos lados. A los 4 y medio arrancan las camionetas, y un aviso dice desde dónde. Entre los 6 y los 8 sale el coche bomba, en cuanto haya un jugador a menos de 800 m del cuartel; antes, si ya no queda quien ataque. El primer grupo sale por el lado contrario a aquel por el que vuelves |
| **Quién lo defiende** | **8 soldados tuyos**, en dos grupos, desde el primer minuto; si estás en el cuartel, llegan andando desde más lejos. No gastan el tope de tu ejército. Al acabar se quedan en su sitio y desaparecen cuando nadie los ve, o a los 15 minutos. Cada uno que muere te cuesta 1 punto |
| **Las camionetas** | Paran a 180-330 m y disparan desde ahí; minuto y medio después se acercan a 100-170 m. No entran en el cuartel. Sin artillero, o sin poder disparar, dejan de contar. Si no llegan en 5 minutos, su gente sigue a pie |
| **El cuartel** | El puesto de mando y tus edificios a menos de 300 m no se pueden destruir mientras dura; si te llevas el puesto de mando más lejos, vuelve a ser vulnerable. Tus vehículos aparcados, sí |
| **Cómo termina** | **Rechazado** cuando quedan 3 atacantes a pie o menos, ninguna camioneta con artillero y el coche bomba ha estallado, está parado o no pudo salir. También si pasan 2 minutos y medio sin una baja y sin que nadie se acerque: con 8 atacantes o menos queda rechazado; con más, y contigo a menos de 500 m, se retiran. A los **18 minutos** se retiran los que queden. En todos los casos empieza la invasión, con sus 3 minutos de preparación. **Si tomas una base a mitad**, se acaba ahí y las oleadas salen sin esperar los 3 minutos. Un vigilante aparte la da por acabada a los 20 |
| **Si mueres** | El cuartel está en el menú de reaparecer. Vivo, hay que volver por tierra o por aire: el menú no se puede abrir |
| **Si algo falla** | Lo que no se puede crear sin que lo veas se reintenta y, si no hay manera, se queda fuera y el registro dice por qué. Sin mercenarios salen 7 soldados de la insurgencia en su lugar. Si no sale nadie, la invasión empieza |
| **Puntos** | Los guerrilleros no le cuestan a nadie. Cada mercenario, y los dos de su camioneta, 1 punto al enemigo: 9 en total |

### 5.15 La carretera: camionetas al acecho y persecución

La pidió el dueño en lugar de la represalia. **Nadie la ha visto en el juego.** Pasa una vez por partida, entre tu cuartel y la primera base, y no retrasa
nada: tus escuadras salen a los 3 minutos igual.

| | |
|---|---|
| **Cuándo** | Desde que muere el cabecilla, sea como sea (también si se acaba el tiempo o se salta la apertura), hasta que tomas la primera base o pasan **30 minutos**. No la hay si ya tienes una base, si se empieza en una línea avanzada o si la guerrilla está apagada en la sala |
| **Qué ves** | En cuanto hay una puesta: `La carretera a Vagalala no es segura: hay camionetas artilladas. Ve despacio y mira las orillas.` Si no hay ninguna al acecho pero sí persecuciones (apagadas en los ajustes, o sin sitio), a los pocos segundos, o cuando deja de intentarlo: `La carretera a Vagalala no es segura: si vas en vehiculo pueden perseguirte camionetas artilladas. No te pares.` Si no hay nada, no sale aviso |
| **Al acecho** | **2 camionetas con ametralladora, sin blindaje**, paradas en la orilla con el motor apagado: una de ION y otra de la guerrilla, a unos 400 m o más una de otra. Disparan cuando alguien de tu ejército llega a **200 m**, o si les das antes: `Camioneta artillada junto a la carretera, hacia el oeste. Cubrete y dispara primero al artillero.` Disparan casi sin moverse de su sitio: el conductor puede apartar el coche si tiene a alguien muy cerca o hay una explosión. Si pasas de largo en un vehículo, salen detrás de ti, sin otro aviso: en el primer viaje, quien te persigue son ellas. Si te vas, al minuto vuelven a esperar |
| **Una pelea cada vez** | Si vas conduciendo: la que te sigue lo deja y se retira en cuanto te dispara la siguiente, y ninguna sale detrás de ti si ya te sigue otra. A pie, o a unos 15 km/h o menos, entre las dos que esperan, pueden dispararte las dos a la vez un rato: en las pruebas fuera del juego, de unos segundos a más de un minuto; a 22 km/h, nunca |
| **Persecución por detrás** | Si conduces hacia la base por esa carretera, sale **1 camioneta** detrás de ti, por la carretera, a 400-800 m y sin que la veas aparecer: `Te persiguen por la carretera, desde atras. Acelera, o baja, cubrete y dispara primero al artillero.` Como mucho **2 veces** por partida, y ninguna antes de 7 minutos desde el final de otra persecución. Las de las camionetas al acecho no cuentan en ese tope ni esperan los 7 minutos. **En el primer viaje casi no sale**: pide un kilómetro recorrido, y las del acecho llegan antes. En las pruebas fuera del juego, 0 de 30 viajes en la campaña 1 y 8 de 30 en Lami. Al pasajero, al que va en helicóptero, al que va por el campo y al que vuelve al cuartel no lo persigue nadie |
| **Cómo acaba** | A los 4 minutos, si te ataca otra camioneta, si le sacas 1200 m, si llegas a 350 m del centro de la base, si mueres o si subes a una aeronave. Si te bajas, a los 25 s van a por ti, o pelean desde donde están si te metiste donde no pueden entrar (cerca de la base o del camino de tus escuadras), y lo dejan a los 2 minutos y medio. Después se retiran, y se borran cuando nadie los ve. Si te subes a una camioneta vacía, es tuya |
| **Dónde** | Solo en la carretera que va del cuartel a la base, la más corta contando la tierra una vez y media. A 500 m o más del cuartel y del centro de la base, a 310 m o más del camino de tus escuadras, nunca a menos de 20 m de un puente ni de unos 400 m de un jugador. Aparecen donde caben: nada del mapa (postes, señales, guardarraíles, muros, árboles, casas) a 7 m, y cuesta del 25 % como mucho. Ninguna recibe orden de ir más allá de esos límites ni de salir de la zona activa; lo que haga el conductor por su cuenta en combate, no lo sabemos. «Sin que la veas aparecer» quiere decir a menos de 900 m, como en todo el modo: desde un alto, un helicóptero o un dron más lejos sí la puedes ver |
| **La guerrilla de siempre** | Sus emboscadas, bloqueos y bombas irían a la misma carretera a la vez. Por eso esperan **15 minutos**, o a que tomes la primera base si es antes. Las emboscadas y los bloqueos llegan antes si te delata un halcón (1 minuto por halcón, 5 como mucho) o si matas a un civil (5 minutos) |
| **Puntería** | Poco más de la mitad de la de ION: 0,35 en lugar de 0,65. Una ametralladora pesada a 200 m con la de ION es morir sin ver de dónde |
| **Si algo falla** | La que no encuentra sitio sin que la veas se reintenta 5 minutos y después se queda fuera; el registro dice por qué. Si no hay ninguna clase que valga, no hay carretera y la guerrilla de siempre no espera. Un vigilante aparte la cierra si su hilo se rompe. Pase lo que pase con ella, el aviso de que empieza la invasión sale igual |
| **Puntos** | Los dos de cada camioneta de ION, 1 punto cada uno al enemigo. Los de la guerrilla, a nadie |

**Medido en los datos.** En la campaña 1 la carretera del radar a Vagalala mide 3260 m, con un 13 % de asfalto, y las camionetas pueden esperar entre los metros
536 y 2128. En las otras dos cadenas, del muelle de Lijnhaven a Lami, son 3764 m, todo asfalto por la costa, y pueden esperar entre los metros 493 y 1533 y entre el 2379
y el 3152. Para que salga una persecución tienes que haber recorrido más o menos un kilómetro: antes no hay carretera detrás de ti donde esconderla.

**Con la zona activa en 800 o en 1000 m** (`VIOC_INV_ZONA`, en la sala; de fábrica, 1200) la carretera es la misma, y sale igual, pero le queda un trozo en medio
fuera de la zona, y en él no espera, sale ni persigue ninguna camioneta. La que te persigue se para en el borde y no cruza. Lo que queda:

| Zona | Campaña 1, 3260 m | Las otras dos cadenas, 3764 m |
|---|---|---|
| 1200 o 1500 | Nada fuera. Pueden esperar en 536-2128; persecución si vas por 1224-2651 | Nada fuera. Esperan en 493-1533 y 2379-3152; persecución en 971-2330 y 3049-3161 |
| 1000 | Fuera, 1755-2090. Esperan en 536-1746 y 2099-2128; persecución en 1224-1746 y 2515-2651 | Fuera, 1287-1627. Esperan en 493-1277 y 2379-3152; persecución en 971-1277 y 3049-3161 |
| 800 | Fuera, 1755-2302. Esperan en 536-1746; persecución en 1224-1746 | Fuera, 1287-1902 y 2262-2834. Esperan en 493-1277 y 2843-3152; persecución en 971-1277 |

Son metros de carretera desde el cuartel. Las dos camionetas al acecho caben con los cuatro valores; solo con 800, en la
campaña 1 y contigo parado en el cuartel desde el principio, alguna vez sale una sola.

**Lo que no hace.** En el camino del cuartel a la casa del cabecilla, antes de su muerte, no hay ninguna: la carretera empieza con el levantamiento. En las cadenas de
Lami hay además un camino de tierra por el interior, 14 m más corto; por él no te sale nadie.

---

## 6. Los bandos

| Bando | Quién es | Papel | Cómo se reconoce |
|---|---|---|---|
| **Colombia y EE. UU.** (Oeste) | El ejército del jugador, con sus unidades y vehículos actuales | Invasor | Uniformes colombianos y estadounidenses; voces en español |
| **Narcoinsurgencia** (Este) | El ejército enemigo: camionetas armadas, T-55, BMP-1 | Defensor | Ropa de selva y civil de la insurgencia que ya viste `VIOC_Narco.sqf` |
| **ION** (Este) | Mercenarios contratados por la narcoinsurgencia | Guardan la capital y defienden, con la insurgencia, todas las bases en disputa | Equipo occidental, sin uniforme regular |
| **Guerrilla** (bando propio, aliado del Este) | Campesinos y guerrilleros armados con AKM, PK y RPG | Carretera, selva y pueblos tomados. Además, parte de su gente va en las escuadras del Este que defienden las bases | Ropa civil y de monte de la guerrilla actual |
| **Civiles** | Vecinos de los pueblos | Ninguno; matarlos tiene consecuencias | Sin armas a la vista |

**Contratistas.** En Reforger, el 15 % de las escuadras de **ataque** son de contratistas, contado por escuadra y no por hombre (INV
L3809-3843). Aquí ION pone 2 de cada 8 escuadras del enemigo, y la guerrilla otras 2 ([5.6](#56-el-director-cuántos-soldados-cuándo-y-dónde)). En el ejército del
jugador no los hay ([apartado 5.12](#512-lo-que-no-se-trae-de-reforger-o-se-aplaza-y-por-qué)). Llevan las armas de los suyos y apuntan como un soldado normal. En
cada escuadra hay un soldado con lanzacohetes; ametralladora, siempre en las de ION y no en todas las demás. Valen un punto y pagan como un insurgente.
No son los de Georgetown: el sistema de mercenarios ni los cuenta ni los borra.

**Dónde está ION.** Hoy aparecen en el cuartel enemigo, la capital y los aeródromos, hasta tres zonas a la vez, y no salen con un
jugador a menos de 350 m (`VIOC_mercenaries.sqf`). En el modo queda **un** sitio, Georgetown, y solo mientras se disputa, además
de la guardia del cabecilla en la apertura ([5.13](#513-la-operación-de-apertura)) y de una de las camionetas de la carretera ([5.15](#515-la-carretera-camionetas-al-acecho-y-persecución)). Los de Georgetown cuentan dentro del tope de 40; los otros, no. El cuartel de Nicolet y el aeropuerto dejan de ser zonas suyas
([apartado 5.11](#511-la-zona-activa-nadie-aparece-fuera)). El jefe con recompensa se conserva.

**Especiales.** Los del jugador son los que ya existen: diez equipos colombianos y los estadounidenses de `VIOC_specops.sqf`. Los
del enemigo, los dos equipos de la insurgencia que añade `VIOC_Narco.sqf`.

**Tres niveles de equipo** (INV L4029-4059): 10 % de escuadras pobres, 60 % normales y 30 % buenas. Es opcional y está sin construir; hoy las armas ya
varían por papel, nación y época (`VIOC_AI_Loadout.sqf`).

**Distinguirse a 50 metros.** Es la prueba del paso de ejércitos, y se hace sin brazaletes: el dueño no los quiere. La guerrilla y la
narcoinsurgencia pueden confundirse entre sí, y no importa: las dos te disparan. Lo que no puede pasar es confundir a un guerrillero con un
civil desarmado **que no hace nada**, porque matar civiles tiene castigo.

---

## 7. Guerrilla y carretera

Este apartado es el pedido expreso: que haya guerrilla, que ataque en la carretera y que a veces la corte. El dueño ha añadido dos cosas:
que ayude al enemigo, y que se levante contra la población cuando muere el cabecilla.

### 7.1 Quién es y qué quiere

La guerrilla es la gente del monte que ayuda a la narcoinsurgencia. Como bando no toma bases ni las defiende (los guerrilleros que hay en ellas van en
escuadras del Este, [5.6](#56-el-director-cuántos-soldados-cuándo-y-dónde)): hace que llegar al frente
cueste y castiga los pueblos que cambian de manos. Si la ignoras, ganas igual, pero llegas menos veces y con menos vehículos. Si la persigues,
la carretera se calma, pero mientras tanto no estás en la batalla. Esa elección es lo que aporta al modo.

**Cómo se reconoce.** El dron MQ-9 la marca en **verde** y al ejército enemigo en **rojo**. Antes de salir a la carretera sabes si lo
que hay entre los árboles es una emboscada o una escuadra.

**Cómo está hecha por dentro.** Va en el tercer bando de Arma 3, `resistance`, aliado del Este: entre ellos no se disparan y los dos
te disparan a ti. En el modo las guarniciones de BECTI están apagadas, así que todo lo que hay en ese bando es guerrilla y basta con
mirar el bando. Por eso queda fuera de la captura, de los topes 40/60 y de los puntos sin que ningún sistema tenga que acordarse.
Tiene su propio presupuesto, 12 hombres en nivel normal.

**Está decidido.** La respuesta del dueño («ayudan al enemigo») cierra la elección. El precio es fijar la alianza al arrancar, vigilarla y corregir
los sistemas del Este que la tomarían por enemiga, además de una emboscada que se delataría sola ([11.9](#119-la-guerrilla-como-bando-propio)). Que la
alianza funciona de verdad se prueba dentro de la misión nueva ([12.1](#121-la-prueba-de-la-alianza)).

### 7.2 Dónde actúa y dónde nunca

**Actúa** en tres sitios, siempre dentro de la [zona activa](#511-la-zona-activa-nadie-aparece-fuera): la carretera alrededor de la base que se
ataca y de la última que tomaste, la selva pegada a ella y los pueblos que acabas de tomar.

**Nunca:**

| Límite | Valor | De dónde sale |
|---|---|---|
| Fuera de la zona activa | Ni un hombre, ni una barrera, ni una bomba | Pedido del dueño |
| Dentro o al lado de una base | A menos de 290 m de cualquier centro. Excepción: durmientes, coche bomba y golpes a un pueblo tomado | Propuesta |
| Junto al cuartel del jugador | A menos de 500 m | `VIOC_irregular.sqf`, distancia actual de las bombas |
| Donde aparecen las escuadras | A menos de 150 m de un punto intermedio en uso, que es también tu posición adelantada | Propuesta |
| Donde te dejaría sin posición adelantada | Un sitio que quede a menos de **310 m** de **todos** los puntos del invasor de una base que puedes atacar. La posición adelantada no se vuelve a abrir con un enemigo a menos de 300 m, así que un escondite ahí la cerraría sin que supieras por qué | Sale de la revisión del código |
| A la vista | A menos de 300 m del jugador; hasta 900 m, solo sin línea de vista. Los bloqueos, nunca con un jugador a menos de 500 m | Regla del modo (INV L1629-1670). Hoy las emboscadas usan 350 y 700 m |

Una partida que se acerque andando sí puede cerrar la posición adelantada, si llega a 250 m. Es lo que se quiere: ahí hay gente que ves y que puedes
echar.

Cuando se pelea por Georgetown, la carretera entre el radar y el aeropuerto está ya en silencio.

### 7.3 Quién pasa por la carretera

Una emboscada sin nadie a quien emboscar no existe, y aquí hay que ser claros: **por la carretera va a pasar poca gente**. No hay convoy. Las
escuadras de los dos ejércitos aparecen en los puntos intermedios y van a pie, campo a través. Y tú vas a poder desplegar en la posición
adelantada, que existe precisamente para no recorrer el camino.

| Quién | Qué recorre | Cuándo existe |
|---|---|---|
| El jugador, cuando elige ir en vehículo desde el cuartel o desde una base suya | El tramo entero | Siempre, pero depende de él |
| Las escuadras de su ejército, a pie | Del punto intermedio a la base, casi siempre fuera de la carretera | Desde el director |
| Vehículos de su ejército | El final del tramo, porque nacen a mitad de camino; uno de cada tres, el tramo entero (regla 2) | Desde el paso 9 |
| Convoy de suministro | — | Aplazado por el dueño ([mejora 7](#132-guerrilla-y-carretera)) |

Medido en los datos: de los 18 puntos de emboscada de la campaña 1, **solo uno** ([7746,8823], camino de la central) está a menos de 80 m de la
línea recta que va del punto intermedio a la base, y 80 m es la distancia a la que salta una emboscada. Es decir, hasta el paso 9 las de la
carretera caerán casi solo sobre ti, y solo cuando conduzcas. Lo que sí te encontrará siempre es lo que ocurre en los pueblos tomados: golpes,
coche bomba y durmientes.

No lo damos por malo: la carretera pasa a ser el camino arriesgado y la posición adelantada el seguro. Pero el dueño también habló de los
«puntos aledaños a la base», y quizá quiera a la guerrilla más cerca de donde se camina. Es una [decisión abierta](#154-decisiones-abiertas-para-el-dueño).

De ahí salen dos reglas. La primera está construida; la segunda espera a que haya vehículos (paso 9):

1. **La emboscada solo se coloca si va a pasar alguien.** Mira quién de tu ejército va hacia el punto y se acerca a una base que se ataca: tú, un
   vehículo de la IA o una escuadra a pie. Pide al menos 550 m por delante si va en vehículo y 400 m si va a pie. Si en 15 minutos no pasa nadie,
   se retira sin ruido.
2. **Uno de cada tres vehículos de su ejército sale de la última base propia** y recorre el tramo completo, para que la carretera
   tenga vida aunque el jugador no la use. Cabe en la zona activa, porque esa base tiene su círculo. Pero **contradice una lección de
   Reforger**: allí dejaron de salir junto al cuartel porque se atascaban, y se pide conservar «a mitad de camino» (INV L2648-2652). Por eso lleva
   retirada: si se atascan 2 de los últimos 5, en lo que queda de partida todos vuelven a nacer a mitad de camino, y se escribe en el registro.

### 7.4 Los puntos de la carretera

Cincuenta y cuatro puntos medidos en los datos: para cada línea, tres de bloqueo, tres de emboscada y tres de bomba. «Bloqueo» es un sitio con
los dos lados cerrados (selva, ladera o agua) o un puente; «emboscada» tiene árboles o ladera a un lado; «bomba» nunca va en un puente. Entre
paréntesis, la distancia a la base atacada más cercana.

| Línea | Bloqueo | Emboscada | Bomba |
|---|---|---|---|
| 1. Vagalala | **[10824,10035]** (410), [10544,9544] (461), **[10667,10416]** (823) | [10379,9133] (807), **[10458,10591]** (1073), **[10360,10893]** (1385) † | [11344,9734] (361), [11531,9821] (563), **[10563,11040]** (1444) † |
| 2. Tanouka e ingenio | [7850,10228] (540), [8416,9470] (774), **[10390,9557]** (1367) † | [8004,10754] (639), [8214,11010] (786), **[9985,9624]** (976) | **[9410,9980]** (300), **[8749,10153]** (370), [7981,10025] (464) |
| 3. Central | [7013,7926] (727), [8068,7930] (877), **[8230,9554]** (1307) † | **[7746,8823]** (438), [6980,8750] (499), [6579,8440] (850) | [7393,8206] (321), [7225,8851] (382), **[8037,9261]** (957) |
| 4. Aeropuerto | [7438,7706] (693), [7536,6961] (832), [7172,8188] (873) ‡ | **[6855,7716]** (329), [6491,7351] (333), [6331,7162] (541) | [7504,7946] (882), [7700,7264] (887), **[7365,8093]** (890) ‡ |
| 5. Regina y Lobaka | [6151,9057] (416), **[7013,7926]** (1137), **[6180,7431]** (1211) † | **[6491,8607]** (364), **[5995,7538]** (1112), **[6440,7392]** (1287) † | **[5608,7877]** (925) ‡, **[5719,7705]** (1022), **[6855,7716]** (1176) |
| 6. Georgetown y puerto | **[5046,9754]** (330), **[5549,10112]** (347), **[4593,9060]** (1158) | [6108,10463] (354), **[4372,8818]** (1481) †, **[5771,8650]** (1499) † | **[4750,9358]** (823), **[4707,8848]** (1294) †, **[5471,8736]** (1330) † |

En **negrita**, los que caen en la carretera que une una línea con la siguiente, que son los que puedes encontrarte. El resto está en las
carreteras de alrededor, sobre todo por detrás de la base, y sirve de poco mientras el enemigo no sufra emboscadas. El director de la guerrilla
elige dos de cada tres veces uno en negrita, y no repite el de la vez anterior.

**†** Está a más de 1200 m de las bases que se atacan: cae en la zona solo por el círculo de la última que tomaste. En las líneas con dos bases
deja de valer en cuanto cae la primera de las dos, porque el enemigo ya no puede volver atrás y ese círculo se apaga.

**‡** El modo no lo usa: deja a menos de 310 m los dos puntos del invasor de una base que se ataca ([7.2](#72-dónde-actúa-y-dónde-nunca)). Son tres:
un bloqueo y una bomba en la línea 4, y una bomba en la 5. Aun así quedan dos o tres puntos de cada clase en todas las líneas de la campaña 1.

Los demás cumplen los límites de 7.2 con el radio por defecto y las nueve bases en juego. Hay dos excepciones al quitar las opcionales: sin
Lobaka, [6491,8607] queda fuera de la zona; y con Tanouka en la plaza, la bomba de [8749,10153] queda a 177 m del centro. Al arrancar, el modo
avisa de los que caen fuera de la zona; la guerrilla mira los límites de 7.2 antes de usar cada punto y se salta el que no los cumpla.

Las otras dos cadenas llevan su propia lista en el archivo de mapa, también de nueve puntos por línea. **En las dos, la línea 2 sin bases opcionales
se queda sin ningún punto de emboscada**, por la regla de los 310 m. Ahí la guerrilla usa bombas, bloqueos y golpes, y el registro lo dice: `linea 2
sin puntos de emboscada que sirvan`.

### 7.5 Cuánta guerrilla y cada cuánto

Un parámetro de la sala, `VIOC_INV_GUER`. **Todos los números son propuesta sin probar.**

| | 0 No | 1 Poca | **2 Normal** | 3 Mucha |
|---|---|---|---|---|
| Hombres vivos a la vez | 0 | 6 | **12** | 18 |
| Calma entre una acción (emboscada, bloqueo, golpe o coche bomba) y la siguiente | — | 25 min | **15 min** | 8 min |
| Acciones con hombres a la vez | — | 1 | **1** | 2 |
| Bombas enterradas a la vez | — | 1 | **2** | 4 |
| Espera entre una bomba y la siguiente | — | 15 min | **10 min** | 5 min |
| Durmientes en una base recién tomada, como mucho | — | 1 | **2** | 3 |
| Coche bomba, uno vivo como mucho y solo desde que tienes una base | no | no | **cada 30 a 45 min** | cada 15 a 23 min |
| Guerrilleros con el cabecilla (aparte, 12 de ION y 2 vehículos) | sin apertura | 7 | **7** | 7 |

La calma varía un 15 % arriba o abajo. El campamento, que tenía aquí su fila, no se ha construido ([7.7](#77-el-campamento)).

**Cuándo empieza.** Al morir el cabecilla, con las camionetas de la carretera ([5.15](#515-la-carretera-camionetas-al-acecho-y-persecución)). Las acciones de este apartado
y las bombas esperan 15 minutos, para no caer todas en el mismo camino, o a que tomes la primera base si es antes (un halcón o un civil muerto acortan la espera de las acciones, no la de las bombas); desde entonces salen en cuanto hay sitio y
alguien a quien atacar. Si las camionetas se apagan (`VIOC_INV_CAR_ACECHO` y `VIOC_INV_CAR_PERS` a 0), no hay espera. Si la partida empieza en una
línea avanzada, la guerrilla está activa desde el principio.

**Qué acción sale.** Se sortea entre las que tienen a quien atacar, con más peso para la emboscada (4) y el golpe (3) que para el bloqueo y el coche
bomba (2); la última que salió pesa bastante menos. El bloqueo no necesita que pase nadie: espera hasta 10 minutos por si aparece algo mejor.

La calma entre acciones se cuenta desde que **acaba** la anterior. Una emboscada puede esperar 15 minutos y un bloqueo dura 20, así que en
nivel 2 el ritmo real va de una acción cada 15 minutos a una cada 35.

Las bombas y los durmientes no gastan acción y llevan su propia regla:

- **Bombas.** Las de la tabla. La mitad llevan una emboscada, y esa **sí** gasta la acción: si aún no toca, la bomba va sola. Hoy, en
  toda la isla, la misión B pone hasta 6 bombas y una cada 3 a 7 minutos; en una ruta corta eso sería un campo de minas.
- **Durmientes.** Salen por sorteo entre los vecinos de la base recién tomada. La cifra es el máximo (`VIOC_IW_SL_TOWN`): puede no
  haber ninguno.

En nivel 2 el reparto habitual es una emboscada de 4 a 6 hombres (hoy son de 4 a 8, `VIOC_IW_AMB_SIZE`; se baja), uno o dos
plantadores y hasta dos durmientes: cabe en 12. Si no caben, la acción espera; nunca se pasa del presupuesto. Cada acción pide además sitio en la
puerta común de IA ([10.3](#103-una-sola-puerta)). La escolta del cabecilla no mira ese tope: son 7 y
él, y en el nivel 1 caben 6. No coincide con nada, porque antes de su muerte no hay otra acción. Los que sobrevivan sí cuentan hasta que se borran.

**Los parámetros antiguos no cuentan aquí.** Bombas, durmientes, coche bomba y emboscadas tienen los suyos en la sala, heredados de la misión B
(`VIOC_IRREG_IEDS`, `_SLEEPERS`, `_VBIED` y `_AMBUSH`). En Invasión no hacen nada: manda solo `VIOC_INV_GUER`.

### 7.6 Las acciones, una por una

#### Emboscada a quien pasa (sin bomba)

| | |
|---|---|
| **Qué ves** | Vas por la carretera y te disparan desde los árboles, a un lado. Suelen ser de 4 a 6: fusiles, una ametralladora, a veces un RPG |
| **Regla** | Se esconden tumbados a 80-200 m del camino, en el punto elegido, antes de que llegues. Disparan cuando un vehículo o un hombre del gobierno pasa a menos de 80 m del punto, si te acercas a 50 m, o si los descubres. Atacan de 2 a 3 minutos |
| **Aviso** | Ninguno antes. Al empezar a disparar: `Emboscada en la ruta a Vagalala: te disparan desde el oeste. Baja del vehiculo, cubrete y rodealos.` |
| **Qué puedes hacer** | Acelerar y salir de la zona, bajar y rodear, llamar a tus helicópteros o a la artillería de tu grupo |
| **Si la ignoras** | Se retira sola. Has perdido lo que te haya dado tiempo a perder |
| **Cómo termina** | Con todos muertos, con menos de dos en pie, a los 3 minutos de ataque, o a los 15 de espera sin que pase nadie. Huyen a la selva y desaparecen sin que los veas |
| **Pega** | Casi solo te toca a ti, y solo si conduces ([7.3](#73-quién-pasa-por-la-carretera)) |
| **Origen y estado** | `VIOC_irregular.sqf`, función `VIOC_IW_fnc_ambushJob`. La variante sin bomba solo existía en la prueba de consola; el modo la usa de verdad y la liga a quien pasa. **Construida, sin probar** |

#### Bomba en la carretera, con o sin emboscada

| | |
|---|---|
| **Qué ves** | A veces, a un hombre agachado al borde de la carretera. Después, una bomba que se puede ver, rodear o desactivar |
| **Regla** | Un plantador, de civil 6 de cada 10 veces, tarda de 20 a 30 s en enterrarla. Nunca va encima de un puente. Estalla con un vehículo a menos de 6 m si él vigila desde lejos, o al pisarla a 3,5 m si ya no está; sin vigilante vale cualquier vehículo, menos los del ejército enemigo, que es su aliado. Dura 40 min, o hasta que su sitio queda fuera de la zona. La mitad llevan una emboscada que ataca **tras la explosión** |
| **Aviso** | General, al entrar en un tramo activo: `Actividad guerrillera en la carretera a Vagalala. Ve despacio y mira las orillas.` Sin decir dónde |
| **Qué puedes hacer** | Matar al plantador antes de que acabe, ir a pie por delante, usar un dron: el MQ-9 marca las bombas que ve |
| **Si la ignoras** | Se queda en la carretera hasta que alguien pase o caduque |
| **Origen y estado** | `VIOC_irregular.sqf`, funciones `iedJob` e `iedSite`. Tanoa, sin confirmar. Cambian el sitio, la cantidad y quién la hace estallar. **Construida, sin probar** |

#### Bloqueo de la guerrilla, con hombres

| | |
|---|---|
| **Qué ves** | Sacos, neumáticos y, en carreteras de 6 m o más, un coche ardiendo que cierra un carril. En las pistas de tierra más estrechas no hay coche. Detrás y a los lados, de 3 a 5 guerrilleros |
| **Regla** | En uno de los puntos de «bloqueo»; en un puente, a la entrada y no encima. Se levanta sin jugadores a menos de 500 m y sin que se vea. **Un carril queda siempre libre**: si se cierra entero, los vehículos de la IA se atascan. Si uno se queda parado 40 s, el coche desaparece |
| **Aviso** | `Bloqueo de la guerrilla en la ruta a Regina, marcado en el mapa. Despejalo o rodealo por la selva.` Con un círculo de 200 m en el mapa |
| **Qué puedes hacer** | Atacarlo, rodearlo, pedir un helicóptero de ataque, o dejarlo |
| **Si lo ignoras** | Mientras sigue ahí, tu ejército no manda vehículos por ese tramo y esas escuadras llegan andando (desde el paso 9, que es cuando los tiene). Hasta entonces, si usas la posición adelantada, ignorarlo no cuesta nada. A los 20 min los guerrilleros se van y los objetos se quitan cuando nadie los ve |
| **Cómo termina** | Sin guerrilleros en pie, o a los 20 min. Despejarlo da al menos 10 min sin acciones nuevas. No da puntos |
| **Origen y estado** | Objetos y reglas de visión de `VIOC_enemy_roadblocks.sqf`; `VIOC_towns_capital.sqf` ya trae un estilo de guerrilla (Tanoa, sin probar). **Los hombres son nuevos**: hoy ese archivo no crea ninguno. **Construido, sin probar** |

Las barreras actuales del ejército enemigo junto a sus pueblos dejan de salir en el modo. Los bloqueos pasan a ser de la guerrilla,
y los únicos controles del ejército son los cuatro de Georgetown, que se montan cuando la capital entra en disputa.

#### Coche bomba

| | |
|---|---|
| **Qué ves** | Un coche civil que viene hacia la base y de pronto acelera |
| **Regla** | Sale de una carretera oculta a 600-1100 m, dentro de la zona. A 200 m se descubre y acelera; explota a 12 m del objetivo. Va contra un pueblo que has tomado o contra la posición adelantada, desde que tienes una base y solo si hay allí dos soldados tuyos y un jugador a menos de 1500 m. Uno vivo como mucho |
| **Aviso** | A 400 m, si alguno de los tuyos lo ve: `Coche sospechoso hacia Vagalala desde el sur. Dispara al conductor antes de que llegue.` |
| **Qué puedes hacer** | Matar al conductor: el coche no explota. Si revientas el coche, explota donde esté |
| **Si lo ignoras** | La explosión es la de una bomba de avión. Puede matar a la unidad de la base; cada muerto tuyo cuesta su punto |
| **Origen y estado** | `VIOC_irregular.sqf`, funciones `vbLaunch` y `vbDash`. Tanoa, sin confirmar. El aviso y los objetivos son nuevos. **Construido, sin probar** |

#### Golpe a un pueblo tomado

| | |
|---|---|
| **Qué ves** | Un grupo de guerrilleros entra en un pueblo tuyo disparando, hace daño y se va |
| **Regla** | De 4 a 6 hombres contra una base que el enemigo puede recuperar y que tiene vecinos. Salen de un sitio oculto a 320-700 m del centro, dentro de la zona, y se retiran a los 3 minutos de llegar o al quedar menos de dos en pie. No toman nada, **no cuentan en el círculo**, ni disparan a propósito a los vecinos |
| **Aviso** | `La guerrilla ataca Vagalala. Vuelve o deja gente guardandola.` |
| **Qué puedes hacer** | Volver, desplegar en el pueblo, o confiar en los seis hombres que lo guardan |
| **Si lo ignoras** | Puede que pierdas a parte de la unidad que lo guarda, y un contraataque del ejército lo tiene más fácil. Los civiles que mate la guerrilla no te cuestan nada |
| **Origen y estado** | Es la acción más directa de lo que pidió el dueño, la guerrilla contra la población. **Construido, sin probar** |

#### Durmientes en la base recién tomada

| | |
|---|---|
| **Qué ves** | Civiles en las calles. Uno saca una pistola a tu espalda. Otro te sigue de lejos y te delata |
| **Regla** | En la base que el invasor acaba de tomar, hasta 2 en nivel normal, durante los primeros 15 min. El durmiente ataca a 25 m si sois cuatro o menos. El halcón te ve a 220 m y avisa cada 30 s |
| **Dónde** | Solo donde hay vecinos: Vagalala, Tanouka, Regina, Lobaka y Georgetown. El aeropuerto y la central no los tienen, porque la misión no pone civiles en aeródromos ni centrales. El puerto y el ingenio sí los tendrían, según el código: sin comprobar |
| **Aviso** | Al tomar la base: `Revisa las casas de Vagalala: puede quedar gente armada entre los civiles.` |
| **Qué puedes hacer** | Moverte acompañado, vigilar a quien se acerca. No disparar a cualquiera |
| **Si lo ignoras** | A los 15 min el riesgo acaba. Lo que un halcón avisa adelanta la siguiente acción |
| **Origen y estado** | `VIOC_irregular.sqf`. Tanoa, sin confirmar. Hoy salen en pueblos enemigos y en los tomados hace menos de 30 min; el modo deja solo los segundos. **Construido, sin probar** |

### 7.7 El campamento

**No se construye en la primera entrega**: llega en el paso 12. Hoy los claros de la tabla sirven solo de sitio al que huir cuando una partida se
retira. Lo que sigue es el diseño.

**Qué ves.** Humo entre los árboles, un camión con tiendas y unos cuantos guerrilleros. Suele descubrirlo un dron, un documento
capturado o quien se mete en la selva.

**Regla** (propuesta sobre `VIOC_enemy_camps.sqf`, sin probar). Hay uno como mucho, en un claro de selva que caiga dentro de la zona activa. De
él salen y a él vuelven las emboscadas. Lo guardan 4 hombres, contados en los 12, que solo existen si hay un jugador a menos de 900 m. Se
destruye llegando a pie a 30 m o quemando el camión. Cuando su claro queda fuera de la zona, desaparece sin que se vea.

| Claro | Línea en la que cae junto a la base que se ataca | A qué distancia |
|---|---|---|
| [10687,8850] | 1 | 865 m de Vagalala |
| [9697,10965] | 2 | 1014 m de Tanouka |
| [7498,9649] | 2 y 3 | 1072 m del ingenio y 1126 m de la central |
| [8308,8434] | 3 | 888 m de la central |
| — | 4, 5 y 6 | **Ninguno**: junto al aeropuerto, Regina, Lobaka y la capital no hay ningún claro calculado |

Un claro sigue dentro una línea más, mientras el enemigo pueda recuperar la base que tiene al lado: por eso en la línea 4 todavía puede quedar
uno junto a la central. De Regina en adelante no hay campamento, y las emboscadas salen de un sitio oculto cualquiera dentro de la zona.

**Qué se gana.** Veinte minutos sin emboscadas ni bloqueos, y el siguiente campamento sale en otro claro. Aviso: `Campamento destruido.
La carretera queda tranquila un buen rato.` No da puntos.

**Si lo ignoras.** Nada peor que el ritmo normal. Es un objetivo voluntario, para cuando apetezca salir de la línea.

### 7.8 Cómo encaja con las demás reglas

| Regla del modo | Qué pasa con la guerrilla |
|---|---|
| Nadie fuera de la zona activa | La cumple entera, como todos ([5.11](#511-la-zona-activa-nadie-aparece-fuera)) |
| Ejército enemigo | Son aliados: no se disparan ni se estorban |
| Nada aparece a la vista | La cumple entera, también al desaparecer |
| Topes 40/60 | Fuera. Presupuesto propio, dentro del límite total de IA |
| Captura | No cuenta ni estorba, aunque un golpe o un fugitivo entre en el círculo |
| Posición adelantada | La cierra si se acerca a menos de 250 m. Sus escondites se eligen para que siempre quede una que se pueda abrir ([7.2](#72-dónde-actúa-y-dónde-nunca)) |
| Puntos | Sus muertos no le cuestan puntos a nadie. Los tuyos sí |
| Dinero | Cobras lo habitual de la misión, el 40 % del precio del soldado, por cada guerrillero de la escolta, de la camioneta de la carretera, de una emboscada, de un bloqueo o de un golpe. El cabecilla, los mercenarios de ION que lo guardan o que van en su camioneta de la carretera, los durmientes, halcones, plantadores de civil y el conductor del coche bomba no pagan |
| Un suceso a la vez | Lleva reloj propio: un infiltrado y una emboscada pueden coincidir |
| Concentración de la IA | Dos de cada tres acciones de carretera van a la que une tu última base con la que atacas |
| Rendimiento | Es lo primero que se deja de crear si bajan los fotogramas |

### 7.9 Matar civiles

Hoy cuesta 1000 de dinero por civil desarmado y vuelve hostil el pueblo durante 30 minutos (`VIOC_irregular.sqf`; Tanoa, sin
confirmar). El dinero se queda. En el modo, además, cada civil muerto **adelanta 5 minutos** la siguiente acción guerrillera, y con tres en diez
minutos la actividad sube un nivel durante media hora. Salen dos avisos: el de siempre, con el dinero, y `La guerrilla gana gente en la zona por ese
civil: su proximo ataque llegara antes. Mira antes de disparar.` Matar a un durmiente antes de que se descubra no se castiga, igual que ahora.

Los dos castigos van juntos. Con el «castigo por matar civiles desarmados» en «No» en la sala (`VIOC_CIV_PENALTY`) desaparecen **los dos**, el del
dinero y el de la guerrilla.

Los civiles muertos que se ven en los pueblos desde el principio ([7.10](#710-huellas-de-la-guerrilla-en-los-pueblos)) no cuentan aquí: ni castigo,
ni aviso, ni puntos.

### 7.10 Huellas de la guerrilla en los pueblos

Lo pidió el dueño después de la primera partida. Cuando el frente llega a un pueblo se ve que la guerrilla pasó antes: coches y furgonetas quemados en el arcén, un
cráter, un control quemado, un local saqueado, un coche de la policía local quemado y civiles muertos, algunos funcionarios del gobierno y a veces
uno o dos policías. Son escenas quietas: no pelean, no cuestan puntos ni dinero y no gastan soldados de la IA. Instalado el 2026-12-30; nadie lo ha visto en el juego.

| Base | Destrucción | Escenas con muertos | Muertos |
|---|---|---|---|
| Vagalala, Tanouka, el ingenio, Regina, Georgetown y Lami | 3 escenas | 2 o 3 | 4 a 7 |
| Lobaka y el puerto de Georgetown | 2 | 1 | 2 |
| Central eléctrica | 2 | 0 | 0 |
| Aeropuerto y cuarteles | 0 | 0 | 0 |

Es la tabla en «Normal»; en la sala se puede poner «Pocas», «Muchas» o «No» (`VIOC_INV_ESCENAS`). El coche de policía es una de las escenas con muertos
y sale en unos seis de cada diez pueblos.

- **Cuándo.** Después de que la guerrilla se levante, en las bases de la línea que se ataca y en las de la siguiente. Se ponen y se quitan cuando
  ningún jugador está a menos de 300 m ni las tiene a la vista a menos de 900 m; si no puede ser, se omiten y lo dice el registro. Más lejos, con una
  mira o desde una aeronave, se podría ver aparecer alguna. Se quitan cuando la base queda dos líneas por detrás.
- **Dónde.** En arcenes y junto a fachadas, entre 60 y 240 m del centro. Nunca en la calzada, en el círculo de captura, junto a un punto intermedio, en un
  claro de helicóptero ni delante de una puerta.
- **Humo y fuego.** Dos a la vez como mucho, 20 minutos cada uno. Se encienden con alguien a menos de 1200 m que no vea la escena, pero el humo sale
  por encima de los tejados: se puede ver nacer, y también apagarse.
- **Las casas del mapa no se tocan** ([mejora 32](#134-el-frente)).
- **Los muertos** no se pueden arrastrar ni cargar. Pueden entretener a la IA: una escuadra que vea uno puede ponerse a registrar las casas de al lado en
  vez de ir al centro, como con cualquier muerto del combate. Hay que mirarlo en la primera partida ([mejora 33](#134-el-frente)).

---

## 8. Los 55 sistemas de Tanoa dentro del modo

26 se quedan como están, 22 cambian y 7 se apagan. La numeración es solo de este documento. Entre los que cambian hay dos que
en la práctica no se verán: los rastreadores (31) y el campamento del ejército enemigo (dentro del 30), porque no caben en la zona activa.

La tabla 8.2 describe el modo completo. En la primera entrega están adaptados, entre otros, la guerrilla y los bloqueos (27 a 29), los mercenarios de
Georgetown (32), la capital y la lista de pueblos (33), el frente (34), la limpieza de rezagados (35), los drones de la IA (42), las bases avanzadas
(44), la repetición (47, en parte) y el despliegue (48). Lo que depende de vehículos, apoyos y sucesos espera a los pasos 8 a 12.

### 8.1 Se conservan (26)

| N.º | Sistema | Archivo o parche | Nota | Estado hoy |
|---|---|---|---|---|
| 1 | A-10 y Ghostrider | `VIOC_air_support.sqf` | Con precio y espera | Visto; luego corregido un cierre del juego |
| 2 | Helicópteros de ataque | `VIOC_heli_attack.sqf` | Con vigilante desde el 2026-12-30: al que se queda parado se le repite la orden y, si no arranca, se retira y se devuelve su parte | Probado el 2026-12-30: de dos pedidos, uno no acudió y el otro atacó (17 bajas) y perdió los tres aparatos. El vigilante, sin probar |
| 3 | Inserción en Little Bird | `VIOC_specops.sqf` | Sigue las reglas de los equipos pedidos | Sin probar |
| 4 | Dron MQ-9 | `VIOC_uav_request.sqf` | Ve bombas y campamentos; la guerrilla, en verde | Sin confirmar |
| 5 | Órdenes de tiro | `VIOC_fire_orders.sqf` | — | Visto |
| 6 | Marcas de drones propios | `VIOC_uav_marks.sqf` | — | Sin probar |
| 7 | Inhibidores y escolta | `VIOC_ew_drones.sqf` | Vale para las escuadras del director; la guerrilla no los recibe, porque solo mira Oeste y Este | Sin probar |
| 8 | Cámara de impacto | `VIOC_killcam.sqf` | — | Sin probar |
| 9 | Civiles | `VIOC_civilians.sqf` | Salen cerca del jugador, como hoy; no siguen la zona activa. Cuentan en el límite total de IA | Sin confirmar |
| 10 | Coches civiles | `VIOC_civ_vehicles.sqf` | — | Sin confirmar |
| 11 | Taller de armas | `VIOC_weapon_workshop.sqf` | — | Sin confirmar |
| 12 | Ficha del arma | `VIOC_weapon_info.sqf` | — | Sin confirmar |
| 13 | Equipo extra y desbloqueado | parches `gear_extra`, `gear_unlock_all` | Se añaden 171 artículos y 5 aeronaves ([14.1](#141-mods-de-equipo)) | Bien; lo nuevo, sin probar |
| 14 | Vestuario | `VIOC_wardrobe.sqf` | — | Sin confirmar |
| 15 | Ropa de selva | `VIOC_TropicalGear.sqf` | Va por clase de soldado: la guerrilla conserva la suya | Visto |
| 16 | Catálogo de vehículos | `contemporary_assets`, `units_extra`, `vehicles_start` | — | Bien |
| 17 | Naciones: Colombia y narcoinsurgencia | `VIOC_nation_col.sqf`, `VIOC_Narco.sqf` | — | Visto |
| 18 | Armas de la IA | `VIOC_AI_Loadout.sqf` | — | Bien |
| 19 | Voces en español | `VIOC_voices_es.sqf` | — | Sin confirmar |
| 20 | Límite de IA y limpieza | `VIOC_perf_cleanup.sqf` | Su tope pasa a ser el límite total del modo | Visto |
| 21 | Vehículos atascados | `VIOC_perf_stuck.sqf` | Actúa a los 300 s: segunda red tras la regla de 120 s del modo | Sin probar |
| 22 | Utilidades del jugador | `VIOC_player_utils.sqf` | — | Sin confirmar |
| 23 | Reaparecer en 7 s | parche `player_respawn` | — | Sin probar |
| 24 | Guardado de equipos muertos | parche `save_dead_teams` | Sobra, porque el modo no guarda; no estorba | Corregido |
| 25 | Dotaciones completas y disparo desde el vehículo | `VIOC_crew_fix.sqf` | — | Sin confirmar / sin probar |
| 26 | Construcciones, suelo de campamentos y cuerpos | `base_structures_style`, `camp_ground_fix`, `corpses` | — | Sin confirmar |

### 8.2 Se adaptan (22)

| N.º | Sistema | Archivo | Qué cambia | Estado hoy |
|---|---|---|---|---|
| 27 | Guerrilla de pueblos | BECTI, `Server_SpawnTownResistance.sqf` | Deja de guarnecer. Sus clases y su ropa pasan a la guerrilla del modo | Visto |
| 28 | Guerra irregular (bombas, emboscadas, durmientes, coche bomba, castigo) | `VIOC_irregular.sqf` | Dentro de la zona activa y con presupuesto propio. Se levanta al morir el cabecilla; sus primeras acciones esperan 15 minutos, o a la primera base tomada, mientras la carretera tiene camionetas ([5.15](#515-la-carretera-camionetas-al-acecho-y-persecución)) | Sin confirmar |
| 29 | Bloqueos | `VIOC_enemy_roadblocks.sqf` | De la guerrilla, con 3-5 hombres, en los puntos de la tabla 7.4 | Sin probar |
| 30 | Campamentos | `VIOC_enemy_camps.sqf` | El del ejército enemigo **no sale**: iba en la línea de detrás, que ya no tiene a nadie. La variante guerrillera, en un claro dentro de la zona, está sin construir | Sin probar |
| 31 | Rastreadores | `VIOC_trackers.sqf` | **Apagados** (`VIOC_TRACKERS` = 0): salen junto a bases que aún no se disputan, fuera de la zona | Sin probar |
| 32 | Mercenarios ION | `VIOC_mercenaries.sqf` | Georgetown, solo mientras se disputa, la guardia del cabecilla en la apertura y una de las camionetas de la carretera. Sin guardia en el cuartel. Sus clases y su equipo los usan también 2 de cada 8 escuadras del enemigo, sin pasar por este sistema | Sin confirmar |
| 33 | Capital y lista de pueblos | `VIOC_towns_capital.sqf`, `VIOC_towns_curated.sqf` | Fuera la lista de 24, la guarnición triple y la victoria. Quedan los 4 controles y las armas fijas de Georgetown: el modo los monta cuando la capital entra en disputa | Visto |
| 34 | Frente | `VIOC_front_line.sqf` | Decide por líneas, no por distancia. Sigue encendido | Sin confirmar |
| 35 | Rezagados tras una captura | `VIOC_town_cleanup.sqf` | Se retiran hacia la base en disputa. No toca a las escuadras del director, que tienen su propia limpieza al salir de la zona | Corregido; la retirada, sin confirmar |
| 36 | Transporte de la IA | `VIOC_ai_transport.sqf` | Apagado como sistema; se usan sus funciones de subir y bajar | Sin confirmar |
| 37 | Asalto aéreo | `VIOC_air_assault.sqf` | Reloj de Invasión, un viaje a la vez, sin pagar. El del enemigo hoy está apagado: se enciende en el paso 10 | El tuyo, sin confirmar; el enemigo, sin probar |
| 38 | Apoyo aéreo de la IA | `VIOC_ai_air_support.sqf` | Lo pide el director, contra la base en disputa y con una oleada. El de la insurgencia es **código nuevo**: hoy está excluida | Sin uso en la misión B |
| 39 | Operaciones especiales de la IA | `VIOC_specops.sqf` | Solo bases en disputa; dentro del tope de su ejército | Bien (versión inicial) |
| 40 | Operaciones que pide el jugador | `VIOC_specops_request.sqf` | Solo bases que se puedan atacar; 5 equipos y 25 hombres como mucho (hoy, 8 equipos) | Sin confirmar |
| 41 | Ir con el equipo (paracaídas, helicóptero, Little Bird) | `VIOC_para_join.sqf` | Igual, con los límites de arriba | Paracaídas sin confirmar; el resto sin probar |
| 42 | Drones FPV | `VIOC_fpv_ai.sqf` | Hoy solo recorre las escuadras de BECTI: el modo le da las del director ([11.10](#1110-quién-cuenta-como-enemigo-y-quién-ve-a-las-escuadras)). El enemigo, con 2 parejas y piloto matable, en el paso 10 | Sin confirmar |
| 43 | Aeródromos | `VIOC_airfields.sqf` | Rearme y defensas cuando el aeropuerto es tuyo. Sin aviones aparcados lejos | Sin confirmar |
| 44 | Bases avanzadas (comprar en el frente) | `VIOC_forward_bases.sqf` | Sigue sirviendo para **comprar en el frente**, sin exigir fábrica. El despliegue lo lleva el modo | Sin confirmar |
| 45 | Fortificaciones | `VIOC_fortifications.sqf` | Se suma el turno de construcción enemiga (paso 11). Sus nidos no deben apuntar a la guerrilla ([11.9](#119-la-guerrilla-como-bando-propio)) | Bien |
| 46 | Sitios militares | parches sobre BECTI | Se quedan las armas fijas; la guarnición extra, no | Sin confirmar |
| 47 | Repetición de la guerra | `VIOC_war_replay.sqf` | Hoy solo sigue a las escuadras de BECTI. El modo le suma las del director. La guerrilla, las líneas, los puntos, las bombas y los bloqueos **no salen todavía** (mejora 23) | Visto |
| 48 | Reaparecer en cualquier parte | parche `respawn_anywhere` | Cuartel, bases propias y posición adelantada, que sale elegida; lo demás, solo dentro de la zona activa ([5.4](#54-dónde-despliega-el-jugador)) | Bien |

### 8.3 Se apagan (7)

| N.º | Sistema | Archivo o parche | Por qué | Qué se aprovecha | Estado hoy |
|---|---|---|---|---|---|
| 49 | Asalto mercenario a la capital | `VIOC_merc_ops.sqf` | El director decide los ataques | — | Sin probar |
| 50 | Reglas de la misión B | `VIOC_mission_b.sqf` | Inicio, ofensiva y victoria las pone el modo | Las comprobaciones de «sin que se vea» | Visto, sin la ofensiva |
| 51 | Refuerzo de la capital | `VIOC_capital_reinforce.sqf` | Lo sustituyen las reservas y el director. Además, traía gente de fuera de la zona | El camión que llega sin verse | Sin confirmar |
| 52 | Contraataque y pinza | `VIOC_ai_tactics.sqf` | Los decide el director | La forma de entrar en una base por dos lados | Sin confirmar |
| 53 | Escuadras aéreas de la IA | parche `ai_air_teams` | Las sustituyen los relojes de apoyo | — | Sin confirmar |
| 54 | Refuerzos cerca del jefe | parche `ai_front_spawn` | El director trae las escuadras a los puntos intermedios | — | Bien |
| 55 | Dinero e investigación de la IA de BECTI | `ai_squads_resync` y otros | Sin escuadras compradas no hacen nada | **Se queda encendida** la habilidad de los aliados, `VIOC_ai_allies.sqf` | Sin confirmar |

---

## 9. Dinero, guardado y victoria

**Dinero.** Se conserva, por decisión del dueño, para lo que es del jugador: equipo, vehículos, apoyos y operaciones. Las escuadras
del director son gratis. Los puntos y el dinero son dos cuentas separadas: los puntos deciden la partida, el dinero decide con qué
la juegas. Dura lo que dura la partida: como no se guarda, no pasa a la siguiente.

BECTI paga según los pueblos que tienes, así que un invasor sin bases cobraría **cero**. Por eso, además de lo de BECTI, hay una paga fija para los
dos bandos, en dinero y en suministro, cada 60 s. Valor de partida, **propuesta sin probar**: 400 de dinero por minuto, que da para un A-10 cada
cuarto de hora, y 200 de suministro; los dos se cambian en la sala. El suministro importa: la misión arranca con 25.000 y levantar todas las
estructuras del cuartel cuesta unas 33.000.

**Guardado.** El modo **no guarda**. No es solo que falte: el dueño prefiere que no se guarde («hacer el despliegue después toma más tiempo»), y
ya verá si lo quiere más adelante. En lo técnico también ayuda: el guardado de BECTI no sabe nada de líneas, puntos ni escuadras, y
cargar una partida a medias la dejaría incoherente.

Como la campaña 1 ronda las 6,6 horas ([4.5](#45-las-tres-cadenas)), hay dos parámetros en la sala que hacen de alivio:

| Parámetro | Qué hace |
|---|---|
| `VIOC_INV_INICIO`, línea inicial (1 a 6) | Con 3, por ejemplo, la partida empieza con Vagalala, Tanouka y el ingenio ya tuyos y la central por atacar. No hay operación del cabecilla. El defensor sale con 300 puntos por cada línea que le queda, y las bases ya tuyas no dan premio. Dinero y suministro, los de siempre |
| `VIOC_INV_OPCIONALES` (sí por defecto) | En «no» se quitan el ingenio, Lobaka y el puerto: seis bases, unas 4,4 horas |

Sirve para jugar la campaña en varias tardes: apuntas en qué línea lo dejaste y la siguiente empieza ahí. Lo que no se recupera es lo
comprado, lo construido ni los puntos que te quedaban.

Si algún día se quiere guardar, lo mínimo sería el dueño de cada base, los puntos, las reservas gastadas y el dinero; las escuadras volverían a
llegar solas (mejora 29).

**Victoria.** Solo por puntos. Se apagan la victoria por comandante y pueblos de BECTI, la de la capital y la de la misión B. Si destruyen
el cuartel, la partida sigue, y se puede seguir desplegando en su sitio.

---

## 10. Presupuesto de IA y rendimiento

### 10.1 La tabla única

Todo soldado de la IA cae en una fila y solo en una. Los totales son **estimaciones nuestras**. Lo medido es poco: en la misión A, 120 a 147
IA a los 10 minutos con unos 33-41 fotogramas por segundo, en dos partidas cortas; y en la misión B, una hora de hoy con 27, 25, 27, 19 y 15
fotogramas, sin anotar cuánta IA había ([10.4](#104-fotogramas)).

| Quién | Normal | Pico | ¿Tope 40/60? | ¿Cuenta en el círculo? | ¿Cuesta un punto? |
|---|---|---|---|---|---|
| Escuadras de ataque y unidades de base, incluidas las que llegan en vehículo o helicóptero, los contratistas y los mercenarios de Georgetown | 100 | 100 | **Sí** | Sí | Sí |
| Operaciones especiales que manda la IA y equipo que guarda una base | (dentro) | (dentro) | **Sí**, en el de su ejército | Sí | Sí |
| Unidades de base que entran con el tope lleno | 6 | 12 | Lo rebasan a propósito (INV L1501) | Sí | Sí |
| Dotaciones de vehículos de combate, 3 por ejército | 14 | 18 | No | Sí, dentro del vehículo | Sí |
| Artilleros de armas fijas, incluidos los de los controles de Georgetown | 10 | 18 | No | Sí | Sí |
| Parejas de drones y de francotiradores | 6 | 10 | No | Sí, si están dentro | Sí |
| Grupo del jugador (hasta 12) | 8 | 12 | No | Sí | Sí |
| Operaciones que pide el jugador | 8 | 25 | No, pero con tope propio: 5 equipos y 25 hombres | Sí | Sí |
| **Guerrilla**, todo incluido. El cabecilla y sus 7 van aparte, antes de que empiece lo demás | 8 | 12 (18 en nivel 3) | No; presupuesto propio | **No** | **No** |
| Guardia de ION del cabecilla: 12 a pie y 2 artilleros. Solo en la apertura, cuando no hay oleadas: no suma en el total | 0 | 14 | No | Durante la apertura sí; después, no | Sí |
| Camionetas de la carretera: 2 al acecho y 1 por persecución, de 2 hombres. Hasta la primera base | 4 | 6 | No | No | Los de ION |
| Represalia, hoy apagada: 12 guerrilleros, 7 de ION, 4 en las camionetas, el conductor del coche bomba y 8 soldados tuyos. Antes de la primera oleada: no suma en el total | 0 | 32 | No | En el cuartel no hay círculo | Los de ION y los tuyos |
| Un suceso (infiltrados o asalto en helicóptero) | 5 | 6 | No | Sí | Sí |
| Civiles | 12 | 24 | No | No | No |
| Pilotos y tripulantes de drones | 4 | 10 | No | No | Sí, los pilotos |
| Jefes quietos de BECTI (~31) y dos comandantes | 33 | 33 | No | No | No |
| **Total** | **214** | **280** | | | |

**Qué ha cambiado en la cuenta** respecto a la primera versión, que sumaba 207 y 272:

- *Unidades de base, 6 y 12* (antes 5 y 10). Ya no hay unidades de 5 en la línea de detrás: todas son de 6.
- *Artilleros, 10 y 18* (antes 4 y 8). La cifra vieja se quedaba corta. Contadas en el archivo de la misión, las armas fijas de las bases en
  disputa son 3 en la línea 1, hasta 10 en las líneas 2, 3 y 5, 7 en la 4 y 12 en la 6, cuando siguen en disputa Regina y Lobaka. Los
  controles de la capital suman 6 más. Las seis dotaciones de la fortificación enemiga (paso 11) entran solo si queda sitio.
- *Sucesos, 5 y 6* (antes 5 y 10). Los diez eran los del convoy, que está aplazado.
- *Fuera*: el campamento del ejército enemigo y los soldados de los controles de Georgetown que esperaban con la capital en segunda línea.
  Iban dentro de los 40, así que no cambian la suma.
- *Los obreros de BECTI* no están en la tabla: los compra quien manda, trabajan en el cuartel y no cuentan ni para el tope, ni en el círculo, ni en
  puntos. Solo ocupan sitio en el total.
- *Los muertos de las escenas* ([7.10](#710-huellas-de-la-guerrilla-en-los-pueblos)) tampoco están: no son IA viva. Tienen su propio tope, 28 cuerpos y
  200 objetos en toda la partida, y los cuerpos caben en los 120 cadáveres que ya permite la misión.

**La primera entrega se queda por debajo de esas sumas**, porque aún no trae vehículos, francotiradores, drones nuevos ni sucesos.

El límite total es `VIOC_PERF_MAX_AI`, que baja de 500 a **300 hasta medir**. El pico cabe con poco margen (286 si la guerrilla está en
nivel 3), así que las filas no pueden llegar todas a su máximo a la vez: de eso se encarga la función de reparto. En Reforger se dejan 8
plazas libres para lo que llega por otros caminos (dotaciones, drones, francotiradores) y se pide que todos los sistemas usen la misma
cuenta (INV L1520-1537). Hoy cada sistema de Tanoa deja libre lo suyo, entre 0 y 40 plazas; el [apartado 10.3](#103-una-sola-puerta)
los iguala.

El contador actual suma **todas** las unidades que no son jugadores: los civiles y los jefes quietos gastan plaza. Las operaciones que
pide el jugador quedan fuera del tope de 60 para que nunca le quiten escuadras a su ejército, pero dentro del límite total y con un tope
de 5 equipos y 25 hombres, la misma cuenta que Reforger (INV L3121-3155). Va en equipos y en hombres porque el panel ofrece equipos de 4,
6 y 8, no de 5.

Los topes se eligen en la sala. Con los más altos, 50 y 75, el pico pasa a 305 y ya no cabe en 300: habría que subir también el límite total.

### 10.2 Los ocho sistemas que hoy crean soldados por su cuenta

| Sistema | Hoy puede crear | Dónde cae en el modo |
|---|---|---|
| Campamentos | 12 por campamento, 24 por bando; hoy solo los pone el enemigo | El del ejército enemigo no sale. El guerrillero, sin construir; cuando exista, dentro de los 12 |
| Mercenarios ION | 8-12 por zona, hasta 36 | Georgetown y escuadras de ataque: dentro de los 40. En el cuartel, nadie |
| Asalto aéreo | 24 por bando; hoy solo vuela el del jugador | Dentro del tope de su ejército, un viaje a la vez |
| Operaciones especiales | De la IA, 50 por bando (5 a la vez). Las que pides, 64 (8 equipos de 8) | Las de la IA, dentro de su tope. Las del jugador, fila propia: 25 |

Los otros cuatro se apagan: rastreadores (5 por jugador), asalto mercenario (un grupo), ofensiva de la misión B (hasta 60) y refuerzo de
la capital (hasta 24). La guerra irregular ya pide permiso antes de crear a alguien, pero solo mira el límite total; en el modo mira
además sus 12.

### 10.3 Una sola puerta

Una función, `VIOC_INV_fnc_room [clase, cuantos, bando, callado]`, contesta sí o no y **todos** los sistemas la llaman. Hoy hay **diez puertas**
distintas, cada una con su margen. Si se dejaran como están, con el límite en 300 los campamentos pararían a las 260 IA y el asalto aéreo
a las 270, mientras la guerrilla seguiría creando hasta las 300: justo al revés de lo que se quiere. Cómo se redefine cada una está en
el [apartado 11.4](#114-funciones-que-se-redefinen-sin-tocar-su-archivo).

El orden sale de un solo número por clase, las plazas que deja libres antes de crear a alguien (propuesta). Se deja de crear por este
orden: guerrilla nueva (40 libres, para a las 260 IA), sucesos (32), drones y francotiradores (24), vehículos y apoyos (16), escuadras de
ataque y lo que pide el jugador (8) y, lo último, unidades de base (0). Lo que ya está en el mundo no se borra por falta de sitio. La puerta
va en la Entrega 1.

### 10.4 Fotogramas

**El punto de partida es peor de lo que suponíamos.** Una hora de la misión de Colombia, hoy, con el juego de Windows bajo CrossOver, dejó en el
registro 27, 25, 27, 19 y 15 fotogramas por segundo. **No sabemos por qué**: puede ser la IA, el terreno, los mods o la capa de CrossOver, y
nadie anotó cuántos soldados había. Lo que sí está claro es que los umbrales de la primera versión eran optimistas: daban por buena una media
de 30, que no se alcanzó en ninguna de las cinco lecturas, y frenaban a 25, el terreno normal de esa partida.

- **Freno** (`VIOC_INV_FPS_MIN`), ahora en **20** por defecto; en la sala, sin freno, 15, 20, 25 o 30. Si la media de 30 s baja de ahí, no
  llegan escuadras de ataque nuevas ni acciones de guerrilla. Se suelta al subir 2 por encima, para que no esté saltando. El modo original
  **no** lo tenía: es un añadido (INV L5173-5182).
- **Se apunta siempre.** Cada 30 s el modo escribe `[VIOC INV] fps min=… med=… ia=…`: con el número de soldados al lado, una partida normal
  basta para saber si la culpa es de la IA.
- **Se mide aparte** (paso 1): 40 contra 60 soldados peleando en una base, 15 minutos fuera y 15 dentro.
- **Si no basta**, se bajan los topes guardando la proporción: 30/45 antes que 40/60 con tirones. Están en la sala.
- **Lo que juega a favor**: este modo no reparte soldados por 24 pueblos. Los junta en un trozo de la isla, y fuera no hay nadie. Que eso se
  note en los fotogramas está por ver.
- La IA de las bases en disputa no se duerme nunca (INV L1453); la simulación reducida queda para los jefes quietos, si se
  comprueba que BECTI lo tolera.

---

## 11. Cómo se construye

La primera entrega está escrita. Los nombres de este apartado son los de su código del 2026-12-28; lo que todavía no existe (vehículos y sucesos)
lleva el nombre previsto y puede cambiar.

### 11.1 La decisión: un híbrido

Un escenario nuevo, `tanoa_invasion_col`, en la carpeta `VIOBECTICW_INV_COL_tanoa`: los mismos **76 parches** de la misión B y, al final, seis más:
`invasion_params`, `invasion_modo`, `invasion_director`, `invasion_guerrilla`, `invasion_ace` e `invasion_tienda`, en ese orden. BECTI sigue poniendo
tienda, equipo, cuartel, comandante y apoyos. Un director propio sustituye cuatro cosas: escuadras, captura, guarniciones y victoria.

| Opción | Por qué no |
|---|---|
| Poner las reglas encima de todo BECTI | Dos directores peleándose: las escuadras de BECTI reciben orden nueva en cada ciclo |
| Misión nueva sin BECTI | Se pierde la tienda, los apoyos, las operaciones y la guerrilla hasta portarlos; 45 de los 47 archivos `VIOC_` usan BECTI |
| **Híbrido** | Se conserva todo eso. Una parte de nuestros sistemas busca sitio con tres piezas (la lista de pueblos, el dueño de cada uno y «¿es retaguardia?»), y si las tres dicen la verdad del modo se concentran solos. Cuáles sí y cuáles piden trabajo, en [11.4](#114-funciones-que-se-redefinen-sin-tocar-su-archivo) |

### 11.2 Archivos nuevos

| Archivo | Contenido | Parche | Líneas |
|---|---|---|---|
| `VIOC_INV_mapa.sqf` | La bandera `VIOC_INV_ON`, los parámetros y el arranque de cada base (`VIOC_INV_fnc_townReady`); las cadenas, con sus bases, cuarteles, puntos intermedios, puntos de carretera, casas y selva; dueños al empezar. En todas las máquinas | `invasion_modo` | 482 |
| `VIOC_INV_core.sqf` | La zona activa, «¿lo vería el jugador?», funciones redefinidas, paga fija, la puerta de IA, crear escuadras, retirada de lo que queda fuera, registro y consola | `invasion_modo` | 902 |
| `VIOC_INV_mezcla.sqf` | Quién defiende los puntos: turno de insurgencia, ION y guerrilla por base, clases, equipo, ropa, paga y consola. Solo en el servidor | `invasion_modo` | 257 |
| `VIOC_INV_regla.sqf` | Quién puede atacar qué, captura, puntos, reservas, objetivo de cada ejército, posición adelantada, arranque y final | `invasion_modo` | 604 |
| `VIOC_INV_cliente.sqf` | Marcador, marcas, avisos, lista de despliegue | `invasion_modo` | 507 |
| `VIOC_INV_director.sqf` | Turno, alarmas, planes, escuadras, oleadas, unidades de base, repetición | `invasion_director` | 1048 |
| `VIOC_INV_guerrilla.sqf` | Alianza, apertura y cabecilla, camionetas de la carretera, represalia contra el cuartel (apagada), ritmo, emboscada, bomba, bloqueo, golpe, coche bomba, durmientes y castigo por civiles | `invasion_guerrilla` | 3782 |
| `cba_settings.sqf` y `VIOC_INV_ace.sqf` | Los 131 ajustes forzados y lo que hay que reponer cuando ACE está cargado ([14.1](#141-mods-de-equipo)) | `invasion_ace` | 161 y 73 |
| `VIOC_INVT_gear_rows.sqf`, `VIOC_INVT_gear_fix.sqf`, `VIOC_INVT_air.sqf` | Las filas de la tienda y las aeronaves del jugador | `invasion_tienda` | 129, 27 y 88 |
| `VIOC_INV_escenas.sqf` | Las huellas de la guerrilla en los pueblos ([7.10](#710-huellas-de-la-guerrilla-en-los-pueblos)): qué escenas lleva cada base, dónde caben, crearlas y quitarlas sin que se vea, y el fuego en cada cliente | `invasion_escenas` | 969 |
| `VIOC_INV_vehiculos.sqf` | Vehículos con tropa y atascos | Sin construir | 500-700, estimadas |
| `VIOC_INV_sucesos.sqf` | Infiltrados, asalto en helicóptero, rescate, limpieza | Sin construir | 300-450, estimadas |

Todo en SQF sin acentos, con el prefijo `VIOC_`. No hizo falta un archivo para buscar sitios de aparición, porque los puntos intermedios son fijos.

**Cómo arrancan el director y la guerrilla.** Definen `VIOC_INV_fnc_directorInit` y `VIOC_INV_fnc_guerrillaInit`, y el bucle de la regla las llama una
vez cuando los pueblos están montados, primero el director. Antes, `VIOC_INV_fnc_esperaModulos` espera a que los dos archivos hayan cargado: 60 s
como mucho si los ve en la misión y 15 s si no los ve. Solo entonces publica `VIOC_INV_LISTA`. Si uno falta, la partida sigue y lo dice en pantalla:

- *Sin director*: una guarnición de 6 en cada base en disputa y nada más. Las escuadras de BECTI siguen apagadas; para tenerlas hay que poner el
  director en «No» en la sala.
- *Sin guerrilla*: no hay apertura ni alianza, y la invasión empieza sin esperar.

Para saber qué pasa se apuntan a los sucesos de la regla (`disputa`, `tranquila`, `captura`, `linea`, `zona`, `objetivo`, `adelantada` y `fin`) con
`VIOC_INV_fnc_alEvento`. Entre ellos solo comparten `VIOC_INV_APERTURA`, que vale 1 mientras dura la operación del cabecilla (y la represalia, si se enciende): con ella a 1 no hay
escuadras de ataque, ni posición adelantada, ni marca `ATACA`.

**La bandera va en el archivo de mapa, no en el núcleo.** `init.sqf` lanza los pueblos (L75 y L85) mucho antes de su final, que es donde
carga el núcleo. Si un pueblo llegara antes, `townReady` no existiría y arrancaría la captura de BECTI. El mapa entra por el gancho 2, que
los pueblos esperan. Deducido del código, sin ejecutar.

### 11.3 Ganchos en archivos compartidos

Son inserciones en código compartido. Todos han pasado por el constructor real en simulacro: cada ancla aparece una sola vez y el escenario entero se
arma. Es una prueba **de construcción, no de juego**.

**Los de la base**, en `invasion_params` (el 1) e `invasion_modo`:

| # | Archivo y ancla | Acción | Para qué |
|---|---|---|---|
| 1 | `RSC/Parameters.hpp`, `class SEPERATOR_TOWNS {` | Antes | Parámetros de la sala |
| 2 | `Common/Init/Init_LocationMode.sqf`, `_towns = [0,0,0] nearEntities [["LocationArea_F"], 100000];` | Antes | Cargar el mapa del modo, después de la lista de 24 para que mande la nuestra |
| 3 | `Common/Init/Init_Location.sqf`, `//--- Town SV & Control script.` | Antes | Salir ahí: sin captura ni guarniciones de BECTI, y conservando las armas fijas |
| 4 | `Common/Init/Init_Location.sqf`, línea de `town_camp.fsm` | Reemplazo | Que los campamentos no cambien solos |
| 5 | `Server/Init/Init_Server.sqf`, la línea de `cti-spawn1` **y el `};` que cierra su bloque** | Después | Cuarteles fijos. Justo tras la línea caería dentro del `if` de los 300 intentos |
| 6 | `Server/Init/Init_Locations.sqf`, `CTI_Init_TownMode = true;` | Antes | Dueños al empezar |
| 7 | `Server/FSM/update_victory.fsm`, `} forEach [west, east];` | Reemplazo | Sin victoria de BECTI |
| 8 | `Client/Functions/UI/Functions_UI_RespawnMenu.sqf`, `//--- Add camps if available` | Antes | Sitios de despliegue |
| 9 | Mismo archivo, etiqueta de `cti_structure_type` | Antes | Nombre de cada sitio |
| 11 | `init.sqf`, final | Añadir | Cargar el resto. Cada parche añade aquí su línea |

Y otros seis de la misma tanda, que salieron al construir:

| Archivo | Para qué |
|---|---|
| `Common/Init/Init_Location.sqf`, antes de `_town setVariable ["cti_town_inactive", false];` | Dar su nombre a las bases con pueblo prestado (el ingenio) |
| `Server/Init/Init_Server.sqf`, la línea `if !(["exists"] call CTI_SE_FNC_LOAD) then {` | Con el guardado apagado, ni siquiera buscar una partida guardada |
| `Functions_UI_RespawnMenu.sqf`, la línea que elige la primera opción | Que salga elegida la posición adelantada |
| El mismo archivo, después de `player setPos _spawn_at;` | Colocar al jugador en un hueco libre y mirando a la base, y apuntar el despliegue |
| El mismo archivo, después de `_respawn_ai = true;` | Los 20 s sin contar, también al aparecer en un soldado propio |
| `Client/FSM/title_capture.fsm` | Apagar la barra de captura de BECTI, que diría otra cosa que la nuestra |

**Los de la guerrilla**, en `invasion_guerrilla`. Ocho reglas en nueve inserciones, porque la 12 son dos:

| # | Archivo y sitio | Para qué |
|---|---|---|
| 10 | `VIOC_irregular.sqf`, elegir el sitio de la bomba (`if (count _segs == 0) exitWith {[]};`) | **Vaciar** `_segs` y `_wts` y poner solo los puntos de la tabla 7.4 que sirven ahora |
| 12 | `VIOC_fortifications.sqf`, en `VIOC_FORT_fnc_threat` y en `VIOC_FORT_fnc_rxSide` | Quitar `resistance` de los enemigos cuando el bando es el Este |
| 13 | `VIOC_irregular.sqf`, la condición del evento `FiredNear` de la emboscada | Que solo la delaten disparos del gobierno (`VIOC_IW_GOV`) |
| 14 | `VIOC_irregular.sqf`, la vigilancia de la bomba | Que no estalle con vehículos del defensor, que es su aliado |
| 15 | `VIOC_irregular.sqf`, los escondites | Que cumplan los límites de [7.2](#72-dónde-actúa-y-dónde-nunca) y no se vean |
| 16 | `VIOC_irregular.sqf`, la salida del coche bomba | Lo mismo |
| 17 | `VIOC_irregular.sqf`, los durmientes | Que nazcan dentro de la zona y sin que se vean |
| 18 | `VIOC_enemy_roadblocks.sqf`, su limpieza | Que no desmonte los bloqueos de la guerrilla, que llevan la marca `vioc_inv_blk` |

El director no toca ningún archivo compartido, salvo su línea en `init.sqf`. ACE añade una línea en `description.ext` y otra en `Init_Client.sqf`; la
tienda, ocho inserciones en los archivos de equipo, de fábricas y del menú de compra.

Formas de los ganchos 3 y 7 (en los `.fsm` el código va entre comillas dobladas):

```sqf
if (!isNil "VIOC_INV_ON") exitWith {[_town, _townModel] call VIOC_INV_fnc_townReady};
```
```
"} forEach (if (isNil ""VIOC_INV_ON"") then {[west, east]} else {[]});" \n
```

El fin de partida usa la salida que ya existe: fijar `VIOC_MB_WINNER`, que `update_victory.fsm` lee siempre. La mira cada 15 s, así que tras los
15 s del parte la misión puede tardar otros 15 en cerrarse.

### 11.4 Funciones que se redefinen sin tocar su archivo

Nuestros módulos guardan sus funciones en variables globales y las llaman por nombre. `VIOC_irregular.sqf` y `VIOC_front_line.sqf` se
cargan antes del final de `init.sqf`, así que el gancho 11 puede sustituirlas. Los que se lanzan con `execVM` (fortificaciones,
operaciones especiales, bloqueos, campamentos, rastreadores) terminan de cargar más tarde: hay que esperar a que su función exista.

| Función | Hoy | En el modo |
|---|---|---|
| `VIOC_FL_fnc_classify` | Frente = pueblo ajeno a menos de 2500 m | Frente = base en disputa. `VIOC_FRONTLINE` **debe seguir en 1**: a 0 nada sería retaguardia |
| `VIOC_IW_fnc_insSideAt` | Da el bando del pueblo insurgente más cercano: en la cadena saldría siempre Este | Devuelve siempre `resistance`. Una línea |
| `VIOC_IW_fnc_townInsSide` | Durmientes en pueblos enemigos y en los tomados hace menos de 30 min | Solo en la base recién tomada, 15 min, mientras siga en la zona, y devuelve `resistance` |
| `VIOC_IW_fnc_retreatPos` | Huyen a un pueblo de su bando o al punto más arbolado a 500-900 m. La guerrilla no tiene pueblos: va siempre a la selva, pero sin mirar las bases ni la zona | Lo mismo, a más de 300 m de cualquier base y sin salir de la zona |
| `VIOC_IW_fnc_tipOff` | El halcón manda hacia ti una guarnición de `ai_tactics`, que aquí está apagado | Lo de siempre y, además, adelanta 60 s la próxima acción de la guerrilla, 5 min como mucho entre una acción y otra |
| `VIOC_MERC_fnc_candidates` | Da el cuartel, la capital y los aeródromos | Solo Georgetown, mientras se disputa y es del defensor |
| `VIOC_EC_fnc_rear` y `VIOC_EC_fnc_site` | Campamento a 400-900 m de un pueblo del frente | No se usan: el campamento del ejército enemigo no sale (`VIOC_ENEMY_CAMPS` = 0). Si alguien lo enciende, solo dentro de la zona y sin que se vea |
| `VIOC_FPV_fnc_teams` | Recorre las escuadras de BECTI | Añade las del director |
| `VIOC_IW_fnc_penalty` | Cobra el castigo por matar civiles | Lo mismo y, además, avisa a la guerrilla ([7.9](#79-matar-civiles)) |
| `VIOC_AA_fnc_enemyCount` | Cuenta enemigos en la zona de aterrizaje: todo bando que no es el suyo | Para el Este, la guerrilla no cuenta |
| `VIOC_TC_fnc_cpTick` | El reloj de los controles de Georgetown | Queda vacía. La original se guarda en `VIOC_INV_TC_TICK0`, y el modo la llama para montar los controles cuando la capital entra en disputa y nadie los ve |
| `VIOC_WR_fnc_snap` | La foto de la repetición, con las escuadras de BECTI | La sustituye `VIOC_INV_fnc_dirFoto`, que suma las del modo |

`VIOC_IW_fnc_pool` **no** hace falta tocarla: con `resistance` ya da las listas `GUER_INFANTRY_SQ_*`. Y `VIOC_IW_INS` se queda en
`[east, resistance]`: si se redujera a la guerrilla, el ejército del Este dejaría de conocer las bombas y las pisaría. Las funciones de
campamento solo distinguen Este de «lo demás» y con `resistance` sacarían soldados y camión del Oeste: el campamento guerrillero, cuando se
construya, tendrá que llevar su propia lista de clases.

**Qué se arregla solo al cambiar el frente.** Nueve de nuestros archivos preguntan «¿es retaguardia?». Cinco se apagan o se quedan sin
pueblos (`ai_tactics`, `capital_reinforce`, `merc_ops`, `mission_b`, `enemy_roadblocks`) y **cuatro** se ponen en regla solos: asalto
aéreo, guerra irregular, operaciones especiales y campamentos (estos, apagados de todas formas). Los demás no lo preguntan y
piden trabajo propio: mercenarios, apoyo aéreo de la IA, fortificaciones, bases avanzadas, aeródromos, limpieza de rezagados y
rastreadores.

**Las diez puertas de IA.** Todas pasan a llamar a `VIOC_INV_fnc_room` con su clase ([10.3](#103-una-sola-puerta)). Son funciones
globales: se redefinen sin gancho.

| Puerta | Archivo | Margen hoy | Clase que pide en el modo |
|---|---|---|---|
| `VIOC_IW_fnc_room` | `VIOC_irregular.sqf` L263 | 0 | Guerrilla, y además su tope de 12 |
| `VIOC_EC_fnc_room` | `VIOC_enemy_camps.sqf` L92 | 40 | Ataque, y el tope de 40; solo si algún día se enciende |
| `VIOC_TR_fnc_room` | `VIOC_trackers.sqf` L90 | 40 | Devuelve falso: están apagados |
| `VIOC_AA_fnc_room` | `VIOC_air_assault.sqf` L301 | 30 | Vehículos y apoyos, y el tope de su ejército |
| `VIOC_MERC_fnc_room` | `VIOC_mercenaries.sqf` L205 | 20 | Ataque, y el tope de 40 |
| `VIOC_FPV_fnc_room` | `VIOC_fpv_ai.sqf` L382 | 0 | Drones y francotiradores |
| `VIOC_fnc_soPerfOk` | `VIOC_specops.sqf` L1691 | 0 | Una puerta con dos usos: las de la IA (L1597), ataque y el tope de su ejército; las que pides tú (L1851), lo del jugador y sus 25 hombres |
| `VIOC_AF_fnc_budget` | `VIOC_airfields.sqf` L184 | 0 | Vehículos y apoyos |
| `VIOC_AS_fnc_perfOk` | `VIOC_air_support_server.sqf` L168 | 0 | Lo que pide el jugador. Los vuelos de la IA están apagados |
| `VIOC_UAV_fnc_perfOk` | `VIOC_uav_server.sqf` L106 | 0 | Lo del jugador |

Cuatro detalles del código actual, y qué hace el modo con ellos:

- **El sorteo de durmientes se hace una vez**, cuando el pueblo se llena de civiles. Si el jugador ya estaba dentro al tomarlo, no
  saldría ninguno. Al caer la base se borra la marca `vioc_iw_fill` de ese pueblo.
- **El sitio de las bombas se busca en línea recta** entre dos lugares y se ajusta a la carretera más cercana en 200 m. En la bajada del radar a
  Vagalala la carretera se separa mucho de la recta (3278 m contra 1844). Además, cuando llega al gancho 10 ya ha metido cuatro clases de tramos
  (entre pueblos, escuadras, transportes y pueblos hostiles). El gancho las **sustituye** por los puntos de la tabla 7.4; si solo los añadiera, la
  mayoría de las bombas seguirían fuera de la ruta.
- **La emboscada de prueba espera 41 minutos.** El modo la retira a los 15.
- **La guerra irregular arranca con calma puesta**: 10 minutos hasta la primera bomba (`VIOC_IW_IED_START` = 600) y 20 hasta el primer coche bomba
  (`VIOC_IW_VB_FIRST` = 1200). El modo no usa esos relojes: deja mudos los suyos (`VIOC_IW_IED_MAX` = 0, `VIOC_IW_VB_MODE` = 0) y decide él cuándo y
  dónde, en `VIOC_INV_fnc_guerBucle`. De `VIOC_irregular.sqf` aprovecha cómo se hace cada cosa.

### 11.5 El archivo de mapa y el centro propio

El modo no usa la posición del pueblo de BECTI: cada base lleva su **centro propio**, y una función `VIOC_INV_fnc_centro` lo devuelve
a todo el mundo (captura, director, marcas, despliegue, bombas).

Las tres cadenas van en el mismo archivo. El bloque de datos lo escribe un guion a partir del estudio del mapa, para no copiar coordenadas a
mano.

```sqf
// VIOC_INV_mapa.sqf - formato. Coordenadas medidas en los datos, sin recorrer en el juego.
// Cadena: [clave, titulo, [cuartel invasor, [x,y]], [cuartel defensor, [x,y]], lineas, guerrilla, casas, selva]
// Las lineas van en el orden en que se atacan: la primera es la linea 1.
// Base: [nombre, pueblo, nombre en BECTI, prestado, cuando, centro, puntos del invasor, puntos del defensor, [claro invasor, claro defensor]]
//   prestado: 1 = no es pueblo de BECTI, usa la logica de otro que no se juega
//   cuando:   0 = siempre, 1 = solo con bases opcionales, 2 = solo sin ellas
VIOC_INV_DATA = [
	["campana_1", "Campana 1, acaba en la capital",
		["Base de radar Bravo", [11101,11501]], ["Cuartel Nicolet", [6525,12716]],
		[
			[ // linea 1
				["Vagalala", "Town58", "Vagalala", 0, 0, [10991,9660],
					[[11071,10375],[10786,10308]], [[10134,9733],[10311,9682]], [[11024,10209],[10776,10139]]]
			],
			[ // linea 2
				["Tanouka (salida este)", "Town53", "Tanouka", 0, 1, [9142,10116],
					[[9716,9942],[9842,9821]], [[8361,9755],[8488,9931]], [[9456,10685],[8380,9871]]],
				["Ingenio Tanoa Sugar Company", "Town42", "Port-Boise", 1, 1, [8390,10244],
					[[8965,10567],[9043,10707]], [[8158,9499],[8237,9643]], [[8860,10530],[8219,9939]]],
				["Tanouka", "Town53", "Tanouka", 0, 2, [8926,10164],
					[[9577,9968],[9731,9922]], [[8285,9755],[8214,9898]], [[9309,9980],[9016,9878]]]
			]
			// ... lineas 3 a 6
		],
		[ // guerrilla: [linea que se ataca, uso, [x,y], 1 si cae en la carretera entre lineas]
			[1, "bloqueo", [10824,10035], 1], [1, "bomba", [11344,9734], 0], [1, "emboscada", [10458,10591], 1]
			// ... el resto de la tabla 7.4
		],
		[ // casas del cabecilla: [[x,y], edificio, claro de helicoptero]
			[[11406,12339], "house_small_02_f", [11406,12399]]
			// ... y la de repuesto. La primera es la mas cercana al cuartel: la que se usa
		],
		[ // selva: [[x,y], lineas en las que cae en la zona]
			[[10687,8850], [1]], [[9697,10965], [2]], [[7498,9649], [2,3]], [[8308,8434], [3]]
		]
	]
	// ... corta_oeste y campana_2
];
```

**Para que los defensores salgan por delante de su base** en lugar de por detrás ([5.6](#56-el-director-cuántos-soldados-cuándo-y-dónde)) se
cambian los «puntos del defensor» de cada base. Nada más.

**Qué se hace con el pueblo de BECTI**, porque sus civiles, armas fijas y marca en el mapa siguen a su posición:

| Caso | Bases de la campaña 1 | Qué se hace |
|---|---|---|
| Centro a menos de 100 m | Vagalala, central, aeropuerto, Regina, Lobaka, puerto | Nada: la lógica se queda donde está |
| Centro más lejos | **Tanouka (237 m)** y **Georgetown (252 m)** | Se acerca el pueblo al centro propio |
| No hay pueblo | **Ingenio** | Se trae el de otro sitio que no se juega (`Port-Boise`) y se le cambia el nombre |
| Pueblo que estorba | `Comms Bravo`, dentro del cuartel del invasor, y los demás que no están en la cadena | No entran en juego |

Los dos casos del medio se hacen igual, y hay tres caminos, en este orden:

1. **Mover la lógica al arrancar**, en el gancho 2. El código lo favorece: `Init_Location.sqf` no hace nada hasta que existe
   `CTI_TownModeSet`, que se fija justo después de ese gancho. Es el que está construido. **Sin probar en el juego.**
2. **Carpeta de origen derivada**: mover el pueblo en `mission.sqm` con `tools/vio_sqm.py` y apuntar el escenario a ella con `"path"`.
   Más trabajo, más seguro. Es el camino si el primero falla.
3. **Dejarlo**: las reglas usan el centro propio, pero civiles y armas fijas quedan lejos de la pelea. Solo como recurso, y no sirve para el
   ingenio.

Las armas fijas que queden a más de 200 m del centro propio se recolocan a unos 55 m, cuatro por base como mucho; las que sobran no se crean.

Al arrancar, el modo comprueba el mapa y escribe cada fallo: nombres que no existen, distancias fuera de 750-2500 m, sitios en el agua, puntos
intermedios o de guerrilla fuera de la zona, puntos de carretera a menos de 150 m de un punto intermedio, y pueblos ajenos que hayan quedado
en juego. En la campaña 1 entera se espera **un** aviso, el del ingenio, que está a 2666 m de Vagalala. En las otras dos cadenas, ninguno. Sin bases
opcionales se espera uno en cualquiera de las tres, por puntos de la guerrilla que quedan fuera de la zona.

### 11.6 Parámetros

**Nuevos, en la sala.** Son diecisiete. Cómo se llaman en pantalla y cuándo conviene cambiar cada uno está en `tools/vio_doc_params.md`:

| Parámetro | Defecto | Opciones | Qué hace |
|---|---|---|---|
| `VIOC_INV` | 1 | 0, 1 | Enciende el modo |
| `VIOC_INV_CADENA` | 0 | 0, 1, 2 | 0 = campaña 1; 1 = corta del oeste; 2 = campaña 2. Cada cadena lleva su sentido, y por eso ya no hay `VIOC_INV_SENTIDO` |
| `VIOC_INV_INICIO` | 1 | 1 a 6 | Línea inicial. Con más de 1, las anteriores empiezan tuyas y no hay operación de apertura ([apartado 9](#9-dinero-guardado-y-victoria)) |
| `VIOC_INV_OPCIONALES` | 1 | 0, 1 | 0 = sin las bases opcionales |
| `VIOC_INV_DIRECTOR` | 1 | 0, 1 | 1 = las escuadras las crea el modo y las de BECTI se apagan; 0 = modo provisional, con las 6 escuadras por bando de BECTI, una guarnición de 6 y artilleros |
| `VIOC_INV_ZONA` | 1200 | 800, 1000, 1200, 1500 | Radio de la zona activa, en metros. El círculo del cuartel del invasor, 1000 como mínimo |
| `VIOC_INV_CAP_DEF` | 40 | 20, 30, 40, 50 | Tope de soldados a pie del defensor |
| `VIOC_INV_CAP_INV` | 60 | 30, 45, 60, 75 | Tope de soldados a pie del invasor |
| `VIOC_INV_PTS_INV` | 500 | 300, 500, 750, 1000 | Puntos del invasor al empezar |
| `VIOC_INV_PTS_LINE` | 300 | 150, 200, 300, 400 | Puntos del defensor por línea |
| `VIOC_INV_GUER` | 2 | 0 a 3 | Guerrilla: 0 no, 1 poca, 2 normal, 3 mucha |
| `VIOC_INV_ESCENAS` | 2 | 0 a 3 | Huellas de la guerrilla en los pueblos: 0 no, 1 pocas, 2 normal, 3 muchas. Va en el parche `invasion_escenas` |
| `VIOC_INV_MEZCLA` | 1 | 0, 1, 2 | Quién defiende los puntos: 0 solo la insurgencia; 1 insurgencia, guerrilla e ION; 2 sobre todo guerrilla e ION. No cambia cuántos son. No depende de `VIOC_INV_GUER` |
| `VIOC_INV_INCOME` / `VIOC_INV_SUPPLY` | 400 / 200 | 0 a 800 / 0 a 400 | Paga fija por minuto, en dinero y en suministro |
| `VIOC_INV_FPS_MIN` | 20 | 0, 15, 20, 25, 30 | Freno por fotogramas; 0 = sin freno |
| `VIOC_INV_DEBUG` | 0 | 0, 1 | Marcas de prueba en el mapa: los círculos de la zona y los puntos intermedios |

**Que cambian de valor:**

| Parámetro | Misión B | Invasión | Vía |
|---|---|---|---|
| `CTI_PERSISTANT` | 3 | 0: no se guarda | Catálogo |
| `CTI_AI_TEAMS_ENABLED` | 6 | 6 en la sala. Con el director encendido el modo las apaga al arrancar | Catálogo, y al arrancar |
| `CTI_RESPAWN_CAMPS_MODE` | 2 | 0 | Catálogo |
| `CTI_TOWNS_RESISTANCE` / `CTI_TOWNS_OCCUPATION` | 2 / 3 | Igual: a 0 no se crean las armas fijas | — |
| `VIOC_MB_START`, `_OPENING`, `_VICTORY`, `_DEFENSE` | 1 | 0. **No borrar** `VIOC_MB_VICTORY`: que exista enciende guerrilla y mercenarios | Parche |
| `VIOC_VICTORY_CAPITAL`, `VIOC_CAPITAL_DEFENSE`, `_CHECKPOINTS`, `_REINF` | 1, 1, 4, 10 | 0. El modo monta los controles de Georgetown llamando a las mismas funciones, cuando la capital entra en disputa | Parche |
| `VIOC_TOWNS_CURATED` | 2 | 0 | Parche |
| `VIOC_AI_TACTICS`, `_TRANSPORT`, `_AIR_TEAMS`, `_FRONT_SPAWN` | 1, 1, 2, 1 | 0 con el director encendido; si no, como hoy | Al arrancar |
| `VIOC_MERC_RAID` / `VIOC_MERC_LAST` | 1 / 1 | 0 / 0. El segundo convierte en zona de ION los dos últimos pueblos de la insurgencia; aquí los coloca el modo | Parche |
| `VIOC_ENEMY_CAMPS` / `VIOC_TRACKERS` | 2 / 1 | 0 / 0: no caben en la zona activa. El campamento guerrillero es del modo | Parche |
| `VIOC_FRONTLINE_MARKERS` | 1 | 0: las marcas las pone el modo | Parche |
| `VIOC_AIR_ASSAULT_ENEMY` | 0 | 1 desde el paso 10 | Parche |
| `VIOC_AI_AIR_SUPPORT` | 1 | 0: los vuelos los pide el director. Las funciones de pago se definen igual | Parche |
| `VIOC_SPECOPS_MAX_PLAYER` | 8 | 5; el tope de 25 hombres es del modo | Parche |
| `VIOC_AF_PARKED` | 2 | 0: sin aeronaves enemigas aparcadas que despeguen contra la guerrilla | Parche |
| `VIOC_ENEMY_ROADBLOCKS` | 2 | **2, no 0**: a 0 el archivo sale antes de definir sus funciones. Se deja sin pueblos poniendo `VIOC_RB_MAX_TOWNS = 0` cuando el archivo ya ha cargado, porque él mismo la fija a 8 | Al arrancar |
| `VIOC_IRREG_IEDS`, `_SLEEPERS`, `_VBIED`, `_AMBUSH` | 6, 2, 1, 1 | 0, y no hacen nada aunque se suban: manda `VIOC_INV_GUER`. Si alguien apaga la guerra irregular entera (`VIOC_IRREG` en «No») con guerrilla pedida, el modo la enciende | Parche |
| `VIOC_FB_REQUIRE_BASE` / `VIOC_FB_RESPAWN` | 1 / 1 | 0 / 0 | Parche |
| `VIOC_PERF_MAX_AI` | 500 | 300 hasta medir | Parche |

`tools/vio_build.py` aplica los `params` del catálogo **antes** que los parches. Un parámetro que añade un parche no se puede fijar en el
catálogo: por eso los `VIOC_` van con el parche `invasion_params`.

### 11.7 Reglas que el código no puede saltarse

1. **Una sola función decide quién puede atacar qué**: `VIOC_INV_fnc_attackable [base, bando]`. La usan todos, y de ella sale también la zona.
2. **La captura es un bloque sin interrupciones** (`isNil {}`), en este orden: premio, final de partida, nueva disputa. Después se llama a
   `CTI_SE_FNC_OnTownCaptured`, que mantiene al día el resto de BECTI. El final no lo mira quien suma puntos, sino el bucle de la regla, una vez por
   segundo y después de las capturas: una derrota por bajas puede tardar hasta 1 s.
3. **Todo soldado que crea el modo sale de `CTI_CO_FNC_CreateUnit`**. De ahí cuelgan habilidad, armas y ropa. Las excepciones son el cabecilla, que
   se crea con `createUnit` porque su equipo lo pone el modo, y los de ION que lo guardan, que salen de `VIOC_MERC_fnc_mkUnit`; por eso no pagan dinero. Tres archivos que se
   reutilizan crean por su cuenta (`VIOC_specops.sqf` L24, L739 y L797; `VIOC_mercenaries.sqf` L483; `VIOC_irregular.sqf` L498): a esos se les
   cuenta con un barrido cada 10 s que mira su bando y sus variables (`vioc_specops`, `vioc_merc`).
4. **Las bajas se cuentan con un `EntityKilled` propio, por el bando del grupo**: el Oeste las paga el invasor; el Este, el defensor; la
   guerrilla y los civiles, nadie. Quedan fuera los jefes quietos de BECTI, que se marcan al arrancar.
5. Los grupos del director llevan su propia variable, **`vioc_inv`**, añadida a la lista `VIOC_TCL_GVARS` para que la limpieza de
   rezagados no los toque. No `vioc_specops`: esa apagaría para ellos los drones FPV, el desatasco y el transporte. Su valor dice qué son: `ataque`,
   `base` y `guarnicion` gastan tope y cuestan puntos; `vehiculo`, `dron`, `franco` y `suceso`, solo puntos; `guerrilla` y `prueba`, nada.
6. `cti_town_lastcapture` se fija al arrancar: BECTI la resta en la primera captura y nadie le da valor antes.
7. En la base en disputa se publica `cti_town_occupation_active`, que leen las operaciones de la IA. El progreso **no** va en `cti_town_SV`: el modo
   lleva su propia cuenta y su propia barra, y a esa variable solo la pone al máximo después de cada captura.
8. Nada aparece ni desaparece sin pasar por la función de «¿lo vería el jugador?», `VIOC_INV_fnc_veria [sitio, bando]`.
9. **Las armas fijas necesitan artilleros.** Con el gancho 3 nadie los pone. El modo llama a `[_town, "spawn"] call
   CTI_SE_FNC_OperateTownDefensesUnits` cuando una base entra en disputa, y con `"remove"` cuando queda atrás. Vale también para los controles de
   Georgetown, que se montan entonces y están en la misma lista. Al caer una base BECTI ya hace el `"remove"`: si sigue en disputa, hay que volver a
   llamar a `"spawn"` para el dueño nuevo.
10. El código del director para el Este pregunta «¿hay alguien del Oeste?», nunca «¿hay alguien que no sea mío?»: la guerrilla contaría.
11. **Nada nace fuera de la zona.** Todo sitio pasa por `VIOC_INV_fnc_enZona [sitio]` antes de crear a nadie, sea del director, de la guerrilla o
    de un suceso. Un grupo o un vehículo del modo que pasa 20 s fuera, con 100 m de margen, se retira cuando ningún jugador lo ve; el vehículo, con su
    dotación. Un vehículo al que sube un jugador pierde la marca y es suyo. Solo se libran los soldados de la prueba de consola y lo marcado con
    `vioc_inv_fijo`; esa marca no debe servir para saltarse la zona. Las escenas del [7.10](#710-huellas-de-la-guerrilla-en-los-pueblos) sí pueden
    estar fuera, en la línea siguiente: son objetos y muertos, nadie vivo.
12. **Los puntos intermedios se piden siempre a `VIOC_INV_fnc_intermedios [base, bando]`**, y los del defensor de una base que ya no es suya no se
    usan. El contraataque a la línea que perdió sale de los puntos del defensor de la línea que se ataca. Hay una excepción: caída la última línea ya
    no queda otra, y sale de los puntos del defensor de la base perdida.
13. **Los obreros y los jefes quietos de BECTI no son soldados**: ni puntos, ni tope, ni captura. Los obreros se marcan con
    `vioc_inv_obrero`, y los jefes quietos, al arrancar.
14. **Los soldados del modo no huyen** (`allowFleeing 0`), tampoco los artilleros.

### 11.8 Registro

Todo con el prefijo **`[VIOC INV]`**, para que baste buscar esa cadena en el `.rpt`. Detrás, el director escribe `dir:` y la guerrilla `guer:`.

| Qué | Cada cuánto |
|---|---|
| **`fps min=… med=… ia=…`**: fotogramas, mínimo y media, e IA total | **30 s** |
| Líneas, puntos, soldados a pie por bando, guerrilla, IA total, fotogramas | 5 min |
| Base en disputa: hombres de cada bando dentro del círculo, progreso | 1 min |
| Escuadra creada, retirada o con otra orden, y por qué. Las del enemigo dicen su origen: `; origen ion` | Cada vez |
| Escuadras del enemigo por origen, al final de su línea del director | 1 min |
| «No pude»: sin sitio, lleno, fotogramas | Una vez por minuto y motivo |
| Captura, puntos, despliegue del jugador, posición adelantada, retirada fuera de la zona, final | Cada vez |
| Guerrilla: apertura y muerte del cabecilla; acción, punto, hombres, quién pasaba, resultado | Cada vez |
| Muerte del jugador: quién, bando, distancia | Cada vez |
| `escenas:` al preparar, poner y retirar las de una base: cuántas, objetos, cuerpos, y qué se omitió y por qué | Cada vez |

Las instrucciones del proyecto dicen que el juego no escribe `.rpt`. Era cierto en la versión anterior para Mac; con la actual, bajo
CrossOver, sí lo escribe. Conviene poner al día esa línea.

### 11.9 La guerrilla como bando propio

La misión arranca con la guerrilla enemiga de todos (`Init_Server.sqf` L5-6), y `update_victory.fsm` lo repite **una vez**, al empezar
(L31-36). La alianza se fija después, en los dos sentidos, tras una señal que deja el mismo hilo que lanza esa FSM. Es la única opción que queda en
el diseño: el dueño contestó que ayudan al enemigo. **Construida, sin ejecutar.** En esencia es esto:

```sqf
if (isServer) then {[] spawn {
	waitUntil {sleep 1; !isNil "CTI_GUER_DefenseTeam"};
	sleep 2;
	east setFriend [resistance, 1];
	resistance setFriend [east, 1];
}};
```

El modo comprueba cada 60 s las cuatro relaciones, también que la guerrilla y el invasor sigan siendo enemigos; si algo las cambia, las repone y lo
escribe en el registro. Se prueba dentro de la misión nueva
([12.1](#121-la-prueba-de-la-alianza)). Con ella el Este no dispara a la guerrilla,
pero varios sistemas siguen contando como enemigo a «todo bando que no es el mío»:

| Sistema | Qué pasaría | Arreglo | Tipo |
|---|---|---|---|
| Nidos reactivos, `VIOC_fortifications.sqf` | Con 3 guerrilleros a 150-550 m de una base del Este, su mando paga una ametralladora que apunta a los suyos. Es lo más probable, porque las emboscadas van en la carretera que llega a esa base | Quitar `resistance` de sus enemigos | **Gancho** (12) |
| Asalto aéreo enemigo, `VIOC_air_assault.sqf` | Con 3 guerrilleros a menos de 300 m, descarta la zona de aterrizaje | `VIOC_AA_fnc_enemyCount` | Redefinir |
| Aeropuerto, `VIOC_airfields.sqf` | Un helicóptero aparcado despega contra la guerrilla | Basta con `VIOC_AF_PARKED` = 0. Si se quieren aparcados: `VIOC_AF_fnc_enemies` y `VIOC_AF_fnc_safe` | Parámetro, o redefinir |
| La propia emboscada, `VIOC_irregular.sqf` | Se da por descubierta si alguien de otro bando dispara a menos de 30 m, también un soldado del Este | Comparar con `VIOC_IW_GOV` | **Gancho** (13) |
| Las bombas de carretera, `VIOC_irregular.sqf` | Estallan con cualquier vehículo que no sea de la guerrilla, también con los de su aliado | Quitar al defensor de sus blancos | **Gancho** (14) |

Los arreglos van con la alianza, en el parche de la guerrilla. Del lado del Oeste no se ha encontrado nada que deje de verla como enemiga. Con el
director apagado siguen vivas las escuadras de BECTI y `ai_tactics`, que usan la misma cuenta; el efecto es pequeño.

**Quién es guerrilla** lo decide una sola función, `VIOC_INV_fnc_esGuerrilla`: bando `resistance`, o un grupo marcado con `vioc_inv` =
`guerrilla`, o las piezas que crea `VIOC_irregular.sqf`. El cabecilla y sus guerrilleros entran por ahí: ni cuentan en el círculo, ni gastan tope, ni
cuestan puntos. Los de ION de la apertura no: son del Este, con `vioc_inv` = `suceso`. No gastan tope, pero sí cuestan puntos al defensor. En la carretera y en la represalia llevan `suceso` todos, también los guerrilleros:
así no gastan el presupuesto de la guerrilla mientras se retiran.

**La muerte del cabecilla es el interruptor** (`VIOC_INV_fnc_levanta`); con la represalia encendida, el final de esta. Hasta que ocurre, el reloj de la guerrilla está parado y el director no manda
escuadras; sí pone la unidad de base de la primera línea, porque si no Vagalala estaría vacía. Se cuenta una sola vez, sea quien sea el que lo mate,
con un límite de 18 minutos y un vigilante aparte a los 20, para que la partida nunca se quede esperando. Con `VIOC_INV_INICIO` mayor que 1 la marca
`VIOC_INV_SALTA_APERTURA` la da por hecha. Acabe como acabe, `VIOC_INV_fnc_aperRecoge` retira y borra lo que quede de la guardia. **Jugada una vez con la
escolta vieja; la guardia de ION, sin probar.**

### 11.10 Quién cuenta como enemigo, y quién ve a las escuadras

Una sola función, `VIOC_INV_fnc_foe [unidad, bando]`, contesta si alguien es soldado del **ejército** contrario. Con la guerrilla en su
bando basta comparar Oeste con Este. La usan: la captura, los topes, el marcador de hombres en la base, la alarma, mantener lo tomado, los
6 minutos sin ataques, los 250 m libres para que aparezca una escuadra y la base tranquila del infiltrado.

La guerrilla **sí** cuenta como enemiga del jugador en dos sitios, y es lo que se quiere: cerrar la posición adelantada, y no dejar comprar
en una base avanzada (`VIOC_forward_bases.sqf`) o aterrizar tu asalto aéreo con ella al lado. Los que quedan de la apertura, guerrilleros o de ION, no
cierran la posición adelantada: ya se van. Los de las camionetas de la carretera, tampoco.

Las escuadras del director no son de BECTI. No se meten en su lista `cti_teams`, porque les daría órdenes. Esto hace el modo para que cada sistema
las trate bien:

| Sistema | Qué mira hoy | Qué hace el modo |
|---|---|---|
| Limpieza de rezagados, `VIOC_town_cleanup.sqf` | Respeta a los grupos con alguna variable de `VIOC_TCL_GVARS` | Añade `vioc_inv` a la lista, al arrancar |
| Drones FPV, `VIOC_fpv_ai.sqf` | Los grupos de `cti_teams` con `cti_ai_active`; descarta `vioc_specops` | Redefine `VIOC_FPV_fnc_teams` para que sume los de `vioc_inv` |
| Atascos, `VIOC_perf_stuck.sqf` | Cualquier vehículo de la IA, salvo dotación con `vioc_specops` | Nada, mientras no lleven esa variable |
| Subir y bajar, `VIOC_ai_transport.sqf` | `VIOC_AT_fnc_eligible` exige `cti_aifsm_handled` y descarta `vioc_specops` | Nada todavía. En el paso 9 no se usará esa función: se llamará directamente a las de subir, bajar y elegir sitio, que existen aunque el sistema esté apagado |
| Repetición, `VIOC_war_replay.sqf` | Solo `cti_teams` (L354) | `VIOC_INV_fnc_dirFoto` suma las escuadras y las unidades de base. La guerrilla no, porque la repetición solo guarda dos bandos |

---

## 12. Plan por pasos

**La Entrega 1, ya construida.** Con las preguntas contestadas no hacía falta ir paso a paso hasta el director: los pasos 1 a 6 de la
tabla se juntaron en una sola entrega. **Está instalada desde el 2026-12-29, y nada se ha probado todavía dentro de una partida.** Contiene:

| Pieza | Qué trae | Paso de la tabla |
|---|---|---|
| Cañerías | El escenario nuevo, los parámetros de la sala, el registro y las pruebas de consola | 1 |
| Archivo de mapa | Las tres cadenas, con sus centros, puntos intermedios, puntos de carretera y casas. El ingenio como pueblo nuevo | 2 |
| Núcleo | Líneas, captura por recuento en 50 m, puntos, reservas y final. La puerta única de IA y la paga fija | 2 y 3 |
| Zona activa | Nada nace fuera, y lo que queda fuera se retira sin que se vea | 3 |
| Pantalla | Marcador, barra de la base, marcas, avisos y parte final | 3 |
| Despliegue | Cuartel, bases propias y posición adelantada, que sale elegida | 5 |
| Modo provisional | Con el director apagado en la sala: escuadras de BECTI, guarnición de 6 y artilleros. Para comparar | 3 |
| Director | A pie y simplificado: escuadras, oleadas, alarmas, contraataque y unidades de base, con freno por fotogramas y la repetición con sus escuadras | 6 |
| Guerrilla | La alianza, la captura del cabecilla y, con su muerte, emboscadas con y sin bomba, bloqueos con hombres, golpes, coche bomba y durmientes | 4, y parte del 7 |
| ACE a medida y tienda | Fuera de la tabla: salieron de la decisión del dueño sobre los mods ([14.1](#141-mods-de-equipo)) | — |

Se quedan fuera los vehículos, los apoyos, los sucesos y el campamento, que siguen en los pasos 7 a 13; lo que eso supone al jugar está en
[12.3](#123-limitaciones-conocidas-de-la-primera-entrega). Lo primero que se hace al instalarla es arrancar y leer el registro, la prueba de
[12.1](#121-la-prueba-de-la-alianza) y la medida de [12.2](#122-qué-decide-el-paso-1); después, una partida.

**Lo mismo en todos los pasos.** Cada paso acaba en algo que se juega y se juzga, y el siguiente no empieza sin el visto bueno del dueño. Primero, el
simulacro del constructor con todos los escenarios: cero errores y solo este escenario como «instalaría» (la primera vez) o «actualizaría». La Entrega
1 y los pasos 7, 9, 10 y 12 pasan además una revisión adversaria independiente. Se instala **solo cuando el dueño dice «aplica»** y con el juego
cerrado. Tras la partida se lee el registro antes de preguntar, y se cambian pocas cosas a la vez.

| Paso | Qué recibe el dueño | Cómo lo prueba | Qué se busca en el registro |
|---|---|---|---|
| **0. Recorrer** | Nada nuevo: la Tanoa de hoy | El recorrido del [apartado 4.6](#46-qué-recorrer-en-el-juego-antes-de-la-primera-campaña), empezando por la bajada del radar. Si apetece, en la consola y mirando a una carretera: `hint ([player] call VIOC_IW_fnc_testAmbush);` y `hint ([player] call VIOC_IW_fnc_testVBIED);` | `[VIOC irregular] emboscada … escondida`, `ataca`, `se retira`; `coche bomba … sale`, `estalla` |
| **1. Medir** (Entrega 1) | El escenario nuevo con una orden de consola que crea 40 contra 60 en la base en disputa | `hint ([40, 60] call VIOC_INV_fnc_pruebaCombate);` 15 min mirando la base a 200 m y 15 dentro. Con qué resultado se sigue y con cuál se para, en [12.2](#122-qué-decide-el-paso-1) | `fps min=… med=… ia=…` cada 30 s |
| **2. El mapa** (Entrega 1) | La campaña de nueve bases, los cuarteles y todo en manos del enemigo. **Paga fija** | Abre el mapa: solo la cadena, sin `Comms Bravo`, y el ingenio con su nombre. Espera un minuto: ¿has cobrado? Compra, sal y mira dónde han quedado Tanouka, el ingenio y Georgetown | `mapa: 6 lineas, 9 bases, avisos=1` (el del ingenio), `paga` |
| **3. La regla** (Entrega 1) | Líneas, cuenta de hombres, puntos, marcas, avisos y final. Zona activa. Puerta única de IA. Con el director apagado, **guarnición provisional** de 6 defensores en cada base en disputa y **artilleros** en sus armas fijas | Entra en una base que no toca: no pasa nada. Toma Vagalala, que está defendida. Baja los puntos con la consola hasta el final | `captura: …`, `linea N cae entera`, `guarnicion provisional en …`, `artilleros en …`, `retirados N soldados del modo fuera de la zona`, `fin: gana …` |
| **4. Primera guerrilla** (Entrega 1) | La alianza, la **captura del cabecilla** y las **camionetas de la carretera** hasta la primera base. Después: emboscadas, bloqueo con 3-5 hombres, bombas, coche bomba, golpes y durmientes | Haz la apertura de las tres formas: mátalo, intenta capturarlo y deja pasar el tiempo. Toma Vagalala y quédate un rato. Conduce una vez del radar al pueblo | `guer: alianza puesta: …`, `guer: apertura: una casa en …`, `guer: la guerrilla se levanta (…)`, `guer: bomba N en …`, `guer: bloqueo en … con N hombres`, `guer: hombres=… de 12` |
| **5. Desplegar** (Entrega 1) | Cuartel, todas las bases propias y la posición adelantada | Muere y acepta lo que sale elegido: ¿apareces donde los tuyos? Muere con la base atacada y vuelve a ella. Diez veces | `despliegue de … en …`, `posicion adelantada de … para …: …` |
| **6. El director a pie** (Entrega 1) | Escuadras de 6, oleadas, unidades de base (en lugar de la guarnición provisional), línea que se mueve, freno por fotogramas y repetición con las escuadras nuevas. Las de BECTI se apagan | **La partida que decide.** Una hora en una base: ¿llegan juntos?, ¿viste aparecer a alguien?, ¿entran en el centro?, ¿dejaron de llegar los tuyos por estar tú en su sitio? | `dir: escuadra …, sale en …`, `dir: sale la oleada N de …`, `No pude (dir …): sin sitio …`, `dir: … rodeo` |
| **7. La carretera de verdad** | La emboscada sin bomba **ya va en la Entrega 1**. Queda ajustar su ritmo con lo que se vea y, junto con el paso 9, dejar sin vehículos de la IA un tramo cortado | Conduce por el tramo activo, y otra vez con un helicóptero cerca | `guer: emboscada en …; viene …`, `guer: la emboscada de … ataca`, `guer: acaba emboscada en …` |
| **8. Los ejércitos** | Composición de escuadras, contratistas, ION en Georgetown, lanzacohetes, ningún modelo de vehículo repetido, guerrilla que se distingue | ¿Distingues a los tuyos a 50 m? ¿Y a un guerrillero de un civil? | `clase no existe`, `modelo en los dos ejercitos` |
| **9. Vehículos** | Tres por bando, con tropa que baja; tráfico en el tramo completo | Mira a un blindado dejar a su gente y seguir. ¿Embosca la guerrilla a la IA? | `vehiculo baja tropa`, `atascado` |
| **10. Apoyos** | Golpe de apertura, helicóptero con tropa, drones enemigos con piloto, francotiradores, último esfuerzo y **el apoyo aéreo de la insurgencia, que hoy no existe** | Pide y recibe. ¿Avisan a tiempo? ¿Son justos? | `apoyo … con oleada N` |
| **11. Construir y limpiar** | El enemigo fortifica; se retira lo que quedó atrás | Construye, avanza dos líneas y vuelve | `limpieza: N piezas` |
| **12. Sucesos y operaciones** | Infiltrados, helicóptero que te espera, rescate de tripulación, campamento guerrillero y otra operación colombiana | Uno a uno: el que no guste, fuera | `suceso …`, `campamento …` |
| **13. Segunda vuelta** | Elegir ejército y papel, jugar de defensor y, si se quiere, guardado | Una partida como defensor | Los mismos |

**Por qué juntar los pasos 1 a 6.** El plan de antes daba una versión jugable barata cada pocos días, con las escuadras de BECTI como relleno. Dos
respuestas lo cambian: sin guarnición en la línea de detrás ni convoy, el director es más pequeño; y la posición adelantada, que es lo que el dueño
más quiere probar, no luce hasta que hay escuadras saliendo del mismo sitio. Lo que se pierde es la comparación, y para eso está el parámetro
que apaga el director.

**Qué hacen las escuadras de BECTI con el director apagado.** Las tuyas van al pueblo ajeno más cercano: al principio
es la base que toca, pero más adelante pueden ir a una que todavía no cuenta, y entonces no la toman. Las del enemigo **no
defienden**: BECTI manda a cada una al pueblo ajeno más cercano, no asigna defensores (`CTI_AI_TEAMS_DEFEND_TOWNS` = 0) y, con todas las bases
suyas, no hay pueblo ajeno. Se quedan donde están hasta que pierden una base, y entonces van a recuperarla. Por eso hace falta la guarnición
provisional. Tampoco conocen la zona activa: pueden andar por fuera.

La guerrilla llega casi entera en la Entrega 1, también la emboscada al que pasa, que el plan dejaba para el paso 7. Solo falta el campamento.

**Un límite conocido.** Hasta el paso 9 la IA no lleva vehículos por la carretera, así que emboscadas y bloqueos caerán casi
siempre sobre el jugador, y solo cuando conduzca ([7.3](#73-quién-pasa-por-la-carretera)). El equilibrio se ajusta después.

**Por qué defender va al final.** Hoy bloqueos y campamentos solo actúan para el bando **sin** jugadores humanos. Con el jugador en el
Este cambiarían de lado, y la guerrilla pasaría a ser aliada suya. Es otro trabajo, y al dueño le parece bien dejarlo para después.

### 12.1 La prueba de la alianza

Comprueba que la guerrilla y el ejército enemigo no se disparan. Se hace **dentro de la misión nueva**, que pone la alianza sola al arrancar, con una
orden de la consola del anfitrión (LOCAL EXEC). Dura unos tres minutos y es lo primero que se mira de la guerrilla. Hay que estar a pie, solo, **a más
de 1 km del cuartel propio y de las bases en disputa** y mirando a campo abierto. **Sin ejecutar.**

```sqf
hint (call VIOC_INV_fnc_guerPruebaAlianza)
```

Qué hace, en orden:

1. Anota las cuatro relaciones entre bandos.
2. Pone cuatro soldados del Este y cuatro guerrilleros a 300 m delante de ti, a pocos metros unos de otros, y les dice dónde están los otros. Mientras
   tanto quedas como cautivo, para que nadie te dispare. No dispares ni te acerques.
3. A los dos minutos cuenta cuántos siguen vivos.
4. Rompe la alianza a propósito y espera a que el modo la reponga, 75 s como mucho.
5. Borra a los ocho y enseña el resultado en pantalla. También lo copia al portapapeles y lo escribe en el registro.

**Pasa** si el texto empieza por `Alianza: PASA`: relaciones `[1,1,0,0]`, vivos `[4,4]` y alianza repuesta. En el registro tiene que salir
`guer: AVISO: alguien deshizo la alianza y se ha repuesto`. Que se disparen entre ellos mientras está rota es buena señal: quiere decir que la
prueba habría visto el fallo. **No vale** si dice que alguien de fuera mató a uno; se repite más lejos. Corre con LAMBS y los demás mods de IA
cargados, así que los cubre. Lo único que no mira es que los dos bandos te disparen a ti, y eso se ve en la primera emboscada.

**Si no pasa**, no hay otra forma de hacerlo preparada: el diseño ya no guarda la alternativa de meter a la guerrilla en el bando Este. Se juega
con `VIOC_INV_GUER` = 0 mientras se busca quién deshace la alianza.

### 12.2 Qué decide el paso 1

Se mide dos veces: con nuestros sistemas encendidos y apagados, para saber de quién es la culpa. Los números son propuesta, y están rebajados:
los de la primera versión pedían una media de 30, y la misión de Colombia no llegó a 28 en ninguna de las cinco lecturas de hoy
([10.4](#104-fotogramas)).

| Dentro de la base, con 40 contra 60 | Qué se hace |
|---|---|
| Media de 25 fotogramas o más, y mínimos de 15 o más | Se sigue con 40/60 |
| Media entre 20 y 25, o mínimos por debajo de 15 | Se bajan los topes a 30/45, se mide otra vez y se sigue |
| Media por debajo de 20 también con 30/45 | **Se para** y no se añade nada más encima. Si con nuestros sistemas apagados mejora, se aligeran o se replantea el híbrido ([11.1](#111-la-decisión-un-híbrido)); si no mejora, sobran soldados y se decide si el modo vale la pena con 20/30 |

El 20 es el mismo número del freno: por debajo de él el modo deja de mandar escuadras solo, así que seguir construyendo no tendría sentido.

### 12.3 Limitaciones conocidas de la primera entrega

Lo que se va a notar al jugar y **no es un fallo**: o no está construido, o se decidió así.

**Lo que no está**

| Falta | Qué se nota | Cuándo llega |
|---|---|---|
| Vehículos del director | Las escuadras de los dos ejércitos van siempre a pie. De ruedas, por parte del enemigo, solo el coche bomba, los dos vehículos parados de la apertura, las camionetas de la carretera y lo que traigan los mercenarios de Georgetown | Paso 9 |
| Helicópteros con tropa y apoyos del director | El enemigo no tiene apoyo aéreo. Tú sigues pidiendo los tuyos | Paso 10 |
| Equipo de élite que guarda una base, y contratistas en las escuadras | Las bases las guardan los seis de siempre y los artilleros. Los contratistas ya van en las escuadras del enemigo ([5.6](#56-el-director-cuántos-soldados-cuándo-y-dónde)) | El equipo, sin fecha |
| Sucesos: infiltrados, asalto en helicóptero, rescate | Entre ataque y ataque solo hay guerrilla | Paso 12 |
| Campamento de la guerrilla | No hay forma de callarla del todo; despejar un bloqueo da 10 minutos | Paso 12 |
| Límites de persecución, humo, fuego de cobertura, repliegue y dos caminos de entrada | Las oleadas van todas por el mismo lado, y una escuadra puede alejarse detrás de un enemigo | Sin fecha |
| La guerrilla en la repetición de la guerra | Se ven las escuadras de los dos ejércitos, no las emboscadas ni los bloqueos | Mejora 23 |

**Lo que hace, pero de una forma que conviene saber**

- **El contraataque del enemigo casi no ocurre** mientras tu ejército siga sacando oleadas ([5.6](#56-el-director-cuántos-soldados-cuándo-y-dónde)).
  Lo que sí hace es mandar escuadras a defender. La excepción es el final: cuando ya ha perdido la última línea, va a recuperarla.
- **El que toma una base no siempre se queda.** Si no hay enemigos cerca, casi todos se van a la siguiente y la guarda su unidad de seis.
- **Tomar Vagalala durante la apertura** se salta los 3 minutos de preparación y también las camionetas de la carretera: la guerrilla se levanta y las
  oleadas salen en cuanto se juntan.
- **Las unidades de base pueden pasar el tope** de su ejército, seis por base. Es a propósito.
- **Un solo soldado enemigo puede cortar los refuerzos de una base.** Nadie nace con soldados del otro ejército a menos de 250 m, y en muchas bases
  los dos puntos de salida de un bando están a menos de 250 m uno de otro. Si en el registro se repite `sin sitio … enemigos en el punto`, es eso.
- **Un punto de emboscada que falta.** En la corta del oeste y en la campaña 2, sin bases opcionales, la línea 2 no tiene ninguno
  ([7.4](#74-los-puntos-de-la-carretera)).
- **Golpes, coche bomba y durmientes necesitan una base tuya** que el enemigo pueda recuperar; el coche bomba y los durmientes, además, que estés
  cerca. Antes de tomar la primera solo hay emboscadas, bloqueos y bombas.
- **Los obreros de BECTI no cuentan** para nada: ni toman una base, ni la defienden, ni cuestan puntos.
- **Los artilleros de una base que cae desaparecen en el acto**, aunque los estés mirando. Lo hace BECTI.
- **Al reaparecer en un soldado de tu grupo** tampoco cuentas en la base durante los primeros 20 s.
- **Si el modo no puede crear a alguien, no lo dice en pantalla**: queda en el registro como `No pude (…)`, una vez por minuto y motivo. Muchas líneas
  seguidas con `sin sitio` quieren decir que faltan escondites.

Lo que además está sin comprobar, aunque esté construido, va en el [apartado 16](#16-lo-que-no-está-comprobado).

---

## 13. Mejoras que añadiríamos

Todas son **propuestas sin probar**. Esfuerzo: **bajo**, un gancho o una rama de código que ya existe; **medio**, un archivo nuevo pequeño o cambios
en varios; **alto**, una pieza nueva con sus propias pruebas. Las que dicen «Entrega 1» ya están construidas; las que llevan un paso entre paréntesis
están en el plan; el resto espera a que el dueño elija. **Todas cumplen la zona activa** ([5.11](#511-la-zona-activa-nadie-aparece-fuera)): si no
caben dentro, no salen.

### 13.1 Por dónde empezar

De más a menos valor por lo que cuestan:

| Orden | Mejora | Esfuerzo | Por qué en ese puesto |
|---|---|---|---|
| 1 | 1 a 4: emboscada sin bomba, bloqueo con hombres, guerra irregular en la ruta, durmientes | Bajo-medio | Es el pedido expreso. **Las cuatro están construidas** en la Entrega 1 |
| 2 | 23. La repetición lo cuenta todo | Medio | Las escuadras del modo ya salen (Entrega 1). Falta la guerrilla y lo demás. También sirve para depurar |
| 3 | 6. Los civiles pesan | Bajo | **Construida** en la Entrega 1 |
| 4 | 9. Segunda emboscada tras una explosión | Bajo | Cambia cómo se reacciona a una bomba |
| 5 | 8. Documentos que revelan emboscadas | Bajo-medio | Premia despejar un bloqueo; los puntos ya son una lista |
| 6 | 5. Campamento guerrillero | Medio | Da un motivo para entrar en la selva |
| 7 | 31. La guerrilla donde se camina | Bajo-medio | Con la posición adelantada pocos irán por la carretera. Depende de lo que decida el dueño ([15.4](#154-decisiones-abiertas-para-el-dueño)) |
| 8 | 16 y 17. Francotiradores y drones con piloto | Medio | Ya eran parte del modo de Reforger |
| 9 | 21. Comparar fuerzas antes de atacar | Medio | Lo que más se nota en la IA |

Dos cambian de sitio con las respuestas del dueño: el **cabecilla** (13) sale de la lista, porque ahora es la operación que abre la partida; y el
**convoy** (7) queda aplazado.

### 13.2 Guerrilla y carretera

| N.º | Mejora | Qué ve el jugador | Qué reutiliza | Esfuerzo |
|---|---|---|---|---|
| 1 | **Emboscada a quien pasa, sin bomba** (Entrega 1) | Disparos desde la selva en plena ruta | La rama de prueba de `ambushJob` | Bajo |
| 2 | **Bloqueo de la guerrilla con hombres** (Entrega 1) | Barreras, un coche ardiendo donde cabe y gente armada detrás | Objetos y reglas de vista de `VIOC_enemy_roadblocks.sqf` | Bajo-medio |
| 3 | **Guerra irregular atada a la ruta** (Entrega 1) | Las bombas salen donde se lucha, no por toda la isla | `VIOC_irregular.sqf` | Bajo |
| 4 | **Durmientes en la base recién tomada** (Entrega 1) | Un cuarto de hora de tensión al ocuparla | La misma pieza | Bajo |
| 5 | **Campamento guerrillero** (paso 12) | Un objetivo en la selva que calla la carretera 20 min. Solo en las líneas 1 a 3 y al empezar la 4 ([7.7](#77-el-campamento)) | `VIOC_enemy_camps.sqf` | Medio |
| 6 | **Los civiles pesan** (Entrega 1) | Matar a uno acerca la próxima emboscada | El castigo actual | Bajo |
| 7 | **Convoy de suministro del gobierno**. **Aplazado**: el dueño no lo quiere por ahora | Dos camiones y un blindado salen hacia el frente. Puedes escoltarlos | `VIOC_ai_transport.sqf`, tabla 7.4 | Medio |
| 8 | **Documentos** | En un cuerpo del bloqueo o del campamento hay papeles: durante 20 min el mapa enseña los próximos tres puntos de la guerrilla | La lista de puntos | Bajo-medio |
| 9 | **Segunda emboscada tras la explosión** | Estalla una bomba, acudes, y entonces disparan | La emboscada junto a la bomba: basta con esperar a quien llega | Bajo |
| 10 | **Centro de reclutamiento** | Una casa cerca de un pueblo con un reclutador y dos escoltas. Si cae, la guerrilla baja un nivel durante 30 min | Durmientes y campamento; idea vista en ALiVE | Medio |
| 11 | **Depósito de armas** | Un escondite que se vuela. Durante 30 min la guerrilla no lleva RPG ni bombas | `VIOC_enemy_camps.sqf`; idea vista en ALiVE | Medio |
| 31 | **La guerrilla donde se camina** | Un tirador o una pareja te sale al paso entre la posición adelantada y la base, no solo en la carretera | La emboscada, con sitios nuevos: a más de 150 m de los puntos intermedios y a más de 300 m del centro | Bajo-medio |

**El convoy de suministro (7), aplazado.** Se guarda la idea por si el dueño la quiere más adelante: cada 20-25 minutos saldría de la última base
propia tranquila hacia la base desde la que se ataca, con suministro y algo de dinero. Si vuelve, hay que resolver tres cosas:

- *A por el jugador va solo un helicóptero.* Este no lo espera, no lo recoge ni le pide que conduzca: la regla se cumple.
- *«Ningún suceso debe depender de que un vehículo de tierra llegue»* (INV L4965-4968). Este sí depende. Salida: si no llega en 12 minutos
  (propuesta), se retira sin que se vea y **la carga se entrega igual**. Solo se pierde si lo destruyen, nunca por un atasco.
- *La zona activa.* Tendría que salir y llegar dentro de los círculos: entre la última base tomada y la que se ataca. Sus 10 hombres gastarían
  del mismo límite de IA, y sus muertos costarían puntos.

**Morteros de la guerrilla sobre el punto intermedio: descartados.** La selva útil está a unos 900 m de las bases, romperían las oleadas
antes de salir y el jugador no podría hacer nada a tiempo. La versión del defensor (mejora 19) sí tiene respuesta.

### 13.3 Operaciones colombianas

Todas funcionan como un suceso: una a la vez, dentro de la zona activa, y con premio en **ventaja**, nunca en puntos. La primera ya está
elegida: el cabecilla.

| N.º | Mejora | Qué ve el jugador | Qué reutiliza | Esfuerzo |
|---|---|---|---|---|
| 12 | **Rescate de rehenes** | Dos rehenes en una casa cercana a la base que se ataca. Entras con un equipo y sale un helicóptero a por ellos. Premio: 5 min sin refuerzos enemigos | Equipos GOES y AFEUR de `VIOC_specops.sqf` | Alto |
| 13 | **Captura del cabecilla** (Entrega 1) | **Es la apertura de la partida** ([5.13](#513-la-operación-de-apertura)). No se le puede coger vivo: su muerte levanta a la guerrilla | El jefe con recompensa de `VIOC_mercenaries.sqf` | Medio |
| 14 | **El laboratorio** | Un laboratorio en la selva y contrabandistas en camioneta que entran y salen. Quemarlo quita al enemigo sus vehículos durante 10 min. Seguir a una camioneta lleva hasta él | Campamentos y coches civiles; idea vista en ALiVE | Alto |
| 15 | **Reconocimiento de Lanceros** | Un equipo se infiltra y marca durante 5 min lo que hay en la base que se ataca. En la siguiente no serviría: allí no hay nadie hasta que se disputa | Equipo de Lanceros de `VIOC_specops.sqf` | Medio |

### 13.4 El frente

| N.º | Mejora | Qué ve el jugador | Qué reutiliza | Esfuerzo |
|---|---|---|---|---|
| 16 | **Parejas de francotiradores** (paso 10), y tiradores en árboles | Un disparo lejano y un aviso con el rumbo | Reglas de INV L3234-3285 | Medio |
| 17 | **Drones enemigos con piloto** (paso 10) | Un dron ataca; siguiendo su rumbo encuentras a quien lo maneja | `VIOC_fpv_ai.sqf`, INV L3196-3232 | Medio |
| 18 | **Rescate de tripulación derribada** (paso 12) | Cae un helicóptero tuyo cerca y puedes sacar a los pilotos | INV L3534-3565 | Medio |
| 19 | **Morteros del defensor sobre tu punto intermedio** | Humo, un aviso (`Mortero sobre la posicion adelantada: muevete`) y después los impactos. Una vez por oleada; el mortero se puede destruir | Morteros de pueblo de BECTI, alcance de 125 a 600 m. Falta ver quién los dispara con el ciclo de pueblos apagado | Medio |
| 20 | **Reserva del mando** | Cuando una base está a punto de caer, llega una escuadra que esperaba en el punto del defensor | El turno del director | Medio |
| 21 | **Comparar fuerzas antes de atacar** | Una oleada con menos hombres que la base espera a la siguiente, con un aviso | El recuento de la captura | Medio |
| 22 | **Artillería pedida por el mando de la IA** | El enemigo bombardea una posición tuya parada, con aviso | Mod de apoyo de fuego aparte, o código propio | Alto |
| 32 | **Casas dañadas en los pueblos** | Ventanas rotas y alguna pared caída junto a las huellas de la guerrilla. No está hecho: el daño a una casa del mapa lo ve toda la partida, cambia por dónde anda la IA y no se deshace limpio | `VIOC_INV_escenas.sqf` | Medio |
| 33 | **Que los muertos de ambiente no distraigan a la IA** | Las escuadras van al centro aunque vean un cuerpo. Solo si en la partida se ve que se paran: hay que borrar esas casas de la memoria de LAMBS sin cancelar los asaltos de verdad | `VIOC_INV_escenas.sqf` | Bajo |

Las mejoras 20 a 22 responden a tres huecos de la IA actual: no guarda reserva ni asigna defensa, elige por distancia sin mirar cuánta
gente hay, y su mando no usa artillería. El director cubre el segundo a medias, al contar los hombres de cada base. La reserva pesa más ahora
que no hay nadie en la línea de detrás.

### 13.5 Comodidad y registro

| N.º | Mejora | Qué ve el jugador | Qué reutiliza | Esfuerzo |
|---|---|---|---|---|
| 23 | **La repetición lo cuenta todo** (las escuadras, ya en la Entrega 1) | Al final: las escuadras del director y la guerrilla, líneas, puntos, emboscadas, bombas, bloqueos y sucesos | `VIOC_war_replay.sqf`, que hoy solo sigue a las escuadras de BECTI | Medio |
| 24 | **Fuego de «peligro cercano»** | Un botón para pedir apoyo por debajo de la distancia segura, con confirmación | `VIOC_air_support.sqf`, `VIOC_fire_orders.sqf` | Bajo |
| 25 | **Estado de la carretera en el mapa** | El tramo activo en ámbar, el cortado en rojo, el limpio en verde. Se decide la ruta antes de salir | Marcas del modo | Bajo |
| 26 | **Parte de la guerrilla** | En el parte final: emboscadas sufridas y rotas, vehículos perdidos en la ruta, civiles muertos | El registro | Bajo |

### 13.6 Técnica

| N.º | Mejora | Para qué | Esfuerzo |
|---|---|---|---|
| 27 | **Comprobador del archivo de mapa fuera del juego** | Detectar bases mal puestas, puntos fuera de la zona o pegados a un punto intermedio sin arrancar Arma. La Entrega 1 trae ya una versión | Bajo |
| 28 | **Lector del registro** | Un resumen por partida: minutos por base, distancia de aparición, emboscadas y resultado. Sin él, ajustar números es adivinar | Bajo |
| 29 | **Guardado mínimo** | Dueños, puntos, reservas y dinero ([apartado 9](#9-dinero-guardado-y-victoria)). El dueño prefiere no tenerlo por ahora | Medio-alto |
| 30 | **Ritmo y profundidad en la sala** | Segundos entre escuadras y tamaño de oleada como parámetros | Bajo |

---

## 14. HAL NR6, ALiVE y mods

**No se añade ninguno de los dos**, ni a este modo ni a las misiones actuales. Se estudiaron leyendo su código y su documentación; no
se han probado en nuestras misiones.

| Mod | Qué es | Por qué no |
|---|---|---|
| **NR6 PACK - HAL Evolved** (1877858319) | Un comandante de IA para grupos que ya existen | Decide cada 52 a 190 s, frente a los 10 s del director; daría órdenes a las mismas escuadras, y sus reservas y retiradas chocarían con las nuestras. Su licencia es contradictoria según dónde se mire, así que no se copia código |
| **ALiVE** (620260972) | Campaña persistente con ejércitos simulados como datos | Crea la gente por distancia al jugador (1500 m), sin topes por bando ni puntos. Resuelve los combates lejanos como datos, justo lo contrario de concentrar la batalla. Trae archivos DLL, que la regla del proyecto excluye (la única excepción aceptada es ACE, y solo en esta misión: [14.1](#141-mods-de-equipo)), y su licencia **prohíbe** copiar o portar su código |

**Lo que sí se aprovecha**, hecho con código nuestro: el laboratorio, el reclutador, el depósito de armas y la segunda emboscada (mejoras 9, 10,
11 y 14).

**Probarlos aparte** es opcional y de prioridad baja. ALiVE tendría sentido como campaña distinta en Tanoa, sin BECTI, si el dueño acepta sus
DLL. Para el hueco de artillería hay dos mods pequeños por estudiar, sin probar ni recomendar todavía: LAFS - Light AI Fire Support
(3323604819, actualizado el 2025-01-02) y Drongos AI Fire Support (2022986929, 2024-07-29).

**LAMBS_Danger.fsm** (1858075458, actualizado el 2026-07-18, pide CBA_A3) ya está en uso y se conserva: mejora cómo lucha cada escuadra y
no decide a dónde va.

### 14.1 Mods de equipo

**Decidido.** El dueño acepta ACE, con su DLL, **solo en la misión de Invasión** (2026-12-28). La regla del proyecto que excluye ACE y los mods con
DLL sigue en pie para todo lo demás. Los mods nuevos se cargan únicamente con el archivo de arranque de este escenario; las otras misiones y sus
archivos no cambian. **De este apartado solo se han comprobado el arranque y el comienzo de una partida** (2026-12-29): el juego llega al menú principal con los 52 mods, y ACE
3.21.4.117 carga su DLL sin errores. En el registro avisa de que le faltan sus archivos de compatibilidad con RHS, CUP y Reaction Forces, que se
dejaron fuera a propósito porque cambian armas y munición. Ya en la partida, la misión reconoció ACE y le aplicó todos sus ajustes. Los menús de
ACE, las armas y el equipo nuevos y su sitio en la tienda están sin probar.

**El modo no depende de ninguno de ellos.** Funciona también con los mods de la misión B: si falta uno, sus artículos no salen en la tienda y el resto
sigue igual.

**Por qué no se carga ACE entero, sino una carpeta a medida.** Los ajustes de ACE apagan sus sistemas (medicina, cansancio, viento, metralla, rearme),
pero no lo que ACE cambia en la configuración del juego solo por estar cargado. Con ACE entero cambiarían, sin forma de evitarlo:

- los modos de tiro con los que la IA usa 21 armas;
- el retroceso de 39 y la balística de 69;
- la pantalla de inventario, las acciones de las minas y los lanzadores Titan y NLAW.

Por eso se carga una carpeta propia con **18 de los archivos de ACE** 3.21.4.117, los que piden los demás mods, y la DLL de 64 bits, que es la que usa
el juego. El parche `invasion_ace` pone dentro de la misión 131 ajustes forzados, para que un cambio en el menú no altere la partida, y repone tres
cosas que BECTI o los mods dejan de hacer cuando ven ACE: los tapones para los oídos, la reparación de campaña (que hoy está apagada por parámetro) y
la batería de un dron.

**No hay medicina de ACE.** Sigue la reanimación que ya tiene la misión.

**Lo que sí se va a notar:**

- Una rueda de acciones nueva. Desde ella se arrastran y cargan cajas, armas fijas y cuerpos, se pasa un cargador o se abre la mochila del compañero,
  que deja de salir en el centro de la pantalla.
- El designador láser pierde la vista térmica.
- Algunos helicópteros ofrecen bajar por cuerda.

**Las teclas hay que cambiarlas a mano una vez.** La rueda se abre con la tecla Windows, que con un teclado de Mac probablemente no llega al juego. Lo
propuesto es `Y` para la rueda y `Ctrl+Y` para la de uno mismo, y borrar dos que chocan con el juego: abrir puerta (`Ctrl+Espacio`) y tocar el hombro
(`Mayús+T`). Los pasos están en `tools/vio_doc_params.md`.

**Si la DLL no carga**, ACE saca una ventana de error y cierra la misión, y ningún ajuste lo evita. Entonces hay que quitar del archivo de arranque la
carpeta de ACE y los mods que la piden, o arrancar con los mods de la misión B. Conviene probarlo primero con una misión vacía.

**Qué mods van en el archivo de arranque** y cuáles no. De los catorce descargados se cargan once: diez tal cual, y ACE en su carpeta a medida.

| Mod (Workshop) | ¿Se carga? | Qué aporta, o por qué no |
|---|---|---|
| Better Inventory (2791403093) | Sí | Uniforme, chaleco y mochila a la vez |
| ACE (463939057) | **En parte** | Solo 18 de sus archivos y la DLL de 64 bits, por lo dicho arriba |
| EW Drone Jammer (3804407201) | Sí | Detector e inhibidor de drones de mano |
| STmod AC-130J (3686190970) | Sí | Un Ghostrider de verdad |
| Gruppe Adler Trenches (1224892496) | Sí | Cavar trincheras en la base que guardas |
| VSM All-In-One (823636749) | Sí | Uniformes de selva: MultiCam Tropical y AOR2 |
| JCA Infantry Arsenal (3333302397) | Sí | Armas de más calidad |
| Hatchet Interaction Framework (2941986336) y HeliSim (3806917476) | Sí | Los piden los dos helicópteros de abajo |
| Hatchet H-60 (1745501605) y AH-64D (1351428303) | Sí | Cabina completa, solo para el jugador |
| JCA Compat Ace3 (3337555434) | No | Solo trae datos para la balística de ACE, que no se carga |
| ACE No Medical (3053169823) | No | Apaga la medicina de ACE, y no hay medicina que apagar |
| ACE3 for PiR (1974617455) | No | Exige cinco archivos de ACE que no se cargan: fallaría |

Ninguno de los diez trae DLL. Los nombres de los mods están comprobados en su ficha del Workshop.

**La tienda.** El parche `invasion_tienda` añade a la tienda de Colombia **171 artículos** de esos mods (uniformes, chalecos, cascos, armas,
cargadores, herramienta de trincheras e inhibidor), cada uno con su nivel y su precio, y **cinco aeronaves** en la fábrica aérea:

| Aeronave | Nivel | Quién la lleva |
|---|---|---|
| UH-60M | 1 | Solo tú: no admite piloto de IA |
| MH-60M | 2 | Solo tú |
| MH-60M DAP, artillado | 3 | Solo tú |
| AH-64D | 4 | Solo tú |
| AC-130J | 4 | Tú, o un piloto de IA. Por encima de 100 m, el mod ofrece piloto automático |

**La IA no las compra.** Los H-60 y el AH-64D nacen en el suelo y sin piloto; artilleros de IA sí pueden llevar. Los bípodes de JCA solo se montan en
el taller de armas. Si falta un mod, sus clases se saltan solas.

**El rearme gratis del AH-64D, apagado.** Tal como viene, ese helicóptero se rearma y reposta gratis en cualquier sitio desde su propio panel. Hemos
quitado esa posibilidad, porque se salta el dinero: hay que volver a los servicios de la misión. Es una de las
[decisiones abiertas](#154-decisiones-abiertas-para-el-dueño).

**El arranque.** Este escenario tiene su propio archivo de parámetros, `p_invasion_col.txt`, con los mods de la misión de Colombia más los de la
tabla: 52 en total. La línea es:

```
-noLauncher -nosplash -par=C:\m\p_invasion_col.txt -maxMem=16383 -maxVRAM=8191
```

Para jugar la misma misión sin ACE ni los mods nuevos se cambia el archivo por `C:\m\p_tropical_col.txt`. Sirve también para saber de quién es la
culpa si algo va mal.

**No se recomiendan** ACRE2 ni TFAR (un solo jugador, y piden TeamSpeak), KAT Medical (choca con PiR), NIArms (9,4 GB), ReArma (mezcla armas
no adoptadas) ni 3CB Factions (20 GB y no es tropical).

**Un arreglo que no necesita mods nuevos, pero que no es para este modo.** 46 clases británicas de la tienda no existen hoy: 9 fusiles L85A3
cambiaron de nombre (`Scotts_L85A3*` a `TRF_L85A3*`) y 37 prendas están en cuatro archivos del mod que hay en disco pero sin enlazar. La primera
versión de este documento decía que Invasión recibiría el arreglo, y **era falso**: la tienda de Colombia usa la nación `COL`, que no tiene caso en
`VIOC_gear_extra.sqf`, así que esas prendas y esos fusiles no se venden ni en la misión de Colombia ni en Invasión. Está comprobado en el código
instalado. El arreglo sirve a las dos misiones de Tanoa con EE. UU. Para vender equipo británico en la tienda de Colombia haría falta un parche
de tienda propio ([15.4](#154-decisiones-abiertas-para-el-dueño)).

---

## 15. Preguntas para el dueño y decisiones nuestras

### 15.1 Preguntas y respuestas del dueño (2026-12-28)

Las nueve preguntas de la primera versión están contestadas. Ninguna queda abierta.

| N.º | Pregunta | Respuesta | Qué cambia en el diseño |
|---|---|---|---|
| 1 | ¿La guerrilla ayuda al enemigo o ataca a los dos? | Ayuda al enemigo | Bando propio, aliado del Este. Desaparece la otra opción ([7.1](#71-quién-es-y-qué-quiere)) |
| 2 | ¿Se conserva el dinero? | Sí | La tienda sigue igual, con una paga fija para que el invasor no empiece sin cobrar ([9](#9-dinero-guardado-y-victoria)) |
| 3 | ¿Vale una primera versión sin guardado? | Sí; de hecho prefiere que no se guarde («hacer el despliegue después toma más tiempo»). Ya verá si lo quiere luego | No se guarda. Dos parámetros lo alivian: línea inicial y quitar las bases opcionales ([9](#9-dinero-guardado-y-victoria)) |
| 4 | ¿Cuatro líneas o tres? | Quiere el ataque a la capital, los aeropuertos y los pueblos grandes; quizá algún muelle y la energía eléctrica; y el pueblo grande del centro, que tiene una fábrica. No se pueden usar bases que no estén conectadas por un puente | Cadena nueva de seis líneas y nueve bases, todas unidas por carretera ([4](#4-el-mapa-la-cadena-de-bases)). La de cuatro líneas queda como opción corta |
| 5 | ¿Quieres el convoy de suministro que se puede escoltar? | No por ahora | Aplazado. Por la carretera pasa menos gente, y se dice ([7.3](#73-quién-pasa-por-la-carretera)) |
| 6 | ¿Qué operación colombiana va primero? | La captura, pero el cabecilla muere en el intento, y eso desata el ataque de la guerrilla contra la población. Se empieza en una base militar del mapa | La partida se abre con el cabecilla ([5.13](#513-la-operación-de-apertura)) y se sale del radar Bravo. La guerrilla se levanta sin rato de calma |
| 7 | ¿Vale empezar solo con «Colombia invade»? | Sí, está bien | Elegir ejército y papel sigue en el paso 13. Desaparece el parámetro que invertía el sentido |
| 8 | ¿Qué excepciones aceptas a «nadie más atrás»? | Ninguna. La guerrilla sale entre las carreteras y los puntos cercanos a la base. Es un círculo alrededor de la base que se ataca y de la que ya se tomó, y solo ahí aparecen aliados, enemigos y vehículos. Además, no quiere recorrer siempre todo el camino: quiere poder aparecer en la base propia y en el punto intermedio del que salen los aliados. Los enemigos que defienden también salen de un punto intermedio | La zona activa, sin excepciones ([5.11](#511-la-zona-activa-nadie-aparece-fuera)); los puntos intermedios ([4.3](#43-puntos-intermedios-y-claros-de-helicóptero)); y la posición adelantada, que sale elegida al reaparecer ([5.4](#54-dónde-despliega-el-jugador)) |
| 9 | ¿Falta algo que quieras desde el principio, de lo que no se trae de Reforger? | No; en esta ocasión no necesita los brazaletes | La lista de [5.12](#512-lo-que-no-se-trae-de-reforger-o-se-aplaza-y-por-qué) queda como está, con los brazaletes fuera |

### 15.2 Decisiones nuestras

Tomadas para desarrollar esas respuestas, o antes sin preguntar. El dueño puede cambiarlas todas.

**Las que salen de las respuestas**

| Decisión | Por qué | Cómo se cambia |
|---|---|---|
| La casa del cabecilla, a 1600 m o más de cualquier base enemiga y a 945 m o menos de tu cuartel | Lo pediste: el pueblo invadido se metía en la pelea. Sus drones llegan a 1500 m | Las coordenadas salen de `work/invasion/tmp_a6/casa4a.py` |
| Radio de la zona activa, 1200 m | De las cuatro opciones, es la más pequeña en la que caben todos los puntos intermedios y los de la guerrilla | `VIOC_INV_ZONA` |
| Sin nadie en la línea de detrás del defensor, y sin campamento del ejército enemigo | No caben en la zona | Es la regla |
| Puntos intermedios fijos, principal y de repuesto; si ninguno vale, se espera al turno siguiente | Más simple que buscar sitio en cada asalto, y el jugador sale de donde salen los suyos | Archivo de mapa |
| Los defensores salen por detrás de su base, no entre las dos | Es lo que se jugó en Reforger, y el dueño no pidió cambios al explicárselo ([5.6](#56-el-director-cuántos-soldados-cuándo-y-dónde)) | Archivo de mapa: los «puntos del defensor» |
| La posición adelantada sale elegida en el menú | Es lo que quiere usar | Una línea |
| Tres cadenas en el archivo de mapa; por defecto, la campaña 1 | Es la única que sale de una base militar y acaba en la capital | `VIOC_INV_CADENA` |
| El invasor es siempre Colombia; cada cadena lleva su sentido | Un parámetro menos | Otra entrada en el archivo de mapa |
| Tanouka por la salida este | Deja sitio a la fábrica como segunda base | `VIOC_INV_OPCIONALES` = 0 la lleva a la plaza |
| Línea inicial y bases opcionales en la sala | La campaña es larga y no se guarda | `VIOC_INV_INICIO`, `VIOC_INV_OPCIONALES` |
| El cabecilla muere siempre: en el asalto, por guion o al acabarse el tiempo | Que la invasión empiece pase lo que pase | Constantes |
| «Contra la población» son golpes, coche bomba y durmientes en los pueblos tomados, dentro de la zona | Lo pidió, y no puede salirse del círculo | `VIOC_INV_GUER` |
| Director con interruptor en la sala | Poder comparar con las escuadras de BECTI | `VIOC_INV_DIRECTOR` |
| Freno a 20 fotogramas, no a 25 | La misión de Colombia se movió hoy entre 15 y 27 | `VIOC_INV_FPS_MIN` |

**Las que han salido al construir**

| Decisión | Por qué | Cómo se cambia |
|---|---|---|
| La posición adelantada está cerrada durante la apertura | La invasión no ha empezado. La casa del cabecilla ya no está al lado (antes, a 111 m) | `hint ([true] call VIOC_INV_fnc_adelantada)` la abre a mano |
| En el menú de reaparecer, lo demás de BECTI solo dentro de la zona activa | Nadie aparece fuera, tampoco tú | Es la regla |
| La unidad de base de Vagalala está puesta desde el principio | Si no, durante la apertura la primera base estaría vacía | Es la regla |
| La unidad de base puede entrar desde 150-450 m, fuera de los puntos fijos | Cuando no puede nacer dentro sin que la veas, desde los puntos intermedios tardaría mucho más | `VIOC_INV_DIR_ANILLO = 0` |
| Los escondites de la guerrilla dejan siempre una posición adelantada que se pueda abrir | Una emboscada escondida la cerraba sin que supieras por qué | Constante `VIOC_INV_G_TAPA` (310 m) |
| El enemigo elige la base más cercana a lo suyo, no la que tenga menos gente tuya | Es la misma regla para los dos ejércitos | Código |
| ACE a medida, no entero | Lo que cambia con solo cargarlo no se puede deshacer ([14.1](#141-mods-de-equipo)) | El archivo de arranque |

**Las de antes que siguen en pie**

| Decisión | Por qué | Cómo se cambia |
|---|---|---|
| Topes de 40 y 60 soldados a pie | Los de Reforger | `VIOC_INV_CAP_DEF`, `VIOC_INV_CAP_INV` |
| Nivel normal de guerrilla: 12 hombres y 15 min de calma entre acciones | Que se note sin que cada viaje sea una trampa | `VIOC_INV_GUER` |
| Cobras dinero por cada guerrillero, como por cualquier enemigo | Es lo que ya hace la misión, y perseguirla cuesta tiempo de batalla | `CTI_VEHICLES_BOUNTY`, para todos a la vez |
| Los muertos de la guerrilla no cuestan puntos, tampoco el cabecilla | Si costaran, se ganaría la guerra cazando lejos de la base | Una línea en la cuenta de bajas |
| Los de ION de la apertura son soldados del enemigo: 1 punto cada uno | Es la regla de todo soldado del Este, y son 14 de 1800 | La etiqueta `vioc_inv` de sus grupos |
| Los vehículos de la apertura no llevan conductor | Parados cubren el acceso; en la selva, conduciendo, se atascarían o se irían de la casa | `VIOC_INV_fnc_aperVehiculo` |
| Y son solo de ametralladora | Un lanzagranadas o un antitanque podía matar al cabecilla disparando hacia la casa | `VIOC_INV_APER_VEH_MG` = `false` los trae todos |
| Los que quedan de la apertura no cierran la posición adelantada | Con uno solo peleando cerca de ti seguía cerrada hasta 7 minutos | El cuarto dato de `VIOC_INV_fnc_enemigoCerca` en `VIOC_INV_fnc_adelantadas` |
| No hay represalia contra tu cuartel | Pediste quitarla. El código sigue, apagado ([5.14](#514-la-represalia-el-ataque-a-tu-cuartel)) | `VIOC_INV_REP_CAUSAS`, la lista de finales que la traen |
| Camionetas en la carretera también si se acaba el tiempo o se salta la apertura, pero no si ya tienes una base | El camino a la primera base es el mismo. Con una base tomada ya no hay «primer pueblo» | `VIOC_INV_CAR_ACECHO` (2, de 0 a 4) y `VIOC_INV_CAR_PERS` (1, de 0 a 2); con 0, esa parte no sale |
| La guerrilla de siempre espera 15 minutos | Emboscadas, bloqueos y bombas van a la misma carretera. Volver de la casa, comprar un vehículo y llegar a la base son de 13 a 14 minutos | `VIOC_INV_CAR_CALMA` (900 s; 0 = no espera). Un halcón o un civil muerto la acortan |
| La persecución sale de 400 a 800 m por detrás, y no de más cerca | Más cerca la verías aparecer. Por eso, y porque pide 150 m avanzados, casi no sale en el primer viaje: te persiguen las del acecho | `VIOC_INV_CAR_DETRAS`, `VIOC_INV_CAR_AVANCE`, `VIOC_INV_CAR_JUGADOR` |
| La guardia que queda del cabecilla no huye hacia tu cuartel, si tiene otro sitio | Al morir él vuelves por ahí. Si tú estás al otro lado de la casa puede no haber otro sitio, porque huyen de ti | `VIOC_INV_fnc_aperRecoge` |
| Las camionetas, solo con ametralladora y sin blindaje | «Sin blindaje», dijiste. Un lanzagranadas te mata en un disparo | `VIOC_INV_REP_VEH_MG`, `VIOC_INV_REP_BLINDAJE` |
| Un carril siempre libre en los bloqueos | Los vehículos de la IA se atascan si no | — |
| Los bloqueos no dan puntos, dan calma | La partida se decide en las bases | Constante |
| Operaciones del jugador fuera del tope de 60, con 25 hombres como máximo | Que pedir ayuda no le quite escuadras a su ejército | Constantes |
| Reaparecer en 7 s, no en 5 | Es lo que la misión ya tiene | Parámetro actual |
| La guerrilla cierra la posición adelantada si se acerca a 250 m | Desplegar entre enemigos es peor que no poder desplegar | Constante |
| Límite total de 300 IA | Hasta tener una medida real | `VIOC_PERF_MAX_AI` |
| Paga fija de 400 por minuto | Un A-10 cada cuarto de hora | `VIOC_INV_INCOME` |
| La unidad que guarda cada base enemiga es mixta, dos de cada | Así los tres están desde el principio, también en la segunda base de una línea, que a veces solo tiene esa unidad | `VIOC_INV_MEZ_BASE` = `"insurgencia"` |
| Los de ION de las escuadras apuntan como un soldado normal | Son una cuarta parte de los defensores; de élite, cada base sería mucho más dura | Una línea de `VIOC_INV_fnc_mezViste` |
| Los guerrilleros de las escuadras llevan un uniforme de monte solo suyo | Con el de su clase parecían insurgentes; de civil, vecinos, y matar a un vecino se castiga | `VIOC_INV_MEZ_ROPA` |
| Los guerrilleros de las escuadras van en el ejército enemigo, no en su bando | En el suyo no contarían ni para el tope, ni en el círculo, ni en puntos | — |
| La capital conserva sus cuatro controles, que se montan cuando entra en disputa | Es la última línea y tiene que notarse | Constante |

### 15.3 Preguntas nuevas

Las tres que salieron después de las nueve:

| N.º | Pregunta | Cómo está |
|---|---|---|
| 1 | ¿Quieres ACE, con sus DLL, en el archivo de parámetros de esta misión? | **Contestada: sí, solo en la misión de Invasión** (2026-12-28). Se cargan 18 de sus archivos y una sola DLL, no el mod entero ([14.1](#141-mods-de-equipo)) |
| 2 | ¿Quieres equipo británico en la tienda de Colombia? | Abierta: pasa a [15.4](#154-decisiones-abiertas-para-el-dueño) |
| 3 | ¿Quieres que la guerrilla te salga también al paso entre la posición adelantada y la base? | Abierta: pasa a [15.4](#154-decisiones-abiertas-para-el-dueño) |

### 15.4 Decisiones abiertas para el dueño

Ninguna impide instalar ni jugar: el modo ya hace lo que dice la columna del medio. Las seis primeras se contestan mejor después de una partida.

| N.º | Decisión | Qué hace hoy | Qué cambiaría |
|---|---|---|---|
| 1 | **¿Pueden tus escuadras nacer más atrás cuando tú ocupas su punto?** | Prueban los puestos lejanos y el otro punto. Si no hay sitio, esperan y te avisan de que avances | Llegarían siempre, aunque te quedes quieto, pero andando más y desde un sitio que no es el fijo |
| 2 | **¿Cuándo debe contraatacar el enemigo?** | Tras 6 minutos sin oleadas ni atacantes: casi nunca, salvo cuando ya ha perdido la última línea | Si solo contaran los atacantes que ya están cerca, volvería a por lo perdido más a menudo, y defendería menos la base que atacas. Se prueba con `VIOC_INV_DIR_CALMA_OLA = false` |
| 3 | **¿Se quita el anillo de 150-450 m de la unidad de base?** | Entra desde ahí cuando no puede nacer dentro | Saldría de los puntos intermedios: nadie nacería fuera de ellos, y tardaría más en llegar. Se prueba con `VIOC_INV_DIR_ANILLO = 0` |
| 4 | **¿Pueden los defensores aparecer delante de su base**, entre la tuya y la suya? | Salen por detrás | Los verías venir de frente. Los dos ejércitos aparecerían en la misma franja, a unos cientos de metros ([5.6](#56-el-director-cuántos-soldados-cuándo-y-dónde)) |
| 5 | **¿Quieres volver a desplegar sin morir?** | El menú de sitios sale solo al reaparecer. Para usar la posición adelantada la primera vez hay que morir una vez | Una acción en el cuartel y en tus bases para abrir ese menú cuando quieras |
| 6 | **¿Quieres a la guerrilla también donde se camina**, entre la posición adelantada y la base? | Actúa en la carretera y en los pueblos tomados | Se añade la mejora 31, y el camino a pie deja de ser seguro ([7.3](#73-quién-pasa-por-la-carretera)) |
| 7 | **¿Quieres equipo británico en la tienda de Colombia?** | No está. Lo recomendamos así: no pega con el ejército colombiano | Un parche de tienda solo para esta misión, y cargar casi 1 GB más para 37 prendas |
| 8 | **¿Quieres que el AH-64D se rearme gratis en cualquier sitio?** | No: solo en los servicios de la misión | Más cómodo, pero se salta el dinero de la partida. Son dos líneas de ajustes |
| 9 | **¿Bastan 18 minutos para la apertura con la guardia nueva?** | Sigue en 18. En la primera partida, con 5 guerrilleros, se tardó 14 min 18 s y dos muertes; ahora son 7, 12 de ION y 2 vehículos | Con 25 minutos (`VIOC_INV_APER_T` = 1500; el vigilante se ajusta solo) da tiempo a perder un asalto y volver. Si se acaba el tiempo no se pierde nada: la invasión empieza |
| 10 | **¿Deben pagar dinero los mercenarios de la apertura?** | No, como los de ION en la misión B, donde solo paga el jefe | Una recompensa por cada uno, o una fija al acabar |
| 11 | **¿Una camioneta en cada persecución, o dos?** | Una | Con dos (`VIOC_INV_CAR_PERS = 2`), solo en un vehículo rápido o con alguien que dispare se sale vivo |
| 12 | **¿Quieres que te persigan más de dos veces?** | Dos por partida, con 7 minutos entre una y otra | `VIOC_INV_CAR_VECES` y `VIOC_INV_CAR_CADA`. Más veces hacen de ese viaje siempre una pelea |
| 13 | **¿Está bien la puntería de los artilleros?** | 0,35, poco más de la mitad que la de ION | Más (`VIOC_INV_CAR_PUNTERIA`, hasta 1), más mortales. Hay que verlo en el juego |
| 14 | **¿También camionetas antes de matar al cabecilla?** «Al inicio» se puede leer así | No: empiezan cuando muere | Habría camionetas en el camino a su casa, y se podrían meter en esa pelea, que es lo que pediste evitar |
| 15 | **¿Te vale que en el primer viaje te persigan las del acecho, y la de «por detrás» casi nunca?** | Sí: se queda así | Para verla más, `VIOC_INV_CAR_AVANCE` (150 m) o el primer valor de `VIOC_INV_CAR_DETRAS` (400 m), más bajos: cuanto menos, más cerca de ti sale |
| 16 | **¿Está bien la guardia del cabecilla, ahora que su casa está lejos de la base?** | Igual que antes: 12 de ION, 7 guerrilleros y 2 vehículos | Menos (`VIOC_INV_APER_ION`, `VIOC_INV_APER_VEH`) si sigue siendo demasiado para ir solo |
| 17 | **¿Separar más las dos camionetas que esperan?** | Unos 400 m como poco entre una y otra: a pie o muy despacio pueden dispararte las dos a la vez | `VIOC_INV_CAR_ENTRE` a 600, con la zona activa de fábrica (1200): siguen saliendo las dos, y ese rato casi desaparece (en las pruebas fuera del juego, de un minuto o más a unos segundos). A 800, o con la zona en 1000 o en 800, en la campaña 1 muchas veces solo cabría una |

---

## 16. Lo que no está comprobado

**Solo hay una partida de prueba (2026-12-29, 22 minutos, anfitrión local).** Por el registro del juego se vio: el arranque del modo con sus 15
parámetros, la cadena de 6 líneas y 9 bases, la alianza de la guerrilla con el enemigo, la operación de apertura entera (el cabecilla murió a los
858 s), una bomba y un bloqueo de carretera de la guerrilla, los 180 s de preparación y las dos primeras oleadas sobre Vagalala (7 escuadras y
luego 2). Ninguna escuadra se quedó sin sitio donde nacer. Los únicos errores de script nuevos fueron dos al arrancar, en una función de BECTI que
lee datos antes de que estén puestos; no se les ha visto efecto. Con 136 a 162 IA en el mapa la media fue de 35 a 63 fotogramas por segundo. Las
medias de 19 que salen en el registro coinciden con los ratos en que el juego estaba en segundo plano; en ellos el freno por fotogramas paró dos
veces las escuadras nuevas. La partida acabó con un cierre inesperado del juego, de origen todavía sin determinar, antes de que nadie entrara en
el círculo de captura.

**Todo lo demás sigue sin ejecutarse en una partida**: la captura de una base, el paso de línea, el contraataque, la reaparición adelantada, lo
nuevo de la tienda y el final. Lo que hay detrás de eso es lectura de código, cálculos sobre los datos del mapa y pruebas de construcción fuera
del juego. En concreto:

**Sobre lo que ya tenemos en Tanoa**

- Ninguna nota confirma que las bombas, las emboscadas, el coche bomba, los durmientes, los bloqueos, los campamentos, los rastreadores
  o los mercenarios se hayan visto funcionar. La Entrega 1 se apoya en varios de ellos.
- El rendimiento. De la misión B hay cinco lecturas de una partida de una hora: 27, 25, 27, 19 y 15 fotogramas por segundo. No se sabe la causa ni
  cuánta IA había. **Los topes de 40 y 60 pueden ser demasiado para este equipo.**

**Sobre lo que viene de Reforger**

- La posición adelantada, la limpieza tras el frente y la línea que se mueve no se habían jugado cuando se escribió aquel documento.
- Ninguna partida acabó por puntos: reservas, recorte a 100, último esfuerzo y parte final están sin ver.
- Allí el modo buscaba sitio en cada asalto. Con puntos fijos no se ha jugado nunca. La duda concreta es si te quedarás sin refuerzos por estar
  tú en el punto del que tienen que salir, aunque el director pruebe los puestos lejanos y te avise.

**Sobre el mapa**

- Nadie ha recorrido las nueve bases, los cuarteles, los puntos intermedios ni los 54 puntos de carretera.
- Cómo se mueve la IA: los caminos son un cálculo sobre el relieve, no el buscador de caminos de Arma. Dudas concretas: la bajada del radar Bravo,
  los puentes, las tuberías de la central y del ingenio, las calles de Georgetown y la pista de Lobaka con blindados.
- «Oculto» quiere decir oculto por relieve y casas en un cálculo que trata cada casa como un bloque de 5 m. No cuentan los árboles ni la distancia
  de visión. Los tres puntos que solo tapan las casas son los más dudosos. Una segunda comprobación no encontró vista desde ninguna base
  atacada a sus puntos, pero sí desde el centro del ingenio al punto del invasor de Tanouka, a 1360 m.
- Si se puede entrar en la casa del cabecilla y si las posiciones interiores tienen techo: el modelo tiene 9 (12 en la tienda de las otras dos cadenas), pero
  nadie lo ha visto en el juego.
- Si con la casa a 2,7 km de Vagalala la operación queda de verdad aparte, y si los drones de los mercenarios de la casa molestan a lo que despega del cuartel.
- Si cabe el cuartel en el radar Bravo: el mayor claro tiene entre 27 y 30 m de radio.
- El aspecto real de los 50 m de cada base: la descripción sale de los modelos de edificio.
- La duración: una sola partida, en otro mapa y otro juego.
- Mover un pueblo al arrancar parece posible por el orden del código, pero no se ha probado. De eso dependen Tanouka, Georgetown y, sobre todo, el
  ingenio, que usa el pueblo de otro sitio.

**Sobre la construcción**

- Las pruebas de los ganchos demuestran que los textos encajan, no que el modo funcione. Los ensayos de la lógica usan unidades, vista y tiempo de
  mentira.
- La alianza entre la guerrilla y el Este puesta a mitad de partida, y cómo la tratan LAMBS y los mods de drones. Es lo primero que
  se prueba de la guerrilla ([12.1](#121-la-prueba-de-la-alianza)). Tampoco se sabe si fijarla en el servidor vale para los clientes de un servidor
  dedicado.
- Las camionetas de la carretera: que esperen quietas y sin disparar hasta los 200 m, que sigan la carretera de tierra sin salirse ni atascarse, que den la
  vuelta para salir detrás de ti, que se note que te persiguen, y cuánto tarda el juego en calcular la ruta (calculamos de 2 a 5 s, sin parar la partida).
- La represalia, si se vuelve a encender: de ella solo se ha visto el principio.
- La apertura entera es nueva: que el cabecilla muera siempre, que se oiga el disparo de su pistola, que la partida no se quede esperando y que la
  tarea siga ahí después de reaparecer.
- La guardia de ION: que los 12 y los 2 vehículos salgan de verdad, que los vehículos lleven solo ametralladora, nazcan sin chocar y queden bien apoyados, que los artilleros
  disparen, que se vayan al acabar y cuánto se tarda con ellos.
- Que una emboscada escondida deje de verdad abierta la posición adelantada, y cuántas veces se queda la guerrilla sin escondite por cumplir a la vez
  la zona, las distancias y la vista.
- Que el coche bomba complete su ruta y que las escuadras a pie rodeen los bloqueos sin atascarse.
- La defensa mixta: que insurgentes, guerrilleros e ION se distingan a simple vista, que el uniforme de los guerrilleros les quede bien, que no se disparen entre ellos, que la baja de uno de ION pague lo
  mismo que la de un insurgente y cuánto más dura queda una base.
- Que los soldados no salgan del círculo huyendo, y que los que se quedan atrás se retiren sin que se note.
- Que el juego encuentre los archivos del director y la guerrilla al arrancar: el registro dice cómo los ha visto.
- Qué pasa con quien está muerto cuando sale un aviso, y si los soldados con lanzacohetes lo conservan después de que otro sistema les cambie el
  equipo.
- Que todo lo que crean nuestros otros sistemas (mercenarios, asalto aéreo, operaciones de la IA) se quede dentro de la zona activa. El modo retira lo
  suyo; lo de los demás depende de que pregunten por las bases en disputa. Las escuadras de BECTI, con el director apagado, no la conocen.
- Si el puerto y el ingenio tendrán vecinos: el código solo descarta aeródromos, centrales y sitios parecidos por el nombre.
- Al caer una base, BECTI borra en el acto a los artilleros que queden vivos y cambia las armas fijas. **Eso sí puede verse**, y es la única grieta
  conocida en la regla de que nada desaparece a la vista.
- Que los controles de Georgetown se puedan montar con sus parámetros a 0 y a mitad de partida: leído en el código, no visto.
- El helicóptero artillado de la insurgencia está en su lista de vehículos; nadie lo ha usado como apoyo.
- Los drones de la IA dependen de dos mods de drones que la misión B ya usa; no se ha comprobado que estén cargados en la instalación
  actual.
- Los totales de IA (214 y 280) son sumas de supuestos. Hay medidas con 120-147 IA; ninguna con más de 200.
- No se sabe si LAMBS saca a las escuadras del círculo de 50 m, si `EntityKilled` llega una o dos veces por tripulante, ni si los
  apoyos aéreos de la IA respetan las bases en disputa sin más cambios.
- Una partida abierta a más jugadores no se detiene con el menú, y nada de esto se ha pensado aún para un servidor dedicado, aunque el
  código debe seguir valiendo en él.
- Los números de la guerrilla ([7.5](#75-cuánta-guerrilla-y-cada-cuánto)) son propuesta. Lo más probable es que haya que tocar el ritmo
  tras la primera hora de juego: demasiadas acciones cansan, y muy pocas no se notan.

**Sobre los mods** ([14.1](#141-mods-de-equipo)). Están descargados y enlazados, pero no se ha arrancado el juego con ninguno.

- Que la DLL de ACE cargue en CrossOver y que el juego la encuentre en la carpeta a medida, que está hecha de enlaces. Si no, la misión se cierra al
  empezar.
- Que los demás mods funcionen con solo 18 de los archivos de ACE. En los datos no falta ninguno de los que piden.
- Que los 131 ajustes forzados se apliquen: el registro dice cuántos no.
- Que la tecla Windows izquierda llegue al juego con un teclado de Mac.
- Better Inventory en partida; EW Drone Jammer junto a los drones de la misión; y el piloto de IA y el despegue del AC-130J.
- La tienda: que los 171 artículos salgan en su pestaña, y que los helicópteros nazcan en un sitio del que se pueda despegar.
