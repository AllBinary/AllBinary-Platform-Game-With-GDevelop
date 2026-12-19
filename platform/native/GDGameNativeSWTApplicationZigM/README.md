# GDevelop native SWT desktop application for Zig

The desktop generator selects Zig with `-language=Zig`. The generated modules belong beside the converted Zig library projects in GDGamesP. The application reads those sources through `desktop-sources.txt`, with the MicroEmulator SWT implementation and the J2SE Zig runtime selected ahead of fallback implementations.

The current XSL targets the checked-in two-layout game and its event and object structure. Layout positions, node IDs, selected names and variable values are read from the GDevelop input. Changes to object types, counts or event structure can require updates to the templates. Compare a new game against its Java conversion before using it.

## Build

Run `mvn package` from this folder with Zig 0.17 on the path and the sibling AllBinary repositories in place. The executable is installed as `application/bin/GDGameZig.exe` under the Maven build directory. Use `-Ddesktop.build=...` to redirect build output and `-Dgame.sources=...` for an alternate checkout containing all generated and static game modules.

`ZigDesktopImports.java` in the private LLM tools project resolves same-package references, imports and Zig type aliases during packaging. Private desktop source adaptations are loaded from `workzig/j2me/GDGameDesktopCompatibilityZigM`. The build expects the J2SE SWT application resources including generated PNG files and six native SWT libraries.

## Muted comparison

Use `mvn -Psilent-test "-Dsilent.wavs=PATH_TO_ZERO_PCM_CLIPS" package` with all nine WAV files encoded as silent signed PCM16. The profile checks each clip and stages disabled waveOut and SWT alert bindings. Its isolated application folder is `silent-application`. The launch goal is `exec:exec@run-swt-application` from the same profile. For automated comparisons use the game-window-only probe with this directory's `resources` as the working directory and `native` on the child process path and in `SWT_LIBRARY_PATH`.