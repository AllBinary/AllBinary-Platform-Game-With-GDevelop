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
    [<DefaultValue(false)>] val mutable rotationP : float32
    [<DefaultValue(false)>] val mutable rotationZP : float32
    [<DefaultValue(false)>] val mutable angleP : int16
    [<DefaultValue(false)>] val mutable movement_angle : int
    [<DefaultValue(false)>] val mutable scaleX : float32
    [<DefaultValue(false)>] val mutable scaleY : float32
    [<DefaultValue(false)>] val mutable initScaleX : float32
    [<DefaultValue(false)>] val mutable initScaleY : float32
    [<DefaultValue(false)>] val mutable customScale : float32
    [<DefaultValue(false)>] val mutable animation : int
    [<DefaultValue(false)>] val mutable timeScale : float32
    [<DefaultValue(false)>] val mutable opacity : float32
    [<DefaultValue(false)>] val mutable basicColor : BasicColor
    [<DefaultValue(false)>] val mutable widthAtInitialScale : int
    [<DefaultValue(false)>] val mutable heightAtInitialScale : int
    [<DefaultValue(false)>] val mutable width : int
    [<DefaultValue(false)>] val mutable height : int
    [<DefaultValue(false)>] val mutable halfWidth : int
    [<DefaultValue(false)>] val mutable halfHeight : int
    [<DefaultValue(false)>] val mutable updateSinceSetAngle : bool
    [<DefaultValue(false)>] val mutable forceAngle : int
    [<DefaultValue(false)>] val mutable offsetX : float32
    [<DefaultValue(false)>] val mutable offsetY : float32
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDObject.jclinitDone then
            GDObject.jclinitDone <- true
            GDObject.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDObject() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.noDecimalTrigTable <- NoDecimalTrigTable.getInstance()
        this.initialVariables <- GDInitialVariables.getInstance()
        this.behaviorArray <- (Array.zeroCreate<GDBehavior> (GDBehaviorUtil.getInstance_jstatic().MAX))
        this.isBehaviorEnabledArray <- (Array.zeroCreate<bool> (10))
        this.hasBehaviorArray <- (Array.zeroCreate<bool> (10))
        this.scaleX <- 1.0f
        this.scaleY <- 1.0f
        this.initScaleX <- 1.0f
        this.initScaleY <- 1.0f
        this.customScale <- 1.0f
        this.timeScale <- 1.0f
        this.opacity <- 255.0f
        this.basicColor <- BasicColorFactory.getInstance().NULL_COLOR
        this.forceAngle <- 0
        this.offsetX <- GDConfig.getInstance().getInverseScale()
        this.offsetY <- 1.00f
        ()
    
    new (width: int, height: int, name: string, type_: string) as this =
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
    
    abstract set : unknown: string * x: int * y: int * zOrder: int -> unit
    default this.set(unknown: string, x: int, y: int, zOrder: int) : unit =
        this.xP <- x
        this.yP <- y
        this.zOrder <- zOrder
    
    abstract updateScale : scaleX: float32 * scaleY: float32 -> unit
    default this.updateScale(scaleX: float32, scaleY: float32) : unit =
        this.initScaleX <- scaleX
        this.initScaleY <- scaleY
        this.updateSize(JR.d2i(float ((float32 (float32 (this.width)) * scaleX))), JR.d2i(float ((float32 (float32 (this.height)) * scaleY))))
        ()
    
    abstract updateSize : width: int * height: int -> unit
    default this.updateSize(width: int, height: int) : unit =
        this.width <- width
        this.height <- height
        this.halfWidth <- width / 2
        this.halfHeight <- height / 2
    
    abstract ForceAngle : unit -> int
    default this.ForceAngle() : int =
        this.forceAngle
    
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
        this.width
    
    abstract Height : graphicsCanBeNull: Graphics -> int
    default this.Height(graphicsCanBeNull: Graphics) : int =
        this.height
    
    abstract setX : x: float -> unit
    default this.setX(x: float) : unit =
        this.setX(JR.d2i(float (x)))
        ()
    
    abstract setX : x: int -> unit
    default this.setX(x: int) : unit =
        this.xP <- x
    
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
    
    abstract X2 : unit -> int
    default this.X2() : int =
        this.xP + this.width
    
    abstract Y2 : unit -> int
    default this.Y2() : int =
        this.yP + this.height
    
    abstract PointX : point: GPoint -> int
    default this.PointX(point: GPoint) : int =
        let mutable adjustedAngle : int = int (this.angleP)
        while adjustedAngle > 359 do
            adjustedAngle <- adjustedAngle - 360
        while adjustedAngle < 0 do
            adjustedAngle <- adjustedAngle + 360
        let mutable x : int = int ((this.noDecimalTrigTable.cos(adjustedAngle) * int64 (int64 (((point.getX() - this.halfWidth) - (this.halfWidth / 2)))))) / this.noDecimalTrigTable.SCALE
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
            let mutable y : int = int ((this.noDecimalTrigTable.sin(adjustedAngle) * int64 (int64 ((point.getY() - (this.halfHeight / 2)))))) / this.noDecimalTrigTable.SCALE
            jret <- int (((float32 (float32 (this.yP)) + (float32 (float32 (y)) * this.offsetY)) + float32 (this.offsetBehavior.PointY(this.halfHeight))))
            jflow <- 1
        else
            let mutable y : int = int ((this.noDecimalTrigTable.sin(adjustedAngle) * int64 (int64 (-((point.getY() - (this.halfHeight / 2))))))) / this.noDecimalTrigTable.SCALE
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
        this.angleP <- adjustedAngle
        gameLayer.setRotation(adjustedAngle)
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
        stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonLabels.HEIGHT_LABEL).appendint(this.height).ToString()
    
    override this.ToString() : string =
        let mutable commonSeps : CommonSeps = CommonSeps.getInstance()
        let mutable graphicsStrings : GraphicsStrings = GraphicsStrings.getInstance()
        let mutable positionStrings : PositionStrings = PositionStrings.getInstance()
        let mutable commonLabels : CommonLabels = CommonLabels.getInstance()
        let mutable gdObjectStrings : GDObjectStrings = GDObjectStrings.getInstance()
        let mutable stringBuilder : StringMaker = (new StringMaker())
        stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).appendint(JR.hashCode(this)).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(int (int (this.angleP))).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity).ToString()


