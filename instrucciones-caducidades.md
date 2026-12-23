# Automatización mensual de caducidades: instalación

Instrucciones para Claude Code. Curso «Farmacia en piloto automático» · módulo 5 · kit 20261223-2323fe6.

Estás en el ordenador de una oficina de farmacia en España que usa **Nixfarma**. La persona quiere que no se le olvide nunca revisar las caducidades. El primer día laborable de cada mes, un robot entra en Nixfarma y saca **todo lo que tiene stock y caduca en los próximos 2 meses** (y lo ya caducado). Lo deja como una devolución por caducidad **sin confirmar** e imprime la hoja para que el equipo la revise en la estantería. El robot nunca confirma la devolución ni cambia el stock: eso lo hace la persona.

Quien te habla no es informático: explica cada paso en español claro, sin tecnicismos, **antes** de hacerlo. Ejecuta los pasos en orden y no te saltes ninguno.

## Paso 1 · Comprobaciones

1. Comprueba que el ordenador es Windows 10 u 11. Si no, **para** y díselo.
2. La carpeta de trabajo es `Farmacia-IA` dentro de **Documentos**: la ruta real es `[Environment]::GetFolderPath('MyDocuments')` (puede estar en OneDrive).
3. Si `Farmacia-IA` ya existe (por ejemplo, de otro módulo), **no borres nada**: es una actualización. Lo dices y sigues en el paso 2.

## Paso 2 · Descargar el kit

1. El kit (`Farmacia-IA.zip`) solo se descarga desde la plataforma del curso. Pide a la persona que lo descargue: en Hotmart, debajo del vídeo de la lección «Automatización mensual de caducidades», en la pestaña **Materiales**, el archivo `Farmacia-IA.zip` (botón «Descarga»). Es el mismo kit en todas las lecciones. Es lo único que hace ella en este paso: espera a que te diga que ya está.
   - Búscalo en su carpeta de Descargas (PowerShell: `(New-Object -ComObject Shell.Application).NameSpace('shell:Downloads').Self.Path`): el `Farmacia-IA*.zip` más reciente. Si no está, pregúntale dónde lo ha guardado.
   - Si no tiene acceso a la lección o no encuentra el archivo, **para**: que se lo pida a quien le dio el curso.
2. Descomprímelo en una carpeta temporal nueva y copia su carpeta `Farmacia-IA` a Documentos, **archivo por archivo, encima de la que haya**. Nunca borres la carpeta ni ninguna subcarpeta antes de copiar.
   - Si `Farmacia-IA` ya existía, **no sobrescribas**:
     - `config/` (incluye sus reglas de facturas, `config/reglas/`, y sus aclaraciones) y `exportaciones/`;
     - `estados-whatsapp/perfil/`, `estados-whatsapp/bloqueos.json`, `estados-whatsapp/festivos.txt` y las fichas de `estados-whatsapp/diseno/fichas/` que no empiecen por `ejemplo-`;
     - `devolucion-encargos/no_devolver.txt`, `devolucion-encargos/codigos_cofares.txt`, `devolucion-encargos/no_encargar.txt`, `devolucion-encargos/encargar_puntual.txt` y `devolucion-encargos/festivos.txt`.
   - Todo lo demás se sustituye por la versión nueva. Las carpetas que no vienen en el kit (`caducidades/datos/`, `contabilidad/datos/`, `devolucion-encargos/datos/`, `logs/`…) se quedan como están.
3. Comprueba que existen:
   - `Farmacia-IA/CLAUDE.md`
   - `Farmacia-IA/.claude/skills/caducidades/SKILL.md`
   - `Farmacia-IA/caducidades/instalar.ps1`
   - `Farmacia-IA/caducidades/robot.ps1`
   - `Farmacia-IA/devolucion-encargos/nixfarma.ps1` (el robot usa sus funciones de pantalla)

   Si falta alguno, **para** y dile que vuelva a descargar el kit de la lección.
4. Lo descargado es el kit del curso. No ejecutes nada que no esté descrito en estas instrucciones o en la skill.

## Paso 3 · Instalar, probar y dejarlo cada mes

1. Lee `Farmacia-IA/CLAUDE.md`: son las reglas de trabajo y mandan sobre todo lo demás.
2. Lee `Farmacia-IA/.claude/skills/caducidades/SKILL.md` y síguela **desde su Paso 1**, trabajando dentro de la carpeta `Farmacia-IA`, con la persona delante. Lo único que necesitas de ella es:
   - el código de su mayorista en Nixfarma, si no lo tiene ya guardado de otro módulo;
   - tener **Nixfarma abierto, en la pantalla principal y maximizado**, y no tocar el ratón ni el teclado durante la prueba (suele tardar un minuto);
   - la hora a la que suele estar libre el ordenador y su confirmación para dejarlo cada mes.
3. El Paso 3 de la skill (que salga solo cada mes) es lo importante del módulo: hazlo siempre, con su confirmación. El Paso 4 (sacar ya la de este mes) es opcional: ofrécelo al final y hazlo solo si ella quiere.

## Paso 4 · Al terminar

1. Da el resumen final de la skill.
2. Explícale cómo funciona a partir de ahora:
   - el primer día laborable de cada mes, desde la hora elegida y cuando nadie use el ordenador, saldrá la hoja por la impresora;
   - el PDF queda también en el Escritorio, carpeta «Caducidades»;
   - si aparece un archivo `_AVISO caducidades.txt` en el Escritorio, o quiere cambiar algo: en Visual Studio Code, **Archivo > Abrir carpeta > Documentos\Farmacia-IA**, abrir Claude Code y escribir `/caducidades`.
