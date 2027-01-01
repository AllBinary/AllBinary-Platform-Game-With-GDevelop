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
        while ((index < size)):
            while true:
                var jrN109350 = animationInterfaceFactoryInterfaceArray[index]
                var jcN109372 = J.d_hashCode_0(gdObject)
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN109343 = jrN109350.getInstance_1(jcN109372)
                if jexc_pending[0] and JThrowable.pending != null: break
                initIndexedAnimationInterfaceArray[index] = jcN109343
                if jexc_pending[0] and JThrowable.pending != null: break
                break
            if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var e = JThrowable.take()
                var commonStrings = CommonStrings.getInstance_0()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN109518 = StringMaker.new().jinit_StringMaker_0()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN109532 = J.d_toString_0(animationInterfaceFactoryInterfaceArray[index])
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN109497 = jcN109518.append_1(jcN109532).append_1(" index: ").appendint_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN109490 = J.d_toString_0(jcN109497)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                self.logUtil.put_4(jcN109490, self, commonStrings.CONSTRUCTOR, e)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN109636 = J.d_toString_0(gdObject)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                self.logUtil.put_4(jcN109636, self, commonStrings.CONSTRUCTOR, e)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return initIndexedAnimationInterfaceArray

func setAnimationArray_1(rotationAnimationInterfaceArray):
    pass

func hasFocus_0():
    return false

func setFocus_1(focused):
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

