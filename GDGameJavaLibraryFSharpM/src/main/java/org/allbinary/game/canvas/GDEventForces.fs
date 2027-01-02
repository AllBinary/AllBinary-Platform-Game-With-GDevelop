namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDEventForces =
    [<DefaultValue(false)>] val mutable motions : WeakHashMap
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDEventForces.jclinitDone then
            GDEventForces.jclinitDone <- true
            GDEventForces.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDEventForces()
    member this.jfields_GDEventForces() : unit =
        this.motions <- (new WeakHashMap())
        ()
    
    member this.setVelocity(layer: GDGameLayer, x: float, y: float) : unit =
        let mutable motion : GDEventForces_Motion = (new GDEventForces_Motion())
        motion.vx <- x
        motion.vy <- y
        ignore (this.motions.put(layer.gdObject, motion))
        ()
    
    member this.add(layer: GDGameLayer, degrees: float, speed: float) : unit =
        if not (this.motions.containsKey(layer.gdObject)) then
            ignore (this.motions.put(layer.gdObject, (new GDEventForces_Motion())))
        let mutable motion : GDEventForces_Motion = (box (this.motions.get(layer.gdObject)) :?> GDEventForces_Motion)
        motion.vx <- motion.vx + (JMath.cos(JMath.toRadians(degrees)) * speed)
        motion.vy <- motion.vy + (JMath.sin(JMath.toRadians(degrees)) * speed)
    
    member this.speed(layer: GDGameLayer) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if not (this.motions.containsKey(layer.gdObject)) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            let mutable motion : GDEventForces_Motion = (box (this.motions.get(layer.gdObject)) :?> GDEventForces_Motion)
            jret <- JMath.hypot(motion.vx, motion.vy)
            jflow <- 1
        jret
    
    member this.angle(layer: GDGameLayer) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if not (this.motions.containsKey(layer.gdObject)) then
            jret <- float (layer.gdObject.ForceAngle())
            jflow <- 1
        if jflow = 0 then
            let mutable motion : GDEventForces_Motion = (box (this.motions.get(layer.gdObject)) :?> GDEventForces_Motion)
            jret <- ((360.0) + JMath.toDegrees(JMath.atan2(motion.vy, motion.vx))) % (360.0)
            jflow <- 1
        jret
    
    member this.reflectNormal(layer: GDGameLayer, nx: float, ny: float) : unit =
        let mutable jflow = 0
        if not (this.motions.containsKey(layer.gdObject)) then
            jflow <- 1
        if jflow = 0 then
            let mutable motion : GDEventForces_Motion = (box (this.motions.get(layer.gdObject)) :?> GDEventForces_Motion)
            let mutable dot : float = (motion.vx * nx) + (motion.vy * ny)
            if dot >= (0.0) then
                jflow <- 1
            if jflow = 0 then
                motion.vx <- motion.vx - (((2.0) * dot) * nx)
                motion.vy <- motion.vy - (((2.0) * dot) * ny)
                motion.xFraction <- 0.0
                motion.yFraction <- 0.0
    
    member this.reflect(layer: GDGameLayer, horizontal: bool, sign: int) : unit =
        let mutable jflow = 0
        if not (this.motions.containsKey(layer.gdObject)) then
            jflow <- 1
        if jflow = 0 then
            let mutable motion : GDEventForces_Motion = (box (this.motions.get(layer.gdObject)) :?> GDEventForces_Motion)
            if horizontal then
                motion.vx <- (float (sign)) * JMath.abs(motion.vx)
                motion.xFraction <- 0.0
            else
                motion.vy <- (float (sign)) * JMath.abs(motion.vy)
                motion.yFraction <- 0.0
    
    member this.stop(layer: GDGameLayer) : unit =
        ignore (this.motions.remove(layer.gdObject))
        layer.StopForce()
        ()
    
    member this.impulse(layer: GDGameLayer, degrees: float, speed: float, elapsed: int64) : unit =
        let mutable jflow = 0
        if (elapsed <= (0L)) || layer.isDestroyed() then
            jflow <- 1
        if jflow = 0 then
            if not (this.motions.containsKey(layer.gdObject)) then
                ignore (this.motions.put(layer.gdObject, (new GDEventForces_Motion())))
            let mutable motion : GDEventForces_Motion = (box (this.motions.get(layer.gdObject)) :?> GDEventForces_Motion)
            let mutable distance : float = (speed * (float (elapsed))) / 1000.0
            this.advance(layer, motion, (JMath.cos(JMath.toRadians(degrees)) * distance), (JMath.sin(JMath.toRadians(degrees)) * distance), elapsed)
        ()
    
    member this.component_(layer: GDGameLayer, horizontal: bool, frame: int64) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable motion : GDEventForces_Motion = (box (this.motions.get(layer.gdObject)) :?> GDEventForces_Motion)
        if (JR.same(motion, null)) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            let mutable base_ : float = (if horizontal then motion.vx else motion.vy)
            if motion.impulseFrame <> frame then
                jret <- base_
                jflow <- 1
            if jflow = 0 then
                jret <- base_ + ((if horizontal then motion.frameX else motion.frameY))
                jflow <- 1
        jret
    
    member this.impulseXY(layer: GDGameLayer, vx: float, vy: float, elapsed: int64) : unit =
        this.moveBy(layer, ((vx * (float (elapsed))) / 1000.0), ((vy * (float (elapsed))) / 1000.0), elapsed)
        ()
    
    member this.impulseXY(layer: GDGameLayer, vx: float, vy: float, elapsed: int64, frame: int64) : unit =
        this.impulseXY(layer, vx, vy, elapsed)
        let mutable motion : GDEventForces_Motion = (box (this.motions.get(layer.gdObject)) :?> GDEventForces_Motion)
        if motion.impulseFrame <> frame then
            motion.frameX <- 0.0
            motion.frameY <- 0.0
            motion.impulseFrame <- frame
        motion.frameX <- motion.frameX + vx
        motion.frameY <- motion.frameY + vy
    
    member this.moveBy(layer: GDGameLayer, dx: float, dy: float, elapsed: int64) : unit =
        if not (this.motions.containsKey(layer.gdObject)) then
            ignore (this.motions.put(layer.gdObject, (new GDEventForces_Motion())))
        this.advance(layer, (box (this.motions.get(layer.gdObject)) :?> GDEventForces_Motion), dx, dy, elapsed)
        ()
    
    member this.rotate(layer: GDGameLayer, degrees: float) : unit =
        if not (this.motions.containsKey(layer.gdObject)) then
            ignore (this.motions.put(layer.gdObject, (new GDEventForces_Motion())))
        let mutable motion : GDEventForces_Motion = (box (this.motions.get(layer.gdObject)) :?> GDEventForces_Motion)
        motion.angleFraction <- motion.angleFraction + degrees
        let mutable turn : int = int (JMath.round(motion.angleFraction))
        motion.angleFraction <- motion.angleFraction - float (turn)
        if turn <> 0 then
            layer.gdObject.setAngle(int16 (((int (layer.gdObject.Angle())) + turn)), layer)
    
    member this.advance(layer: GDGameLayer, motion: GDEventForces_Motion, x: float, y: float, elapsed: int64) : unit =
        motion.xFraction <- motion.xFraction + x
        motion.yFraction <- motion.yFraction + y
        let mutable dx : int = int (JMath.round(motion.xFraction))
        let mutable dy : int = int (JMath.round(motion.yFraction))
        motion.xFraction <- motion.xFraction - float (dx)
        motion.yFraction <- motion.yFraction - float (dy)
        layer.setPosition((layer.getXP() + dx), (layer.getYP() + dy), layer.getZP())
        layer.updateGDObject(elapsed)
        ()
    
    member this.step(layers: BasicArrayList, elapsed: int64) : unit =
        let mutable jflow = 0
        if elapsed <= (0L) then
            jflow <- 1
        if jflow = 0 then
            let mutable i : int = 0
            while jflow = 0 && (i < layers.size()) do
                let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
                if (not (this.motions.containsKey(layer.gdObject))) || layer.isDestroyed() then
                    jflow <- 200001
                if jflow = 0 then
                    let mutable motion : GDEventForces_Motion = (box (this.motions.get(layer.gdObject)) :?> GDEventForces_Motion)
                    this.advance(layer, motion, ((motion.vx * (float (elapsed))) / 1000.0), ((motion.vy * (float (elapsed))) / 1000.0), elapsed)
                if jflow = 200001 then jflow <- 0
                if jflow = 0 then i <- i + 1
            if jflow = 100001 then jflow <- 0
    
    member this.reset() : unit =
        this.motions.clear()
        ()


[<AllowNullLiteral>]
type GDEventForces_Motion =
    [<DefaultValue(false)>] val mutable vx : float
    [<DefaultValue(false)>] val mutable vy : float
    [<DefaultValue(false)>] val mutable xFraction : float
    [<DefaultValue(false)>] val mutable yFraction : float
    [<DefaultValue(false)>] val mutable angleFraction : float
    [<DefaultValue(false)>] val mutable impulseFrame : int64
    [<DefaultValue(false)>] val mutable frameX : float
    [<DefaultValue(false)>] val mutable frameY : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDEventForces_Motion.jclinitDone then
            GDEventForces_Motion.jclinitDone <- true
            GDEventForces_Motion.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDEventForces_Motion()
    member this.jfields_GDEventForces_Motion() : unit =
        this.impulseFrame <- int64 (-1)
        ()


