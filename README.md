# NotaScript 2.2

Compilador musical en Java Swing, JFlex y Java CUP. La modernización mantiene el motor del compilador y los archivos `.ns`, `archivo.txt` y `NotaScript_Output.asm`.

## Compilar y ejecutar

Requiere **JDK 21 o superior** con `java`, `javac` y `jar` en PATH. No se necesitan Maven, Ant ni descargas para compilar después de clonar: las dependencias están incluidas en `lib/`.

```powershell
./build.ps1 -Check
./build.ps1 -Generate -Check # Regenerar JFlex/CUP con las versiones incluidas
./build.ps1 -Run
# También, después de compilar:
java -jar out/comp.jar
```

Distribuir `out/comp.jar` **junto con** `out/lib/`. Ejecutar desde una carpeta con permiso de escritura: el compilador conserva sus salidas relativas `archivo.txt` y `NotaScript_Output.asm`.

En NetBeans, abrir el proyecto existente y usar **Limpiar y construir** o **Ejecutar proyecto**. `nbproject/project.properties` usa rutas relativas a `lib/`; las bibliotecas no dependen de una instalación particular de NetBeans. La compilación Ant conserva `dist/comp.jar` y `dist/lib/`.

`RutaLexer.java` regenera los analizadores en `src/comp`, sin rutas de otro equipo ni movimiento manual de archivos. `-Generate` falla si la gramática tiene errores/conflictos inesperados; la gramática 2.2 genera cero conflictos. Los Java generados se incluyen en el proyecto para que la compilación normal y NetBeans funcionen sin regenerarlos en cada ejecución.

## Multipista, polifonía e instrumentos en 2.2

El estado de NotaScript 2.1 se respaldó antes de comenzar en el commit **`1bd4bd9`**. Se conservan Swing, F6 y Mayús+F6, los programas anteriores y su generación ASM compatible.

```text
seccion: Cancion {
    tempo 120;

    pista melodia instrumento piano {
        tocar(DO5, negra);
        tocar(MI5, negra);
        tocar(SOL5, blanca);
    }

    pista bajo instrumento bajo_electrico {
        tocar(DO2, blanca);
        tocar(SOL2, blanca);
    }

    pista armonia instrumento cuerdas {
        acorde(DO4, MI4, SOL4, blanca);
        acorde(FA4, LA4, DO5, blanca);
    }
} fin
```

Cada pista comienza en **0 ms** y tiene su propio reloj. `tocar`, `acorde` y `silencio` avanzan únicamente ese reloj: un silencio en el bajo no retrasa la melodía. La duración de la composición es la mayor duración de sus pistas, no su suma.

`acorde(nota1, nota2, ..., duracion);` admite de 2 a 128 notas/frecuencias y una duración final en ms o figura. Todas sus voces comparten inicio y duración. Los unísonos repetidos dentro de un acorde se unifican para evitar `noteOff` conflictivos. La polifonía audible máxima también depende del sintetizador/soundbank. Las antiguas declaraciones `acorde nombre(...)` se conservan como declaraciones y no se convierten automáticamente en reproducción.

### Instrumentos y canales

| Nombre del lenguaje | Programa interno Java (0–127) | General MIDI (1–128) |
| --- | --- | --- |
| `piano` | 0 | 1, Acoustic Grand Piano |
| `guitarra` | 24 | 25, Acoustic Guitar (nylon) |
| `bajo_electrico`, alias `bajo` | 33 | 34, Electric Bass (finger) |
| `cuerdas` | 48 | 49, String Ensemble 1 |
| `sintetizador` | 80 | 81, Lead 1 (square) |

El instrumento se selecciona mediante `PROGRAM_CHANGE` al comienzo de la pista. Cada pista recibe **un canal exclusivo**, aunque comparta instrumento con otra; no hay cambios de programa o apagados de notas cruzados. El canal General MIDI 10, índice Java **9**, queda reservado y no se utiliza. Por tanto, esta versión admite **15 pistas melódicas**, con un diagnóstico explícito si se agotan los canales. No se implementa aún percusión.

La pista predeterminada usa el timbre de onda cuadrada anterior (programa 80). Si conviven instrucciones musicales fuera de `pista` y pistas explícitas, la predeterminada comienza también en 0 ms y cuenta para el límite de 15. Una sección que solo configura variables/tempo y declara pistas no consume un canal adicional de configuración.

