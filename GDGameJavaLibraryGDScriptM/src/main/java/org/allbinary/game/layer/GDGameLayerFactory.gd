# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDGameLayerFactory
extends JObject

const jinterfaces_GDGameLayerFactory = " "
const jclassname_GDGameLayerFactory = "org.allbinary.game.layer.GDGameLayerFactory"
var logUtil = null
var behaviorList = null
var groupInterface = null
var animationInterfaceFactoryInterfaceArray = null
var proceduralAnimationInterfaceFactoryInterfaceArray = null
var layerInfo = null
var rectangleArrayOfArrays = null
var animationBehaviorFactory = null
var gameLayerList = null
var gameLayerDestroyedList = null
var resetAnimationBehavior = false

func jfields_GDGameLayerFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GDGameLayerFactory_10(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior):
    super.jinit_JObject_0()
    self.jfields_GDGameLayerFactory()
    self.groupInterface = groupInterface
    self.behaviorList = behaviorList
    self.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray
    self.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray
    self.layerInfo = layerInfo
    self.rectangleArrayOfArrays = rectangleArrayOfArrays
    self.animationBehaviorFactory = animationBehaviorFactory
    self.gameLayerList = gameLayerList
    self.gameLayerDestroyedList = gameLayerDestroyedList
    self.resetAnimationBehavior = resetAnimationBehavior
    return self

func create_6(layoutIndex, name, gdObject, scaleX, scaleY, collidableBehavior):
    if (not J.s_startsWith_1(name, gdObject.name)):
        var animationName = (J.d_toString_0(self.animationInterfaceFactoryInterfaceArray[0]) if (J.jlen(self.animationInterfaceFactoryInterfaceArray) > 0) else "empty")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.put_4(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(name).append_1(" GDObject name: ").append_1(gdObject.name).append_1(" animationInterfaceFactoryInterfaceArray size: ").appendint_1(J.jlen(self.animationInterfaceFactoryInterfaceArray)).append_1(" animationInterfaceFactoryInterfaceArray[0]: ").append_1(animationName)), self, "create", Exception.new().jinit_Exception_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var rectangle = Rectangle.new().jinit_Rectangle_3(PointFactory.getInstance_0().ZERO_ZERO, J.jd2i((J.jtofloat(J.jtofloat(self.layerInfo.getWidth_0()) * scaleX))), J.jd2i((J.jtofloat(J.jtofloat(self.layerInfo.getHeight_0()) * scaleY))))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gdObject.updateScale_2(scaleX, scaleY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gameLayer = GDGameLayer.new().jinit_GDGameLayer_16(NullAnimationFactory.getFactoryInstance_0().getInstance_1(0), self.gameLayerList, self.gameLayerDestroyedList, self.behaviorList, VelocityProperties.new().jinit_VelocityProperties_2(9600, 9600), RemoteInfo.jget_REMOTE_INFO(), self.groupInterface, name, self.animationInterfaceFactoryInterfaceArray, self.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, self.rectangleArrayOfArrays, ViewPosition.getInstanceD_0(), gdObject, self.animationBehaviorFactory.create_0(), self.resetAnimationBehavior)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return gameLayer

