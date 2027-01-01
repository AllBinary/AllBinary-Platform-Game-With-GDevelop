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
JAVA_REFS_OF(GDFlagLayerInterfaceFactory, nullptr, JAVA_FIELD_OFFSET(GDFlagLayerInterfaceFactory, logUtil), JAVA_FIELD_OFFSET(GDFlagLayerInterfaceFactory, index), -1);





static void GDFlagLayerInterfaceFactory_staticInitBody(void) {
    J_S(J_SET(GDFlagLayerInterfaceFactory_instance, J_X(GDFlagLayerInterfaceFactory_new())));
}

void GDFlagLayerInterfaceFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDFlagLayerInterfaceFactory", GDFlagLayerInterfaceFactory_staticInitBody);
}

void GDFlagLayerInterfaceFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDFlagLayerInterfaceFactory", nullptr);
    java_register_class_name("GDFlagLayerInterfaceFactory", "org.allbinary.game.layer.GDFlagLayerInterfaceFactory");
    java_register_interfaces("GDFlagLayerInterfaceFactory", " LayerInterfaceFactoryInterface ");
    java_register_method("GDFlagLayerInterfaceFactory", "<new>", (void*) GDFlagLayerInterfaceFactory_new);
    java_register_method("GDFlagLayerInterfaceFactory", "getNextInstance", (void*) GDFlagLayerInterfaceFactory_getNextInstance);
    java_register_method("GDFlagLayerInterfaceFactory", "getNextInstance(ABHashtable|int|int|int|)", (void*) GDFlagLayerInterfaceFactory_getNextInstance);
    java_register_method("GDFlagLayerInterfaceFactory", "getNextInstance@5", (void*) GDFlagLayerInterfaceFactory_getNextInstance);
    registered = true;
}

static void GDFlagLayerInterfaceFactory_initFields(GDFlagLayerInterfaceFactory* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->index, 0));
}


GDFlagLayerInterfaceFactory* GDFlagLayerInterfaceFactory_getInstance(void) {
    GDFlagLayerInterfaceFactory_staticInit();
        return J_X(J_LS(GDFlagLayerInterfaceFactory_staticInit(), GDFlagLayerInterfaceFactory_instance));
}


void GDFlagLayerInterfaceFactory_init(GDFlagLayerInterfaceFactory* this) {
    GDFlagLayerInterfaceFactory_register();
    GDFlagLayerInterfaceFactory_staticInit();
    GDFlagLayerInterfaceFactory_initFields(this);
}

GDFlagLayerInterfaceFactory* GDFlagLayerInterfaceFactory_new(void) {
    GDFlagLayerInterfaceFactory* this = JAVA_NEW(GDFlagLayerInterfaceFactory);
    GDFlagLayerInterfaceFactory_init(this);
    return this;
}


// throws Exception
AllBinaryLayer* GDFlagLayerInterfaceFactory_getNextInstance(GDFlagLayerInterfaceFactory* this, ABHashtable* hashtable, int32_t x, int32_t y, int32_t z) {
        J_VAR(BasicArrayList*, gameLayerList, J_X(BasicArrayListD_new()));
        J_VAR(BasicArrayList*, gameLayerDestroyedList, J_X(BasicArrayListD_new()));
        J_VAR(BasicArrayList*, behaviorList, J_X(BasicArrayListD_new()));
        J_VAR(Group**, groupInterface, J_X(((Group**) JAVA_ARRAY_NEW(Group*, 0))));
        J_VAR(AnimationInterfaceFactoryInterface**, animationInterfaceFactoryInterfaceArray, J_X(((AnimationInterfaceFactoryInterface**) JAVA_ARRAY_FROM(AnimationInterfaceFactoryInterface*, 1, (AnimationInterfaceFactoryInterface*[]){ J_X(NullRotationAnimationFactory_getFactoryInstance()) }))));
        J_VAR(BasicAnimationInterfaceFactoryInterface**, proceduralAnimationInterfaceFactoryInterfaceArray, J_X(((BasicAnimationInterfaceFactoryInterface**) JAVA_ARRAY_FROM(BasicAnimationInterfaceFactoryInterface*, 1, (BasicAnimationInterfaceFactoryInterface*[]){ J_X(NullRotationAnimationFactory_getFactoryInstance()) }))));
        J_VAR(Rectangle*, layerInfo, J_LS(RectangleFactory_staticInit(), RectangleFactory_SINGLETON));
        J_VAR(Rectangle***, rectangleArrayOfArrays, J_LS(RectangleFactory_staticInit(), RectangleFactory_ARRAY_OF_ARRAYS));
        J_VAR(GDGameLayerFactory*, gameLayerFactory, J_X(({ GDGameLayerFactory_staticInit(); GDGameLayerFactory_new(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, J_X(GDRotationBehaviorFactory_getInstance()), false); })));
        J_VAR(GDObject*, gdObject, J_X(({ GDObject_staticInit(); GDObject_new(0, 0, J_F(GDFlagLayerInterfaceFactory_NAME), J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)); })));
        J_S(GDObject_set(gdObject, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING), x, y, z));
        J_VAR(GDGameLayer*, layer, J_X(({ void* c23_receiver = (void*) (gameLayerFactory); ((typeof(&GDGameLayerFactory_create)) java_virtual_method(c23_receiver, "create", "create(int|String|GDObject|float|float|GDConditionWithGroupActions|)", (void*) &GDGameLayerFactory_create))(c23_receiver, -1, J_F(GDFlagLayerInterfaceFactory_NAME), gdObject, 0.0f, 0.0f, J_X(GDConditionWithGroupActions_new())); })));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&CollidableDestroyableDamageableLayer_setAllBinaryGameLayerManager)) java_virtual_method(c23_receiver, "setAllBinaryGameLayerManager", "setAllBinaryGameLayerManager(AllBinaryGameLayerManager|)", (void*) &CollidableDestroyableDamageableLayer_setAllBinaryGameLayerManager))(c23_receiver, J_X(((AllBinaryGameLayerManager*) J_X(({ void* c23_receiver = (void*) (hashtable); ((typeof(&ABHashtable_get)) java_virtual_method(c23_receiver, "get", "get(Any|)", (void*) &ABHashtable_get))(c23_receiver, J_X(JAVA_BOX(J_LS(AllBinaryGameLayerManager_staticInit(), AllBinaryGameLayerManager_ID)))); }))))); }));
        return J_X(layer);
}

