#!/bin/bash
# DDNet (DDraceNetwork) v1.4 para PortMaster (aarch64, H700).
# Plataformas cooperativo con gancho, en español, servidor local/LAN
# incluido (botón de servidor local en el menú principal) y online.
# Controles: stick izq./cruceta moverse, cruceta foco en menús,
# stick der. apuntar/cursor,
# B saltar y confirmar en menús, A atrás, X/R2 disparar, Y/L2 gancho,
# L1/R1 arma anterior/siguiente, Start menú, Select+Start salir.
# Licencia: código zlib; datos CC-BY-SA 3.0 y licencias propias
# (ver ddnet/licenses/).

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi
source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

GAMEDIR=/$directory/ports/ddnet
CONFDIR="$GAMEDIR/conf"
USERDIR="$CONFDIR/.local/share/ddnet"
mkdir -p "$CONFDIR" "$USERDIR" "$GAMEDIR/savedata"
cd "$GAMEDIR" || exit 1
[ -f log.txt ] && mv -f log.txt log-anterior.txt
> log.txt && exec > >(tee log.txt) 2>&1
echo "=== DDNet v1.4 (H700) ==="
echo "CFW_NAME=$CFW_NAME directory=$directory DISPLAY=${DISPLAY_WIDTH}x${DISPLAY_HEIGHT}"
free -m 2>/dev/null | head -2

export HOME="$CONFDIR"
export XDG_DATA_HOME="$CONFDIR/.local/share"
export LANG="es_ES.UTF-8" LC_ALL="es_ES.UTF-8" LANGUAGE="es"
SDL_GAMECONTROLLERCONFIG="${SDL_GAMECONTROLLERCONFIG:-$sdl_controllerconfig}"
export SDL_GAMECONTROLLERCONFIG
echo "SDL_GAMECONTROLLERCONFIG=$SDL_GAMECONTROLLERCONFIG"
# Botones crudos desde el mapping de PortMaster (nombres posicionales
# SDL: b=este/A física, a=sur/B física, x=oeste/Y física, y=norte/X
# física). En la RG40XX H de hardware: A=3 B=4 Y=5 X=6 L1=7 R1=8
# Start=10 L2=13 R2=14; la v1 asumía 0/1 y por eso A no confirmaba.
map_button() {
  value=$(printf '%s' ",$SDL_GAMECONTROLLERCONFIG," | sed -n "s/.*,$1:b\([0-9][0-9]*\),.*/\1/p")
  printf '%s' "${value:-$2}"
}
BTN_A=$(map_button b 3)
BTN_B=$(map_button a 4)
BTN_Y=$(map_button x 5)
BTN_X=$(map_button y 6)
BTN_L1=$(map_button leftshoulder 7)
BTN_R1=$(map_button rightshoulder 8)
BTN_L2=$(map_button lefttrigger 13)
BTN_R2=$(map_button righttrigger 14)
BTN_START=$(map_button start 10)
# v1.4: Smok prefiere aceptar con B (sur, bajo el pulgar). Para
# que menú y juego sean coherentes, B también salta y A (este)
# queda atrás en menús. Start sigue abriendo menú/pausa.
export DDNET_BTN_CONFIRM="$BTN_B" DDNET_BTN_BACK="$BTN_A" DDNET_BTN_START="$BTN_START"
echo "botones crudos: A=$BTN_A B=$BTN_B Y=$BTN_Y X=$BTN_X L1=$BTN_L1 R1=$BTN_R1 L2=$BTN_L2 R2=$BTN_R2 Start=$BTN_START"
export LD_LIBRARY_PATH="$GAMEDIR/libs.aarch64:$LD_LIBRARY_PATH"
if [ "$CFW_NAME" = "knulli" ]; then
  export SDL_VIDEODRIVER=mali
  echo "Knulli: SDL_VIDEODRIVER=mali (GLES)"
elif [ "$CFW_NAME" = "rocknix" ]; then
  export SDL_VIDEODRIVER=kmsdrm
  echo "ROCKNIX: SDL_VIDEODRIVER=kmsdrm (GLES, sin probar)"
fi
export DDNET_DRIVER=GLES
# Dieta de memoria v1.2: en v1.1 el cliente murió con código 137
# (SIGKILL, OOM) al conectar al servidor local: cliente+servidor
# conviven en 1 GB con ~517 MB disponibles. Arenas glibc a 1 y
# devolución agresiva de memoria libre al sistema.
export MALLOC_ARENA_MAX=1 MALLOC_TRIM_THRESHOLD_=65536 MALLOC_MMAP_THRESHOLD_=65536 MALLOC_TOP_PAD_=0
# Servidor huérfano de una sesión anterior: ocuparía puerto y RAM.
pkill -9 -f DDNet-Server 2>/dev/null
sync 2>/dev/null; echo 3 > /proc/sys/vm/drop_caches 2>/dev/null

