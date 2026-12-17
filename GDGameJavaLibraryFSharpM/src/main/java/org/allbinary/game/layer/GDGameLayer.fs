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

[<JavaTypeName("org.allbinary.game.layer.GDGameLayer")>]
[<AllowNullLiteral>]
type GDGameLayer =
    inherit MultiPlayerGameLayer
    [<DefaultValue(false)>] val mutable stringUtil : StringUtil
    [<DefaultValue(false)>] val mutable frameUtil : FrameUtil
    [<DefaultValue(false)>] val mutable scaleFactorFactory : ScaleFactorFactory
    [<DefaultValue(false)>] val mutable SCALE_FACTOR : int
    [<DefaultValue(false)>] val mutable SCALE_FACTOR2 : int
    [<DefaultValue(false)>] val mutable quarterWidth : int
    [<DefaultValue(false)>] val mutable quarterHeight : int
    [<DefaultValue(false)>] val mutable combatBaseBehaviorP : CombatBaseBehavior
    [<DefaultValue(false)>] val mutable initIndexedAnimationInterfaceArrayP : IndexedAnimation[]
    [<DefaultValue(false)>] val mutable indexedAnimationInterfaceArrayP : IndexedAnimation[]
    [<DefaultValue(false)>] val mutable resetAnimationBehavior : ResetAnimationBehavior
    [<DefaultValue(false)>] val mutable velocityInterface : VelocityProperties
    [<DefaultValue(false)>] val mutable realX : int64
    [<DefaultValue(false)>] val mutable realY : int64
    [<DefaultValue(false)>] val mutable dimensionalBehavior : GDTwodBehavior
    [<DefaultValue(false)>] val mutable gameLayerList : BasicArrayList
    [<DefaultValue(false)>] val mutable gameLayerDestroyedList : BasicArrayList
    [<DefaultValue(false)>] val mutable behaviorList : BasicArrayList
    [<DefaultValue(false)>] val mutable rectangleArrayOfArrays : Rectangle[][]
    [<DefaultValue(false)>] val mutable linkedGDGameLayerList : BasicArrayList
    [<DefaultValue(false)>] val mutable gdObject : GDObject
    [<DefaultValue(false)>] val mutable primitiveDrawing : Animation
    [<DefaultValue(false)>] val mutable scalableProcessor : ScalableBaseProcessor
    [<DefaultValue(false)>] val mutable moveProcessor : Processor
    [<DefaultValue(false)>] val mutable processor : Processor
    [<DefaultValue(false)>] val mutable velocityBehavior : VelocityBehaviorBase
    [<DefaultValue(false)>] val mutable textChangeListener : TextChangeListener
    static member HACK_ANIMATION_NAME : string = "ttack"
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameLayer.jclinitDone then
            GDGameLayer.jclinitDone <- true
            GDGameLayer.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGameLayer() : unit =
        this.stringUtil <- StringUtil.getInstance()
        this.frameUtil <- FrameUtil.getInstance()
        this.scaleFactorFactory <- ScaleFactorFactory.getInstance()
        this.SCALE_FACTOR <- this.scaleFactorFactory.DEFAULT_SCALE_FACTOR
        this.SCALE_FACTOR2 <- this.SCALE_FACTOR * 2
        this.quarterWidth <- (this.getHalfWidth() >>> 1) - 1
        this.quarterHeight <- (this.getHalfHeight() >>> 1) - 1
        this.indexedAnimationInterfaceArrayP <- NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY
        this.linkedGDGameLayerList <- (new BasicArrayListD())
        this.scalableProcessor <- ScalableBaseProcessor.getInstance()
        this.moveProcessor <- (new MoveProcessor(this, this))
        this.processor <- this.moveProcessor
        this.velocityBehavior <- DragVelocityBehavior.instance
        this.textChangeListener <- (new GDTextChangeListener(this, this))
        ()
    
    new (primitiveDrawing: Animation, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, behaviorList: BasicArrayList, velocityInterface: VelocityProperties, remoteInfo: RemoteInfo, groupInterface: Group[], gdName: string, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], proceduralAnimationInterfaceFactoryInterfaceArray: BasicAnimationInterfaceFactoryInterface[], layerInfo: Rectangle, rectangleArrayOfArrays: Rectangle[][], viewPosition: ViewPosition, gdObject: GDObject, animationBehavior: GDAnimationBehaviorBase, rotationAdjustment: bool) as this =
        { inherit MultiPlayerGameLayer(remoteInfo, groupInterface, gdName, layerInfo, viewPosition) }
        then JR.javaConstructor(this, typeof<GDGameLayer>, fun () ->
            this.jfields_GDGameLayer()
            this.jctor1(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment)
            ())
    member this.jctor1(primitiveDrawing: Animation, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, behaviorList: BasicArrayList, velocityInterface: VelocityProperties, remoteInfo: RemoteInfo, groupInterface: Group[], gdName: string, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], proceduralAnimationInterfaceFactoryInterfaceArray: BasicAnimationInterfaceFactoryInterface[], layerInfo: Rectangle, rectangleArrayOfArrays: Rectangle[][], viewPosition: ViewPosition, gdObject: GDObject, animationBehavior: GDAnimationBehaviorBase, rotationAdjustment: bool) : unit =
        ()
        this.primitiveDrawing <- primitiveDrawing
        this.gameLayerList <- gameLayerList
        this.gameLayerDestroyedList <- gameLayerDestroyedList
        this.behaviorList <- behaviorList
        this.gdObject <- gdObject
        this.velocityInterface <- velocityInterface
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        this.initPosition()
        let mutable size : int = animationInterfaceFactoryInterfaceArray.Length
        let mutable index : int = 0
        while index < size do
            let mutable animationName : string = this.gdObject.getAnimationFromIndex(index)
            let mutable scaleProperties : ScaleProperties = (new ScaleProperties())
            scaleProperties.scaleX <- this.gdObject.initScaleX * this.gdObject.customScale
            scaleProperties.scaleY <- this.gdObject.initScaleY * this.gdObject.customScale
            scaleProperties.scaleWidth <- this.gdObject.Width(NullGraphics.NULL_GRAPHICS)
            scaleProperties.scaleHeight <- this.gdObject.Height(NullGraphics.NULL_GRAPHICS)
            if (not (JR.sameString(animationName, StringUtil.getInstance().EMPTY_STRING))) && (JString.indexOf(animationName, GDGameLayer.HACK_ANIMATION_NAME) >= 0) then
                scaleProperties.shouldScale <- true
            animationInterfaceFactoryInterfaceArray.[index].setInitialScale(scaleProperties)
            index <- index + 1
        this.initIndexedAnimationInterfaceArrayP <- animationBehavior.init(this.gdObject, animationInterfaceFactoryInterfaceArray)
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP)
        if (this.initIndexedAnimationInterfaceArrayP.[0].getSize() >= 90) && rotationAdjustment then
            this.resetAnimationBehavior <- ResetRotationAnimationBehavior.getInstance()
        else
            this.resetAnimationBehavior <- ResetAnimationBehavior.getInstance()
        ignore (animationBehavior.add(this))
        let mutable dimensionalBehavior : GDTwodBehavior = null
        if (this.initIndexedAnimationInterfaceArrayP.Length > 0) && this.initIndexedAnimationInterfaceArrayP.[0].isThreed() then
            dimensionalBehavior <- (new GDThreedBehavior(animationBehavior, (box (this.initIndexedAnimationInterfaceArrayP) :?> RotationAnimation[])))
        else
            dimensionalBehavior <- (new GDTwodBehavior(animationBehavior))
        this.dimensionalBehavior <- dimensionalBehavior
        this.combatBaseBehaviorP <- (new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), (new GDDestroyableSimpleBehavior(this))))
        this.dimensionalBehavior.reset(this, gdObject)
        this.rectangleArrayOfArrays <- rectangleArrayOfArrays
        ()
    
    abstract hasCollisionMask : unit -> bool
    default this.hasCollisionMask() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if ((not (JR.same(this.rectangleArrayOfArrays, null))) && (this.rectangleArrayOfArrays.Length > 0)) && (this.rectangleArrayOfArrays.[0].Length > 0) then
            jret <- true
            jflow <- 1
        else
            jret <- false
            jflow <- 1
        jret
    
    abstract setGDObject : gdObject: GDObject -> unit
    default this.setGDObject(gdObject: GDObject) : unit =
        let mutable size : int = this.initIndexedAnimationInterfaceArrayP.Length
        let mutable index : int = 0
        while index < size do
            this.initIndexedAnimationInterfaceArrayP.[index].setFrame(this.frameUtil.getFrameForAngle(int16 (0), 1))
            index <- index + 1
        gdObject.angleP <- this.gdObject.angleP
        this.dimensionalBehavior.getAnimationBehavior().setAnimationArray(this.initIndexedAnimationInterfaceArrayP)
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP)
        this.dimensionalBehavior.reset(this, gdObject)
        this.gdObject <- gdObject
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        this.initPosition()
        this.setDestroyed(false)
        ()
    
    override this.set(gl: GL) : unit =
        let mutable size : int = this.initIndexedAnimationInterfaceArrayP.Length
        let mutable openGLSurfaceChangedInterface : OpenGLSurfaceChangedInterface = null
        let mutable index : int = 0
        while index < size do
            openGLSurfaceChangedInterface <- (box (this.initIndexedAnimationInterfaceArrayP.[index]) :?> OpenGLSurfaceChangedInterface)
            openGLSurfaceChangedInterface.set(gl)
            index <- index + 1
    
    abstract getVelocityProperties : unit -> VelocityProperties
    default this.getVelocityProperties() : VelocityProperties =
        this.velocityInterface
    
    abstract setRotation : angleAdjustment: int16 -> unit
    default this.setRotation(angleAdjustment: int16) : unit =
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment)
        ()
    
    abstract getInitIndexedAnimationInterfaceArray : unit -> IndexedAnimation[]
    default this.getInitIndexedAnimationInterfaceArray() : IndexedAnimation[] =
        this.initIndexedAnimationInterfaceArrayP
    
    abstract setIndexedAnimationInterfaceArray : animationInterface: IndexedAnimation[] -> unit
    default this.setIndexedAnimationInterfaceArray(animationInterface: IndexedAnimation[]) : unit =
        this.indexedAnimationInterfaceArrayP <- animationInterface
    
    abstract getIndexedAnimationInterfaceArray : unit -> IndexedAnimation[]
    default this.getIndexedAnimationInterfaceArray() : IndexedAnimation[] =
        this.indexedAnimationInterfaceArrayP
    
    abstract getIndexedAnimationInterface : unit -> IndexedAnimation
    default this.getIndexedAnimationInterface() : IndexedAnimation =
        this.indexedAnimationInterfaceArrayP.[this.gdObject.animation]
    
    abstract getCombatBaseBehavior : unit -> CombatBaseBehavior
    default this.getCombatBaseBehavior() : CombatBaseBehavior =
        this.combatBaseBehaviorP
    
    override this.damage(damage: int, damageType: int) : unit =
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType)
        ()
    
    override this.getDamage(damageType: int) : int =
        this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType)
    
    override this.isDestroyed() : bool =
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed()
    
    abstract setDestroyed : destroyed: bool -> unit
    default this.setDestroyed(destroyed: bool) : unit =
        ignore (this.gameLayerList.remove(this))
        ignore (this.gameLayerDestroyedList.add(this))
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed)
        ()
    
    override this.move() : unit =
        let mutable velocityX : int64 = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled()
        let mutable velocityY : int64 = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled()
        this.realX <- this.realX + velocityX
        this.realY <- this.realY + velocityY
        let mutable scaleFactorValue : int = this.scaleFactorFactory.DEFAULT_SCALE_VALUE
        let mutable x : int = int ((this.realX / int64 (int64 (scaleFactorValue))))
        let mutable y : int = int ((this.realY / int64 (int64 (scaleFactorValue))))
        base.setPosition(x, y, this.z)
        ()
    
    abstract isMovingX : unit -> int
    default this.isMovingX() : int =
        (this.velocityInterface.getVelocityXBasicDecimalP().getScaled() / this.SCALE_FACTOR)
    
    abstract isMovingY : unit -> int
    default this.isMovingY() : int =
        (this.velocityInterface.getVelocityYBasicDecimalP().getScaled() / this.SCALE_FACTOR)
    
    override this.setPosition(x: int, y: int, z: int) : unit =
        base.setPosition(x, y, z)
        let mutable scaleFactorValue : int = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
        this.realX <- int64 (x * scaleFactorValue)
        this.realY <- int64 (y * scaleFactorValue)
    
    abstract AddForceUsingPolarCoordinates : angle: float32 * length: float32 * clearing: float32 -> unit
    default this.AddForceUsingPolarCoordinates(angle: float32, length: float32, clearing: float32) : unit =
        let mutable adjustedAngle : int16 = int16 (JR.d2i(float (angle)))
        while int (int (adjustedAngle)) > 359 do
            adjustedAngle <- int16 (int (adjustedAngle) - 360)
        while int (int (adjustedAngle)) < 0 do
            adjustedAngle <- int16 (int (adjustedAngle) + 360)
        this.gdObject.forceAngle <- int (adjustedAngle)
        this.velocityInterface.setVelocityi((JR.d2l(float (length)) * int64 (int64 (this.SCALE_FACTOR2))), int (adjustedAngle), 0)
        if clearing = float32 (1.0f) then
            if (JR.same(this.processor, this.moveProcessor)) then
                this.processor <- (new MoveAndUpdateProcessor(this, this))
    
    abstract StopForce : unit -> unit
    default this.StopForce() : unit =
        this.velocityInterface.setVelocityi(0L, 0, 0)
        ()
    
    abstract AddForce : x: int * y: int -> unit
    default this.AddForce(x: int, y: int) : unit =
        this.velocityInterface.getVelocityXBasicDecimalP().setint((x * this.SCALE_FACTOR2))
        this.velocityInterface.getVelocityYBasicDecimalP().setint((y * this.SCALE_FACTOR2))
        ()
    
    abstract updatePosition : unit -> unit
    default this.updatePosition() : unit =
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        ()
    
    abstract updateSize : unit -> unit
    default this.updateSize() : unit =
        this.setWidth(this.gdObject.width)
        this.setHeight(this.gdObject.height)
        ()
    
    abstract process_ : timeDelta: int64 -> unit
    default this.process_(timeDelta: int64) : unit =
        this.processor.processt(timeDelta)
        ()
    
    abstract updateGDObject : timeDelta: int64 -> unit
    default this.updateGDObject(timeDelta: int64) : unit =
        this.gdObject.setX(this.x)
        this.gdObject.setY(this.y)
        this.updateRotation(timeDelta)
        let mutable opacity : int = JR.d2i(float (this.gdObject.opacity))
        if opacity < 0 then
            opacity <- 0
        let mutable size : int = this.initIndexedAnimationInterfaceArrayP.Length
        let mutable index : int = 0
        while index < size do
            this.initIndexedAnimationInterfaceArrayP.[index].setAlpha(opacity)
            this.scalableProcessor.process_(this, this.initIndexedAnimationInterfaceArrayP.[index])
            if not (JR.same(this.gdObject.basicColor, BasicColorFactory.getInstance().NULL_COLOR)) then
                this.initIndexedAnimationInterfaceArrayP.[index].changeBasicColor(this.gdObject.basicColor)
            index <- index + 1
    
    abstract resetAnimation : unit -> unit
    default this.resetAnimation() : unit =
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation)
        ()
    
    abstract animate : timeDelta: int64 -> unit
    default this.animate(timeDelta: int64) : unit =
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100)
        this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta)
        this.primitiveDrawing.nextFrame()
        ()
    
    abstract updateRotation : timeDelta: int64 -> unit
    default this.updateRotation(timeDelta: int64) : unit =
        this.dimensionalBehavior.updateRotation(this, timeDelta)
        ()
    
    abstract setScalable : unit -> unit
    default this.setScalable() : unit =
        if (JR.same(this.scalableProcessor, ScalableBaseProcessor.getInstance())) then
            let mutable size : int = this.initIndexedAnimationInterfaceArrayP.Length
            let mutable index : int = 0
            while index < size do
                this.initIndexedAnimationInterfaceArrayP.[index].setMaxScale(5.0f, 5.0f)
                index <- index + 1
        this.scalableProcessor <- ScalableProcessor.getInstance()
    
    abstract isDestination : gdGameLayer: GDGameLayer -> bool
    default this.isDestination(gdGameLayer: GDGameLayer) : bool =
        raise ((new JRuntimeException()))
    
    abstract AnimationFrameCount : unit -> int
    default this.AnimationFrameCount() : int =
        this.getIndexedAnimationInterface().getSize()
    
    override this.paint(graphics: Graphics) : unit =
        try
            base.paintFirst(graphics)
            let mutable viewPosition : ViewPositionBase = this.getViewPosition()
            let mutable x : int = viewPosition.getX()
            let mutable y : int = viewPosition.getY()
            this.indexedAnimationInterfaceArrayP.[this.gdObject.animation].paintXY(graphics, x, y)
            this.primitiveDrawing.paintXY(graphics, x, y)
            this.paintDebug(graphics)
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e)
            | _ -> reraise ()
    
    override this.paintThreed(graphics: Graphics) : unit =
        try
            let mutable viewPosition : ViewPositionBase = this.getViewPosition()
            let mutable x : int = viewPosition.getX()
            let mutable y : int = viewPosition.getY()
            let mutable z : int = viewPosition.getZ()
            this.indexedAnimationInterfaceArrayP.[this.gdObject.animation].paintThreedXYZ(graphics, x, y, z)
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z)
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e)
            | _ -> reraise ()
    
    abstract paintPoints : graphics: Graphics -> unit
    default this.paintPoints(graphics: Graphics) : unit =
        ()
    
    abstract paintAngle : angle: int16 * graphics: Graphics -> unit
    default this.paintAngle(angle: int16, graphics: Graphics) : unit =
        let mutable adjustedAngle : int = int (angle)
        ()
    
    override this.paintDebug(graphics: Graphics) : unit =
        base.paintDebug(graphics)
        this.getCollidableInferface().paint(this, graphics)
        ()
    
    abstract setBasicColor : basicColor: BasicColor -> unit
    default this.setBasicColor(basicColor: BasicColor) : unit =
        this.initIndexedAnimationInterfaceArrayP.[0].setBasicColorP(basicColor)
        ()
    
    abstract setBackgroundBasicColor : basicColor: BasicColor -> unit
    default this.setBackgroundBasicColor(basicColor: BasicColor) : unit =
        this.initIndexedAnimationInterfaceArrayP.[0].setBackgroundBasicColorP(basicColor)
        ()
    
    abstract setText : value: int -> unit
    default this.setText(value: int) : unit =
        this.setText(Integer.toString(value))
        ()
    
    abstract setText : text: string -> unit
    default this.setText(text: string) : unit =
        let mutable textInterface : TextInterface = ((box (this.initIndexedAnimationInterfaceArrayP.[0]) :?> TextInterface))
        if (JR.same(text, null)) then
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener)
        else
            textInterface.setTextWithOnMeasure(text, this.textChangeListener)
    
    abstract onMeasure : unit -> unit
    default this.onMeasure() : unit =
        raise ((new JRuntimeException()))
    
    abstract Text : unit -> string
    default this.Text() : string =
        let mutable textInterface : TextInterface = ((box (this.initIndexedAnimationInterfaceArrayP.[0]) :?> TextInterface))
        textInterface.getText()
    
    abstract getDimensionalBehavior : unit -> GDTwodBehavior
    default this.getDimensionalBehavior() : GDTwodBehavior =
        this.dimensionalBehavior
    
    abstract setValue : value: int -> unit
    default this.setValue(value: int) : unit =
        raise ((new JRuntimeException()))
    
    abstract Value : unit -> int
    default this.Value() : int =
        raise ((new JRuntimeException()))
    
    override this.toStringAppend(stringBuffer: StringMaker) : unit =
        base.toStringAppend(stringBuffer)
        if not (JR.same(this.dimensionalBehavior, null)) then
            ignore (this.dimensionalBehavior.getAnimationBehavior().toString(this.gdObject, stringBuffer))
        ignore (stringBuffer.append(this.gdObject.ToString()))
        ()
    
    override this.ToString() : string =
        let mutable stringBuffer : StringMaker = (new StringMaker())
        this.toStringAppend(stringBuffer)
        stringBuffer.ToString()


