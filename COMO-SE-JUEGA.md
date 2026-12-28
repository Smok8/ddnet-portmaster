# DDNet para PortMaster — cómo se juega

Guía práctica para la v1.4 en RG40XX H/Knulli. Esto no es el anuncio: es el manual de bolsillo para entrar, moverte con el gancho, rescatar compañeros y no quedarte mirando el menú.

## 1. El objetivo

DDNet es un plataformas cooperativo. Tu personaje —el tee— tiene que atravesar el mapa y llegar a la meta, normalmente ayudando a otros jugadores por el camino. No ganas eliminando a nadie: ganas llegando, y en muchos mapas nadie llega solo.

Por el camino encontrarás:

- **Zonas de congelación**: si caes en ellas quedas congelado, sin poder moverte, hasta que un compañero te descongele.
- **Pinchos y zonas de muerte**: te devuelven al último punto seguro o al inicio, según el mapa.
- **Interruptores, puertas y teletransportes**: se activan pisando, disparando o llevando a un compañero hasta ellos.
- **Partes «solo»**: tramos que cada jugador supera por su cuenta.
- **Partes de equipo**: tramos pensados para dos o más tees, con gancho, martillo y rescates.

Caerse y repetir un tramo es el juego. Los mapas buenos se aprenden por partes: primero dónde engancharse, luego cuándo soltar.

## 2. Primeros pasos: el Tutorial

1. En el menú principal entra en **Jugar**. Se abre la pestaña **LAN** a propósito, para no descargar la lista online ni gastar memoria.
2. Crea el **servidor local**. La consola levanta su propio servidor y entras directamente en el mapa **Tutorial**.
3. Haz el Tutorial entero al menos una vez. Enseña, en orden, caminar, saltar, el doble salto, el gancho, balancearte y soltar a tiempo.
4. Cuando lo termines, no hace falta salir: desde el menú de pausa puedes **votar otro mapa** de los incluidos y seguir en el mismo servidor.

Consejo: repite el Tutorial hasta que el gancho salga sin pensar. Todo lo demás en DDNet es eso, pero más rápido y con compañía.

## 3. Moverse: salto, doble salto y gancho

### Caminar y saltar

- **Stick izquierdo o cruceta**: moverte a izquierda y derecha.
- **B**: saltar. En el aire, pulsa **B otra vez** para el **doble salto**: es tu salvavidas cuando te pasas de una plataforma.
- El doble salto se recarga al tocar suelo. No lo gastes nada más despegar: guárdalo para corregir.

### El gancho

El gancho es la herramienta principal del juego:

1. **Apunta con el stick derecho** hacia la pared, techo o compañero que quieras agarrar. El tee mira hacia donde apuntas.
2. Mantén **Y o L2** para lanzar el gancho y quedarte colgando.
3. Mientras cuelgas, muévete con el stick izquierdo para **balancearte** y ganar impulso.
4. **Suelta Y/L2** en el punto alto del balanceo para salir despedido. Soltar tarde te frena; soltar pronto te deja corto.

Detalles que cambian partidas:

- El gancho también se agarra a **otros tees**: así se rescata, se arrastra y se sube a un compañero.
- Si el gancho no llega, acércate con un salto antes de lanzarlo: el alcance es fijo.
- Engancharte a un techo y caminar balanceándote suele ser más seguro que ir saltando por el suelo de un tramo con congelación debajo.

## 4. El martillo y las armas

Cambia de arma con **L1/R1** y dispara con **X o R2**, apuntando con el stick derecho. No todas aparecen en todos los mapas; las recoge tu tee al pasar sobre ellas.

- **Martillo**: el arma de equipo. Golpea a un compañero para **descongelarlo** o para **impulsarlo** hacia arriba o hacia un lado. También sirve para «martillear» a alguien que cuelga de tu gancho y darle el empujón final.
- **Pistola**: disparo recto y rápido. En muchos mapas sirve para activar interruptores lejanos más que para pelear.
- **Escopeta**: varios perdigones que rebotan; útil para interruptores tras esquinas y para impulsos en algunos mapas.
- **Lanzagranadas**: la explosión te impulsa a ti y a quien esté cerca. Es la forma clásica de ganar altura: dispara al suelo o a una pared y sal volando con el retroceso. Ojo con congelarte en el intento.
- **Láser**: disparo instantáneo que rebota una vez; en mapas de precisión sirve para interruptores y para impulsos finos.

Regla práctica: si un tramo parece imposible, probablemente falta una de tres cosas: un compañero, un arma concreta o soltar el gancho en otro momento.

## 5. Congelado y rescate

La congelación es el corazón cooperativo de DDNet:

1. Si caes en una zona de congelación, tu tee queda **congelado e inmóvil**. No puedes salir solo.
2. Un compañero debe llegar hasta ti y **golpearte con el martillo** para descongelarte. Si estás en un sitio inaccesible, puede **engancharte y arrastrarte** hasta suelo seguro y luego descongelarte.
3. Si te congelas colgando de un precipicio, quédate quieto: moverte no ayuda y el rescate con gancho es más fácil si no te balanceas.
4. Al revés: si ves a alguien congelado, no sigas de largo. En DDNet dejar a un compañero atrás suele significar repetir el tramo.

Si juegas solo y te congelas sin nadie que te rescate, el mapa se reinicia o vuelves al punto seguro según el servidor. Por eso los mapas de equipo se disfrutan en LAN u online.

## 6. Jugar solo

