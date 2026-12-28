# DDNet v1.1 para H700 — cómo se hizo

## Base
- Repo: https://github.com/ddnet/ddnet, commit a49e52d (versión 20.4).
- Cliente y servidor nativos aarch64. Cooperativo intacto: servidor
  local desde el menú principal (binario DDNet-Server junto al
  cliente), LAN por UDP 8303 y online con Wi-Fi. Nada quitado.
- Verificación PortMaster: Teeworlds sí está en el catálogo oficial
  (portmaster.games/port/?name=teeworlds, con cliente online, servidor
  local y bots); DDNet/DDraceNetwork no aparecía en el catálogo local
  del 2026-12-20 ni en la búsqueda web del 2026-12-27. Re-verificar
  ports.json oficial antes de publicar.

## Compilación cruzada
- clang --target=aarch64-linux-gnu, sysroot jammy, cortex-a53, lld.
- Rust: target aarch64-unknown-linux-gnu (CMAKE_RUST_COMPILER_TARGET),
  CC/CXX_aarch64_unknown_linux_gnu y linker cargo a los wrappers.
- CMake: H700_GLES=ON (opción propia), VULKAN=OFF, VIDEORECORDER=OFF,
  TOOLS=OFF, AUTOUPDATE=OFF, INFORM_UPDATE=OFF, CLIENT=ON, SERVER=ON,
  PREFER_BUNDLED_LIBS=OFF, DOWNLOAD_GTEST=OFF.
- Script: work/build-h700.sh (añadir -DSDL2_LIBRARY/-DSDL2_INCLUDEDIR
  del prefijo; el finder bloquea rutas al cruzar).

## Dependencias (todo estático salvo firmware)
- Del prefijo arm64 de Frogatto: zlib, libpng16, freetype, ogg, opus,
  opusfile, brotli, bz2 (estáticas).
- Compiladas a propósito en work/deps: sqlite3 3.55.0, wavpack 5.9.0,
  OpenSSL 3.0.22 y libcurl estáticos, PIC, GLIBC referenciado ≤2.34.
- Firmware en runtime: libSDL2-2.0.so.0, libEGL.so.1, libGLESv2.so.2,
  libm, libc. Stubs de enlace con símbolos reales generados desde las
  librerías arm64 de referencia (work/make-stubs.py); no van en el zip.
- Resultado: DT_NEEDED solo firmware, GLIBC máximo 2.34, libstdc++
  estática. Cliente 14,3 MB y servidor 10,1 MB tras strip.

## Parches (parche-ddnet-v1.patch, sobre a49e52d)
1. src/base/detect.h: Linux define CONF_BACKEND_OPENGL_ES además de
   ES3, para forzar backend GLES en Mali (sin Vulkan, el detector
   caía a OpenGL de escritorio).
2. CMakeLists.txt: opción H700_GLES salta GLEW, Notify y OpenGL de
   escritorio; PLATFORM_CLIENT_LIBS = EGL GLESv2. Al final de
   LIBS_CLIENT y LIBS_SERVER se añaden ssl crypto bz2 brotlidec
   brotlicommon z m dl pthread (orden de enlace estático: curl y
   freetype necesitan sus dependencias después).
3. src/engine/client/input.cpp: navegación de menús sin ratón.
   Botón joystick 1 (A físico, este) emite también clic mouse1;
   botón 0 (B físico, sur) emite Escape. +fire va en botones y
   gatillos, no en mouse1, así el clic sintético no dispara en juego.
   Cada pulsación se registra en log con su índice para diagnosticar
   el mapeo real de la RG.
4. src/engine/client/notifications.cpp: guardia CONF_H700_NO_NOTIFY
   para no exigir libnotify. Defines de toolchain:
   SDL_DISABLE_IMMINTRIN_H y CONF_H700_NO_NOTIFY.

## Datos y paquete
- data/ completo salvo fuentes CJK (SourceHanSans 20 MB y GlowSansJ
  9 MB fuera; index.json recortado a DejaVu + Font Awesome).
- Español de serie: data/languages/spanish.txt (877 cadenas),
  sembrado cl_languagefile spanish.txt.
- Config sembrada una vez en conf/.local/share/ddnet/
  settings_ddnet.cfg: GLES 3.0, 640x480 fullscreen, mando nativo
  activado, stick derecho apuntar (ejes 2/3, absoluto), movimiento
  eje 0 y cruceta, A saltar, Y/L2 gancho, X/R2 disparar, L1/R1 arma,
  Start pausa, mouse1 desvinculado.
