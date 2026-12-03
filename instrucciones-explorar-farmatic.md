# Explorar Farmatic para el curso

Instrucciones para Claude Code. Curso «Farmacia en piloto automático» · exploración de Farmatic · versión 1 (03/12/2026).

Estás en el ordenador de una oficina de farmacia en España que usa **Farmatic** (de Consoft, grupo Glintt). Los robots del curso hoy funcionan con **Nixfarma**: manejan la pantalla del programa como lo haría una persona (menús, teclas, clics), sacan informes exportados y nunca tocan la base de datos.

Tu trabajo aquí **no** es instalar el curso ni automatizar nada todavía. Es **averiguar cómo se hace en Farmatic** cada cosa que el robot hace en Nixfarma, **comprobarlo en pantalla sin cambiar nada** y dejar un **informe**. La persona se lo enviará al autor del curso, que preparará con él los robots, las instrucciones y los vídeos para Farmatic.

Quien te habla es farmacéutico, no informático: explica cada paso en español claro, sin tecnicismos, **antes** de hacerlo. Él conoce Farmatic mejor que nadie: pregúntale siempre que dudes.

## Reglas (mandan sobre todo lo demás)

1. **Solo mirar.** En Farmatic no grabes, guardes, confirmes, borres, envíes ni imprimas nada.
   - Para salir de una pantalla: Escape, «Cancelar», «Salir» o «Cerrar». Si un aviso pregunta si quieres guardar cambios, la respuesta es «No».
   - **Exportar un listado a Excel o a un fichero sí se puede**, porque no cambia nada en Farmatic.
   - Las pantallas que crean algo (devoluciones, encargos) solo se abren para ver sus campos, sin escribir nada, y se sale sin grabar. Si al abrir una ya se crea un documento (sale un número nuevo o te pregunta algo), sal sin aceptar y pregúntale a la persona.
   - Si para seguir hiciera falta grabar algo, para y apúntalo como pregunta.
2. **Nunca leas ni escribas la base de datos de Farmatic** (SQL Server) ni sus archivos internos: ni consultas SQL, ni ODBC, ni copiar ficheros de sus carpetas de datos. Solo la pantalla y lo que Farmatic exporta.
3. **Pacientes:**
   - No abras fichas de clientes o pacientes, recetas ni datos de dispensación.
   - Si en una pantalla sale un dato de un paciente (nombre, DNI, teléfono, tarjeta sanitaria, dirección), no lo copies a ningún sitio.
   - En la captura, tapa esa zona o no la uses.
4. **Datos de la farmacia:** las cifras de ventas, compras, stock y precios se quedan en este ordenador.
   - Al informe van las rutas de menús y los nombres de pantallas, botones, campos y columnas.
   - En las capturas del informe, tapa las cifras, salvo que la persona diga expresamente que no le importa que se vean.
5. **Pantalla:**
   - Pide permiso antes de tocar el ratón o el teclado.
   - Mientras trabajas, la persona no debe usar el ordenador. Haz esta parte con ella delante y fuera de las horas de más trabajo.
   - Antes de cada acción, ejecuta `-Accion Libre`. Si dice `OCUPADO`, para y pregunta.
   - Al terminar, deja Farmatic en su pantalla principal, como estaba.
6. **Contraseñas:** si Farmatic u otro programa pide usuario o contraseña, que los escriba la persona. No los guardes en ningún sitio.
7. **No instales programas.** Basta con PowerShell, que viene con Windows.

## Paso 1 · Preparar

