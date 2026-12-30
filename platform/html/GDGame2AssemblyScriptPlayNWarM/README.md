# GDGame PlayN for AssemblyScript

This WebAssembly game runs on the shared PlayN Canvas backend. The entry point lives in `src/main/assembly/main.ts`. The corresponding PlayN game bindings live in `../GDGame2PlayNAssemblyScriptM`.

## Build

Use the project JDK, Maven, Node and AssemblyScript compiler. The compiler defaults to `C:/assemblyscript/node_modules/assemblyscript/bin/asc.js` and can be supplied with `-Dasc=<path>`.

1. Run the GDTool generator from the GDTool project with `-language=AssemblyScript`. Its direct XSL reads the GDevelop game and generates the game-specific sources. The checked support libraries were converted separately from their Java sources.
2. From this directory run `mvn package -DskipPlayNLaunch=true`. The default output is `target/GDGame2AssemblyScriptPlayNWar-2.0.war` and the unpacked static site is `target/site`. Use `-Dweb.build=<absolute path>` to change the build directory.
3. Serve the site over HTTP with `mvn exec:exec@serve -DopenBrowser=false` using the same build directory. Open `http://localhost:8081/` or deploy the WAR to a servlet container.

Use Left and Right to move and Space to fire. Use Space on the title screen to start another round.

## Source selection

The ordered `providers.txt` manifest supplies one implementation per package-relative file. `StagePlayNAssemblyScript` copies each selected file unchanged, writes `providers.tsv` with its origin and emits an import list. The compiler consumes those files directly. The optional Box2D physics pool is outside the selected game, which uses the standard collision handlers.

To update a shared library, run its Java XML conversion outside the WAR build. For the common PlayN libraries, use the converter classpath with `ConvertPlayNAssemblyScript --libraries <workspace> <legacy-assembly-directory> <scratch-output>` and review the results before publishing them with `PublishPlayNAssemblyScript <workspace> <scratch-output> <legacy-assembly-directory>`. The legacy WARs use `--web` for their game-specific Java sources and index the shared Java types. The GDGame WAR uses the pre-generated sources and never invokes the Java converter during packaging.

