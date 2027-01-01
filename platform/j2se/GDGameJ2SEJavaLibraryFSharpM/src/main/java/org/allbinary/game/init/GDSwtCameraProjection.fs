namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDSwtCameraProjection =
    inherit GDCameraProjection
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSwtCameraProjection.jclinitDone then
            GDSwtCameraProjection.jclinitDone <- true
            GDSwtCameraProjection.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        { inherit GDCameraProjection() }
    
    override this.readFrame(graphics: Graphics, pixels: int[], width: int, height: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (((box (graphics) :? SwtDisplayGraphics))) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable display : SwtDisplayGraphics = (box (graphics) :?> SwtDisplayGraphics)
            if not (((box (display.getImage()) :? SwtMutableImage))) then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                let mutable image : SwtMutableImage = (box (display.getImage()) :?> SwtMutableImage)
                if (image.getWidth() < width) || (image.getHeight() < height) then
                    jret <- false
                    jflow <- 1
                if jflow = 0 then
                    let mutable data : ImageData = ((box (image.getImage()) :?> Image)).getImageData()
                    if not (data.palette.isDirect) then
                        jret <- false
                        jflow <- 1
                    if jflow = 0 then
                        let mutable y : int = 0
                        while y < height do
                            data.getPixels(0, y, width, pixels, (y * width))
                            y <- y + 1
                        let mutable red : int = data.palette.redMask
                        let mutable green : int = data.palette.greenMask
                        let mutable blue : int = data.palette.blueMask
                        if ((red <> 0xff0000) || (green <> 0xff00)) || (blue <> 0xff) then
                            let mutable r : int = Integer.numberOfTrailingZeros(red)
                            let mutable g : int = Integer.numberOfTrailingZeros(green)
                            let mutable b : int = Integer.numberOfTrailingZeros(blue)
                            let mutable i : int = 0
                            while i < (width * height) do
                                let mutable pixel : int = pixels.[i]
                                pixels.[i] <- (((int (uint32 ((pixel &&& red)) >>> r)) <<< 16) ||| ((int (uint32 ((pixel &&& green)) >>> g)) <<< 8)) ||| (int (uint32 ((pixel &&& blue)) >>> b))
                                i <- i + 1
                        jret <- true
                        jflow <- 1
        jret
    
    override this.viewport(graphics: Graphics, x: int, y: int, scaleX: float32, scaleY: float32) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (((box (graphics) :? SwtDisplayGraphics))) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable transform : Transform = (new Transform(EclipseDisplay.getDefault()))
            try
                transform.setElements(scaleX, 0.0f, 0.0f, scaleY, float32 (x), float32 (y))
                ((box (graphics) :?> SwtDisplayGraphics)).g.setTransform(transform)
            finally
                transform.dispose()
            jret <- true
            jflow <- 1
        jret
    
    override this.supportsSliderRotation() : bool =
        true
    
    override this.rotateSlider(graphics: Graphics, zoom: float, angle: int, centerX: int, centerY: int) : unit =
        let mutable jflow = 0
        if not (((box (graphics) :? SwtDisplayGraphics))) then
            jflow <- 1
        if jflow = 0 then
            let mutable matrix : Transform = (new Transform(EclipseDisplay.getDefault()))
            try
                let mutable swt : SwtDisplayGraphics = (box (graphics) :?> SwtDisplayGraphics)
                let mutable util : GDUtil = GDUtil.getInstance()
                let mutable scale : float32 = float32 (zoom)
                matrix.setElements(scale, 0.0f, 0.0f, scale, ((float32 (float32 (util.SceneWindowWidth())) * (float32 (1.0f) - scale)) / float32 (2.0f)), ((float32 (float32 (util.SceneWindowHeight())) * (float32 (1.0f) - scale)) / float32 (2.0f)))
                matrix.translate(float32 (centerX), float32 (centerY))
                matrix.rotate(float32 (angle))
                matrix.translate(float32 (-(centerX)), float32 (-(centerY)))
                swt.g.setTransform(matrix)
            finally
                matrix.dispose()
    
    override this.supportsWidthScale() : bool =
        true
    
    override this.scaleWidth(graphics: Graphics, widthScale: float32, originX: int) : Graphics =
        let mutable jflow = 0
        let mutable jret : Graphics = Unchecked.defaultof<Graphics>
        if not (((box (graphics) :? SwtDisplayGraphics))) then
            jret <- graphics
            jflow <- 1
        if jflow = 0 then
            jret <- (new WidthGraphics((box (graphics) :?> SwtDisplayGraphics), widthScale, originX))
            jflow <- 1
        jret
    
    override this.reflect(graphics: Graphics, zoom: float, y: int, height: int) : unit =
        let mutable jflow = 0
        if not (((box (graphics) :? SwtDisplayGraphics))) then
            jflow <- 1
        if jflow = 0 then
            let mutable matrix : Transform = (new Transform(EclipseDisplay.getDefault()))
            try
                let mutable util : GDUtil = GDUtil.getInstance()
                let mutable scale : float32 = float32 (zoom)
                matrix.setElements(scale, 0.0f, 0.0f, -(scale), ((float32 (float32 (util.SceneWindowWidth())) * (float32 (1.0f) - scale)) / float32 (2.0f)), (((float32 (float32 (util.SceneWindowHeight())) * (float32 (1.0f) - scale)) / float32 (2.0f)) + (float32 (float32 (((2 * y) + height))) * scale)))
                ((box (graphics) :?> SwtDisplayGraphics)).g.setTransform(matrix)
            finally
                matrix.dispose()
    
    override this.transform(graphics: Graphics, zoom: float) : unit =
        let mutable jflow = 0
        if not (((box (graphics) :? SwtDisplayGraphics))) then
            jflow <- 1
        if jflow = 0 then
            let mutable matrix : Transform = (new Transform(EclipseDisplay.getDefault()))
            try
                let mutable util : GDUtil = GDUtil.getInstance()
                let mutable scale : float32 = float32 (zoom)
                matrix.setElements(scale, 0.0f, 0.0f, scale, ((float32 (float32 (util.SceneWindowWidth())) * (float32 (1.0f) - scale)) / float32 (2.0f)), ((float32 (float32 (util.SceneWindowHeight())) * (float32 (1.0f) - scale)) / float32 (2.0f)))
                ((box (graphics) :?> SwtDisplayGraphics)).g.setTransform(matrix)
            finally
                matrix.dispose()


[<AllowNullLiteral>]
type WidthGraphics =
    inherit SwtDisplayGraphics
    [<DefaultValue(false)>] val mutable scale : float32
    [<DefaultValue(false)>] val mutable origin : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not WidthGraphics.jclinitDone then
            WidthGraphics.jclinitDone <- true
            WidthGraphics.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (graphics: SwtDisplayGraphics, scale: float32, origin: int) as this =
        { inherit SwtDisplayGraphics(graphics.g, graphics.getImage()) }
        then
            this.jctor1(graphics, scale, origin)
    member this.jctor1(graphics: SwtDisplayGraphics, scale: float32, origin: int) : unit =
        ()
        this.scale <- scale
        this.origin <- origin
        ()
    
    override this.drawImage(image: Image, x: int, y: int, anchor: int) : unit =
        let mutable jflow = 0
        let mutable sourceWidth : int = image.getWidth()
        let mutable height : int = image.getHeight()
        let mutable width : int = JMath.round((float32 (float32 (sourceWidth)) * this.scale))
        if width <= 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable left : int = this.origin + JMath.round((float32 (float32 ((x - this.origin))) * this.scale))
            let mutable dx : int = (if (anchor &&& Graphics.RIGHT) <> 0 then width else (if (anchor &&& Graphics.HCENTER) <> 0 then width / 2 else 0))
            let mutable dy : int = (if (anchor &&& Graphics.BOTTOM) <> 0 then height else (if (anchor &&& Graphics.VCENTER) <> 0 then height / 2 else 0))
            this.g.drawImage((box (image.getImage()) :?> Image), 0, 0, sourceWidth, height, (left - dx), (y - dy), width, height)
        ()


