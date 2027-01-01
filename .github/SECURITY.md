# Security policy

The patchers in this repository run on your own PC: they read `3DFX.EXE` and create `VOODOO.EXE` and `VOODOO.BAT` next to it. Please report anything that could harm a user, for example a case where the original file is changed, a file written outside that folder, or a problem in the build or release workflows (for example a way to publish a tampered zip).

**How to report:** use the **Report a vulnerability** button on the *Security* tab of this repository (private report). Please do not open a public issue for security problems.

**Verifying a download:** every release has a `SHA256SUMS` file and a signed build-provenance attestation. Check them with `sha256sum -c SHA256SUMS` and `gh attestation verify <zip> --repo j0rd4nc0d3s/neopatch_blood`.

Only the latest release and the latest version on `main` are supported.

---

# Política de seguridad

Los parcheadores de este repositorio se ejecutan en tu propio PC: leen `3DFX.EXE` y crean `VOODOO.EXE` y `VOODOO.BAT` a su lado. Informa de cualquier cosa que pueda perjudicar a un usuario, por ejemplo un caso en el que cambie el fichero original, un fichero escrito fuera de esa carpeta, o un problema en los workflows de compilación o publicación (por ejemplo, una forma de publicar un zip manipulado).

**Cómo informar:** usa el botón **Report a vulnerability** de la pestaña *Security* de este repositorio (informe privado). Por favor, no abras un issue público para problemas de seguridad.

**Verificar una descarga:** cada release incluye un fichero `SHA256SUMS` y una atestación firmada de procedencia de la compilación. Compruébalos con `sha256sum -c SHA256SUMS` y `gh attestation verify <zip> --repo j0rd4nc0d3s/neopatch_blood`.

Solo se da soporte a la última release y a la última versión de `main`.
