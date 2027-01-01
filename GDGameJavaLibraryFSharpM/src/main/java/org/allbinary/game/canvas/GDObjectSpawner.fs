namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDObjectSpawner =
    [<DefaultValue(false)>] val mutable children : ArrayList
    [<DefaultValue(false)>] val mutable maximum : int
    [<DefaultValue(false)>] val mutable offsetX : int
    [<DefaultValue(false)>] val mutable offsetY : int
    [<DefaultValue(false)>] val mutable last : int64
    [<DefaultValue(false)>] val mutable full : bool
    [<DefaultValue(false)>] val mutable unlimited : bool
    [<DefaultValue(false)>] val mutable capacity_jfield : int
    [<DefaultValue(false)>] val mutable period_jfield : float
    [<DefaultValue(false)>] val mutable spawned : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDObjectSpawner.jclinitDone then
            GDObjectSpawner.jclinitDone <- true
            GDObjectSpawner.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDObjectSpawner()
    member this.jfields_GDObjectSpawner() : unit =
        this.children <- (new ArrayList())
        ()
    
    member this.configure(period: float, capacity: int, maximum: int, offsetX: int, offsetY: int, unlimited: bool) : unit =
        this.period_jfield <- period
        this.capacity_jfield <- capacity
        this.maximum <- maximum
        this.offsetX <- offsetX
        this.offsetY <- offsetY
        this.unlimited <- unlimited
    
    member this.capacity() : int =
        this.capacity_jfield
    
    member this.period() : float =
        this.period_jfield
    
    member this.active() : int =
        this.children.size()
    
    member this.spawn(state: GDInstructionState, owner: GDGameLayer, target: GDExtensionObjectList) : unit =
        let mutable jflow = 0
        this.spawned <- false
        let mutable now : int64 = state.sceneTime()
        let mutable i : int = this.children.size() - 1
        while i >= 0 do
            let mutable child : GDGameLayer = (box (this.children.get(i)) :?> GDGameLayer)
            if child.isDestroyed() || (not (target.instances.contains(child))) then
                ignore (this.children.remove(i))
            i <- i - 1
        if (this.maximum > 0) && (this.children.size() >= this.maximum) then
            this.full <- true
            jflow <- 1
        if jflow = 0 then
            if this.full || (now < this.last) then
                this.last <- now
                this.full <- false
            if ((not (this.unlimited)) && (this.capacity_jfield <= 0)) || (float (float (now - this.last)) <= (float (1000.0) * this.period_jfield)) then
                jflow <- 1
            if jflow = 0 then
                let mutable child : GDGameLayer = target.create(state, (owner.gdObject.BoundingBoxCenterX() + this.offsetX), (owner.gdObject.BoundingBoxCenterY() + this.offsetY), owner.gdObject.gdLayerName)
                ignore (child.linkedGDGameLayerList.add(owner))
                ignore (owner.linkedGDGameLayerList.add(child))
                ignore (this.children.add(child))
                if not (this.unlimited) then
                    this.capacity_jfield <- this.capacity_jfield - 1
                this.last <- now
                this.spawned <- true


