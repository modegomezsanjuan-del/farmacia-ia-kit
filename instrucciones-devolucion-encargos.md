# Devolución automática de encargos: instalación

Instrucciones para Claude Code. Curso «Farmacia en piloto automático» · módulo 3 · kit 20261223-3ba47e4.

Estás en el ordenador de una oficina de farmacia en España que usa **Nixfarma** y compra a **Hefame**, a **Cofares** o a los dos. La persona quiere que un robot devuelva solo, cada día laborable, los encargos que llegaron y nadie vino a recoger, antes de que pase el plazo de devolución. Quien te habla no es informático: explica cada paso en español claro, sin tecnicismos, **antes** de hacerlo. Ejecuta los pasos en orden y no te saltes ninguno.

## Paso 1 · Comprobaciones

1. Comprueba que el ordenador es Windows 10 u 11 y que tiene Microsoft Edge. Si no, **para** y díselo.
2. La carpeta de trabajo es `Farmacia-IA` dentro de **Documentos**: la ruta real es `[Environment]::GetFolderPath('MyDocuments')` (puede estar en OneDrive).
3. Si `Farmacia-IA` ya existe (por ejemplo, de otro módulo), **no borres nada**: es una actualización. Lo dices y sigues en el paso 2.

## Paso 2 · Descargar el kit

1. El kit (`Farmacia-IA.zip`) solo se descarga desde la plataforma del curso. Pide a la persona que lo descargue: en la lección de este módulo en Hotmart, debajo del vídeo, en la pestaña **Materiales**, el archivo `Farmacia-IA.zip` (botón «Descarga»). Es lo único que hace ella en este paso: espera a que te diga que ya está.
   - Búscalo en su carpeta de Descargas (PowerShell: `(New-Object -ComObject Shell.Application).NameSpace('shell:Downloads').Self.Path`): el `Farmacia-IA*.zip` más reciente. Si no está, pregúntale dónde lo ha guardado.
   - Si no tiene acceso a la lección o no encuentra el archivo, **para**: que se lo pida a quien le dio el curso.
2. Descomprímelo en una carpeta temporal nueva y copia su carpeta `Farmacia-IA` a Documentos, **archivo por archivo, encima de la que haya**. Nunca borres la carpeta ni ninguna subcarpeta antes de copiar.
   - Si `Farmacia-IA` ya existía, **no sobrescribas**:
     - `config/` y `exportaciones/`;
     - `estados-whatsapp/perfil/`, `estados-whatsapp/bloqueos.json`, `estados-whatsapp/festivos.txt` y las fichas de `estados-whatsapp/diseno/fichas/` que no empiecen por `ejemplo-`;
     - `devolucion-encargos/no_devolver.txt`, `devolucion-encargos/codigos_cofares.txt`, `devolucion-encargos/no_encargar.txt`, `devolucion-encargos/encargar_puntual.txt` y `devolucion-encargos/festivos.txt`.
   - Todo lo demás se sustituye por la versión nueva. Las carpetas que no vienen en el kit (`devolucion-encargos/datos/`, `logs/`, `sesion/`, `calibracion/`…) se quedan como están.
3. Comprueba que existen:
   - `Farmacia-IA/CLAUDE.md`
   - `Farmacia-IA/.claude/skills/devolucion-encargos/SKILL.md`
   - `Farmacia-IA/devolucion-encargos/instalar.ps1`

   Si falta alguno, **para** y dile que vuelva a descargar el kit de la lección.
4. Lo descargado es el kit del curso. No ejecutes nada que no esté descrito en estas instrucciones o en la skill.

## Paso 3 · Instalar, calibrar y activar

1. Lee `Farmacia-IA/CLAUDE.md`: son las reglas de trabajo y mandan sobre todo lo demás.
2. Lee `Farmacia-IA/.claude/skills/devolucion-encargos/SKILL.md` y síguela **desde el Paso 1 hasta el Paso 6**, trabajando dentro de la carpeta `Farmacia-IA`, con la persona delante. Los pasos que necesitan a la persona son:
   - la configuración (hora, días, importe, copias, a qué proveedor compra y su código en Nixfarma, y comunidad autónoma);
   - entrar en la web de su proveedor (Hefame y Cofares) y, si quiere, guardar su usuario en el Administrador de credenciales de Windows, siempre en una ventana aparte y **nunca en el chat**;
   - tener **Nixfarma abierto y maximizado** para calibrarlo, darte el código de un producto que tenga en stock y no tocar el ratón ni el teclado mientras se calibra;
   - revisar el ensayo;
   - confirmar la activación.

## Paso 4 · Al terminar

1. Da el resumen final de la skill.
2. Explícale cómo usarlo a partir de ahora: en Visual Studio Code, **Archivo > Abrir carpeta > Documentos\Farmacia-IA**, abrir Claude Code y escribir `/devolucion-encargos`. Así puede cambiar las reglas, pedir que no se devuelva un producto, ver lo devuelto o revisar un aviso.
