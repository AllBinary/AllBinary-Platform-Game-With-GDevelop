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





void GDGameLayerFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameLayerFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameLayerFactory", nullptr);
    java_register_method("GDGameLayerFactory", "create", (void*) GDGameLayerFactory_create);
    java_register_method("GDGameLayerFactory", "create(int|String|GDObject|float|float|GDConditionWithGroupActions|)", (void*) GDGameLayerFactory_create);
    java_register_method("GDGameLayerFactory", "create@7", (void*) GDGameLayerFactory_create);
}

static void GDGameLayerFactory_initFields(GDGameLayerFactory* this) {
    this->logUtil = LogUtil_getInstance();
    
    
    
    
    
    
    
    
    
    
}


void GDGameLayerFactory_init(GDGameLayerFactory* this, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, Group** groupInterface, BasicArrayList* behaviorList, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior) {
    GDGameLayerFactory_register();
    GDGameLayerFactory_staticInit();
    GDGameLayerFactory_initFields(this);
        this->groupInterface = groupInterface;
        this->behaviorList = behaviorList;
        this->animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray;
        this->proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray;
        this->layerInfo = layerInfo;
        this->rectangleArrayOfArrays = rectangleArrayOfArrays;
        this->animationBehaviorFactory = animationBehaviorFactory;
        this->gameLayerList = gameLayerList;
        this->gameLayerDestroyedList = gameLayerDestroyedList;
        this->resetAnimationBehavior = resetAnimationBehavior;
}

GDGameLayerFactory* GDGameLayerFactory_new(BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, Group** groupInterface, BasicArrayList* behaviorList, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior) {
    GDGameLayerFactory* this = java_object_alloc(sizeof(GDGameLayerFactory), "GDGameLayerFactory");
    GDGameLayerFactory_init(this, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior);
    return this;
}


// throws Exception
GDGameLayer* GDGameLayerFactory_create(GDGameLayerFactory* this, int32_t layoutIndex, const char* name, GDObject* gdObject, float scaleX, float scaleY, GDConditionWithGroupActions* collidableBehavior) {
        if (!(strncmp(name, gdObject->name, strlen(gdObject->name)) == 0)) {
            const char* animationName = (java_array_length(this->animationInterfaceFactoryInterfaceArray) > 0 ? java_string_of(this->animationInterfaceFactoryInterfaceArray[0]) : "empty");
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, java_string_of(({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (StringMaker_new()); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, name); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " GDObject name: "); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, gdObject->name); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " animationInterfaceFactoryInterfaceArray size: "); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, java_array_length(this->animationInterfaceFactoryInterfaceArray)); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " animationInterfaceFactoryInterfaceArray[0]: "); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, animationName); })), this, "create", java_exception_new("Exception", "")); });
        }
        Rectangle* rectangle = Rectangle_new(PointFactory_getInstance()->ZERO_ZERO, ((int32_t) (((float) ({ void* c23_receiver = (void*) (this->layerInfo); ((typeof(&Rectangle_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Rectangle_getWidth))(c23_receiver); })) * scaleX)), ((int32_t) (((float) ({ void* c23_receiver = (void*) (this->layerInfo); ((typeof(&Rectangle_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Rectangle_getHeight))(c23_receiver); })) * scaleY)));
        ({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_updateScale)) java_virtual_method(c23_receiver, "updateScale", "updateScale(float|float|)", (void*) &GDObject_updateScale))(c23_receiver, scaleX, scaleY); });
        GDGameLayer* gameLayer = GDGameLayer_new(({ void* c23_receiver = (void*) (NullAnimationFactory_getFactoryInstance()); ((typeof(&NullAnimationFactory_getInstance)) java_virtual_method(c23_receiver, "getInstance", "getInstance(int|)", (void*) &NullAnimationFactory_getInstance))(c23_receiver, 0); }), this->gameLayerList, this->gameLayerDestroyedList, this->behaviorList, VelocityProperties_new(9600, 9600), (RemoteInfo_staticInit(), RemoteInfo_REMOTE_INFO), this->groupInterface, name, this->animationInterfaceFactoryInterfaceArray, this->proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this->rectangleArrayOfArrays, ViewPosition_getInstanceD(), gdObject, ({ void* c23_receiver = (void*) (this->animationBehaviorFactory); ((typeof(&GDAnimationBehaviorBaseFactory_create)) java_virtual_method(c23_receiver, "create", "create()", (void*) &GDAnimationBehaviorBaseFactory_create))(c23_receiver); }), this->resetAnimationBehavior);
        return gameLayer;
}

