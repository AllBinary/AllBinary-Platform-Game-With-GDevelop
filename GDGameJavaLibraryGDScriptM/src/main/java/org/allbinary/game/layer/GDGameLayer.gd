# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDGameLayer
extends MultiPlayerGameLayer

const jinterfaces_GDGameLayer = " "
const jclassname_GDGameLayer = "org.allbinary.game.layer.GDGameLayer"
var stringUtil = null
var frameUtil = null
var scaleFactorFactory_pGDGameLayer = null
var SCALE_FACTOR = 0
var SCALE_FACTOR2 = 0
var quarterWidth = 0
var quarterHeight = 0
var combatBaseBehaviorP = null
var initIndexedAnimationInterfaceArrayP = null
var indexedAnimationInterfaceArrayP = null
var resetAnimationBehavior_pGDGameLayer = null
var velocityInterface = null
var realX = 0
var realY = 0
var dimensionalBehavior_pGDGameLayer = null
var gameLayerList = null
var gameLayerDestroyedList = null
var behaviorList = null
var rectangleArrayOfArrays = null
var linkedGDGameLayerList = null
var gdObject = null
var primitiveDrawing = null
var scalableProcessor = null
var moveProcessor = null
var processor = null
var velocityBehavior = null
var textChangeListener_pGDGameLayer = null
static var HACK_ANIMATION_NAME = "ttack"
static func jget_HACK_ANIMATION_NAME():
    return HACK_ANIMATION_NAME
static func jset_HACK_ANIMATION_NAME(value):
    HACK_ANIMATION_NAME = value
    return value

