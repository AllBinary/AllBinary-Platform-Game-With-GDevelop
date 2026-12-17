# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name NullGDGameLayerFactory
extends GDGameLayerFactory

const jinterfaces_NullGDGameLayerFactory = " "
const jclassname_NullGDGameLayerFactory = "org.allbinary.game.layer.NullGDGameLayerFactory"
static var NULL_GD_GAME_LAYER_FACTORY = null
static func jget_NULL_GD_GAME_LAYER_FACTORY():
    jclinit_NullGDGameLayerFactory()
    return NULL_GD_GAME_LAYER_FACTORY
static func jset_NULL_GD_GAME_LAYER_FACTORY(value):
    jclinit_NullGDGameLayerFactory()
    NULL_GD_GAME_LAYER_FACTORY = value
    return value

static var jclinitstate_NullGDGameLayerFactory = false
static func jclinit_NullGDGameLayerFactory():
    if jclinitstate_NullGDGameLayerFactory:
        return
    jclinitstate_NullGDGameLayerFactory = true
    NULL_GD_GAME_LAYER_FACTORY = NullGDGameLayerFactory.new().jinit_NullGDGameLayerFactory_0()

func jfields_NullGDGameLayerFactory():
    return self

func jinit_NullGDGameLayerFactory_0():
    jclinit_NullGDGameLayerFactory()
    super.jinit_GDGameLayerFactory_10(BasicArrayListUtil.getInstance_0().getImmutableInstance_0(), BasicArrayListUtil.getInstance_0().getImmutableInstance_0(), GroupFactory.getInstance_0().NULL_GROUP_ARRAY, BasicArrayListUtil.getInstance_0().getImmutableInstance_0(), [NullRotationAnimationFactory.getFactoryInstance_0()], [NullRotationAnimationFactory.getFactoryInstance_0()], RectangleFactory.jget_SINGLETON(), RectangleFactory.jget_ARRAY_OF_ARRAYS(), GDRotationBehaviorFactory.getInstance_0(), false)
    self.jfields_NullGDGameLayerFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func create_1(gdObject):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

