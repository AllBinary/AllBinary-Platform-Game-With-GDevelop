namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDRtsSelection =
    [<DefaultValue(false)>] val mutable selected_jfield : HashSet
    [<DefaultValue(false)>] val mutable preview : HashSet
    [<DefaultValue(false)>] val mutable startX : int
    [<DefaultValue(false)>] val mutable startY : int
    [<DefaultValue(false)>] val mutable dragging : bool
    [<DefaultValue(false)>] val mutable additive : bool
    [<DefaultValue(false)>] val mutable subtractive : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRtsSelection.jclinitDone then
            GDRtsSelection.jclinitDone <- true
            GDRtsSelection.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDRtsSelection()
    member this.jfields_GDRtsSelection() : unit =
        this.selected_jfield <- (new HashSet())
        this.preview <- (new HashSet())
        ()
    
    member this.reset() : unit =
        ignore (this.selected_jfield.clear())
        ignore (this.preview.clear())
        this.dragging <- false
    
    member this.contains(unit_: GDGameLayer, pending: bool) : bool =
        ((if pending then this.preview else this.selected_jfield)).contains(unit_)
    
    member this.update(state: GDInstructionState, units: ArrayList, painter: GDGameLayer, x: int, y: int, button: string, add: string, subtract: string, color: int) : unit =
        let mutable jflow = 0
        painter.control().beginFrame()
        let mutable pressed : bool = state.pointerDown(button)
        if pressed && (not (this.dragging)) then
            this.dragging <- true
            this.startX <- x
            this.startY <- y
            this.additive <- state.held(add)
            this.subtractive <- state.held(subtract)
            if (not (this.additive)) && (not (this.subtractive)) then
                ignore (this.selected_jfield.clear())
        if not (this.dragging) then
            jflow <- 1
        if jflow = 0 then
            let mutable left : int = JMath.min(this.startX, x)
            let mutable right : int = JMath.max(this.startX, x)
            let mutable top : int = JMath.min(this.startY, y)
            let mutable bottom : int = JMath.max(this.startY, y)
            let mutable box_ : bool = (left <> right) && (top <> bottom)
            if pressed && box_ then
                painter.control().rectangle(left, top, right, bottom, color)
            ignore (this.preview.clear())
            let jarr1 = JR.toArray(units)
            let mutable ji1 = 0
            while jflow = 0 && (ji1 < jarr1.Length) do
                let mutable unit_ : GDGameLayer = (box (jarr1.[ji1]) :?> GDGameLayer)
                ji1 <- ji1 + 1
                if unit_.isDestroyed() then
                    ignore (this.selected_jfield.remove(unit_))
                    jflow <- 200001
                if jflow = 0 then
                    let mutable anyType : GDObject = unit_.gdObject
                    let mutable centerX : int = anyType.CenterX() - unit_.spriteOriginX()
                    let mutable centerY : int = anyType.CenterY() - unit_.spriteOriginY()
                    let mutable contains : bool = (if box_ then (((centerX >= left) && (centerX <= right)) && (centerY >= top)) && (centerY <= bottom) else unit_.pathContains(x, y))
                    if contains then
                        ignore (this.preview.add(unit_))
                if jflow = 200001 then jflow <- 0
            if jflow = 100001 then jflow <- 0
            if jflow = 0 then
                if not (pressed) then
                    if this.subtractive then
                        ignore (this.selected_jfield.removeAll(this.preview))
                    else
                        ignore (this.selected_jfield.addAll(this.preview))
                    ignore (this.preview.clear())
                    this.dragging <- false


