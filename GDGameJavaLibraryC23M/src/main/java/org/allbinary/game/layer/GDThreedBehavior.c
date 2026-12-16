// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDThreedBehavior.h"
#include "org/allbinary/animation/RotationAnimation.h"
#include "org/allbinary/game/layout/GDObject.h"
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif







void GDThreedBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDThreedBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDThreedBehavior", "GDTwodBehavior");
    java_register_method("GDThreedBehavior", "reset", (void*) GDThreedBehavior_reset);
    java_register_method("GDThreedBehavior", "reset(GDGameLayer|GDObject|)", (void*) GDThreedBehavior_reset);
    java_register_method("GDThreedBehavior", "reset@3", (void*) GDThreedBehavior_reset);
    java_register_method("GDThreedBehavior", "updateRotation", (void*) GDThreedBehavior_updateRotation);
    java_register_method("GDThreedBehavior", "updateRotation(GDGameLayer|long|)", (void*) GDThreedBehavior_updateRotation);
    java_register_method("GDThreedBehavior", "updateRotation@3", (void*) GDThreedBehavior_updateRotation);
    java_register_method("GDThreedBehavior", "setRotationZ", (void*) GDThreedBehavior_setRotationZ);
    java_register_method("GDThreedBehavior", "setRotationZ(GDObject|short|)", (void*) GDThreedBehavior_setRotationZ);
    java_register_method("GDThreedBehavior", "setRotationZ@3", (void*) GDThreedBehavior_setRotationZ);
}

static void GDThreedBehavior_initFields(GDThreedBehavior* this) {
    
    
}


void GDThreedBehavior_init(GDThreedBehavior* this, GDAnimationBehaviorBase* animationBehavior, RotationAnimation** rotationAnimationInterfaceArray) {
    GDThreedBehavior_register();
    GDThreedBehavior_staticInit();
        GDTwodBehavior_init(&this->base, animationBehavior);
        GDThreedBehavior_initFields(this);
        this->rotationAnimationInterfaceArray = rotationAnimationInterfaceArray;
}

GDThreedBehavior* GDThreedBehavior_new(GDAnimationBehaviorBase* animationBehavior, RotationAnimation** rotationAnimationInterfaceArray) {
    GDThreedBehavior* this = java_object_alloc(sizeof(GDThreedBehavior), "GDThreedBehavior");
    GDThreedBehavior_init(this, animationBehavior, rotationAnimationInterfaceArray);
    return this;
}


// throws Exception
void GDThreedBehavior_reset(GDThreedBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject) {
        GDTwodBehavior_reset((&this->base), gameLayer, gdObject);
        this->rotationRemainderZ = 0.0f;
}


void GDThreedBehavior_updateRotation(GDThreedBehavior* this, GDGameLayer* gameLayer, int64_t timeDelta) {
        GDTwodBehavior_updateRotation((&this->base), gameLayer, timeDelta);
        GDObject* gdObject = gameLayer->gdObject;
        float newPortion = (gdObject->rotationZP * ((float) timeDelta) / 1000.0f);
        this->rotationRemainderZ = this->rotationRemainderZ + newPortion;
        int16_t angleAdjustment = ((int16_t) this->rotationRemainderZ);
        if (((int32_t) angleAdjustment) != 0) {
            gdObject->angleP = ((int16_t) (gdObject->angleP + angleAdjustment));
            ((typeof(&GDThreedBehavior_setRotationZ)) java_virtual_method(this, "setRotationZ", "setRotationZ(GDObject|short|)", (void*) &GDThreedBehavior_setRotationZ))(this, gdObject, angleAdjustment);
            this->rotationRemainderZ -= ((float) angleAdjustment);
        } else {
        }
}


void GDThreedBehavior_setRotationZ(GDThreedBehavior* this, GDObject* gdObject, int16_t angleAdjustment) {
        RotationAnimation* rotationAnimation = this->rotationAnimationInterfaceArray[gdObject->animation];
        if (((int32_t) angleAdjustment) > 0) {
            int16_t value = angleAdjustment;
            while (((int32_t) value) > 0) {
                ({ void* c23_receiver = (void*) (rotationAnimation); ((typeof(&RotationAnimation_nextRotationZ)) java_virtual_method(c23_receiver, "nextRotationZ", "nextRotationZ()", (void*) &RotationAnimation_nextRotationZ))(c23_receiver); });
                value--;
            }
        } else {
            int16_t value = angleAdjustment;
            while (((int32_t) value) < 0) {
                ({ void* c23_receiver = (void*) (rotationAnimation); ((typeof(&RotationAnimation_previousRotationZ)) java_virtual_method(c23_receiver, "previousRotationZ", "previousRotationZ()", (void*) &RotationAnimation_previousRotationZ))(c23_receiver); });
                value++;
            }
        }
}

