// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#include "org/allbinary/animation/RotationAnimation.h"
#include "org/allbinary/game/layout/GDObject.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif








void GDTwodBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDTwodBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDTwodBehavior", nullptr);
    java_register_method("GDTwodBehavior", "process", (void*) GDTwodBehavior_process);
    java_register_method("GDTwodBehavior", "process(GDObject|RotationAnimation|)", (void*) GDTwodBehavior_process);
    java_register_method("GDTwodBehavior", "process@3", (void*) GDTwodBehavior_process);
    java_register_method("GDTwodBehavior", "reset", (void*) GDTwodBehavior_reset);
    java_register_method("GDTwodBehavior", "reset(GDGameLayer|GDObject|)", (void*) GDTwodBehavior_reset);
    java_register_method("GDTwodBehavior", "reset@3", (void*) GDTwodBehavior_reset);
    java_register_method("GDTwodBehavior", "updateRotation", (void*) GDTwodBehavior_updateRotation);
    java_register_method("GDTwodBehavior", "updateRotation(GDGameLayer|long|)", (void*) GDTwodBehavior_updateRotation);
    java_register_method("GDTwodBehavior", "updateRotation@3", (void*) GDTwodBehavior_updateRotation);
    java_register_method("GDTwodBehavior", "getAnimationBehavior", (void*) GDTwodBehavior_getAnimationBehavior);
    java_register_method("GDTwodBehavior", "getAnimationBehavior()", (void*) GDTwodBehavior_getAnimationBehavior);
    java_register_method("GDTwodBehavior", "getAnimationBehavior@1", (void*) GDTwodBehavior_getAnimationBehavior);
}

static void GDTwodBehavior_initFields(GDTwodBehavior* this) {
    
    
}


void GDTwodBehavior_init(GDTwodBehavior* this, GDAnimationBehaviorBase* animationBehavior) {
    GDTwodBehavior_register();
    GDTwodBehavior_staticInit();
    GDTwodBehavior_initFields(this);
        this->animationBehavior = animationBehavior;
}

GDTwodBehavior* GDTwodBehavior_new(GDAnimationBehaviorBase* animationBehavior) {
    GDTwodBehavior* this = java_object_alloc(sizeof(GDTwodBehavior), "GDTwodBehavior");
    GDTwodBehavior_init(this, animationBehavior);
    return this;
}


void GDTwodBehavior_process(GDTwodBehavior* this, GDObject* gdObject, RotationAnimation* rotationAnimation) {
}


// throws Exception
void GDTwodBehavior_reset(GDTwodBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject) {
        this->rotationRemainder = 0.0f;
        ({ void* c23_receiver = (void*) (this->animationBehavior); ((typeof(&GDAnimationBehaviorBase_set)) java_virtual_method(c23_receiver, "set", "set(GDGameLayer|GDObject|)", (void*) &GDAnimationBehaviorBase_set))(c23_receiver, gameLayer, gdObject); });
}


void GDTwodBehavior_updateRotation(GDTwodBehavior* this, GDGameLayer* gameLayer, int64_t timeDelta) {
        GDObject* gdObject = gameLayer->gdObject;
        float newPortion = (gdObject->rotationP * ((float) timeDelta) / 1000.0f);
        this->rotationRemainder = this->rotationRemainder + newPortion;
        int16_t angleAdjustment = ((int16_t) this->rotationRemainder);
        if (((int32_t) angleAdjustment) != 0) {
            int32_t adjustedAngle2 = gdObject->angleP + angleAdjustment;
            while (adjustedAngle2 > 359) {
                adjustedAngle2 -= 360;
            }
            while (adjustedAngle2 < 0) {
                adjustedAngle2 += 360;
            }
            ({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_setAngle2)) java_virtual_method(c23_receiver, "setAngle@2", "setAngle(short|)", (void*) &GDObject_setAngle2))(c23_receiver, ((int16_t) adjustedAngle2)); });
            gdObject->angleP = ((int16_t) adjustedAngle2);
            ({ void* c23_receiver = (void*) (((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(this, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(this)); ((typeof(&GDAnimationBehaviorBase_setRotation)) java_virtual_method(c23_receiver, "setRotation", "setRotation(GDGameLayer|short|)", (void*) &GDAnimationBehaviorBase_setRotation))(c23_receiver, gameLayer, angleAdjustment); });
            this->rotationRemainder -= ((float) angleAdjustment);
        } else {
        }
}


GDAnimationBehaviorBase* GDTwodBehavior_getAnimationBehavior(GDTwodBehavior* this) {
        return this->animationBehavior;
}

