namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDDungeonGenerator =
    [<DefaultValue(false)>] val mutable random : Random
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable tiles : int[]
    [<DefaultValue(false)>] val mutable rooms_jfield : ArrayList
    [<DefaultValue(false)>] val mutable steps : int
    [<DefaultValue(false)>] val mutable restarts : int
    static member CORRIDOR : int = -1
    static member FLOOR : int = -2
    static member MAX_CELLS : int = 65536
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDDungeonGenerator.jclinitDone then
            GDDungeonGenerator.jclinitDone <- true
            GDDungeonGenerator.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDDungeonGenerator() : unit =
        this.rooms_jfield <- (new ArrayList())
        ()
    
    new (width: int, height: int, random: Random) as this =
        {  }
        then
            this.jfields_GDDungeonGenerator()
            this.jctor1(width, height, random)
    member this.jctor1(width: int, height: int, random: Random) : unit =
        if ((width < 3) || (height < 3)) || (width > (JR.idiv(GDDungeonGenerator.MAX_CELLS, height))) then
            raise ((new JIllegalArgumentException("Invalid dungeon grid")))
        this.width_jfield <- width
        this.height_jfield <- height
        this.tiles <- (Array.zeroCreate<int> (width * height))
        this.random <- random
        ()
    
    member this.range(min_: int, max_: int) : int =
        min_ + this.random.nextInt(JMath.max(1, ((max_ - min_) + 1)))
    
    member this.free(x: int, y: int, w: int, h: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable row : int = y - 1
        while jflow = 0 && (row <= (y + h)) do
            let mutable col : int = x - 1
            while jflow = 0 && (col <= (x + w)) do
                if this.tiles.[(row * this.width_jfield) + col] <> 0 then
                    jret <- false
                    jflow <- 1
                if jflow = 200002 then jflow <- 0
                if jflow = 0 then col <- col + 1
            if jflow = 100002 then jflow <- 0
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then row <- row + 1
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            jret <- true
            jflow <- 1
        jret
    
    member this.rooms(count: int, minW: int, maxW: int, minH: int, maxH: int, attempts: int, thickness: int, loop: bool, extra: int) : unit =
        let mutable jflow = 0
        if (minW > (this.width_jfield - 2)) || (minH > (this.height_jfield - 2)) then
            jflow <- 1
        if jflow = 0 then
            let mutable attempt : int = 0
            while jflow = 0 && ((attempt < attempts) && (this.rooms_jfield.size() < count)) do
                let mutable w : int = this.range(JMath.max(1, minW), JMath.min((this.width_jfield - 2), maxW))
                let mutable h : int = this.range(JMath.max(1, minH), JMath.min((this.height_jfield - 2), maxH))
                let mutable x : int = this.range(1, ((this.width_jfield - w) - 1))
                let mutable y : int = this.range(1, ((this.height_jfield - h) - 1))
                if not (this.free(x, y, w, h)) then
                    jflow <- 200003
                if jflow = 0 then
                    ignore (this.rooms_jfield.add(([| x; y; w; h |] : int[])))
                    let mutable row : int = y
                    while row < (y + h) do
                        let mutable col : int = x
                        while col < (x + w) do
                            this.tiles.[(row * this.width_jfield) + col] <- this.rooms_jfield.size()
                            col <- col + 1
                        row <- row + 1
                if jflow = 200003 then jflow <- 0
                if jflow = 0 then attempt <- attempt + 1
            if jflow = 100003 then jflow <- 0
            if jflow = 0 then
                let mutable size : int = this.rooms_jfield.size()
                if size < 2 then
                    jflow <- 1
                if jflow = 0 then
                    let mutable i : int = 1
                    while i < size do
                        this.join((i - 1), i, thickness)
                        i <- i + 1
                    if loop && (size > 2) then
                        this.join((size - 1), 0, thickness)
                    let mutable i : int = 0
                    while i < extra do
                        let mutable start : int = this.random.nextInt(size)
                        this.join(start, (JR.irem((start + this.range(1, (size - 1))), size)), thickness)
                        i <- i + 1
    
    member this.join(from: int, to_: int, thickness: int) : unit =
        let mutable a : int[] = this.rooms_jfield.get(from)
        let mutable b : int[] = this.rooms_jfield.get(to_)
        let mutable x : int = a.[0] + (a.[2] / 2)
        let mutable y : int = a.[1] + (a.[3] / 2)
        let mutable targetX : int = b.[0] + (b.[2] / 2)
        let mutable targetY : int = b.[1] + (b.[3] / 2)
        let mutable horizontal : bool = this.random.nextBoolean()
        let mutable size : int = JMath.max(1, JMath.min(thickness, JMath.min(this.width_jfield, this.height_jfield)))
        while (x <> targetX) || (y <> targetY) do
            if (x <> targetX) && (horizontal || (y = targetY)) then
                x <- x + ((if x < targetX then 1 else -1))
            else
                y <- y + ((if y < targetY then 1 else -1))
            let mutable row : int = JMath.max(1, (y - (size / 2)))
            while row < JMath.min((this.height_jfield - 1), (y + ((size + 1) / 2))) do
                let mutable col : int = JMath.max(1, (x - (size / 2)))
                while col < JMath.min((this.width_jfield - 1), (x + ((size + 1) / 2))) do
                    let mutable cell : int = (row * this.width_jfield) + col
                    if this.tiles.[cell] = 0 then
                        this.tiles.[cell] <- GDDungeonGenerator.CORRIDOR
                    col <- col + 1
                row <- row + 1
            this.steps <- this.steps + 1
    
    member this.cave(fraction: float, brush: int, border: int) : unit =
        let mutable jflow = 0
        let mutable margin : int = JMath.max(1, border)
        if margin > ((JMath.min(this.width_jfield, this.height_jfield) - 1) / 2) then
            jflow <- 1
        if jflow = 0 then
            let mutable target : int = JMath.min(((this.width_jfield - (2 * margin)) * (this.height_jfield - (2 * margin))), int (JMath.round((JMath.min(1.0, fraction) * float (float (this.tiles.Length))))))
            let mutable frontier : int[] = (Array.zeroCreate<int> (this.tiles.Length))
            let mutable queued : bool[] = (Array.zeroCreate<bool> (this.tiles.Length))
            let mutable center : int = ((this.height_jfield / 2) * this.width_jfield) + (this.width_jfield / 2)
            let mutable head : int = center
            frontier.[0] <- head
            queued.[head] <- true
            let mutable active : int = 1
            let mutable carved : int = 0
            let mutable retraced : int = 0
            let mutable directions : int[] = ([| 1; -1; this.width_jfield; -(this.width_jfield) |] : int[])
            let mutable size : int = JMath.max(1, JMath.min(brush, JMath.min(this.width_jfield, this.height_jfield)))
            while jflow = 0 && ((carved < target) && (active > 0)) do
                if retraced >= (size * 4) then
                    let mutable index : int = this.random.nextInt(active)
                    head <- frontier.[index]
                    frontier.[index] <- frontier.[(active <- active - 1; active)]
                    if this.tiles.[head] <> 0 then
                        jflow <- 200011
                    if jflow = 0 then
                        this.restarts <- this.restarts + 1
                if jflow = 0 then
                    let mutable previous : int = carved
                    let mutable x : int = JR.irem(head, this.width_jfield)
                    let mutable y : int = JR.idiv(head, this.width_jfield)
                    let mutable row : int = JMath.max(margin, (y - (size / 2)))
                    while jflow = 0 && (row < JMath.min((this.height_jfield - margin), (y + ((size + 1) / 2)))) do
                        let mutable col : int = JMath.max(margin, (x - (size / 2)))
                        while jflow = 0 && (col < JMath.min((this.width_jfield - margin), (x + ((size + 1) / 2)))) do
                            let mutable cell : int = (row * this.width_jfield) + col
                            if this.tiles.[cell] <> 0 then
                                jflow <- 200013
                            if jflow = 0 then
                                this.tiles.[cell] <- GDDungeonGenerator.FLOOR
                                carved <- carved + 1
                                let jarr14 = directions
                                let mutable ji14 = 0
                                while ji14 < jarr14.Length do
                                    let mutable delta : int = jarr14.[ji14]
                                    ji14 <- ji14 + 1
                                    let mutable next : int = cell + delta
                                    let mutable nx : int = JR.irem(next, this.width_jfield)
                                    let mutable ny : int = JR.idiv(next, this.width_jfield)
                                    if (((((not (queued.[next])) && (this.tiles.[next] = 0)) && (nx >= margin)) && (nx < (this.width_jfield - margin))) && (ny >= margin)) && (ny < (this.height_jfield - margin)) then
                                        frontier.[(let jt = active in active <- active + 1; jt)] <- next
                                        queued.[next] <- true
                            if jflow = 200013 then jflow <- 0
                            if jflow = 0 then col <- col + 1
                        if jflow = 100013 then jflow <- 0
                        if jflow = 200012 then jflow <- 0
                        if jflow = 0 then row <- row + 1
                    if jflow = 100012 then jflow <- 0
                    if jflow = 0 then
                        this.steps <- this.steps + 1
                        retraced <- (if previous = carved then retraced + 1 else 0)
                        let mutable next : int = head + directions.[this.random.nextInt(4)]
                        if ((((JR.irem(next, this.width_jfield)) < margin) || ((JR.irem(next, this.width_jfield)) >= (this.width_jfield - margin))) || ((JR.idiv(next, this.width_jfield)) < margin)) || ((JR.idiv(next, this.width_jfield)) >= (this.height_jfield - margin)) then
                            head <- center
                            this.restarts <- this.restarts + 1
                        else
                            head <- next
                if jflow = 200011 then jflow <- 0
            if jflow = 100011 then jflow <- 0
    
    member this.neighbors(cell: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable count : int = 0
        let mutable dy : int = -1
        while jflow = 0 && (dy <= 1) do
            let mutable dx : int = -1
            while jflow = 0 && (dx <= 1) do
                let mutable x : int = (JR.irem(cell, this.width_jfield)) + dx
                let mutable y : int = (JR.idiv(cell, this.width_jfield)) + dy
                if (((((dx = 0) && (dy = 0)) || (x < 0)) || (y < 0)) || (x >= this.width_jfield)) || (y >= this.height_jfield) then
                    jflow <- 200016
                if jflow = 0 then
                    let mutable adjacent : int = this.tiles.[(y * this.width_jfield) + x]
                    if adjacent <> 0 then
                        count <- count + 1
                if jflow = 200016 then jflow <- 0
                if jflow = 0 then dx <- dx + 1
            if jflow = 100016 then jflow <- 0
            if jflow = 200015 then jflow <- 0
            if jflow = 0 then dy <- dy + 1
        if jflow = 100015 then jflow <- 0
        if jflow = 0 then
            jret <- count
            jflow <- 1
        jret
    
    member this.entrance(cell: int) : bool =
        (this.tiles.[cell] = GDDungeonGenerator.CORRIDOR) && ((((this.tiles.[cell - 1] > 0) || (this.tiles.[cell + 1] > 0)) || (this.tiles.[cell - this.width_jfield] > 0)) || (this.tiles.[cell + this.width_jfield] > 0))
    
    static member enabled(value: string) : bool =
        (JString.equalsIgnoreCase("yes", value) || JString.equalsIgnoreCase("true", value)) || JString.equals("1", value)
    
    static member generate(call: GDInstruction, cave: bool, objects: HashMap, images: HashMap) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable tile : int = JR.d2i(float (call.n(1)))
        let mutable width : int = JR.d2i(float (call.n(2)))
        let mutable height : int = JR.d2i(float (call.n(3)))
        if ((((tile <= 0) || (width < 3)) || (height < 3)) || (width > (JR.idiv(GDDungeonGenerator.MAX_CELLS, height)))) || (tile > (JR.idiv(Integer.MAX_VALUE, JMath.max(width, height)))) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable map : GDDungeonGenerator = (new GDDungeonGenerator(width, height, call.state.instanceRandom))
            let mutable layer : string = GDInstructionOperands.unquote(call.p((if cave then 6 else 8)))
            let mutable clear : bool = GDDungeonGenerator.enabled(call.p((if cave then 11 else 19)))
            let mutable floor : string = call.p(5)
            let mutable wall : string = call.p((if cave then 12 else 20))
            if (not (objects.containsKey(floor))) || ((not (cave)) && (not (objects.containsKey(call.p(6))))) then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                if cave then
                    map.cave(call.n(8), JR.d2i(float (call.n(9))), JR.d2i(float (call.n(10))))
                else
                    map.rooms(JR.d2i(float (call.n(7))), JR.d2i(float (call.n(9))), JR.d2i(float (call.n(10))), JR.d2i(float (call.n(11))), JR.d2i(float (call.n(12))), JR.d2i(float (call.n(15))), JR.d2i(float (call.n(17))), GDDungeonGenerator.enabled(call.p(16)), JR.d2i(float (call.n(18))))
                call.variables.set(call.scene, "__DungeonGenerator.StepsTaken", map.steps)
                call.variables.set(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts)
                let mutable state : GDInstructionState = call.state
                if state.dungeonLayers.add(layer) then
                    state.centerWorldView(layer, (((width * tile) - call.util.SceneWindowWidth()) / 2), (((height * tile) - call.util.SceneWindowHeight()) / 2))
                    let mutable preview : float = call.numericVariable(call.scene, "ZoomTarget")
                    if preview > float (0.0) then
                        state.setCameraZoom(layer, preview)
                let mutable i : int = 0
                while i < map.rooms_jfield.size() do
                    let mutable bounds : int[] = map.rooms_jfield.get(i)
                    let mutable room : GDGameLayer = GDDungeonGenerator.place(state, objects.get(floor), images.get(floor), layer, (tile * bounds.[0]), (tile * bounds.[1]), (tile * bounds.[2]), (tile * bounds.[3]))
                    state.variables.set(room.gdObject, "__DungeonGenerator.RoomID", (i + 1))
                    state.variables.set(room.gdObject, "__DungeonGenerator.RoomWidth", bounds.[2])
                    state.variables.set(room.gdObject, "__DungeonGenerator.RoomHeight", bounds.[3])
                    state.variables.set(room.gdObject, "__DungeonGenerator.Visited", true)
                    i <- i + 1
                let mutable cell : int = 0
                while jflow = 0 && (cell < map.tiles.Length) do
                    let mutable kind : int = map.tiles.[cell]
                    if kind > 0 then
                        jflow <- 200018
                    if jflow = 0 then
                        let mutable name : string = null
                        if kind = GDDungeonGenerator.FLOOR then
                            name <- floor
                        elif kind = GDDungeonGenerator.CORRIDOR then
                            name <- call.p(6)
                        elif objects.containsKey(wall) && (map.neighbors(cell) <> 0) then
                            name <- wall
                        elif (not (clear)) && objects.containsKey(call.p(4)) then
                            name <- call.p(4)
                        else
                            jflow <- 200018
                        if jflow = 0 then
                            let mutable item : GDGameLayer = GDDungeonGenerator.place(state, objects.get(name), images.get(name), layer, (tile * (JR.irem(cell, width))), (tile * (JR.idiv(cell, width))), tile, tile)
                            if kind = GDDungeonGenerator.CORRIDOR then
                                state.variables.set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", (if map.entrance(cell) then 1 else 0))
                            elif (kind = GDDungeonGenerator.FLOOR) && GDDungeonGenerator.enabled(call.p(13)) then
                                state.variables.set(item.gdObject, "__DungeonGenerator.Neighbors", map.neighbors(cell))
                    if jflow = 200018 then jflow <- 0
                    if jflow = 0 then cell <- cell + 1
                if jflow = 100018 then jflow <- 0
                if jflow = 0 then
                    jret <- true
                    jflow <- 1
        jret
    
    static member place(state: GDInstructionState, factory: GDExtensionObjectList, image: string, layer: string, x: int, y: int, width: int, height: int) : GDGameLayer =
        let mutable item : GDGameLayer = factory.createSized(state, x, y, layer, width, height, (if JString.isEmpty(image) then GDObject.NO_SHARED_FRAME else state.worldImage(image)))
        item.setTextGeometry(width, height)
        item.viewZoom <- state.cameraZoom(layer)
        item.viewOriginX <- state.cameraLeft(layer)
        item.viewOriginY <- state.cameraTop(layer)
        item


