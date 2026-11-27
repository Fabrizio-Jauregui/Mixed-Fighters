# Mixed Fighters

Juego local para dos personas, desarrollado en Processing. El sketch usa un motor físico propio y el mapa Rooftops.

## Abrir y ejecutar

1. Abre `Mixed_Fighters_Sin_Box2D` en Processing 4.
2. Ejecuta `Mixed_Fighters_Sin_Box2D.pde` con **Run**.

El archivo principal y la carpeta del sketch tienen el mismo nombre. Los recursos gráficos están dentro de `Mixed_Fighters_Sin_Box2D/data`.

## Recorrido recomendado para aprender el código

Sigue el flujo del programa desde el punto de entrada y luego elige una mecánica:

1. `Mixed_Fighters_Sin_Box2D.pde`: prepara recursos y objetos en `setup()`; coordina cada cuadro desde `draw()`.
2. `Mixed_Fighters_Sin_Box2D.pde`: revisa las variables compartidas al inicio del archivo, antes de `setup()`.
3. `B_EstadosJuego.pde`: coordina menú, partida y resultado. Aquí se ve el orden de actualización de cada cuadro.
4. `C_Controles.pde`: convierte pulsaciones y liberaciones en acciones y estados de teclado.
5. `D_Jugador.pde`: estado y reglas del personaje, incluyendo movimiento, combate, armas y vida.
6. `D_DibujoJugador.pde`: carga y dibujo de sprites, animaciones y reflejo horizontal.
7. `F_MotorFisico.pde`, `E_Plataforma.pde` y `G_CrearPlataformas.pde`: movimiento, colisiones y geometrías del escenario.
8. `L_Combate.pde`: parámetros y resolución de golpes cuerpo a cuerpo.
9. `M_Inventario.pde`, `J_Armas.pde`, `N_Proyectiles.pde`, `P_HachaArrojada.pde`, `Q_Granada.pde` y `K_Hud.pde`: armas, proyectiles, explosiones e indicadores.
10. `K_EscaleraMarinera.pde` y `H_Portales.pde`: zonas de escalada y teletransporte.
11. `O_Historial.pde`: consulta y guarda resultados en MariaDB local.

Para entender una acción, síguela por todas las pestañas. Por ejemplo, un disparo empieza en `C_Controles.pde`, pasa por `Jugador.disparar()` y continúa en `N_Proyectiles.pde`; la pose del personaje se dibuja desde `D_DibujoJugador.pde`. El hacha arrojada también parte de `C_Controles.pde`, pasa por `Jugador.lanzarHacha()` y se actualiza en `P_HachaArrojada.pde`.

## Pestañas y responsabilidades

| Archivo | Responsabilidad |
| --- | --- |
| `Mixed_Fighters_Sin_Box2D.pde` | Punto de entrada y configuración inicial. |
| `B_EstadosJuego.pde` | Menú, actualización de partida y resultado. |
| `C_Controles.pde` | Entrada del teclado y solicitud de acciones. |
| `D_Jugador.pde` | Estado, movimiento y reglas de cada jugador. |
| `D_DibujoJugador.pde` | Carga y representa los sprites y sus animaciones. |
| `E_Plataforma.pde` | Datos y dibujo de una plataforma. |
| `F_MotorFisico.pde` | Gravedad, movimiento, escalada y colisiones. |
| `G_CrearPlataformas.pde` | Geometrías sólidas del mapa. |
| `H_Portales.pde` | Teletransportes entre accesos. |
| `J_Armas.pde` | Puntos de aparición, ciclos y recogida de armas. |
| `K_EscaleraMarinera.pde` | Zona de interacción de la escalera central. |
| `K_Hud.pde` | Dibujo de vida, armas, munición y recarga de granada. |
| `L_Combate.pde` | Parámetros y resolución de golpes. |
| `M_Inventario.pde` | Identificadores de armas y parámetros de munición, proyectiles y granada. |
| `N_Proyectiles.pde` | Movimiento, colisión y eliminación de balas. |
| `P_HachaArrojada.pde` | Vuelo, giro, colisiones y eliminación del hacha arrojada. |
| `Q_Granada.pde` | Trayectoria parabólica, impacto, daño de área y destello de la granada. |
| `O_Historial.pde` | Persistencia local de resultados mediante JDBC. |

Processing combina las pestañas `.pde` del sketch al compilar. Las funciones pueden comunicarse entre pestañas porque forman parte del mismo programa.

## Controles actuales

- Jugador 1: `A`/`D` mueve, `W` salta, `S` agacha, `1` golpea, `2` dispara, `3` arroja el hacha equipada y `4` lanza una granada.
- Jugador 2: flechas izquierda/derecha mueven, arriba salta, abajo agacha, `N` golpea, `M` dispara, `,` arroja el hacha equipada y `.` lanza una granada.
- `C` abre la pantalla de controles; `Enter` vuelve al menú inicial desde esa pantalla.
- En la escalera central, arriba y abajo permiten subir y bajar.
- `Enter` comienza desde el menú y vuelve al menú desde el resultado.
- `P` muestra u oculta las plataformas de depuración; `H` muestra u oculta las hitboxes.

El fusil dispara una bala por pulsación, igual que la pistola, y tiene más munición por cargador. La vida no se regenera. El HUD muestra la vida, las armas equipadas y la munición restante.

El hacha arrojada se pierde hasta recoger otra, viaja horizontalmente, gira durante el vuelo y hace 20 puntos de daño al impactar con cualquier jugador. Desaparece al chocar con una plataforma o salir de pantalla. No se puede lanzar durante la escalada ni mientras el jugador está golpeando.

Cada jugador empieza con una granada y puede volver a lanzarla 15 segundos después de usarla. La granada sigue un arco, explota al impactar con una plataforma o un jugador, y hace 20 puntos de daño dentro de un radio de dos alturas de jugador, también al lanzador. Si sale de pantalla sin impactar, desaparece sin explotar. El HUD muestra los segundos restantes de recarga en la tercera casilla.

## Recursos

- `Mixed_Fighters_Sin_Box2D/data/mapas/`: mapa y pantalla de carga.
- `Mixed_Fighters_Sin_Box2D/data/sprites/`: sprites de personajes.
- `Mixed_Fighters_Sin_Box2D/data/armas/`: imágenes de armas recogibles e iconos.
- `Mixed_Fighters_Sin_Box2D/data/hud/`: bases gráficas del HUD.

## Historial local con XAMPP

El sketch se conecta directamente a MariaDB mediante JDBC; Apache y PHP no son necesarios. Enciende **MySQL** en XAMPP antes de ejecutar el juego. La primera ejecución crea la base `mixed_fighters` y la tabla `peleas`. La conexión local se configura en `Mixed_Fighters_Sin_Box2D/O_Historial.pde`; consulta [INICIO_XAMPP.md](INICIO_XAMPP.md).
