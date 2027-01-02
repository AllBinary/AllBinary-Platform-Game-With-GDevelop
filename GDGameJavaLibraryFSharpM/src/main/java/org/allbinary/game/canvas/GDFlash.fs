namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDFlash =
    [<DefaultValue(false)>] val mutable kind : string
    [<DefaultValue(false)>] val mutable halfPeriod : float
    [<DefaultValue(false)>] val mutable elapsed : int64
    [<DefaultValue(false)>] val mutable duration : int64
    [<DefaultValue(false)>] val mutable running_jfield : bool
    [<DefaultValue(false)>] val mutable original : bool
    [<DefaultValue(false)>] val mutable opacity : float32
    [<DefaultValue(false)>] val mutable target : float
    [<DefaultValue(false)>] val mutable color : BasicColor
    [<DefaultValue(false)>] val mutable tint : BasicColor
    [<DefaultValue(false)>] val mutable effect : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDFlash.jclinitDone then
            GDFlash.jclinitDone <- true
            GDFlash.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDFlash() : unit =
        this.effect <- ""
        ()
    
    new (kind: string, period: float) as this =
        {  }
        then
            this.jfields_GDFlash()
            this.jctor1(kind, period)
    member this.jctor1(kind: string, period: float) : unit =
        this.kind <- kind
        this.halfPeriod <- period
        ()
    
    member this.running() : bool =
        this.running_jfield
    
    member this.period() : float =
        this.halfPeriod
    
    member this.period(seconds: float) : unit =
        this.halfPeriod <- JMath.max(0.001, seconds)
    
    member this.start(layer: GDGameLayer, state: GDInstructionState, seconds: float, tint: BasicColor, target: float, effect: string) : unit =
        if this.running_jfield && (not (JString.equals(this.effect, effect))) then
            this.stop(layer, state)
        if not (this.running_jfield) then
            this.color <- layer.gdObject.basicColor
            this.opacity <- layer.gdObject.opacity
            this.original <- (if JString.equals(this.kind, "FlashEffect") then Boolean.parseBoolean((box (state.effects(layer).getOrDefault(effect, "false")) :?> string)) else layer.isVisible())
            this.running_jfield <- true
            this.elapsed <- 0L
        this.tint <- tint
        this.effect <- effect
        this.target <- JMath.max(0.0, JMath.min(255.0, target))
        this.duration <- (if seconds > (0.0) then this.elapsed + JMath.max(1L, JMath.round((seconds * (1000.0)))) else 0L)
        this.step(layer, state, 0L)
        ()
    
    member this.stop(layer: GDGameLayer, state: GDInstructionState) : unit =
        if this.running_jfield then
            this.running_jfield <- false
            this.apply(layer, state, false, 0.0)
    
    member this.step(layer: GDGameLayer, state: GDInstructionState, delta: int64) : unit =
        let mutable jflow = 0
        if not (this.running_jfield) then
            jflow <- 1
        if jflow = 0 then
            this.elapsed <- this.elapsed + delta
            if (this.duration > (0L)) && (this.elapsed >= this.duration) then
                this.stop(layer, state)
                jflow <- 1
            if jflow = 0 then
                let mutable phase : float = ((float (this.elapsed)) / JMath.max(1.0, ((1000.0) * this.halfPeriod))) % (2.0)
                let mutable t : float = (if phase <= (1.0) then phase else (2.0) - phase)
                let mutable ease : float = (if t < 0.5 then (((4.0) * t) * t) * t else (1.0) - ((((4.0) * ((1.0) - t)) * ((1.0) - t)) * ((1.0) - t)))
                this.apply(layer, state, (phase < (1.0)), ease)
        ()
    
    member this.apply(layer: GDGameLayer, state: GDInstructionState, on: bool, ease: float) : unit =
        let mutable jflow = 0
        let jsw1 = this.kind
        let mutable jfall1 = false
        if jflow = 0 && (jfall1 || jsw1 = "Flash") then
            layer.setVisible((on <> this.original))
            jflow <- 100001
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "FlashColor") then
            layer.gdObject.basicColor <- (if on then this.tint else this.color)
            layer.setBasicColor(layer.gdObject.basicColor)
            jflow <- 100001
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "FlashOpacity") then
            layer.gdObject.opacity <- float32 (((float (this.opacity)) + ((this.target - (float (this.opacity))) * ease)))
            layer.updateGDObject(0L)
            jflow <- 100001
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "FlashEffect") then
            ignore (state.effects(layer).put(this.effect, Boolean.toString((on <> this.original))))
            jflow <- 100001
            jfall1 <- true
        if jflow = 100001 then jflow <- 0


