namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDMinimap =
    [<DefaultValue(false)>] val mutable dots : ArrayList
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] val mutable used : int
    [<DefaultValue(false)>] val mutable count : int
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable shiftX : int
    [<DefaultValue(false)>] val mutable shiftY : int
    [<DefaultValue(false)>] val mutable follow : bool
    [<DefaultValue(false)>] val mutable round : bool
    [<DefaultValue(false)>] val mutable rotate : bool
    [<DefaultValue(false)>] val mutable sweep : float
    [<DefaultValue(false)>] val mutable speed : float
    [<DefaultValue(false)>] val mutable focusX : float
    [<DefaultValue(false)>] val mutable focusY : float
    [<DefaultValue(false)>] val mutable angle : float
    [<DefaultValue(false)>] val mutable radiusX : float
    [<DefaultValue(false)>] val mutable radiusY : float
    [<DefaultValue(false)>] val mutable scaleX : float
    [<DefaultValue(false)>] val mutable scaleY : float
    [<DefaultValue(false)>] static val mutable private jcell_NONE : GDMinimap
    static member NONE with get() : GDMinimap = (GDMinimap.jclinit(); GDMinimap.jcell_NONE) and set (jvalue: GDMinimap) = (GDMinimap.jclinit(); GDMinimap.jcell_NONE <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDMinimap.jclinitDone then GDMinimap.jclinitRun()
    static member private jclinitRun() : unit =
        GDMinimap.jclinitDone <- true
        try GDMinimap.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDMinimap.jcell_NONE <- (new GDMinimap())
        ()
    new () as this =
        GDMinimap.jclinit()
        {  }
        then
            this.jfields_GDMinimap()
    member this.jfields_GDMinimap() : unit =
        this.dots <- (new ArrayList())
        this.pixels <- (Array.zeroCreate<int> (0))
        ()
    
    member this.begin_(map: GDGameLayer, follow: bool, round: bool, rotate: bool, padding: float, range: float, speed: float, left: float, top: float, areaWidth: float, areaHeight: float, shiftX: int, shiftY: int, elapsed: int64) : unit =
        this.used <- 0
        this.width_jfield <- map.gdObject.width_jfield
        this.height_jfield <- map.gdObject.height_jfield
        this.shiftX <- shiftX
        this.shiftY <- shiftY
        this.follow <- follow
        this.round <- round
        this.rotate <- rotate
        this.speed <- speed
        this.sweep <- (this.sweep + ((float (float (elapsed)) * speed) * 0.001)) % float (360.0)
        this.focusX <- left + (areaWidth / float (2.0))
        this.focusY <- top + (areaHeight / float (2.0))
        this.angle <- 0.0
        this.radiusX <- JMath.max(1.0, ((float (float (this.width_jfield)) / 2.0) - padding))
        this.radiusY <- JMath.max(1.0, ((float (float (this.height_jfield)) / 2.0) - padding))
        this.scaleX <- this.radiusX / JMath.max(1.0, (if follow then range else areaWidth / float (2.0)))
        this.scaleY <- this.radiusY / JMath.max(1.0, (if follow then range else areaHeight / float (2.0)))
    
    member this.focus(candidates: BasicArrayList) : unit =
        let mutable jflow = 0
        if (not (this.follow)) || (candidates.size() = 0) then
            jflow <- 1
        if jflow = 0 then
            let mutable target : GDGameLayer = (box (candidates.get(0)) :?> GDGameLayer)
            this.focusX <- float ((target.gdObject.CenterX() + this.shiftX) - target.viewOriginX)
            this.focusY <- float ((target.gdObject.CenterY() + this.shiftY) - target.viewOriginY)
            if this.rotate then
                this.angle <- float (-(int (target.gdObject.Angle())))
    
    member this.mark(layers: BasicArrayList, color: string, shape: string, size: float, edge: bool, rotateMarker: bool) : unit =
        let mutable jflow = 0
        let mutable rgb : int = GDRichText.rgb(color)
        let mutable cos : float = JMath.cos(JMath.toRadians(this.angle))
        let mutable sin : float = JMath.sin(JMath.toRadians(this.angle))
        let mutable i : int = 0
        while jflow = 0 && (i < layers.size()) do
            let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if layer.isDestroyed() then
                jflow <- 200001
            if jflow = 0 then
                let mutable dx : float = float (float ((layer.gdObject.CenterX() + this.shiftX) - layer.viewOriginX)) - this.focusX
                let mutable dy : float = float (float ((layer.gdObject.CenterY() + this.shiftY) - layer.viewOriginY)) - this.focusY
                let mutable x : float = ((dx * cos) - (dy * sin)) * this.scaleX
                let mutable y : float = ((dy * cos) + (dx * sin)) * this.scaleY
                let mutable distance : float = (if this.round then JMath.hypot((x / this.radiusX), (y / this.radiusY)) else JMath.max(JMath.abs((x / this.radiusX)), JMath.abs((y / this.radiusY))))
                if distance > float (1.0) then
                    if not (edge) then
                        jflow <- 200001
                    if jflow = 0 then
                        x <- x / distance
                        y <- y / distance
                if jflow = 0 then
                    if this.used = this.dots.size() then
                        ignore (this.dots.add((Array.zeroCreate<int> (6))))
                    let mutable dot : int[] = this.dots.get((let jt = this.used in this.used <- this.used + 1; jt))
                    dot.[0] <- int (JMath.round(x))
                    dot.[1] <- int (JMath.round(y))
                    dot.[2] <- rgb
                    dot.[3] <- JMath.max(1, int (JMath.round((size / float (2.0)))))
                    dot.[4] <- (if JString.equals("Square", shape) then 4 else (if JString.equals("Triangle", shape) then 3 else (if JString.equals("Star", shape) then 10 else (if JString.equals("Diamond", shape) then 8 else 0))))
                    dot.[5] <- JR.d2i(float (this.angle)) + ((if rotateMarker then layer.gdObject.Angle() else int16 (0)))
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100001 then jflow <- 0
    
    member this.finish() : unit =
        this.count <- this.used
    
    member this.line(x1: int, y1: int, x2: int, y2: int, rgb: int) : unit =
        let mutable length : int = JMath.max(1, JMath.max(JMath.abs((x2 - x1)), JMath.abs((y2 - y1))))
        let mutable i : int = 0
        while i <= length do
            let mutable x : int = x1 + JMath.round(((float32 (float32 ((x2 - x1))) * float32 (i)) / float32 (float32 (length))))
            let mutable y : int = y1 + JMath.round(((float32 (float32 ((y2 - y1))) * float32 (i)) / float32 (float32 (length))))
            if (((x >= 0) && (x < this.width_jfield)) && (y >= 0)) && (y < this.height_jfield) then
                this.pixels.[(y * this.width_jfield) + x] <- 0xff000000 ||| rgb
            i <- i + 1
    
    member this.paint(graphics: Graphics, left: int, top: int) : unit =
        let mutable jflow = 0
        if (this.width_jfield <= 0) || (this.height_jfield <= 0) then
            jflow <- 1
        if jflow = 0 then
            if this.pixels.Length <> (this.width_jfield * this.height_jfield) then
                this.pixels <- (Array.zeroCreate<int> (this.width_jfield * this.height_jfield))
            else
                ignore (Arrays.fill(this.pixels, 0))
            let mutable cx : int = this.width_jfield / 2
            let mutable cy : int = this.height_jfield / 2
            if this.speed <> float (0.0) then
                this.line(cx, cy, (cx + JR.d2i(float ((this.radiusX * JMath.cos(JMath.toRadians(this.sweep)))))), (cy + JR.d2i(float ((this.radiusY * JMath.sin(JMath.toRadians(this.sweep)))))), 0x55bb99)
            let mutable i : int = 0
            while i < this.count do
                let mutable dot : int[] = this.dots.get(i)
                let mutable x : int = cx + dot.[0]
                let mutable y : int = cy + dot.[1]
                let mutable r : int = dot.[3]
                if (dot.[4] = 0) || (dot.[4] = 4) then
                    let mutable row : int = -(r)
                    while row <= r do
                        let mutable extent : int = (if dot.[4] = 4 then r else JR.d2i(float (JMath.sqrt(float ((r * r) - (row * row))))))
                        this.line((x - extent), (y + row), (x + extent), (y + row), dot.[2])
                        row <- row + 1
                else
                    let mutable sides : int = (if dot.[4] = 8 then 4 else dot.[4])
                    let mutable previousX : int = x
                    let mutable previousY : int = y
                    let mutable point : int = 0
                    while point <= sides do
                        let mutable angle : float = JMath.toRadians((float (float (dot.[5])) + ((float (float (point)) * 360.0) / float (float (sides)))))
                        let mutable radius : int = (if (sides = 10) && ((point % 2) = 1) then r / 2 else r)
                        let mutable nextX : int = x + int (JMath.round((float (float (radius)) * JMath.cos(angle))))
                        let mutable nextY : int = y + int (JMath.round((float (float (radius)) * JMath.sin(angle))))
                        if point > 0 then
                            this.line(previousX, previousY, nextX, nextY, dot.[2])
                        previousX <- nextX
                        previousY <- nextY
                        point <- point + 1
                i <- i + 1
            graphics.drawRGB(this.pixels, 0, this.width_jfield, left, top, this.width_jfield, this.height_jfield, true)
        ()


