# Cofares en solo lectura: instalación

Instrucciones para Claude Code. Curso «Farmacia en piloto automático» · módulo 3 (si trabajas con Cofares) · kit 20261223-2323fe6.

Estás en el ordenador de una oficina de farmacia en España que compra a **Cofares**. La persona quiere que Claude Code pueda consultar su área privada de Cofares sin abrir ninguna ventana y **solo mirando**: albaranes, faltas, pedidos, devoluciones, precios, facturas (solo la lista) e indicadores de compra. No hace pedidos ni devoluciones.

Quien te habla no es informático: explica cada paso en español claro, sin tecnicismos, **antes** de hacerlo. Ejecuta los pasos en orden y no te saltes ninguno.

## Paso 1 · Comprobaciones

1. Comprueba que el ordenador es Windows 10 u 11 y que tiene Microsoft Edge. Si no, **para** y díselo.
2. La carpeta de trabajo es `Farmacia-IA` dentro de **Documentos**: la ruta real es `[Environment]::GetFolderPath('MyDocuments')` (puede estar en OneDrive).
3. Si `Farmacia-IA` ya existe (por ejemplo, de otro módulo), **no borres nada**: es una actualización. Lo dices y sigues en el paso 2.

## Paso 2 · Descargar el kit

1. El kit (`Farmacia-IA.zip`) solo se descarga desde la plataforma del curso. Pide a la persona que lo descargue: en Hotmart, debajo del vídeo de la lección «Devuelve solos los encargos que no se venden» del módulo 3, en la pestaña **Materiales**, el archivo `Farmacia-IA.zip` (botón «Descarga»). Es el mismo kit en todas las lecciones con vídeo: la de Cofares todavía no tiene vídeo y por eso no enseña los materiales. Es lo único que hace ella en este paso: espera a que te diga que ya está.
   - Búscalo en su carpeta de Descargas (PowerShell: `(New-Object -ComObject Shell.Application).NameSpace('shell:Downloads').Self.Path`): el `Farmacia-IA*.zip` más reciente. Si no está, pregúntale dónde lo ha guardado.
   - Si no tiene acceso a la lección o no encuentra el archivo, **para**: que se lo pida a quien le dio el curso.
2. Descomprímelo en una carpeta temporal nueva y copia su carpeta `Farmacia-IA` a Documentos, **archivo por archivo, encima de la que haya**. Nunca borres la carpeta ni ninguna subcarpeta antes de copiar.
   - Si `Farmacia-IA` ya existía, **no sobrescribas**:
     - `config/` y `exportaciones/`;
     - `estados-whatsapp/perfil/`, `estados-whatsapp/bloqueos.json`, `estados-whatsapp/festivos.txt` y las fichas de `estados-whatsapp/diseno/fichas/` que no empiecen por `ejemplo-`;
     - `devolucion-encargos/no_devolver.txt`, `devolucion-encargos/codigos_cofares.txt`, `devolucion-encargos/no_encargar.txt`, `devolucion-encargos/encargar_puntual.txt` y `devolucion-encargos/festivos.txt`.
   - Todo lo demás se sustituye por la versión nueva. Las carpetas que no vienen en el kit (`mayoristas/sesion/`, `mayoristas/datos/`, `mayoristas/lib/`…) se quedan como están.
3. Comprueba que existen:
   - `Farmacia-IA/CLAUDE.md`
   - `Farmacia-IA/.claude/skills/cofares/SKILL.md`
   - `Farmacia-IA/mayoristas/instalar.ps1`
   - `Farmacia-IA/mayoristas/cofares.ps1`

   Si falta alguno, **para** y dile que vuelva a descargar el kit de la lección.
4. Lo descargado es el kit del curso. No ejecutes nada que no esté descrito en estas instrucciones o en la skill.

## Paso 3 · Instalar, guardar el acceso y primera consulta

1. Lee `Farmacia-IA/CLAUDE.md`: son las reglas de trabajo y mandan sobre todo lo demás.
2. Lee `Farmacia-IA/.claude/skills/cofares/SKILL.md` y síguela **desde su Paso 1**, trabajando dentro de la carpeta `Farmacia-IA`, con la persona delante. Lo único que necesitas de ella es:
   - que escriba su **nº de cooperador y su contraseña de la web de Cofares** en la ventana de Windows que se abre. Se guardan cifrados en su Windows, y **nunca** se piden en el chat;
   - si Cofares pide el texto de una imagen, que entre una vez a mano en la ventana de Edge que se abre.

## Paso 4 · Al terminar

1. Da el resumen final de la skill.
2. Explícale cómo usarlo a partir de ahora: en Visual Studio Code, **Archivo > Abrir carpeta > Documentos\Farmacia-IA**, abrir Claude Code y preguntar en lenguaje normal; por ejemplo, «¿qué albaranes de Cofares me han llegado esta semana?» o «¿cómo van mis devoluciones de Cofares?».
3. Recuérdale dos cosas:
   - estas consultas **solo miran**: no piden, no devuelven y no cambian nada;
   - si algo falla porque Cofares ha cambiado su web, basta con pedirte que lo arregles.
