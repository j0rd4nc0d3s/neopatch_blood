# Changelog / Registro de cambios

All notable changes to this project are documented here. Each version has an English and a Spanish section.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/). The version is always the one that the patched game shows on the screen (1.1.0 is shown as `1.1`), so the first release is 1.1.0.

Todos los cambios importantes de este proyecto se documentan aquí. Cada versión tiene una sección en inglés y otra en español.
El formato sigue [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y el proyecto usa [Versionado Semántico](https://semver.org/lang/es/). La versión es siempre la que el juego parcheado muestra en pantalla (1.1.0 se ve como `1.1`), así que la primera release es la 1.1.0.

## [1.1.0] - 2027-01-01

### English

#### Added

- `PATCH3D.EXE`, a 16-bit DOS program for MS-DOS and Windows 95, 98 and ME. It creates `VOODOO.EXE` and `VOODOO.BAT` from your own `3DFX.EXE`, which is only read. It asks before creating anything.
- `patch3d.py`, the same patcher in Python for 64-bit Windows, Linux and macOS. Both give exactly the same file.
- The patched game chooses the resolution for the card instead of always using 512x384: 1024x768 (Voodoo 2 SLI, Banshee, Voodoo 3 and later) or 800x600 (Voodoo 1, Voodoo Rush and a single Voodoo 2). If a mode cannot be opened, it tries the next lower one, down to 640x480.
- The Video Mode menu lists the resolutions of the 3dfx card, and "Automatic (maximum)".
- `VOODOO.BAT`, created by the patchers, starts the game with its settings. It can show benchmark data on the screen (off by default) and change the brightness.

#### Fixed

- Gamma: the picture was washed out and the selected menu option did not seem to blink.
- The game ran out of memory when going back to a higher resolution.
- Voodoo Rush: the game refused to start with "Only Voodoo Graphics is supported".

#### Changed

- The ALPHA notice at start-up shows who made the patch and where to report problems.

#### Known limitations

- On real hardware only Voodoo 2 SLI has been tested. All the other cards, also a single Voodoo 2, were only tested in a simulation.
- The normal version of the game (`BLOOD.EXE`) is not supported.

### Español

#### Añadido

- `PATCH3D.EXE`, un programa DOS de 16 bits para MS-DOS y Windows 95, 98 y ME. Crea `VOODOO.EXE` y `VOODOO.BAT` a partir de tu propio `3DFX.EXE`, que solo se lee. Pregunta antes de crear nada.
- `patch3d.py`, el mismo parcheador en Python para Windows de 64 bits, Linux y macOS. Los dos dan exactamente el mismo fichero.
- El juego parcheado elige la resolución según la tarjeta en lugar de usar siempre 512x384: 1024x768 (Voodoo 2 SLI, Banshee, Voodoo 3 y posteriores) u 800x600 (Voodoo 1, Voodoo Rush y una sola Voodoo 2). Si no puede abrir un modo, prueba el siguiente más bajo, hasta 640x480.
- El menú Video Mode muestra las resoluciones de la tarjeta 3dfx y "Automatic (maximum)".
- `VOODOO.BAT`, creado por los parcheadores, arranca el juego con sus ajustes. Puede mostrar datos de rendimiento en pantalla (desactivados por defecto) y cambiar el brillo.

#### Corregido

- Gamma: la imagen salía quemada y no se veía parpadear la opción elegida del menú.
- El juego se quedaba sin memoria al volver a una resolución más alta.
- Voodoo Rush: el juego no quería arrancar y decía "Only Voodoo Graphics is supported".

#### Cambiado

- El aviso ALPHA del arranque muestra quién ha hecho el parche y dónde informar de problemas.

#### Limitaciones conocidas

- En hardware real solo se ha probado Voodoo 2 SLI. El resto de tarjetas, incluida una sola Voodoo 2, solo se ha probado en una simulación.
- La versión normal del juego (`BLOOD.EXE`) no está soportada.