Referencias: [General MIDI, MIDI Association](https://midi.org/general-midi), [Sequence](https://docs.oracle.com/en/java/javase/21/docs/api/java.desktop/javax/sound/midi/Sequence.html) y [Sequencer](https://docs.oracle.com/en/java/javase/21/docs/api/java.desktop/javax/sound/midi/Sequencer.html).

### Variables, tempo y control de flujo

- Las pistas se declaran directamente dentro de la sección; no se anidan ni se declaran dentro de ciclos, condiciones u otros bloques.
- Una pista captura **los valores globales y el BPM vigentes en su punto de declaración**. Los cambios globales posteriores afectan únicamente a las pistas declaradas después.
- Cada ejecución de pista tiene una copia independiente de ese estado. Sus asignaciones no cambian las otras pistas ni las variables de la sección.
- Las variables declaradas dentro de una pista son locales y pueden repetir nombres usados por otra pista. Los temporales y saltos del compilador siguen siendo únicos.
- `tempo` dentro de una pista afecta únicamente a sus propias figuras, sin cambiar los tiempos de otras pistas.
- `repetir`, `mientras`, `si_`/`sino`, `segun`, `romper` y `continuar` siguen ejecutándose desde los cuádruplos. Se conserva la limitación anterior de `continuar` en `repetir`, documentada más abajo.
- `pista`, `instrumento` y los nombres de instrumentos siguen siendo identificadores léxicos contextuales: no invalidan variables anteriores con esos nombres. `melodia` se admite como nombre de pista pese a ser una palabra musical anterior.

### Motor y representación intermedia

El parser emite `PISTA_INICIO(nombre, programa, ambito)`, `PISTA_FIN` y `ACORDE(operandos_de_notas, ms)`, conservando los cuádruplos de ritmo 2.1. `TablaSimbolos` identifica las variables locales con direcciones internas que no pueden colisionar con identificadores escritos en el lenguaje.

`ProgramaMusical` divide el C3D por pistas, ejecuta sus ciclos/condiciones en el trabajador y produce una `PartituraMidi` inmutable. Cada `EventoMusical` conserva **pista, inicio en ms, duración, nota, instrumento y canal**. Las capturas de declaración evitan depender del orden de evaluación de los cuerpos de las pistas.

`PartituraMidi` construye una `javax.sound.midi.Sequence` con una pista de transporte y un `Track` por pista musical. El transporte usa 1000 ticks por negra a 60 BPM: un tick equivale a un ms. Los BPM musicales ya se resolvieron por pista; no se añaden cambios globales MIDI que alteren accidentalmente las demás voces. Los `noteOff` se colocan antes de un nuevo ataque de la misma tecla en el mismo instante.

`ReproductorMidi` utiliza **un solo `Sequencer` por reproducción**, creado desconectado mediante `MidiSystem.getSequencer(false)`. Su `Transmitter` se conecta exclusivamente al receptor del sintetizador Java Sound interno. No se abre un hilo por pista ni se conectan puertos MIDI físicos. La planificación, las esperas y el cierre de los dispositivos ocurren fuera del EDT.

Detener cancela la preparación/reproducción, libera el pedal, envía `allNotesOff` y `allSoundOff` a todos los canales y bloquea mensajes tardíos antes de cerrar secuenciador, transmisor, receptor y sintetizador. La finalización natural, los errores y el cierre de la ventana también liberan los recursos.

Para conservar la compatibilidad, los programas monofónicos anteriores con ciclos o `leer()` mantienen el flujo incremental 2.1, que admite reproducción indefinida e interacción durante su ejecución. Los programas lineales sin pistas usan una pista MIDI predeterminada. Los programas nuevos con pistas/acordes se preparan como una partitura finita; sus entradas `leer()` se solicitan durante esa preparación, antes de empezar el audio.

La preparación es cancelable y se limita a **100000 eventos en total, 24 horas por pista y un millón de instrucciones ejecutadas por pista**, para detectar ciclos que no terminan y evitar crecimiento ilimitado de memoria. Un programa multipista que exceda esos límites recibe un diagnóstico; no se inicia una partitura parcial. No hay dispositivos externos, grabación, efectos configurables ni piano roll.

El optimizador conserva intacto el C3D multipista/polifónico hasta disponer de análisis de flujo por pista; mantiene sus optimizaciones anteriores para los programas monofónicos.

### Compatibilidad ASM y demostraciones

Los programas con `pista` o reproducción `acorde(...)` necesitan MIDI. F5 y el botón ASM muestran un diagnóstico específico de incompatibilidad con PC Speaker, **sin borrar ni sobrescribir un ASM existente** y sin invalidar la compilación del programa. La validación también está en `GeneradorASM`, antes de abrir el archivo, para proteger a quienes usan el generador sin la interfaz. Los programas monofónicos anteriores conservan su salida 8086.

- [MultipistaDemo.ns](MultipistaDemo.ns): melodía en piano, bajo eléctrico y acordes en cuerdas; incluye ciclos, condición, silencios y variables locales con nombres repetidos.
- [Megalovania_multipista.ns](Megalovania_multipista.ns): adaptación independiente del MIDI proporcionado. Conserva las **795 notas melódicas y 1174 del bajo**, con inicios y duraciones verificados, en cuatro pistas (piano, bajo y dos voces de cuerdas). Los acordes del bajo se reproducen simultáneamente. Dura **158609 ms**. Se reasignan timbres y se omite la percusión, dinámica y efectos.
- `Megalovania.ns` y `Megalovania_completa.ns` se conservan sin reemplazarlos.

Los archivos principales modificados en 2.2 son `sintax.cup` y analizadores generados, `Lexer.flex`, `lexerCUP.flex`, `TablaSimbolos.java`, `Cuarteto.java`, `GeneradorC3D.java`, `GeneradorASM.java`, `ProgramaMusical.java`, `ReproductorMidi.java`, `IDE.java`, `NotaScriptWorkspace.java`, `NotaScriptTokenMaker.java` y `build.ps1`. Se añaden `InstrumentosMidi.java`, `PartituraMidi.java`, las composiciones, `MultipistaChecks.java`, `MultipistaGuiSmoke.java` y la fixture de regresión `megalovania-2.1.ns`.

## Lenguaje: ritmo y tempo en 2.1

```text
seccion: Demo {
    tempo 120;
    definir n_re = nota RE octava 4;

    tocar(n_re, 125);
    tocar(n_re, 250);
    silencio(250);
    tocar(n_re, negra);
    silencio(corchea);

    // Compatibilidad: siempre 250 ms, aunque cambie el tempo.
    tocar(n_re);
    silencio;
} fin
```

`re`/`RE` ya es una nota, por eso se utiliza `n_re` como identificador. `fin` sigue siendo obligatorio. [RitmoDemo.ns](RitmoDemo.ns) incluye los valores 125, 250, 500 y 1000 ms, las cinco figuras y las llamadas antiguas. [Megalovania.ns](Megalovania.ns) se conserva como composición editable del usuario; el ejemplo original de cuatro frases y 8500 ms se fija en las pruebas de regresión.

| Instrucción | Comportamiento |
| --- | --- |
| `tocar(nota);` | Duración predeterminada de 250 ms |
| `tocar(nota, ms);` | Nota/frecuencia con duración explícita |
| `silencio;` | Silencio de 250 ms |
| `silencio(ms);` | Silencio con duración explícita |
| `tempo 120;` | Cambia el tempo vigente a 120 BPM |
| `tempo bpm;` | Usa una variable declarada de tipo entero |
| `tocar(nota, negra);` | Convierte la figura según el BPM vigente al ejecutar la instrucción |
| `silencio(corchea);` | Silencio con figura musical |

Las duraciones explícitas aceptan enteros de **1 a 30000 ms**, variables enteras y expresiones de tipo entero, por ejemplo `tocar(n_re, 100 + 25);`. Las figuras también se pueden guardar: `definir figura = negra; tocar(n_re, figura);`. No se suman figuras con operadores aritméticos. Un literal fraccionario, booleano, cadena, nota usada como duración, nombre desconocido o valor fuera de rango produce un diagnóstico; los valores calculados se validan al ejecutarse. La aritmética general conserva sus palabras de 16 bits y sus reglas anteriores.

El tempo acepta **20 a 400 BPM**; comienza en **120 BPM** en cada ejecución. Se conservan los nombres anteriores `tempo adagio;`, `tempo andante;` y `tempo allegro;`, ahora con valores explícitos de 60, 90 y 120 BPM respectivamente. Para calcular un BPM, calcular primero una variable entera y utilizar `tempo variable;`.

| Figura | Pulsos de negra | Duración a 120 BPM |
| --- | --- | --- |
| `redonda` | 4 | 2000 ms |
| `blanca` | 2 | 1000 ms |
| `negra` | 1 | 500 ms |
| `corchea` | 1/2 | 250 ms |
| `semicorchea` | 1/4 | 125 ms |

La fórmula es `60000 × pulsos / BPM`, redondeada al milisegundo más cercano en ambos motores. Así, una semicorchea a 240 BPM dura 63 ms. **BPM solo afecta a las figuras**: los milisegundos explícitos y las llamadas antiguas conservan su duración. Un cambio de tempo dentro de una rama o ciclo se aplica únicamente si se ejecuta esa instrucción.

Las figuras se tokenizan como identificadores y el análisis semántico las reconoce como constantes si no hay un símbolo declarado con ese nombre. Por ejemplo, `definir negra = 125; tocar(n_re, negra);` conserva su significado de variable y espera 125 ms. Esto evita reservar nuevas palabras que rompan programas anteriores. El editor resalta esos nombres como figuras orientativas; el compilador decide si son constantes o variables.

No se añaden puntillos, ligaduras ni compases efectivos. El valor `375` del ejemplo de Megalovania es una duración explícita en ms y permanece fijo si se cambia su BPM. La sintaxis anterior `nota ... tiempo 1/8` sigue compilando como descriptor heredado: no cambia el contrato de 250 ms de `tocar(nota);`. Para controlar el ritmo se utiliza el segundo argumento de `tocar`.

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
- `TOCAR` y `SILENCIO` usan su duración individual en milisegundos. Si el cuádruplo no tiene duración, conservan 250 ms. `TEMPO` cambia el BPM y `DURACION_FIGURA` calcula milisegundos en el momento de ejecución. MIDI y ASM utilizan el mismo contrato de `RitmoMusical.java`.
- El intérprete ejecuta asignaciones, operaciones aritméticas/lógicas, etiquetas, saltos y condiciones. Los ciclos se ejecutan incrementalmente: no se expanden en una lista que pueda agotar la memoria o impedir Detener. Se comprueba la cancelación en cada instrucción, incluso en ciclos sin sonido.
- La memoria numérica sigue la salida 8086: palabras de 16 bits, división entera sin signo y comparaciones ordenadas con signo. Se utilizan cuádruplos originales para preservar el flujo de control, sin depender de la propagación de constantes del optimizador.
- `leer()` abre una entrada no modal en Swing y el trabajador espera la respuesta. Acepta enteros para los cálculos y decisiones; cancelar o Detener cancela la reproducción. `MOSTRAR` no produce audio ni altera el flujo: el panel sigue mostrando los diagnósticos de compilación/reproducción.
- `ReproductorMidi.java` posee el hilo y el dispositivo; `EntradaReproduccion.java` coordina las entradas cancelables; `IDE.java` conecta estos servicios a los botones de `NotaScriptWorkspace.java`. Las actualizaciones visuales se publican en el EDT y se descartan estados tardíos de reproducciones anteriores.

### Límites heredados del C3D

La reproducción 2.2 de `acorde(...)` conserva sus voces como eventos simultáneos. Las antiguas declaraciones con nombre `acorde nombre(...)` o `melodia nombre { ... }` siguen siendo metadatos y no se reproducen automáticamente; para tocar se utilizan las instrucciones de reproducción explícitas.

El C3D actual de **`continuar` dentro de `repetir`** salta al inicio antes de decrementar el contador; ese programa puede quedar en un ciclo infinito. MIDI conserva los saltos emitidos por el compilador y permite cancelarlo con Detener. Corregir ese comportamiento también en ASM requeriría cambiar la generación de control de flujo original, fuera de esta incorporación del segundo motor. `continuar` en `mientras`, `romper`, ciclos anidados, `si_`/`sino` y `segun` se verifican con programas reales en las pruebas.

## Organización de la migración

1. **Dependencias:** JAR fijados en `lib/`, referencias relativas en NetBeans y construcción independiente con `build.ps1`.
2. **Editor y tema:** `NotaScriptTokenMaker.java` y `NotaScriptTheme.java`. Se retira el coloreado por `StyledDocument`; el documento de RSyntaxTextArea gestiona edición, estilos y offsets.
3. **Distribución y eventos:** `NotaScriptWorkspace.java` contiene el diseño moderno. `IDE.java` conserva los manejadores y añade estado, detección de cambios mediante `DocumentListener` y carga sin marcar cambios pendientes. `Directorio.java` usa esa carga al abrir/nuevo.
4. **Diseñador NetBeans:** en `IDE.java` y `IDE.form` solo se sincroniza el tipo del componente `jtpCodigo` con RSyntaxTextArea. El diseño absoluto histórico sigue en el formulario para conservar sus eventos; en ejecución se sustituye por el panel moderno, fuera de `initComponents`. El diseñador mostrará el diseño histórico. Para modificar el diseño final, editar `NotaScriptWorkspace.java`, no el bloque generado.

### Cambios de compilación en 2.1

| Archivo | Cambio |
| --- | --- |
| `Lexer.flex`, `lexerCUP.flex` | Figuras contextuales, sin añadir tokens globalmente reservados |
| `sintax.cup` | Nuevas aridades de tocar/silencio, validación de tipos/rangos, BPM y figuras |
| `Lexer.java`, `LexerCup.java`, `sintax.java` | Regenerados con JFlex/CUP; `sym.java` se regenera y mantiene los mismos terminales |
| `RitmoMusical.java` | Contrato compartido de límites, figuras y redondeo |
| `Cuarteto.java` | Documentación del contrato de ritmo del C3D |
| `GeneradorC3D.java` | Propaga el argumento de duración; desactiva la sustitución global de constantes en programas con ritmo y saltos, donde no se conoce si una asignación se ejecutó |
| `ProgramaMusical.java` | Ejecuta BPM, conversión de figuras y duraciones variables |
| `RitmoASM.java`, `GeneradorASM.java` | Temporización 8086, cálculo de figuras, validaciones y apagado ante fallos |
| `RutaLexer.java`, `build.ps1` | Regeneración portátil y pruebas ampliadas |
| `IDE.java`, `NotaScriptWorkspace.java`, `NotaScriptTokenMaker.java`, `NotaScriptTheme.java` | Versión 2.1, estado y resaltado de figuras; se conserva la distribución visual y los atajos |
| `RitmoDemo.ns`, `Megalovania.ns`, `tests/` | Ejemplos, regresión y validación del nuevo ritmo |

El contrato usa `TOCAR arg1=nota/frecuencia arg2=ms`, `SILENCIO arg2=ms`, `TEMPO arg1=BPM`, y `DURACION_FIGURA arg1=unidades resultado=temporal`. Las unidades son semicorcheas: 1, 2, 4, 8 y 16. La conversión produce `(15000 × unidades + BPM/2) / BPM` con división entera. Las duraciones vacías siguen significando 250 ms. No se modifica el formato de los archivos `.ns` ni el nombre de la salida ASM.

### Esperas ASM 8086

Los programas con ritmo incluyen palabras de 16 bits para BPM y milisegundos, con nombres internos que evitan colisiones con símbolos del usuario. `RETARDO` multiplica los ms por 1000 con `MUL` y pasa el intervalo completo de 32 bits en `CX:DX` a BIOS `INT 15h/AH=86h`. No se truncan 1000 ms a un registro de 16 bits. El cálculo de las figuras también utiliza `DX:AX` y el mismo redondeo de MIDI.

Se validan los valores dinámicos antes de usarlos. Los saltos condicionales de soporte son locales, con trampolines para destinos lejanos, compatibles con instrucciones 8086. Si BIOS devuelve CF indicando fallo, se apaga el PC Speaker, se muestra un mensaje y se termina con código 1; no se sigue tocando a velocidad errónea ni se usa un retardo de CPU sin calibrar.

Esta función BIOS necesita un BIOS/emulador compatible; su precisión depende del equipo y suele rondar 1 ms, según la [documentación del fabricante](https://download.epson-europe.com/pub/electronics-de/card-pc/general/dbios-e.pdf). Los ms son intervalos solicitados, no una garantía de precisión de hardware. La reproducción MIDI de Windows sigue siendo independiente del soporte BIOS. Los programas antiguos sin operaciones de ritmo conservan su rutina y salida ASM anterior.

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

`build.ps1 -Check` también ejecuta `MidiChecks` sin requerir audio: conserva el ejemplo anterior en `tests/fixtures/megalovania-2.0.ns` y verifica sus 40 notas y sus 250 ms, alteraciones, octavas, control de flujo, entradas y cierre de recursos. `RitmoChecks` verifica los valores 125/250/500/1000 ms, silencios, cinco figuras, redondeo, límites, cambios de BPM en ciclos/ramas, equivalencia entre C3D original/optimizado, errores y Detener durante una nota de 30 segundos. Las 40 notas y 8500 ms del ejemplo 2.1 se fijan en `tests/fixtures/megalovania-2.1.ns`, para que editar la composición de trabajo no rompa las pruebas anteriores.

`MultipistaChecks` verifica dos/tres pistas simultáneas, GM con índices cero, acordes de tres/cuatro voces, BPM independientes, capturas de declaración, variables locales y globales aisladas, silencios, ciclos/condiciones, 15 canales disponibles, rechazo al agotarlos, notas repetidas, `Sequencer` real con salida de prueba, Detener y conservación del ASM existente.

Prueba gráfica y audio interno real de 2.2 (después de `./build.ps1 -Check`):

```powershell
$projectPath = (Get-Location).Path
New-Item -ItemType Directory -Path .validation/multipista-gui -Force | Out-Null
Push-Location .validation/multipista-gui
try {
    java -cp "$projectPath/.validation/tests;$projectPath/out/classes;$projectPath/lib/*" comp.MultipistaGuiSmoke "$projectPath"
} finally { Pop-Location }
```

Se comprobaron tres programas/instrumentos, 22 ataques de nota, acordes simultáneos, respuesta de Swing, parada de todas las voces y el diagnóstico ASM desde el IDE. Se guarda `notascript-2.2.png` en la carpeta aislada. La versión multipista de Megalovania se verificó contra los eventos del MIDI de origen: **1969 notas coinciden en pista, altura, inicio y duración**, tanto en C3D original como optimizado, y la Sequence dura los mismos 158609 ms.

Para repetir la prueba con **audio real** en Windows (se escuchará la composición):

```powershell
$projectPath = (Get-Location).Path
New-Item -ItemType Directory -Path .validation/midi-gui -Force | Out-Null
Push-Location .validation/midi-gui
try {
    java -cp "$projectPath/.validation/tests;$projectPath/out/classes;$projectPath/lib/*" comp.MidiGuiSmoke "$projectPath"
} finally { Pop-Location }
```

Esta prueba usa el sintetizador real, registra los `noteOn`/`noteOff` para comprobar orden y duración, mide notas y silencios de 125/250/500/1000 ms con tolerancia al planificador, la respuesta de Swing y Detener, las entradas de `leer()`, reinicio y cierre de ventana durante la reproducción. También comprueba que MIDI conserve un ASM existente. Guarda `notascript-midi.png` en la carpeta aislada.

`RitmoChecks` genera `.validation/ritmo/{demo,control,collision,megalovania}.asm`. Se validaron con **JWasm 2.20**, modo 8086 estricto (`-0 -Zne`): cuatro archivos, cero errores y cero advertencias. Para repetir el ensamblado, obtener el ejecutable de la [versión oficial](https://github.com/Baron-von-Riedesel/JWasm/releases/tag/v2.20) y ejecutar:

```powershell
Get-ChildItem .validation/ritmo -Filter '*.asm' | ForEach-Object {
    & 'ruta/al/JWasm.exe' -nologo -0 -Zne ('-Fo' + $_.FullName + '.obj') $_.FullName
    if ($LASTEXITCODE -ne 0) { throw 'Falló el ensamblado 8086.' }
}
```

JWasm se utiliza solo para la validación y no es una dependencia de NotaScript. Ensamblar verifica la validez del código; no sustituye probar el BIOS/PC Speaker en el emulador o equipo de destino.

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
