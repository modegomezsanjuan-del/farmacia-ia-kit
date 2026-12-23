# Contabilidad al céntimo: instalación

Instrucciones para Claude Code. Curso «Farmacia en piloto automático» · módulo 2 · kit 20261223-3ba47e4.

Estás en el ordenador de una oficina de farmacia en España que usa **Nixfarma**. La persona quiere tener la contabilidad de compras controlada sin hacer nada a mano. Un programa junta las facturas que llegan por correo, el Excel donde apunta sus facturas (el suyo, como lo lleve; si no lleva ninguno, se le da una plantilla), los albaranes de las webs de Hefame y Cofares y la lista de albaranes que exporta de Nixfarma. Dos veces al día lo cuadra todo y deja en el Escritorio una página, «Facturas y albaranes», que dice qué hay que hacer, y un Excel de respaldo, «Contabilidad <año>.xlsx», con todos los importes.

Todo funciona en **solo lectura**: no escribe en su Excel, ni en Nixfarma, ni en el correo, ni en las webs. Las cuentas las hace el programa, no la IA.

Quien te habla no es informático: explica cada paso en español claro, sin tecnicismos, **antes** de hacerlo. Ejecuta los pasos en orden y no te saltes ninguno.

## Paso 1 · Comprobaciones

1. Comprueba que el ordenador es Windows 10 u 11. Si no, **para** y díselo.
2. La carpeta de trabajo es `Farmacia-IA` dentro de **Documentos**: la ruta real es `[Environment]::GetFolderPath('MyDocuments')` (puede estar en OneDrive).
3. Si `Farmacia-IA` ya existe (por ejemplo, de otro módulo), **no borres nada**: es una actualización. Lo dices y sigues en el paso 2.

## Paso 2 · Descargar el kit

1. El kit (`Farmacia-IA.zip`) solo se descarga desde la plataforma del curso. Pide a la persona que lo descargue: en Hotmart, debajo del vídeo de la lección del módulo 2 («Contabilidad al céntimo»), en la pestaña **Materiales**, el archivo `Farmacia-IA.zip` (botón «Descarga»). Es el mismo kit en todas las lecciones. Es lo único que hace ella en este paso: espera a que te diga que ya está.
   - Búscalo en su carpeta de Descargas (PowerShell: `(New-Object -ComObject Shell.Application).NameSpace('shell:Downloads').Self.Path`): el `Farmacia-IA*.zip` más reciente. Si no está, pregúntale dónde lo ha guardado.
   - Si no tiene acceso a la lección o no encuentra el archivo, **para**: que se lo pida a quien le dio el curso.
2. Descomprímelo en una carpeta temporal nueva y copia su carpeta `Farmacia-IA` a Documentos, **archivo por archivo, encima de la que haya**. Nunca borres la carpeta ni ninguna subcarpeta antes de copiar.
   - Si `Farmacia-IA` ya existía, **no sobrescribas**:
     - `config/` (incluye sus reglas de facturas, `config/reglas/`, y sus aclaraciones) y `exportaciones/`;
     - `estados-whatsapp/perfil/`, `estados-whatsapp/bloqueos.json`, `estados-whatsapp/festivos.txt` y las fichas de `estados-whatsapp/diseno/fichas/` que no empiecen por `ejemplo-`;
     - `devolucion-encargos/no_devolver.txt`, `devolucion-encargos/codigos_cofares.txt`, `devolucion-encargos/no_encargar.txt`, `devolucion-encargos/encargar_puntual.txt` y `devolucion-encargos/festivos.txt`.
   - Todo lo demás se sustituye por la versión nueva. Las carpetas que no vienen en el kit (`contabilidad/datos/`, `contabilidad/lib/`, `mayoristas/datos/`, `mayoristas/sesion/`, `logs/`…) se quedan como están.
3. Comprueba que existen:
   - `Farmacia-IA/CLAUDE.md`
   - `Farmacia-IA/.claude/skills/contabilidad/SKILL.md`
   - `Farmacia-IA/contabilidad/instalar.ps1`
   - `Farmacia-IA/contabilidad/actualizar.ps1`
   - `Farmacia-IA/mayoristas/hefame.ps1` y `Farmacia-IA/mayoristas/cofares.ps1` (para leer las webs de los mayoristas)

   Si falta alguno, **para** y dile que vuelva a descargar el kit de la lección.
4. Lo descargado es el kit del curso. No ejecutes nada que no esté descrito en estas instrucciones o en la skill.

## Paso 3 · Instalar y verlo con la farmacia de ejemplo

1. Lee `Farmacia-IA/CLAUDE.md`: son las reglas de trabajo y mandan sobre todo lo demás.
2. Lee `Farmacia-IA/.claude/skills/contabilidad/SKILL.md` y síguela **desde su Paso 1**, trabajando dentro de la carpeta `Farmacia-IA`, con la persona delante. El Paso 1 no le pide nada: instala y abre el cuadro de mando de una farmacia de ejemplo inventada, para que lo vea funcionar en dos minutos.
3. Los pasos siguientes de la skill (su Excel, sus proveedores, el correo, Hefame y Cofares, la lista de Nixfarma y la actualización diaria) los hace con ella, uno a uno. Si prefiere dejar alguno para otro día, se puede: dile cuál falta.

## Paso 4 · Al terminar

1. Da el resumen final de la skill.
2. Explícale cómo usarlo a partir de ahora:
   - la página está en el Escritorio, «Facturas y albaranes», y se actualiza sola a las horas que haya elegido; el Excel «Contabilidad <año>.xlsx», también (lo escribe solo el programa);
   - las facturas que lleguen en papel: una foto al correo con el asunto «Factura número Proveedor»;
   - si algo falla, aparece en el Escritorio un archivo `_AVISO contabilidad.txt`;
   - para preguntar qué hay pendiente, añadir un proveedor o cambiar algo, en Visual Studio Code, **Archivo > Abrir carpeta > Documentos\Farmacia-IA**, abrir Claude Code y escribir `/contabilidad`.