- Lanzador: control.txt/get_controls, SDL_VIDEODRIVER=mali en Knulli
  y kmsdrm en ROCKNIX, DDNET_DRIVER=GLES, HOME/XDG en conf/,
  gptokeyb vacío como watchdog Select+Start (mata por PID exacto),
  log.txt con log-anterior.txt.
- Cover 640x480 con logo original entero sobre fondo jungle del
  juego, pastilla v1, verificada visualmente, nombre nuevo.
- port.json esquema 4 exp:false y gameinfo.xml en raíz del zip;
  cover en raíz, carpeta y screenshot. Cero symlinks, sin
  COMO-SE-HIZO ni logs dentro del zip jugable.

## Verificación en host (no prueba la RG)
- Servidor en qemu-aarch64: arranca, carga autoexec_server.cfg,
  mapa Tutorial, 19 mapas en lista, libcurl 8.24, versión 20.4.
- Cliente en qemu con SDL dummy y stubs: arranca, storage y binds
  correctos. No prueba Mali fbdev, GLES real, audio ni mando.
- unzip -t OK, ejecutables con permiso dentro del zip, bash -n OK.

## Pendiente de hardware
- Arranque, imagen entera, sonido, velocidad y salida Select+Start
  en RG40XX H/Knulli; ROCKNIX sin probar.
- Mapeo real de botones (índices en log) y ejes del stick derecho.
- Servidor local desde el menú y coop LAN con otra consola/PC.
- 

## v1.1: A no confirmaba en el menú de idioma (log de hardware)
- Log RG40XX H/Knulli 2026-12-27: arranca, GLES 3.2 Mali-G31, español,
  audio ALSA, cursor con stick derecho, Select+Start sale limpio.
  Pulsaciones registradas: botones crudos 3,4,5,6,7,8,13,14,15,9,10.
- Causa: la v1 asumía A física=botón crudo 1 y B=0. El mapping real
  de PortMaster en el log es b:b3 a:b4 x:b5 y:b6 (nombres posicionales
  SDL: b=este/A física, a=sur/B física, x=oeste/Y física, y=norte/X
  física), L1=7 R1=8 Start=10 L2=13 R2=14. Por eso el clic sintético
  nunca se emitía y los binds de juego también estaban corridos.
- Arreglo: el lanzador parsea SDL_GAMECONTROLLERCONFIG, exporta
  DDNET_BTN_CONFIRM/BACK/START y siembra binds con índices resueltos
  (A saltar, Y/L2 gancho, X/R2 disparar, L1/R1 arma). input.cpp lee
  esos índices (fallback RG 3/4/10): A emite clic mouse1, B y Start
  emiten Escape. Migración única conf/.ddnet-v11-binds que reescribe
  los binds en la config ya guardada de la v1, porque la siembra solo
  corría la primera vez.
- Parser verificado en host con el mapping exacto del log
  (b=3 a=4 x=5 y=6 hombros 7/8 gatillos 13/14 start=10). Cliente
  recompilado incremental, strip llvm, GLIBC máx 2.34, DT_NEEDED solo
  firmware. Cover v1.1 nueva verificada visualmente.
- Pendiente: confirmar en RG que A acepta idioma, B vuelve, Start
  abre menú, servidor local/Tutorial y coop LAN. 


## v1.2 (2026-12-27): OOM al crear servidor local

Log de hardware: v1.1 arranca, español, A confirma (botones crudos
A=3 B=4...), lista online carga, servidor local arranca en 8303,
cliente conecta a localhost y muere `Killed`, exit 137 (SIGKILL).
517 MB disponibles al arrancar; cliente+servidor conviven en 1 GB.
Dieta: MALLOC_ARENA_MAX=1, trim/mmap threshold 64K, pkill servidor
huérfano al inicio y al salir, drop_caches, migración una vez:
cl_auto_demo_record 0, cl_download_skins 0, gfx_high_detail 0,
br_max_requests 10, gfx_render_thread_count 1 y
myServerconfig.cfg con sv_max_clients 16 (antes 128),
sv_register 0, sv_auto_demo_record 0. Binarios byte a byte v1.1.
Pendiente confirmación RG: entrar al Tutorial y jugar.

