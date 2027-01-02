namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDHedgehogMotion =
    [<DefaultValue(false)>] val mutable bodies : IdentityHashMap
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDHedgehogMotion.jclinitDone then
            GDHedgehogMotion.jclinitDone <- true
            GDHedgehogMotion.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDHedgehogMotion()
    member this.jfields_GDHedgehogMotion() : unit =
        this.bodies <- (new IdentityHashMap())
        ()
    
    member this.body(layer: GDGameLayer) : GDHedgehogMotion_Body =
        if not (this.bodies.containsKey(layer)) then
            ignore (this.bodies.put(layer, (new GDHedgehogMotion_Body(layer))))
        (box (this.bodies.get(layer)) :?> GDHedgehogMotion_Body)
    
    member this.reset() : unit =
        this.bodies.clear()
        ()
    
    member this.control(layer: GDGameLayer, control: string) : unit =
        let mutable body : GDHedgehogMotion_Body = this.body(layer)
        if JString.equals("Left", control) then
            body.left <- true
        elif JString.equals("Right", control) then
            body.right <- true
        elif JString.equals("Jump", control) then
            body.jump <- true
    
    static member approach(value: float, target: float, change: float) : float =
        (if value < target then JMath.min(target, (value + change)) else JMath.max(target, (value - change)))
    
    member this.step(layer: GDGameLayer, state: GDInstructionState, profile: GDHedgehogMotion_Profile, milliseconds: int64, name: string, controls: bool, gravity: float, jump: float, maxSpeed: float, fallLimit: float, acceleration: float, airAcceleration: float, friction: float, braking: float, jumpReducer: float, originToFoot: float, sensor: float) : unit =
        let mutable body : GDHedgehogMotion_Body = this.body(layer)
        let mutable anyType : GDObject = layer.gdObject
        let mutable foot : float = float (anyType.height)
        if controls then
            body.left <- (let jl = body.left in let jr = state.held("Left") in jl || jr)
            body.right <- (let jl = body.right in let jr = state.held("Right") in jl || jr)
            body.jump <- (let jl = body.jump in let jr = state.held("Space") in jl || jr)
        if (JMath.round(body.x) <> (int64 (layer.getXP()))) || (JMath.round(body.y) <> (int64 (layer.getYP()))) then
            body.x <- float (layer.getXP())
            body.y <- float (layer.getYP())
            body.grounded <- false
        if not (body.placed) then
            body.y <- body.y - (foot - originToFoot)
            body.placed <- true
        let mutable direction : int = ((if body.right then 1 else 0)) - ((if body.left then 1 else 0))
        if ((not (body.jump)) && body.previousJump) && (body.vy < ((-(jump)) * jumpReducer)) then
            body.vy <- (-(jump)) * jumpReducer
        let mutable steps : int = JMath.max(1, JR.d2i(float (JMath.ceil(((float (JMath.min(100L, milliseconds))) / 8.0)))))
        let mutable dt : float = ((float (JMath.min(100L, milliseconds))) * 0.001) / (float (steps))
        let mutable i : int = 0
        while i < steps do
            let mutable bottom : float = body.y + foot
            let mutable rate : float = (if body.grounded then ((if direction = 0 then friction else ((if (body.vx * (float (direction))) < (0.0) then braking else acceleration)))) else airAcceleration)
            if (direction <> 0) || body.grounded then
                body.vx <- GDHedgehogMotion.approach(body.vx, ((float (direction)) * maxSpeed), (rate * dt))
            if (body.grounded && body.jump) && (not (body.previousJump)) then
                body.vy <- -(jump)
                body.grounded <- false
            let mutable dx : float = body.vx * dt
            body.x <- body.x + dx
            body.vy <- JMath.min(fallLimit, (body.vy + (gravity * dt)))
            let mutable dy : float = body.vy * dt
            let mutable snap : float = (if body.grounded then JMath.max(3.0, (JMath.abs(dx) + (1.0))) else 1.0)
            let mutable surface : float = profile.support((body.x + sensor), bottom, snap, JMath.max(snap, dy))
            if (body.vy >= (0.0)) && Double.isFinite(surface) then
                body.y <- surface - foot
                body.vy <- 0.0
                body.grounded <- true
            else
                body.grounded <- false
                body.y <- body.y + dy
            i <- i + 1
        anyType.setX(int (JMath.round(body.x)))
        anyType.setY(int (JMath.round(body.y)))
        layer.updatePosition()
        let mutable prefix : string = JR.nn(JR.nn("__behavior.") + JR.nn(name)) + JR.nn(".")
        state.variables.set(anyType, (JR.nn(prefix) + JR.nn("GroundSpeed")), Double.valueOf(body.vx))
        state.variables.set(anyType, (JR.nn(prefix) + JR.nn("SpeedX")), Double.valueOf(body.vx))
        state.variables.set(anyType, (JR.nn(prefix) + JR.nn("SpeedY")), Double.valueOf(body.vy))
        state.variables.set(anyType, (JR.nn(prefix) + JR.nn("IsOnFloor")), Boolean.valueOf(body.grounded))
        state.variables.set(anyType, (JR.nn(prefix) + JR.nn("IsJumping")), Boolean.valueOf(((not (body.grounded)) && (body.vy < (0.0)))))
        state.variables.set(anyType, (JR.nn(prefix) + JR.nn("IsLeftKeyPressed")), Boolean.valueOf(body.left))
        state.variables.set(anyType, (JR.nn(prefix) + JR.nn("IsRightKeyPressed")), Boolean.valueOf(body.right))
        body.previousJump <- body.jump
        body.left <- false
        body.right <- false
        body.jump <- false


