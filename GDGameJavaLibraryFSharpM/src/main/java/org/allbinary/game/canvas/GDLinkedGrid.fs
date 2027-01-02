namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDLinkedGrid =
    static member DISTANCE : string = "__linkTools.weightSum"
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDLinkedGrid.jclinitDone then
            GDLinkedGrid.jclinitDone <- true
            GDLinkedGrid.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new () =
        {  }
    
    static member enqueue(open_: ArrayList, node: GDLinkedGrid_Node) : unit =
        let mutable left : int = 0
        let mutable right : int = open_.size()
        while left < right do
            let mutable middle : int = (left + right) / 2
            let mutable current : GDLinkedGrid_Node = (box (open_.get(middle)) :?> GDLinkedGrid_Node)
            if (current.cost < node.cost) || ((current.cost = node.cost) && (current.depth < node.depth)) then
                right <- middle
            else
                left <- middle + 1
        ignore (open_.add(left, node))
        ()
    
    static member pathAction(data: GDInstruction, operation: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        data.collect(data.p(0), data.selection)
        let mutable terrain : ArrayList = (new ArrayList())
        let mutable destinations : ArrayList = (new ArrayList())
        if JString.equals(operation, "MoveTo") then
            data.collect(data.p(2), terrain)
            data.collect(data.p(3), destinations)
        let mutable result : bool = false
        data.selected <- 0
        while jflow = 0 && (data.selected < data.selection.size()) do
            let mutable actor : GDGameLayer = (box (data.selection.get(data.selected)) :?> GDGameLayer)
            if actor.isDestroyed() then
                jflow <- 200007
            if jflow = 0 then
                if JString.equals(operation, "MoveTo") then
                    let mutable motion : GDLinkedGrid_Motion = (new GDLinkedGrid_Motion())
                    if motion.route(data, actor, terrain, destinations, data.text(data.p(4))) then
                        ignore (data.state.linkMotion.put(actor, motion))
                        result <- true
                    else
                        ignore (data.state.linkMotion.remove(actor))
                    jflow <- 200007
                if jflow = 0 then
                    let mutable motion : GDLinkedGrid_Motion = (box (data.state.linkMotion.get(actor)) :?> GDLinkedGrid_Motion)
                    if (JR.same(motion, null)) then
                        jflow <- 200007
                    if jflow = 0 then
                        if JString.equals(operation, "ForgetPath") then
                            ignore (data.state.linkMotion.remove(actor))
                            result <- true
                        elif ((JString.equals(operation, "HasReachedNode") && motion.atNode) || (JString.equals(operation, "HasReachedDestination") && motion.arrived())) || (JString.equals(operation, "IsMoving") && motion.moving()) then
                            result <- true
            if jflow = 200007 then jflow <- 0
            if jflow = 0 then data.selected <- data.selected + 1
        if jflow = 100007 then jflow <- 0
        if jflow = 0 then
            jret <- result
            jflow <- 1
        jret
    
    static member reach(data: GDInstruction, node: int, weighted: bool) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable matches : GDInstanceSelection = data.state.picks(node)
        matches.reset()
        let mutable candidates : ArrayList = (new ArrayList())
        data.collectScene(data.p(1), candidates)
        let jarr8 = JR.toArray(candidates)
        let mutable ji8 = 0
        while ji8 < jarr8.Length do
            let mutable layer : GDGameLayer = (box (jarr8.[ji8]) :?> GDGameLayer)
            ji8 <- ji8 + 1
            matches.consider(layer)
        data.collect(data.p(1), candidates)
        let mutable available : IdentityHashMap = (new IdentityHashMap())
        let jarr9 = JR.toArray(candidates)
        let mutable ji9 = 0
        while ji9 < jarr9.Length do
            let mutable layer : GDGameLayer = (box (jarr9.[ji9]) :?> GDGameLayer)
            ji9 <- ji9 + 1
            if not (layer.isDestroyed()) then
                ignore (available.put(layer, true))
        let mutable targets : ArrayList = (new ArrayList())
        data.collect(data.p(2), targets)
        if targets.isEmpty() || available.isEmpty() then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable initial : string = (if weighted then data.text(data.p(3)) else "")
            let mutable limit : float = data.n((if weighted then 4 else 3))
            let mutable costClass : string = data.text(data.p((if weighted then 5 else 4)))
            let mutable maxDepth : float = (if weighted then data.n(6) else float (Integer.MAX_VALUE))
            let mutable skipFirst : bool = weighted && (JString.equalsIgnoreCase("yes", data.p(7)) || JString.equalsIgnoreCase("true", data.p(7)))
            let mutable path : string = JR.nn("linktools_Cost.") + JR.nn(costClass)
            let mutable open_ : ArrayList = (new ArrayList())
            let jarr10 = JR.toArray(targets)
            let mutable ji10 = 0
            while jflow = 0 && (ji10 < jarr10.Length) do
                let mutable target : GDGameLayer = (box (jarr10.[ji10]) :?> GDGameLayer)
                ji10 <- ji10 + 1
                if target.isDestroyed() then
                    jflow <- 200010
                if jflow = 0 then
                    let mutable start : float = (if JString.isEmpty(initial) then 0.0 else data.numericVariable(target.gdObject, initial))
                    data.variables.set(target.gdObject, GDLinkedGrid.DISTANCE, Double.valueOf(start))
                    GDLinkedGrid.enqueue(open_, (new GDLinkedGrid_Node(target, start, 0)))
                if jflow = 200010 then jflow <- 0
            if jflow = 100010 then jflow <- 0
            if jflow = 0 then
                let mutable found : bool = false
                while jflow = 0 && (not (open_.isEmpty())) do
                    let mutable current : GDLinkedGrid_Node = (box (open_.remove((open_.size() - 1))) :?> GDLinkedGrid_Node)
                    if (float (current.depth)) >= maxDepth then
                        jflow <- 200011
                    if jflow = 0 then
                        let mutable links : BasicArrayList = current.layer.linkedGDGameLayerList
                        let mutable i : int = 0
                        while jflow = 0 && (i < links.size()) do
                            let mutable next : GDGameLayer = (box (links.get(i)) :?> GDGameLayer)
                            if not (available.containsKey(next)) then
                                jflow <- 200012
                            if jflow = 0 then
                                if (not (JString.isEmpty(costClass))) && (not (data.variables.has(next.gdObject, path))) then
                                    jflow <- 200012
                                if jflow = 0 then
                                    let mutable terrain : float = (if JString.isEmpty(costClass) then 1.0 else data.numericVariable(next.gdObject, path))
                                    let mutable cost : float = (if (terrain = (0.0)) || weighted then terrain else 1.0)
                                    if (current.cost + cost) > limit then
                                        jflow <- 200012
                                    if jflow = 0 then
                                        let mutable sum : float = (if skipFirst && (current.depth = 0) then current.cost else current.cost + cost)
                                        ignore (available.remove(next))
                                        matches.include_(next)
                                        found <- true
                                        data.variables.set(next.gdObject, GDLinkedGrid.DISTANCE, Double.valueOf(sum))
                                        GDLinkedGrid.enqueue(open_, (new GDLinkedGrid_Node(next, sum, (current.depth + 1))))
                            if jflow = 200012 then jflow <- 0
                            if jflow = 0 then i <- i + 1
                        if jflow = 100012 then jflow <- 0
                    if jflow = 200011 then jflow <- 0
                if jflow = 100011 then jflow <- 0
                if jflow = 0 then
                    jret <- found
                    jflow <- 1
        jret
    
    static member snap(data: GDInstruction) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable width : float = data.n(2)
        let mutable height : float = data.n(3)
        if not (((width > (0.0)) && (height > (0.0)))) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable offsetX : float = data.n(4)
            let mutable offsetY : float = data.n(5)
            data.collect(data.p(1), data.selection)
            let jarr13 = JR.toArray(data.selection)
            let mutable ji13 = 0
            while jflow = 0 && (ji13 < jarr13.Length) do
                let mutable layer : GDGameLayer = (box (jarr13.[ji13]) :?> GDGameLayer)
                ji13 <- ji13 + 1
                if layer.isDestroyed() then
                    jflow <- 200013
                if jflow = 0 then
                    let mutable x : float = ((float (layer.gdObject.X())) - offsetX) / width
                    let mutable y : float = ((float (layer.gdObject.Y())) - offsetY) / height
                    let mutable col : int64 = JMath.round(((2.0) * x))
                    let mutable row : int64 = JMath.round(((2.0) * y))
                    if (JR.irem((col + row), (2L))) <> (0L) then
                        let mutable dx : float = x - ((float (col)) * 0.5)
                        let mutable dy : float = y - ((float (row)) * 0.5)
                        if JMath.abs(dx) > JMath.abs(dy) then
                            col <- col + (int64 ((if dx > (0.0) then 1 else -1)))
                        else
                            row <- row + (int64 ((if dy > (0.0) then 1 else -1)))
                    layer.setPosition(int (JMath.round((offsetX + (((float (col)) * 0.5) * width)))), int (JMath.round((offsetY + (((float (row)) * 0.5) * height)))), layer.getZP())
                    layer.updateGDObject(0L)
                if jflow = 200013 then jflow <- 0
            if jflow = 100013 then jflow <- 0
            if jflow = 0 then
                jret <- true
                jflow <- 1
        jret
    
    static member linkIsometric(data: GDInstruction) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable width : float = data.n(3)
        let mutable height : float = data.n(4)
        if not (((width > (0.0)) && (height > (0.0)))) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable diagonal : bool = JString.equalsIgnoreCase("yes", data.p(5)) || JString.equalsIgnoreCase("true", data.p(5))
            let mutable neighbors : ArrayList = (new ArrayList())
            data.collect(data.p(1), data.selection)
            data.collect(data.p(2), neighbors)
            let jarr14 = JR.toArray(data.selection)
            let mutable ji14 = 0
            while jflow = 0 && (ji14 < jarr14.Length) do
                let mutable source : GDGameLayer = (box (jarr14.[ji14]) :?> GDGameLayer)
                ji14 <- ji14 + 1
                if source.isDestroyed() then
                    jflow <- 200014
                if jflow = 0 then
                    let jarr15 = JR.toArray(neighbors)
                    let mutable ji15 = 0
                    while jflow = 0 && (ji15 < jarr15.Length) do
                        let mutable neighbor : GDGameLayer = (box (jarr15.[ji15]) :?> GDGameLayer)
                        ji15 <- ji15 + 1
                        if ((JR.same(source, neighbor))) || neighbor.isDestroyed() then
                            jflow <- 200015
                        if jflow = 0 then
                            let mutable x : float = float (JMath.abs((source.gdObject.X() - neighbor.gdObject.X())))
                            let mutable y : float = float (JMath.abs((source.gdObject.Y() - neighbor.gdObject.Y())))
                            if GDLinkedGrid.inCell((x - (width * 0.5)), (y - (height * 0.5)), width, height) || (diagonal && (GDLinkedGrid.inCell((x - width), y, width, height) || GDLinkedGrid.inCell(x, (y - height), width, height))) then
                                GDInstruction.link(source, neighbor)
                        if jflow = 200015 then jflow <- 0
                    if jflow = 100015 then jflow <- 0
                if jflow = 200014 then jflow <- 0
            if jflow = 100014 then jflow <- 0
            if jflow = 0 then
                jret <- true
                jflow <- 1
        jret
    
    static member inCell(x: float, y: float, width: float, height: float) : bool =
        ((JMath.abs(x) / width) + (JMath.abs(y) / height)) < 0.5


[<AllowNullLiteral>]
type GDLinkedGrid_Node =
    [<DefaultValue(false)>] val mutable layer : GDGameLayer
    [<DefaultValue(false)>] val mutable cost : float
    [<DefaultValue(false)>] val mutable depth : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDLinkedGrid_Node.jclinitDone then
            GDLinkedGrid_Node.jclinitDone <- true
            GDLinkedGrid_Node.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (layer: GDGameLayer, cost: float, depth: int) as this =
        {  }
        then
            this.jctor1(layer, cost, depth)
    member this.jctor1(layer: GDGameLayer, cost: float, depth: int) : unit =
        this.layer <- layer
        this.cost <- cost
        this.depth <- depth
        ()


[<AllowNullLiteral>]
type GDLinkedGrid_Motion =
    [<DefaultValue(false)>] val mutable path : ArrayList
    [<DefaultValue(false)>] val mutable next : int
    [<DefaultValue(false)>] val mutable x : float
    [<DefaultValue(false)>] val mutable y : float
    [<DefaultValue(false)>] val mutable speed : float
    [<DefaultValue(false)>] val mutable atNode : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDLinkedGrid_Motion.jclinitDone then
            GDLinkedGrid_Motion.jclinitDone <- true
            GDLinkedGrid_Motion.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDLinkedGrid_Motion()
    member this.jfields_GDLinkedGrid_Motion() : unit =
        this.path <- (new ArrayList())
        ()
    
    member this.moving() : bool =
        this.next < this.path.size()
    
    member this.arrived() : bool =
        this.atNode && (not (this.moving()))
    
    member this.route(data: GDInstruction, actor: GDGameLayer, terrain: ArrayList, destinations: ArrayList, costClass: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        ignore (this.path.clear())
        this.next <- 0
        this.atNode <- false
        this.speed <- 0.0
        this.x <- float (actor.gdObject.X())
        this.y <- float (actor.gdObject.Y())
        let mutable toward : IdentityHashMap = (new IdentityHashMap())
        let mutable available : IdentityHashMap = (new IdentityHashMap())
        let jarr2 = JR.toArray(terrain)
        let mutable ji2 = 0
        while ji2 < jarr2.Length do
            let mutable cell : GDGameLayer = (box (jarr2.[ji2]) :?> GDGameLayer)
            ji2 <- ji2 + 1
            if not (cell.isDestroyed()) then
                ignore (available.put(cell, true))
        let mutable open_ : ArrayList = (new ArrayList())
        let jarr3 = JR.toArray(destinations)
        let mutable ji3 = 0
        while ji3 < jarr3.Length do
            let mutable destination : GDGameLayer = (box (jarr3.[ji3]) :?> GDGameLayer)
            ji3 <- ji3 + 1
            if not (destination.isDestroyed()) then
                ignore (open_.add((new GDLinkedGrid_Node(destination, 0.0, 0))))
                ignore (available.remove(destination))
        let mutable field : string = JR.nn("linktools_Cost.") + JR.nn(costClass)
        while jflow = 0 && ((not (open_.isEmpty())) && (not (toward.containsKey(actor)))) do
            let mutable current : GDLinkedGrid_Node = (box (open_.remove((open_.size() - 1))) :?> GDLinkedGrid_Node)
            let mutable linked : BasicArrayList = current.layer.linkedGDGameLayerList
            let mutable i : int = 0
            while jflow = 0 && (i < linked.size()) do
                let mutable adjacent : GDGameLayer = (box (linked.get(i)) :?> GDGameLayer)
                if (JR.same(adjacent, actor)) then
                    ignore (toward.put(actor, current.layer))
                    jflow <- 100005
                if jflow = 0 then
                    if (JR.same(((box (available.remove(adjacent)) :?> Boolean)), null)) then
                        jflow <- 200005
                    if jflow = 0 then
                        if (not (JString.isEmpty(costClass))) && (not (data.variables.has(adjacent.gdObject, field))) then
                            jflow <- 200005
                        if jflow = 0 then
                            let mutable weight : float = (if JString.isEmpty(costClass) then 1.0 else data.numericVariable(adjacent.gdObject, field))
                            ignore (toward.put(adjacent, current.layer))
                            GDLinkedGrid.enqueue(open_, (new GDLinkedGrid_Node(adjacent, (current.cost + weight), (current.depth + 1))))
                if jflow = 200005 then jflow <- 0
                if jflow = 0 then i <- i + 1
            if jflow = 100005 then jflow <- 0
            if jflow = 200004 then jflow <- 0
        if jflow = 100004 then jflow <- 0
        if jflow = 0 then
            let mutable step : GDGameLayer = actor
            while toward.containsKey(step) do
                let mutable destination : GDGameLayer = (box (toward.get(step)) :?> GDGameLayer)
                if (destination.gdObject.X() <> step.gdObject.X()) || (destination.gdObject.Y() <> step.gdObject.Y()) then
                    ignore (this.path.add(([| destination.gdObject.X(); destination.gdObject.Y() |] : int[])))
                step <- destination
            jret <- this.moving()
            jflow <- 1
        jret
    
    member this.step(actor: GDGameLayer, millis: int64, acceleration: float, maximum: float, rotate: bool, rotationSpeed: float, offset: float) : unit =
        let mutable jflow = 0
        if not (this.moving()) then
            jflow <- 1
        if jflow = 0 then
            let mutable dt : float = (float (millis)) / 1000.0
            this.speed <- JMath.min(maximum, (this.speed + (acceleration * dt)))
            let mutable target : int[] = (box (this.path.get(this.next)) :?> int[])
            let mutable dx : float = (float (target.[0])) - this.x
            let mutable dy : float = (float (target.[1])) - this.y
            let mutable remaining : float = JMath.hypot(dx, dy)
            let mutable travel : float = this.speed * dt
            this.atNode <- remaining <= travel
            if this.atNode then
                this.x <- float (target.[0])
                this.y <- float (target.[1])
                this.next <- this.next + 1
                if not (this.moving()) then
                    this.speed <- 0.0
            else
                this.x <- this.x + ((dx * travel) / remaining)
                this.y <- this.y + ((dy * travel) / remaining)
            if rotate then
                let mutable heading : float = JMath.toDegrees(JMath.atan2(dy, dx)) + offset
                let mutable angle : float = float (actor.gdObject.Angle())
                let mutable turn : float = JMath.IEEEremainder((heading - angle), 360.0)
                let mutable maxTurn : float = rotationSpeed * dt
                actor.gdObject.setAngle(int16 (JMath.round((angle + JMath.max(-(maxTurn), JMath.min(maxTurn, turn))))), actor)
            actor.setPosition(int (JMath.round(this.x)), int (JMath.round(this.y)), actor.getZP())
            actor.updateGDObject(0L)
        ()