# Config sembrada solo la primera vez: español, 640x480, mando nativo
# activado, stick derecho apuntar, binds por etiqueta Nintendo.
if [ ! -f "$USERDIR/settings_ddnet.cfg" ]; then
  cat > "$USERDIR/settings_ddnet.cfg" <<CFG
cl_languagefile spanish.txt
gfx_backend GLES
gfx_gl_major 3
gfx_gl_minor 0
gfx_screen_width 640
gfx_screen_height 480
gfx_fullscreen 1
gfx_vsync 1
inp_controller_enable 1
inp_controller_x 2
inp_controller_y 3
inp_controller_absolute 1
inp_controller_sens 100
inp_controller_tolerance 10
cl_show_start_menu 1
cl_auto_demo_record 0
cl_download_skins 0
gfx_high_detail 0
br_max_requests 4
gfx_render_thread_count 1
ui_page 7
cl_skins_loaded_max 256
cl_vanilla_skins_only 1
snd_enable_music 0
cl_threadsoundloading 0
gfx_fsaa_samples 0
cl_show_start_menu_images 0
bind joy_axis0_left +left
bind joy_axis0_right +right
bind joy_hat0_left +left
bind joy_hat0_right +right
bind joystick$BTN_B +jump
bind joystick$BTN_Y +hook
bind joystick$BTN_L2 +hook
bind joystick$BTN_X +fire
bind joystick$BTN_R2 +fire
bind joystick$BTN_L1 +prevweapon
bind joystick$BTN_R1 +nextweapon
unbind mouse1
CFG
  echo "config sembrada: español, mando, 640x480, B confirma/salta"
fi

# Migración v1 -> v1.1: la v1 guardó binds con índices equivocados y
# solo sembraba la config la primera vez, así que sin esto el arreglo
# no llegaría a una instalación ya probada. Se aplica una sola vez.
if [ ! -f "$CONFDIR/.ddnet-v11-binds" ]; then
  if [ -f "$USERDIR/settings_ddnet.cfg" ]; then
    cat >> "$USERDIR/settings_ddnet.cfg" <<CFG
unbind joystick1
unbind joystick2
unbind joystick4
unbind joystick9
bind joystick$BTN_A +jump
bind joystick$BTN_Y +hook
bind joystick$BTN_L2 +hook
bind joystick$BTN_X +fire
bind joystick$BTN_R2 +fire
bind joystick$BTN_L1 +prevweapon
bind joystick$BTN_R1 +nextweapon
unbind mouse1
CFG
    echo "migración v1.1: binds de mando corregidos (A confirma/salta)"
  fi
  touch "$CONFDIR/.ddnet-v11-binds"
fi

# Migración v1.2: dieta de memoria (una sola vez). Demo automática
# y descarga de skins fuera, detalle alto fuera, peticiones del
# navegador de servidores a 10, hilos de render a 1. Servidor
# local a 16 clientes (antes 128) vía myServerconfig.cfg.
if [ ! -f "$CONFDIR/.ddnet-v12-memoria" ]; then
  if [ -f "$USERDIR/settings_ddnet.cfg" ]; then
    cat >> "$USERDIR/settings_ddnet.cfg" <<CFG
cl_auto_demo_record 0
cl_download_skins 0
gfx_high_detail 0
br_max_requests 10
gfx_render_thread_count 1
CFG
  fi
  cat > "$USERDIR/myServerconfig.cfg" <<CFG
sv_max_clients 16
sv_max_clients_per_ip 4
sv_register 0
sv_auto_demo_record 0
CFG
  echo "migración v1.2: dieta de memoria cliente+servidor local"
  touch "$CONFDIR/.ddnet-v12-memoria"
fi

