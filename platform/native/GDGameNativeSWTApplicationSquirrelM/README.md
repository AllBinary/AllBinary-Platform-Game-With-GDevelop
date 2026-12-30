# GDGame on Windows SWT with Squirrel

Run the GDTool generator with `-language=Squirrel` from the GDTool project before packaging. The 321 game outputs come directly from the language XSL. Keep the converted support libraries and the generated files in their respective projects.

From this directory, run `mvn package` with the existing JDK, Maven, CMake, Visual Studio x64 toolchain and AllBinary checkout. The application reads the provider order in `desktop-sources.txt`, builds the native Windows host, and writes the bundle, resources and runtime DLLs under `target/application`. Start the packaged game with `mvn exec:exec@run-swt-application`. Focus the window for keyboard input.

For silent tests pass `-Psilent-test -Dsilent.wavs=<directory>` to both commands. Supply matching zero-PCM WAV files and set `ALLBINARY_TEST_MUTE_AUDIO=1` for the child process. The test profile produces `silent-application`. To keep test output outside the checkout, set `-Ddesktop.build=<absolute scratch path>` on both commands.

The native test verifies window captures, movement in both directions, firing, return to title and restart. On the test machine, four paired muted runs gave a median of 12.95 visible changes per second versus 12.3 for J2SE SWT. Median time to the end of intermission was 11.77 seconds versus 6.66 seconds for J2SE. These measurements reflect the captured window and include system load.
