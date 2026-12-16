// Generated Code Do Not Modify
#include "org/allbinary/game/layer/form/GDSliderAnimationBehavior.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#if __has_include("org/allbinary/game/layer/form/GDItemAnimationBehavior.h")
#include "org/allbinary/game/layer/form/GDItemAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/form/GDGameLayerItemStateListener.h")
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"
#endif










void GDSliderAnimationBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDSliderAnimationBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSliderAnimationBehavior", "GDItemAnimationBehavior");
    java_register_method("GDSliderAnimationBehavior", "<new>", (void*) GDSliderAnimationBehavior_new);
    java_register_method("GDSliderAnimationBehavior", "init", (void*) GDSliderAnimationBehavior_initMethod);
    java_register_method("GDSliderAnimationBehavior", "init(GDObject|AnimationInterfaceFactoryInterface[]|)", (void*) GDSliderAnimationBehavior_initMethod);
    java_register_method("GDSliderAnimationBehavior", "init@3", (void*) GDSliderAnimationBehavior_initMethod);
    java_register_method("GDSliderAnimationBehavior", "setAnimationArray", (void*) GDSliderAnimationBehavior_setAnimationArray);
    java_register_method("GDSliderAnimationBehavior", "setAnimationArray(IndexedAnimation[]|)", (void*) GDSliderAnimationBehavior_setAnimationArray);
    java_register_method("GDSliderAnimationBehavior", "setAnimationArray@2", (void*) GDSliderAnimationBehavior_setAnimationArray);
    java_register_method("GDSliderAnimationBehavior", "setValue", (void*) GDSliderAnimationBehavior_setValue);
    java_register_method("GDSliderAnimationBehavior", "setValue(int|)", (void*) GDSliderAnimationBehavior_setValue);
    java_register_method("GDSliderAnimationBehavior", "setValue@2", (void*) GDSliderAnimationBehavior_setValue);
    java_register_method("GDSliderAnimationBehavior", "add", (void*) GDSliderAnimationBehavior_add);
    java_register_method("GDSliderAnimationBehavior", "add(GDGameLayer|)", (void*) GDSliderAnimationBehavior_add);
    java_register_method("GDSliderAnimationBehavior", "add@2", (void*) GDSliderAnimationBehavior_add);
    java_register_method("GDSliderAnimationBehavior", "itemStateChanged", (void*) GDSliderAnimationBehavior_itemStateChanged);
    java_register_method("GDSliderAnimationBehavior", "itemStateChanged(GDGameLayer|)", (void*) GDSliderAnimationBehavior_itemStateChanged);
    java_register_method("GDSliderAnimationBehavior", "itemStateChanged@2", (void*) GDSliderAnimationBehavior_itemStateChanged);
    java_register_method("GDSliderAnimationBehavior", "Value", (void*) GDSliderAnimationBehavior_Value);
    java_register_method("GDSliderAnimationBehavior", "Value()", (void*) GDSliderAnimationBehavior_Value);
    java_register_method("GDSliderAnimationBehavior", "Value@1", (void*) GDSliderAnimationBehavior_Value);
}


void GDSliderAnimationBehavior_init(GDSliderAnimationBehavior* this) {
    GDSliderAnimationBehavior_register();
    GDSliderAnimationBehavior_staticInit();
    GDItemAnimationBehavior_init(&this->base);
}

GDSliderAnimationBehavior* GDSliderAnimationBehavior_new(void) {
    GDSliderAnimationBehavior* this = java_object_alloc(sizeof(GDSliderAnimationBehavior), "GDSliderAnimationBehavior");
    GDSliderAnimationBehavior_init(this);
    return this;
}


IndexedAnimation** GDSliderAnimationBehavior_initMethod(GDSliderAnimationBehavior* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray) {
        java_throw(java_exception_new("RuntimeException", ""));
}


void (GDSliderAnimationBehavior_setAnimationArray)(GDSliderAnimationBehavior* this, IndexedAnimation** animationArray) {
}


void GDSliderAnimationBehavior_setValue(GDSliderAnimationBehavior* this, int32_t value) {
}


void GDSliderAnimationBehavior_add(GDSliderAnimationBehavior* this, GDGameLayer* gameLayer) {
}


void GDSliderAnimationBehavior_itemStateChanged(GDSliderAnimationBehavior* this, GDGameLayer* gameLayerAsItem) {
}


int32_t GDSliderAnimationBehavior_Value(GDSliderAnimationBehavior* this) {
        java_throw(java_exception_new("RuntimeException", ""));
}

