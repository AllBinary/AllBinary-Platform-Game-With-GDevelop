# Native GDevelop SWT application for C23

The application uses the C23 output of the GDGamesP generator and the Windows x64 SWT implementation. Generate the C23 game first. The source tree must contain both generated files and the C23 platform support modules.

Run Maven from this directory with a JDK that supports Java source-file launch, Cygwin GCC with C23 support, GNU Make and the Cygwin zlib development package. Set `$output` to an absolute scratch directory for build output.

```powershell
mvn.cmd "-Ddesktop.build=$output" package
mvn.cmd "-Ddesktop.build=$output" exec:exec@run-swt-application
```

Use `-Dgame.sources=...` to select a complete staged GDGamesP tree. `-Dcygwin.home=...` and `-Ddesktop.jobs=...` select the toolchain and Make parallelism. The executable is `application/GDGame.exe` under the build directory. The run goal selects its resources working directory and native library path.

The POM expects the sibling platform checkouts. The C23 runtime and `GDGameDesktopCompatibilityC23M` live under `workcpp/j2me`. The Java staging tools live under `work/allbinary_src/LLMToolsJavaLibraryM`. The platform JavaParser XML indexes and the installed SWT archive are shared with the other C23 desktop applications.

`desktop-sources.txt` lists package roots and individual source overrides in priority order. The first provider of a package path wins. `desktop-variants.txt` selects SWT translation units to compile locally and exceptions to platform regeneration. The application compiles game sources directly. Platform variants and their desktop adjustments are staged under `application/c23`. The selection report is `selected-sources.tsv`.

Use a fresh build directory after changing the provider list or switching games so stale headers cannot affect a different selection.