[<AllowNullLiteral>]
type GDHedgehogMotion_Body =
    [<DefaultValue(false)>] val mutable x : float
    [<DefaultValue(false)>] val mutable y : float
    [<DefaultValue(false)>] val mutable vx : float
    [<DefaultValue(false)>] val mutable vy : float
    [<DefaultValue(false)>] val mutable grounded : bool
    [<DefaultValue(false)>] val mutable placed : bool
    [<DefaultValue(false)>] val mutable left : bool
    [<DefaultValue(false)>] val mutable right : bool
    [<DefaultValue(false)>] val mutable jump : bool
    [<DefaultValue(false)>] val mutable previousJump : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDHedgehogMotion_Body.jclinitDone then
            GDHedgehogMotion_Body.jclinitDone <- true
            GDHedgehogMotion_Body.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (layer: GDGameLayer) as this =
        {  }
        then
            this.jctor1(layer)
    member this.jctor1(layer: GDGameLayer) : unit =
        this.x <- float (layer.getXP())
        this.y <- float (layer.getYP())
        ()


[<AllowNullLiteral>]
type GDHedgehogMotion_Profile =
    [<DefaultValue(false)>] val mutable edges : ArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDHedgehogMotion_Profile.jclinitDone then
            GDHedgehogMotion_Profile.jclinitDone <- true
            GDHedgehogMotion_Profile.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDHedgehogMotion_Profile() : unit =
        this.edges <- (new ArrayList())
        ()
    
    new (encoded: string) as this =
        {  }
        then
            this.jfields_GDHedgehogMotion_Profile()
            this.jctor1(encoded)
    member this.jctor1(encoded: string) : unit =
        let mutable index : int = 0
        while index < JString.length(encoded) do
            let mutable edge : int[] = (Array.zeroCreate<int> (4))
            let mutable i : int = 0
            while i < edge.Length do
                let mutable end_ : int = JString.indexOf(encoded, int (','), index)
                edge.[i] <- Integer.parseInt(JString.substring(encoded, index, end_))
                index <- end_ + 1
                i <- i + 1
            ignore (this.edges.add(edge))
        ()
    
    member this.support(x: float, bottom: float, above: float, below: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable nearest : float = Double.POSITIVE_INFINITY
        let mutable i : int = 0
        while jflow = 0 && (i < this.edges.size()) do
            let mutable edge : int[] = (box (this.edges.get(i)) :?> int[])
            if (x < (float (edge.[0]))) || (x >= (float (edge.[2]))) then
                jflow <- 200003
            if jflow = 0 then
                let mutable y : float = (float (edge.[1])) + (((x - (float (edge.[0]))) * (float ((edge.[3] - edge.[1])))) / (float ((edge.[2] - edge.[0]))))
                if ((bottom - above) <= y) && (y <= (bottom + below)) then
                    nearest <- JMath.min(nearest, y)
            if jflow = 200003 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100003 then jflow <- 0
        if jflow = 0 then
            jret <- nearest
            jflow <- 1
        jret


