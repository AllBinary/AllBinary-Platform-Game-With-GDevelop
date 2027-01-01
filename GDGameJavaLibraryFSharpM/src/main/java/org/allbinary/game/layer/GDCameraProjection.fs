namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDCameraProjection =
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDCameraProjection
    static member instance with get() : GDCameraProjection = (GDCameraProjection.jclinit(); GDCameraProjection.jcell_instance) and set (jvalue: GDCameraProjection) = (GDCameraProjection.jclinit(); GDCameraProjection.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDCameraProjection.jclinitDone then GDCameraProjection.jclinitRun()
    static member private jclinitRun() : unit =
        GDCameraProjection.jclinitDone <- true
        try GDCameraProjection.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDCameraProjection.jcell_instance <- (new GDCameraProjection())
        ()
    new () =
        GDCameraProjection.jclinit()
        {  }
    
    static member getInstance() : GDCameraProjection =
        GDCameraProjection.jclinit()
        GDCameraProjection.instance
    
    static member install(projection: GDCameraProjection) : unit =
        GDCameraProjection.jclinit()
        GDCameraProjection.instance <- projection
    
    abstract prepareSprite : animation: IndexedAnimation -> unit
    default this.prepareSprite(animation: IndexedAnimation) : unit =
        ()
    
    abstract beginOpacity : graphics: Graphics * fraction: float32 -> float32
    default this.beginOpacity(graphics: Graphics, fraction: float32) : float32 =
        1.0f
    
    abstract endOpacity : graphics: Graphics * previous: float32 -> unit
    default this.endOpacity(graphics: Graphics, previous: float32) : unit =
        ()
    
    abstract textBackdrop : layer: GDGameLayer * resource: string -> unit
    default this.textBackdrop(layer: GDGameLayer, resource: string) : unit =
        ()
    
    abstract labelButtons : buttons: BasicArrayList -> unit
    default this.labelButtons(buttons: BasicArrayList) : unit =
        ()
    
    abstract beginLighting : graphics: Graphics -> Graphics
    default this.beginLighting(graphics: Graphics) : Graphics =
        graphics
    
    abstract finishLighting : screen: Graphics * scene: Graphics -> unit
    default this.finishLighting(screen: Graphics, scene: Graphics) : unit =
        ()
    
    abstract publishFrame : scene: Graphics -> unit
    default this.publishFrame(scene: Graphics) : unit =
        ()
    
    abstract readFrame : graphics: Graphics * pixels: int[] * width: int * height: int -> bool
    default this.readFrame(graphics: Graphics, pixels: int[], width: int, height: int) : bool =
        false
    
    abstract clipViewport : graphics: Graphics * x: int * y: int * width: int * height: int -> int
    default this.clipViewport(graphics: Graphics, x: int, y: int, width: int, height: int) : int =
        graphics.clipRect(x, y, width, height)
        0
    
    abstract restoreViewport : graphics: Graphics * saved: int * x: int * y: int * width: int * height: int -> unit
    default this.restoreViewport(graphics: Graphics, saved: int, x: int, y: int, width: int, height: int) : unit =
        graphics.setClip(x, y, width, height)
        ()
    
    abstract viewport : graphics: Graphics * x: int * y: int * scaleX: float32 * scaleY: float32 -> bool
    default this.viewport(graphics: Graphics, x: int, y: int, scaleX: float32, scaleY: float32) : bool =
        false
    
    abstract supportsSliderRotation : unit -> bool
    default this.supportsSliderRotation() : bool =
        false
    
    abstract rotateSlider : graphics: Graphics * zoom: float * angle: int * centerX: int * centerY: int -> unit
    default this.rotateSlider(graphics: Graphics, zoom: float, angle: int, centerX: int, centerY: int) : unit =
        ()
    
    abstract supportsWidthScale : unit -> bool
    default this.supportsWidthScale() : bool =
        false
    
    abstract scaleWidth : graphics: Graphics * widthScale: float32 * originX: int -> Graphics
    default this.scaleWidth(graphics: Graphics, widthScale: float32, originX: int) : Graphics =
        graphics
    
    abstract reflect : graphics: Graphics * zoom: float * y: int * height: int -> unit
    default this.reflect(graphics: Graphics, zoom: float, y: int, height: int) : unit =
        this.transform(graphics, zoom)
        ()
    
    abstract transform : graphics: Graphics * zoom: float -> unit
    default this.transform(graphics: Graphics, zoom: float) : unit =
        ()


