namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDFlock =
    [<DefaultValue(false)>] val mutable flock : WeakHashMap
    [<DefaultValue(false)>] val mutable stepped : IdentityHashMap
    [<DefaultValue(false)>] val mutable birds : Bird[]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDFlock.jclinitDone then
            GDFlock.jclinitDone <- true
            GDFlock.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDFlock()
    member this.jfields_GDFlock() : unit =
        this.flock <- (new WeakHashMap())
        this.stepped <- (new IdentityHashMap())
        this.birds <- (Array.zeroCreate<Bird> (0))
        ()
    
    member this.bird(layer: GDGameLayer) : Bird =
        if not (this.flock.containsKey(layer)) then
            let mutable bird : Bird = (new Bird())
            bird.x <- float (layer.getXP())
            bird.y <- float (layer.getYP())
            ignore (this.flock.put(layer, bird))
        this.flock.get(layer)
    
    member this.set(layer: GDGameLayer, key: string, value: float) : unit =
        let mutable bird : Bird = this.bird(layer)
        bird.changed_jfield <- bird.changed_jfield ||| GDFlock.settingMask(key)
        GDFlock.apply(bird, key, value)
        ()
    
    static member settingMask(key: string) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let jsw2 = key
        let mutable jfall2 = false
        if jflow = 0 && (jfall2 || jsw2 = "MaxSpeed") then
            jret <- 1
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "MaxAcceleration") then
            jret <- 2
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "AlignmentWeight") then
            jret <- 4
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "SeparationWeight") then
            jret <- 8
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "CohesionWeight") then
            jret <- 16
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "AlignmentRadius") then
            jret <- 32
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "SeparationRadius") then
            jret <- 64
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || jsw2 = "CohesionRadius") then
            jret <- 128
            jflow <- 1
            jfall2 <- true
        if jflow = 0 && (jfall2 || not (false || jsw2 = "MaxSpeed" || jsw2 = "MaxAcceleration" || jsw2 = "AlignmentWeight" || jsw2 = "SeparationWeight" || jsw2 = "CohesionWeight" || jsw2 = "AlignmentRadius" || jsw2 = "SeparationRadius" || jsw2 = "CohesionRadius")) then
            jret <- 0
            jflow <- 1
            jfall2 <- true
        if jflow = 100002 then jflow <- 0
        jret
    
    member this.needsConfiguration(layer: GDGameLayer) : bool =
        not (this.bird(layer).configured)
    
    member this.initial(layer: GDGameLayer, key: string, value: float) : unit =
        let mutable bird : Bird = this.bird(layer)
        if (bird.changed_jfield &&& GDFlock.settingMask(key)) = 0 then
            GDFlock.apply(bird, key, value)
    
    static member apply(bird: Bird, key: string, value: float) : unit =
        let mutable jflow = 0
        let jsw3 = key
        let mutable jfall3 = false
        if jflow = 0 && (jfall3 || jsw3 = "MaxSpeed") then
            bird.speed <- JMath.max(0.0, value)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "MaxAcceleration") then
            bird.acceleration <- JMath.max(0.0, value)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "AlignmentWeight") then
            bird.alignment <- value
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SeparationWeight") then
            bird.separation <- value
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "CohesionWeight") then
            bird.cohesion <- value
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "AlignmentRadius") then
            bird.alignmentRadius <- JMath.max(0.0, value)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "SeparationRadius") then
            bird.separationRadius <- JMath.max(0.0, value)
            jflow <- 100003
            jfall3 <- true
        if jflow = 0 && (jfall3 || jsw3 = "CohesionRadius") then
            bird.cohesionRadius <- JMath.max(0.0, value)
            jflow <- 100003
            jfall3 <- true
        if jflow = 100003 then jflow <- 0
    
    member this.seek(layer: GDGameLayer, target: GDGameLayer, weight: float) : unit =
        this.seek(layer, float (target.gdObject.CenterX()), float (target.gdObject.CenterY()), weight)
        ()
    
    member this.seek(layer: GDGameLayer, x: float, y: float, weight: float) : unit =
        this.bird(layer).point((x - float (float (layer.gdObject.CenterX()))), (y - float (float (layer.gdObject.CenterY()))), weight)
        ()
    
    member this.avoid(layer: GDGameLayer, x: float, y: float, radius: float, weight: float) : unit =
        let mutable jflow = 0
        let mutable bird : Bird = this.bird(layer)
        let mutable speed : float = JMath.hypot(bird.vx, bird.vy)
        if (speed = float (0.0)) || (radius <= float (0.0)) then
            jflow <- 1
        if jflow = 0 then
            let mutable dx : float = x - float (float (layer.gdObject.CenterX()))
            let mutable dy : float = y - float (float (layer.gdObject.CenterY()))
            let mutable distance : float = ((bird.vy * dx) - (bird.vx * dy)) / speed
            if (distance > float (0.0)) && (distance < radius) then
                bird.point(-(dy), dx, weight)
            elif (distance < float (0.0)) && (distance > (-(radius))) then
                bird.point(dy, -(dx), weight)
    
    member this.step(layers: BasicArrayList, frame: int64, elapsed: int64, rotate: bool) : unit =
        let mutable jflow = 0
        if this.stepped.containsKey(layers) && (int64 (this.stepped.get(layers)) = frame) then
            jflow <- 1
        if jflow = 0 then
            ignore (this.stepped.put(layers, frame))
            let mutable size : int = layers.size()
            if this.birds.Length < size then
                this.birds <- (Array.zeroCreate<Bird> (size))
            let mutable i : int = 0
            while i < size do
                let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
                let mutable bird : Bird = this.bird(layer)
                if int64 (int64 (layer.getXP())) <> JMath.round(bird.x) then
                    bird.x <- float (layer.getXP())
                if int64 (int64 (layer.getYP())) <> JMath.round(bird.y) then
                    bird.y <- float (layer.getYP())
                bird.rotate <- rotate
                bird.configured <- true
                this.birds.[i] <- bird
                i <- i + 1
            let mutable i : int = 0
            while i < size do
                this.birds.[i].steer(this.birds, size)
                i <- i + 1
            let mutable seconds : float = float (float (JMath.max(0L, elapsed))) * 0.001
            let mutable i : int = 0
            while i < size do
                this.birds.[i].move((box (layers.get(i)) :?> GDGameLayer), seconds)
                i <- i + 1
    
    member this.remove(layer: GDGameLayer) : unit =
        ignore (this.flock.remove(layer))
        ()
    
    member this.clear() : unit =
        this.flock.clear()
        this.stepped.clear()
        this.birds <- (Array.zeroCreate<Bird> (0))


