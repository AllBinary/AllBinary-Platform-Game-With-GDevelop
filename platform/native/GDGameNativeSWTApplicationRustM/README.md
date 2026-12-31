# Rust desktop SWT game

The Maven compile phase stages the generated game, shared Rust sources, SWT and game assets. The package phase invokes Cargo. The current desktop port is in progress. Its source selection has been verified, but the generated game does not yet pass Cargo check.

The manifest also selects the private `workrust/j2me/GDDesktopSupportRsM` project for map operations on game object references. Keep that project alongside the other shared Rust providers. The converted date methods use the existing Rust calendar, which currently computes fields in UTC. Local-time parity is unverified.

The JBox2D sources come from the sibling Rust project under `working_thirdpartyrust/physics/jbox2d`. RustJBox2D converts the production parser XML from the Java Maven library, excluding the GWT emulation sources in its compiler exclusions. The game package includes the library's license in `resources/licenses/jbox2d`.

Use a JDK with Java source-file launch, Rust stable for Windows x64 MSVC, the shared Rust platform projects and installed SWT library. Use a fresh absolute directory for `$output`. For a muted staging test, set `$silentWavs` to a directory containing the nine matching PCM WAV files with zero-amplitude samples.

~~~powershell
mvn.cmd "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" compile
~~~

When rebuilding the shared SWT library separately, set `-Drust.extern.rlib.dir` to its output folder. The staging tool copies the selected sources and build script unchanged. The Rust converter emits the conditional access used by desktop callbacks. The desktop build reads the external crate source paths as data in `desktop-extern-paths.txt`.
