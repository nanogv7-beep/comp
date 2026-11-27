# NotaScript 2.0

Compilador musical en Java Swing, JFlex y Java CUP. La modernización mantiene el motor del compilador y los archivos `.ns`, `archivo.txt` y `NotaScript_Output.asm`.

## Compilar y ejecutar

Requiere **JDK 21 o superior** con `java`, `javac` y `jar` en PATH. No se necesitan Maven, Ant ni descargas para compilar después de clonar: las dependencias están incluidas en `lib/`.

```powershell
./build.ps1 -Check
./build.ps1 -Run
# También, después de compilar:
java -jar out/comp.jar
```

Distribuir `out/comp.jar` **junto con** `out/lib/`. Ejecutar desde una carpeta con permiso de escritura: el compilador conserva sus salidas relativas `archivo.txt` y `NotaScript_Output.asm`.

En NetBeans, abrir el proyecto existente y usar **Limpiar y construir** o **Ejecutar proyecto**. `nbproject/project.properties` usa rutas relativas a `lib/`; las bibliotecas no dependen de una instalación particular de NetBeans. La compilación Ant conserva `dist/comp.jar` y `dist/lib/`.

## Interfaz y funciones

- FlatLaf oscuro con acentos morados e iconos vectoriales escalables.
- RSyntaxTextArea con números de línea, resaltado de NotaScript, selección y pareja de delimitadores. Fuente Consolas cuando está disponible y monoespaciada del sistema como alternativa.
- Barra de herramientas: nuevo, abrir, guardar, compilar, generar ASM, reproducir MIDI y detener.
- Editor y resultados separados con `JSplitPane`; arrastrar el divisor para redimensionarlos.
- Barra de estado: línea, columna y resultado de la compilación. Los cambios invalidan el resultado anterior para evitar generar ASM de una versión desactualizada.
- Se conservan los menús de palabras reservadas, símbolos, análisis léxico y sintáctico, código intermedio y optimización. Guardar como está disponible en Archivo.
- Atajos: Ctrl+N, Ctrl+O, Ctrl+S, Ctrl+Mayús+S, F5 (compilar/ASM), F6 (MIDI) y Mayús+F6 (detener). Ctrl+rueda conserva el zoom del editor y la consola.

Ejemplo tomado de la gramática real:

```text
seccion: Estudio {
    definir sonido = nota DO octava 4;
    tocar(sonido);
    mostrar("Hola, NotaScript");
} fin
```

El resaltado visual usa las reglas de `Lexer.flex`: palabras reservadas sin distinguir mayúsculas, notas con alteración y octava opcional, booleanos, números, cadenas y comentarios `//`, `/* ... */` y `& ... &`. La clasificación de palabras, notas y números consulta el `Lexer` existente. El editor no decide la validez de un programa: los analizadores originales conservan esa responsabilidad. No se añadió autocompletado avanzado.

## Reproducción MIDI integrada

Abrir `Megalovania.ns` y pulsar **Reproducir / F6**. El IDE valida con los analizadores originales y reproduce directamente con `javax.sound.midi`, incluido en el JDK. No requiere bibliotecas adicionales, DOSBox ni emu8086. La salida usa el sintetizador Java Sound disponible en el equipo y un timbre General MIDI de onda cuadrada. Si el sistema no permite abrir el dispositivo, el IDE informa el error en los resultados y permite volver a intentarlo.

**Detener / Mayús+F6** envía `allSoundOff`, interrumpe la espera y cierra el sintetizador en el hilo de reproducción. La finalización normal y los errores también cierran el dispositivo. Editar, abrir otro documento, crear uno nuevo, recompilar o cerrar la ventana detiene la reproducción anterior. No hay apertura/cierre de dispositivos ni esperas musicales en el hilo Swing; durante la apertura de un controlador que no admite interrupciones, Detener evita que empiecen notas y el recurso se cierra cuando retorna esa apertura.

La reproducción valida el programa sin generar ni sobrescribir `NotaScript_Output.asm`. F5 y el botón ASM conservan su generación independiente. Se mantiene la escritura de `archivo.txt` que ya realiza el análisis léxico del proyecto.

### Representación y ejecución

