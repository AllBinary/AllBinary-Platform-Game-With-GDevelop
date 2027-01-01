namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDFieldPath =
    [<DefaultValue(false)>] val mutable width_jfield : float
    [<DefaultValue(false)>] val mutable height_jfield : float
    [<DefaultValue(false)>] val mutable minimumLength : float
    [<DefaultValue(false)>] val mutable x : float[]
    [<DefaultValue(false)>] val mutable y : float[]
    [<DefaultValue(false)>] val mutable count : int
    [<DefaultValue(false)>] val mutable frame : int64
    [<DefaultValue(false)>] val mutable length : float
    [<DefaultValue(false)>] val mutable start : bool
    [<DefaultValue(false)>] val mutable vertex : bool
    [<DefaultValue(false)>] val mutable done_ : bool
    [<DefaultValue(false)>] val mutable drawing : bool
    [<DefaultValue(false)>] val mutable hitX : float
    [<DefaultValue(false)>] val mutable hitY : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDFieldPath.jclinitDone then
            GDFieldPath.jclinitDone <- true
            GDFieldPath.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDFieldPath() : unit =
        this.x <- (Array.zeroCreate<float> (32))
        this.y <- (Array.zeroCreate<float> (32))
        this.frame <- int64 (-1)
        ()
    
    new (width: float, height: float, minimumLength: float) as this =
        {  }
        then
            this.jfields_GDFieldPath()
            this.jctor1(width, height, minimumLength)
    member this.jctor1(width: float, height: float, minimumLength: float) : unit =
        this.width_jfield <- JMath.max(1.0, width)
        this.height_jfield <- JMath.max(1.0, height)
        this.minimumLength <- minimumLength
        ()
    
    member this.append(x: float, y: float) : unit =
        if this.count = this.x.Length then
            this.x <- Arrays.copyOf(this.x, (this.count * 2))
            this.y <- Arrays.copyOf(this.y, (this.count * 2))
        if this.count > 0 then
            this.length <- this.length + JMath.hypot((this.x.[this.count - 1] - x), (this.y.[this.count - 1] - y))
        this.x.[this.count] <- x
        this.y.[this.count] <- y
        this.count <- this.count + 1
    
    member this.reset(down: bool, x: float, y: float) : unit =
        this.start <- false
        this.vertex <- false
        this.done_ <- false
        this.drawing <- down
        this.count <- 0
        this.length <- 0
        if down then
            this.append(x, y)
    
    member this.step(frame: int64, down: bool, x: float, y: float) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if this.frame = frame then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            this.frame <- frame
            this.start <- false
            this.vertex <- false
            this.done_ <- false
            if (not (this.drawing)) && down then
                this.reset(true, x, y)
                this.start <- true
            elif this.drawing then
                let mutable last : int = this.count - 1
                if (JMath.floor((x / this.width_jfield)) <> JMath.floor((this.x.[last] / this.width_jfield))) || (JMath.floor((y / this.height_jfield)) <> JMath.floor((this.y.[last] / this.height_jfield))) then
                    this.append(x, y)
                    this.vertex <- true
                if not (down) then
                    this.drawing <- false
                    this.done_ <- float (float (this.length)) >= this.minimumLength
                    this.vertex <- false
            jret <- true
            jflow <- 1
        jret
    
    member this.condition(type_: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if JString.endsWith(type_, "::PathIsStarted") then
            jret <- this.start
            jflow <- 1
        if jflow = 0 then
            if JString.endsWith(type_, "::VertexIsAdded") then
                jret <- this.vertex
                jflow <- 1
            if jflow = 0 then
                if JString.endsWith(type_, "::PathIsDone") then
                    jret <- this.done_
                    jflow <- 1
                if jflow = 0 then
                    if JString.endsWith(type_, "::IsDrawingPath") then
                        jret <- this.drawing
                        jflow <- 1
                    if jflow = 0 then
                        if JString.endsWith(type_, "::PathIsLongEnough") then
                            jret <- float (float (this.length)) >= this.minimumLength
                            jflow <- 1
                        if jflow = 0 then
                            if JString.endsWith(type_, "::HasIntersection") then
                                jret <- this.crossed()
                                jflow <- 1
                            if jflow = 0 then
                                jret <- false
                                jflow <- 1
        jret
    
    member this.crossed() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable last : int = this.count - 1
        if last < 3 then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable ax : float = this.x.[last - 1]
            let mutable ay : float = this.y.[last - 1]
            let mutable dx : float = this.x.[last] - ax
            let mutable dy : float = this.y.[last] - ay
            let mutable i : int = 1
            while jflow = 0 && (i < (last - 1)) do
                let mutable ex : float = this.x.[i] - this.x.[i - 1]
                let mutable ey : float = this.y.[i] - this.y.[i - 1]
                let mutable divisor : float = (dx * ey) - (dy * ex)
                if divisor = float (0.0) then
                    jflow <- 200001
                if jflow = 0 then
                    let mutable ux : float = this.x.[i - 1] - ax
                    let mutable uy : float = this.y.[i - 1] - ay
                    let mutable t : float = ((ux * ey) - (uy * ex)) / divisor
                    let mutable u : float = ((ux * dy) - (uy * dx)) / divisor
                    if (((t >= float (0.0)) && (t <= float (1.0))) && (u >= float (0.0))) && (u <= float (1.0)) then
                        this.hitX <- ax + (t * dx)
                        this.hitY <- ay + (t * dy)
                        jret <- true
                        jflow <- 1
                if jflow = 200001 then jflow <- 0
                if jflow = 0 then i <- i + 1
            if jflow = 100001 then jflow <- 0
            if jflow = 0 then
                jret <- false
                jflow <- 1
        jret
    
    member this.intersects(field: GDMarchingField, x: float, y: float) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable i : int = 0
        while jflow = 0 && (i <= this.count) do
            let mutable px : float = (if i = this.count then x else this.x.[i])
            let mutable py : float = (if i = this.count then y else this.y.[i])
            if field.contains(px, py) then
                this.hitX <- px
                this.hitY <- py
                jret <- true
                jflow <- 1
            if jflow = 200002 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100002 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    member this.deposit(field: GDMarchingField) : unit =
        let mutable i : int = 1
        while i < this.count do
            field.stroke(this.x.[i - 1], this.y.[i - 1], this.x.[i], this.y.[i], 10.0, 1.5, false)
            i <- i + 1
    
    member this.display(layer: GDGameLayer, x: float, y: float) : unit =
        let mutable jflow = 0
        if not (((box (layer.primitiveDrawing) :? GDPrimitiveDrawing))) then
            jflow <- 1
        if jflow = 0 then
            let mutable painter : GDPrimitiveDrawing = (box (layer.primitiveDrawing) :?> GDPrimitiveDrawing)
            painter.clearShapes()
            if not (this.drawing) then
                jflow <- 1
            if jflow = 0 then
                let mutable i : int = 1
                while i <= this.count do
                    let mutable px : float = (if i = this.count then x else this.x.[i])
                    let mutable py : float = (if i = this.count then y else this.y.[i])
                    painter.draw(false, (JR.d2i(float (this.x.[i - 1])) - layer.getXP()), (JR.d2i(float (this.y.[i - 1])) - layer.getYP()), (JR.d2i(float (px)) - layer.getXP()), (JR.d2i(float (py)) - layer.getYP()), 4)
                    i <- i + 1