[<AllowNullLiteral>]
type Bird =
    [<DefaultValue(false)>] val mutable x : float
    [<DefaultValue(false)>] val mutable y : float
    [<DefaultValue(false)>] val mutable vx : float
    [<DefaultValue(false)>] val mutable vy : float
    [<DefaultValue(false)>] val mutable ax : float
    [<DefaultValue(false)>] val mutable ay : float
    [<DefaultValue(false)>] val mutable requestX : float
    [<DefaultValue(false)>] val mutable requestY : float
    [<DefaultValue(false)>] val mutable speed : float
    [<DefaultValue(false)>] val mutable acceleration : float
    [<DefaultValue(false)>] val mutable cohesion : float
    [<DefaultValue(false)>] val mutable separation : float
    [<DefaultValue(false)>] val mutable alignment : float
    [<DefaultValue(false)>] val mutable cohesionRadius : float
    [<DefaultValue(false)>] val mutable separationRadius : float
    [<DefaultValue(false)>] val mutable alignmentRadius : float
    [<DefaultValue(false)>] val mutable rotate : bool
    [<DefaultValue(false)>] val mutable configured : bool
    [<DefaultValue(false)>] val mutable changed_jfield : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Bird.jclinitDone then
            Bird.jclinitDone <- true
            Bird.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_Bird()
    member this.jfields_Bird() : unit =
        this.speed <- 360.0
        this.acceleration <- 360.0
        this.cohesion <- 1.0
        this.separation <- 10.0
        this.alignment <- 1.0
        this.cohesionRadius <- 64.0
        this.separationRadius <- 32.0
        this.alignmentRadius <- 48.0
        this.rotate <- true
        ()
    
    member this.point(dx: float, dy: float, weight: float) : unit =
        let mutable length : float = JMath.hypot(dx, dy)
        if length > float (0.0) then
            this.requestX <- this.requestX + ((weight * dx) / length)
            this.requestY <- this.requestY + ((weight * dy) / length)
    
    member this.steer(neighbors: Bird[], size: int) : unit =
        let mutable jflow = 0
        let mutable separateX : float = 0.0
        let mutable separateY : float = 0.0
        let mutable alignX : float = 0.0
        let mutable alignY : float = 0.0
        let mutable gatherX : float = 0.0
        let mutable gatherY : float = 0.0
        let mutable close : float = this.separationRadius * this.separationRadius
        let mutable parallel_ : float = this.alignmentRadius * this.alignmentRadius
        let mutable gather : float = this.cohesionRadius * this.cohesionRadius
        let mutable i : int = 0
        while jflow = 0 && (i < size) do
            let mutable other : Bird = neighbors.[i]
            if (JR.same(other, this)) then
                jflow <- 200001
            if jflow = 0 then
                let mutable dx : float = other.x - this.x
                let mutable dy : float = other.y - this.y
                let mutable distance : float = (dx * dx) + (dy * dy)
                if (distance < close) && (distance > float (0.0)) then
                    separateX <- separateX - (dx / distance)
                    separateY <- separateY - (dy / distance)
                if distance < parallel_ then
                    alignX <- alignX + other.vx
                    alignY <- alignY + other.vy
                if distance < gather then
                    gatherX <- gatherX + dx
                    gatherY <- gatherY + dy
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            this.point(separateX, separateY, this.separation)
            this.point(alignX, alignY, this.alignment)
            this.point(gatherX, gatherY, this.cohesion)
            let mutable desired : float = JMath.hypot(this.requestX, this.requestY)
            let mutable factor : float = (if desired > float (0.0) then this.speed / desired else float (0))
            this.ax <- (this.requestX * factor) - this.vx
            this.ay <- (this.requestY * factor) - this.vy
            let mutable length : float = JMath.hypot(this.ax, this.ay)
            if length > this.acceleration then
                this.ax <- this.ax * (this.acceleration / length)
                this.ay <- this.ay * (this.acceleration / length)
            this.requestX <- 0.0
            this.requestY <- 0.0
    
    member this.move(layer: GDGameLayer, seconds: float) : unit =
        let mutable oldX : float = this.vx
        let mutable oldY : float = this.vy
        this.vx <- this.vx + (this.ax * seconds)
        this.vy <- this.vy + (this.ay * seconds)
        let mutable length : float = JMath.hypot(this.vx, this.vy)
        if length > this.speed then
            this.vx <- this.vx * (this.speed / length)
            this.vy <- this.vy * (this.speed / length)
        this.x <- this.x + (((oldX + this.vx) * seconds) * 0.5)
        this.y <- this.y + (((oldY + this.vy) * seconds) * 0.5)
        let mutable anyType : GDObject = layer.gdObject
        anyType.setX(int (JMath.round(this.x)))
        anyType.setY(int (JMath.round(this.y)))
        if this.rotate && (length > float (0.0)) then
            let mutable heading : int16 = int16 (JMath.floorMod(int (JMath.round(JMath.toDegrees(JMath.atan2(this.vy, this.vx)))), 360))
            if layer.worldImage.Length > 0 then
                anyType.setAngle(heading)
            else
                anyType.setAngle(heading, layer)
        layer.updatePosition()
        ()


