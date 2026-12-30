# GDGame on Windows with Racket and SWT

Generate the game from GDTool with `-language=Racket`. Build this project with
a JDK, Maven and Windows Racket CS. The default executable is
`C:/Racket/Racket.exe`. Set `-Dracket.executable=<path>` to use a different
installation.

Run `mvn package` and then `mvn exec:exec@run-swt-application` from this
directory. Set `-Ddesktop.build=<absolute directory>` on both commands to
select a separate output location. The launcher runs from the packaged
`resources` directory with `SWT_LIBRARY_PATH` pointing to the sibling
`native` directory.

`desktop-sources.txt` lists module providers in precedence order. The
staging tool copies the first owner of each relative Racket module and
compares the staged bytes against that owner. The package contains
`racket/providers.tsv` for tracing each module to its source.
`racket/unresolved.tsv` reports potential missing literal paths, including
lazy imports that a particular game may never use. Maven compiles the
entry and launcher. Racket caches the remaining modules as they load,
so the first launch takes longer. Use a fresh output directory if a
module was removed.

For a muted test, supply `-Psilent-test -Dsilent.wavs=<directory>` on
both commands. The directory must contain silent PCM WAV files matching
all nine clip names. This profile creates a separate `silent-application`
folder.
