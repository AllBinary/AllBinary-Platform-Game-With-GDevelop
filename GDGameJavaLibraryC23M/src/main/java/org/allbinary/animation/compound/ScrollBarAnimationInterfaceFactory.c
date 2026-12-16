// Generated Code Do Not Modify
#include "org/allbinary/animation/compound/ScrollBarAnimationInterfaceFactory.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/animation/AnimationBehaviorFactory.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/media/ScaleProperties.h"
#if __has_include("org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.h")
#include "org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.h"
#endif
#if __has_include("org/allbinary/animation/compound/ScrollBarAnimation.h")
#include "org/allbinary/animation/compound/ScrollBarAnimation.h"
#endif







void ScrollBarAnimationInterfaceFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void ScrollBarAnimationInterfaceFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("ScrollBarAnimationInterfaceFactory", "CompoundAnimationInterfaceFactory");
    java_register_method("ScrollBarAnimationInterfaceFactory", "createArray", (void*) ScrollBarAnimationInterfaceFactory_createArray);
    java_register_method("ScrollBarAnimationInterfaceFactory", "createArray(int|)", (void*) ScrollBarAnimationInterfaceFactory_createArray);
    java_register_method("ScrollBarAnimationInterfaceFactory", "createArray@2", (void*) ScrollBarAnimationInterfaceFactory_createArray);
    java_register_method("ScrollBarAnimationInterfaceFactory", "createAnimation", (void*) ScrollBarAnimationInterfaceFactory_createAnimation);
    java_register_method("ScrollBarAnimationInterfaceFactory", "createAnimation(Animation[]|)", (void*) ScrollBarAnimationInterfaceFactory_createAnimation);
    java_register_method("ScrollBarAnimationInterfaceFactory", "createAnimation@2", (void*) ScrollBarAnimationInterfaceFactory_createAnimation);
    java_register_method("ScrollBarAnimationInterfaceFactory", "setInitialScale", (void*) ScrollBarAnimationInterfaceFactory_setInitialScale);
    java_register_method("ScrollBarAnimationInterfaceFactory", "setInitialScale(ScaleProperties|)", (void*) ScrollBarAnimationInterfaceFactory_setInitialScale);
    java_register_method("ScrollBarAnimationInterfaceFactory", "setInitialScale@2", (void*) ScrollBarAnimationInterfaceFactory_setInitialScale);
}

static void ScrollBarAnimationInterfaceFactory_initFields(ScrollBarAnimationInterfaceFactory* this) {
    
    
    this->scaleProperties = (ScaleProperties_staticInit(), ScaleProperties_instance);
}


void ScrollBarAnimationInterfaceFactory_init(ScrollBarAnimationInterfaceFactory* this, AnimationInterfaceFactoryInterface** basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory) {
    ScrollBarAnimationInterfaceFactory_register();
    ScrollBarAnimationInterfaceFactory_staticInit();
        CompoundAnimationInterfaceFactory_init(&this->base, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
        ScrollBarAnimationInterfaceFactory_initFields(this);
        this->width = width;
        this->height = height;
}

ScrollBarAnimationInterfaceFactory* ScrollBarAnimationInterfaceFactory_new(AnimationInterfaceFactoryInterface** basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory) {
    ScrollBarAnimationInterfaceFactory* this = java_object_alloc(sizeof(ScrollBarAnimationInterfaceFactory), "ScrollBarAnimationInterfaceFactory");
    ScrollBarAnimationInterfaceFactory_init(this, basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory);
    return this;
}


Animation** ScrollBarAnimationInterfaceFactory_createArray(ScrollBarAnimationInterfaceFactory* this, int32_t size) {
        return ((IndexedAnimation**) java_array_new(sizeof(IndexedAnimation*), size));
}


Animation* (ScrollBarAnimationInterfaceFactory_createAnimation)(ScrollBarAnimationInterfaceFactory* this, Animation** animationInterfaceArray) {
        return ScrollBarAnimation_new(((IndexedAnimation**) animationInterfaceArray), this->scaleProperties->scaleWidth, this->scaleProperties->scaleHeight, ({ void* c23_receiver = (void*) (this->base.animationBehaviorFactory); ((typeof(&AnimationBehaviorFactory_getOrCreateInstance)) java_virtual_method(c23_receiver, "getOrCreateInstance", "getOrCreateInstance()", (void*) &AnimationBehaviorFactory_getOrCreateInstance))(c23_receiver); }));
}


void ScrollBarAnimationInterfaceFactory_setInitialScale(ScrollBarAnimationInterfaceFactory* this, ScaleProperties* scaleProperties) {
        this->scaleProperties = scaleProperties;
}

