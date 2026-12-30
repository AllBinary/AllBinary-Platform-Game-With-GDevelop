# GDGame native SWT for Go

The Maven project uses the generated Go modules in the sibling platform
repositories. The `copygo` entries in `pom.xml` identify each owner and
its compiled Go package. A source that moved into `game/ag` during
conversion is copied there even when its Java source lives elsewhere.
The provider list determines the build directory suffix so that a
changed list cannot inherit stale modules from an older list.

Publish the desktop conversion, including deferred static accessors and
virtual method dispatch, before packaging the game. Keep module names and
the package destinations in the POM synchronized with that conversion.
Maven copies the published files unchanged. The Go registry generator
emits the constructors, receiver and static callbacks separately.

## Windows smoke test

Use a native Windows Go installation, Maven and the same JDK used for the
platform. Run the following commands from the application directory.
Set `$output` to an absolute scratch directory and `$clips` to a directory
containing the nine verified silent WAVs for the game.

~~~powershell
mvn.cmd -o "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$clips" package
mvn.cmd -o "-Ddesktop.build=$output" -Psilent-test "-Dsilent.wavs=$clips" exec:exec@run-swt-application
~~~

The application directory contains `GDGame.exe`, SWT DLLs, the resource
tree and the JBox2D license. Run from that directory on a Windows PATH
without Cygwin. The default compiler settings use two workers and a Go
memory target of 3 GiB.

## Input and timing

Use the arrow keys to move and Space to fire. Click the title screen to
start another round. When testing the default desktop controls, use a
fresh test profile. MicroEmulator restores saved key bindings, including
bindings from earlier builds that used the mobile input mapping.

Compare timing from the first moving ship in the playfield. A round can
end before the intermission log message, leaving a static title screen
in a fixed-delay capture. Measure only the time the ship is visible and
report the number of screen changes per second separately from startup.