- `ProgramaMusical.java` toma una copia inmutable de los **cuádruplos originales** de `sintax.genC3D.cuadruplos`. No interpreta el texto fuente ni usa expresiones regulares. Los operandos de notas literales se reconocen con el `Lexer` existente y se convierten con `sintax.notaAFrecuencia`, la misma función semántica que genera las frecuencias para ASM.
- `TOCAR` resuelve frecuencias, variables y temporales; convierte Hz a la nota MIDI más cercana con `69 + 12 * log2(Hz/440)`. Se conservan las alteraciones, octavas y el redondeo de frecuencias del compilador. Los valores inferiores a 40 Hz se omiten, igual que en la rutina 8086; una frecuencia fuera del rango MIDI genera un error explícito.
- `SILENCIO` apaga el canal y espera. **Notas y silencios duran 250 ms**, igual que `RETARDO` en ASM. La gramática acepta `tiempo` y `tempo`, pero el C3D actual no conserva esas duraciones como datos ejecutables. Por eso aún no alteran la reproducción.
- El intérprete ejecuta asignaciones, operaciones aritméticas/lógicas, etiquetas, saltos y condiciones. Los ciclos se ejecutan incrementalmente: no se expanden en una lista que pueda agotar la memoria o impedir Detener. Se comprueba la cancelación en cada instrucción, incluso en ciclos sin sonido.
- La memoria numérica sigue la salida 8086: palabras de 16 bits, división entera sin signo y comparaciones ordenadas con signo. Se utilizan cuádruplos originales para preservar el flujo de control, sin depender de la propagación de constantes del optimizador.
- `leer()` abre una entrada no modal en Swing y el trabajador espera la respuesta. Acepta enteros para los cálculos y decisiones; cancelar o Detener cancela la reproducción. `MOSTRAR` no produce audio ni altera el flujo: el panel sigue mostrando los diagnósticos de compilación/reproducción.
- `ReproductorMidi.java` posee el hilo y el dispositivo; `EntradaReproduccion.java` coordina las entradas cancelables; `IDE.java` conecta estos servicios a los botones de `NotaScriptWorkspace.java`. Las actualizaciones visuales se publican en el EDT y se descartan estados tardíos de reproducciones anteriores.

### Límites heredados del C3D

La representación actual es suficiente para la reproducción monofónica de notas y silencios con duración fija. No conserva listas de notas de acordes/melodías como eventos ejecutables, ni duración individual o tempo efectivo. Para agregar esos comportamientos más adelante haría falta conservar esos metadatos en el código intermedio (por ejemplo, duración como argumento de `TOCAR`/`SILENCIO`, y eventos explícitos para cada nota del acorde). Esta implementación no cambia la gramática ni la generación actual para inventar esa información.

El C3D actual de **`continuar` dentro de `repetir`** salta al inicio antes de decrementar el contador; ese programa puede quedar en un ciclo infinito. MIDI conserva los saltos emitidos por el compilador y permite cancelarlo con Detener. Corregir ese comportamiento también en ASM requeriría cambiar la generación de control de flujo original, fuera de esta incorporación del segundo motor. `continuar` en `mientras`, `romper`, ciclos anidados, `si_`/`sino` y `segun` se verifican con programas reales en las pruebas.

## Organización de la migración

1. **Dependencias:** JAR fijados en `lib/`, referencias relativas en NetBeans y construcción independiente con `build.ps1`.
2. **Editor y tema:** `NotaScriptTokenMaker.java` y `NotaScriptTheme.java`. Se retira el coloreado por `StyledDocument`; el documento de RSyntaxTextArea gestiona edición, estilos y offsets.
3. **Distribución y eventos:** `NotaScriptWorkspace.java` contiene el diseño moderno. `IDE.java` conserva los manejadores y añade estado, detección de cambios mediante `DocumentListener` y carga sin marcar cambios pendientes. `Directorio.java` usa esa carga al abrir/nuevo.
4. **Diseñador NetBeans:** en `IDE.java` y `IDE.form` solo se sincroniza el tipo del componente `jtpCodigo` con RSyntaxTextArea. El diseño absoluto histórico sigue en el formulario para conservar sus eventos; en ejecución se sustituye por el panel moderno, fuera de `initComponents`. El diseñador mostrará el diseño histórico. Para modificar el diseño final, editar `NotaScriptWorkspace.java`, no el bloque generado.

No se modifican `Lexer.flex`, `lexerCUP.flex`, `sintax.cup`, los analizadores generados, la semántica, el optimizador ni `GeneradorASM.java`.

## Validación

