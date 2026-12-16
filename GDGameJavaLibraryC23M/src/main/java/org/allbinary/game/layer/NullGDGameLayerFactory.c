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



void NullGDGameLayerFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY = NullGDGameLayerFactory_new();
}

void NullGDGameLayerFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("NullGDGameLayerFactory", "GDGameLayerFactory");
    java_register_method("NullGDGameLayerFactory", "<new>", (void*) NullGDGameLayerFactory_new);
    java_register_method("NullGDGameLayerFactory", "create", (void*) NullGDGameLayerFactory_create);
    java_register_method("NullGDGameLayerFactory", "create(GDObject|)", (void*) NullGDGameLayerFactory_create);
    java_register_method("NullGDGameLayerFactory", "create@2", (void*) NullGDGameLayerFactory_create);
}


void NullGDGameLayerFactory_init(NullGDGameLayerFactory* this) {
    NullGDGameLayerFactory_register();
    NullGDGameLayerFactory_staticInit();
        GDGameLayerFactory_init(&this->base, ({ void* c23_receiver = (void*) (BasicArrayListUtil_getInstance()); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); }), ({ void* c23_receiver = (void*) (BasicArrayListUtil_getInstance()); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); }), GroupFactory_getInstance()->NULL_GROUP_ARRAY, ({ void* c23_receiver = (void*) (BasicArrayListUtil_getInstance()); ((typeof(&BasicArrayListUtil_getImmutableInstance)) java_virtual_method(c23_receiver, "getImmutableInstance", "getImmutableInstance()", (void*) &BasicArrayListUtil_getImmutableInstance))(c23_receiver); }), ((AnimationInterfaceFactoryInterface**) java_array_from(sizeof(AnimationInterfaceFactoryInterface*), sizeof((AnimationInterfaceFactoryInterface*[]){ NullRotationAnimationFactory_getFactoryInstance() }) / sizeof(AnimationInterfaceFactoryInterface*), (AnimationInterfaceFactoryInterface*[]){ NullRotationAnimationFactory_getFactoryInstance() })), ((BasicAnimationInterfaceFactoryInterface**) java_array_from(sizeof(BasicAnimationInterfaceFactoryInterface*), sizeof((BasicAnimationInterfaceFactoryInterface*[]){ NullRotationAnimationFactory_getFactoryInstance() }) / sizeof(BasicAnimationInterfaceFactoryInterface*), (BasicAnimationInterfaceFactoryInterface*[]){ NullRotationAnimationFactory_getFactoryInstance() })), (RectangleFactory_staticInit(), RectangleFactory_SINGLETON), (RectangleFactory_staticInit(), RectangleFactory_ARRAY_OF_ARRAYS), GDRotationBehaviorFactory_getInstance(), false);
}

NullGDGameLayerFactory* NullGDGameLayerFactory_new(void) {
    NullGDGameLayerFactory* this = java_object_alloc(sizeof(NullGDGameLayerFactory), "NullGDGameLayerFactory");
    NullGDGameLayerFactory_init(this);
    return this;
}


GDGameLayer* NullGDGameLayerFactory_create(NullGDGameLayerFactory* this, GDObject* gdObject) {
        java_throw(java_exception_new("RuntimeException", ""));
}

