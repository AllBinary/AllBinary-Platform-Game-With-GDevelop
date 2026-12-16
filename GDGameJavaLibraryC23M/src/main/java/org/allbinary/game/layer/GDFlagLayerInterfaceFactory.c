// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDFlagLayerInterfaceFactory.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/animation/NullRotationAnimationFactory.h"
#include "org/allbinary/game/identification/Group.h"
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/graphics/RectangleFactory.h"
#include "org/allbinary/layer/AllBinaryLayer.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/util/ABHashtable.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/game/layer/GDGameLayerFactory.h")
#include "org/allbinary/game/layer/GDGameLayerFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRotationBehaviorFactory.h")
#include "org/allbinary/game/layer/GDRotationBehaviorFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


static GDFlagLayerInterfaceFactory* GDFlagLayerInterfaceFactory_instance;
static const char* GDFlagLayerInterfaceFactory_NAME = "GDFlagLayerInterfaceFactory";




void GDFlagLayerInterfaceFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDFlagLayerInterfaceFactory_instance = GDFlagLayerInterfaceFactory_new();
}

void GDFlagLayerInterfaceFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDFlagLayerInterfaceFactory", nullptr);
    java_register_method("GDFlagLayerInterfaceFactory", "<new>", (void*) GDFlagLayerInterfaceFactory_new);
    java_register_method("GDFlagLayerInterfaceFactory", "getNextInstance", (void*) GDFlagLayerInterfaceFactory_getNextInstance);
    java_register_method("GDFlagLayerInterfaceFactory", "getNextInstance(ABHashtable|int|int|int|)", (void*) GDFlagLayerInterfaceFactory_getNextInstance);
    java_register_method("GDFlagLayerInterfaceFactory", "getNextInstance@5", (void*) GDFlagLayerInterfaceFactory_getNextInstance);
}

static void GDFlagLayerInterfaceFactory_initFields(GDFlagLayerInterfaceFactory* this) {
    this->logUtil = LogUtil_getInstance();
    this->index = 0;
}


GDFlagLayerInterfaceFactory* GDFlagLayerInterfaceFactory_getInstance(void) {
    GDFlagLayerInterfaceFactory_staticInit();
        return (GDFlagLayerInterfaceFactory_staticInit(), GDFlagLayerInterfaceFactory_instance);
}


void GDFlagLayerInterfaceFactory_init(GDFlagLayerInterfaceFactory* this) {
    GDFlagLayerInterfaceFactory_register();
    GDFlagLayerInterfaceFactory_staticInit();
    GDFlagLayerInterfaceFactory_initFields(this);
}

GDFlagLayerInterfaceFactory* GDFlagLayerInterfaceFactory_new(void) {
    GDFlagLayerInterfaceFactory* this = java_object_alloc(sizeof(GDFlagLayerInterfaceFactory), "GDFlagLayerInterfaceFactory");
    GDFlagLayerInterfaceFactory_init(this);
    return this;
}


// throws Exception
AllBinaryLayer* GDFlagLayerInterfaceFactory_getNextInstance(GDFlagLayerInterfaceFactory* this, ABHashtable* hashtable, int32_t x, int32_t y, int32_t z) {
        BasicArrayList* gameLayerList = BasicArrayListD_new();
        BasicArrayList* gameLayerDestroyedList = BasicArrayListD_new();
        BasicArrayList* behaviorList = BasicArrayListD_new();
        Group** groupInterface = ((Group**) java_array_from(sizeof(Group*), sizeof((Group*[]){  }) / sizeof(Group*), (Group*[]){  }));
        AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray = ((AnimationInterfaceFactoryInterface**) java_array_from(sizeof(AnimationInterfaceFactoryInterface*), sizeof((AnimationInterfaceFactoryInterface*[]){ NullRotationAnimationFactory_getFactoryInstance() }) / sizeof(AnimationInterfaceFactoryInterface*), (AnimationInterfaceFactoryInterface*[]){ NullRotationAnimationFactory_getFactoryInstance() }));
        BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray = ((BasicAnimationInterfaceFactoryInterface**) java_array_from(sizeof(BasicAnimationInterfaceFactoryInterface*), sizeof((BasicAnimationInterfaceFactoryInterface*[]){ NullRotationAnimationFactory_getFactoryInstance() }) / sizeof(BasicAnimationInterfaceFactoryInterface*), (BasicAnimationInterfaceFactoryInterface*[]){ NullRotationAnimationFactory_getFactoryInstance() }));
        Rectangle* layerInfo = (RectangleFactory_staticInit(), RectangleFactory_SINGLETON);
        Rectangle*** rectangleArrayOfArrays = (RectangleFactory_staticInit(), RectangleFactory_ARRAY_OF_ARRAYS);
        GDGameLayerFactory* gameLayerFactory = GDGameLayerFactory_new(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory_getInstance(), false);
        GDObject* gdObject = GDObject_new(0, 0, GDFlagLayerInterfaceFactory_NAME, StringUtil_getInstance()->EMPTY_STRING);
        ({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_set)) java_virtual_method(c23_receiver, "set", "set(String|int|int|int|)", (void*) &GDObject_set))(c23_receiver, StringUtil_getInstance()->EMPTY_STRING, x, y, z); });
        GDGameLayer* layer = ({ void* c23_receiver = (void*) (gameLayerFactory); ((typeof(&GDGameLayerFactory_create)) java_virtual_method(c23_receiver, "create", "create(int|String|GDObject|float|float|GDConditionWithGroupActions|)", (void*) &GDGameLayerFactory_create))(c23_receiver, -1, GDFlagLayerInterfaceFactory_NAME, gdObject, 0.0f, 0.0f, GDConditionWithGroupActions_new()); });
        ({ void* c23_receiver = (void*) (layer); ((typeof(&CollidableDestroyableDamageableLayer_setAllBinaryGameLayerManager)) java_virtual_method(c23_receiver, "setAllBinaryGameLayerManager", "setAllBinaryGameLayerManager(AllBinaryGameLayerManager|)", (void*) &CollidableDestroyableDamageableLayer_setAllBinaryGameLayerManager))(c23_receiver, ((AllBinaryGameLayerManager*) Hashtable_get(hashtable, (AllBinaryGameLayerManager_staticInit(), AllBinaryGameLayerManager_ID)))); });
        return layer;
}

