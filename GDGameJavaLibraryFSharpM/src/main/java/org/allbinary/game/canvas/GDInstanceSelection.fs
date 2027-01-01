namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDInstanceSelection =
    [<DefaultValue(false)>] val mutable members : IdentityHashMap
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDInstanceSelection.jclinitDone then
            GDInstanceSelection.jclinitDone <- true
            GDInstanceSelection.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDInstanceSelection()
    member this.jfields_GDInstanceSelection() : unit =
        this.members <- (new IdentityHashMap())
        ()
    
    member this.reset() : unit =
        this.members.clear()
        ()
    
    member this.include_(layer: GDGameLayer) : unit =
        ignore (this.members.put(layer, true))
        ()
    
    member this.includes(layer: GDGameLayer) : bool =
        JR.equals(true, this.members.get(layer))
    
    member this.consider(layer: GDGameLayer) : unit =
        if not (this.members.containsKey(layer)) then
            ignore (this.members.put(layer, false))
    
    member this.restrict(layers: ArrayList) : unit =
        let mutable i : int = layers.size() - 1
        while i >= 0 do
            let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if JR.equals(false, this.members.get(layer)) then
                ignore (layers.remove(i))
            i <- i - 1
    
    member this.choose(layers: ArrayList, random: Random) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable live : int = 0
        let jarr2 = JR.toArray(layers)
        let mutable ji2 = 0
        while ji2 < jarr2.Length do
            let mutable layer : GDGameLayer = (box (jarr2.[ji2]) :?> GDGameLayer)
            ji2 <- ji2 + 1
            this.consider(layer)
            if not (layer.isDestroyed()) then
                live <- live + 1
        if live = 0 then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable index : int = random.nextInt(live)
            let jarr3 = JR.toArray(layers)
            let mutable ji3 = 0
            while jflow = 0 && (ji3 < jarr3.Length) do
                let mutable layer : GDGameLayer = (box (jarr3.[ji3]) :?> GDGameLayer)
                ji3 <- ji3 + 1
                if (not (layer.isDestroyed())) && (((let jt = index in index <- index - 1; jt)) = 0) then
                    this.include_(layer)
                    jret <- true
                    jflow <- 1
                if jflow = 200003 then jflow <- 0
            if jflow = 100003 then jflow <- 0
            if jflow = 0 then
                jret <- false
                jflow <- 1
        jret
    
    member this.facing(subjects: ArrayList, targets: ArrayList, tolerance: float, inverted: bool) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable matched : bool = false
        if not (inverted) then
            let jarr4 = JR.toArray(targets)
            let mutable ji4 = 0
            while ji4 < jarr4.Length do
                let mutable layer : GDGameLayer = (box (jarr4.[ji4]) :?> GDGameLayer)
                ji4 <- ji4 + 1
                this.consider(layer)
        let jarr5 = JR.toArray(subjects)
        let mutable ji5 = 0
        while jflow = 0 && (ji5 < jarr5.Length) do
            let mutable first : GDGameLayer = (box (jarr5.[ji5]) :?> GDGameLayer)
            ji5 <- ji5 + 1
            this.consider(first)
            if first.isDestroyed() then
                jflow <- 200005
            if jflow = 0 then
                let mutable subject : GDObject = first.gdObject
                let mutable x : float = float (float (subject.X())) + (float (float (subject.width_jfield)) * 0.5)
                let mutable y : float = float (float (subject.Y())) + (float (float (subject.height_jfield)) * 0.5)
                let mutable any : bool = false
                let jarr6 = JR.toArray(targets)
                let mutable ji6 = 0
                while jflow = 0 && (ji6 < jarr6.Length) do
                    let mutable second : GDGameLayer = (box (jarr6.[ji6]) :?> GDGameLayer)
                    ji6 <- ji6 + 1
                    if ((JR.same(first, second))) || second.isDestroyed() then
                        jflow <- 200006
                    if jflow = 0 then
                        let mutable target : GDObject = second.gdObject
                        let mutable dx : float = (float (float (target.X())) + (float (float (target.width_jfield)) * 0.5)) - x
                        let mutable dy : float = (float (float (target.Y())) + (float (float (target.height_jfield)) * 0.5)) - y
                        let mutable angle : float = JMath.toDegrees(JMath.atan2(dy, dx))
                        let mutable delta : float = JMath.IEEEremainder((float (float (subject.Angle())) - angle), 360.0)
                        if JMath.abs(delta) <= (tolerance * 0.5) then
                            any <- true
                            if not (inverted) then
                                this.include_(second)
                    if jflow = 200006 then jflow <- 0
                if jflow = 100006 then jflow <- 0
                if jflow = 0 then
                    if any <> inverted then
                        this.include_(first)
                        matched <- true
            if jflow = 200005 then jflow <- 0
        if jflow = 100005 then jflow <- 0
        if jflow = 0 then
            jret <- matched
            jflow <- 1
        jret