## v1.3 (2026-12-27): segundo OOM, dieta de memoria 2
Log de hardware v1.2: avanzó más (conectado, inicializando) pero murió
otra vez `Killed` 137 al cargar el mapa del servidor local; 523 MB
disponibles al arrancar, cliente+servidor conviven en 1 GB.
Cambios de código (cliente recompilado incremental, strip, GLIBC
máx 2.34, DT_NEEDED solo firmware):
1. serverbrowser_http.cpp: sin Refresh() en el constructor y estado
   inicial DONE; la lista online (servers.json de 4 masters) solo se
   descarga al abrir la pestaña Internet. Online intacto.
2. graphics_threaded.cpp: texturas >512 px se reducen a la mitad
   (repetido) antes de subirlas a la Mali, que comparte RAM. Tileset
   1024x1024: 4 MB+mipmaps -> 1 MB. Log "H700: textura reducida".
Lanzador/config (migración una vez conf/.ddnet-v13-memoria):
ui_page 7 (Jugar abre LAN, no Internet), cl_skins_loaded_max 256,
cl_vanilla_skins_only 1, snd_enable_music 0, cl_threadsoundloading 0,
gfx_fsaa_samples 0, cl_show_start_menu_images 0, br_max_requests 4,
servidor local sv_max_clients 8 (coop LAN intacto), MALLOC_TOP_PAD_=0
y monitor RSS cliente/servidor cada 2 s en log.txt.
Host: qemu con stubs cae en el mismo punto que v1.2 (sin regresión);
no prueba Mali ni memoria real. Cover v1.3 nueva verificada.
Pendiente RG: crear servidor local y entrar al Tutorial.

## v1.4 (2026-12-27): aceptar con B, menú de letras como estaba
Smok confirmó la v1.3 jugable en RG40XX H/Knulli (entró al
servidor local, jugó, divertido y difícil) y pidió aceptar con B,
que le resulta más cómodo, dejando el menú inicial de letras como
estaba. Cambio de lanzador para B/A y cliente recompilado para el foco
con cruceta; servidor byte a byte el de la v1.3 confirmada: DDNET_BTN_CONFIRM pasa a la B física (sur) y
DDNET_BTN_BACK a la A física (este), resueltos desde
SDL_GAMECONTROLLERCONFIG como antes. El salto pasa también a B por
coherencia y por necesidad técnica: A emite Escape en menús, así
que si A siguiera saltando, cada salto abriría el menú en partida.
Migración única conf/.ddnet-v14-controles que desvincula el salto
de A y lo vincula a B en la config ya guardada; siembra fresca ya
con B. No se toca cl_show_start_menu_images (sigue a 0, menú de
letras) ni la dieta de memoria v1.3. Cover v1.4 nueva verificada.
Pendiente RG: B confirma en menús, A vuelve, B salta en partida y
Select+Start sigue saliendo. 

Foco con cruceta en menús (v1.4, petición del probador): CUi registra
los rects enfocables de cada frame (DoButtonLogic,
DoDraggableButtonLogic, DoEditBox y DoValueSelectorWithState, solo
con botón izquierdo y Checked>=0, centro dentro de pantalla y del
clip) y en el Update siguiente la cruceta (hat SDL, también flechas)
salta el cursor al vecino mejor alineado en esa dirección, con
vuelta al extremo opuesto si no hay vecino. El item caliente es el
foco visible; B acepta con el clic sintético y A vuelve con Escape.
La cruceta se consume en CUi::OnInput para que los binds +left/+right
de partida no se disparen con los menús abiertos; en partida la
cruceta sigue moviendo al personaje. Cliente recompilado
incremental; servidor byte a byte el de la v1.3. Pendiente RG:
foco en menú inicial, navegador LAN/Internet y ajustes.

## Confirmación final v1.4 (2026-12-28)

Smok probó la v1.4 en su RG40XX H/Knulli y confirmó que funciona
bien, con los controles nuevos: B acepta y salta, A vuelve atrás y la
cruceta mueve el foco en los menús. El post pasa a SE PUEDE PUBLICAR.
La partida online no se ha probado todavía en consola, aunque la
lista de servidores se descarga y parece que funciona; ROCKNIX sigue
sin probar. La completa final se reempaquetó solo con documentación
y metadatos actualizados, sin tocar binarios ni datos del juego.