[<AllowNullLiteral>]
type MoveProcessor =
    inherit Processor
    [<DefaultValue(false)>] val mutable gameLayer : GDGameLayer
    [<DefaultValue(false)>] val mutable jouter : GDGameLayer
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not MoveProcessor.jclinitDone then
            MoveProcessor.jclinitDone <- true
            MoveProcessor.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (jouter: GDGameLayer, gameLayer: GDGameLayer) as this =
        { inherit Processor() }
        then
            this.jouter <- jouter
            this.jctor1(gameLayer)
    member this.jctor1(gameLayer: GDGameLayer) : unit =
        this.gameLayer <- gameLayer
        ()
    
    override this.processt(timeDelta: int64) : unit =
        this.gameLayer.move()
        ()


[<AllowNullLiteral>]
type MoveAndUpdateProcessor =
    inherit Processor
    [<DefaultValue(false)>] val mutable gameLayer : GDGameLayer
    [<DefaultValue(false)>] val mutable jouter : GDGameLayer
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not MoveAndUpdateProcessor.jclinitDone then
            MoveAndUpdateProcessor.jclinitDone <- true
            MoveAndUpdateProcessor.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (jouter: GDGameLayer, gameLayer: GDGameLayer) as this =
        { inherit Processor() }
        then
            this.jouter <- jouter
            this.jctor1(gameLayer)
    member this.jctor1(gameLayer: GDGameLayer) : unit =
        this.gameLayer <- gameLayer
        ()
    
    override this.processt(timeDelta: int64) : unit =
        this.gameLayer.move()
        this.gameLayer.updateGDObject(timeDelta)
        ()


[<AllowNullLiteral>]
type GDTextChangeListener =
    inherit TextChangeListener
    [<DefaultValue(false)>] val mutable gameLayer : GDGameLayer
    [<DefaultValue(false)>] val mutable jouter : GDGameLayer
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTextChangeListener.jclinitDone then
            GDTextChangeListener.jclinitDone <- true
            GDTextChangeListener.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (jouter: GDGameLayer, gameLayer: GDGameLayer) as this =
        { inherit TextChangeListener() }
        then
            this.jouter <- jouter
            this.jctor1(gameLayer)
    member this.jctor1(gameLayer: GDGameLayer) : unit =
        this.gameLayer <- gameLayer
        ()
    
    override this.onMeasure() : unit =
        this.gameLayer.onMeasure()
        ()


