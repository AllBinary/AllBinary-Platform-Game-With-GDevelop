# GDGame on Windows with Elixir and SWT

GDTool accepts `-language=elixir`. It reads the GDevelop project and uses the
`Ex.xsl` stylesheets to generate the scene sources in the `ElixirM` modules.
An Elixir scene file can define several modules, including the nested classes
that the Java converter emits as separate files. The reference comparison
includes those definitions in the same order as the stylesheet.

The application uses `GDGameDesktopMIDlet` for the desktop entry point and
`GDGameMIDlet` for the game base. The manifest selects the shared SWT, Elixir,
JSON and JBox2D providers plus the lazy image cache and its progress screen.

Run `mvn package` from this directory. The POM uses the installed Windows
Erlang/OTP, Elixir, JDK and MinGW-w64 toolchains. Override `erlang.home`,
`elixir.lib` and `compiler` if they are installed elsewhere. The output goes
to `target/application` by default. Set `-Ddesktop.build=<directory>` for
a separate test package. Use a fresh directory after changing module names
so older BEAM files cannot shadow the new providers.

The regular launch goal is `mvn exec:exec@run-swt-application`. It uses the
packaged audio. For muted tests, use a separate resource tree with silent
copies of every WAV, including the shared sound archive. The `game.wavs`
property selects the game clips only. Measure startup independently of
movement, firing, scoring and restart at 1280 × 720.
