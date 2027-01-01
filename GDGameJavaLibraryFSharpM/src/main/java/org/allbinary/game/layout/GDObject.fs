namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 *)

[<AllowNullLiteral>]
type GDObject =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable noDecimalTrigTable : NoDecimalTrigTable
    [<DefaultValue(false)>] val mutable initialVariables : GDInitialVariables
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] val mutable behaviorArray : GDBehavior[]
    [<DefaultValue(false)>] val mutable isBehaviorEnabledArray : bool[]
    [<DefaultValue(false)>] val mutable hasBehaviorArray : bool[]
    [<DefaultValue(false)>] val mutable offsetBehavior : BaseOffsetBehavior
    [<DefaultValue(false)>] val mutable xP : int
    [<DefaultValue(false)>] val mutable yP : int
    [<DefaultValue(false)>] val mutable zOrder : int
    [<DefaultValue(false)>] val mutable placementDepthBase : int
    [<DefaultValue(false)>] val mutable gdLayerName : string
    [<DefaultValue(false)>] val mutable sharedFrame : GDWorldImage[]
    [<DefaultValue(false)>] val mutable rotationP : float32
    [<DefaultValue(false)>] val mutable rotationZP : float32
    [<DefaultValue(false)>] val mutable angleP : int16
    [<DefaultValue(false)>] val mutable movement_angle : int
    [<DefaultValue(false)>] val mutable scaleX : float32
    [<DefaultValue(false)>] val mutable scaleY : float32
    [<DefaultValue(false)>] val mutable initScaleX : float32
    [<DefaultValue(false)>] val mutable initScaleY : float32
    [<DefaultValue(false)>] val mutable customScale : float32
    [<DefaultValue(false)>] val mutable maskAnchorX : float
    [<DefaultValue(false)>] val mutable maskAnchorY : float
    [<DefaultValue(false)>] val mutable animation : int
    [<DefaultValue(false)>] val mutable video : GDVideoTimeline
    [<DefaultValue(false)>] val mutable turrets : GDTurret[]
    [<DefaultValue(false)>] val mutable timeScale : float32
    [<DefaultValue(false)>] val mutable animationMixingDuration : float32
    [<DefaultValue(false)>] val mutable opacity : float32
    [<DefaultValue(false)>] val mutable basicColor : BasicColor
    [<DefaultValue(false)>] val mutable widthAtInitialScale : int
    [<DefaultValue(false)>] val mutable heightAtInitialScale : int
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable halfWidth : int
    [<DefaultValue(false)>] val mutable halfHeight : int
    [<DefaultValue(false)>] val mutable updateSinceSetAngle : bool
    [<DefaultValue(false)>] val mutable forceAngle : int
    [<DefaultValue(false)>] val mutable remainderX : float
    [<DefaultValue(false)>] val mutable remainderY : float
    [<DefaultValue(false)>] val mutable centeredParts : float[][]
    [<DefaultValue(false)>] val mutable animationParts : float[][][]
    [<DefaultValue(false)>] val mutable orbitSurface : bool
    [<DefaultValue(false)>] val mutable boxOriginX : float
    [<DefaultValue(false)>] val mutable boxOriginY : float
    [<DefaultValue(false)>] val mutable centerAtOrigin : bool
    [<DefaultValue(false)>] val mutable offsetX : float32
    [<DefaultValue(false)>] val mutable offsetY : float32
    [<DefaultValue(false)>] static val mutable private jcell_NO_SHARED_FRAME : GDWorldImage[]
    static member NO_SHARED_FRAME with get() : GDWorldImage[] = (GDObject.jclinit(); GDObject.jcell_NO_SHARED_FRAME) and set (jvalue: GDWorldImage[]) = (GDObject.jclinit(); GDObject.jcell_NO_SHARED_FRAME <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_TURRETS : GDTurret[]
    static member NO_TURRETS with get() : GDTurret[] = (GDObject.jclinit(); GDObject.jcell_NO_TURRETS) and set (jvalue: GDTurret[]) = (GDObject.jclinit(); GDObject.jcell_NO_TURRETS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_PARTS : float[][]
    static member NO_PARTS with get() : float[][] = (GDObject.jclinit(); GDObject.jcell_NO_PARTS) and set (jvalue: float[][]) = (GDObject.jclinit(); GDObject.jcell_NO_PARTS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_ANIMATION_PARTS : float[][][]
    static member NO_ANIMATION_PARTS with get() : float[][][] = (GDObject.jclinit(); GDObject.jcell_NO_ANIMATION_PARTS) and set (jvalue: float[][][]) = (GDObject.jclinit(); GDObject.jcell_NO_ANIMATION_PARTS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDObject.jclinitDone then GDObject.jclinitRun()
    static member private jclinitRun() : unit =
        GDObject.jclinitDone <- true
        try GDObject.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDObject.jcell_NO_SHARED_FRAME <- (Array.zeroCreate<GDWorldImage> (0))
        GDObject.jcell_NO_TURRETS <- (Array.zeroCreate<GDTurret> (0))
        GDObject.jcell_NO_PARTS <- (Array.zeroCreate<float[]> (0))
        GDObject.jcell_NO_ANIMATION_PARTS <- (Array.zeroCreate<float[][]> (0))
        ()
    member this.jfields_GDObject() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.noDecimalTrigTable <- NoDecimalTrigTable.getInstance()
        this.initialVariables <- GDInitialVariables.getInstance()
        this.behaviorArray <- (Array.zeroCreate<GDBehavior> (GDBehaviorUtil.getInstance_jstatic().MAX))
        this.isBehaviorEnabledArray <- (Array.zeroCreate<bool> (10))
        this.hasBehaviorArray <- (Array.zeroCreate<bool> (10))
        this.gdLayerName <- ""
        this.sharedFrame <- GDObject.NO_SHARED_FRAME
        this.scaleX <- 1.0f
        this.scaleY <- 1.0f
        this.initScaleX <- 1.0f
        this.initScaleY <- 1.0f
        this.customScale <- 1.0f
        this.video <- GDVideoTimeline.EMPTY
        this.turrets <- GDObject.NO_TURRETS
        this.timeScale <- 1.0f
        this.opacity <- 255.0f
        this.basicColor <- BasicColorFactory.getInstance().NULL_COLOR
        this.forceAngle <- 0
        this.centeredParts <- GDObject.NO_PARTS
        this.animationParts <- GDObject.NO_ANIMATION_PARTS
        this.offsetX <- GDConfig.getInstance().getInverseScale()
        this.offsetY <- 1.00f
        ()
    
    abstract configureTurret : name: string * minimum: float * maximum: float * speedMax: float * acceleration: float * deceleration: float * rotate: bool -> unit
    default this.configureTurret(name: string, minimum: float, maximum: float, speedMax: float, acceleration: float, deceleration: float, rotate: bool) : unit =
        let mutable configured : GDTurret[] = (Array.zeroCreate<GDTurret> (this.turrets.Length + 1))
        JSystem.arraycopy(this.turrets, 0, configured, 0, this.turrets.Length)
        configured.[this.turrets.Length] <- (new GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate))
        this.turrets <- configured
    
    abstract turret : name: string -> GDTurret
    default this.turret(name: string) : GDTurret =
        let mutable jflow = 0
        let mutable jret : GDTurret = Unchecked.defaultof<GDTurret>
        let jarr1 = this.turrets
        let mutable ji1 = 0
        while jflow = 0 && (ji1 < jarr1.Length) do
            let mutable turret : GDTurret = jarr1.[ji1]
            ji1 <- ji1 + 1
            if JString.equals(turret.name, name) then
                jret <- turret
                jflow <- 1
            if jflow = 200001 then jflow <- 0
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            raise ((new JIllegalArgumentException((JR.nn("Unknown turret ") + JR.nn(name)))))
        jret
    
    abstract configureClip : frames: int * strip: int * rate: float * loop: bool * volume: float -> unit
    default this.configureClip(frames: int, strip: int, rate: float, loop: bool, volume: float) : unit =
        this.video <- (new GDVideoTimeline(frames, strip, rate, loop, volume))
    
    new (width: int, height: int, name: string, type_: string) as this =
        GDObject.jclinit()
        {  }
        then
            this.jfields_GDObject()
            this.jctor1(width, height, name, type_)
    member this.jctor1(width: int, height: int, name: string, type_: string) : unit =
        this.name <- name
        this.type_ <- type_
        this.updateSize(width, height)
        let mutable features : Features = Features.getInstance()
        let mutable openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D) then
            this.offsetBehavior <- BaseOffsetBehavior.getInstance()
        else
            this.offsetBehavior <- OffsetBehavior.getInstance()
        ()
    
    abstract set : unknown: string * x: float * y: float * zOrder: int -> unit
    default this.set(unknown: string, x: float, y: float, zOrder: int) : unit =
        this.set(unknown, JR.d2i(float (x)), JR.d2i(float (y)), zOrder)
        ()
    
    abstract set : unknown: string * x: int * y: int * zOrder: int -> unit
    default this.set(unknown: string, x: int, y: int, zOrder: int) : unit =
        this.xP <- x
        this.yP <- y
        this.remainderX <- 0.0
        this.remainderY <- 0.0
        this.zOrder <- zOrder
        this.placementDepthBase <- 0
    
    abstract updateScale : scaleX: float32 * scaleY: float32 -> unit
    default this.updateScale(scaleX: float32, scaleY: float32) : unit =
        this.initScaleX <- scaleX
        this.initScaleY <- scaleY
        this.updateSize(JR.d2i(float ((float32 (float32 (this.width_jfield)) * scaleX))), JR.d2i(float ((float32 (float32 (this.height_jfield)) * scaleY))))
        ()
    
    abstract updateSize : width: int * height: int -> unit
    default this.updateSize(width: int, height: int) : unit =
        this.width_jfield <- width
        this.height_jfield <- height
        this.halfWidth <- width / 2
        this.halfHeight <- height / 2
    
    abstract hasEffect : name: string -> bool
    default this.hasEffect(name: string) : bool =
        false
    
    abstract usesMultipleDirections : unit -> bool
    default this.usesMultipleDirections() : bool =
        false
    
    abstract Direction : unit -> int
    default this.Direction() : int =
        this.directionOrAngle()
    
    abstract Animation : unit -> int
    default this.Animation() : int =
        this.animation
    
    abstract directionOrAngle : unit -> int
    default this.directionOrAngle() : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable angle : int = int (this.Angle())
        if this.usesMultipleDirections() then
            let mutable normalized : int = ((angle % 360) + 360) % 360
            jret <- ((normalized + 22) / 45) % 8
            jflow <- 1
        if jflow = 0 then
            jret <- angle
            jflow <- 1
        jret
    
    abstract ForceAngle : unit -> int
    default this.ForceAngle() : int =
        this.forceAngle
    
    abstract animationFrameCount : unit -> int
    default this.animationFrameCount() : int =
        0
    
    abstract setAnimationByIndex : index: int -> bool
    default this.setAnimationByIndex(index: int) : bool =
        this.setAnimation(this.getAnimationFromIndex(index))
    
    abstract getAnimationFromIndex : index: int -> string
    default this.getAnimationFromIndex(index: int) : string =
        StringUtil.getInstance().EMPTY_STRING
    
    abstract getAnimation : animationName: string -> string
    default this.getAnimation(animationName: string) : string =
        raise ((new JRuntimeException()))
    
    abstract setAnimation : animationName: string -> bool
    default this.setAnimation(animationName: string) : bool =
        false
    
    abstract Width : graphicsCanBeNull: Graphics -> int
    default this.Width(graphicsCanBeNull: Graphics) : int =
        this.width_jfield
    
    abstract Height : graphicsCanBeNull: Graphics -> int
    default this.Height(graphicsCanBeNull: Graphics) : int =
        this.height_jfield
    
    abstract addX : change: float -> unit
    default this.addX(change: float) : unit =
        this.remainderX <- this.remainderX + change
        let mutable delta : int = int (JMath.round(this.remainderX))
        this.remainderX <- this.remainderX - float (delta)
        this.xP <- this.xP + delta
    
    abstract setX : x: float -> unit
    default this.setX(x: float) : unit =
        this.setX(JR.d2i(float (x)))
        ()
    
    abstract setX : x: int -> unit
    default this.setX(x: int) : unit =
        this.xP <- x
    
    abstract addY : change: float -> unit
    default this.addY(change: float) : unit =
        this.remainderY <- this.remainderY + change
        let mutable delta : int = int (JMath.round(this.remainderY))
        this.remainderY <- this.remainderY - float (delta)
        this.yP <- this.yP + delta
    
    abstract setY : y: float -> unit
    default this.setY(y: float) : unit =
        this.setY(JR.d2i(float (y)))
        ()
    
    abstract setY : y: int -> unit
    default this.setY(y: int) : unit =
        this.yP <- y
    
    abstract X : unit -> int
    default this.X() : int =
        this.xP
    
    abstract Y : unit -> int
    default this.Y() : int =
        this.yP
    
    abstract AngleToObject : other: GDObject -> int
    default this.AngleToObject(other: GDObject) : int =
        this.AngleToPosition(other.CenterX(), other.CenterY())
    
    abstract AngleToPosition : x: int * y: int -> int
    default this.AngleToPosition(x: int, y: int) : int =
        int (JMath.round(JMath.toDegrees(JMath.atan2(float (y - this.CenterY()), float (x - this.CenterX())))))
    
    abstract BoundingBoxLeft : unit -> int
    default this.BoundingBoxLeft() : int =
        this.X()
    
    abstract BoundingBoxBottom : unit -> int
    default this.BoundingBoxBottom() : int =
        this.Y2()
    
    abstract BoundingBoxTop : unit -> int
    default this.BoundingBoxTop() : int =
        this.Y()
    
    abstract XFromAngleAndDistance : degrees: float * distance: float -> float
    default this.XFromAngleAndDistance(degrees: float, distance: float) : float =
        float (float (this.CenterX())) + (distance * JMath.cos(JMath.toRadians(degrees)))
    
    abstract YFromAngleAndDistance : degrees: float * distance: float -> float
    default this.YFromAngleAndDistance(degrees: float, distance: float) : float =
        float (float (this.CenterY())) + (distance * JMath.sin(JMath.toRadians(degrees)))
    
    abstract BoundingBoxCenterX : unit -> int
    default this.BoundingBoxCenterX() : int =
        this.CenterX()
    
    abstract BoundingBoxCenterY : unit -> int
    default this.BoundingBoxCenterY() : int =
        this.CenterY()
    
    abstract BoundingBoxRight : unit -> int
    default this.BoundingBoxRight() : int =
        this.X2()
    
    abstract ScaleX : unit -> float32
    default this.ScaleX() : float32 =
        this.scaleX
    
    abstract ScaleY : unit -> float32
    default this.ScaleY() : float32 =
        this.scaleY
    
    abstract collisionParts : unit -> float[][]
    default this.collisionParts() : float[][] =
        (if (this.animation >= 0) && (this.animation < this.animationParts.Length) then this.animationParts.[this.animation] else this.centeredParts)
    
    abstract intersectsCenteredParts : box_: GDObject -> bool
    default this.intersectsCenteredParts(box_: GDObject) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if (this.scaleX = float32 (0.0f)) || (this.scaleY = float32 (0.0f)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable cx : float = (((float (float (box_.X())) + (float (float (box_.width_jfield)) * 0.5)) - (box_.boxOriginX * float (float (JMath.abs(box_.scaleX))))) - float (float (this.X()))) / float (float (this.scaleX))
            let mutable cy : float = (((float (float (box_.Y())) + (float (float (box_.height_jfield)) * 0.5)) - (box_.boxOriginY * float (float (JMath.abs(box_.scaleY))))) - float (float (this.Y()))) / float (float (this.scaleY))
            let mutable halfWidth : float = JMath.abs(((float (float (box_.width_jfield)) * 0.5) / float (float (this.scaleX))))
            let mutable halfHeight : float = JMath.abs(((float (float (box_.height_jfield)) * 0.5) / float (float (this.scaleY))))
            let jarr2 = this.collisionParts()
            let mutable ji2 = 0
            while jflow = 0 && (ji2 < jarr2.Length) do
                let mutable vertices : float[] = jarr2.[ji2]
                ji2 <- ji2 + 1
                let mutable separated : bool = false
                let mutable edge : int = -4
                while jflow = 0 && (edge < vertices.Length) do
                    let mutable next : int = (if (edge + 2) = vertices.Length then 0 else edge + 2)
                    let mutable nx : float = (if edge < 0 then ((if edge = (-4) then 1 else 0)) else vertices.[next + 1] - vertices.[edge + 1])
                    let mutable ny : float = (if edge < 0 then ((if edge = (-2) then 1 else 0)) else vertices.[edge] - vertices.[next])
                    if (nx = float (0.0)) && (ny = float (0.0)) then
                        jflow <- 200003
                    if jflow = 0 then
                        let mutable radius : float = (halfWidth * JMath.abs(nx)) + (halfHeight * JMath.abs(ny))
                        let mutable min_ : float = Double.POSITIVE_INFINITY
                        let mutable max_ : float = Double.NEGATIVE_INFINITY
                        let mutable point : int = 0
                        while point < vertices.Length do
                            let mutable distance : float = ((vertices.[point] - cx) * nx) + ((vertices.[point + 1] - cy) * ny)
                            min_ <- JMath.min(min_, distance)
                            max_ <- JMath.max(max_, distance)
                            point <- point + 2
                        if (min_ > radius) || (max_ < (-(radius))) then
                            separated <- true
                            jflow <- 100003
                    if jflow = 200003 then jflow <- 0
                    if jflow = 0 then edge <- edge + 2
                if jflow = 100003 then jflow <- 0
                if jflow = 0 then
                    if not (separated) then
                        jret <- true
                        jflow <- 1
                if jflow = 200002 then jflow <- 0
            if jflow = 100002 then jflow <- 0
            if jflow = 0 then
                jret <- false
                jflow <- 1
        jret
    
    abstract rotateAboutOrigin : originX: float * originY: float -> unit
    default this.rotateAboutOrigin(originX: float, originY: float) : unit =
        this.centerAtOrigin <- true
        let mutable radians : float = JMath.toRadians(float (this.Angle()))
        let mutable cosine : float = JMath.cos(radians)
        let mutable sine : float = JMath.sin(radians)
        let mutable x : float = (float (float (this.width_jfield)) * 0.5) - originX
        let mutable y : float = (float (float (this.height_jfield)) * 0.5) - originY
        this.boxOriginX <- (float (float (this.width_jfield)) * 0.5) - ((x * cosine) - (y * sine))
        this.boxOriginY <- (float (float (this.height_jfield)) * 0.5) - ((x * sine) + (y * cosine))
    
    abstract CenterX : unit -> int
    default this.CenterX() : int =
        (if this.centerAtOrigin then this.X() else (this.X() + (this.width_jfield / 2)) - JR.d2i(float ((float (float (this.width_jfield)) * this.maskAnchorX))))
    
    abstract CenterY : unit -> int
    default this.CenterY() : int =
        (if this.centerAtOrigin then this.Y() else (this.Y() + (this.height_jfield / 2)) - JR.d2i(float ((float (float (this.height_jfield)) * this.maskAnchorY))))
    
    abstract X2 : unit -> int
    default this.X2() : int =
        this.xP + this.width_jfield
    
    abstract Y2 : unit -> int
    default this.Y2() : int =
        this.yP + this.height_jfield
    
    abstract PointX : point: GPoint -> int
    default this.PointX(point: GPoint) : int =
        let mutable adjustedAngle : int = int (this.angleP)
        while adjustedAngle > 359 do
            adjustedAngle <- adjustedAngle - 360
        while adjustedAngle < 0 do
            adjustedAngle <- adjustedAngle + 360
        let mutable x : int = JR.idiv(int ((this.noDecimalTrigTable.cos(adjustedAngle) * int64 (int64 (((point.getX() - this.halfWidth) - (this.halfWidth / 2)))))), this.noDecimalTrigTable.SCALE)
        int (((float32 (float32 (this.xP)) + (float32 (float32 (x)) * this.offsetX)) + float32 (this.offsetBehavior.PointX(this.halfWidth))))
    
    abstract PointY : point: GPoint -> int
    default this.PointY(point: GPoint) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable adjustedAngle : int = int (this.angleP)
        while adjustedAngle > 359 do
            adjustedAngle <- adjustedAngle - 360
        while adjustedAngle < 0 do
            adjustedAngle <- adjustedAngle + 360
        if point.getX() > this.halfWidth then
            let mutable y : int = JR.idiv(int ((this.noDecimalTrigTable.sin(adjustedAngle) * int64 (int64 ((point.getY() - (this.halfHeight / 2)))))), this.noDecimalTrigTable.SCALE)
            jret <- int (((float32 (float32 (this.yP)) + (float32 (float32 (y)) * this.offsetY)) + float32 (this.offsetBehavior.PointY(this.halfHeight))))
            jflow <- 1
        else
            let mutable y : int = JR.idiv(int ((this.noDecimalTrigTable.sin(adjustedAngle) * int64 (int64 (-((point.getY() - (this.halfHeight / 2))))))), this.noDecimalTrigTable.SCALE)
            jret <- int (((float32 (float32 (this.yP)) + (float32 (float32 (y)) * this.offsetY)) + float32 (this.offsetBehavior.PointY(this.halfHeight))))
            jflow <- 1
        jret
    
    abstract setAngle : angle: int16 -> unit
    default this.setAngle(angle: int16) : unit =
        this.angleP <- angle
    
    abstract setAngle : angle: int16 * gameLayer: GDGameLayer -> unit
    default this.setAngle(angle: int16, gameLayer: GDGameLayer) : unit =
        this.updateSinceSetAngle <- false
        let mutable adjustedAngle : int16 = angle
        while int (int (adjustedAngle)) > 359 do
            adjustedAngle <- int16 (int (adjustedAngle) - 360)
        while int (int (adjustedAngle)) < 0 do
            adjustedAngle <- int16 (int (adjustedAngle) + 360)
        let mutable change : int16 = int16 ((int (adjustedAngle) - int (this.angleP)))
        this.angleP <- adjustedAngle
        gameLayer.setRotation(change)
        ()
    
    abstract Angle : gameLayer: GDGameLayer -> int16
    default this.Angle(gameLayer: GDGameLayer) : int16 =
        this.angleP
    
    abstract Angle : unit -> int16
    default this.Angle() : int16 =
        this.angleP
    
    abstract Variable : value: int -> int
    default this.Variable(value: int) : int =
        value
    
    abstract Variable : value: float32 -> float32
    default this.Variable(value: float32) : float32 =
        value
    
    abstract VariableChildCount : array_: int[] -> int
    default this.VariableChildCount(array_: int[]) : int =
        array_.Length
    
    abstract VariableChildCount : array_: string[] -> int
    default this.VariableChildCount(array_: string[]) : int =
        array_.Length
    
    abstract ObjectName : unit -> string
    default this.ObjectName() : string =
        this.name
    
    abstract reset : unit -> unit
    default this.reset() : unit =
        ()
    
    abstract getBehavior : index: int -> GDBehavior
    default this.getBehavior(index: int) : GDBehavior =
        (box (this.behaviorArray.[index]) :?> GDBehavior)
    
    abstract toShortString : unit -> string
    default this.toShortString() : string =
        let mutable commonSeps : CommonSeps = CommonSeps.getInstance()
        let mutable gdObjectStrings : GDObjectStrings = GDObjectStrings.getInstance()
        let mutable positionStrings : PositionStrings = PositionStrings.getInstance()
        let mutable commonLabels : CommonLabels = CommonLabels.getInstance()
        let mutable stringBuilder : StringMaker = (new StringMaker())
        stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonLabels.WIDTH_LABEL).appendint(this.width_jfield).append(commonLabels.HEIGHT_LABEL).appendint(this.height_jfield).ToString()
    
    override this.ToString() : string =
        let mutable commonSeps : CommonSeps = CommonSeps.getInstance()
        let mutable graphicsStrings : GraphicsStrings = GraphicsStrings.getInstance()
        let mutable positionStrings : PositionStrings = PositionStrings.getInstance()
        let mutable commonLabels : CommonLabels = CommonLabels.getInstance()
        let mutable gdObjectStrings : GDObjectStrings = GDObjectStrings.getInstance()
        let mutable stringBuilder : StringMaker = (new StringMaker())
        stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).appendint(JR.hashCode(this)).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.width_jfield).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.height_jfield).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(int (int (this.angleP))).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity).ToString()


