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









void GDRotationBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDRotationBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDRotationBehavior", "GDAnimationBehaviorBase");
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
}

static void GDRotationBehavior_initFields(GDRotationBehavior* this) {
    this->frameUtil = FrameUtil_getInstance();
    this->rotationAnimationInterfaceArrayP = NullRotationAnimationFactory_getFactoryInstance()->NULL_ROTATION_ANIMATION_ARRAY;
}

void GDRotationBehavior_init(GDRotationBehavior* this) {
    GDRotationBehavior_register();
    GDRotationBehavior_staticInit();
    GDAnimationBehaviorBase_init(&this->base);
    GDRotationBehavior_initFields(this);
}

GDRotationBehavior* GDRotationBehavior_new(void) {
    GDRotationBehavior* this = java_object_alloc(sizeof(GDRotationBehavior), "GDRotationBehavior");
    GDRotationBehavior_init(this);
    return this;
}


IndexedAnimation** GDRotationBehavior_initMethod(GDRotationBehavior* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray) {
        int32_t size = java_array_length(animationInterfaceFactoryInterfaceArray);
        RotationAnimation** initIndexedAnimationInterfaceArray = ((RotationAnimation**) java_array_new(sizeof(RotationAnimation*), size));
        for (int32_t index = 0; index < size; index++) {
            JAVA_TRY_NAMED(c23_frame_N72616) {
                initIndexedAnimationInterfaceArray[index] = ((RotationAnimation*) AnimationInterfaceFactoryInterface_getInstance(animationInterfaceFactoryInterfaceArray[index], 0));
            } JAVA_CATCH(Exception, e) {
                CommonStrings* commonStrings = CommonStrings_getInstance();
                ({ void* c23_receiver = (void*) (this->base.logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, java_string_of(({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (StringMaker_new()); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, java_string_of(animationInterfaceFactoryInterfaceArray[index])); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " index: "); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index); })), this, commonStrings->CONSTRUCTOR, e); });
                ({ void* c23_receiver = (void*) (this->base.logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, java_string_of(gdObject), this, commonStrings->CONSTRUCTOR, e); });
            } JAVA_END_TRY;
        }
        this->rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray;
        return initIndexedAnimationInterfaceArray;
}


void (GDRotationBehavior_setAnimationArray)(GDRotationBehavior* this, IndexedAnimation** rotationAnimationInterfaceArray) {
        this->rotationAnimationInterfaceArrayP = ((RotationAnimation**) rotationAnimationInterfaceArray);
}


RotationAnimation** GDRotationBehavior_getRotationAnimationInterfaceArray(GDRotationBehavior* this) {
        return this->rotationAnimationInterfaceArrayP;
}


// throws Exception
void GDRotationBehavior_set(GDRotationBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject) {
        int32_t size = java_array_length(this->rotationAnimationInterfaceArrayP);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->rotationAnimationInterfaceArrayP[index]); ((typeof(&RotationAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &RotationAnimation_setFrame))(c23_receiver, ({ void* c23_receiver = (void*) (this->frameUtil); ((typeof(&FrameUtil_getFrameForAngle)) java_virtual_method(c23_receiver, "getFrameForAngle", "getFrameForAngle(short|int|)", (void*) &FrameUtil_getFrameForAngle))(c23_receiver, ((int16_t) 0), 1); })); });
        }
}


void GDRotationBehavior_setRotation(GDRotationBehavior* this, GDGameLayer* gameLayer, int16_t angleAdjustment) {
        GDObject* gdObject = gameLayer->gdObject;
        RotationAnimation* rotationAnimation = nullptr;
        rotationAnimation = this->rotationAnimationInterfaceArrayP[gdObject->animation];
        if (((int32_t) angleAdjustment) > 0) {
            int16_t value = angleAdjustment;
            while (((int32_t) value) > 0) {
                ({ void* c23_receiver = (void*) (rotationAnimation); ((typeof(&RotationAnimation_nextRotation)) java_virtual_method(c23_receiver, "nextRotation", "nextRotation()", (void*) &RotationAnimation_nextRotation))(c23_receiver); });
                value--;
            }
        } else {
            int16_t value = angleAdjustment;
            while (((int32_t) value) < 0) {
                ({ void* c23_receiver = (void*) (rotationAnimation); ((typeof(&RotationAnimation_previousRotation)) java_virtual_method(c23_receiver, "previousRotation", "previousRotation()", (void*) &RotationAnimation_previousRotation))(c23_receiver); });
                value++;
            }
        }
}


void GDRotationBehavior_toString(GDRotationBehavior* this, GDObject* gdObject, StringMaker* stringBuffer) {
        RotationAnimation* rotationAnimation = this->rotationAnimationInterfaceArrayP[gdObject->animation];
        ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, GraphicsStrings_getInstance()->ANGLE); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, ((int32_t) ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (rotationAnimation); ((typeof(&RotationAnimation_getAngleInfoP)) java_virtual_method(c23_receiver, "getAngleInfoP", "getAngleInfoP()", (void*) &RotationAnimation_getAngleInfoP))(c23_receiver); })); ((typeof(&AngleInfo_getAngle)) java_virtual_method(c23_receiver, "getAngle", "getAngle()", (void*) &AngleInfo_getAngle))(c23_receiver); }))); });
}

