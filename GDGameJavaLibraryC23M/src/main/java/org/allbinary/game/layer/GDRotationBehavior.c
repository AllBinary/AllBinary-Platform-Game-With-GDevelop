// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDRotationBehavior.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/animation/NullRotationAnimationFactory.h"
#include "org/allbinary/animation/RotationAnimation.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/graphics/GraphicsStrings.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/math/FrameUtil.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/animation/NullRotationAnimationFactory.h")
#include "org/allbinary/animation/NullRotationAnimationFactory.h"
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
#if __has_include("org/allbinary/animation/RotationAnimation.h")
#include "org/allbinary/animation/RotationAnimation.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/graphics/GraphicsStrings.h")
#include "org/allbinary/graphics/GraphicsStrings.h"
#endif
#if __has_include("org/allbinary/game/layer/AngleInfo.h")
#include "org/allbinary/game/layer/AngleInfo.h"
#endif
#if __has_include("org/allbinary/animation/AngleInfo.h")
#include "org/allbinary/animation/AngleInfo.h"
#endif
#if __has_include("org/allbinary/animation/AngleInfo.h")
#include "org/allbinary/animation/AngleInfo.h"
#endif
#if __has_include("org/allbinary/animation/AngleInfo.h")
#include "org/allbinary/animation/AngleInfo.h"
#endif
#if __has_include("org/allbinary/animation/AngleInfo.h")
#include "org/allbinary/animation/AngleInfo.h"
#endif
#if __has_include("org/allbinary/game/layout/AngleInfo.h")
#include "org/allbinary/game/layout/AngleInfo.h"
#endif
#if __has_include("org/allbinary/graphics/AngleInfo.h")
#include "org/allbinary/graphics/AngleInfo.h"
#endif
#if __has_include("org/allbinary/string/AngleInfo.h")
#include "org/allbinary/string/AngleInfo.h"
#endif
#if __has_include("org/allbinary/logic/string/AngleInfo.h")
#include "org/allbinary/logic/string/AngleInfo.h"
#endif
#if __has_include("org/allbinary/math/AngleInfo.h")
#include "org/allbinary/math/AngleInfo.h"
#endif
#if __has_include("org/allbinary/math/AngleInfo.h")
#include "org/allbinary/math/AngleInfo.h"
#endif


JAVA_REFS_OF(GDRotationBehavior, &GDAnimationBehaviorBase_refs, JAVA_FIELD_OFFSET(GDRotationBehavior, frameUtil), JAVA_FIELD_OFFSET(GDRotationBehavior, rotationAnimationInterfaceArrayP), -1);








static void GDRotationBehavior_staticInitBody(void) {
    GDAnimationBehaviorBase_staticInit();
}

void GDRotationBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDRotationBehavior", GDRotationBehavior_staticInitBody);
}

void GDRotationBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRotationBehavior", "GDAnimationBehaviorBase");
    java_register_class_name("GDRotationBehavior", "org.allbinary.game.layer.GDRotationBehavior");
    java_register_method("GDRotationBehavior", "<new>", (void*) GDRotationBehavior_new);
    java_register_method("GDRotationBehavior", "init", (void*) GDRotationBehavior_initMethod);
    java_register_method("GDRotationBehavior", "init(GDObject|AnimationInterfaceFactoryInterface[]|)", (void*) GDRotationBehavior_initMethod);
    java_register_method("GDRotationBehavior", "init@3", (void*) GDRotationBehavior_initMethod);
    java_register_method("GDRotationBehavior", "setAnimationArray", (void*) GDRotationBehavior_setAnimationArray);
    java_register_method("GDRotationBehavior", "setAnimationArray(IndexedAnimation[]|)", (void*) GDRotationBehavior_setAnimationArray);
    java_register_method("GDRotationBehavior", "setAnimationArray@2", (void*) GDRotationBehavior_setAnimationArray);
    java_register_method("GDRotationBehavior", "getRotationAnimationInterfaceArray", (void*) GDRotationBehavior_getRotationAnimationInterfaceArray);
    java_register_method("GDRotationBehavior", "getRotationAnimationInterfaceArray()", (void*) GDRotationBehavior_getRotationAnimationInterfaceArray);
    java_register_method("GDRotationBehavior", "getRotationAnimationInterfaceArray@1", (void*) GDRotationBehavior_getRotationAnimationInterfaceArray);
    java_register_method("GDRotationBehavior", "set", (void*) GDRotationBehavior_set);
    java_register_method("GDRotationBehavior", "set(GDGameLayer|GDObject|)", (void*) GDRotationBehavior_set);
    java_register_method("GDRotationBehavior", "set@3", (void*) GDRotationBehavior_set);
    java_register_method("GDRotationBehavior", "setRotation", (void*) GDRotationBehavior_setRotation);
    java_register_method("GDRotationBehavior", "setRotation(GDGameLayer|short|)", (void*) GDRotationBehavior_setRotation);
    java_register_method("GDRotationBehavior", "setRotation@3", (void*) GDRotationBehavior_setRotation);
    java_register_method("GDRotationBehavior", "toString", (void*) GDRotationBehavior_toString);
    java_register_method("GDRotationBehavior", "toString(GDObject|StringMaker|)", (void*) GDRotationBehavior_toString);
    java_register_method("GDRotationBehavior", "toString@3", (void*) GDRotationBehavior_toString);
    registered = true;
}

static void GDRotationBehavior_initFields(GDRotationBehavior* this) {
    J_S(J_SET(this->frameUtil, J_X(FrameUtil_getInstance())));
    J_S(J_SET(this->rotationAnimationInterfaceArrayP, J_L(J_X(NullRotationAnimationFactory_getFactoryInstance())->NULL_ROTATION_ANIMATION_ARRAY)));
}