1. Comprueba que el ordenador es Windows 10 u 11. Si no, **para**.
2. Crea la carpeta `Farmatic para el curso` dentro de **Documentos**: la ruta real es `[Environment]::GetFolderPath('MyDocuments')`, y puede estar en OneDrive.
3. Descarga ahí, con PowerShell, la ayuda de pantalla y comprueba que funciona:
   ```powershell
   $d = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Farmatic para el curso'
   Invoke-WebRequest 'https://raw.githubusercontent.com/modegomezsanjuan-del/farmacia-ia-kit/main/explorar-farmatic/pantalla.ps1' -OutFile "$d\pantalla.ps1" -UseBasicParsing
   powershell -NoProfile -ExecutionPolicy Bypass -File "$d\pantalla.ps1" -Accion Resolucion
   ```
   - Lee la cabecera del script: ahí explica cada acción.
   - Llámalo siempre desde PowerShell, con cada número en su parámetro (`-X 120 -Y 45`).
   - Las capturas van a `trabajo\`, que no se envía. Solo pasan al informe las que copies con `-Accion ParaInforme` a `capturas\` (y tapes con `-Accion Tapa` si hace falta).
4. Con `-Accion Ventanas`, comprueba que **Farmatic está abierto** y anota el título exacto de su ventana principal. Si no está abierto, pídele que lo abra en la pantalla principal y maximizado.
5. Pregúntale a la persona y apúntalo:
   - **Versión de Farmatic.** Normalmente está en el menú de ayuda, «Acerca de».
   - **Proveedor principal** (Hefame, Cofares, Bidafarma…) y si recibe los **albaranes electrónicos** en Farmatic.
   - **Este ordenador** ¿es el servidor de Farmatic o un puesto?
   - **Encargos:** ¿usa los encargos de Farmatic (un producto que se pide para alguien o para tenerlo y queda apartado hasta que se vende)?
   - **Devoluciones:** ¿cómo hace hoy las devoluciones al mayorista?
6. Explícale el plan: primero buscar la información, luego comprobarlo en pantalla sin cambiar nada, y al final revisar juntos el informe. Calcula 45-90 minutos. Pídele permiso para empezar.

## Paso 2 · Buscar la información (sin tocar Farmatic todavía)

Para cada tarea de la tabla:
1. **Pregúntale a la persona** cómo lo hace ella hoy en Farmatic.
2. Busca en la **ayuda de Farmatic** (F1 o el menú de ayuda).
3. Busca en internet: la «Guía pormenorizada de Farmatic Windows» de Consoft (`www2.consoft.es`) y las páginas de sus distribuidores.
4. Apunta la ruta que esperas encontrar y de dónde la has sacado.

| Tarea | Para qué módulo | Qué hace el robot en Nixfarma | Qué hay que encontrar en Farmatic |
|---|---|---|---|
| **T1** Parafarmacia sin ventas | 1 · Estados de WhatsApp | Almacén > Informes > Artículos sin movimientos. Filtra por clase Parafarmacia, stock > 0 y sin ventas en los últimos 6 meses, y exporta a Excel | Un listado de **parafarmacia con stock y sin ventas** desde una fecha, exportable a Excel. Columnas: código nacional, descripción, stock, PVP y, si las hay, familia y última venta |
| **T2** Ventas de 12 meses | 8 · Tus genéricos y 5 · «1 al mes» | Ventas > Estadísticas > Artículos/mes. Saca los 12 meses anteriores **en unidades** y exporta a fichero | Una estadística de **ventas por artículo y mes en unidades** de 12 meses, exportable. Columnas: código nacional, descripción y unidades de cada mes (o el total). Si puede, también stock actual y PVP |
| **T3** Encargos | 7 · Devolución de encargos y 5 | Ventas > Encargos > Consulta de encargos. Exporta los servidos en los últimos 60 días y los pendientes | Una **consulta de encargos** exportable. Columnas: código nacional, descripción, unidades, fecha del encargo, fecha en que llegó, estado (pendiente, servido, vendido o recogido) y proveedor |
| **T4** Albaranes del mayorista | 7 | Lee los albaranes electrónicos de Hefame que deja Nixfarma en su carpeta `CARGAS` (XML), para saber qué día llegó cada producto y su PVP | **Dónde guarda Farmatic los albaranes electrónicos**: una carpeta con ficheros o una consulta de albaranes en pantalla. Anota la ruta, los nombres de los ficheros y el formato (XML, TXT…), sin copiar su contenido al informe |
| **T5** Devolución al proveedor (solo mirar) | 7 | Crea una devolución al proveedor de 1 unidad, con el motivo «No interesa». La confirma para que baje el stock e imprime la hoja | El **menú y la pantalla** de devoluciones a proveedor: campos, motivos, cómo se confirma y cómo se imprime. **Sin grabar** |
| **T6** Crear un encargo (solo mirar) | 5 | Crea un encargo sin cliente de 1 unidad, con fecha de compromiso a 15 días, e imprime el ticket | El **menú y la pantalla** de alta de encargos: campos y cómo se imprime el ticket. **Sin grabar** |
| **T7** Lo general | Todos | El robot vuelve siempre a la pantalla principal. Conoce los avisos que salen (en Nixfarma, «Usuarios conectados» es la salida del programa) | Cómo se reconoce la **pantalla principal** y cómo se vuelve a ella. Qué **avisos** pueden salir y cuál cierra la sesión. Si los menús tienen **atajos de teclado** (Alt + letra). Si la resolución o la escala de Windows cambian algo |

## Paso 3 · Comprobarlo en pantalla (solo mirando)

Con permiso de la persona y Farmatic maximizado en su pantalla principal, haz las tareas **una a una**.

1. **Paso a paso:** una acción (tecla o clic), espera a que responda, haz la captura y mírala. Después, la siguiente acción.
   - Usa el **teclado** siempre que puedas (Alt + letra, flechas, Intro, Tab, Escape): funciona igual con cualquier resolución.
   - Si usas el ratón, apunta la posición y la resolución.
2. **De cada paso apunta:** qué pulsas, qué ventana aparece (título exacto, con `-Accion Ventanas`) y cuánto tarda.
3. **T1, T2 y T3:** llega hasta la **exportación**.
   - Guarda el archivo en `Farmatic para el curso\exportaciones\`. Esa carpeta no se envía.
   - Del archivo apunta solo el formato: tipo (xlsx, csv, txt…), separador, decimales, si trae fila de títulos, **nombres de las columnas** y número de filas. Nada de su contenido.
   - Si el listado es muy largo y tarda, apunta cuánto ha tardado.
4. **T4:** solo localiza la carpeta o la pantalla.
5. **T5 y T6:**
   - Abre la pantalla, haz una captura vacía y apunta los campos. Sal sin grabar.
   - Pregúntale a la persona si ve algo creado sin querer. Si es así, que lo deshaga ella como lo haría normalmente, y apúntalo.
6. **Si algo falla,** inténtalo como mucho 2 veces más. Después apúntalo y sigue con la tarea siguiente.
7. **Al acabar cada tarea,** vuelve a la pantalla principal.

## Paso 4 · El informe

En `Farmatic para el curso` deja estos archivos:

- **`INFORME.md`**:
  - **Datos generales:** fecha, versión de Farmatic, Windows, resolución y escala, servidor o puesto, proveedor principal, título de la ventana principal, cómo volver a la pantalla principal y qué avisos salen.
  - **Cada tarea T1-T7:**
    - estado: encontrado y probado / encontrado sin probar / no encontrado;
    - ruta de menús y pasos exactos (teclas, o clics con su posición), con el título de cada ventana;
    - filtros, cómo se exporta, formato y columnas del archivo;
    - cuánto tarda y qué problemas ha habido;
    - capturas y de dónde salió la información (la persona, la ayuda o internet).
  - **Cómo trabaja la farmacia:** lo que te ha contado la persona (encargos, devoluciones, albaranes).
  - **Preguntas abiertas.**
- **`pasos.json`**: lo mismo, para hacer el robot. Para cada tarea, la lista de pasos, cada uno con:
  - `accion`: `tecla` o `clic`;
  - `teclas`, o `x` e `y` con la resolución;
  - `ventana_esperada`;
  - `espera_s`.
- **`capturas\`**: solo las que explican cada paso, con nombres como `T2-03-criterios.png`. Antes de copiar cada una con `ParaInforme`, mírala y tapa lo que digan las reglas 3 y 4.

## Paso 5 · Revisarlo con la persona y enviarlo

1. Ábrele el informe y la carpeta `capturas`. Pregúntale si quiere quitar algo.
2. Comprime `INFORME.md`, `pasos.json` y `capturas\` en el **Escritorio**, en `Farmatic para el curso.zip`. No metas `trabajo\` ni `exportaciones\`.
3. **Lo envía la persona:** que se lo mande, por correo o WhatsApp, a quien le pasó estas instrucciones (el autor del curso).
   - Si tiene Outlook, ofrécele dejar preparado el correo con el zip adjunto, **sin enviarlo**.
   - Tú no envías nada a ningún sitio.
4. **Resumen final:** qué se ha encontrado, qué falta, y que **no se ha cambiado nada en Farmatic**. Explícale que, con este informe, el autor preparará la versión del curso para Farmatic, y que quizá le pida un rato para probar el robot o grabar un vídeo corto en su farmacia.
