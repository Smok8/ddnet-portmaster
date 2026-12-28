# 🪝 DDNet (DDraceNetwork) v1.4 para PortMaster

| Portada | Captura in-game |
|---|---|
| [![Portada](screenshots/cover.png)](screenshots/cover.png) | [![DDNet en partida](screenshots/gameplay.jpg)](screenshots/gameplay.jpg) |

<sub>Captura in-game de DDNet, vía [IGDB](https://www.igdb.com/games/ddracenetwork/presskit).</sub>


Plataformas cooperativo con gancho, gratuito y de código abierto, en
español. Se puede jugar solo en el tutorial y en mapas locales con el
servidor incluido, cooperar en red local (LAN) con amigos y entrar a
servidores online si la consola tiene Wi-Fi.

**Estado: v1.4 confirmada en hardware el 2026-12-28 en RG40XX H/Knulli:
funciona bien, con B para aceptar y saltar, A atrás y cruceta para
mover el foco en los menús. Se puede publicar. La partida online no
se ha probado todavía, aunque la lista de servidores se descarga y
parece que funciona; ROCKNIX sigue sin probar.**

## Descarga e instalación

- 📦 [Descarga directa de `ddnet-v1.4.zip`](https://github.com/Smok8/ddnet-portmaster/releases/download/v1.4/ddnet-v1.4.zip) (32376741 bytes, 32,4 MB), también en la [release v1.4](https://github.com/Smok8/ddnet-portmaster/releases/tag/v1.4).
- MD5 `9073d085b1464c3dd14707317455a2da` · SHA-256 `60238e8b3b20ac1df997d112e80db5a8246c99e73f8c9497dc5807c75ac73310`
- La completa `ddnet-v1.4.zip` va a **autoinstall**.
- No hace falta copiar datos: el juego y sus datos libres van dentro.
- Tu configuración y partidas se guardan en `ports/ddnet/conf/` y se
  conservan al reinstalar. La migración v1.4 corrige el salto una
  sola vez sin borrar ajustes.

## Cómo jugar solo y en cooperativo

- **Solo:** menú principal → Jugar (abre la pestaña LAN para no cargar
  la lista online en memoria) → crear servidor local → se crea tu
  servidor en la propia consola y entras al mapa Tutorial. Desde ahí
  puedes votar mapas incluidos.
- **Cooperativo LAN:** una consola arranca el servidor local y las
  demás lo buscan en la pestaña LAN del navegador de servidores, en la
  misma red Wi-Fi. El servidor escucha en el puerto UDP 8303.
- **Online:** sí, en la pestaña **Internet** del navegador de
  servidores, con Wi-Fi. La lista online no se descarga al arrancar
  para no gastar memoria jugando en local; se pide al entrar en esa
  pestaña, y desde ahí puedes unirte a servidores de la comunidad.

## Controles (etiquetas Nintendo)

- Stick izquierdo o cruceta: moverse.
- Stick derecho: apuntar el gancho y mover el cursor en menús.
- Cruceta: mover el foco entre botones en los menús.
- B: saltar; en menús, confirmar (clic).
- A: atrás en menús.
- X o R2: disparar. Y o L2: gancho.
- L1/R1: arma anterior/siguiente.
- Start: menú/pausa. Select+Start: salir.

## Técnica

Cliente y servidor nativos aarch64 compilados desde
https://github.com/ddnet/ddnet con backend OpenGL ES 3 sobre Mali,
SDL2 del firmware, español de serie y mando nativo. Sin Vulkan, sin
grabación de vídeo y sin actualizaciones automáticas. La v1.4 recompila el cliente solo para el foco con cruceta;
servidor y dieta de memoria de la v1.3 quedan como estaban.

## Limitaciones honestas

- v1.4 probada en RG40XX H/Knulli el 2026-12-28:
  funciona bien, incluidos los controles nuevos.
- Partida online sin probar en consola: la lista de servidores se
  descarga y parece que funciona, pero entrar a jugar online queda
  por confirmar.
- ROCKNIX sin probar. Cooperativo LAN incluido y sin recortar.
- Los menús nacieron para ratón: la cruceta mueve el foco entre
  botones, B acepta y A vuelve; el stick derecho sigue moviendo el
  cursor libre. El menú inicial va de letras, sin dibujos, como en
  la v1.3.
- El mapeo se resuelve desde SDL_GAMECONTROLLERCONFIG de PortMaster
  (A física=este, B física=sur); el `log.txt` registra índices.
- Si algo falla, pasa `ports/ddnet/log.txt` entero sin relanzar.

## Documentación

- [Cómo se hizo](COMO-SE-HIZO.md)
- [Cómo se juega](COMO-SE-JUEGA.md)
- [Compilación](BUILD.md)
- Proyecto base: https://github.com/ddnet/ddnet
