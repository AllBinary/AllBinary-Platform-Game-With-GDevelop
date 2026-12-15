# Native GDevelop SWT application for C#

Build this project on Windows x64 with the .NET 9 SDK. Start in this directory so MSBuild reads `Directory.Build.rsp`. It applies the desktop settings to the whole project graph. The generated game sources must be present before compilation.

```powershell
dotnet build .\GDGameNativeSWTApplicationCSharp.csproj --configuration Release
```

The project uses the GDGamesP checkout and its sibling platform repositories by default. `GDGameSourceRoot` optionally points to a complete staged GDGamesP source tree containing the C# modules and generated files. The project definitions and desktop dependencies still come from the checkout. Set `AllBinaryDesktopBuildDirectory` to route intermediate and binary files for the entire graph into a separate directory.

For a staged build, set `$sources` and `$output` to absolute paths and run

```powershell
dotnet build .\GDGameNativeSWTApplicationCSharp.csproj --configuration Release "-p:GDGameSourceRoot=$sources" "-p:AllBinaryDesktopBuildDirectory=$output"
$exe = Join-Path $output 'GDGameNativeSWTApplicationCSharp\bin\Release\net9.0\GDGameNativeSWTApplicationCSharp.exe'
Push-Location (Split-Path $exe)
try { & $exe } finally { Pop-Location }
```

The launcher copies game assets from the J2SE SWT application, shared assets from its prepared resources, the MicroEmulator skin, and the x64 SWT 4430 DLLs from the J2SE SWT fast build application. Override `GameResources`, `SharedGameResources` or `SwtNativeDirectory` with directory paths ending in a separator if these are staged elsewhere.

`DesktopMicroEmulator.targets` selects the desktop MIDP, form, input, image, logging, and audio providers. The private Maven module at `workcsharp/j2me/GDGameDesktopCompatibilityCSharpM` supplies the source replacements through its MSBuild import. The desktop build requires that checkout.
