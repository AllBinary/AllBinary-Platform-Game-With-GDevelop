# GDGame on Windows with ASM and SWT

Use the registered ASM libraries and generate the current game from GDTool with `-language=Asm`. Game-specific sources come from the ASM XSL. The desktop provider list selects the matching shared ASM runtime, SWT implementation, map, JSON and JBox2D projects.

Build with `mvn package` from this project. The POM uses the Visual Studio x64 toolchain, CMake and NASM. Set `desktop.vc`, `desktop.compiler`, `asm.c.compiler` and `asm.linker` for a different local toolchain. Set `-Ddesktop.build=<absolute directory>` on both build and run commands for a separate output directory.

Use `mvn exec:exec@run-swt-application` to launch the packaged game. The executable is `application/native/GDGameAsm64.exe` under the build directory. A direct launch uses `application/resources` as the working directory with `SWT_LIBRARY_PATH` pointing to `application/native`.

For muted tests, build in a fresh directory with `-Psilent-test -Dsilent.wavs=<directory>`. Supply silent clips matching the nine game WAV names and set `ALLBINARY_TEST_MUTE_AUDIO=1` and `ALLBINARY_AUDIO_MUTE=1` for the test process. The test profile excludes the common sound archive's ordinary WAV files.