void GDRotationBehavior_init(GDRotationBehavior* this) {
    GDRotationBehavior_register();
    GDRotationBehavior_staticInit();
    GDAnimationBehaviorBase_init(&this->base);
    GDRotationBehavior_initFields(this);
}

GDRotationBehavior* GDRotationBehavior_new(void) {
    GDRotationBehavior* this = JAVA_NEW(GDRotationBehavior);
    GDRotationBehavior_init(this);
    return this;
}


IndexedAnimation** GDRotationBehavior_initMethod(GDRotationBehavior* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray) {
        int32_t size = J_X(J_X(java_array_length(animationInterfaceFactoryInterfaceArray)));
        J_VAR(RotationAnimation**, initIndexedAnimationInterfaceArray, J_X(JAVA_ARRAY_NEW(RotationAnimation*, size)));
        for (int32_t index = 0; index < size; index++) {
            { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
                J_S(J_SET((*JAVA_AT(initIndexedAnimationInterfaceArray, index)), J_X(((RotationAnimation*) J_X(AnimationInterfaceFactoryInterface_getInstance(J_F((*JAVA_AT(animationInterfaceFactoryInterfaceArray, index))), 0))))));
            } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
                J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
                J_S(({ auto jo1 = J_X(J_F(this->base.logUtil)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_X(java_to_string(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo2 = J_X(J_X(StringMaker_new())); ({ void* c23_receiver = (void*) (jo2); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_X(java_to_string(J_F((*JAVA_AT(animationInterfaceFactoryInterfaceArray, index)))))); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " index: "); }))); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index); })))), this, J_F(commonStrings->CONSTRUCTOR), e); }); }));
                J_S(({ auto jo3 = J_X(J_F(this->base.logUtil)); ({ void* c23_receiver = (void*) (jo3); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_X(java_to_string(gdObject)), this, J_F(commonStrings->CONSTRUCTOR), e); }); }));
            } else { java_throw_exception(jtry1.exception); } }
        }
        J_S(J_SET(this->rotationAnimationInterfaceArrayP, initIndexedAnimationInterfaceArray));
        return J_X(initIndexedAnimationInterfaceArray);
}


void (GDRotationBehavior_setAnimationArray)(GDRotationBehavior* this, IndexedAnimation** rotationAnimationInterfaceArray) {
        J_S(J_SET(this->rotationAnimationInterfaceArrayP, ((RotationAnimation**) rotationAnimationInterfaceArray)));
}


RotationAnimation** GDRotationBehavior_getRotationAnimationInterfaceArray(GDRotationBehavior* this) {
        return J_X(J_F(this->rotationAnimationInterfaceArrayP));
}


// throws Exception
void GDRotationBehavior_set(GDRotationBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject) {
        int32_t size = J_X(J_X(java_array_length(J_F(this->rotationAnimationInterfaceArrayP))));
        for (int32_t index = 0; index < size; index++) {
            J_S(({ auto jo1 = J_X(J_L((*JAVA_AT(J_F(this->rotationAnimationInterfaceArrayP), index)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&RotationAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &RotationAnimation_setFrame))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(this->frameUtil)); ((typeof(&FrameUtil_getFrameForAngle)) java_virtual_method(c23_receiver, "getFrameForAngle", "getFrameForAngle(short|int|)", (void*) &FrameUtil_getFrameForAngle))(c23_receiver, ((int16_t) 0), 1); }))); }); }));
        }
}


void GDRotationBehavior_setRotation(GDRotationBehavior* this, GDGameLayer* gameLayer, int16_t angleAdjustment) {
        J_VAR(GDObject*, gdObject, J_F(gameLayer->gdObject));
        J_VAR0(RotationAnimation*, rotationAnimation);
        J_S(J_SETV(rotationAnimation, J_L((*JAVA_AT(J_F(this->rotationAnimationInterfaceArrayP), J_F(gdObject->animation))))));
        if (((int32_t) angleAdjustment) > 0) {
            int16_t value = angleAdjustment;
            while (((int32_t) value) > 0) {
                J_S(({ void* c23_receiver = (void*) (rotationAnimation); ((typeof(&RotationAnimation_nextRotation)) java_virtual_method(c23_receiver, "nextRotation", "nextRotation()", (void*) &RotationAnimation_nextRotation))(c23_receiver); }));
                value--;
            }
        } else {
            int16_t value = angleAdjustment;
            while (((int32_t) value) < 0) {
                J_S(({ void* c23_receiver = (void*) (rotationAnimation); ((typeof(&RotationAnimation_previousRotation)) java_virtual_method(c23_receiver, "previousRotation", "previousRotation()", (void*) &RotationAnimation_previousRotation))(c23_receiver); }));
                value++;
            }
        }
}


void GDRotationBehavior_toString(GDRotationBehavior* this, GDObject* gdObject, StringMaker* stringBuffer) {
        J_VAR(RotationAnimation*, rotationAnimation, J_L((*JAVA_AT(J_F(this->rotationAnimationInterfaceArrayP), J_F(gdObject->animation)))));
        J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_X(GraphicsStrings_getInstance())->ANGLE)); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, ((int32_t) J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (rotationAnimation); ((typeof(&RotationAnimation_getAngleInfoP)) java_virtual_method(c23_receiver, "getAngleInfoP", "getAngleInfoP()", (void*) &RotationAnimation_getAngleInfoP))(c23_receiver); }))); ((typeof(&AngleInfo_getAngle)) java_virtual_method(c23_receiver, "getAngle", "getAngle()", (void*) &AngleInfo_getAngle))(c23_receiver); })))); }); }));
}