# Migración v1.3: más dieta de memoria (una sola vez). La v1.2
# avanzó (conectado, inicializando) pero murió otra vez con 137 al
# cargar el mapa: cliente+servidor en 1 GB con ~523 MB disponibles.
# El binario v1.3 ya no descarga la lista online al arrancar y
# reduce las texturas >512 px a la mitad antes de subirlas a la
# Mali. Aquí: pestaña LAN por defecto al pulsar Jugar (la lista
# online solo se pide si entras en Internet), skins al mínimo,
# música de fondo fuera, sonidos sin hilo de carga y servidor
# local a 8 clientes (solo/LAN de sobra; coop intacto).
if [ ! -f "$CONFDIR/.ddnet-v13-memoria" ]; then
  if [ -f "$USERDIR/settings_ddnet.cfg" ]; then
    cat >> "$USERDIR/settings_ddnet.cfg" <<CFG
ui_page 7
cl_skins_loaded_max 256
cl_vanilla_skins_only 1
snd_enable_music 0
cl_threadsoundloading 0
gfx_fsaa_samples 0
cl_show_start_menu_images 0
br_max_requests 4
CFG
  fi
  cat > "$USERDIR/myServerconfig.cfg" <<CFG
sv_max_clients 8
sv_max_clients_per_ip 4
sv_register 0
sv_auto_demo_record 0
sv_player_demo_record 0
CFG
  echo "migración v1.3: dieta de memoria 2 (LAN por defecto, servidor 8)"
  touch "$CONFDIR/.ddnet-v13-memoria"
fi

# Migración v1.4: B confirma/salta y A atrás (una sola vez). El
# menú inicial se queda de letras como en la v1.3 que ya jugó
# Smok: no se toca cl_show_start_menu_images ni la dieta de
# memoria. El salto pasa a B porque A emite Escape en menús y, si
# A siguiera saltando, cada salto abriría el menú dentro del juego.
if [ ! -f "$CONFDIR/.ddnet-v14-controles" ]; then
  if [ -f "$USERDIR/settings_ddnet.cfg" ]; then
    cat >> "$USERDIR/settings_ddnet.cfg" <<CFG
unbind joystick$BTN_A
bind joystick$BTN_B +jump
CFG
  fi
  echo "migración v1.4: B confirma/salta, A atrás"
  touch "$CONFDIR/.ddnet-v14-controles"
fi

chmod +x "$GAMEDIR/DDNet.aarch64" "$GAMEDIR/DDNet-Server" 2>/dev/null
if [ ! -x "$GAMEDIR/DDNet.aarch64" ]; then echo "ERROR: binario no ejecutable"; exit 1; fi

# gptokeyb vacío: solo combo Select+Start como watchdog de salida.
$GPTOKEYB "DDNet.aarch64" -c "$GAMEDIR/ddnet.gptk" &
GPTO_PID=$!
sleep 2
WATCHDOG=0
kill -0 $GPTO_PID 2>/dev/null && WATCHDOG=1
echo "watchdog gptokeyb pid=$GPTO_PID armado=$WATCHDOG"

pm_platform_helper "$GAMEDIR/DDNet.aarch64" 2>/dev/null
./DDNet.aarch64 &
GAME_PID=$!
# Monitor de memoria: RSS de cliente y servidor cada 2 s en el log,
# para ver con datos dónde se va la RAM si vuelve el 137.
(
  while kill -0 $GAME_PID 2>/dev/null; do
    CRSS=$(awk '/VmRSS/{print $2}' /proc/$GAME_PID/status 2>/dev/null)
    SRV_PID=$(pgrep -f DDNet-Server 2>/dev/null | head -1)
    SRSS=0
    [ -n "$SRV_PID" ] && SRSS=$(awk '/VmRSS/{print $2}' /proc/$SRV_PID/status 2>/dev/null)
    echo "memoria: cliente $(( ${CRSS:-0} / 1024 )) MB, servidor $(( ${SRSS:-0} / 1024 )) MB"
    sleep 2
  done
) &
MONITOR_PID=$!
EXIT=0
while kill -0 $GAME_PID 2>/dev/null; do
  if [ "$WATCHDOG" = "1" ] && ! kill -0 $GPTO_PID 2>/dev/null; then
    echo "Select+Start: cerrando DDNet pid=$GAME_PID"
    kill -TERM $GAME_PID 2>/dev/null
    for i in 1 2 3; do kill -0 $GAME_PID 2>/dev/null || break; sleep 1; done
    kill -KILL $GAME_PID 2>/dev/null
    break
  fi
  sleep 1
done
wait $GAME_PID 2>/dev/null
EXIT=$?
kill $MONITOR_PID 2>/dev/null
echo "DDNet exit code: $EXIT"
free -m 2>/dev/null | head -2
pkill -9 -f DDNet-Server 2>/dev/null
kill -9 $GPTO_PID 2>/dev/null
pm_finish 2>/dev/null
exit $EXIT
