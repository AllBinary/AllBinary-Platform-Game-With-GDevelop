# Oberon+ desktop SWT status

This module stages GDGame for Windows and checks the resulting Oberon+ program with the stock OBXMC compiler. The native game is still incomplete.

## Inputs

Run GDGenerator with `-language=Oberon` for the current Mini Space Invaders graph. The desktop manifest selects the generated game files and the shared SWT, platform, runtime and JBox2D providers in classpath order. The compiler verifies staged bytes, reads the Java class and field indexes, and generates a single `jprogram.obx` with checked array access. The entry class is `NativeBareMain`.

The current verification uses a scratch copy of 241 freshly converted Java runtime modules and the existing `allbinary_java.obx` core. Those runtime modules still require deployment to the shared runtime project. Install the current JavaAsXmlToLanguageLibrary artifact before relying on its alias index. The older local artifact contained 71 aliases, while the current converter supplied 80.

## Build check

Use Windows x64, a JDK with Java 11 source support, the shared LLMToolsJavaLibraryM project, stock OBXMC, and MinGW-w64. Set `$output` to a fresh directory under the Oberon scratch root and `$silentWavs` to a directory containing nine verified zero-signal clips. Run the following command from this module.

~~~powershell
mvn.cmd -o "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
~~~

The compile phase stages the selected providers and assets. The prepare-package phase generates the program. The package phase checks compiler diagnostics in `silent-application/oberon/obxmc.log` because OBXMC can report errors with a zero exit status. MinGW can link the stock generated C only after translation succeeds.

## Verification on December 30, 2026

The Windows candidate selected 4,094 byte-verified source files and generated a 737,671-line program with 4,980 classes. The resolver found no missing classes or unresolved methods. Seven ambiguous field names and 55 overload warnings remain. The desktop runtime comparison found 10 missing and 25 changed modules in the installed runtime relative to the isolated candidate.

Stock OBXMC reported four incompatible assignments and emitted no C. All four are in the shared dungeon library. The reported line numbers wrapped by 524,288 lines in this module.

| Reported line | Joined line | Provider | Failure |
| --- | --- | --- | --- |
| 123884 | 648172 | BSPLeaf | The foreach loop assigns a generic object to a typed array variable. |
| 124321 | 648609 | Tunneller | NULL_HASHSET is declared as an array but initialized with ABHashSet. |
| 124383 | 648671 | Tunneller | checkpointSet has the same type mismatch. |
| 124384 | 648672 | Tunneller | primeCheckpointSet has the same type mismatch. |

These providers need regeneration from their own Java and XML sources. No game executable was produced, so controls and performance remain unverified.

## Native integration

A separate Windows test compiled an Oberon+ external definition against the existing AllBinary SWT handle bridge. The statically linked MinGW test called the real SWT `GetDoubleClickTime` export on a Cygwin-free PATH.

The game still contains 1,819 SWT native methods that throw an unsupported-operation exception. These calls need bindings for fields, arrays, callbacks, resources and thread dispatch. The build checks for missing bindings before publishing a native executable. The legacy workflow that modified compiler sources and emitted C is excluded.
