# GDGame on Windows with Gleam and SWT

Run GDTool with `-language=gleam` for the current GDevelop project before
packaging. GDTool reads the JSON and the Gleam stylesheets. The native
project selects the generated scenes and shared libraries through
`desktop-sources.txt`. Keep the lazy image cache and lazy progress screen
together so the ship and fleet are available when play starts.

Use `mvn package` here. The POM reads `gleam.home`, `erlang.home` and
`compiler` for the Gleam, Erlang/OTP and MinGW-w64 installations. The
tested Gleam executable has a 64 MiB stack reservation. The stock 1 MiB
reservation can be insufficient for the largest event modules.

The desktop build uses `compile-package --no-beam` and compiles the
resulting Erlang sources one at a time. Each compiler process exits before
the next one starts. This bounds memory consumption and checks every
selected module, including the runtime bindings. The native directory
contains the SWT DLLs, the two native bindings and their libffi dependency.

The normal application launch goal is `mvn exec:exec@run-swt-application`.
For a muted test, select a separate output directory with
`-Ddesktop.build=<directory>` and specify `-Psilent-test` and
`-Dsilent.wavs=<directory>` when packaging. Supply silent PCM clips named
for the game's WAV resources and set `ALLBINARY_AUDIO_MUTE=1` on launch.
