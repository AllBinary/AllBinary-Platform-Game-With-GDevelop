namespace AllBinary
module GDGameSWT =
    [<EntryPoint>]
    let main args =
        if System.Environment.GetEnvironmentVariable("ALLBINARY_FSHARP_TRACE") = "1" then
            System.AppDomain.CurrentDomain.FirstChanceException.Add(fun e ->
                System.Console.Error.WriteLine("FirstChance: " + e.Exception.ToString() + (if e.Exception :? System.InvalidOperationException then System.Diagnostics.StackTrace(1,true).ToString() else "")))
        System.GC.KeepAlive(typeof<GDGameDesktopMIDlet>.Assembly)
        NativeBareMain.main(args)
        0