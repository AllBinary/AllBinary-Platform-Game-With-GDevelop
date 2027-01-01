// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDTwodBehavior2.h"
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif


JAVA_REFS_OF(GDTwodBehavior2, &GDTwodBehavior_refs, JAVA_FIELD_OFFSET(GDTwodBehavior2, rotationRemainder), -1);



static void GDTwodBehavior2_staticInitBody(void) {
    GDTwodBehavior_staticInit();
}

void GDTwodBehavior2_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDTwodBehavior2", GDTwodBehavior2_staticInitBody);
}

void GDTwodBehavior2_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDTwodBehavior2", "GDTwodBehavior");
    java_register_class_name("GDTwodBehavior2", "org.allbinary.game.layer.GDTwodBehavior2");
    registered = true;
}

static void GDTwodBehavior2_initFields(GDTwodBehavior2* this) {
    
}


void GDTwodBehavior2_init(GDTwodBehavior2* this, GDAnimationBehaviorBase* animationBehavior) {
    GDTwodBehavior2_register();
    GDTwodBehavior2_staticInit();
        J_S(GDTwodBehavior_init(&this->base, animationBehavior));
        GDTwodBehavior2_initFields(this);
}

GDTwodBehavior2* GDTwodBehavior2_new(GDAnimationBehaviorBase* animationBehavior) {
    GDTwodBehavior2* this = JAVA_NEW(GDTwodBehavior2);
    GDTwodBehavior2_init(this, animationBehavior);
    return this;
}

