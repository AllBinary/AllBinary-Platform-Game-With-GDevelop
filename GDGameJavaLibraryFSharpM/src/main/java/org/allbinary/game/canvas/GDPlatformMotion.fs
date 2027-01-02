namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPlatformMotion =
    [<DefaultValue(false)>] val mutable bodies : WeakHashMap
    [<DefaultValue(false)>] val mutable bounds : IdentityHashMap
    [<DefaultValue(false)>] val mutable surfaces : ArrayList
    [<DefaultValue(false)>] val mutable ladders : ArrayList
    [<DefaultValue(false)>] static val mutable private jcell_WHOLE_OBJECT : int[]
    static member WHOLE_OBJECT with get() : int[] = (GDPlatformMotion.jclinit(); GDPlatformMotion.jcell_WHOLE_OBJECT) and set (jvalue: int[]) = (GDPlatformMotion.jclinit(); GDPlatformMotion.jcell_WHOLE_OBJECT <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPlatformMotion.jclinitDone then GDPlatformMotion.jclinitRun()
    static member private jclinitRun() : unit =
        GDPlatformMotion.jclinitDone <- true
        try GDPlatformMotion.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDPlatformMotion.jcell_WHOLE_OBJECT <- (Array.zeroCreate<int> (0))
        ()
    new () as this =
        GDPlatformMotion.jclinit()
        {  }
        then
            this.jfields_GDPlatformMotion()
    member this.jfields_GDPlatformMotion() : unit =
        this.bodies <- (new WeakHashMap())
        this.bounds <- (new IdentityHashMap())
        this.surfaces <- (new ArrayList())
        this.ladders <- (new ArrayList())
        ()
    
    member this.body(layer: GDGameLayer) : GDPlatformMotion_Body =
        if not (this.bodies.containsKey(layer)) then
            ignore (this.bodies.put(layer, (new GDPlatformMotion_Body())))
        (box (this.bodies.get(layer)) :?> GDPlatformMotion_Body)
    
    member this.reset() : unit =
        ignore (this.surfaces.clear())
        ignore (this.ladders.clear())
        this.bodies.clear()
        this.bounds.clear()
        ()
    
    member this.beginFrame() : unit =
        ignore (this.surfaces.clear())
        ignore (this.ladders.clear())
        ()
    
    member this.addLadders(platforms: BasicArrayList) : unit =
        ignore (this.ladders.add(platforms))
        ()
    
    member this.addLadders(platforms: BasicArrayList, rectangles: int[]) : unit =
        this.addLadders(platforms)
        ignore (this.bounds.put(platforms, rectangles))
        ()
    
    member this.addJumpThroughTiles(platforms: BasicArrayList, rectangles: int[]) : unit =
        this.addSurfaces(platforms, rectangles)
        let mutable i : int = 0
        while i < platforms.size() do
            this.jumpThrough((box (platforms.get(i)) :?> GDGameLayer), true)
            i <- i + 1
    
    member this.onLadder(layer: GDGameLayer) : bool =
        this.body(layer).climbing
    
    member this.nearLadder(layer: GDGameLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable mid : int = layer.getXP() + (layer.gdObject.width / 2)
        let jarr2 = JR.toArray(this.ladders)
        let mutable ji2 = 0
        while jflow = 0 && (ji2 < jarr2.Length) do
            let mutable list_ : BasicArrayList = (box (jarr2.[ji2]) :?> BasicArrayList)
            ji2 <- ji2 + 1
            let mutable i : int = 0
            while jflow = 0 && (i < list_.size()) do
                let mutable ladder : GDGameLayer = (box (list_.get(i)) :?> GDGameLayer)
                if ladder.isDestroyed() then
                    jflow <- 200003
                if jflow = 0 then
                    if this.bounds.containsKey(list_) then
                        let mutable rectangles : int[] = (box (this.bounds.get(list_)) :?> int[])
                        let mutable r : int = 0
                        while jflow = 0 && (r < rectangles.Length) do
                            let mutable left : int = ladder.getXP() + rectangles.[r]
                            let mutable top : int = ladder.getYP() + rectangles.[r + 1]
                            if (((mid >= left) && (mid < (left + rectangles.[r + 2]))) && (layer.getY2() > top)) && (layer.getYP() < (top + rectangles.[r + 3])) then
                                jret <- true
                                jflow <- 1
                            if jflow = 200004 then jflow <- 0
                            if jflow = 0 then r <- r + 4
                        if jflow = 100004 then jflow <- 0
                        if jflow = 0 then
                            jflow <- 200003
                    if jflow = 0 then
                        if (((mid >= ladder.getXP()) && (mid < ladder.getX2())) && (layer.getY2() > ladder.getYP())) && (layer.getYP() < ladder.getY2()) then
                            jret <- true
                            jflow <- 1
                if jflow = 200003 then jflow <- 0
                if jflow = 0 then i <- i + 1
            if jflow = 100003 then jflow <- 0
            if jflow = 200002 then jflow <- 0
        if jflow = 100002 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    member this.addSurfaces(platforms: BasicArrayList) : unit =
        ignore (this.surfaces.add(platforms))
        ()
    
    member this.contains(target: GDGameLayer, x: int, y: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr5 = JR.toArray(this.bounds.keySet())
        let mutable ji5 = 0
        while jflow = 0 && (ji5 < jarr5.Length) do
            let mutable list_ : BasicArrayList = (box (jarr5.[ji5]) :?> BasicArrayList)
            ji5 <- ji5 + 1
            if not (list_.contains(target)) then
                jflow <- 200005
            if jflow = 0 then
                let mutable rectangles : int[] = (box (this.bounds.get(list_)) :?> int[])
                let mutable r : int = 0
                while jflow = 0 && (r < rectangles.Length) do
                    let mutable left : int = target.getXP() + rectangles.[r]
                    let mutable top : int = target.getYP() + rectangles.[r + 1]
                    if (((x >= left) && (x < (left + rectangles.[r + 2]))) && (y >= top)) && (y < (top + rectangles.[r + 3])) then
                        jret <- true
                        jflow <- 1
                    if jflow = 200006 then jflow <- 0
                    if jflow = 0 then r <- r + 4
                if jflow = 100006 then jflow <- 0
                if jflow = 0 then
                    jret <- false
                    jflow <- 1
            if jflow = 200005 then jflow <- 0
        if jflow = 100005 then jflow <- 0
        if jflow = 0 then
            jret <- (((x >= target.getXP()) && (x < target.getX2())) && (y >= target.getYP())) && (y < target.getY2())
            jflow <- 1
        jret
    
    member this.addSurfaces(platforms: BasicArrayList, rectangles: int[]) : unit =
        this.addSurfaces(platforms)
        ignore (this.bounds.put(platforms, rectangles))
        ()
    
    member this.falling(layer: GDGameLayer) : bool =
        this.body(layer).vy > (0.0)
    
    member this.grounded(layer: GDGameLayer) : bool =
        this.body(layer).grounded
    
    member this.markFootOrigin(layer: GDGameLayer) : unit =
        this.body(layer).footOrigin <- true
    
    member this.canJump(layer: GDGameLayer) : bool =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        (not (body.paused)) && (body.canJump || (body.remainingMillis > (0L)))
    
    member this.allowJump(layer: GDGameLayer) : unit =
        this.body(layer).canJump <- true
    
    member this.jumpSpeed(layer: GDGameLayer) : float =
        this.body(layer).jumpSpeed
    
    member this.configureEvaluator(characters: BasicArrayList, gravity: float, maxFall: float, maxSpeed: float, sustain: float, height: float) : unit =
        let mutable jflow = 0
        let mutable index : int = 0
        while jflow = 0 && (index < characters.size()) do
            let mutable layer : GDGameLayer = (box (characters.get(index)) :?> GDGameLayer)
            let mutable body : GDPlatformMotion_Body = this.body(layer)
            if body.evaluator then
                jflow <- 200007
            if jflow = 0 then
                body.evaluator <- true
                body.gravity <- gravity
                body.maxFall <- maxFall
                body.maxSpeed <- maxSpeed
                this.setJumpSustain(layer, sustain)
                this.jumpHeight(layer, height)
            if jflow = 200007 then jflow <- 0
            if jflow = 0 then index <- index + 1
        if jflow = 100007 then jflow <- 0
    
    member this.gravity(layer: GDGameLayer) : float =
        this.body(layer).gravity
    
    member this.maxFall(layer: GDGameLayer) : float =
        this.body(layer).maxFall
    
    member this.sustain(layer: GDGameLayer) : float =
        this.body(layer).sustainDuration
    
    member this.gravity(layer: GDGameLayer, value: float) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        body.gravity <- JMath.max(0.0, value)
        body.customGravity <- true
    
    member this.maxFall(layer: GDGameLayer, value: float) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        body.maxFall <- JMath.max(0.0, value)
        body.customMaxFall <- true
    
    member this.sustain(layer: GDGameLayer, value: float) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        body.sustainDuration <- JMath.max(0.0, value)
        body.customSustain <- true
    
    member this.jumpHeight(layer: GDGameLayer, height: float) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        this.jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body.sustainDuration, body.gravity, body.maxFall))
        ()
    
    member this.drawJump(layer: GDGameLayer, painter: GDPrimitiveDrawing) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        let mutable frequency : int = 30
        let mutable samples : int = 3 * frequency
        let mutable x : int[] = (Array.zeroCreate<int> (samples))
        let mutable held : int[] = (Array.zeroCreate<int> (samples))
        let mutable released : int[] = (Array.zeroCreate<int> (samples))
        let mutable speed : float = this.maximumSpeed(layer)
        let mutable index : int = 0
        while index < samples do
            let mutable time : float = float (index) / (float (frequency))
            x.[index] <- int (JMath.round((speed * time)))
            held.[index] <- int (JMath.round(GDPlatformerTrajectory.jumpY(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)))
            released.[index] <- int (JMath.round(GDPlatformerTrajectory.jumpY(time, 0.0, body.jumpSpeed, body.gravity, body.maxFall)))
            index <- index + 1
        painter.drawBand(x, held, released)
        ()
    
    member this.evaluateJump(layer: GDGameLayer, property: string, value: float, sustain: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        let mutable speed : float = body.jumpSpeed
        if JString.equals(property, "JumpY") then
            jret <- GDPlatformerTrajectory.jumpY(value, sustain, speed, body.gravity, body.maxFall)
            jflow <- 1
        if jflow = 0 then
            if JString.equals(property, "JumpPeakTime") || JString.equals(property, "JumpPeakY") then
                let mutable peak : float = GDPlatformerTrajectory.peakTime(sustain, speed, body.gravity, body.maxFall)
                jret <- (if JString.equals(property, "JumpPeakTime") then peak else GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.gravity, body.maxFall))
                jflow <- 1
            if jflow = 0 then
                jret <- GDPlatformerTrajectory.crossingTime(value, JString.equals(property, "JumpDownTime"), sustain, speed, body.gravity, body.maxFall)
                jflow <- 1
        jret
    
    member this.jumpSpeed(layer: GDGameLayer, value: float) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        body.jumpSpeed <- JMath.max(0.0, value)
        body.customJumpSpeed <- true
    
    member this.coyoteTime(layer: GDGameLayer, seconds: float) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        if body.initialStep then
            body.canJump <- false
        body.graceMillis <- JMath.max(0L, JMath.round((seconds * (1000.0))))
    
    member this.canCoyoteJump(layer: GDGameLayer) : bool =
        this.body(layer).remainingMillis > (0L)
    
    member this.jumping(layer: GDGameLayer) : bool =
        (not (this.onLadder(layer))) && (this.body(layer).vy < (0.0))
    
    member this.hasBodies() : bool =
        not (this.bodies.isEmpty())
    
    member this.usesLayerBounds(layer: GDGameLayer) : bool =
        this.bodies.containsKey(layer) && (this.body(layer).maxSpeed > (0.0))
    
    member this.horizontalSpeed(layer: GDGameLayer) : float =
        this.body(layer).vx
    
    member this.moving(layer: GDGameLayer) : bool =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        ((body.vx <> (0.0)) || (body.vy <> (0.0))) || (body.move <> 0)
    
    member this.movingEvenALittle(layer: GDGameLayer) : bool =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        (body.vx <> (0.0)) || (body.vy <> (0.0))
    
    member this.setMaximumSpeed(layer: GDGameLayer, value: float) : unit =
        this.body(layer).speedLimit <- JMath.max(0.0, value)
    
    member this.maximumSpeed(layer: GDGameLayer) : float =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        (if body.speedLimit >= (0.0) then body.speedLimit else body.maxSpeed)
    
    member this.ignoreControls(layer: GDGameLayer, ignore_: bool) : unit =
        this.body(layer).ignoreControls <- ignore_
    
    member this.jumpThrough(layer: GDGameLayer, jumpThrough: bool) : unit =
        this.body(layer).jumpThrough <- jumpThrough
    
    member this.active(layer: GDGameLayer, active: bool) : unit =
        this.body(layer).paused <- not (active)
    
    member this.configureDive(layer: GDGameLayer, speed: float, gravity: float, limit: float) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        body.diveSpeed <- speed
        body.diveGravity <- gravity
        body.diveLimit <- limit
    
    member this.configureDash(layer: GDGameLayer, initial: float, acceleration: float, maximum: float, gravity: float, minimumTime: float, maximumTime: float) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        body.dashInitial <- initial
        body.dashAcceleration <- acceleration
        body.dashMax <- maximum
        body.dashGravity <- gravity
        body.minDuration <- minimumTime
        body.maxDuration <- maximumTime
    
    member this.dash(layer: GDGameLayer) : unit =
        this.body(layer).dashHeld <- true
    
    member this.dive(layer: GDGameLayer) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        if (((not (body.paused)) && (not (body.grounded))) && (not (body.diving))) && (body.vy <> (0.0)) then
            body.requestDive <- true
    
    member this.setJumpSustain(layer: GDGameLayer, seconds: float) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        if not (body.customSustain) then
            body.sustainDuration <- JMath.max(0.0, seconds)
    
    member this.mapControls(layer: GDGameLayer, up: string, left: string, down: string, right: string, jump: string) : unit =
        this.body(layer).controls <- ([| up; left; down; right; jump |] : string[])
    
    member this.remappedControls(layer: GDGameLayer, state: GDInstructionState, defaults: bool) : unit =
        let mutable jflow = 0
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        if body.controls.Length = 0 then
            if defaults then
                this.defaultControls(layer, state)
            jflow <- 1
        if jflow = 0 then
            if body.ignoreControls || body.paused then
                jflow <- 1
            if jflow = 0 then
                if state.held(body.controls.[0]) then
                    this.control(layer, "Up")
                if state.held(body.controls.[1]) then
                    this.control(layer, "Left")
                if state.held(body.controls.[2]) then
                    this.control(layer, "Down")
                if state.held(body.controls.[3]) then
                    this.control(layer, "Right")
                body.jumpHeld <- state.held(body.controls.[4])
                if state.justPressed(body.controls.[4]) then
                    this.control(layer, "Jump")
    
    member this.defaultControls(layer: GDGameLayer, state: GDInstructionState) : unit =
        let mutable jflow = 0
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        if body.ignoreControls || body.paused then
            jflow <- 1
        if jflow = 0 then
            if not (this.ladders.isEmpty()) then
                if state.held("Up") then
                    this.control(layer, "Up")
                if state.held("Down") then
                    this.control(layer, "Down")
            if state.held("Left") then
                this.control(layer, "Left")
            if state.held("Right") then
                this.control(layer, "Right")
            body.jumpHeld <- (state.held("Space") || state.held("Up")) || state.held("LShift")
            if (state.justPressed("Space") || state.justPressed("Up")) || state.justPressed("LShift") then
                this.control(layer, "Jump")
    
    member this.touchControls(layer: GDGameLayer, state: GDInstructionState, mapper: string, sticks: BasicArrayList, buttons: BasicArrayList) : unit =
        let mutable jflow = 0
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        if body.paused || (not (state.enabled(layer, mapper))) then
            body.touchJumpHeld <- false
            jflow <- 1
        if jflow = 0 then
            let mutable i : int = 0
            while jflow = 0 && (i < sticks.size()) do
                let mutable stick : GDGameLayer = (box (sticks.get(i)) :?> GDGameLayer)
                if state.joystick(stick, false) <= 0.2 then
                    jflow <- 200009
                if jflow = 0 then
                    let mutable direction : float = state.joystick(stick, true)
                    let mutable angle : float = JMath.abs(direction)
                    if angle < 67.5 then
                        this.control(layer, "Right")
                    if angle > 112.5 then
                        this.control(layer, "Left")
                    if ((not (this.ladders.isEmpty())) && (angle > 22.5)) && (angle < 157.5) then
                        this.control(layer, (if direction < (0.0) then "Up" else "Down"))
                    jflow <- 100009
                if jflow = 200009 then jflow <- 0
                if jflow = 0 then i <- i + 1
            if jflow = 100009 then jflow <- 0
            if jflow = 0 then
                let mutable pressed : bool = state.pressingAny(buttons)
                if pressed && (not (body.touchJumpHeld)) then
                    this.control(layer, "Jump")
                body.touchJumpHeld <- pressed
                body.jumpHeld <- body.jumpHeld || pressed
    
    member this.control(layer: GDGameLayer, command: string) : unit =
        let mutable body : GDPlatformMotion_Body = this.body(layer)
        if JString.equalsIgnoreCase("Jump", command) then
            body.jump <- true
            body.jumpHeld <- true
        if JString.equalsIgnoreCase("Ladder", command) then
            body.grabLadder <- true
        if JString.equalsIgnoreCase("Up", command) then
            body.climb <- -1
        if JString.equalsIgnoreCase("Down", command) then
            body.climb <- 1
        if JString.equalsIgnoreCase("Right", command) then
            body.move <- body.move + 1
        if JString.equalsIgnoreCase("Left", command) then
            body.move <- body.move - 1
    
    member this.step(layer: GDGameLayer, elapsed: int64, gravity: float, maxFall: float, jump: float, maxSpeed: float, acceleration: float, deceleration: float) : unit =
        let mutable jflow = 0
        if (elapsed <= (0L)) || layer.isDestroyed() then
            jflow <- 1
        if jflow = 0 then
            let mutable body : GDPlatformMotion_Body = this.body(layer)
            if not (body.customJumpSpeed) then
                body.jumpSpeed <- jump
            if not (body.customGravity) then
                body.gravity <- gravity
            if not (body.customMaxFall) then
                body.maxFall <- maxFall
            if body.paused then
                jflow <- 1
            if jflow = 0 then
                body.maxSpeed <- maxSpeed
                let mutable limit : float = this.maximumSpeed(layer)
                let mutable seconds : float = (float (JMath.min(elapsed, 100L))) / 1000.0
                if body.remainingMillis > (0L) then
                    body.remainingMillis <- JMath.max(0L, (body.remainingMillis - elapsed))
                let mutable ladder : bool = ((not (this.ladders.isEmpty())) && ((body.climbing || body.grabLadder) || (body.climb <> 0))) && this.nearLadder(layer)
                body.climbing <- ladder && ((not (body.jump)) || (body.climb <> 0))
                body.grabLadder <- false
                if body.climbing then
                    body.jump <- false
                    body.canJump <- true
                    body.sustainLeft <- 0.0
                let mutable takingOff : bool = (body.canJump || (body.remainingMillis > (0L))) && body.jump
                if takingOff then
                    body.remainingMillis <- 0L
                    body.vy <- -(body.jumpSpeed)
                    if body.evaluator then
                        body.flightTime <- 0.0
                        body.flightSpeed <- body.jumpSpeed
                        body.flightSustain <- body.sustainDuration
                    body.sustainLeft <- body.sustainDuration
                    body.canJump <- false
                body.jump <- false
                if (not (body.dashing)) && (body.move <> 0) then
                    body.facing <- (if body.move < 0 then -1 else 1)
                if (body.dashHeld && body.dashReady) && (body.maxDuration > (0.0)) then
                    body.dashReady <- false
                    body.dashing <- true
                    body.dashTime <- 0.0
                    body.vx <- (float (body.facing)) * body.dashInitial
                    body.vy <- 0.0
                    body.remainderY <- 0.0
                if body.dashing && ((body.requestDive || (body.dashTime >= body.maxDuration)) || ((not (body.dashHeld)) && (body.dashTime >= body.minDuration))) then
                    body.dashing <- false
                if ((not (body.dashHeld)) && body.grounded) && (not (body.dashing)) then
                    body.dashReady <- true
                body.dashHeld <- false
                if body.dashing then
                    body.dashTime <- body.dashTime + seconds
                    body.vx <- (float (body.facing)) * JMath.min(body.dashMax, (JMath.abs(body.vx) + (body.dashAcceleration * seconds)))
                elif body.move <> 0 then
                    body.vx <- JMath.max(-(limit), JMath.min(limit, (body.vx + (((float (JMath.signum(float32 (body.move)))) * acceleration) * seconds))))
                else
                    body.vx <- JMath.signum(body.vx) * JMath.max(0.0, (JMath.abs(body.vx) - (deceleration * seconds)))
                body.move <- 0
                if body.requestDive && (body.diveLimit > (0.0)) then
                    body.diving <- true
                    body.remainingMillis <- 0L
                    body.canJump <- false
                    body.vy <- body.diveSpeed
                    body.remainderY <- 0.0
                body.requestDive <- false
                if (not (body.jumpHeld)) && body.evaluator then
                    body.flightSustain <- JMath.min(body.flightTime, body.flightSustain)
                if (((not (body.jumpHeld)) || (body.vy >= (0.0))) || body.dashing) || body.diving then
                    body.sustainLeft <- 0.0
                body.jumpHeld <- false
                let mutable sustained : float = JMath.min(seconds, body.sustainLeft)
                body.sustainLeft <- body.sustainLeft - sustained
                body.remainderX <- body.remainderX + (body.vx * seconds)
                if (((body.evaluator && (body.flightSpeed > (0.0))) && (not (body.diving))) && (not (body.dashing))) && (not (body.climbing)) then
                    let mutable before : float = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
                    body.flightTime <- body.flightTime + seconds
                    let mutable after : float = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
                    body.vy <- (after - before) / seconds
                    body.remainderY <- body.remainderY + (after - before)
                else
                    body.flightSpeed <- 0.0
                    body.vy <- (if body.diving then JMath.min(body.diveLimit, (body.vy + (body.diveGravity * seconds))) else JMath.min(body.maxFall, (body.vy + (((if body.dashing then body.dashGravity else body.gravity)) * (seconds - sustained)))))
                    if body.climbing then
                        body.vy <- (float (body.climb)) * limit
                    body.remainderY <- body.remainderY + (body.vy * seconds)
                body.climb <- 0
                let mutable dx : int = JR.d2i(float (body.remainderX))
                let mutable dy : int = JR.d2i(float (body.remainderY))
                body.remainderX <- body.remainderX - float (dx)
                body.remainderY <- body.remainderY - float (dy)
                let mutable x : int = layer.getXP() + dx
                let mutable y : int = layer.getYP() + dy
                let mutable height : int = layer.getY2() - layer.getYP()
                let mutable wasGrounded : bool = body.grounded
                body.grounded <- false
                let jarr10 = JR.toArray(this.surfaces)
                let mutable ji10 = 0
                while jflow = 0 && (ji10 < jarr10.Length) do
                    let mutable platforms : BasicArrayList = (box (jarr10.[ji10]) :?> BasicArrayList)
                    ji10 <- ji10 + 1
                    let mutable fixed_ : int[] = (box (this.bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT)) :?> int[])
                    let mutable i : int = 0
                    while jflow = 0 && (i < platforms.size()) do
                        let mutable platform : GDGameLayer = (box (platforms.get(i)) :?> GDGameLayer)
                        if ((JR.same(platform, layer))) || platform.isDestroyed() then
                            jflow <- 200011
                        if jflow = 0 then
                            let mutable field : bool = not (JR.same(platform.field, GDMarchingField.EMPTY))
                            let mutable grid : bool = not (JR.same(platform.grid, GDMutableGrid.EMPTY))
                            let mutable rectangles : int[] = (if field then platform.field.hitboxes() else (if grid then platform.grid.bounds else fixed_))
                            let mutable whole : bool = rectangles.Length = 0
                            if (field || grid) && whole then
                                jflow <- 200011
                            if jflow = 0 then
                                let mutable r : int = 0
                                while jflow = 0 && (r < JMath.max(4, rectangles.Length)) do
                                    let mutable left : int = ((if field then 0 else platform.getXP())) + ((if whole then 0 else rectangles.[r]))
                                    let mutable right : int = (if whole then platform.getX2() else left + rectangles.[r + 2])
                                    if (x >= right) || ((layer.getX2() + dx) <= left) then
                                        jflow <- 200012
                                    if jflow = 0 then
                                        let mutable top : int = ((if field then 0 else platform.getYP())) + ((if whole then 0 else rectangles.[r + 1]))
                                        let mutable bottom : int = (if whole then platform.getY2() else top + rectangles.[r + 3])
                                        let mutable footAtTop : bool = (body.initialStep && body.footOrigin) && (layer.getYP() = top)
                                        let mutable startsOnFloor : bool = (((body.initialStep || grid) && (not (this.body(platform).jumpThrough))) && (footAtTop || ((layer.getYP() + (height / 2)) <= top))) && (layer.getY2() > top)
                                        if ((body.vy >= (0.0)) && ((layer.getY2() <= top) || startsOnFloor)) && ((y + height) >= top) then
                                            y <- top - height
                                            body.flightSpeed <- 0.0
                                            body.grounded <- true
                                            body.diving <- false
                                            body.canJump <- true
                                            body.vy <- 0.0
                                            body.remainderY <- 0.0
                                        elif (((not (this.body(platform).jumpThrough)) && (body.vy < (0.0))) && (layer.getYP() >= bottom)) && (y <= bottom) then
                                            y <- bottom
                                            body.flightSpeed <- 0.0
                                            body.vy <- 0.0
                                            body.remainderY <- 0.0
                                    if jflow = 200012 then jflow <- 0
                                    if jflow = 0 then r <- r + 4
                                if jflow = 100012 then jflow <- 0
                        if jflow = 200011 then jflow <- 0
                        if jflow = 0 then i <- i + 1
                    if jflow = 100011 then jflow <- 0
                    if jflow = 200010 then jflow <- 0
                if jflow = 100010 then jflow <- 0
                if jflow = 0 then
                    if body.grounded then
                        body.remainingMillis <- 0L
                    elif (wasGrounded && (not (takingOff))) && (body.graceMillis >= (0L)) then
                        body.canJump <- false
                        body.remainingMillis <- body.graceMillis
                    body.initialStep <- false
                    layer.setPosition(x, y, layer.getZP())
                    layer.updateGDObject(elapsed)
        ()


