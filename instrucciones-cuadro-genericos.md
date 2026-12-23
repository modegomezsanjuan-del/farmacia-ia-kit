# Tus genéricos (cuadro de genéricos): instalación

Instrucciones para Claude Code. Curso «Farmacia en piloto automático» · módulo 4 · kit 20261223-2323fe6.

Estás en el ordenador de una oficina de farmacia en España que usa **Nixfarma**. La persona quiere ver, en una página sencilla, cuánto genérico vende: qué parte de sus cajas de medicamento financiado es genérico, cuánta es marca que tiene genérico y cuánta marca sin genérico. Un robot saca las ventas de 12 meses de Nixfarma (solo lee, no graba nada) y Claude Code hace la página. Quien te habla no es informático: explica cada paso en español claro, sin tecnicismos, **antes** de hacerlo. Ejecuta los pasos en orden y no te saltes ninguno.

## Paso 1 · Comprobaciones

1. Comprueba que el ordenador es Windows 10 u 11. Si no, **para** y díselo.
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
   - Todo lo demás se sustituye por la versión nueva. Las carpetas que no vienen en el kit (`cuadro-genericos/datos/`, `devolucion-encargos/datos/`, `logs/`, `sesion/`, `calibracion/`…) se quedan como están.
3. Comprueba que existen:
   - `Farmacia-IA/CLAUDE.md`
   - `Farmacia-IA/.claude/skills/cuadro-genericos/SKILL.md`
   - `Farmacia-IA/cuadro-genericos/instalar.ps1`
   - `Farmacia-IA/devolucion-encargos/nixfarma.ps1` (el robot usa sus funciones de pantalla)

   Si falta alguno, **para** y dile que vuelva a descargar el kit de la lección.
4. Lo descargado es el kit del curso. No ejecutes nada que no esté descrito en estas instrucciones o en la skill.

## Paso 3 · Instalar y ver la página

1. Lee `Farmacia-IA/CLAUDE.md`: son las reglas de trabajo y mandan sobre todo lo demás.
2. Lee `Farmacia-IA/.claude/skills/cuadro-genericos/SKILL.md` y síguela **desde su Paso 1**, trabajando dentro de la carpeta `Farmacia-IA`, con la persona delante. Lo único que necesitas de ella es:
   - tener **Nixfarma abierto, en la pantalla principal y maximizado**;
   - no tocar el ratón ni el teclado unos 3 minutos, mientras el robot saca las ventas.
3. Los pasos 2 y 3 de la skill (que se actualice solo cada mes y los ajustes) son opcionales: ofrécelos al final y haz solo los que ella quiera.

## Paso 4 · Al terminar

1. Da el resumen final de la skill.
2. Explícale cómo usarlo a partir de ahora: la página está en el Escritorio, «Tus genéricos». Para rehacerla o cambiar algo, en Visual Studio Code, **Archivo > Abrir carpeta > Documentos\Farmacia-IA**, abrir Claude Code y escribir `/cuadro-genericos`.
