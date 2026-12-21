# GDevelop Clojure desktop game with native SWT

From GDToolJavaLibraryM run org.allbinary.gdevelop.loader.GDGenerator with `-language=Clojure` after supplying the game JSON and resources. The direct Clojure stylesheets target the current Mini Space invaders event and object structure. Changes to layouts, sprites or event structure require reviewing these templates. Converted support modules are separate inputs.

The Windows x64 Maven package uses the converted Clojure platform, MicroEmulator and SWT projects listed in `desktop-sources.txt`. First matching provider wins. Desktop adapters reside in `workclojure/j2me/GDGameDesktopCompatibilityClojureM`. The Java packaging launcher lives in JavaAsXmlToLanguageLibraryM. LLMToolsJavaLibraryM supplies ClojureSwtPackage, which links SWT struct overloads and rendering helpers into the application archive.

## Build and run

Use JDK 26, Maven, Clojure tools 1.12.6.1673 and the sibling platform checkouts. Set `$output` to an absolute scratch directory. Override `clojure.tools` if the tools jar is outside C:/clojure.

```powershell
mvn.cmd "-Ddesktop.build=$output" package
mvn.cmd "-Ddesktop.build=$output" exec:exec@run-swt-application
```

For muted testing use a separate output directory and append `-Psilent-test "-Dsilent.wavs=$silentWavs"` to both commands. Supply the nine WAV clips with the same durations and zeroed signed PCM16 samples.

The default build compiles namespaces on demand and can take several minutes to reach gameplay. The optional `aot` Maven profile compiles namespaces and creates a JVM startup cache. Use a fresh scratch directory for each AOT package and enable the same profile at launch. The first trial required 54 minutes to package on the test machine.

