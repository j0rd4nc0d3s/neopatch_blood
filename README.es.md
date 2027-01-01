# Blood (1997) - 3dfx a 1024x768

**Hace que la versión 3dfx de Blood funcione a 1024x768 u 800x600 en lugar de 512x384, en un PC retro real.**

Esta herramienta trabaja sobre **tu propia copia del juego**. Nunca cambia tu fichero original: crea dos nuevos, `VOODOO.EXE` y `VOODOO.BAT`, a su lado.

[Read in English](README.md)

---

## Nota legal

- **No se incluye ni se distribuye ningún fichero del juego.** Necesitas tu propia copia.
- Es un proyecto aficionado no oficial, sin relación con los dueños del juego. "Blood" pertenece a sus propietarios. La licencia MIT de este repositorio cubre solo los ficheros que contiene; no da ningún derecho sobre el juego.
- No se cambia ninguna comprobación de disco ni protección. El fichero nuevo pide lo mismo que pida el original.

## ¿Qué hace?

El juego elige la resolución por sí mismo al arrancar, según tu tarjeta:

| Tarjeta 3dfx | Resolución | Probado en |
|---|---|---|
| Voodoo 2 SLI (dos tarjetas) | 1024x768 | **Hardware real** |
| Una Voodoo 2 | 800x600 | Solo simulación |
| Banshee, Voodoo 3, 4 y 5 | 1024x768 | Solo simulación |
| Voodoo 1, Voodoo Rush | 800x600 | Solo simulación |

Si la tarjeta no puede abrir esa resolución, el juego prueba la siguiente más baja, hasta 640x480. El original usa siempre 512x384.

