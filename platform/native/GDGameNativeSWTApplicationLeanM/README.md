# GDGames desktop SWT for Lean 4

Run GDGenerator from GDToolJavaLibraryM with `-language=Lean`. The direct
stylesheets cover the current Mini Space invaders event graph. Compare a new
reference conversion before using a different graph.

The desktop manifest selects one source file per deployed class owner.
The converter resolves registry names before packaging. The build copies
each Lean module unchanged, checks its bytes and emits the DesktopGame
import list. It stops on duplicate registry keys.

The Windows build uses Lean 4.36, Strawberry's native Windows C compiler,
a JDK for the build utilities, Maven and the existing AllBinary Lean runtime.
Use a fresh absolute scratch output directory. Set `$silentWavs` to a
verified set of the nine silent PCM clips when testing.

~~~powershell
mvn.cmd -o "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" package
mvn.cmd -o "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$silentWavs" exec:exec@run-swt-application
~~~

The optional `lean.objectCache` directory can be shared by builds that
use the same toolchain. The module name includes a source digest. A
runtime fingerprint invalidates stale object entries.

The shared projects `worklean/j2me/J2SECollectionsLeanM` and
`worklean/j2me/J2SESwtImageLeanM` provide queues, identity maps and
opaque SWT image scaling. Keep `ImageScale.lean` ahead of `ImageData.lean`
in the desktop source list so its runtime handler registers first.
Unsupported pixel layouts use SWT's converted implementation.

With the reference-counted Lean runtime, a muted 1280 × 720 test returned
to the title and restarted under the 5,300 MiB per-process limit. After
restart the ship moved in both directions and scored 6. The application
logged a caught `getViewPosition_0` null reference during scene shutdown.
Startup and active gameplay remain slower than the J2SE SWT build.
