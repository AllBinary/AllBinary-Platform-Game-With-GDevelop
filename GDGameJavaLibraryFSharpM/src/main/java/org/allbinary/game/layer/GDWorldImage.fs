namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDWorldImage =
    [<DefaultValue(false)>] val mutable source : Image
    [<DefaultValue(false)>] val mutable width : int
    [<DefaultValue(false)>] val mutable height : int
    [<DefaultValue(false)>] val mutable original : int[]
    [<DefaultValue(false)>] val mutable suppliedFrame : bool
    [<DefaultValue(false)>] val mutable rotated : int[]
    [<DefaultValue(false)>] val mutable lastWidth : int
    [<DefaultValue(false)>] val mutable lastHeight : int
    [<DefaultValue(false)>] val mutable lastAngle : int
    [<DefaultValue(false)>] val mutable panelPixels : int[]
    [<DefaultValue(false)>] val mutable panelWidth : int
    [<DefaultValue(false)>] val mutable panelHeight : int
    [<DefaultValue(false)>] val mutable panelBorders : int[]
    [<DefaultValue(false)>] val mutable tiledPanel : bool
    [<DefaultValue(false)>] val mutable lastAlpha : int
    [<DefaultValue(false)>] val mutable translucent : Image[]
    [<DefaultValue(false)>] val mutable repeated : Image[]
    [<DefaultValue(false)>] val mutable lastTint : int
    [<DefaultValue(false)>] static val mutable private jcell_loader : Source
    static member loader with get() : Source = (GDWorldImage.jclinit(); GDWorldImage.jcell_loader) and set (jvalue: Source) = (GDWorldImage.jclinit(); GDWorldImage.jcell_loader <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDWorldImage.jclinitDone then GDWorldImage.jclinitRun()
    static member private jclinitRun() : unit =
        GDWorldImage.jclinitDone <- true
        try GDWorldImage.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDWorldImage.jcell_loader <- (new Source())
        ()
    member this.jfields_GDWorldImage() : unit =
        this.original <- (Array.zeroCreate<int> (0))
        this.rotated <- (Array.zeroCreate<int> (0))
        this.lastAngle <- -1
        this.panelPixels <- (Array.zeroCreate<int> (0))
        this.panelBorders <- (Array.zeroCreate<int> (0))
        this.lastAlpha <- 255
        this.translucent <- (Array.zeroCreate<Image> (0))
        this.repeated <- (Array.zeroCreate<Image> (0))
        this.lastTint <- 0xffffffff
        ()
    
    member this.setFrame(pixels: int[]) : unit =
        if pixels.Length <> (this.width * this.height) then
            raise ((new JIllegalArgumentException("Incorrect frame dimensions")))
        if this.original.Length <> pixels.Length then
            this.original <- (Array.zeroCreate<int> (pixels.Length))
        JSystem.arraycopy(pixels, 0, this.original, 0, pixels.Length)
        this.suppliedFrame <- true
        this.lastAngle <- -1
    
    static member install(loader: Source) : unit =
        GDWorldImage.jclinit()
        GDWorldImage.loader <- loader
    
    static member load(resource: string) : Image =
        GDWorldImage.jclinit()
        GDWorldImage.loader.load(resource)
    
    new (resource: string) as this =
        GDWorldImage.jclinit()
        {  }
        then
            this.jfields_GDWorldImage()
            this.jctor1(resource)
    member this.jctor1(resource: string) : unit =
        this.source <- GDWorldImage.load(resource)
        this.width <- this.source.getWidth()
        this.height <- this.source.getHeight()
        ()
    
    member this.getSource() : Image =
        this.source
    
    new (image: Image) as this =
        GDWorldImage.jclinit()
        {  }
        then
            this.jfields_GDWorldImage()
            this.jctor2(image)
    member this.jctor2(image: Image) : unit =
        this.source <- image
        this.width <- image.getWidth()
        this.height <- image.getHeight()
        ()
    
    member this.filter(type_: string, amount: int, color: int) : GDWorldImage =
        let mutable jflow = 0
        let mutable jret : GDWorldImage = Unchecked.defaultof<GDWorldImage>
        let mutable pixels : int[] = (Array.zeroCreate<int> (this.width * this.height))
        let mutable result : int[] = (Array.zeroCreate<int> (pixels.Length))
        this.source.getRGB(pixels, 0, this.width, 0, 0, this.width, this.height)
        let mutable size : int = JMath.max(1, JMath.min(amount, JMath.max(this.width, this.height)))
        let mutable pixelate : bool = JString.equals(type_, "Pixelate")
        let mutable y : int = 0
        while jflow = 0 && (y < this.height) do
            let mutable x : int = 0
            while jflow = 0 && (x < this.width) do
                let mutable index : int = (y * this.width) + x
                if pixelate then
                    let mutable sx : int = JMath.min((this.width - 1), (((JR.idiv(x, size)) * size) + (size / 2)))
                    let mutable sy : int = JMath.min((this.height - 1), (((JR.idiv(y, size)) * size) + (size / 2)))
                    result.[index] <- pixels.[(sy * this.width) + sx]
                else
                    result.[index] <- pixels.[index]
                    if (int (uint32 (pixels.[index]) >>> 24)) > 0 then
                        jflow <- 200002
                    if jflow = 0 then
                        let mutable row : int = JMath.max(0, (y - size))
                        while jflow = 0 && (row <= JMath.min((this.height - 1), (y + size))) do
                            let mutable col : int = JMath.max(0, (x - size))
                            while jflow = 0 && (col <= JMath.min((this.width - 1), (x + size))) do
                                if ((((col - x) * (col - x)) + ((row - y) * (row - y))) <= (size * size)) && ((int (uint32 (pixels.[(row * this.width) + col]) >>> 24)) > 0) then
                                    result.[index] <- color
                                    jflow <- 100004
                                if jflow = 200004 then jflow <- 0
                                if jflow = 0 then col <- col + 1
                            if jflow = 100004 then jflow <- 0
                            if jflow = 0 then
                                if result.[index] = color then
                                    jflow <- 100003
                            if jflow = 200003 then jflow <- 0
                            if jflow = 0 then row <- row + 1
                        if jflow = 100003 then jflow <- 0
                if jflow = 200002 then jflow <- 0
                if jflow = 0 then x <- x + 1
            if jflow = 100002 then jflow <- 0
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then y <- y + 1
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            jret <- (new GDWorldImage(Image.createRGBImage(result, this.width, this.height, true)))
            jflow <- 1
        jret
    
    static member panelCoordinate(position: int, span: int, sourceSpan: int, start: int, end_: int, tiled: bool) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable first : int = JMath.max(0, JMath.min(start, JMath.min(sourceSpan, span)))
        let mutable last : int = JMath.max(0, JMath.min(end_, (JMath.min(sourceSpan, span) - first)))
        if position < first then
            jret <- position
            jflow <- 1
        if jflow = 0 then
            if position >= (span - last) then
                jret <- sourceSpan - (span - position)
                jflow <- 1
            if jflow = 0 then
                let mutable center : int = (sourceSpan - first) - last
                if center <= 0 then
                    jret <- JMath.min(first, (sourceSpan - 1))
                    jflow <- 1
                if jflow = 0 then
                    jret <- first + ((if tiled then JR.irem((position - first), center) else JR.idiv(((position - first) * center), ((span - first) - last))))
                    jflow <- 1
        jret
    
    member this.panel(graphics: Graphics, x: int, y: int, w: int, h: int, borders: int[], tiled: bool) : unit =
        let mutable jflow = 0
        if ((w <= 0) || (h <= 0)) || ((int64 (w) * int64 (int64 (h))) > 4194304L) then
            jflow <- 1
        if jflow = 0 then
            if (((this.panelWidth <> w) || (this.panelHeight <> h)) || (not (JR.same(this.panelBorders, borders)))) || (this.tiledPanel <> tiled) then
                if this.original.Length = 0 then
                    this.original <- (Array.zeroCreate<int> (this.width * this.height))
                    this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height)
                if this.panelPixels.Length <> (w * h) then
                    this.panelPixels <- (Array.zeroCreate<int> (w * h))
                let mutable row : int = 0
                while row < h do
                    let mutable sy : int = GDWorldImage.panelCoordinate(row, h, this.height, borders.[1], borders.[3], tiled)
                    let mutable col : int = 0
                    while col < w do
                        let mutable sx : int = GDWorldImage.panelCoordinate(col, w, this.width, borders.[0], borders.[2], tiled)
                        this.panelPixels.[(row * w) + col] <- this.original.[(sy * this.width) + sx]
                        col <- col + 1
                    row <- row + 1
                this.panelWidth <- w
                this.panelHeight <- h
                this.panelBorders <- borders
                this.tiledPanel <- tiled
            graphics.drawRGB(this.panelPixels, 0, w, x, y, w, h, true)
        ()
    
    member this.tileImage(opacity: int) : Image =
        let mutable jflow = 0
        let mutable jret : Image = Unchecked.defaultof<Image>
        if opacity >= 255 then
            jret <- this.source
            jflow <- 1
        if jflow = 0 then
            if this.lastAlpha <> opacity then
                let mutable tinted : int[] = (Array.zeroCreate<int> (this.width * this.height))
                this.source.getRGB(tinted, 0, this.width, 0, 0, this.width, this.height)
                let mutable i : int = 0
                while i < tinted.Length do
                    let mutable alpha : int = ((int (uint32 (tinted.[i]) >>> 24)) * opacity) / 255
                    tinted.[i] <- (tinted.[i] &&& 0xffffff) ||| (alpha <<< 24)
                    i <- i + 1
                this.translucent <- ([| Image.createRGBImage(tinted, this.width, this.height, true) |] : Image[])
                this.lastAlpha <- opacity
            jret <- this.translucent.[0]
            jflow <- 1
        jret
    
    member this.repeatedTile() : Image =
        if this.repeated.Length = 0 then
            let mutable width : int = (JR.idiv(256, this.width)) * this.width
            let mutable height : int = (JR.idiv(256, this.height)) * this.height
            let mutable sourcePixels : int[] = (Array.zeroCreate<int> (this.width * this.height))
            this.source.getRGB(sourcePixels, 0, this.width, 0, 0, this.width, this.height)
            let mutable pixels : int[] = (Array.zeroCreate<int> (width * height))
            let mutable y : int = 0
            while y < height do
                let mutable x : int = 0
                while x < width do
                    JSystem.arraycopy(sourcePixels, ((JR.irem(y, this.height)) * this.width), pixels, ((y * width) + x), this.width)
                    x <- x + this.width
                y <- y + 1
            this.repeated <- ([| Image.createRGBImage(pixels, width, height, true) |] : Image[])
        this.repeated.[0]
    
    member this.tile(graphics: Graphics, x: int, y: int, w: int, h: int, offsetX: int, offsetY: int, opacity: int) : unit =
        let mutable jflow = 0
        if opacity <= 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable repeat : bool = ((((((not (this.suppliedFrame)) && (opacity >= 255)) && (this.width > 0)) && (this.height > 0)) && (this.width <= 128)) && (this.height <= 128)) && ((int64 (w) * int64 (int64 (h))) > (256L * int64 (256L)))
            let mutable tile : Image = (if this.suppliedFrame then this.source else (if repeat then this.repeatedTile() else this.tileImage(opacity)))
            let mutable tileWidth : int = tile.getWidth()
            let mutable tileHeight : int = tile.getHeight()
            let mutable left : int = JMath.max(x, graphics.getClipX())
            let mutable top : int = JMath.max(y, graphics.getClipY())
            let mutable right : int = JMath.min((x + w), (graphics.getClipX() + graphics.getClipWidth()))
            let mutable bottom : int = JMath.min((y + h), (graphics.getClipY() + graphics.getClipHeight()))
            let mutable row : int = top
            while row < bottom do
                let mutable sy : int = JMath.floorMod(((row - y) + offsetY), tileHeight)
                let mutable rows : int = JMath.min((tileHeight - sy), (bottom - row))
                let mutable col : int = left
                while col < right do
                    let mutable sx : int = JMath.floorMod(((col - x) + offsetX), tileWidth)
                    let mutable columns : int = JMath.min((tileWidth - sx), (right - col))
                    if this.suppliedFrame then
                        graphics.drawRGB(this.original, ((sy * tileWidth) + sx), tileWidth, col, row, columns, rows, true)
                    else
                        graphics.drawRegion(tile, sx, sy, columns, rows, 0, col, row, (Graphics.LEFT ||| Graphics.TOP))
                    col <- col + columns
                row <- row + rows
    
    member this.region(graphics: Graphics, x: int, y: int, maskX: int, maskY: int, maskWidth: int, maskHeight: int) : unit =
        let mutable left : int = JMath.max(x, maskX)
        let mutable top : int = JMath.max(y, maskY)
        let mutable right : int = JMath.min((x + this.width), (maskX + maskWidth))
        let mutable bottom : int = JMath.min((y + this.height), (maskY + maskHeight))
        if (left < right) && (top < bottom) then
            graphics.drawRegion(this.source, (left - x), (top - y), (right - left), (bottom - top), 0, left, top, (Graphics.LEFT ||| Graphics.TOP))
    
    static member tint(pixel: int, tint: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if tint = 0xffffffff then
            jret <- pixel
            jflow <- 1
        if jflow = 0 then
            let mutable alpha : int = ((int (uint32 (pixel) >>> 24)) * (int (uint32 (tint) >>> 24))) / 255
            let mutable red : int = (((pixel >>> 16) &&& 255) * ((tint >>> 16) &&& 255)) / 255
            let mutable green : int = (((pixel >>> 8) &&& 255) * ((tint >>> 8) &&& 255)) / 255
            let mutable blue : int = ((pixel &&& 255) * (tint &&& 255)) / 255
            jret <- (((alpha <<< 24) ||| (red <<< 16)) ||| (green <<< 8)) ||| blue
            jflow <- 1
        jret
    
    member this.draw(graphics: Graphics, x: int, y: int, angle: int, w: int, h: int) : unit =
        this.draw(graphics, x, y, angle, w, h, 0xffffffff)
        ()
    
    member this.draw(graphics: Graphics, x: int, y: int, angle: int, w: int, h: int, tint: int) : unit =
        let mutable jflow = 0
        if (w <= 0) || (h <= 0) then
            jflow <- 1
        if jflow = 0 then
            let mutable heading : int = JMath.floorMod(angle, 360)
            if (((this.suppliedFrame && (heading = 0)) && (w = this.width)) && (h = this.height)) && (tint = 0xffffffff) then
                graphics.drawRGB(this.original, 0, w, x, y, w, h, true)
                jflow <- 1
            if jflow = 0 then
                if (not (this.suppliedFrame)) && (((((tint = 0xffffffff) && (heading = 0)) && (w = this.width)) && (h = this.height)) || ((int64 (w) * int64 (int64 (h))) > int64 (1048576L))) then
                    let mutable left : int = JMath.max(x, graphics.getClipX())
                    let mutable top : int = JMath.max(y, graphics.getClipY())
                    let mutable right : int = JMath.min((x + this.width), (graphics.getClipX() + graphics.getClipWidth()))
                    let mutable bottom : int = JMath.min((y + this.height), (graphics.getClipY() + graphics.getClipHeight()))
                    if (left < right) && (top < bottom) then
                        graphics.drawRegion(this.source, (left - x), (top - y), (right - left), (bottom - top), 0, left, top, (Graphics.LEFT ||| Graphics.TOP))
                    jflow <- 1
                if jflow = 0 then
                    let mutable columns : int = (if heading = 0 then w else JR.d2i(float (JMath.ceil(float (JMath.hypot(float (w), float (h)))))))
                    let mutable rows : int = (if heading = 0 then h else columns)
                    let mutable drawX : int = x + ((w - columns) / 2)
                    let mutable drawY : int = y + ((h - rows) / 2)
                    if ((((drawX + columns) <= graphics.getClipX()) || ((drawY + rows) <= graphics.getClipY())) || (drawX >= (graphics.getClipX() + graphics.getClipWidth()))) || (drawY >= (graphics.getClipY() + graphics.getClipHeight())) then
                        jflow <- 1
                    if jflow = 0 then
                        if this.original.Length = 0 then
                            this.original <- (Array.zeroCreate<int> (this.width * this.height))
                            this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height)
                        if this.rotated.Length <> (columns * rows) then
                            this.rotated <- (Array.zeroCreate<int> (columns * rows))
                        if (((this.lastAngle <> heading) || (this.lastWidth <> w)) || (this.lastHeight <> h)) || (this.lastTint <> tint) then
                            let mutable cos : float = JMath.cos(JMath.toRadians(float (heading)))
                            let mutable sin : float = JMath.sin(JMath.toRadians(float (heading)))
                            let mutable row : int = 0
                            while row < rows do
                                let mutable dy : float = (float (float (row)) + 0.5) - (float (float (rows)) * 0.5)
                                let mutable col : int = 0
                                while col < columns do
                                    let mutable dx : float = (float (float (col)) + 0.5) - (float (float (columns)) * 0.5)
                                    let mutable sx : int = JR.d2i(float (JMath.floor(((float (float (this.width)) * 0.5) + ((((cos * dx) + (sin * dy)) * float (float (this.width))) / float (float (w)))))))
                                    let mutable sy : int = JR.d2i(float (JMath.floor(((float (float (this.height)) * 0.5) + (((((-(sin)) * dx) + (cos * dy)) * float (float (this.height))) / float (float (h)))))))
                                    this.rotated.[(row * columns) + col] <- (if (((sx < 0) || (sy < 0)) || (sx >= this.width)) || (sy >= this.height) then 0 else GDWorldImage.tint(this.original.[(sy * this.width) + sx], tint))
                                    col <- col + 1
                                row <- row + 1
                            this.lastWidth <- w
                            this.lastHeight <- h
                            this.lastAngle <- heading
                            this.lastTint <- tint
                        graphics.drawRGB(this.rotated, 0, columns, drawX, drawY, columns, rows, true)
        ()


[<AllowNullLiteral>]
type Source =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Source.jclinitDone then
            Source.jclinitDone <- true
            Source.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    abstract load : resource: string -> Image
    default this.load(resource: string) : Image =
        Image.createImage((JR.nn("/") + JR.nn(resource)))


