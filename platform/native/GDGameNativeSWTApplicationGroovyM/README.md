# Groovy game with native SWT

From GDToolJavaLibraryM, run org.allbinary.gdevelop.loader.GDGenerator with -language=Groovy. The Groovy XSL templates cover Mini Space invaders with its current two layouts and event structure. They read scene names, object names, timers, instance coordinates, resource lists and sound durations. Changing the event graph requires revisiting the templates.

The desktop application uses Groovy 6.0.0 with JDK 26, the installed Groovy platform and MicroEmulator artifacts, LLMToolsJavaLibraryM, and workgroovy/j2me/GDGameDesktopCompatibilityGroovyM. Set groovy.home when the SDK location differs from the POM. The first provider listed in desktop-sources.txt wins. Set $output to a fresh absolute scratch directory.

~~~powershell
mvn.cmd "-Ddesktop.build=$output" package
mvn.cmd "-Ddesktop.build=$output" exec:exec@run-swt-application
~~~

Add -Psilent-test and "-Dsilent.wavs=$silentWavs" to both commands to run the muted build. Supply a complete set of silent signed 16-bit PCM WAV files matching the game names. The build verifies the files and compiles the NullClip replacement in the silent package only.