1. **Jugar → pestaña LAN → crear servidor local.**
2. Entras al Tutorial. Al terminar, vota otro mapa incluido desde el menú de pausa (**Start**) y sigue sin salir del servidor.
3. Tu configuración y progreso se guardan en `ports/ddnet/conf/` y se conservan al reinstalar el paquete.

Solo se aprende el gancho y se conocen los mapas; los tramos de equipo de verdad piden compañía.

## 7. Cooperativo en LAN, paso a paso

Una consola hace de servidor y las demás se unen. Todas en la **misma Wi-Fi**.

**En la consola que crea la partida:**

1. **Jugar → LAN → crear servidor local.**
2. Entra al mapa y espera dentro: el servidor ya está anunciándose en la red local (UDP 8303, hasta 8 jugadores).

**En cada consola que se une:**

1. **Jugar → pestaña LAN.**
2. Busca el servidor en la lista y entra con **B**.
3. Aparecerás en el mismo mapa, en el mismo equipo.

Si no aparece: comprueba que todas están en la misma Wi-Fi, que la consola anfitriona ya está dentro del mapa y dale unos segundos a la lista para refrescar. El cooperativo LAN va completo, sin recortar.

## 8. Online, paso a paso

1. Conéctate a una Wi-Fi.
2. **Jugar → pestaña Internet.** La lista de servidores de la comunidad se descarga en ese momento —no al arrancar, para cuidar la memoria—.
3. Elige un servidor y entra con **B**. Fíjate en el mapa y en cuánta gente hay: para empezar, servidores con mapa **Tutorial** o mapas marcados como fáciles/novatos.
4. Al entrar, saluda y sigue al grupo: en online se aprende mirando dónde se enganchan los demás.

Honesto: la lista de servidores se descarga en la RG40XX H, pero la partida online aún no está probada en consola. Hay gente con años de práctica; caerse mucho al principio es normal y nadie nace sabiendo soltar el gancho.

## 9. Votar mapas

En tu servidor local —y en muchos servidores online— los mapas se cambian **votando**:

1. Pulsa **Start** para abrir el menú de pausa.
2. Entra en la opción de **votar / cambiar mapa**.
3. Elige el mapa de la lista y confirma con **B**. En local, tu voto manda; en online, hace falta que vote suficiente gente.
4. El servidor carga el mapa nuevo y todos aparecéis en la salida.

Así pasas del Tutorial a los demás mapas incluidos sin cerrar el juego ni crear otro servidor.

## 10. Controles en la RG40XX H

Rótulos físicos de la consola, tal como están impresos:

| Botón | En partida | En menús |
|---|---|---|
| Stick izquierdo / cruceta | Moverse | Cruceta: mover el foco |
| Stick derecho | Apuntar gancho y armas | Cursor libre |
| **B** | Saltar (otra vez en el aire: doble salto) | Confirmar |
| **A** | — | Atrás |
| **Y** o **L2** | Gancho (mantener para colgar) | — |
| **X** o **R2** | Disparar / martillo | — |
| **L1 / R1** | Arma anterior / siguiente | — |
| **Start** | Menú de pausa y votación | — |
| **Select+Start** | Salir del juego | Salir |

Los menús nacieron para ratón: la cruceta mueve el foco entre botones, **B** acepta, **A** vuelve y el stick derecho mueve el cursor libre cuando hace falta. El menú inicial va de letras, sin dibujos: es una dieta de memoria para que cliente y servidor convivan en 1 GB.

## 11. Consejos de veterano de sofá

- **Suelta el gancho en el punto alto.** Casi todos los fallos de principiante son soltar tarde.
- **Guarda el doble salto** para corregir, no para empezar el salto.
- **Mira antes de saltar**: en tramos nuevos, para un segundo y busca dónde te vas a enganchar.
- **El martillo es un abrazo**: descongela, impulsa y ayuda. Úsalo mucho.
- **Si un compañero cuelga de tu gancho**, no corras: arrastra despacio y suelta sobre suelo seguro.
- **En online, sigue a alguien** de tu nivel y copia sus enganches. Es la escuela más rápida.
- **Mapas fáciles primero.** DDNet tiene mapas de una dificultad absurda; no empieces por ahí o pensarás que el juego es imposible.

## 12. Problemas frecuentes

- **No veo el servidor LAN**: misma Wi-Fi en todas las consolas, anfitrión ya dentro del mapa y unos segundos de espera en la pestaña LAN.
- **La lista online tarda o no carga**: se descarga al abrir la pestaña Internet; con Wi-Fi floja puede tardar. Vuelve a entrar en la pestaña para reintentarlo.
- **Me congelo y no salgo**: sin compañero no hay rescate; en solo, el mapa se reinicia. En equipo, espera quieto a que te enganchen o te martilleen.
- **El cursor de menús no llega**: usa la cruceta para el foco y **B** para aceptar; el stick derecho es el cursor libre.
- **Algo se cierra o falla**: pasa `ports/ddnet/log.txt` entero, sin relanzar el juego, diciendo consola y firmware. Con eso se depura.

## 13. Instalación, por si llegas aquí primero

Copia `ddnet-v1.4.zip` en `ports/autoinstall` de la SD, abre PortMaster y se instala solo. No hay datos que copiar: juego y servidor van dentro del zip. Confirmado en RG40XX H con Knulli; ROCKNIX sin probar.

Proyecto base: https://github.com/ddnet/ddnet · Código zlib; datos CC-BY-SA 3.0 y licencias de cada autor en el paquete.
