namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDStrokeSurface =
    [<DefaultValue(false)>] val mutable stride : int
    [<DefaultValue(false)>] val mutable rows : int
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] val mutable left_jfield : int
    [<DefaultValue(false)>] val mutable top_jfield : int
    [<DefaultValue(false)>] val mutable right : int
    [<DefaultValue(false)>] val mutable bottom : int
    [<DefaultValue(false)>] val mutable color : int
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDStrokeSurface
    static member EMPTY with get() : GDStrokeSurface = (GDStrokeSurface.jclinit(); GDStrokeSurface.jcell_EMPTY) and set (jvalue: GDStrokeSurface) = (GDStrokeSurface.jclinit(); GDStrokeSurface.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDStrokeSurface.jclinitDone then GDStrokeSurface.jclinitRun()
    static member private jclinitRun() : unit =
        GDStrokeSurface.jclinitDone <- true
        try GDStrokeSurface.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDStrokeSurface.jcell_EMPTY <- (new GDStrokeSurface(0, 0))
        ()
    member this.jfields_GDStrokeSurface() : unit =
        this.color <- 0xff000000
        ()
    
    new (width: int, height: int) as this =
        GDStrokeSurface.jclinit()
        {  }
        then
            this.jfields_GDStrokeSurface()
            this.jctor1(width, height)
    member this.jctor1(width: int, height: int) : unit =
        this.stride <- width
        this.rows <- height
        this.pixels <- (Array.zeroCreate<int> (width * height))
        this.left_jfield <- width
        this.top_jfield <- height
        ()
    
    member this.width() : int =
        JMath.max(0, (this.right - this.left_jfield))
    
    member this.height() : int =
        JMath.max(0, (this.bottom - this.top_jfield))
    
    member this.left() : int =
        this.left_jfield
    
    member this.top() : int =
        this.top_jfield
    
    member this.setColor(rgb: int) : unit =
        if not (JR.same(this, GDStrokeSurface.EMPTY)) then
            this.color <- 0xff000000 ||| rgb
    
    member this.clear() : unit =
        let mutable jflow = 0
        if this.width() = 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable y : int = this.top_jfield
            while y < this.bottom do
                ignore (Arrays.fill(this.pixels, ((y * this.stride) + this.left_jfield), ((y * this.stride) + this.right), 0))
                y <- y + 1
            this.left_jfield <- this.stride
            this.right <- 0
            this.top_jfield <- this.rows
            this.bottom <- 0
    
    member this.stroke(x1: float, y1: float, x2: float, y2: float, diameter: float) : unit =
        let mutable jflow = 0
        if (diameter <= float (0.0)) || ((JR.same(this, GDStrokeSurface.EMPTY))) then
            jflow <- 1
        if jflow = 0 then
            let mutable radius : float = JMath.max(0.5, (diameter / float (2.0)))
            let mutable minX : int = JMath.max(0, JR.d2i(float (JMath.floor((JMath.min(x1, x2) - radius)))))
            let mutable minY : int = JMath.max(0, JR.d2i(float (JMath.floor((JMath.min(y1, y2) - radius)))))
            let mutable maxX : int = JMath.min((this.stride - 1), JR.d2i(float (JMath.ceil((JMath.max(x1, x2) + radius)))))
            let mutable maxY : int = JMath.min((this.rows - 1), JR.d2i(float (JMath.ceil((JMath.max(y1, y2) + radius)))))
            let mutable dx : float = x2 - x1
            let mutable dy : float = y2 - y1
            let mutable squared : float = (dx * dx) + (dy * dy)
            let mutable y : int = minY
            while y <= maxY do
                let mutable x : int = minX
                while x <= maxX do
                    let mutable t : float = (if squared = float (0.0) then float (0) else JMath.max(0.0, JMath.min(1.0, ((((float (float (x)) - x1) * dx) + ((float (float (y)) - y1) * dy)) / squared))))
                    let mutable rx : float = (float (float (x)) - x1) - (t * dx)
                    let mutable ry : float = (float (float (y)) - y1) - (t * dy)
                    if ((rx * rx) + (ry * ry)) <= (radius * radius) then
                        this.pixels.[(y * this.stride) + x] <- this.color
                        this.left_jfield <- JMath.min(this.left_jfield, x)
                        this.top_jfield <- JMath.min(this.top_jfield, y)
                        this.right <- JMath.max(this.right, (x + 1))
                        this.bottom <- JMath.max(this.bottom, (y + 1))
                    x <- x + 1
                y <- y + 1
    
    member this.pixel(x: int, y: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if (((x < this.left_jfield) || (x >= this.right)) || (y < this.top_jfield)) || (y >= this.bottom) then
            jret <- 0
            jflow <- 1
        if jflow = 0 then
            jret <- this.pixels.[(y * this.stride) + x]
            jflow <- 1
        jret
    
    member this.snapshot() : GDStrokeSurface =
        let mutable jflow = 0
        let mutable jret : GDStrokeSurface = Unchecked.defaultof<GDStrokeSurface>
        if this.width() = 0 then
            jret <- GDStrokeSurface.EMPTY
            jflow <- 1
        if jflow = 0 then
            let mutable image : GDStrokeSurface = (new GDStrokeSurface(this.width(), this.height()))
            image.left_jfield <- 0
            image.top_jfield <- 0
            image.right <- image.stride
            image.bottom <- image.rows
            let mutable row : int = 0
            while row < image.rows do
                JSystem.arraycopy(this.pixels, (((row + this.top_jfield) * this.stride) + this.left_jfield), image.pixels, (row * image.stride), image.stride)
                row <- row + 1
            jret <- image
            jflow <- 1
        jret
    
    member this.paint(graphics: Graphics, x: int, y: int) : unit =
        if (this.width() > 0) && (this.height() > 0) then
            graphics.drawRGB(this.pixels, ((this.top_jfield * this.stride) + this.left_jfield), this.stride, (x + this.left_jfield), (y + this.top_jfield), this.width(), this.height(), true)


