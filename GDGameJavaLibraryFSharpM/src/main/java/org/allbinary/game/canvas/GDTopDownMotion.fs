namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDTopDownMotion =
    [<DefaultValue(false)>] val mutable motions : WeakHashMap
    [<DefaultValue(false)>] val mutable bounds : HashMap
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTopDownMotion.jclinitDone then
            GDTopDownMotion.jclinitDone <- true
            GDTopDownMotion.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDTopDownMotion()
    member this.jfields_GDTopDownMotion() : unit =
        this.motions <- (new WeakHashMap())
        this.bounds <- (new HashMap())
        ()
    
    member this.reset() : unit =
        this.motions.clear()
        ignore (this.bounds.clear())
        ()
    
    member this.grid(layer: GDGameLayer, cellSize: int, offsetX: int, offsetY: int) : unit =
        let mutable motion : GDTopDownMotion_Motion = this.motion(layer)
        motion.cellSize <- cellSize
        motion.offsetX <- offsetX
        motion.offsetY <- offsetY
    
    member this.usesGrid(layer: GDGameLayer) : bool =
        this.motions.containsKey(layer) && (((box (this.motions.get(layer)) :?> GDTopDownMotion_Motion)).cellSize > 0)
    
    member this.velocity(layer: GDGameLayer, horizontal: bool) : float =
        let mutable motion : GDTopDownMotion_Motion = this.motion(layer)
        (if horizontal then motion.vx else motion.vy)
    
    member this.angle(layer: GDGameLayer) : float =
        this.motion(layer).movementAngle
    
    static member stoppingCell(position: int, speed: float, deceleration: float, cellSize: int, offset: int) : int =
        let mutable distance : float = (if deceleration > (0.0) then (speed * JMath.abs(speed)) / ((2.0) * deceleration) else 0.0)
        let mutable index : float = ((float (position - offset)) + distance) / (float (cellSize))
        offset + (cellSize * JR.d2i(float (((if speed < (0.0) then JMath.floor(index) else JMath.ceil(index))))))
    
    static member arrivalVelocity(distance: int, limit: float, deceleration: float, dt: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if dt <= (0.0) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            let mutable speed : float = (if deceleration > (0.0) then JMath.min(limit, JMath.sqrt((((2.0) * deceleration) * (float (JMath.abs(distance)))))) else limit)
            jret <- JMath.copySign(JMath.min(speed, ((float (JMath.abs(distance))) / dt)), float (distance))
            jflow <- 1
        jret
    
    member this.animateDirection(layer: GDGameLayer, prefix: string, directions: int, offset: float) : unit =
        let mutable jflow = 0
        let mutable body : GDTopDownMotion_Motion = this.motion(layer)
        if (directions < 1) || (not (this.moving(layer))) then
            jflow <- 1
        if jflow = 0 then
            let mutable degrees : float = JMath.toDegrees(JMath.atan2(body.vy, body.vx)) - offset
            let mutable heading : int = JMath.floorMod(int (JMath.round(((degrees * (float (directions))) / 360.0))), directions)
            let mutable animation : string = layer.gdObject.getAnimation((JR.nn(prefix) + JR.str(heading)))
            if layer.gdObject.setAnimation(animation) then
                layer.resetAnimation()
    
    member this.active(layer: GDGameLayer, state: GDInstructionState, behavior: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if state.enabled(layer, behavior) then
            jret <- true
            jflow <- 1
        if jflow = 0 then
            let mutable body : GDTopDownMotion_Motion = this.motion(layer)
            body.controls <- 0
            body.vx <- 0.0
            body.vy <- 0.0
            body.remainderX <- 0.0
            body.remainderY <- 0.0
            body.brakingX <- false
            body.brakingY <- false
            body.barriers.clear()
            jret <- false
            jflow <- 1
        jret
    
    member this.usePixelIsometry(layer: GDGameLayer) : unit =
        this.motion(layer).pixelIsometric <- true
    
    member this.needsBounds() : bool =
        this.bounds.isEmpty()
    
    member this.registerBounds(name: string, animation: int, originX: float, originY: float, polygons: float[][]) : unit =
        let mutable jflow = 0
        let mutable rectangles : ArrayList = (new ArrayList())
        let jarr1 = polygons
        let mutable ji1 = 0
        while jflow = 0 && (ji1 < jarr1.Length) do
            let mutable points : float[] = jarr1.[ji1]
            ji1 <- ji1 + 1
            if points.Length < 6 then
                jflow <- 200001
            if jflow = 0 then
                let mutable left : float = points.[0]
                let mutable right : float = left
                let mutable top : float = points.[1]
                let mutable bottom : float = top
                let mutable i : int = 2
                while i < points.Length do
                    left <- JMath.min(left, points.[i])
                    right <- JMath.max(right, points.[i])
                    top <- JMath.min(top, points.[i + 1])
                    bottom <- JMath.max(bottom, points.[i + 1])
                    i <- i + 2
                if (right > left) && (bottom > top) then
                    ignore (rectangles.add(([| JR.d2i(float (JMath.floor((left - originX)))); JR.d2i(float (JMath.floor((top - originY)))); JR.d2i(float (JMath.ceil((right - originX)))); JR.d2i(float (JMath.ceil((bottom - originY)))) |] : int[])))
            if jflow = 200001 then jflow <- 0
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            ignore (this.bounds.put((JR.nn(JR.nn(name) + JR.nn("/")) + JR.str(animation)), (box (rectangles.toArray((box ((Array.zeroCreate<int[]> (0))) :?> obj[]))) :?> int[][])))
        ()
    
    member this.motion(layer: GDGameLayer) : GDTopDownMotion_Motion =
        if not (this.motions.containsKey(layer)) then
            ignore (this.motions.put(layer, (new GDTopDownMotion_Motion())))
        (box (this.motions.get(layer)) :?> GDTopDownMotion_Motion)
    
    member this.movingAround(layer: GDGameLayer, center: float, tolerance: float) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.moving(layer)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable body : GDTopDownMotion_Motion = this.motion(layer)
            let mutable delta : float = JMath.toDegrees(JMath.atan2(body.vy, body.vx)) - center
            jret <- JMath.abs(JMath.IEEEremainder(delta, 360.0)) <= tolerance
            jflow <- 1
        jret
    
    member this.moving(layer: GDGameLayer) : bool =
        let mutable body : GDTopDownMotion_Motion = (box (this.motions.get(layer)) :?> GDTopDownMotion_Motion)
        (not (JR.same(body, null))) && ((body.vx <> (0.0)) || (body.vy <> (0.0)))
    
    member this.remappedControls(layer: GDGameLayer, state: GDInstructionState, behavior: string, up: string, left: string, down: string, right: string) : unit =
        let mutable jflow = 0
        if not (state.enabled(layer, behavior)) then
            jflow <- 1
        if jflow = 0 then
            if (not (JString.isEmpty(up))) && state.held(up) then
                this.control(layer, "Up")
            if (not (JString.isEmpty(left))) && state.held(left) then
                this.control(layer, "Left")
            if (not (JString.isEmpty(down))) && state.held(down) then
                this.control(layer, "Down")
            if (not (JString.isEmpty(right))) && state.held(right) then
                this.control(layer, "Right")
    
    member this.control(layer: GDGameLayer, name: string) : unit =
        let mutable body : GDTopDownMotion_Motion = this.motion(layer)
        if JString.equalsIgnoreCase("Left", name) then
            body.controls <- body.controls ||| 1
        if JString.equalsIgnoreCase("Right", name) then
            body.controls <- body.controls ||| 2
        if JString.equalsIgnoreCase("Up", name) then
            body.controls <- body.controls ||| 4
        if JString.equalsIgnoreCase("Down", name) then
            body.controls <- body.controls ||| 8
    
    member this.useNavigationCollision(layer: GDGameLayer) : unit =
        this.motion(layer).navigationCollision <- true
    
    member this.separate(layer: GDGameLayer, obstacle: GDGameLayer) : unit =
        let mutable body : GDTopDownMotion_Motion = this.motion(layer)
        if not (body.barriers.contains(obstacle)) then
            ignore (body.barriers.add(obstacle))
        this.pushOut(layer, obstacle, body)
        ()
    
    member this.pushOut(layer: GDGameLayer, obstacle: GDGameLayer, body: GDTopDownMotion_Motion) : unit =
        let mutable jflow = 0
        let mutable surfaces : int[] = obstacle.tileSurfaces
        if not (JR.same(surfaces, GDGameLayer.NO_TILE_SURFACES)) then
            let mutable i : int = 0
            while i < surfaces.Length do
                this.separateRectangle(layer, body, (obstacle.getXP() + surfaces.[i]), (obstacle.getYP() + surfaces.[i + 1]), (obstacle.getXP() + surfaces.[i + 2]), (obstacle.getYP() + surfaces.[i + 3]))
                i <- i + 4
            jflow <- 1
        if jflow = 0 then
            let mutable key : string = JR.nn(JR.nn(obstacle.gdObject.name) + JR.nn("/")) + JR.str(obstacle.gdObject.animation)
            if this.bounds.containsKey(key) then
                let jarr4 = ((box (this.bounds.get(key)) :?> int[][]))
                let mutable ji4 = 0
                while ji4 < jarr4.Length do
                    let mutable rectangle : int[] = jarr4.[ji4]
                    ji4 <- ji4 + 1
                    this.separateRectangle(layer, body, (obstacle.getXP() + rectangle.[0]), (obstacle.getYP() + rectangle.[1]), (obstacle.getXP() + rectangle.[2]), (obstacle.getYP() + rectangle.[3]))
            else
                this.separateRectangle(layer, body, obstacle.getXP(), obstacle.getYP(), (obstacle.getXP() + obstacle.gdObject.width), (obstacle.getYP() + obstacle.gdObject.height))
    
    member this.separateRectangle(layer: GDGameLayer, body: GDTopDownMotion_Motion, minX: int, minY: int, maxX: int, maxY: int) : unit =
        let mutable x : int = layer.getXP()
        let mutable y : int = layer.getYP()
        let mutable key : string = JR.nn(JR.nn(layer.gdObject.name) + JR.nn("/")) + JR.str(layer.gdObject.animation)
        let mutable shapes : int[][] = (box (this.bounds.get(key)) :?> int[][])
        if not (JR.same(shapes, null)) then
            let jarr5 = shapes
            let mutable ji5 = 0
            while ji5 < jarr5.Length do
                let mutable shape : int[] = jarr5.[ji5]
                ji5 <- ji5 + 1
                this.resolveOverlap(layer, body, ((layer.getXP() + shape.[2]) - minX), ((maxX - layer.getXP()) - shape.[0]), ((layer.getYP() + shape.[3]) - minY), ((maxY - layer.getYP()) - shape.[1]))
        else
            this.resolveOverlap(layer, body, ((x + layer.gdObject.width) - minX), (maxX - x), ((y + layer.gdObject.height) - minY), (maxY - y))
    
    member this.resolveOverlap(layer: GDGameLayer, body: GDTopDownMotion_Motion, left: int, right: int, top: int, bottom: int) : unit =
        let mutable jflow = 0
        let mutable x : int = layer.getXP()
        let mutable y : int = layer.getYP()
        if (((left <= 0) || (right <= 0)) || (top <= 0)) || (bottom <= 0) then
            jflow <- 1
        if jflow = 0 then
            if JMath.min(left, right) < JMath.min(top, bottom) then
                layer.setPosition((x + ((if left < right then -(left) else right))), y, layer.getZP())
                body.vx <- 0.0
                body.remainderX <- 0.0
            else
                layer.setPosition(x, (y + ((if top < bottom then -(top) else bottom))), layer.getZP())
                body.vy <- 0.0
                body.remainderY <- 0.0
            layer.updateGDObject(0L)
        ()
    
    member this.ignoreDefaultControls(layer: GDGameLayer, ignore_: bool) : unit =
        this.motion(layer).defaultControls <- (if ignore_ then 0 else 1)
    
    member this.setting(layer: GDGameLayer, speed: bool, initial: float) : float =
        let mutable motion : GDTopDownMotion_Motion = this.motion(layer)
        let mutable setting : float = (if speed then motion.speedSetting else motion.decelerationSetting)
        (if setting < (0.0) then initial else setting)
    
    member this.configure(layer: GDGameLayer, speed: bool, value: float) : unit =
        if speed then
            this.motion(layer).speedSetting <- JMath.max(0.0, value)
        else
            this.motion(layer).decelerationSetting <- JMath.max(0.0, value)
    
    member this.step(layer: GDGameLayer, state: GDInstructionState, elapsed: int64, initialControls: bool, diagonals: bool, defaultSpeed: float, acceleration: float, defaultDeceleration: float, rotate: bool, turnRate: float, offset: float, movementOffset: float) : unit =
        let mutable jflow = 0
        let mutable body : GDTopDownMotion_Motion = this.motion(layer)
        let mutable speed : float = (if body.speedSetting < (0.0) then defaultSpeed else body.speedSetting)
        let mutable defaults : bool = (if body.defaultControls < 0 then initialControls else body.defaultControls = 1)
        let mutable deceleration : float = (if body.decelerationSetting < (0.0) then defaultDeceleration else body.decelerationSetting)
        let mutable dt : float = (float (JMath.max(0L, elapsed))) * 0.001
        let mutable keys : int = body.controls
        body.controls <- 0
        let mutable x : int = ((if ((keys &&& 2) <> 0) || (defaults && state.held("Right")) then 1 else 0)) - ((if ((keys &&& 1) <> 0) || (defaults && state.held("Left")) then 1 else 0))
        let mutable y : int = (if (not (diagonals)) && (x <> 0) then 0 else ((if ((keys &&& 8) <> 0) || (defaults && state.held("Down")) then 1 else 0)) - ((if ((keys &&& 4) <> 0) || (defaults && state.held("Up")) then 1 else 0)))
        let mutable grid : bool = (body.cellSize > 0) && (movementOffset = (0.0))
        let mutable brakeX : bool = (grid && (x = 0)) && (JMath.abs(body.vx) > 0.00001)
        let mutable brakeY : bool = (grid && (y = 0)) && (JMath.abs(body.vy) > 0.00001)
        if brakeX && (not (body.brakingX)) then
            body.targetX <- GDTopDownMotion.stoppingCell(layer.getXP(), body.vx, deceleration, body.cellSize, body.offsetX)
        if brakeY && (not (body.brakingY)) then
            body.targetY <- GDTopDownMotion.stoppingCell(layer.getYP(), body.vy, deceleration, body.cellSize, body.offsetY)
        body.brakingX <- brakeX
        body.brakingY <- brakeY
        let mutable active : bool = (x <> 0) || (y <> 0)
        let mutable heading : float = JMath.atan2(float (y), float (x)) + JMath.toRadians(movementOffset)
        let mutable goalX : float = (if active then speed * JMath.cos(heading) else 0.0)
        let mutable goalY : float = (if active then speed * JMath.sin(heading) else 0.0)
        let mutable difference : float = JMath.hypot((goalX - body.vx), (goalY - body.vy))
        let mutable limit : float = dt * ((if active then acceleration else deceleration))
        if difference <= limit then
            body.vx <- goalX
            body.vy <- goalY
        else
            body.vx <- body.vx + (((goalX - body.vx) * limit) / difference)
            body.vy <- body.vy + (((goalY - body.vy) * limit) / difference)
        if brakeX then
            body.vx <- GDTopDownMotion.arrivalVelocity((body.targetX - layer.getXP()), speed, deceleration, dt)
            if not (diagonals) then
                body.vy <- 0.0
        if brakeY then
            body.vy <- GDTopDownMotion.arrivalVelocity((body.targetY - layer.getYP()), speed, deceleration, dt)
            if not (diagonals) then
                body.vx <- 0.0
        if not (this.moving(layer)) then
            body.barriers.clear()
            jflow <- 1
        if jflow = 0 then
            body.movementAngle <- JMath.toDegrees(JMath.atan2(body.vy, body.vx))
            if body.pixelIsometric then
                let mutable projected : float = JMath.sqrt(0.5) * dt
                body.remainderX <- body.remainderX + ((body.vx - body.vy) * projected)
                body.remainderY <- body.remainderY + (((body.vx + body.vy) * projected) * 0.5)
            else
                body.remainderX <- body.remainderX + (body.vx * dt)
                body.remainderY <- body.remainderY + (body.vy * dt)
            let mutable dx : int = JR.d2i(float (body.remainderX))
            let mutable dy : int = JR.d2i(float (body.remainderY))
            body.remainderX <- body.remainderX - float (dx)
            body.remainderY <- body.remainderY - float (dy)
            if rotate then
                let mutable diff : float = JMath.IEEEremainder(((JMath.toDegrees(JMath.atan2(body.vy, body.vx)) + offset) - (float (layer.gdObject.Angle()))), 360.0)
                body.remainderAngle <- body.remainderAngle + JMath.max(((-(turnRate)) * dt), JMath.min(diff, (turnRate * dt)))
                let mutable change : int = JR.d2i(float (body.remainderAngle))
                body.remainderAngle <- body.remainderAngle - float (change)
                if change <> 0 then
                    layer.gdObject.setAngle(int16 (((int (layer.gdObject.Angle())) + change)), layer)
            if brakeX && ((layer.getXP() + dx) = body.targetX) then
                body.vx <- 0.0
                body.remainderX <- 0.0
            if brakeY && ((layer.getYP() + dy) = body.targetY) then
                body.vy <- 0.0
                body.remainderY <- 0.0
            let mutable nextX : int = layer.getXP() + dx
            let mutable nextY : int = layer.getYP() + dy
            if body.navigationCollision && (not (state.navigation.traversable(nextX, nextY))) then
                if state.navigation.traversable(nextX, layer.getYP()) then
                    nextY <- layer.getYP()
                elif state.navigation.traversable(layer.getXP(), nextY) then
                    nextX <- layer.getXP()
                else
                    nextX <- layer.getXP()
                    nextY <- layer.getYP()
            body.navigationCollision <- false
            layer.setPosition(nextX, nextY, layer.getZP())
            layer.updateGDObject(elapsed)
            let jarr6 = JR.toArray(body.barriers)
            let mutable ji6 = 0
            while ji6 < jarr6.Length do
                let mutable barrier : GDGameLayer = (box (jarr6.[ji6]) :?> GDGameLayer)
                ji6 <- ji6 + 1
                if not (barrier.isDestroyed()) then
                    this.pushOut(layer, barrier, body)
            body.barriers.clear()
        ()


[<AllowNullLiteral>]
type GDTopDownMotion_Motion =
    [<DefaultValue(false)>] val mutable vx : float
    [<DefaultValue(false)>] val mutable vy : float
    [<DefaultValue(false)>] val mutable remainderX : float
    [<DefaultValue(false)>] val mutable remainderY : float
    [<DefaultValue(false)>] val mutable remainderAngle : float
    [<DefaultValue(false)>] val mutable movementAngle : float
    [<DefaultValue(false)>] val mutable speedSetting : float
    [<DefaultValue(false)>] val mutable decelerationSetting : float
    [<DefaultValue(false)>] val mutable defaultControls : int
    [<DefaultValue(false)>] val mutable controls : int
    [<DefaultValue(false)>] val mutable cellSize : int
    [<DefaultValue(false)>] val mutable offsetX : int
    [<DefaultValue(false)>] val mutable offsetY : int
    [<DefaultValue(false)>] val mutable brakingX : bool
    [<DefaultValue(false)>] val mutable brakingY : bool
    [<DefaultValue(false)>] val mutable pixelIsometric : bool
    [<DefaultValue(false)>] val mutable navigationCollision : bool
    [<DefaultValue(false)>] val mutable targetX : int
    [<DefaultValue(false)>] val mutable targetY : int
    [<DefaultValue(false)>] val mutable barriers : ArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTopDownMotion_Motion.jclinitDone then
            GDTopDownMotion_Motion.jclinitDone <- true
            GDTopDownMotion_Motion.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDTopDownMotion_Motion()
    member this.jfields_GDTopDownMotion_Motion() : unit =
        this.speedSetting <- float (-1)
        this.decelerationSetting <- float (-1)
        this.defaultControls <- -1
        this.barriers <- (new ArrayList())
        ()


