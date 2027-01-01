// Generated Code Do Not Modify
#include "org/allbinary/game/layer/NullGDGameLayerFactory.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/NullRotationAnimationFactory.h"
#include "org/allbinary/game/identification/GroupFactory.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/graphics/RectangleFactory.h"
#include "org/allbinary/util/BasicArrayListUtil.h"
#if __has_include("org/allbinary/game/layer/GDGameLayerFactory.h")
#include "org/allbinary/game/layer/GDGameLayerFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRotationBehaviorFactory.h")
#include "org/allbinary/game/layer/GDRotationBehaviorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayListUtil.h")
#include "org/allbinary/util/BasicArrayListUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayListUtil.h")
#include "org/allbinary/util/BasicArrayListUtil.h"
#endif
#if __has_include("org/allbinary/game/identification/GroupFactory.h")
#include "org/allbinary/game/identification/GroupFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayListUtil.h")
#include "org/allbinary/util/BasicArrayListUtil.h"
#endif


NullGDGameLayerFactory* NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY;
JAVA_REFS_OF(NullGDGameLayerFactory, &GDGameLayerFactory_refs, -1);




static void NullGDGameLayerFactory_staticInitBody(void) {
    GDGameLayerFactory_staticInit();
    J_S(J_SET(NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY, J_X(NullGDGameLayerFactory_new())));
}

void NullGDGameLayerFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.NullGDGameLayerFactory", NullGDGameLayerFactory_staticInitBody);
}

void NullGDGameLayerFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("NullGDGameLayerFactory", "GDGameLayerFactory");
    java_register_class_name("NullGDGameLayerFactory", "org.allbinary.game.layer.NullGDGameLayerFactory");
    java_register_method("NullGDGameLayerFactory", "<new>", (void*) NullGDGameLayerFactory_new);
    java_register_method("NullGDGameLayerFactory", "create", (void*) NullGDGameLayerFactory_create);
    java_register_method("NullGDGameLayerFactory", "create(GDObject|)", (void*) NullGDGameLayerFactory_create);
    java_register_method("NullGDGameLayerFactory", "create@2", (void*) NullGDGameLayerFactory_create);
    registered = true;
}


void NullGDGameLayerFactory_init(NullGDGameLayerFactory* this) {
    NullGDGameLayerFactory_register();
    NullGDGameLayerFactory_staticInit();
        J_S(GDGameLayerFactory_init(&this->base, J_X(({ void* c23_receiver = (void*) (J_X(BasicArrayListUtil_getInstance())); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (J_X(BasicArrayListUtil_getInstance())); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); })), J_L(J_X(GroupFactory_getInstance())->NULL_GROUP_ARRAY), J_X(({ void* c23_receiver = (void*) (J_X(BasicArrayListUtil_getInstance())); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); })), J_X(((AnimationInterfaceFactoryInterface**) JAVA_ARRAY_FROM(AnimationInterfaceFactoryInterface*, 1, (AnimationInterfaceFactoryInterface*[]){ J_X(NullRotationAnimationFactory_getFactoryInstance()) }))), J_X(((BasicAnimationInterfaceFactoryInterface**) JAVA_ARRAY_FROM(BasicAnimationInterfaceFactoryInterface*, 1, (BasicAnimationInterfaceFactoryInterface*[]){ J_X(NullRotationAnimationFactory_getFactoryInstance()) }))), J_LS(RectangleFactory_staticInit(), RectangleFactory_SINGLETON), J_LS(RectangleFactory_staticInit(), RectangleFactory_ARRAY_OF_ARRAYS), J_X(GDRotationBehaviorFactory_getInstance()), false));
}

NullGDGameLayerFactory* NullGDGameLayerFactory_new(void) {
    NullGDGameLayerFactory* this = JAVA_NEW(NullGDGameLayerFactory);
    NullGDGameLayerFactory_init(this);
    return this;
}


GDGameLayer* NullGDGameLayerFactory_create(NullGDGameLayerFactory* this, GDObject* gdObject) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}

