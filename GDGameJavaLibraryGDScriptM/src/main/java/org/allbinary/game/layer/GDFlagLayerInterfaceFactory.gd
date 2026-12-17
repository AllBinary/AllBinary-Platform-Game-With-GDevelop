# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDFlagLayerInterfaceFactory
extends JObject

const jinterfaces_GDFlagLayerInterfaceFactory = " LayerInterfaceFactoryInterface "
const jclassname_GDFlagLayerInterfaceFactory = "org.allbinary.game.layer.GDFlagLayerInterfaceFactory"
var logUtil = null
var index_pGDFlagLayerInterfaceFactory = 0
static var instance = null
static func jget_instance():
    jclinit_GDFlagLayerInterfaceFactory()
    return instance
static func jset_instance(value):
    jclinit_GDFlagLayerInterfaceFactory()
    instance = value
    return value
static var NAME = "GDFlagLayerInterfaceFactory"
static func jget_NAME():
    jclinit_GDFlagLayerInterfaceFactory()
    return NAME
static func jset_NAME(value):
    jclinit_GDFlagLayerInterfaceFactory()
    NAME = value
    return value

static var jclinitstate_GDFlagLayerInterfaceFactory = false
static func jclinit_GDFlagLayerInterfaceFactory():
    if jclinitstate_GDFlagLayerInterfaceFactory:
        return
    jclinitstate_GDFlagLayerInterfaceFactory = true
    instance = GDFlagLayerInterfaceFactory.new().jinit_GDFlagLayerInterfaceFactory_0()

func jfields_GDFlagLayerInterfaceFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GDFlagLayerInterfaceFactory()
    return GDFlagLayerInterfaceFactory.instance

func jinit_GDFlagLayerInterfaceFactory_0():
    jclinit_GDFlagLayerInterfaceFactory()
    super.jinit_JObject_0()
    self.jfields_GDFlagLayerInterfaceFactory()
    pass
    return self

func getNextInstance_4(hashtable, x, y, z):
    var gameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gameLayerDestroyedList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var behaviorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var groupInterface = []
    var animationInterfaceFactoryInterfaceArray = [NullRotationAnimationFactory.getFactoryInstance_0()]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var proceduralAnimationInterfaceFactoryInterfaceArray = [NullRotationAnimationFactory.getFactoryInstance_0()]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var layerInfo = RectangleFactory.jget_SINGLETON()
    var rectangleArrayOfArrays = RectangleFactory.jget_ARRAY_OF_ARRAYS()
    var gameLayerFactory = GDGameLayerFactory.new().jinit_GDGameLayerFactory_10(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance_0(), false)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gdObject = GDObject.new().jinit_GDObject_4(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gdObject.set_4(StringUtil.getInstance_0().EMPTY_STRING, x, y, z)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var layer = gameLayerFactory.create_6(J.jint(-1), GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0, 0.0, GDConditionWithGroupActions.new().jinit_GDConditionWithGroupActions_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    layer.setAllBinaryGameLayerManager_1(hashtable.get_1(AllBinaryGameLayerManager.jget_ID()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return layer

