🪝 DDNet (DDraceNetwork) v1.4 para PortMaster

¡El plataformas cooperativo del gancho, nativo en tu RG! 🧡🪝

Si Teeworlds es el duelo de disparos, DDNet es su primo cooperativo: aquí no se trata de matar a nadie, sino de llegar juntos a la meta. Te enganchas a paredes y techos, te balanceas, te impulsas con el martillo y rescatas al compañero congelado o colgando de un precipicio. Mapas de precisión de la comunidad, de los que se aprenden a base de caerse: divertido y difícil, como debe ser. 😅

Gratis, de código abierto y en español, sin datos que copiar: juego y servidor van dentro del zip.

✨ Lo que trae
- 🧑 Solo: servidor local en la propia consola y mapa Tutorial para aprender el gancho; desde ahí votas otros mapas incluidos
- 👥 Cooperativo LAN: una consola crea el servidor y las demás lo buscan en la pestaña LAN, misma Wi-Fi, sin recortar
- 🌐 Online: servidores de la comunidad en la pestaña Internet, con Wi-Fi
- 🎮 Menús para mando: cruceta mueve el foco, B acepta y A vuelve, sin cursor de ratón a 640×480
- 🖥️ Imagen entera, sonido y salida limpia con Select+Start

🎮 Controles
- Stick izquierdo o cruceta: moverte
- Stick derecho: apuntar el gancho; en menús, cursor libre
- B: saltar y confirmar · A: atrás en menús
- Y o L2: gancho · X o R2: disparar
- L1 / R1: arma anterior y siguiente
- Start: menú/pausa · Select+Start: salir

🧑 Solo y LAN
Menú principal → Jugar → crear servidor local: entras al Tutorial y luego puedes votar mapas incluidos. Para cooperar, las demás consolas buscan ese servidor en la pestaña LAN; admite hasta 8 jugadores por UDP 8303.

🌐 Online
Con Wi-Fi, pestaña Internet: se descarga la lista de servidores y puedes unirte. Son mapas de equipo y hay gente con años de práctica, así que al principio se cae uno mucho. Es parte del juego. 😄

📦 Instalación
Copia `ddnet-v1.4.zip` en `ports/autoinstall` de la SD, abre PortMaster y se instala solo. Sin BYOF. Configuración y partidas en `ports/ddnet/conf/`.

⚠️ Honesto, como siempre
Confirmado en RG40XX H con Knulli: B acepta y salta, A atrás y cruceta mueve el foco. La partida online aún no se ha probado en consola —la lista de servidores se descarga— y ROCKNIX sin probar. El menú inicial va de letras, sin dibujos: dieta de memoria para que cliente y servidor convivan en 1 GB.

🔧 Técnica en corto
Cliente y servidor nativos aarch64 desde DDNet 20.4, OpenGL ES 3 sobre Mali y SDL2 del firmware; sin Vulkan ni actualizaciones automáticas. La lista online solo se descarga al abrir Internet y las texturas grandes se reducen antes de subirlas a la gráfica.

🔗 Proyecto base: https://github.com/ddnet/ddnet · Código zlib; datos CC-BY-SA 3.0 y licencias de cada autor en el paquete.

Si algo falla, pasa `ports/ddnet/log.txt` entero, con consola y firmware. ¡A engancharse, que la meta no se alcanza solo! 🪝🧡
