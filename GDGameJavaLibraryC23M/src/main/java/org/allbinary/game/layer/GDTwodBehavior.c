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


JAVA_REFS_OF(GDTwodBehavior, nullptr, JAVA_FIELD_OFFSET(GDTwodBehavior, animationBehavior), JAVA_FIELD_OFFSET(GDTwodBehavior, rotationRemainder), -1);







static void GDTwodBehavior_staticInitBody(void) {
}

void GDTwodBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDTwodBehavior", GDTwodBehavior_staticInitBody);
}

void GDTwodBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDTwodBehavior", nullptr);
    java_register_class_name("GDTwodBehavior", "org.allbinary.game.layer.GDTwodBehavior");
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
    registered = true;
}

static void GDTwodBehavior_initFields(GDTwodBehavior* this) {
    
    
}


void GDTwodBehavior_init(GDTwodBehavior* this, GDAnimationBehaviorBase* animationBehavior) {
    GDTwodBehavior_register();
    GDTwodBehavior_staticInit();
    GDTwodBehavior_initFields(this);
        J_S(J_SET(this->animationBehavior, animationBehavior));
}

GDTwodBehavior* GDTwodBehavior_new(GDAnimationBehaviorBase* animationBehavior) {
    GDTwodBehavior* this = JAVA_NEW(GDTwodBehavior);
    GDTwodBehavior_init(this, animationBehavior);
    return this;
}


void GDTwodBehavior_process(GDTwodBehavior* this, GDObject* gdObject, RotationAnimation* rotationAnimation) {
}


// throws Exception
void GDTwodBehavior_reset(GDTwodBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject) {
        J_S(J_SET(this->rotationRemainder, 0.0f));
        J_S(({ void* c23_receiver = (void*) (J_F(this->animationBehavior)); ((typeof(&GDAnimationBehaviorBase_set)) java_virtual_method(c23_receiver, "set", "set(GDGameLayer|GDObject|)", (void*) &GDAnimationBehaviorBase_set))(c23_receiver, gameLayer, gdObject); }));
}


void GDTwodBehavior_updateRotation(GDTwodBehavior* this, GDGameLayer* gameLayer, int64_t timeDelta) {
        J_VAR(GDObject*, gdObject, J_F(gameLayer->gdObject));
        float newPortion = J_X((J_X(J_X(J_F(gdObject->rotationP) * ((float) timeDelta)) / 1000.0f)));
        J_S(J_SET(this->rotationRemainder, J_X(J_F(this->rotationRemainder) + newPortion)));
        int16_t angleAdjustment = J_X(J_X((int16_t) java_double_to_int32(J_F(this->rotationRemainder))));
        if (((int32_t) angleAdjustment) != 0) {
            int32_t adjustedAngle2 = J_X(J_X(J_F(gdObject->angleP) + angleAdjustment));
            while (adjustedAngle2 > 359) {
                adjustedAngle2 -= 360;
            }
            while (adjustedAngle2 < 0) {
                adjustedAngle2 += 360;
            }
            J_S(({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_setAngle2)) java_virtual_method(c23_receiver, "setAngle@2", "setAngle(short|)", (void*) &GDObject_setAngle2))(c23_receiver, ((int16_t) adjustedAngle2)); }));
            J_S(J_SET(gdObject->angleP, ((int16_t) adjustedAngle2)));
            J_S(({ void* c23_receiver = (void*) (J_X(((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(this, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(this))); ((typeof(&GDAnimationBehaviorBase_setRotation)) java_virtual_method(c23_receiver, "setRotation", "setRotation(GDGameLayer|short|)", (void*) &GDAnimationBehaviorBase_setRotation))(c23_receiver, gameLayer, angleAdjustment); }));
            this->rotationRemainder -= angleAdjustment;
        } else {
        }
}


GDAnimationBehaviorBase* GDTwodBehavior_getAnimationBehavior(GDTwodBehavior* this) {
        return J_X(J_F(this->animationBehavior));
}

