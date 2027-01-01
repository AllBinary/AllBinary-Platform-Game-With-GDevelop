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
JAVA_REFS_OF(GDAnimationBehaviorBase, nullptr, JAVA_FIELD_OFFSET(GDAnimationBehaviorBase, logUtil), -1);












static void GDAnimationBehaviorBase_staticInitBody(void) {
    J_S(J_SET(GDAnimationBehaviorBase_instance, J_X(GDAnimationBehaviorBase_new())));
}

void GDAnimationBehaviorBase_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDAnimationBehaviorBase", GDAnimationBehaviorBase_staticInitBody);
}

void GDAnimationBehaviorBase_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDAnimationBehaviorBase", nullptr);
    java_register_class_name("GDAnimationBehaviorBase", "org.allbinary.game.layer.GDAnimationBehaviorBase");
    java_register_method("GDAnimationBehaviorBase", "<new>", (void*) GDAnimationBehaviorBase_new);
    java_register_method("GDAnimationBehaviorBase", "init", (void*) GDAnimationBehaviorBase_initMethod);
    java_register_method("GDAnimationBehaviorBase", "init(GDObject|AnimationInterfaceFactoryInterface[]|)", (void*) GDAnimationBehaviorBase_initMethod);
    java_register_method("GDAnimationBehaviorBase", "init@3", (void*) GDAnimationBehaviorBase_initMethod);
    java_register_method("GDAnimationBehaviorBase", "setAnimationArray", (void*) GDAnimationBehaviorBase_setAnimationArray);
    java_register_method("GDAnimationBehaviorBase", "setAnimationArray(IndexedAnimation[]|)", (void*) GDAnimationBehaviorBase_setAnimationArray);
    java_register_method("GDAnimationBehaviorBase", "setAnimationArray@2", (void*) GDAnimationBehaviorBase_setAnimationArray);
    java_register_method("GDAnimationBehaviorBase", "hasFocus", (void*) GDAnimationBehaviorBase_hasFocus);
    java_register_method("GDAnimationBehaviorBase", "hasFocus()", (void*) GDAnimationBehaviorBase_hasFocus);
    java_register_method("GDAnimationBehaviorBase", "hasFocus@1", (void*) GDAnimationBehaviorBase_hasFocus);
    java_register_method("GDAnimationBehaviorBase", "setFocus", (void*) GDAnimationBehaviorBase_setFocus);
    java_register_method("GDAnimationBehaviorBase", "setFocus(boolean|)", (void*) GDAnimationBehaviorBase_setFocus);
    java_register_method("GDAnimationBehaviorBase", "setFocus@2", (void*) GDAnimationBehaviorBase_setFocus);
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
    registered = true;
}

static void GDAnimationBehaviorBase_initFields(GDAnimationBehaviorBase* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
}

void GDAnimationBehaviorBase_init(GDAnimationBehaviorBase* this) {
    GDAnimationBehaviorBase_register();
    GDAnimationBehaviorBase_staticInit();
    GDAnimationBehaviorBase_initFields(this);
}

GDAnimationBehaviorBase* GDAnimationBehaviorBase_new(void) {
    GDAnimationBehaviorBase* this = JAVA_NEW(GDAnimationBehaviorBase);
    GDAnimationBehaviorBase_init(this);
    return this;
}


GDAnimationBehaviorBase* GDAnimationBehaviorBase_getInstance(void) {
    GDAnimationBehaviorBase_staticInit();
        return J_X(J_LS(GDAnimationBehaviorBase_staticInit(), GDAnimationBehaviorBase_instance));
}


IndexedAnimation** GDAnimationBehaviorBase_initMethod(GDAnimationBehaviorBase* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray) {
        int32_t size = J_X(J_X(java_array_length(animationInterfaceFactoryInterfaceArray)));
        J_VAR(IndexedAnimation**, initIndexedAnimationInterfaceArray, J_X(JAVA_ARRAY_NEW(IndexedAnimation*, size)));
        for (int32_t index = 0; index < size; index++) {
            { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
                J_S(J_SET((*JAVA_AT(initIndexedAnimationInterfaceArray, index)), J_X(((IndexedAnimation*) J_X(({ auto jo1 = J_X(J_F((*JAVA_AT(animationInterfaceFactoryInterfaceArray, index)))); AnimationInterfaceFactoryInterface_getInstance(jo1, J_X(java_object_hash(gdObject))); }))))));
            } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
                J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
                J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_X(java_to_string(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo2 = J_X(J_X(StringMaker_new())); ({ void* c23_receiver = (void*) (jo2); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_X(java_to_string(J_F((*JAVA_AT(animationInterfaceFactoryInterfaceArray, index)))))); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " index: "); }))); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index); })))), this, J_F(commonStrings->CONSTRUCTOR), e); }));
                J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_X(java_to_string(gdObject)), this, J_F(commonStrings->CONSTRUCTOR), e); }));
            } else { java_throw_exception(jtry1.exception); } }
        }
        return J_X(initIndexedAnimationInterfaceArray);
}


void GDAnimationBehaviorBase_setAnimationArray(GDAnimationBehaviorBase* this, IndexedAnimation** rotationAnimationInterfaceArray) {
}


bool GDAnimationBehaviorBase_hasFocus(GDAnimationBehaviorBase* this) {
        return false;
}


void GDAnimationBehaviorBase_setFocus(GDAnimationBehaviorBase* this, bool focused) {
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

