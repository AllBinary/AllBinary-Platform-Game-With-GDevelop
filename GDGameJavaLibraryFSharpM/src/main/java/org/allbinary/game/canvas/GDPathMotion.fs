namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPathMotion =
    [<DefaultValue(false)>] val mutable provider : Navigation
    [<DefaultValue(false)>] val mutable obstacles_jfield : ArrayList
    [<DefaultValue(false)>] val mutable speedLimits : WeakHashMap
    [<DefaultValue(false)>] val mutable grids : WeakHashMap
    [<DefaultValue(false)>] val mutable routes : WeakHashMap
    [<DefaultValue(false)>] val mutable navigationCells : string
    [<DefaultValue(false)>] val mutable originX : int
    [<DefaultValue(false)>] val mutable originY : int
    [<DefaultValue(false)>] val mutable columns : int
    [<DefaultValue(false)>] val mutable rows : int
    [<DefaultValue(false)>] val mutable cellWidth_jfield : int
    [<DefaultValue(false)>] val mutable cellHeight_jfield : int
    [<DefaultValue(false)>] val mutable navigationObstacles : string
    [<DefaultValue(false)>] static val mutable private jcell_GRID : Navigation
    static member GRID with get() : Navigation = (GDPathMotion.jclinit(); GDPathMotion.jcell_GRID) and set (jvalue: Navigation) = (GDPathMotion.jclinit(); GDPathMotion.jcell_GRID <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_factory : NavigationFactory
    static member factory with get() : NavigationFactory = (GDPathMotion.jclinit(); GDPathMotion.jcell_factory) and set (jvalue: NavigationFactory) = (GDPathMotion.jclinit(); GDPathMotion.jcell_factory <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDPathMotion
    static member EMPTY with get() : GDPathMotion = (GDPathMotion.jclinit(); GDPathMotion.jcell_EMPTY) and set (jvalue: GDPathMotion) = (GDPathMotion.jclinit(); GDPathMotion.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPathMotion.jclinitDone then GDPathMotion.jclinitRun()
    static member private jclinitRun() : unit =
        GDPathMotion.jclinitDone <- true
        try GDPathMotion.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDPathMotion.jcell_GRID <- (new GridNavigation())
        GDPathMotion.jcell_factory <- (new GridNavigationFactory())
        GDPathMotion.jcell_EMPTY <- (new GDPathMotion())
        ()
    new () as this =
        GDPathMotion.jclinit()
        {  }
        then
            this.jfields_GDPathMotion()
    member this.jfields_GDPathMotion() : unit =
        this.provider <- GDPathMotion.GRID
        this.obstacles_jfield <- (new ArrayList())
        this.speedLimits <- (new WeakHashMap())
        this.grids <- (new WeakHashMap())
        this.routes <- (new WeakHashMap())
        this.navigationCells <- ""
        this.navigationObstacles <- ""
        ()
    
    static member registerNavigation(factory: NavigationFactory) : unit =
        GDPathMotion.jclinit()
        GDPathMotion.factory <- factory
    
    member this.movingAround(layer: GDGameLayer, angle: float, tolerance: float) : bool =
        let mutable route : Route = (box (this.routes.get(layer)) :?> Route)
        ((not (JR.same(route, null))) && (route.speed > float (0.0))) && (float (JMath.abs(JMath.IEEEremainder((route.heading - angle), 360))) <= tolerance)
    
    member this.speed(layer: GDGameLayer) : float =
        let mutable route : Route = (box (this.routes.get(layer)) :?> Route)
        (if (JR.same(route, null)) then 0.0 else route.speed)
    
    member this.found(layer: GDGameLayer) : bool =
        let mutable route : Route = (box (this.routes.get(layer)) :?> Route)
        (((not (JR.same(route, null))) && (not (route.pending))) && (not (route.failedRefresh))) && (not (route.points.isEmpty()))
    
    member this.paint(layer: GDGameLayer, graphics: Graphics, x: int, y: int) : unit =
        let mutable jflow = 0
        let mutable route : Route = (box (this.routes.get(layer)) :?> Route)
        if ((JR.same(route, null))) || route.pending then
            jflow <- 1
        if jflow = 0 then
            let mutable previous : int = graphics.getColor()
            graphics.setColor(0x4a4a4a)
            let mutable startX : int = x + (layer.gdObject.width_jfield / 2)
            let mutable startY : int = y + (layer.gdObject.height_jfield / 2)
            let mutable index : int = route.next
            while index < route.points.size() do
                let mutable node : int[] = route.points.get(index)
                let mutable nextX : int = ((x + node.[0]) - layer.gdObject.X()) + (layer.gdObject.width_jfield / 2)
                let mutable nextY : int = ((y + node.[1]) - layer.gdObject.Y()) + (layer.gdObject.height_jfield / 2)
                graphics.drawLine(startX, startY, nextX, nextY)
                graphics.drawLine(startX, (startY + 1), nextX, (nextY + 1))
                startX <- nextX
                startY <- nextY
                index <- index + 1
            graphics.setColor(previous)
        ()
    
    member this.limit(layer: GDGameLayer) : float =
        this.speedLimits.getOrDefault(layer, 0.0)
    
    member this.setSpeedLimit(layer: GDGameLayer, limit: float) : unit =
        ignore (this.speedLimits.put(layer, JMath.max(0.0, limit)))
        ()
    
    member this.containsObstacle(obstacle: GDGameLayer) : bool =
        (not (JString.isEmpty(this.navigationCells))) && JString.contains(this.navigationObstacles, (JR.nn(JR.nn("|") + JR.nn(obstacle.gdObject.name)) + JR.nn("|")))
    
    member this.traversable(x: int, y: int) : bool =
        this.cost(x, y, 0, 0) > float (0.0)
    
    member this.setNavigation(cells: string, x: int, y: int, width: int, height: int, cellWidth: int, cellHeight: int, obstacles: string) : unit =
        let mutable jflow = 0
        if (((((((this.columns = width) && (this.rows = height)) && (this.originX = x)) && (this.originY = y)) && (this.cellWidth_jfield = cellWidth)) && (this.cellHeight_jfield = cellHeight)) && JString.equals(this.navigationCells, cells)) && JString.equals(this.navigationObstacles, obstacles) then
            jflow <- 1
        if jflow = 0 then
            if ((JString.length(cells) <> (width * height)) || (cellWidth < 1)) || (cellHeight < 1) then
                raise ((new JIllegalArgumentException("Invalid scene navigation dimensions")))
            this.provider <- GDPathMotion.factory.bake(cells, width, height)
            this.navigationCells <- cells
            this.navigationObstacles <- obstacles
            this.originX <- x
            this.originY <- y
            this.columns <- width
            this.rows <- height
            this.cellWidth_jfield <- cellWidth
            this.cellHeight_jfield <- cellHeight
    
    member this.distanceSquared(layer: GDGameLayer) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable route : Route = (box (this.routes.get(layer)) :?> Route)
        if (JR.same(route, null)) then
            jret <- 0
            jflow <- 1
        if jflow = 0 then
            let mutable dx : float = float (layer.gdObject.X() - route.targetX)
            let mutable dy : float = float (layer.gdObject.Y() - route.targetY)
            jret <- JR.d2i(float (((dx * dx) + (dy * dy))))
            jflow <- 1
        jret
    
    member this.moving(layer: GDGameLayer) : bool =
        this.found(layer) && (this.speed(layer) > float (0.0))
    
    member this.reached(layer: GDGameLayer) : bool =
        not (this.routes.containsKey(layer))
    
    member this.stepNavigation(layer: GDGameLayer, state: GDInstructionState, behavior: string, elapsed: int64, speed: float, acceleration: float, rotate: bool, rotation: float, offset: float, prefix: string, directions: int, directionOffset: float) : unit =
        let mutable jflow = 0
        if not (state.enabled(layer, behavior)) then
            ignore (this.routes.remove(layer))
            jflow <- 1
        if jflow = 0 then
            let mutable width : int = JMath.max(1, this.cellWidth_jfield)
            let mutable height : int = JMath.max(1, this.cellHeight_jfield)
            this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY)
            if ((not (this.moving(layer))) || (directions <= 0)) || JString.isEmpty(prefix) then
                jflow <- 1
            if jflow = 0 then
                let mutable route : Route = (box (this.routes.get(layer)) :?> Route)
                let mutable angle : float = route.heading - directionOffset
                let mutable direction : int = JMath.floorMod(int (JMath.round(((angle * float (float (directions))) / 360.0))), directions)
                let mutable animation : string = layer.gdObject.getAnimation((JR.nn(prefix) + JR.str(direction)))
                if layer.gdObject.setAnimation(animation) then
                    layer.resetAnimation()
    
    member this.clear() : unit =
        this.provider <- GDPathMotion.GRID
        this.navigationCells <- ""
        ignore (this.obstacles_jfield.clear())
        this.speedLimits.clear()
        this.grids.clear()
        this.routes.clear()
        ()
    
    member this.beginFrame() : unit =
        ignore (this.obstacles_jfield.clear())
        ()
    
    member this.obstacles(objects: BasicArrayList, blocked: bool, cost: float) : unit =
        ignore (this.obstacles_jfield.add((new Obstacle(objects, (if blocked then float (-1) else JMath.max(1.0, cost))))))
        ()
    
    member this.destination(layer: GDGameLayer, x: int, y: int) : unit =
        let mutable jflow = 0
        let mutable previous : Route = (box (this.routes.get(layer)) :?> Route)
        if ((not (JR.same(previous, null))) && (previous.targetX = x)) && (previous.targetY = y) then
            previous.failedRefresh <- false
            jflow <- 1
        if jflow = 0 then
            let mutable route : Route = (new Route(layer.gdObject, x, y))
            if ((not (JR.same(previous, null))) && (JMath.round(previous.x) = int64 (int64 (layer.gdObject.X())))) && (JMath.round(previous.y) = int64 (int64 (layer.gdObject.Y()))) then
                route.x <- previous.x
                route.y <- previous.y
                route.speed <- previous.speed
                route.angle_jfield <- previous.angle_jfield
                route.heading <- previous.heading
            ignore (this.routes.put(layer, route))
            let mutable grid : int[] = this.grids.get(layer)
            if not (JR.same(grid, null)) then
                this.plan(route, layer, grid.[0], grid.[1], (grid.[2] <> 0), grid.[3], grid.[4], grid.[5])
                if (((route.points.isEmpty() && (not (JR.same(previous, null)))) && (previous.next < previous.points.size())) && (JMath.round(previous.x) = int64 (int64 (layer.gdObject.X())))) && (JMath.round(previous.y) = int64 (int64 (layer.gdObject.Y()))) then
                    previous.failedRefresh <- true
                    ignore (this.routes.put(layer, previous))
    
    member this.cellCost(costs: float[], index: int, x: int, y: int, borderX: int, borderY: int) : float =
        if costs.[index] = float (0.0) then
            costs.[index] <- this.cost(x, y, borderX, borderY)
        costs.[index]
    
    member this.cost(x: int, y: int, borderX: int, borderY: int) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if not (JString.isEmpty(this.navigationCells)) then
            let mutable col : int = JMath.floorDiv((x - this.originX), this.cellWidth_jfield)
            let mutable row : int = JMath.floorDiv((y - this.originY), this.cellHeight_jfield)
            if (((col < 0) || (row < 0)) || (col >= this.columns)) || (row >= this.rows) then
                jret <- float (-1)
                jflow <- 1
            if jflow = 0 then
                jret <- float ((if JString.charAt(this.navigationCells, ((row * this.columns) + col)) = '1' then -1 else 1))
                jflow <- 1
        if jflow = 0 then
            let mutable rate : float = 1.0
            let jarr2 = JR.toArray(this.obstacles_jfield)
            let mutable ji2 = 0
            while jflow = 0 && (ji2 < jarr2.Length) do
                let mutable set : Obstacle = (box (jarr2.[ji2]) :?> Obstacle)
                ji2 <- ji2 + 1
                let mutable i : int = 0
                while jflow = 0 && (i < set.objects.size()) do
                    let mutable obstacle : GDGameLayer = (box (set.objects.get(i)) :?> GDGameLayer)
                    if obstacle.isDestroyed() then
                        jflow <- 200003
                    if jflow = 0 then
                        let mutable obj_ : GDObject = obstacle.gdObject
                        if (((x >= (obj_.X() - borderX)) && (x < ((obj_.X() + obj_.width_jfield) + borderX))) && (y >= (obj_.Y() - borderY))) && (y < ((obj_.Y() + obj_.height_jfield) + borderY)) then
                            if set.cost < float (0.0) then
                                jret <- float (-1)
                                jflow <- 1
                            if jflow = 0 then
                                rate <- JMath.max(rate, set.cost)
                    if jflow = 200003 then jflow <- 0
                    if jflow = 0 then i <- i + 1
                if jflow = 100003 then jflow <- 0
                if jflow = 200002 then jflow <- 0
            if jflow = 100002 then jflow <- 0
            if jflow = 0 then
                jret <- rate
                jflow <- 1
        jret
    
    member this.plan(route: Route, layer: GDGameLayer, width: int, height: int, diagonal: bool, border: int, offsetX: int, offsetY: int) : unit =
        let mutable jflow = 0
        route.pending <- false
        let mutable obj_ : GDObject = layer.gdObject
        if not (JR.same(this.provider, GDPathMotion.GRID)) then
            this.findRoute(obj_.X(), obj_.Y(), route.targetX, route.targetY, route.points)
            jflow <- 1
        if jflow = 0 then
            let mutable halfWidth : int = (if layer.hasPathOrigin() || (not (JString.isEmpty(this.navigationCells))) then 0 else obj_.width_jfield / 2)
            let mutable halfHeight : int = (if layer.hasPathOrigin() || (not (JString.isEmpty(this.navigationCells))) then 0 else obj_.height_jfield / 2)
            let mutable borderX : int = halfWidth + border
            let mutable borderY : int = halfHeight + border
            let mutable sx : int = JMath.floorDiv(((obj_.X() + halfWidth) - offsetX), width)
            let mutable sy : int = JMath.floorDiv(((obj_.Y() + halfHeight) - offsetY), height)
            let mutable tx : int = JMath.floorDiv(((route.targetX + halfWidth) - offsetX), width)
            let mutable ty : int = JMath.floorDiv(((route.targetY + halfHeight) - offsetY), height)
            if ((sx <> tx) || (sy <> ty)) && (this.cost(((offsetX + (tx * width)) + (width / 2)), ((offsetY + (ty * height)) + (height / 2)), borderX, borderY) < float (0.0)) then
                jflow <- 1
            if jflow = 0 then
                let mutable left : int = JMath.min(sx, tx) - 32
                let mutable top : int = JMath.min(sy, ty) - 32
                let mutable cols : int = JMath.abs((tx - sx)) + 65
                let mutable rows : int = JMath.abs((ty - sy)) + 65
                if ((cols < 1) || (rows < 1)) || ((int64 (cols) * int64 (int64 (rows))) > int64 (1000000L)) then
                    jflow <- 1
                if jflow = 0 then
                    let mutable size : int = cols * rows
                    let mutable start : int = (((sy - top) * cols) + sx) - left
                    let mutable end_ : int = (((ty - top) * cols) + tx) - left
                    let mutable distances : float[] = (Array.zeroCreate<float> (size))
                    let mutable costs : float[] = (Array.zeroCreate<float> (size))
                    let mutable parent : int[] = (Array.zeroCreate<int> (size))
                    let mutable visited : bool[] = (Array.zeroCreate<bool> (size))
                    let mutable queue : PriorityQueue = (new PriorityQueue())
                    ignore (queue.add((new Node(start, 0.0))))
                    while jflow = 0 && (not (queue.isEmpty())) do
                        let mutable id_ : int = queue.remove().id
                        if visited.[id_] then
                            jflow <- 200004
                        if jflow = 0 then
                            visited.[id_] <- true
                            if id_ = end_ then
                                jflow <- 100004
                            if jflow = 0 then
                                let mutable x : int = JR.irem(id_, cols)
                                let mutable y : int = JR.idiv(id_, cols)
                                let mutable dy : int = -1
                                while jflow = 0 && (dy <= 1) do
                                    let mutable dx : int = -1
                                    while jflow = 0 && (dx <= 1) do
                                        if (((((not (diagonal)) && ((dx * dy) <> 0)) || ((x + dx) < 0)) || ((x + dx) >= cols)) || ((y + dy) < 0)) || ((y + dy) >= rows) then
                                            jflow <- 200006
                                        if jflow = 0 then
                                            let mutable next : int = (id_ + dx) + (dy * cols)
                                            if visited.[next] then
                                                jflow <- 200006
                                            if jflow = 0 then
                                                let mutable px : int = (offsetX + (((x + dx) + left) * width)) + (width / 2)
                                                let mutable py : int = (offsetY + (((y + dy) + top) * height)) + (height / 2)
                                                let mutable cost : float = this.cellCost(costs, next, px, py, borderX, borderY)
                                                if (cost < float (0.0)) || (((dx * dy) <> 0) && ((this.cellCost(costs, (next - dx), (px - (dx * width)), py, borderX, borderY) < float (0.0)) || (this.cellCost(costs, (next - (dy * cols)), px, (py - (dy * height)), borderX, borderY) < float (0.0)))) then
                                                    jflow <- 200006
                                                if jflow = 0 then
                                                    let mutable d : float = distances.[id_] + float (float (JMath.hypot(float (dx * width), float (dy * height))) * cost)
                                                    if (distances.[next] <> float (0.0)) && (distances.[next] <= d) then
                                                        jflow <- 200006
                                                    if jflow = 0 then
                                                        distances.[next] <- d
                                                        parent.[next] <- id_
                                                        ignore (queue.add((new Node(next, (d + float (JMath.hypot(float ((((tx - x) - dx) - left) * width), float ((((ty - y) - dy) - top) * height))))))))
                                        if jflow = 200006 then jflow <- 0
                                        if jflow = 0 then dx <- dx + 1
                                    if jflow = 100006 then jflow <- 0
                                    if jflow = 200005 then jflow <- 0
                                    if jflow = 0 then dy <- dy + 1
                                if jflow = 100005 then jflow <- 0
                        if jflow = 200004 then jflow <- 0
                    if jflow = 100004 then jflow <- 0
                    if jflow = 0 then
                        if not (visited.[end_]) then
                            jflow <- 1
                        if jflow = 0 then
                            ignore (route.points.add(([| route.targetX; route.targetY |] : int[])))
                            if end_ <> start then
                                let mutable v : int = parent.[end_]
                                while v <> start do
                                    ignore (route.points.add(([| ((offsetX + (((JR.irem(v, cols)) + left) * width)) + (width / 2)) - halfWidth; ((offsetY + (((JR.idiv(v, cols)) + top) * height)) + (height / 2)) - halfHeight |] : int[])))
                                    v <- parent.[v]
                            Collections.reverse(route.points)
        ()
    
    member this.findRoute(x: int, y: int, tx: int, ty: int, points: ArrayList) : unit =
        let mutable jflow = 0
        if (not (this.traversable(x, y))) || (not (this.traversable(tx, ty))) then
            jflow <- 1
        if jflow = 0 then
            let mutable path : float32[] = this.provider.findPath((float32 (JMath.floorDiv((x - this.originX), this.cellWidth_jfield)) + 0.5f), (float32 (JMath.floorDiv((y - this.originY), this.cellHeight_jfield)) + 0.5f), (float32 (JMath.floorDiv((tx - this.originX), this.cellWidth_jfield)) + 0.5f), (float32 (JMath.floorDiv((ty - this.originY), this.cellHeight_jfield)) + 0.5f))
            if path.Length = 0 then
                jflow <- 1
            if jflow = 0 then
                let mutable i : int = 3
                while i < (path.Length - 3) do
                    ignore (points.add(([| this.originX + JMath.round((path.[i] * float32 (float32 (this.cellWidth_jfield)))); this.originY + JMath.round((path.[i + 1] * float32 (float32 (this.cellHeight_jfield)))) |] : int[])))
                    i <- i + 3
                ignore (points.add(([| tx; ty |] : int[])))
        ()
    
    member this.step(layer: GDGameLayer, milliseconds: int64, cellWidth: int, cellHeight: int, diagonal: bool, speed: float, acceleration: float, rotate: bool, rotationSpeed: float, offset: float, border: int, offsetX: int, offsetY: int) : unit =
        let mutable jflow = 0
        let mutable route : Route = (box (this.routes.get(layer)) :?> Route)
        if not (this.grids.containsKey(layer)) then
            ignore (this.grids.put(layer, ([| JMath.max(1, cellWidth); JMath.max(1, cellHeight); (if diagonal then 1 else 0); border; offsetX; offsetY |] : int[])))
        if ((JR.same(route, null))) || (milliseconds <= int64 (0L)) then
            jflow <- 1
        if jflow = 0 then
            let mutable obj_ : GDObject = layer.gdObject
            if route.pending then
                this.plan(route, layer, JMath.max(1, cellWidth), JMath.max(1, cellHeight), diagonal, border, offsetX, offsetY)
            let mutable seconds : float = float (float (milliseconds)) * 0.001
            let mutable limitSpeed : float = this.speedLimits.getOrDefault(layer, speed)
            route.speed <- (if acceleration > float (0.0) then JMath.min(limitSpeed, (route.speed + (acceleration * seconds))) else limitSpeed)
            let mutable remaining : float = route.speed * seconds
            while jflow = 0 && ((route.next < route.points.size()) && (remaining > float (0.0))) do
                let mutable point : int[] = route.points.get(route.next)
                let mutable dx : float = float (float (point.[0])) - route.x
                let mutable dy : float = float (float (point.[1])) - route.y
                let mutable distance : float = JMath.hypot(dx, dy)
                if distance > float (0.0) then
                    route.heading <- JMath.toDegrees(JMath.atan2(dy, dx))
                if rotate && (distance > float (0.0)) then
                    let mutable turn : float = JMath.IEEEremainder(((route.heading + offset) - route.angle_jfield), 360)
                    let mutable limit : float = rotationSpeed * seconds
                    route.angle_jfield <- route.angle_jfield + JMath.max(-(limit), JMath.min(turn, limit))
                    obj_.setAngle(int16 (JMath.round(route.angle_jfield)), layer)
                if distance <= remaining then
                    route.x <- float (point.[0])
                    route.y <- float (point.[1])
                    remaining <- remaining - distance
                    route.next <- route.next + 1
                else
                    route.x <- route.x + ((dx * remaining) / distance)
                    route.y <- route.y + ((dy * remaining) / distance)
                    jflow <- 100009
                if jflow = 200009 then jflow <- 0
            if jflow = 100009 then jflow <- 0
            if jflow = 0 then
                if not (route.points.isEmpty()) then
                    obj_.setX(int (JMath.round(route.x)))
                    obj_.setY(int (JMath.round(route.y)))
                    layer.updatePosition()
                if route.next >= route.points.size() then
                    ignore (this.routes.remove(layer))


[<AllowNullLiteral>]
type Navigation =
    abstract findPath : startX: float32 * startY: float32 * endX: float32 * endY: float32 -> float32[]


[<AllowNullLiteral>]
type NavigationFactory =
    abstract bake : cells: string * columns: int * rows: int -> Navigation


[<AllowNullLiteral>]
type GridNavigation =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GridNavigation.jclinitDone then
            GridNavigation.jclinitDone <- true
            GridNavigation.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    member this.findPath(startX: float32, startY: float32, endX: float32, endY: float32) : float32[] =
        (Array.zeroCreate<float32> (0))
    interface Navigation with
        member this.findPath(startX: float32, startY: float32, endX: float32, endY: float32) : float32[] = this.findPath(startX, startY, endX, endY)


[<AllowNullLiteral>]
type GridNavigationFactory =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GridNavigationFactory.jclinitDone then
            GridNavigationFactory.jclinitDone <- true
            GridNavigationFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    member this.bake(cells: string, columns: int, rows: int) : Navigation =
        GDPathMotion.GRID
    interface NavigationFactory with
        member this.bake(cells: string, columns: int, rows: int) : Navigation = this.bake(cells, columns, rows)


[<AllowNullLiteral>]
type Obstacle =
    [<DefaultValue(false)>] val mutable objects : BasicArrayList
    [<DefaultValue(false)>] val mutable cost : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Obstacle.jclinitDone then
            Obstacle.jclinitDone <- true
            Obstacle.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (objects: BasicArrayList, cost: float) as this =
        {  }
        then
            this.jctor1(objects, cost)
    member this.jctor1(objects: BasicArrayList, cost: float) : unit =
        this.objects <- objects
        this.cost <- cost
        ()


[<AllowNullLiteral>]
type Node =
    [<DefaultValue(false)>] val mutable id : int
    [<DefaultValue(false)>] val mutable score_jfield : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Node.jclinitDone then
            Node.jclinitDone <- true
            Node.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (id_: int, score: float) as this =
        {  }
        then
            this.jctor1(id_, score)
    member this.jctor1(id_: int, score: float) : unit =
        this.id <- id_
        this.score_jfield <- score
        ()
    
    member this.compareTo(other: Node) : int =
        Double.compare(this.score_jfield, other.score_jfield)
    interface Comparable with
        member this.compareTo(jp0: obj) : int = this.compareTo(jp0 :?> Node)


[<AllowNullLiteral>]
type Route =
    [<DefaultValue(false)>] val mutable points : ArrayList
    [<DefaultValue(false)>] val mutable x : float
    [<DefaultValue(false)>] val mutable y : float
    [<DefaultValue(false)>] val mutable speed : float
    [<DefaultValue(false)>] val mutable angle_jfield : float
    [<DefaultValue(false)>] val mutable heading : float
    [<DefaultValue(false)>] val mutable targetX : int
    [<DefaultValue(false)>] val mutable targetY : int
    [<DefaultValue(false)>] val mutable next : int
    [<DefaultValue(false)>] val mutable pending : bool
    [<DefaultValue(false)>] val mutable failedRefresh : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Route.jclinitDone then
            Route.jclinitDone <- true
            Route.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_Route() : unit =
        this.points <- (new ArrayList())
        this.pending <- true
        ()
    
    new (anyType: GDObject, x: int, y: int) as this =
        {  }
        then
            this.jfields_Route()
            this.jctor1(anyType, x, y)
    member this.jctor1(anyType: GDObject, x: int, y: int) : unit =
        this.x <- float (anyType.X())
        this.y <- float (anyType.Y())
        this.angle_jfield <- float (anyType.Angle())
        this.targetX <- x
        this.targetY <- y
        ()


