// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDTwodBehavior2.h"
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif




void GDTwodBehavior2_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDTwodBehavior2_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDTwodBehavior2", "GDTwodBehavior");
}

static void GDTwodBehavior2_initFields(GDTwodBehavior2* this) {
    
}


void GDTwodBehavior2_init(GDTwodBehavior2* this, GDAnimationBehaviorBase* animationBehavior) {
    GDTwodBehavior2_register();
    GDTwodBehavior2_staticInit();
        GDTwodBehavior_init(&this->base, animationBehavior);
        GDTwodBehavior2_initFields(this);
}

GDTwodBehavior2* GDTwodBehavior2_new(GDAnimationBehaviorBase* animationBehavior) {
    GDTwodBehavior2* this = java_object_alloc(sizeof(GDTwodBehavior2), "GDTwodBehavior2");
    GDTwodBehavior2_init(this, animationBehavior);
    return this;
}