func jfields_GDGameLayer():
    self.stringUtil = StringUtil.getInstance_0()
    self.frameUtil = FrameUtil.getInstance_0()
    self.scaleFactorFactory_pGDGameLayer = ScaleFactorFactory.getInstance_0()
    self.SCALE_FACTOR = self.scaleFactorFactory_pGDGameLayer.DEFAULT_SCALE_FACTOR
    self.SCALE_FACTOR2 = (((int(self.SCALE_FACTOR * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.quarterWidth = (((int(((getHalfWidth_0() >> (1 & 31))) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.quarterHeight = (((int(((getHalfHeight_0() >> (1 & 31))) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.jget_NULL_INDEXED_ANIMATION_ARRAY()
    self.linkedGDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.scalableProcessor = ScalableBaseProcessor.getInstance_0()
    self.moveProcessor = MoveProcessor.jnew(self).jinit_MoveProcessor_1(self)
    self.processor = self.moveProcessor
    self.velocityBehavior = DragVelocityBehavior.jget_instance()
    self.textChangeListener_pGDGameLayer = GDTextChangeListener.jnew(self).jinit_GDTextChangeListener_1(self)
    return self

func jinit_GDGameLayer_16(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment):
    super.jinit_MultiPlayerGameLayer_5_RemoteInfo_GroupArr_String_Rectangle_ViewPositionBase(remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
    self.jfields_GDGameLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.primitiveDrawing = primitiveDrawing
    self.gameLayerList = gameLayerList
    self.gameLayerDestroyedList = gameLayerDestroyedList
    self.behaviorList = behaviorList
    self.gdObject = gdObject
    self.velocityInterface = velocityInterface
    initPositionXYZ_3(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = J.jlen(animationInterfaceFactoryInterfaceArray)
    if true:
        var index = 0
        while (index < size):
            var animationName = self.gdObject.getAnimationFromIndex_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var scaleProperties = ScaleProperties.new().jinit_ScaleProperties_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            scaleProperties.scaleX = J.jtofloat(self.gdObject.initScaleX * self.gdObject.customScale)
            scaleProperties.scaleY = J.jtofloat(self.gdObject.initScaleY * self.gdObject.customScale)
            scaleProperties.scaleWidth = self.gdObject.Width_1(NullGraphics.jget_NULL_GRAPHICS())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            scaleProperties.scaleHeight = self.gdObject.Height_1(NullGraphics.jget_NULL_GRAPHICS())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if (not J.jsame(animationName, StringUtil.getInstance_0().EMPTY_STRING) and (J.s_indexOf_1(animationName, GDGameLayer.HACK_ANIMATION_NAME) >= 0)):
                scaleProperties.shouldScale = true
            if JThrowable.any_pending and JThrowable.pending != null: return self
            animationInterfaceFactoryInterfaceArray[index].setInitialScale_1(scaleProperties)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.initIndexedAnimationInterfaceArrayP = animationBehavior.init_2(self.gdObject, animationInterfaceFactoryInterfaceArray)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setIndexedAnimationInterfaceArray_1(self.initIndexedAnimationInterfaceArrayP)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if ((self.initIndexedAnimationInterfaceArrayP[0].getSize_0() >= 90) and rotationAdjustment):
        self.resetAnimationBehavior_pGDGameLayer = ResetRotationAnimationBehavior.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.resetAnimationBehavior_pGDGameLayer = ResetAnimationBehavior.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    animationBehavior.add_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var dimensionalBehavior = null
    if ((J.jlen(self.initIndexedAnimationInterfaceArrayP) > 0) and self.initIndexedAnimationInterfaceArrayP[0].isThreed_0()):
        dimensionalBehavior = GDThreedBehavior.new().jinit_GDThreedBehavior_2(animationBehavior, self.initIndexedAnimationInterfaceArrayP)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        dimensionalBehavior = GDTwodBehavior.new().jinit_GDTwodBehavior_1(animationBehavior)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.dimensionalBehavior_pGDGameLayer = dimensionalBehavior
    self.combatBaseBehaviorP = CombatBaseBehavior.new().jinit_CombatBaseBehavior_2(DamageableBaseBehavior.getInstance_0(), GDDestroyableSimpleBehavior.new().jinit_GDDestroyableSimpleBehavior_1(self))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.dimensionalBehavior_pGDGameLayer.reset_2(self, gdObject)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rectangleArrayOfArrays = rectangleArrayOfArrays
    return self

func hasCollisionMask_0():
    if (((self.rectangleArrayOfArrays != null) and (J.jlen(self.rectangleArrayOfArrays) > 0)) and (J.jlen(self.rectangleArrayOfArrays[0]) > 0)):
        return true
    else:
        return false

func setGDObject_1(gdObject):
    var size = J.jlen(self.initIndexedAnimationInterfaceArrayP)
    if true:
        var index = 0
        while (index < size):
            self.initIndexedAnimationInterfaceArrayP[index].setFrame_1(self.frameUtil.getFrameForAngle_2(J.jshort(0), 1))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    gdObject.angleP = self.gdObject.angleP
    self.dimensionalBehavior_pGDGameLayer.getAnimationBehavior_0().setAnimationArray_1(self.initIndexedAnimationInterfaceArrayP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setIndexedAnimationInterfaceArray_1(self.initIndexedAnimationInterfaceArrayP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dimensionalBehavior_pGDGameLayer.reset_2(self, gdObject)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gdObject = gdObject
    initPositionXYZ_3(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
    if JThrowable.any_pending and JThrowable.pending != null: return
    initPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setDestroyed_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func set_1(gl):
    var size = J.jlen(self.initIndexedAnimationInterfaceArrayP)
    var openGLSurfaceChangedInterface = null
    if true:
        var index = 0
        while (index < size):
            openGLSurfaceChangedInterface = self.initIndexedAnimationInterfaceArrayP[index]
            openGLSurfaceChangedInterface.set_1(gl)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getVelocityProperties_0():
    return self.velocityInterface

func setRotation_1(angleAdjustment):
    self.dimensionalBehavior_pGDGameLayer.getAnimationBehavior_0().setRotation_2(self, angleAdjustment)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getInitIndexedAnimationInterfaceArray_0():
    return self.initIndexedAnimationInterfaceArrayP

func setIndexedAnimationInterfaceArray_1(animationInterface):
    self.indexedAnimationInterfaceArrayP = animationInterface

func getIndexedAnimationInterfaceArray_0():
    return self.indexedAnimationInterfaceArrayP

func getIndexedAnimationInterface_0():
    return self.indexedAnimationInterfaceArrayP[self.gdObject.animation]

func getCombatBaseBehavior_0():
    return self.combatBaseBehaviorP

func damage_2(damage, damageType):
    self.combatBaseBehaviorP.getDamageableBaseBehavior_0().damage_2(damage, damageType)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getDamage_1(damageType):
    return self.combatBaseBehaviorP.getDamageableBaseBehavior_0().getDamage_1(damageType)

func isDestroyed_0():
    return self.combatBaseBehaviorP.getDestroyableBaseBehavior_0().isDestroyed_0()

func setDestroyed_1(destroyed):
    self.gameLayerList.remove_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameLayerDestroyedList.add_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.combatBaseBehaviorP.getDestroyableBaseBehavior_0().setDestroyed_1(destroyed)
    if JThrowable.any_pending and JThrowable.pending != null: return

func move_0():
    var velocityX = self.velocityInterface.getVelocityXBasicDecimalP_0().getUnscaled_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var velocityY = self.velocityInterface.getVelocityYBasicDecimalP_0().getUnscaled_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.realX = (self.realX + velocityX)
    self.realY = (self.realY + velocityY)
    var scaleFactorValue = self.scaleFactorFactory_pGDGameLayer.DEFAULT_SCALE_VALUE
    var x = J.jd2i((J.jdiv(self.realX, scaleFactorValue)))
    var y = J.jd2i((J.jdiv(self.realY, scaleFactorValue)))
    super.setPosition_3(x, y, self.z)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isMovingX_0():
    return (J.jdiv(self.velocityInterface.getVelocityXBasicDecimalP_0().getScaled_0(), self.SCALE_FACTOR))

func isMovingY_0():
    return (J.jdiv(self.velocityInterface.getVelocityYBasicDecimalP_0().getScaled_0(), self.SCALE_FACTOR))

func setPosition_3(x, y, z):
    super.setPosition_3(x, y, z)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var scaleFactorValue = ScaleFactorFactory.getInstance_0().DEFAULT_SCALE_VALUE
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.realX = (((int(x * scaleFactorValue) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.realY = (((int(y * scaleFactorValue) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func AddForceUsingPolarCoordinates_3(angle, length, clearing):
    var adjustedAngle = J.jshort(J.jd2i(angle))
    while (adjustedAngle > 359):
        adjustedAngle = J.jshort((((int(adjustedAngle - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    while (adjustedAngle < 0):
        adjustedAngle = J.jshort((((int(adjustedAngle + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    self.gdObject.forceAngle = J.jd2i(adjustedAngle)
    self.velocityInterface.setVelocityi_3((J.jd2l(length) * self.SCALE_FACTOR2), J.jd2i(adjustedAngle), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (clearing == 1.0):
        if J.jsame(self.processor, self.moveProcessor):
            self.processor = MoveAndUpdateProcessor.jnew(self).jinit_MoveAndUpdateProcessor_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func StopForce_0():
    self.velocityInterface.setVelocityi_3(0, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func AddForce_2(x, y):
    self.velocityInterface.getVelocityXBasicDecimalP_0().setint_1((((int(x * self.SCALE_FACTOR2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.velocityInterface.getVelocityYBasicDecimalP_0().setint_1((((int(y * self.SCALE_FACTOR2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func updatePosition_0():
    setPosition_3(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSize_0():
    setWidth_1(self.gdObject.width)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setHeight_1(self.gdObject.height)
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_1(timeDelta):
    self.processor.processt_1(timeDelta)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateGDObject_1(timeDelta):
    self.gdObject.setX_1_double(self.x)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gdObject.setY_1_double(self.y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateRotation_1(timeDelta)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var opacity = J.jd2i(self.gdObject.opacity)
    if (opacity < 0):
        opacity = 0
    var size = J.jlen(self.initIndexedAnimationInterfaceArrayP)
    if true:
        var index = 0
        while (index < size):
            self.initIndexedAnimationInterfaceArrayP[index].setAlpha_1(opacity)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.scalableProcessor.process_2(self, self.initIndexedAnimationInterfaceArrayP[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            if not J.jsame(self.gdObject.basicColor, BasicColorFactory.getInstance_0().NULL_COLOR):
                self.initIndexedAnimationInterfaceArrayP[index].changeBasicColor_1(self.gdObject.basicColor)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func resetAnimation_0():
    self.resetAnimationBehavior_pGDGameLayer.resetAnimation_2(self.indexedAnimationInterfaceArrayP, self.gdObject.animation)
    if JThrowable.any_pending and JThrowable.pending != null: return

func animate_1(timeDelta):
    self.velocityBehavior.reduce_3(self.velocityInterface, 30, 100)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dimensionalBehavior_pGDGameLayer.getAnimationBehavior_0().animate_3(self.gdObject, self.initIndexedAnimationInterfaceArrayP, timeDelta)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.primitiveDrawing.nextFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateRotation_1(timeDelta):
    self.dimensionalBehavior_pGDGameLayer.updateRotation_2(self, timeDelta)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setScalable_0():
    if J.jsame(self.scalableProcessor, ScalableBaseProcessor.getInstance_0()):
        var size = J.jlen(self.initIndexedAnimationInterfaceArrayP)
        if true:
            var index = 0
            while (index < size):
                self.initIndexedAnimationInterfaceArrayP[index].setMaxScale_2(5.0, 5.0)
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.scalableProcessor = ScalableProcessor.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func isDestination_1(gdGameLayer):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

func AnimationFrameCount_0():
    return getIndexedAnimationInterface_0().getSize_0()

func paint_1(graphics):
    while true:
        super.paintFirst_1(graphics)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var viewPosition = getViewPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var x = viewPosition.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var y = viewPosition.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.indexedAnimationInterfaceArrayP[self.gdObject.animation].paintXY_3(graphics, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.primitiveDrawing.paintXY_3(graphics, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: break
        paintDebug_1(graphics)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "paint", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintThreed_1(graphics):
    while true:
        var viewPosition = getViewPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var x = viewPosition.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var y = viewPosition.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var z = viewPosition.getZ_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.indexedAnimationInterfaceArrayP[self.gdObject.animation].paintThreedXYZ_4(graphics, x, y, z)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.primitiveDrawing.paintThreedXYZ_4(graphics, x, y, z)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "paintThreed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintPoints_1(graphics):
    pass

func paintAngle_2(angle, graphics):
    var adjustedAngle = angle

func paintDebug_1(graphics):
    super.paintDebug_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getCollidableInferface_0().paint_2(self, graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setBasicColor_1(basicColor):
    self.initIndexedAnimationInterfaceArrayP[0].setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setBackgroundBasicColor_1(basicColor):
    self.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setText_1_int(value):
    setText_1_String(Integer.toString_1(value))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setText_1_String(text):
    var textInterface = (self.initIndexedAnimationInterfaceArrayP[0])
    if (text == null):
        textInterface.setTextWithOnMeasure_2(self.stringUtil.EMPTY_STRING, self.textChangeListener_pGDGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        textInterface.setTextWithOnMeasure_2(text, self.textChangeListener_pGDGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onMeasure_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func Text_0():
    var textInterface = (self.initIndexedAnimationInterfaceArrayP[0])
    return textInterface.getText_0()

func getDimensionalBehavior_0():
    return self.dimensionalBehavior_pGDGameLayer

func setValue_1(value):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func Value_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func toStringAppend_1(stringBuffer):
    super.toStringAppend_1(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.dimensionalBehavior_pGDGameLayer != null):
        self.dimensionalBehavior_pGDGameLayer.getAnimationBehavior_0().toString_2(self.gdObject, stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(J.d_toString_0(self.gdObject))
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    toStringAppend_1(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)
class MoveProcessor extends Processor:
    const jinterfaces_MoveProcessor = " "
    const jclassname_MoveProcessor = "org.allbinary.game.layer.MoveProcessor"
    var jouter = null
    static func jnew(o):
        var r = MoveProcessor.new()
        r.jouter = o
        return r
    var gameLayer_pMoveProcessor = null
    
    func jfields_MoveProcessor():
        return self
    
    func jinit_MoveProcessor_1(gameLayer):
        super.jinit_Processor_0()
        self.jfields_MoveProcessor()
        self.gameLayer_pMoveProcessor = gameLayer
        return self
    
    func processt_1(timeDelta):
        self.gameLayer_pMoveProcessor.move_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
class MoveAndUpdateProcessor extends Processor:
    const jinterfaces_MoveAndUpdateProcessor = " "
    const jclassname_MoveAndUpdateProcessor = "org.allbinary.game.layer.MoveAndUpdateProcessor"
    var jouter = null
    static func jnew(o):
        var r = MoveAndUpdateProcessor.new()
        r.jouter = o
        return r
    var gameLayer_pMoveAndUpdateProcessor = null
    
    func jfields_MoveAndUpdateProcessor():
        return self
    
    func jinit_MoveAndUpdateProcessor_1(gameLayer):
        super.jinit_Processor_0()
        self.jfields_MoveAndUpdateProcessor()
        self.gameLayer_pMoveAndUpdateProcessor = gameLayer
        return self
    
    func processt_1(timeDelta):
        self.gameLayer_pMoveAndUpdateProcessor.move_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameLayer_pMoveAndUpdateProcessor.updateGDObject_1(timeDelta)
        if JThrowable.any_pending and JThrowable.pending != null: return
class GDTextChangeListener extends TextChangeListener:
    const jinterfaces_GDTextChangeListener = " "
    const jclassname_GDTextChangeListener = "org.allbinary.game.layer.GDTextChangeListener"
    var jouter = null
    static func jnew(o):
        var r = GDTextChangeListener.new()
        r.jouter = o
        return r
    var gameLayer_pGDTextChangeListener = null
    
    func jfields_GDTextChangeListener():
        return self
    
    func jinit_GDTextChangeListener_1(gameLayer):
        super.jinit_TextChangeListener_0()
        self.jfields_GDTextChangeListener()
        self.gameLayer_pGDTextChangeListener = gameLayer
        return self
    
    func onMeasure_0():
        self.gameLayer_pGDTextChangeListener.onMeasure_0()
        if JThrowable.any_pending and JThrowable.pending != null: return

