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


JAVA_REFS_OF(GDThreedBehavior, &GDTwodBehavior_refs, JAVA_FIELD_OFFSET(GDThreedBehavior, rotationAnimationInterfaceArray), JAVA_FIELD_OFFSET(GDThreedBehavior, rotationRemainderZ), -1);






static void GDThreedBehavior_staticInitBody(void) {
    GDTwodBehavior_staticInit();
}

void GDThreedBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDThreedBehavior", GDThreedBehavior_staticInitBody);
}

void GDThreedBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDThreedBehavior", "GDTwodBehavior");
    java_register_class_name("GDThreedBehavior", "org.allbinary.game.layer.GDThreedBehavior");
    java_register_method("GDThreedBehavior", "reset", (void*) GDThreedBehavior_reset);
    java_register_method("GDThreedBehavior", "reset(GDGameLayer|GDObject|)", (void*) GDThreedBehavior_reset);
    java_register_method("GDThreedBehavior", "reset@3", (void*) GDThreedBehavior_reset);
    java_register_method("GDThreedBehavior", "updateRotation", (void*) GDThreedBehavior_updateRotation);
    java_register_method("GDThreedBehavior", "updateRotation(GDGameLayer|long|)", (void*) GDThreedBehavior_updateRotation);
    java_register_method("GDThreedBehavior", "updateRotation@3", (void*) GDThreedBehavior_updateRotation);
    java_register_method("GDThreedBehavior", "setRotationZ", (void*) GDThreedBehavior_setRotationZ);
    java_register_method("GDThreedBehavior", "setRotationZ(GDObject|short|)", (void*) GDThreedBehavior_setRotationZ);
    java_register_method("GDThreedBehavior", "setRotationZ@3", (void*) GDThreedBehavior_setRotationZ);
    registered = true;
}

static void GDThreedBehavior_initFields(GDThreedBehavior* this) {
    
    
}


void GDThreedBehavior_init(GDThreedBehavior* this, GDAnimationBehaviorBase* animationBehavior, RotationAnimation** rotationAnimationInterfaceArray) {
    GDThreedBehavior_register();
    GDThreedBehavior_staticInit();
        J_S(GDTwodBehavior_init(&this->base, animationBehavior));
        GDThreedBehavior_initFields(this);
        J_S(J_SET(this->rotationAnimationInterfaceArray, rotationAnimationInterfaceArray));
}

GDThreedBehavior* GDThreedBehavior_new(GDAnimationBehaviorBase* animationBehavior, RotationAnimation** rotationAnimationInterfaceArray) {
    GDThreedBehavior* this = JAVA_NEW(GDThreedBehavior);
    GDThreedBehavior_init(this, animationBehavior, rotationAnimationInterfaceArray);
    return this;
}


// throws Exception
void GDThreedBehavior_reset(GDThreedBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject) {
        J_S(GDTwodBehavior_reset((&this->base), gameLayer, gdObject));
        J_S(J_SET(this->rotationRemainderZ, 0.0f));
}


void GDThreedBehavior_updateRotation(GDThreedBehavior* this, GDGameLayer* gameLayer, int64_t timeDelta) {
        J_S(GDTwodBehavior_updateRotation((&this->base), gameLayer, timeDelta));
        J_VAR(GDObject*, gdObject, J_F(gameLayer->gdObject));
        float newPortion = J_X((J_X(J_X(J_F(gdObject->rotationZP) * ((float) timeDelta)) / 1000.0f)));
        J_S(J_SET(this->rotationRemainderZ, J_X(J_F(this->rotationRemainderZ) + newPortion)));
        int16_t angleAdjustment = J_X(J_X((int16_t) java_double_to_int32(J_F(this->rotationRemainderZ))));
        if (((int32_t) angleAdjustment) != 0) {
            J_S(J_SET(gdObject->angleP, J_X(((int16_t) (J_X(J_F(gdObject->angleP) + angleAdjustment))))));
            J_S(((typeof(&GDThreedBehavior_setRotationZ)) java_virtual_method(this, "setRotationZ", "setRotationZ(GDObject|short|)", (void*) &GDThreedBehavior_setRotationZ))(this, gdObject, angleAdjustment));
            this->rotationRemainderZ -= angleAdjustment;
        } else {
        }
}


void GDThreedBehavior_setRotationZ(GDThreedBehavior* this, GDObject* gdObject, int16_t angleAdjustment) {
        J_VAR(RotationAnimation*, rotationAnimation, J_L((*JAVA_AT(J_F(this->rotationAnimationInterfaceArray), J_F(gdObject->animation)))));
        if (((int32_t) angleAdjustment) > 0) {
            int16_t value = angleAdjustment;
            while (((int32_t) value) > 0) {
                J_S(({ void* c23_receiver = (void*) (rotationAnimation); ((typeof(&RotationAnimation_nextRotationZ)) java_virtual_method(c23_receiver, "nextRotationZ", "nextRotationZ()", (void*) &RotationAnimation_nextRotationZ))(c23_receiver); }));
                value--;
            }
        } else {
            int16_t value = angleAdjustment;
            while (((int32_t) value) < 0) {
                J_S(({ void* c23_receiver = (void*) (rotationAnimation); ((typeof(&RotationAnimation_previousRotationZ)) java_virtual_method(c23_receiver, "previousRotationZ", "previousRotationZ()", (void*) &RotationAnimation_previousRotationZ))(c23_receiver); }));
                value++;
            }
        }
}