[<AllowNullLiteral>]
type GDPlatformMotion_Body =
    [<DefaultValue(false)>] val mutable controls : string[]
    [<DefaultValue(false)>] val mutable vx : float
    [<DefaultValue(false)>] val mutable vy : float
    [<DefaultValue(false)>] val mutable remainderX : float
    [<DefaultValue(false)>] val mutable remainderY : float
    [<DefaultValue(false)>] val mutable grounded : bool
    [<DefaultValue(false)>] val mutable footOrigin : bool
    [<DefaultValue(false)>] val mutable graceMillis : int64
    [<DefaultValue(false)>] val mutable remainingMillis : int64
    [<DefaultValue(false)>] val mutable initialStep : bool
    [<DefaultValue(false)>] val mutable paused : bool
    [<DefaultValue(false)>] val mutable canJump : bool
    [<DefaultValue(false)>] val mutable jump : bool
    [<DefaultValue(false)>] val mutable jumpHeld : bool
    [<DefaultValue(false)>] val mutable touchJumpHeld : bool
    [<DefaultValue(false)>] val mutable jumpSpeed : float
    [<DefaultValue(false)>] val mutable customJumpSpeed : bool
    [<DefaultValue(false)>] val mutable evaluator : bool
    [<DefaultValue(false)>] val mutable customSustain : bool
    [<DefaultValue(false)>] val mutable gravity : float
    [<DefaultValue(false)>] val mutable maxFall : float
    [<DefaultValue(false)>] val mutable customGravity : bool
    [<DefaultValue(false)>] val mutable customMaxFall : bool
    [<DefaultValue(false)>] val mutable flightTime : float
    [<DefaultValue(false)>] val mutable flightSpeed : float
    [<DefaultValue(false)>] val mutable flightSustain : float
    [<DefaultValue(false)>] val mutable sustainLeft : float
    [<DefaultValue(false)>] val mutable sustainDuration : float
    [<DefaultValue(false)>] val mutable diving : bool
    [<DefaultValue(false)>] val mutable requestDive : bool
    [<DefaultValue(false)>] val mutable dashHeld : bool
    [<DefaultValue(false)>] val mutable dashing : bool
    [<DefaultValue(false)>] val mutable dashReady : bool
    [<DefaultValue(false)>] val mutable facing : int
    [<DefaultValue(false)>] val mutable dashTime : float
    [<DefaultValue(false)>] val mutable dashInitial : float
    [<DefaultValue(false)>] val mutable dashAcceleration : float
    [<DefaultValue(false)>] val mutable dashMax : float
    [<DefaultValue(false)>] val mutable dashGravity : float
    [<DefaultValue(false)>] val mutable minDuration : float
    [<DefaultValue(false)>] val mutable maxDuration : float
    [<DefaultValue(false)>] val mutable diveSpeed : float
    [<DefaultValue(false)>] val mutable diveGravity : float
    [<DefaultValue(false)>] val mutable diveLimit : float
    [<DefaultValue(false)>] val mutable move : int
    [<DefaultValue(false)>] val mutable speedLimit : float
    [<DefaultValue(false)>] val mutable maxSpeed : float
    [<DefaultValue(false)>] val mutable ignoreControls : bool
    [<DefaultValue(false)>] val mutable jumpThrough : bool
    [<DefaultValue(false)>] val mutable climbing : bool
    [<DefaultValue(false)>] val mutable grabLadder : bool
    [<DefaultValue(false)>] val mutable climb : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPlatformMotion_Body.jclinitDone then
            GDPlatformMotion_Body.jclinitDone <- true
            GDPlatformMotion_Body.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDPlatformMotion_Body()
    member this.jfields_GDPlatformMotion_Body() : unit =
        this.controls <- (Array.zeroCreate<string> (0))
        this.graceMillis <- int64 (-1)
        this.initialStep <- true
        this.canJump <- true
        this.gravity <- 1000.0
        this.maxFall <- 700.0
        this.dashReady <- true
        this.facing <- 1
        this.speedLimit <- float (-1)
        ()


