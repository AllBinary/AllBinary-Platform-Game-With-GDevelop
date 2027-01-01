namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDAbsorbus =
    static member REFERENCE_DIAMETER : float32 = 124.0f
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDAbsorbus.jclinitDone then
            GDAbsorbus.jclinitDone <- true
            GDAbsorbus.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new () =
        {  }
    
    static member selected(candidates: ArrayList, picked: GDGameLayer[], slot: int, newest: bool) : GDGameLayer =
        let mutable jflow = 0
        let mutable jret : GDGameLayer = Unchecked.defaultof<GDGameLayer>
        if ((slot >= 0) && (slot < picked.Length)) && candidates.contains(picked.[slot]) then
            jret <- picked.[slot]
            jflow <- 1
        if jflow = 0 then
            let jarr1 = picked
            let mutable ji1 = 0
            while jflow = 0 && (ji1 < jarr1.Length) do
                let mutable candidate : GDGameLayer = jarr1.[ji1]
                ji1 <- ji1 + 1
                if (not (JR.same(candidate, null))) && candidates.contains(candidate) then
                    jret <- candidate
                    jflow <- 1
                if jflow = 200001 then jflow <- 0
            if jflow = 100001 then jflow <- 0
            if jflow = 0 then
                jret <- candidates.get((if newest then candidates.size() - 1 else 0))
                jflow <- 1
        jret
    
    static member execute(data: GDInstruction, action: string, picked: GDGameLayer[], sourceSlot: int, targetSlot: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable place : bool = JString.equals(action, "Absorbus::PlaceImage")
        let mutable remove : bool = JString.equals(action, "Absorbus::RemoveWithImage")
        let mutable sources : ArrayList = (new ArrayList())
        let mutable targets : ArrayList = (new ArrayList())
        data.collect(data.p(1), sources)
        data.collect(data.p((if place || remove then 2 else 3)), targets)
        if sources.isEmpty() || targets.isEmpty() then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable first : GDGameLayer = GDAbsorbus.selected(sources, picked, sourceSlot, place)
            if first.isDestroyed() then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                if remove then
                    let mutable attached : bool = false
                    let jarr2 = JR.toArray(targets)
                    let mutable ji2 = 0
                    while ji2 < jarr2.Length do
                        let mutable image : GDGameLayer = (box (jarr2.[ji2]) :?> GDGameLayer)
                        ji2 <- ji2 + 1
                        if (not (image.isDestroyed())) && data.state.attached(image, first) then
                            image.setDestroyed(true)
                            attached <- true
                    if attached then
                        first.setDestroyed(true)
                    jret <- attached
                    jflow <- 1
                if jflow = 0 then
                    let mutable second : GDGameLayer = GDAbsorbus.selected(targets, picked, targetSlot, place)
                    if ((JR.same(second, first))) || second.isDestroyed() then
                        jret <- false
                        jflow <- 1
                    if jflow = 0 then
                        if place then
                            let mutable scale : float32 = float32 (first.gdObject.width_jfield) / GDAbsorbus.REFERENCE_DIAMETER
                            second.gdObject.scaleX <- scale
                            second.gdObject.scaleY <- scale
                            second.setScalable()
                            GDAbsorbus.center(second, first.gdObject.CenterX(), first.gdObject.CenterY())
                            jret <- true
                            jflow <- 1
                        if jflow = 0 then
                            let mutable physics : GDPhysicsWorld = data.state.physics()
                            if not (physics.ready()) then
                                jret <- false
                                jflow <- 1
                            if jflow = 0 then
                                let mutable dx : float = float (second.gdObject.CenterX() - first.gdObject.CenterX())
                                let mutable dy : float = float (second.gdObject.CenterY() - first.gdObject.CenterY())
                                let mutable vx : float = physics.velocity(first, true)
                                let mutable vy : float = physics.velocity(first, false)
                                let mutable otherX : float = physics.velocity(second, true)
                                let mutable otherY : float = physics.velocity(second, false)
                                if JString.equals(action, "Absorbus::AreGoingNearer") then
                                    jret <- ((dx * (vx - otherX)) + (dy * (vy - otherY))) > float (0.0)
                                    jflow <- 1
                                if jflow = 0 then
                                    let mutable diameter : float = first.gdObject.width_jfield
                                    let mutable other : float = second.gdObject.width_jfield
                                    let mutable reduced : float = JMath.max(0, (float (2 * JMath.hypot(dx, dy)) - diameter))
                                    if (reduced >= other) || (diameter <= float (0.0)) then
                                        jret <- false
                                        jflow <- 1
                                    if jflow = 0 then
                                        let mutable original : float = diameter * diameter
                                        let mutable transferred : float = (other * other) - (reduced * reduced)
                                        let mutable total : float = original + transferred
                                        GDAbsorbus.resize(physics, first, int (JMath.round(JMath.sqrt(total))))
                                        GDAbsorbus.resize(physics, second, int (JMath.round(reduced)))
                                        physics.velocity(first, (((vx * original) + (otherX * transferred)) / total), (((vy * original) + (otherY * transferred)) / total))
                                        jret <- true
                                        jflow <- 1
        jret
    
    static member center(layer: GDGameLayer, x: int, y: int) : unit =
        layer.setPosition(((layer.getXP() + x) - layer.gdObject.CenterX()), ((layer.getYP() + y) - layer.gdObject.CenterY()), layer.getZP())
        layer.updateGDObject(0L)
        ()
    
    static member resize(physics: GDPhysicsWorld, layer: GDGameLayer, size: int) : unit =
        let mutable anyType : GDObject = layer.gdObject
        let mutable x : int = anyType.CenterX()
        let mutable y : int = anyType.CenterY()
        anyType.scaleX <- anyType.scaleX * (float32 (size) / float32 (float32 (JMath.max(1, anyType.width_jfield))))
        anyType.scaleY <- anyType.scaleY * (float32 (size) / float32 (float32 (JMath.max(1, anyType.height_jfield))))
        anyType.updateSize(size, size)
        layer.updateSize()
        layer.setScalable()
        GDAbsorbus.center(layer, x, y)
        physics.resizeCircle(layer, size)
        ()


