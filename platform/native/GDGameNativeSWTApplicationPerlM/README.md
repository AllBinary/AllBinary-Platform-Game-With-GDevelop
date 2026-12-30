# Perl desktop SWT game

Run GDGenerator with `-language=Perl` from GDToolJavaLibraryM. The templates are for the current Mini Space invaders layouts and event graph. Review the templates after changing the event structure.

Build on Windows with Strawberry Perl 5.42, JDK 26, Maven, the shared AllBinary Perl runtime, platform archives, and sibling GDGamesP and platform checkouts. The first provider for each Perl module is used. The application packages generated .pl sources as .pm modules with their contents unchanged. Select a fresh absolute output path in PowerShell.

~~~powershell
mvn.cmd -o "-Ddesktop.build=$output" package
mvn.cmd -o "-Ddesktop.build=$output" exec:exec@run-swt-application
~~~

To test silently, supply `-Psilent-test "-Dsilent.wavs=$silentWavs"` to both commands. All nine 16-bit PCM clips must be silent and have the game resource names. Click the canvas before testing keyboard controls.
