// Generated Code Do Not Modify
#include "org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h"
#include "org/allbinary/game/layer/CollidableCompositeLayer.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#if __has_include("org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h")
#include "org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h"
#endif





void GDDestroyableSimpleBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDDestroyableSimpleBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDDestroyableSimpleBehavior", "DestroyableSimpleBehavior");
    java_register_method("GDDestroyableSimpleBehavior", "setDestroyed", (void*) GDDestroyableSimpleBehavior_setDestroyed);
    java_register_method("GDDestroyableSimpleBehavior", "setDestroyed(boolean|)", (void*) GDDestroyableSimpleBehavior_setDestroyed);
    java_register_method("GDDestroyableSimpleBehavior", "setDestroyed@2", (void*) GDDestroyableSimpleBehavior_setDestroyed);
}

static void GDDestroyableSimpleBehavior_initFields(GDDestroyableSimpleBehavior* this) {
    this->logUtil = LogUtil_getInstance();
}


void GDDestroyableSimpleBehavior_init(GDDestroyableSimpleBehavior* this, CollidableCompositeLayer* ownerLayer) {
    GDDestroyableSimpleBehavior_register();
    GDDestroyableSimpleBehavior_staticInit();
        DestroyableSimpleBehavior_init(&this->base, ownerLayer);
        GDDestroyableSimpleBehavior_initFields(this);
}

GDDestroyableSimpleBehavior* GDDestroyableSimpleBehavior_new(CollidableCompositeLayer* ownerLayer) {
    GDDestroyableSimpleBehavior* this = java_object_alloc(sizeof(GDDestroyableSimpleBehavior), "GDDestroyableSimpleBehavior");
    GDDestroyableSimpleBehavior_init(this, ownerLayer);
    return this;
}


void GDDestroyableSimpleBehavior_setDestroyed(GDDestroyableSimpleBehavior* this, bool destroyed) {
        DestroyableSimpleBehavior_setDestroyed((&this->base), destroyed);
}

