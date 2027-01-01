namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDTurret =
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable minimum : float
    [<DefaultValue(false)>] val mutable maximum : float
    [<DefaultValue(false)>] val mutable speedMax : float
    [<DefaultValue(false)>] val mutable acceleration : float
    [<DefaultValue(false)>] val mutable deceleration : float
    [<DefaultValue(false)>] val mutable rotate : bool
    [<DefaultValue(false)>] val mutable origin : float
    [<DefaultValue(false)>] val mutable angle_jfield : float
    [<DefaultValue(false)>] val mutable speed : float
    [<DefaultValue(false)>] val mutable clockwise : bool
    [<DefaultValue(false)>] val mutable counterClockwise : bool
    [<DefaultValue(false)>] val mutable moved_jfield : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTurret.jclinitDone then
            GDTurret.jclinitDone <- true
            GDTurret.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (name: string, minimum: float, maximum: float, speedMax: float, acceleration: float, deceleration: float, rotate: bool) as this =
        {  }
        then
            this.jctor1(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
    member this.jctor1(name: string, minimum: float, maximum: float, speedMax: float, acceleration: float, deceleration: float, rotate: bool) : unit =
        this.name <- name
        this.minimum <- minimum
        this.maximum <- maximum
        this.speedMax <- speedMax
        this.acceleration <- acceleration
        this.deceleration <- deceleration
        this.rotate <- rotate
        this.angle_jfield <- this.limit(((minimum + maximum) / float (2.0)))
        this.origin <- ((minimum + maximum) / float (2.0)) - float (180.0)
        ()
    
    static member degrees(value: float) : float =
        value - (float (360.0) * JMath.floor((value / float (360.0))))
    
    member this.limit(value: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if this.minimum = this.maximum then
            jret <- GDTurret.degrees(value)
            jflow <- 1
        if jflow = 0 then
            if this.minimum < this.maximum then
                jret <- JMath.max(this.minimum, JMath.min(this.maximum, value))
                jflow <- 1
            if jflow = 0 then
                jret <- value
                jflow <- 1
        jret
    
    member this.target(anyType: GDObject, x: float, y: float) : float =
        let mutable direction : float = JMath.toDegrees(JMath.atan2((y - float (float (anyType.Y()))), (x - float (float (anyType.X())))))
        this.origin + float (GDTurret.degrees((direction - this.origin)))
    
    member this.angle() : float =
        this.angle_jfield
    
    member this.moving() : bool =
        this.moved_jfield
    
    member this.moveClockwise() : unit =
        this.clockwise <- true
    
    member this.moveCounterClockwise() : unit =
        this.counterClockwise <- true
    
    member this.moveToward(anyType: GDObject, x: float, y: float, margin: float) : unit =
        let mutable target : float = this.target(anyType, x, y)
        if this.minimum < this.maximum then
            if this.angle_jfield > (target + margin) then
                this.moveCounterClockwise()
            if this.angle_jfield < (target - margin) then
                this.moveClockwise()
        elif this.minimum = this.maximum then
            if float (GDTurret.degrees(((float (180.0) + target) - this.angle_jfield))) < (float (180.0) - margin) then
                this.moveCounterClockwise()
            if float (GDTurret.degrees(((float (180.0) + this.angle_jfield) - target))) < (float (180.0) - margin) then
                this.moveClockwise()
    
    member this.aimToward(layer: GDGameLayer, x: float, y: float) : unit =
        this.aim(layer, this.target(layer.gdObject, x, y))
        ()
    
    member this.aim(layer: GDGameLayer, value: float) : unit =
        this.angle_jfield <- this.limit(value)
        if this.rotate then
            layer.gdObject.setAngle(int16 (JR.d2i(float (this.angle_jfield))), layer)
    
    member this.step(layer: GDGameLayer, elapsedMillis: int64) : unit =
        let mutable seconds : float = float (float (elapsedMillis)) / 1000.0
        if this.clockwise = this.counterClockwise then
            if this.speed > float (0.0) then
                this.speed <- JMath.max(0.0, (this.speed - (this.deceleration * seconds)))
            elif this.speed < float (0.0) then
                this.speed <- JMath.min(0.0, (this.speed + (this.deceleration * seconds)))
        else
            this.speed <- this.speed + (((if this.clockwise then this.acceleration else -(this.acceleration))) * seconds)
            this.speed <- JMath.max(-(this.speedMax), JMath.min(this.speedMax, this.speed))
        this.aim(layer, (this.angle_jfield + (this.speed * seconds)))
        this.moved_jfield <- this.speed <> float (0.0)
        this.clockwise <- false
        this.counterClockwise <- false


