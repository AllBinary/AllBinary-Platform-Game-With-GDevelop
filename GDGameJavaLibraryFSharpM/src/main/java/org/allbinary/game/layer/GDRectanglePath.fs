namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDRectanglePath =
    [<DefaultValue(false)>] val mutable left_jfield : float
    [<DefaultValue(false)>] val mutable right : float
    [<DefaultValue(false)>] val mutable top_jfield : float
    [<DefaultValue(false)>] val mutable bottom : float
    [<DefaultValue(false)>] val mutable horizontal : float
    [<DefaultValue(false)>] val mutable vertical : float
    [<DefaultValue(false)>] val mutable progress : float
    [<DefaultValue(false)>] val mutable easing : string
    [<DefaultValue(false)>] val mutable previousX : int
    [<DefaultValue(false)>] val mutable previousY : int
    [<DefaultValue(false)>] val mutable clockwise : bool
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDRectanglePath
    static member EMPTY with get() : GDRectanglePath = (GDRectanglePath.jclinit(); GDRectanglePath.jcell_EMPTY) and set (jvalue: GDRectanglePath) = (GDRectanglePath.jclinit(); GDRectanglePath.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRectanglePath.jclinitDone then GDRectanglePath.jclinitRun()
    static member private jclinitRun() : unit =
        GDRectanglePath.jclinitDone <- true
        try GDRectanglePath.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDRectanglePath.jcell_EMPTY <- (new GDRectanglePath())
        ()
    member this.jfields_GDRectanglePath() : unit =
        this.easing <- ""
        ()
    
    new () as this =
        GDRectanglePath.jclinit()
        {  }
        then
            this.jfields_GDRectanglePath()
    
    new (layer: GDGameLayer, width: float, height: float, horizontal: float, vertical: float, clockwise: bool, corner: string, easing: string) as this =
        GDRectanglePath.jclinit()
        {  }
        then
            this.jfields_GDRectanglePath()
            this.jctor2(layer, width, height, horizontal, vertical, clockwise, corner, easing)
    member this.jctor2(layer: GDGameLayer, width: float, height: float, horizontal: float, vertical: float, clockwise: bool, corner: string, easing: string) : unit =
        this.previousX <- layer.getXP()
        this.previousY <- layer.getYP()
        this.left_jfield <- this.previousX - ((if JString.contains(corner, "right") then width else float (0)))
        this.top_jfield <- this.previousY - ((if JString.startsWith(corner, "Bottom") then height else float (0)))
        this.right <- this.left_jfield + width
        this.bottom <- this.top_jfield + height
        this.horizontal <- JMath.max(0.001, horizontal)
        this.vertical <- JMath.max(0.001, vertical)
        this.clockwise <- clockwise
        this.easing <- easing
        this.corner(corner)
        ()
    
    member this.duration() : float =
        float (2.0) * (this.horizontal + this.vertical)
    
    member this.nearestCorner(x: float, y: float) : unit =
        let mutable rightSide : bool = JMath.abs((this.right - x)) < JMath.abs((this.left_jfield - x))
        let mutable bottomSide : bool = JMath.abs((this.bottom - y)) < JMath.abs((this.top_jfield - y))
        if bottomSide then
            this.corner((if rightSide then "Bottom-right corner" else "Bottom-left corner"))
        else
            this.corner((if rightSide then "Top-right corner" else "Top-left corner"))
    
    member this.corner(corner: string) : unit =
        let mutable jflow = 0
        let jsw1 = corner
        let mutable jfall1 = false
        if jflow = 0 && (jfall1 || jsw1 = "Top-right corner") then
            this.progress <- this.horizontal / this.duration()
            jflow <- 100001
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "Bottom-right corner") then
            this.progress <- 0.5
            jflow <- 100001
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "Bottom-left corner") then
            this.progress <- 0.5 + (this.horizontal / this.duration())
            jflow <- 100001
            jfall1 <- true
        if jflow = 0 && (jfall1 || not (false || jsw1 = "Top-right corner" || jsw1 = "Bottom-right corner" || jsw1 = "Bottom-left corner")) then
            this.progress <- 0.0
            jfall1 <- true
        if jflow = 100001 then jflow <- 0
    
    member this.edge() : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable t : float = this.progress * this.duration()
        if t < this.horizontal then
            jret <- 0
            jflow <- 1
        if jflow = 0 then
            if t < (this.horizontal + this.vertical) then
                jret <- 1
                jflow <- 1
            if jflow = 0 then
                if t < ((float (2.0) * this.horizontal) + this.vertical) then
                    jret <- 2
                    jflow <- 1
                if jflow = 0 then
                    jret <- 3
                    jflow <- 1
        jret
    
    member this.matches(condition: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable edge : int = this.edge()
        let mutable moving : int = (edge + ((if this.clockwise then 0 else 2))) % 4
        let jsw2 = condition
        let mutable jfall2 = false
        if jflow = 0 && (jfall2 || jsw2 = "IsMovingClockwise") then
            jret <- this.clockwise
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "IsMovingRight") then
            jret <- moving = 0
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "IsMovingDown") then
            jret <- moving = 1
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "IsMovingLeft") then
            jret <- moving = 2
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "IsMovingUp") then
            jret <- moving = 3
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "IsOnTop") then
            jret <- edge = 0
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "IsOnRight") then
            jret <- edge = 1
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "IsOnBottom") then
            jret <- edge = 2
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "IsOnLeft") then
            jret <- edge = 3
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || not (false || jsw2 = "IsMovingClockwise" || jsw2 = "IsMovingRight" || jsw2 = "IsMovingDown" || jsw2 = "IsMovingLeft" || jsw2 = "IsMovingUp" || jsw2 = "IsOnTop" || jsw2 = "IsOnRight" || jsw2 = "IsOnBottom" || jsw2 = "IsOnLeft")) then
            raise ((new JIllegalArgumentException(condition)))
            jfall2 <- true
        if jflow = 100002 then jflow <- 0
        jret
    
    member this.value(property: string) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let jsw3 = property
        let mutable jfall3 = false
        if jflow = 0 && (jfall3 || jsw3 = "HorizontalEdgeDuration") then
            jret <- this.horizontal
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "VerticalEdgeDuration") then
            jret <- this.vertical
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "Left") then
            jret <- this.left_jfield
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "Right") then
            jret <- this.right
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "Top") then
            jret <- this.top_jfield
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "Bottom") then
            jret <- this.bottom
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "Width") then
            jret <- this.right - this.left_jfield
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "Height") then
            jret <- this.bottom - this.top_jfield
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "LoopDuration") then
            jret <- this.duration()
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "CurrentTime") then
            jret <- this.progress * this.duration()
            jflow <- 1
            jfall3 <- true
        if jflow = 0 && (jfall3 || not (false || jsw3 = "HorizontalEdgeDuration" || jsw3 = "VerticalEdgeDuration" || jsw3 = "Left" || jsw3 = "Right" || jsw3 = "Top" || jsw3 = "Bottom" || jsw3 = "Width" || jsw3 = "Height" || jsw3 = "LoopDuration" || jsw3 = "CurrentTime")) then
            raise ((new JIllegalArgumentException(property)))
            jfall3 <- true
        if jflow = 100003 then jflow <- 0
        jret
    
    member this.toggle() : unit =
        this.clockwise <- not (this.clockwise)
    
    member this.set(property: string, value: float) : unit =
        let mutable jflow = 0
        let jsw4 = property
        let mutable jfall4 = false
        if jflow = 0 && (jfall4 || jsw4 = "SetLeft") then
            this.left_jfield <- value
            jflow <- 100004
            jfall4 <- true
        if jflow = 0 && (jfall4 || jsw4 = "SetRight") then
            this.right <- value
            jflow <- 100004
            jfall4 <- true
        if jflow = 0 && (jfall4 || jsw4 = "SetTop") then
            this.top_jfield <- value
            jflow <- 100004
            jfall4 <- true
        if jflow = 0 && (jfall4 || jsw4 = "SetBottom") then
            this.bottom <- value
            jflow <- 100004
            jfall4 <- true
        if jflow = 0 && (jfall4 || jsw4 = "SetHorizontalEdgeDuration") then
            this.horizontal <- JMath.max(0.001, value)
            jflow <- 100004
            jfall4 <- true
        if jflow = 0 && (jfall4 || jsw4 = "SetVerticalEdgeDuration") then
            this.vertical <- JMath.max(0.001, value)
            jflow <- 100004
            jfall4 <- true
        if jflow = 0 && (jfall4 || not (false || jsw4 = "SetLeft" || jsw4 = "SetRight" || jsw4 = "SetTop" || jsw4 = "SetBottom" || jsw4 = "SetHorizontalEdgeDuration" || jsw4 = "SetVerticalEdgeDuration")) then
            raise ((new JIllegalArgumentException(property)))
            jfall4 <- true
        if jflow = 100004 then jflow <- 0
    
    member this.ease(t: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if JString.equals("easeInOutSine", this.easing) then
            jret <- (float (1.0) - JMath.cos((JMath.PI * t))) * 0.5
            jflow <- 1
        if jflow = 0 then
            if JString.equals("easeInOutBack", this.easing) then
                let mutable s : float = 1.70158 * 1.525
                let mutable x : float = (if t < 0.5 then float (2.0) * t else (float (2.0) * t) - float (2.0))
                jret <- (if t < 0.5 then ((x * x) * (((s + float (1.0)) * x) - s)) / float (2.0) else (((x * x) * (((s + float (1.0)) * x) + s)) + float (2.0)) / float (2.0))
                jflow <- 1
            if jflow = 0 then
                if JString.equals("easeInOutQuad", this.easing) then
                    jret <- (if t < 0.5 then (float (2.0) * t) * t else float (1.0) - ((float (2.0) * (float (1.0) - t)) * (float (1.0) - t)))
                    jflow <- 1
                if jflow = 0 then
                    jret <- t
                    jflow <- 1
        jret
    
    member this.step(layer: GDGameLayer, millis: int64) : unit =
        let mutable jflow = 0
        if (JR.same(this, GDRectanglePath.EMPTY)) then
            jflow <- 1
        if jflow = 0 then
            let mutable dx : int = layer.getXP() - this.previousX
            let mutable dy : int = layer.getYP() - this.previousY
            this.left_jfield <- this.left_jfield + float (dx)
            this.right <- this.right + float (dx)
            this.top_jfield <- this.top_jfield + float (dy)
            this.bottom <- this.bottom + float (dy)
            let mutable time : float = this.duration() * this.progress
            let mutable edge : int = this.edge()
            let mutable x : float = this.left_jfield
            let mutable y : float = this.top_jfield
            let mutable width : float = this.right - this.left_jfield
            let mutable height : float = this.bottom - this.top_jfield
            let jsw5 = edge
            let mutable jfall5 = false
            if jflow = 0 && (jfall5 || jsw5 = 0) then
                x <- x + (width * this.ease((time / this.horizontal)))
                jflow <- 100005
                jfall5 <- true
            if jflow = 0 && (jfall5 || jsw5 = 1) then
                x <- this.right
                y <- y + (height * this.ease(((time - this.horizontal) / this.vertical)))
                jflow <- 100005
                jfall5 <- true
            if jflow = 0 && (jfall5 || jsw5 = 2) then
                y <- this.bottom
                x <- this.right - (width * this.ease((((time - this.horizontal) - this.vertical) / this.horizontal)))
                jflow <- 100005
                jfall5 <- true
            if jflow = 0 && (jfall5 || jsw5 = 3) then
                y <- this.bottom - (height * this.ease((((time - (float (2.0) * this.horizontal)) - this.vertical) / this.vertical)))
                jflow <- 100005
                jfall5 <- true
            if jflow = 0 && (jfall5 || not (false || jsw5 = 0 || jsw5 = 1 || jsw5 = 2 || jsw5 = 3)) then
                raise ((new JIllegalStateException()))
                jfall5 <- true
            if jflow = 100005 then jflow <- 0
            if jflow = 0 then
                this.previousX <- int (JMath.round(x))
                this.previousY <- int (JMath.round(y))
                layer.gdObject.setX(this.previousX)
                layer.gdObject.setY(this.previousY)
                layer.updatePosition()
                this.progress <- this.progress + (float (float (int64 (int64 (((if this.clockwise then 1 else -1)))) * millis)) / (float (1000.0) * this.duration()))
                this.progress <- this.progress - JMath.floor(this.progress)


