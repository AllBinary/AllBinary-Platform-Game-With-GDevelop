# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDAnimationBehaviorBase
extends JObject

const jinterfaces_GDAnimationBehaviorBase = " "
const jclassname_GDAnimationBehaviorBase = "org.allbinary.game.layer.GDAnimationBehaviorBase"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_GDAnimationBehaviorBase()
    return instance
static func jset_instance(value):
    jclinit_GDAnimationBehaviorBase()
    instance = value
    return value

static var jclinitstate_GDAnimationBehaviorBase = false
static func jclinit_GDAnimationBehaviorBase():
    if jclinitstate_GDAnimationBehaviorBase:
        return
    jclinitstate_GDAnimationBehaviorBase = true
    instance = GDAnimationBehaviorBase.new().jinit_GDAnimationBehaviorBase_0()

func jfields_GDAnimationBehaviorBase():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GDAnimationBehaviorBase_0():
    jclinit_GDAnimationBehaviorBase()
    super.jinit_JObject_0()
    self.jfields_GDAnimationBehaviorBase()
    return self

static func getInstance_0():
    jclinit_GDAnimationBehaviorBase()
    return GDAnimationBehaviorBase.instance

func init_2(gdObject, animationInterfaceFactoryInterfaceArray):
    var size = J.jlen(animationInterfaceFactoryInterfaceArray)
    var initIndexedAnimationInterfaceArray = J.jnewarray(size, null)
    if true:
        var index = 0
        while (index < size):
            while true:
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index].getInstance_1(J.d_hashCode_0(gdObject))
                if JThrowable.any_pending and JThrowable.pending != null: break
                break
            if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var e = JThrowable.take()
                var commonStrings = CommonStrings.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.logUtil.put_4(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(J.d_toString_0(animationInterfaceFactoryInterfaceArray[index])).append_1(" index: ").appendint_1(index)), self, commonStrings.CONSTRUCTOR, e)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.logUtil.put_4(J.d_toString_0(gdObject), self, commonStrings.CONSTRUCTOR, e)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return initIndexedAnimationInterfaceArray

func setAnimationArray_1(rotationAnimationInterfaceArray):
    pass

func add_1(gameLayer):
    pass

func set_2(gameLayer, gdObject):
    pass

func setRotation_2(gameLayer, angleAdjustment):
    pass

func animate_3(gdObject, initIndexedAnimationInterfaceArray, timeDelta):
    pass

func toString_2(gdObject, stringBuffer):
    pass

