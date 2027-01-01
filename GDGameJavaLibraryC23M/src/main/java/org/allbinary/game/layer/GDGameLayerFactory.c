// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDGameLayerFactory.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/NullAnimationFactory.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/game/identification/Group.h"
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#include "org/allbinary/game/multiplayer/layer/RemoteInfo.h"
#include "org/allbinary/game/physics/velocity/VelocityProperties.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/view/ViewPosition.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/animation/AnimationInterfaceFactoryInterface.h")
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/graphics/PointFactory.h")
#include "org/allbinary/graphics/PointFactory.h"
#endif
#if __has_include("org/allbinary/animation/NullAnimationFactory.h")
#include "org/allbinary/animation/NullAnimationFactory.h"
#endif


JAVA_REFS_OF(GDGameLayerFactory, nullptr, JAVA_FIELD_OFFSET(GDGameLayerFactory, logUtil), JAVA_FIELD_OFFSET(GDGameLayerFactory, behaviorList), JAVA_FIELD_OFFSET(GDGameLayerFactory, groupInterface), JAVA_FIELD_OFFSET(GDGameLayerFactory, animationInterfaceFactoryInterfaceArray), JAVA_FIELD_OFFSET(GDGameLayerFactory, proceduralAnimationInterfaceFactoryInterfaceArray), JAVA_FIELD_OFFSET(GDGameLayerFactory, layerInfo), JAVA_FIELD_OFFSET(GDGameLayerFactory, rectangleArrayOfArrays), JAVA_FIELD_OFFSET(GDGameLayerFactory, animationBehaviorFactory), JAVA_FIELD_OFFSET(GDGameLayerFactory, gameLayerList), JAVA_FIELD_OFFSET(GDGameLayerFactory, gameLayerDestroyedList), JAVA_FIELD_OFFSET(GDGameLayerFactory, resetAnimationBehavior), -1);




static void GDGameLayerFactory_staticInitBody(void) {
}

void GDGameLayerFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDGameLayerFactory", GDGameLayerFactory_staticInitBody);
}

void GDGameLayerFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameLayerFactory", nullptr);
    java_register_class_name("GDGameLayerFactory", "org.allbinary.game.layer.GDGameLayerFactory");
    java_register_method("GDGameLayerFactory", "create", (void*) GDGameLayerFactory_create);
    java_register_method("GDGameLayerFactory", "create(int|String|GDObject|float|float|GDConditionWithGroupActions|)", (void*) GDGameLayerFactory_create);
    java_register_method("GDGameLayerFactory", "create@7", (void*) GDGameLayerFactory_create);
    registered = true;
}

static void GDGameLayerFactory_initFields(GDGameLayerFactory* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    
    
    
    
    
    
    
    
    
    
}


void GDGameLayerFactory_init(GDGameLayerFactory* this, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, Group** groupInterface, BasicArrayList* behaviorList, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior) {
    GDGameLayerFactory_register();
    GDGameLayerFactory_staticInit();
    GDGameLayerFactory_initFields(this);
        J_S(J_SET(this->groupInterface, groupInterface));
        J_S(J_SET(this->behaviorList, behaviorList));
        J_S(J_SET(this->animationInterfaceFactoryInterfaceArray, animationInterfaceFactoryInterfaceArray));
        J_S(J_SET(this->proceduralAnimationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray));
        J_S(J_SET(this->layerInfo, layerInfo));
        J_S(J_SET(this->rectangleArrayOfArrays, rectangleArrayOfArrays));
        J_S(J_SET(this->animationBehaviorFactory, animationBehaviorFactory));
        J_S(J_SET(this->gameLayerList, gameLayerList));
        J_S(J_SET(this->gameLayerDestroyedList, gameLayerDestroyedList));
        J_S(J_SET(this->resetAnimationBehavior, resetAnimationBehavior));
}

GDGameLayerFactory* GDGameLayerFactory_new(BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, Group** groupInterface, BasicArrayList* behaviorList, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior) {
    GDGameLayerFactory* this = JAVA_NEW(GDGameLayerFactory);
    GDGameLayerFactory_init(this, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior);
    return this;
}


// throws Exception
GDGameLayer* GDGameLayerFactory_create(GDGameLayerFactory* this, int32_t layoutIndex, const char* name, GDObject* gdObject, float scaleX, float scaleY, GDConditionWithGroupActions* collidableBehavior) {
        if (J_X(!J_X(java_string_startsWith(name, J_F(gdObject->name))))) {
            J_VAR(const char*, animationName, J_X((J_X(J_X(java_array_length(J_F(this->animationInterfaceFactoryInterfaceArray))) > 0) ? J_X(java_to_string(J_L((*JAVA_AT(J_F(this->animationInterfaceFactoryInterfaceArray), 0))))) : "empty")));
            J_S(({ auto jo1 = J_X(J_X(java_to_string(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(StringMaker_new())); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, name); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " GDObject name: "); }))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(gdObject->name)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " animationInterfaceFactoryInterfaceArray size: "); }))); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_X(java_array_length(J_F(this->animationInterfaceFactoryInterfaceArray)))); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " animationInterfaceFactoryInterfaceArray[0]: "); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, animationName); }))))); ({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, jo1, this, "create", J_X(java_exception_new("Exception"))); }); }));
        }
        J_VAR(Rectangle*, rectangle, J_X(({ Rectangle_staticInit(); auto jo3 = J_X(J_L(J_X(PointFactory_getInstance())->ZERO_ZERO)); auto jo4 = J_X(J_X(java_double_to_int32((J_X(((float) J_X(({ void* c23_receiver = (void*) (J_F(this->layerInfo)); ((typeof(&Rectangle_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Rectangle_getWidth))(c23_receiver); }))) * scaleX))))); Rectangle_new(jo3, jo4, J_X(java_double_to_int32((J_X(((float) J_X(({ void* c23_receiver = (void*) (J_F(this->layerInfo)); ((typeof(&Rectangle_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Rectangle_getHeight))(c23_receiver); }))) * scaleY))))); })));
        J_S(({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_updateScale)) java_virtual_method(c23_receiver, "updateScale", "updateScale(float|float|)", (void*) &GDObject_updateScale))(c23_receiver, scaleX, scaleY); }));
        J_VAR(GDGameLayer*, gameLayer, J_X(({ GDGameLayer_staticInit(); auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(NullAnimationFactory_getFactoryInstance())); ((typeof(&NullAnimationFactory_getInstance)) java_virtual_method(c23_receiver, "getInstance", "getInstance(int|)", (void*) &NullAnimationFactory_getInstance))(c23_receiver, 0); }))); auto jo6 = J_X(J_X(VelocityProperties_new(9600, 9600))); auto jo7 = J_X(J_X(ViewPosition_getInstanceD())); GDGameLayer_new(jo5, J_F(this->gameLayerList), J_F(this->gameLayerDestroyedList), J_F(this->behaviorList), jo6, J_LS(RemoteInfo_staticInit(), RemoteInfo_REMOTE_INFO), J_F(this->groupInterface), name, J_F(this->animationInterfaceFactoryInterfaceArray), J_F(this->proceduralAnimationInterfaceFactoryInterfaceArray), rectangle, J_F(this->rectangleArrayOfArrays), jo7, gdObject, J_X(({ void* c23_receiver = (void*) (J_F(this->animationBehaviorFactory)); ((typeof(&GDAnimationBehaviorBaseFactory_create)) java_virtual_method(c23_receiver, "create", "create()", (void*) &GDAnimationBehaviorBaseFactory_create))(c23_receiver); })), J_F(this->resetAnimationBehavior)); })));
        return J_X(gameLayer);
}

