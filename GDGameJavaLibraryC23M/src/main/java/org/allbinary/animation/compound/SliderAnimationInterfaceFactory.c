// Generated Code Do Not Modify
#include "org/allbinary/animation/compound/SliderAnimationInterfaceFactory.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/animation/AnimationBehaviorFactory.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/media/ScaleProperties.h"
#if __has_include("org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.h")
#include "org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.h"
#endif
#if __has_include("org/allbinary/animation/compound/SliderAnimation.h")
#include "org/allbinary/animation/compound/SliderAnimation.h"
#endif







void SliderAnimationInterfaceFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void SliderAnimationInterfaceFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("SliderAnimationInterfaceFactory", "CompoundAnimationInterfaceFactory");
    java_register_method("SliderAnimationInterfaceFactory", "createArray", (void*) SliderAnimationInterfaceFactory_createArray);
    java_register_method("SliderAnimationInterfaceFactory", "createArray(int|)", (void*) SliderAnimationInterfaceFactory_createArray);
    java_register_method("SliderAnimationInterfaceFactory", "createArray@2", (void*) SliderAnimationInterfaceFactory_createArray);
    java_register_method("SliderAnimationInterfaceFactory", "createAnimation", (void*) SliderAnimationInterfaceFactory_createAnimation);
    java_register_method("SliderAnimationInterfaceFactory", "createAnimation(Animation[]|)", (void*) SliderAnimationInterfaceFactory_createAnimation);
    java_register_method("SliderAnimationInterfaceFactory", "createAnimation@2", (void*) SliderAnimationInterfaceFactory_createAnimation);
    java_register_method("SliderAnimationInterfaceFactory", "setInitialScale", (void*) SliderAnimationInterfaceFactory_setInitialScale);
    java_register_method("SliderAnimationInterfaceFactory", "setInitialScale(ScaleProperties|)", (void*) SliderAnimationInterfaceFactory_setInitialScale);
    java_register_method("SliderAnimationInterfaceFactory", "setInitialScale@2", (void*) SliderAnimationInterfaceFactory_setInitialScale);
}

static void SliderAnimationInterfaceFactory_initFields(SliderAnimationInterfaceFactory* this) {
    
    
    this->scaleProperties = (ScaleProperties_staticInit(), ScaleProperties_instance);
}


void SliderAnimationInterfaceFactory_init(SliderAnimationInterfaceFactory* this, AnimationInterfaceFactoryInterface** basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory) {
    SliderAnimationInterfaceFactory_register();
    SliderAnimationInterfaceFactory_staticInit();
        CompoundAnimationInterfaceFactory_init(&this->base, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
        SliderAnimationInterfaceFactory_initFields(this);
        this->width = width;
        this->height = height;
}

SliderAnimationInterfaceFactory* SliderAnimationInterfaceFactory_new(AnimationInterfaceFactoryInterface** basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory) {
    SliderAnimationInterfaceFactory* this = java_object_alloc(sizeof(SliderAnimationInterfaceFactory), "SliderAnimationInterfaceFactory");
    SliderAnimationInterfaceFactory_init(this, basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory);
    return this;
}


Animation** SliderAnimationInterfaceFactory_createArray(SliderAnimationInterfaceFactory* this, int32_t size) {
        return ((IndexedAnimation**) java_array_new(sizeof(IndexedAnimation*), size));
}


Animation* (SliderAnimationInterfaceFactory_createAnimation)(SliderAnimationInterfaceFactory* this, Animation** animationInterfaceArray) {
        return SliderAnimation_new(((IndexedAnimation**) animationInterfaceArray), this->scaleProperties->scaleWidth, this->scaleProperties->scaleHeight, ({ void* c23_receiver = (void*) (this->base.animationBehaviorFactory); ((typeof(&AnimationBehaviorFactory_getOrCreateInstance)) java_virtual_method(c23_receiver, "getOrCreateInstance", "getOrCreateInstance()", (void*) &AnimationBehaviorFactory_getOrCreateInstance))(c23_receiver); }));
}


void SliderAnimationInterfaceFactory_setInitialScale(SliderAnimationInterfaceFactory* this, ScaleProperties* scaleProperties) {
        this->scaleProperties = scaleProperties;
}

