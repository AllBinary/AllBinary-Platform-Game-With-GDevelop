# GDGame on Windows with ASM and SWT

Keep `ProgressLazyJ2MEJavaLibraryAsmM` paired with `ImageCacheLazyJ2MEJavaLibraryAsmM` in `desktop-sources.txt`. This keeps the loading screen active until the player and enemy sprites are ready for the first round. For performance comparisons, record the time to `Intermission End` separately and start measuring gameplay after that message.

Use the registered ASM libraries and generate the current game from GDTool with `-language=Asm`. Game-specific sources come from the ASM XSL. The desktop provider list selects the matching shared ASM runtime, SWT implementation, map, JSON and JBox2D projects.

When regenerating Java-derived support or comparing the direct XSL output, include the XML roots for `AllBinaryJ2MELibraryM` and `J2MEUtilJavaLibraryM` in the ASM type index. The game layer factories need the integer return types of `Rectangle.getWidth()` and `Rectangle.getHeight()` to calculate scaled collision rectangles. `DesktopReferenceBatch` includes these roots for a GDGame source tree.

Build with `mvn package` from this project. The POM uses the Visual Studio x64 toolchain, CMake and NASM. Set `desktop.vc`, `desktop.compiler`, `asm.c.compiler` and `asm.linker` for a different local toolchain. Set `-Ddesktop.build=<absolute directory>` on both build and run commands for a separate output directory.

Use `mvn exec:exec@run-swt-application` to launch the packaged game. The executable is `application/native/GDGameAsm64.exe` under the build directory. A direct launch uses `application/resources` as the working directory with `SWT_LIBRARY_PATH` pointing to `application/native`.

For muted tests, build in a fresh directory with `-Psilent-test -Dsilent.wavs=<directory>`. Supply silent clips matching the nine game WAV names and set `ALLBINARY_TEST_MUTE_AUDIO=1` and `ALLBINARY_AUDIO_MUTE=1` for the test process. The test profile excludes the common sound archive's ordinary WAV files.