- **Menú Video Mode:** muestra las resoluciones de tu tarjeta 3dfx y "Automatic (maximum)" (automático, la máxima). Lo que elijas vale hasta que salgas del juego.
- **Colores:** la imagen original salía demasiado clara y quemada. Está corregida, y puedes [ajustarla](#datos-de-rendimiento-y-brillo).
- **Cambio de resolución:** el original se quedaba sin memoria al volver a una más alta. Está arreglado.
- **Voodoo Rush:** el original no quería arrancar con esta tarjeta. Se ha quitado esa comprobación de la tarjeta.
- **Textos:** el aviso ALPHA del arranque muestra ahora quién ha hecho el parche. La línea de copyright de Monolith se mantiene.

## Qué necesitas

- Un PC con una tarjeta 3dfx y MS-DOS, Windows 95, 98 o ME.
- **Tu propia copia de Blood**, con su fichero `3DFX.EXE` (la versión 3dfx del juego, una alpha; 1.557.975 bytes). Solo vale esa versión exacta.
- **Un `glide2x.ovl` que funcione con tu tarjeta.** Si `3DFX.EXE` ya funciona en tu PC, lo tienes.
- Unos 2 MB libres en el disco.

La **versión normal del juego (`BLOOD.EXE`) no está soportada**.

## Paso a paso (sin conocimientos técnicos)

1. **Descarga el zip** de la [página de Releases](../../releases/latest): `neopatch_blood-vX.Y.Z.zip`. Descomprímelo.
2. **Copia `PATCH3D.EXE` a la carpeta del juego**, donde está `3DFX.EXE`.
3. **Ejecuta `PATCH3D.EXE`** (doble clic, o escribe `PATCH3D` en una ventana de MS-DOS). Comprueba tu fichero, te dice qué va a crear y pregunta *"Do you want to continue?"* (¿quieres continuar?). Pulsa `Y` y Enter para seguir. Con cualquier otra respuesta no cambia nada. En un PC lento puede tardar un poco: los puntos indican que está trabajando. Sus mensajes están en inglés; más abajo se explican.
4. Cuando diga **"Done: VOODOO.EXE was created"** (hecho), pulsa Enter. Hay dos ficheros nuevos: `VOODOO.EXE`, el juego parcheado, y `VOODOO.BAT`, para arrancarlo con [datos de rendimiento u otro brillo](#datos-de-rendimiento-y-brillo).
5. **Arranca el juego con `VOODOO.EXE`** en lugar de `3DFX.EXE`. Si usas un acceso directo o un fichero `.BAT`, haz una copia y cambia el nombre ahí.

Si `3DFX.EXE` está en otra carpeta, indica su ruta: `PATCH3D C:\JUEGOS\BLOOD\3DFX.EXE`.

### En un PC moderno (Windows de 64 bits, Linux, macOS)

`PATCH3D.EXE` no funciona en Windows de 64 bits. Usa la versión en Python, que crea exactamente el mismo fichero:

1. Instala [Python 3](https://www.python.org/downloads/).
2. Pon `patch3d.py` y `blood3dfx.txt` en la misma carpeta que `3DFX.EXE`.
3. Abre una terminal en esa carpeta y escribe `python patch3d.py`.
4. Copia los nuevos `VOODOO.EXE` y `VOODOO.BAT` a la carpeta del juego de tu PC retro.

## Deshacer

Borra `VOODOO.EXE` y `VOODOO.BAT`. No se ha cambiado nada más.

**No borres nunca `3DFX.EXE`: es el fichero original del juego.**

## Datos de rendimiento y brillo

`PATCH3D.EXE` crea también `VOODOO.BAT`. Arranca el mismo juego, con los ajustes que lleva dentro. Para cambiarlos, ábrelo con el Bloc de notas (botón derecho, Editar):

- `set BENCH=0`: **datos de rendimiento en pantalla.** Están desactivados. Cámbialo por `set BENCH=1` para ver los fotogramas por segundo, los triángulos, la resolución y la versión. La versión es siempre la de la release: la 1.1.0 se ve como `3DFX VERSION 1.1`. Vuelve a poner `0` para ocultarlos.
- `set BUILD_GAMMA=1.3`: **brillo.** Un número más bajo da una imagen más clara.

Arráncalo con doble clic, o escribe `VOODOO.BAT` con su terminación: si escribes solo `VOODOO`, DOS ejecuta `VOODOO.EXE`, sin estos ajustes. Si vuelves a ejecutar `PATCH3D.EXE`, tu `VOODOO.BAT` se conserva; para tener uno nuevo, bórralo antes.

`VOODOO.BAT` solo usa ajustes que lee el propio juego. También puedes escribirlos en una ventana de MS-DOS antes de arrancar `VOODOO.EXE`:

| Ajuste | Qué hace |
|---|---|
| `SET BUILD_FPS=1` | Muestra los fotogramas por segundo |
| `SET BUILD_TRICOUNT=1` | Muestra los triángulos y la resolución |
| `SET BUILD_VERSION=1` | Muestra la versión |
| `SET BUILD_GAMMA=1.3` | Brillo |
| `SET BUILD_640X480=1` | Sin elección automática: el juego usa la resolución de su fichero INI |

## Problemas comunes

| Lo que ves | Qué significa / qué hacer |
|---|---|
| *"File not found"* (fichero no encontrado) | `PATCH3D.EXE` no está en la carpeta de `3DFX.EXE`. Cópialo ahí o indica la ruta. |
| *"This is not the supported version of 3DFX.EXE"* (no es la versión soportada) | Tu fichero es otra versión o ya estaba modificado. Solo vale la versión de [Detalles técnicos](#detalles-técnicos). No se ha cambiado nada. |
| *"REPLACES the one that already exists"* (reemplaza el que ya existe) | Ya hay un `VOODOO.EXE`. Pulsa `Y` para reemplazarlo, o solo Enter para dejarlo todo como está. |
| *"Not enough free disk space"* (no hay espacio) | Libera unos 2 MB en ese disco y prueba otra vez. |
| *"Cannot create a file in that folder"* (no se puede crear un fichero ahí) | La carpeta es de solo lectura (por ejemplo, el CD). Copia el juego al disco duro. |
| *"Cannot replace the old VOODOO.EXE"* (no se puede reemplazar) | Cierra el juego o quita el atributo de solo lectura del fichero. |
| Windows dice que el programa no es compatible con 64 bits | Estás en un Windows de 64 bits: usa `patch3d.py`. |
| No se ven los datos de rendimiento, o DOS dice *"Out of environment space"* (sin espacio de entorno) | Puede que DOS no tenga sitio para guardar los ajustes. Arranca el juego con `VOODOO.BAT`, que pide más sitio. En el PC del autor los datos no se veían con un `.BAT` más simple, y con `VOODOO.BAT` sí se ven. |
| El juego no arranca, y `3DFX.EXE` tampoco | No es el parche. Revisa `glide2x.ovl` y los drivers de la tarjeta. Mira también el apartado siguiente. |

### Si el juego se cierra sin arrancar, recién encendido el PC

En el PC del autor, después de cada arranque, hay que abrir una vez la página de la Voodoo 2 en las propiedades de pantalla de Windows. Hasta entonces, los juegos de DOS que usan Glide no arrancan. También pasa con Carmageddon, otro juego, así que no es cosa de este parche. **Es solo una observación: la causa no se conoce**, y puede que en tu PC no pase.

## Probado en

- **Hardware real:** Voodoo 2 SLI con Glide 2.56, a 1024x768 y unos 80 fotogramas por segundo de media. También los cambios a 640x480 y 800x600 y la vuelta a 1024x768, el brillo y el menú. Se hizo con una versión de pruebas que solo se diferencia de `VOODOO.EXE` en tres instrucciones, que dejan los datos de rendimiento siempre en pantalla. Después se ejecutó `VOODOO.EXE` en el mismo PC y se cambió varias veces de resolución sin problemas.
- **Solo simulación:** todas las demás tarjetas, **incluida una sola Voodoo 2**, y los casos en que no se puede abrir una resolución. Es decir, se ejecutaron partes del juego con una tarjeta simulada; no se jugó.
- **Los parcheadores:** `patch3d.py` se ha probado en Linux con el fichero real del juego. `PATCH3D.EXE` y `VOODOO.BAT`, también con los datos de rendimiento activados, se han probado en el PC retro del autor.

El PC retro del autor:

- Windows 98 SE (4.10.2222 A)
- CPU: Intel Pentium 4 3.0E (socket 478)
- RAM: 1 GB DDR 400 Kingston
- Tarjeta 2D/AGP: NVIDIA GeForce 6600 GT, 128 MB
- 3dfx: dos Creative 3D Blaster Voodoo 2 de 12 MB en SLI
- Sonido: Sound Blaster Live! CT4830

Si pruebas otra tarjeta, abre un issue y cuéntanos cómo ha ido: tarjeta, versión de Windows y resolución.

## Comprueba tu descarga

Cada release tiene un fichero `SHA256SUMS` y una atestación de procedencia de la compilación:

```
sha256sum -c SHA256SUMS
gh attestation verify neopatch_blood-vX.Y.Z.zip --repo j0rd4nc0d3s/neopatch_blood
```

En PowerShell de Windows: `Get-FileHash .\neopatch_blood-vX.Y.Z.zip` y compáralo con `SHA256SUMS`.

## Detalles técnicos

| | Tamaño | SHA-256 |
|---|---|---|
| `3DFX.EXE` soportado | 1.557.975 bytes | `fea4f6ec2f2c9c98e6abaabfff8aa5258ca8129bf0b252897da757eef400745e` |
| `VOODOO.EXE` creado | 1.557.975 bytes | `65441e05eee54489fe19c71eea6b91f8c94412dda0080bd932b832d0e7d4c952` |

- El original se abre en modo solo lectura. El fichero nuevo se escribe con un nombre temporal (`3DFXTMP0.TMP`), se comprueba su SHA-256 y solo entonces se renombra a `VOODOO.EXE`. Si algo falla, se borra el temporal y no queda ningún fichero nuevo.
- Código de salida: 0 = hecho, 1 = error, 2 = cancelado.
- Todo el parche está en [`patch/blood3dfx.txt`](patch/blood3dfx.txt), un fichero de texto con tres tipos de operación: mover un bloque, sumar un número a una tabla y escribir bytes nuevos. También lleva el texto de `VOODOO.BAT`. No contiene datos del juego. El código que añade está explicado en [`src/newcode.s`](src/newcode.s).

### Para desarrolladores

```
patch/blood3dfx.txt      el parche: la única definición, para los dos parcheadores
src/patch3d.c, sha256.*  PATCH3D.EXE
src/newcode.s            fuente comentada del código que se añade al juego
python/patch3d.py        el parcheador en Python
tools/gen_header.py      convierte la definición en la tabla en C de PATCH3D.EXE
tests/                   las pruebas, con un fichero inventado en lugar del juego
scripts/                 descarga del compilador, pruebas, release y ajustes del repositorio
```

- **Compilar:** `scripts/get-watcom.sh` (descarga Open Watcom 1.9 y comprueba su SHA-256) y después `./build.sh`, en Linux.
- **Probar:** `scripts/test-host.sh` (gcc, binutils y Python) y `scripts/test-dos.sh` (Open Watcom y DOSBox).
- **Probar con el fichero real del juego:** `scripts/verify-local.sh /ruta/a/3DFX.EXE`. Nunca se ejecuta en la CI.
- **Versión:** es la que muestra el juego. Para cambiarla, cambia el texto de la versión en `patch/blood3dfx.txt`, el SHA-256 del resultado y `CHANGELOG.md`; una prueba comprueba que coinciden.
- **Release:** pon la fecha en la sección de la versión en `CHANGELOG.md`, fusiona en `main` y sube una etiqueta como `v1.1.0`.
- **Pull requests:** mira [.github/PULL_REQUEST_TEMPLATE.md](.github/PULL_REQUEST_TEMPLATE.md). No subas nunca ficheros del juego.

## Licencia

[MIT](LICENSE). Cubre solo los ficheros de este repositorio, no el juego. Úsalo bajo tu responsabilidad.
