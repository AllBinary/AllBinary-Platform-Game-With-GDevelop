namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPanelControls =
    [<DefaultValue(false)>] val mutable values : WeakHashMap
    [<DefaultValue(false)>] val mutable pending : WeakHashMap
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPanelControls.jclinitDone then
            GDPanelControls.jclinitDone <- true
            GDPanelControls.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDPanelControls()
    member this.jfields_GDPanelControls() : unit =
        this.values <- (new WeakHashMap())
        this.pending <- (new WeakHashMap())
        ()
    
    member this.update(state: GDInstructionState, sliders: BasicArrayList, min_: float, max_: float, step: float, initial: float) : unit =
        let mutable jflow = 0
        let mutable i : int = 0
        while jflow = 0 && (i < sliders.size()) do
            let mutable slider : GDGameLayer = (box (sliders.get(i)) :?> GDGameLayer)
            if not (this.values.containsKey(slider)) then
                let mutable range : Range = (new Range(min_, max_, step))
                ignore (this.values.put(slider, range))
                range.assign(slider, (if this.pending.containsKey(slider) then this.pending.remove(slider) else initial))
            let mutable range : Range = (box (this.values.get(slider)) :?> Range)
            if not (state.enabled(slider, "PanelSpriteSlider")) then
                if slider.Value() <> range.percent then
                    slider.setValue(range.percent)
                jflow <- 200001
            if jflow = 0 then
                if state.pressing(slider) then
                    let mutable x : int = state.pressingX(slider)
                    let mutable width : int = JMath.max(1, (slider.getX2() - slider.getXP()))
                    range.assign(slider, (min_ + (((max_ - min_) * float (float ((x - slider.getXP())))) / float (float (width)))))
                elif slider.Value() <> range.percent then
                    range.assign(slider, (min_ + (((max_ - min_) * float (float (slider.Value()))) / 100.0)))
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100001 then jflow <- 0
    
    member this.set(layer: GDGameLayer, value: float) : unit =
        if this.values.containsKey(layer) then
            this.values.get(layer).assign(layer, value)
        else
            ignore (this.pending.put(layer, value))
    
    member this.get(layer: GDGameLayer) : float =
        (if this.values.containsKey(layer) then this.values.get(layer).value_jfield else layer.Value())
    
    member this.reset() : unit =
        this.values.clear()
        this.pending.clear()
        ()


[<AllowNullLiteral>]
type Range =
    [<DefaultValue(false)>] val mutable min : float
    [<DefaultValue(false)>] val mutable max : float
    [<DefaultValue(false)>] val mutable step : float
    [<DefaultValue(false)>] val mutable value_jfield : float
    [<DefaultValue(false)>] val mutable percent : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Range.jclinitDone then
            Range.jclinitDone <- true
            Range.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (min_: float, max_: float, step: float) as this =
        {  }
        then
            this.jctor1(min_, max_, step)
    member this.jctor1(min_: float, max_: float, step: float) : unit =
        this.min <- min_
        this.max <- max_
        this.step <- step
        ()
    
    member this.assign(layer: GDGameLayer, input: float) : unit =
        let mutable normalized : float = (if this.step > float (0.0) then this.min + (float (float (JMath.round(((input - this.min) / this.step)))) * this.step) else input)
        this.value_jfield <- JMath.max(this.min, JMath.min(this.max, normalized))
        this.percent <- (if this.max > this.min then int (JMath.round((((this.value_jfield - this.min) * float (100.0)) / (this.max - this.min)))) else 0)
        layer.setValue(this.percent)
        ()


