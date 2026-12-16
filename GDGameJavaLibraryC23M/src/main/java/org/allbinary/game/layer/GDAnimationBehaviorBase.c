// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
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
#if __has_include("org/allbinary/animation/AnimationInterfaceFactoryInterface.h")
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#endif


static GDAnimationBehaviorBase* GDAnimationBehaviorBase_instance;









void GDAnimationBehaviorBase_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDAnimationBehaviorBase_instance = GDAnimationBehaviorBase_new();
}

void GDAnimationBehaviorBase_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDAnimationBehaviorBase", nullptr);
    java_register_method("GDAnimationBehaviorBase", "<new>", (void*) GDAnimationBehaviorBase_new);
    java_register_method("GDAnimationBehaviorBase", "init", (void*) GDAnimationBehaviorBase_initMethod);
    java_register_method("GDAnimationBehaviorBase", "init(GDObject|AnimationInterfaceFactoryInterface[]|)", (void*) GDAnimationBehaviorBase_initMethod);
    java_register_method("GDAnimationBehaviorBase", "init@3", (void*) GDAnimationBehaviorBase_initMethod);
    java_register_method("GDAnimationBehaviorBase", "setAnimationArray", (void*) GDAnimationBehaviorBase_setAnimationArray);
    java_register_method("GDAnimationBehaviorBase", "setAnimationArray(IndexedAnimation[]|)", (void*) GDAnimationBehaviorBase_setAnimationArray);
    java_register_method("GDAnimationBehaviorBase", "setAnimationArray@2", (void*) GDAnimationBehaviorBase_setAnimationArray);
    java_register_method("GDAnimationBehaviorBase", "add", (void*) GDAnimationBehaviorBase_add);
    java_register_method("GDAnimationBehaviorBase", "add(GDGameLayer|)", (void*) GDAnimationBehaviorBase_add);
    java_register_method("GDAnimationBehaviorBase", "add@2", (void*) GDAnimationBehaviorBase_add);
    java_register_method("GDAnimationBehaviorBase", "set", (void*) GDAnimationBehaviorBase_set);
    java_register_method("GDAnimationBehaviorBase", "set(GDGameLayer|GDObject|)", (void*) GDAnimationBehaviorBase_set);
    java_register_method("GDAnimationBehaviorBase", "set@3", (void*) GDAnimationBehaviorBase_set);
    java_register_method("GDAnimationBehaviorBase", "setRotation", (void*) GDAnimationBehaviorBase_setRotation);
    java_register_method("GDAnimationBehaviorBase", "setRotation(GDGameLayer|short|)", (void*) GDAnimationBehaviorBase_setRotation);
    java_register_method("GDAnimationBehaviorBase", "setRotation@3", (void*) GDAnimationBehaviorBase_setRotation);
    java_register_method("GDAnimationBehaviorBase", "animate", (void*) GDAnimationBehaviorBase_animate);
    java_register_method("GDAnimationBehaviorBase", "animate(GDObject|IndexedAnimation[]|long|)", (void*) GDAnimationBehaviorBase_animate);
    java_register_method("GDAnimationBehaviorBase", "animate@4", (void*) GDAnimationBehaviorBase_animate);
    java_register_method("GDAnimationBehaviorBase", "toString", (void*) GDAnimationBehaviorBase_toString);
    java_register_method("GDAnimationBehaviorBase", "toString(GDObject|StringMaker|)", (void*) GDAnimationBehaviorBase_toString);
    java_register_method("GDAnimationBehaviorBase", "toString@3", (void*) GDAnimationBehaviorBase_toString);
}

static void GDAnimationBehaviorBase_initFields(GDAnimationBehaviorBase* this) {
    this->logUtil = LogUtil_getInstance();
}

void GDAnimationBehaviorBase_init(GDAnimationBehaviorBase* this) {
    GDAnimationBehaviorBase_register();
    GDAnimationBehaviorBase_staticInit();
    GDAnimationBehaviorBase_initFields(this);
}

GDAnimationBehaviorBase* GDAnimationBehaviorBase_new(void) {
    GDAnimationBehaviorBase* this = java_object_alloc(sizeof(GDAnimationBehaviorBase), "GDAnimationBehaviorBase");
    GDAnimationBehaviorBase_init(this);
    return this;
}


GDAnimationBehaviorBase* GDAnimationBehaviorBase_getInstance(void) {
    GDAnimationBehaviorBase_staticInit();
        return (GDAnimationBehaviorBase_staticInit(), GDAnimationBehaviorBase_instance);
}


IndexedAnimation** GDAnimationBehaviorBase_initMethod(GDAnimationBehaviorBase* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray) {
        int32_t size = java_array_length(animationInterfaceFactoryInterfaceArray);
        IndexedAnimation** initIndexedAnimationInterfaceArray = ((IndexedAnimation**) java_array_new(sizeof(IndexedAnimation*), size));
        for (int32_t index = 0; index < size; index++) {
            JAVA_TRY_NAMED(c23_frame_N72106) {
                initIndexedAnimationInterfaceArray[index] = ((IndexedAnimation*) AnimationInterfaceFactoryInterface_getInstance(animationInterfaceFactoryInterfaceArray[index], java_object_hash(gdObject)));
            } JAVA_CATCH(Exception, e) {
                CommonStrings* commonStrings = CommonStrings_getInstance();
                ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, java_string_of(({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (StringMaker_new()); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, java_string_of(animationInterfaceFactoryInterfaceArray[index])); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " index: "); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index); })), this, commonStrings->CONSTRUCTOR, e); });
                ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, java_string_of(gdObject), this, commonStrings->CONSTRUCTOR, e); });
            } JAVA_END_TRY;
        }
        return initIndexedAnimationInterfaceArray;
}


void GDAnimationBehaviorBase_setAnimationArray(GDAnimationBehaviorBase* this, IndexedAnimation** rotationAnimationInterfaceArray) {
}


void GDAnimationBehaviorBase_add(GDAnimationBehaviorBase* this, GDGameLayer* gameLayer) {
}


// throws Exception
void GDAnimationBehaviorBase_set(GDAnimationBehaviorBase* this, GDGameLayer* gameLayer, GDObject* gdObject) {
}


void GDAnimationBehaviorBase_setRotation(GDAnimationBehaviorBase* this, GDGameLayer* gameLayer, int16_t angleAdjustment) {
}


void GDAnimationBehaviorBase_animate(GDAnimationBehaviorBase* this, GDObject* gdObject, IndexedAnimation** initIndexedAnimationInterfaceArray, int64_t timeDelta) {
}


void GDAnimationBehaviorBase_toString(GDAnimationBehaviorBase* this, GDObject* gdObject, StringMaker* stringBuffer) {
}

