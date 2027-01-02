namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDSwtScreenshot =
    inherit GDScreenshot
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSwtScreenshot.jclinitDone then
            GDSwtScreenshot.jclinitDone <- true
            GDSwtScreenshot.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        { inherit GDScreenshot() }
    
    override this.save(filename: string) : unit =
        let mutable target : FilePath = Paths.get(filename).toAbsolutePath().normalize()
        let mutable display : EclipseDisplay = EclipseDisplay.getDefault()
        let mutable loader : ImageLoader = (new ImageLoader())
        ignore (display.syncExec((new GDSwtScreenshot_jAnon1(this, loader))))
        ignore (Files.createDirectories(target.getParent()))
        loader.save(target.ToString(), SWT.IMAGE_PNG)
        ()


[<AllowNullLiteral>]
type GDSwtScreenshot_jAnon1 =
    [<DefaultValue(false)>] val mutable jouter : GDSwtScreenshot
    [<DefaultValue(false)>] val mutable jc_loader : ImageLoader
    new (jouter: GDSwtScreenshot, jc_loader: ImageLoader) as this =
        {  }
        then
            this.jouter <- jouter
            this.jc_loader <- jc_loader
            ()
    member this.run() : unit =
        let mutable device : SwtDeviceDisplay = (box (DeviceFactory.getDevice().getDeviceDisplay()) :?> SwtDeviceDisplay)
        let mutable frame : SwtMutableImage = device.getDisplayImage()
        if ((JR.same(frame, null))) || frame.image.isDisposed() then
            raise ((new JIllegalStateException("No game frame available")))
        this.jc_loader.data <- ([| frame.image.getImageData() |] : ImageData[])
    interface Runnable with
        member this.run() : unit = this.run()


