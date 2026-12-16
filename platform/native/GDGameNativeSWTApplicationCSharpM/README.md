# Native GDevelop SWT application for C#

Generate the game first with `org.allbinary.gdevelop.loader.GDGenerator -language=cs` from `GDToolJavaLibraryM`. Build on Windows x64 with the .NET 9 SDK. Start in this directory so MSBuild reads `Directory.Build.rsp` for the entire project graph.

```powershell
dotnet build .\GDGameNativeSWTApplicationCSharp.csproj --configuration Release
```

`GDGameSourceRoot` can point to a complete staged GDGamesP source tree containing the C# modules and generated files. The project definitions and desktop dependencies still come from the checkout. `AllBinaryDesktopBuildDirectory` routes intermediates and binaries for all projects into a separate directory.

The launcher uses the J2SE SWT application resources, its prepared shared images, the MicroEmulator skin, and the x64 SWT 4430 libraries from the fast build application. `GameResources`, `SharedGameResources` and `SwtNativeDirectory` accept absolute directory paths ending in a separator.

`DesktopMicroEmulator.targets` imports the private `workcsharp/j2me/GDGameDesktopCompatibilityCSharpM` module. This selects the full native SWT backend and desktop provider replacements. The file-based license provider reads the original packaged `licenseinitdata.dat` beside the executable.

## Muted test build

Use a JDK with Java source-file launch support and the sibling LLMToolsJavaLibraryM project. Set `$output` to a fresh absolute scratch directory and `$silentWavs` to a directory with silent, signed 16-bit PCM versions of every game WAV. Keep test binaries separate from normal builds, which use the original audio providers.

```powershell
$null = New-Item -ItemType Directory -Path $output -Force
$env:TEMP = $output
$env:TMP = $output
$env:DOTNET_CLI_HOME = Join-Path $output 'dotnet-home'
$tool = (Resolve-Path '..\..\..\..\work\allbinary_src\LLMToolsJavaLibraryM\src\main\java\org\allbinary\llmtools\csharp\CSharpDesktopSilence.java').Path
$originals = (Resolve-Path '..\..\..\platformx\j2se\GDGameJ2SEWithSWTApplicationM\src\main\resources\wav').Path
$platform = (Resolve-Path '..\..\..\..\workingcsharp').Path
$integration = (Resolve-Path '..\..\..\..\AllBinary-Platform-Integrationcsharp').Path
$private = (Resolve-Path '..\..\..\..\workcsharp\j2me\GDGameDesktopCompatibilityCSharpM').Path
$muted = Join-Path $output 'muted'
$build = Join-Path $output 'live'
java $tool stage $muted $originals $silentWavs $platform $integration $private
if ($LASTEXITCODE) { throw 'The silent providers could not be staged.' }
dotnet build .\GDGameNativeSWTApplicationCSharp.csproj --configuration Release "-p:AllBinaryDesktopBuildDirectory=$build" "-p:GDMutedDesktopDirectory=$muted"
if ($LASTEXITCODE) { throw 'The desktop build failed.' }
$bin = Join-Path $build 'GDGameNativeSWTApplicationCSharp\bin\Release\net9.0'
java $tool verify $bin $originals
if ($LASTEXITCODE) { throw 'The muted package failed verification.' }
$env:ALLBINARY_GAME_HOME = Join-Path $output 'home'
Push-Location -LiteralPath $bin
try { & .\GDGameNativeSWTApplicationCSharp.exe } finally { Pop-Location }
```

The test profile preserves clip timing with a timer, blocks SWT notification sounds and isolates emulator settings. The verifier checks the PCM samples and the compiled providers before launch. To record compiler inputs, pass `GDDesktopSourceAuditDirectory` as an additional MSBuild property pointing to an empty output directory.
