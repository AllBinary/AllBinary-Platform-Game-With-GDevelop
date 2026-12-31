# Oberon-2 SWT build status

The Maven compile phase stages the selected modules from `desktop-sources.txt`, copies resources and writes the class and field indexes. For a silent test, select `-Psilent-test` and set `-Dsilent.wavs` to a directory containing silent versions of the game's WAV files. Set `-Ddesktop.build` to an isolated output directory.

The prepare-package phase generates and checks the joined program. It requires the updated shared converter and compatible runtime modules. The language checker alone cannot verify the types in the Component Pascal output. This project does not yet produce a playable Windows executable.

The December 30 candidate used regenerated runtime, map, physics and top-view modules in isolation. Its joined program passed the language checker. Converting the 18 affected game support classes again reduced stock Win64 Ofront+ errors from 174 to 80. The remaining diagnostics comprise 75 incompatible assignments and five operand mismatches. The program also exceeds the compiler's 32,767-procedure limit for a single module. The native build still needs a way to split the output and link the SWT bindings without editing compiler sources or generated C.