`build.ps1 -Check` compila todo y ejecuta `EditorChecks` y `CompilerRegression`. El primero extrae las 41 entradas reales de palabras clave de `Lexer.flex` y verifica notas, comentarios multilínea, cadenas, números y offsets. El segundo guarda tokens, errores, C3D y ASM para cuatro entradas y comprueba sus hashes contra `tests/compiler-expected.properties`, obtenidos antes de migrar. El ejemplo original de `archivo.txt` se conserva como fixture en `tests/fixtures/complete.ns` para que editar archivos de trabajo no cambie la prueba. En esta migración las salidas se compararon byte por byte entre las clases anteriores y las nuevas: coincidieron. Los hashes de referencia normalizan únicamente los saltos CRLF/LF.

La prueba gráfica se ejecuta por separado en una carpeta aislada para conservar las salidas del usuario:

```powershell
# Después de ./build.ps1 -Check, desde la raíz del proyecto:
$projectPath = (Get-Location).Path
New-Item -ItemType Directory -Path .validation/gui -Force | Out-Null
Push-Location .validation/gui
try {
    java -cp "$projectPath/.validation/tests;$projectPath/out/classes;$projectPath/lib/*" comp.GuiSmoke
} finally { Pop-Location }
```

`GuiSmoke` abre y cierra una ventana real, prueba editar/deshacer/rehacer, posición del cursor, divisor, abrir/guardar `.ns`, compilar, errores y ASM. Guarda `notascript-2.png` dentro de esa carpeta.

`build.ps1 -Check` también ejecuta `MidiChecks` sin requerir audio: verifica el orden exacto de las 40 notas de `Megalovania.ns`, silencios, duración fija, alteraciones, octavas, condiciones, ciclos anidados, entradas, cancelación de ciclos largos/infinitos, reinicio, fallo de dispositivo y cierre de recursos. La salida MIDI se sustituye por un dispositivo de prueba.

Para repetir la prueba con **audio real** en Windows (se escuchará la composición):

```powershell
$projectPath = (Get-Location).Path
New-Item -ItemType Directory -Path .validation/midi-gui -Force | Out-Null
Push-Location .validation/midi-gui
try {
    java -cp "$projectPath/.validation/tests;$projectPath/out/classes;$projectPath/lib/*" comp.MidiGuiSmoke "$projectPath"
} finally { Pop-Location }
```

Esta prueba usa el sintetizador real, registra los `noteOn` enviados para comprobar el orden, mide la respuesta de Swing y de Detener, prueba las entradas de `leer()`, el reinicio y el cierre de ventana durante la reproducción. También comprueba que MIDI conserve un ASM existente. Guarda `notascript-midi.png` en la carpeta aislada.

Referencia de recursos y apagado inmediato: [Java Sound MidiDevice](https://docs.oracle.com/en/java/javase/21/docs/api/java.desktop/javax/sound/midi/MidiDevice.html), [MidiChannel](https://docs.oracle.com/en/java/javase/21/docs/api/java.desktop/javax/sound/midi/MidiChannel.html).

## Dependencias y procedencia

`lib/dependencies.json` registra archivos, versiones, procedencia y SHA-256. `build.ps1` verifica sus hashes antes de compilar. Los archivos de licencia y avisos incluidos por sus autores se conservan dentro de los JAR sin modificarlos.

| Biblioteca | Versión | Procedencia |
| --- | --- | --- |
| FlatLaf | 3.5.4 | Maven Central, `com.formdev:flatlaf:3.5.4`, Apache-2.0 |
| RSyntaxTextArea | 3.5.4 | Maven Central, `com.fifesoft:rsyntaxtextarea:3.5.4`, BSD-3-Clause |
| JFlex | 1.9.1 full | JAR original de `dist/lib/` |
| Java CUP y runtime | 11b | JAR originales de `dist/lib/` |
| NetBeans AbsoluteLayout | JAR original, sin versión explícita en el nombre | `dist/lib/AbsoluteLayout.jar`, requerido por el formulario histórico |

Para restaurar los dos JAR nuevos, descargar las versiones exactas de Maven Central y verificar sus hashes con el registro. No actualizar el registro para aceptar una descarga que no coincida sin revisar el cambio.

- [FlatLaf: configuración y documentación oficial](https://www.formdev.com/flatlaf/)
- [RSyntaxTextArea: documentación oficial](https://bobbylight.github.io/RSyntaxTextArea/)
- [FlatLaf 3.5.4 en Maven Central](https://repo.maven.apache.org/maven2/com/formdev/flatlaf/3.5.4/)
- [RSyntaxTextArea 3.5.4 en Maven Central](https://repo.maven.apache.org/maven2/com/fifesoft/rsyntaxtextarea/3.5.4/)
