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


JAVA_REFS_OF(SliderAnimationInterfaceFactory, &CompoundAnimationInterfaceFactory_refs, JAVA_FIELD_OFFSET(SliderAnimationInterfaceFactory, width), JAVA_FIELD_OFFSET(SliderAnimationInterfaceFactory, height), JAVA_FIELD_OFFSET(SliderAnimationInterfaceFactory, scaleProperties), -1);






static void SliderAnimationInterfaceFactory_staticInitBody(void) {
    CompoundAnimationInterfaceFactory_staticInit();
}

void SliderAnimationInterfaceFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.animation.compound.SliderAnimationInterfaceFactory", SliderAnimationInterfaceFactory_staticInitBody);
}

void SliderAnimationInterfaceFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("SliderAnimationInterfaceFactory", "CompoundAnimationInterfaceFactory");
    java_register_class_name("SliderAnimationInterfaceFactory", "org.allbinary.animation.compound.SliderAnimationInterfaceFactory");
    java_register_method("SliderAnimationInterfaceFactory", "createArray", (void*) SliderAnimationInterfaceFactory_createArray);
    java_register_method("SliderAnimationInterfaceFactory", "createArray(int|)", (void*) SliderAnimationInterfaceFactory_createArray);
    java_register_method("SliderAnimationInterfaceFactory", "createArray@2", (void*) SliderAnimationInterfaceFactory_createArray);
    java_register_method("SliderAnimationInterfaceFactory", "createAnimation", (void*) SliderAnimationInterfaceFactory_createAnimation);
    java_register_method("SliderAnimationInterfaceFactory", "createAnimation(Animation[]|)", (void*) SliderAnimationInterfaceFactory_createAnimation);
    java_register_method("SliderAnimationInterfaceFactory", "createAnimation@2", (void*) SliderAnimationInterfaceFactory_createAnimation);
    java_register_method("SliderAnimationInterfaceFactory", "setInitialScale", (void*) SliderAnimationInterfaceFactory_setInitialScale);
    java_register_method("SliderAnimationInterfaceFactory", "setInitialScale(ScaleProperties|)", (void*) SliderAnimationInterfaceFactory_setInitialScale);
    java_register_method("SliderAnimationInterfaceFactory", "setInitialScale@2", (void*) SliderAnimationInterfaceFactory_setInitialScale);
    registered = true;
}

static void SliderAnimationInterfaceFactory_initFields(SliderAnimationInterfaceFactory* this) {
    
    
    J_S(J_SET(this->scaleProperties, J_LS(ScaleProperties_staticInit(), ScaleProperties_instance)));
}


void SliderAnimationInterfaceFactory_init(SliderAnimationInterfaceFactory* this, AnimationInterfaceFactoryInterface** basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory) {
    SliderAnimationInterfaceFactory_register();
    SliderAnimationInterfaceFactory_staticInit();
        J_S(CompoundAnimationInterfaceFactory_init(&this->base, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory));
        SliderAnimationInterfaceFactory_initFields(this);
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
}

SliderAnimationInterfaceFactory* SliderAnimationInterfaceFactory_new(AnimationInterfaceFactoryInterface** basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory) {
    SliderAnimationInterfaceFactory* this = JAVA_NEW(SliderAnimationInterfaceFactory);
    SliderAnimationInterfaceFactory_init(this, basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory);
    return this;
}


Animation** SliderAnimationInterfaceFactory_createArray(SliderAnimationInterfaceFactory* this, int32_t size) {
        return J_X(J_X(JAVA_ARRAY_NEW(IndexedAnimation*, size)));
}


Animation* (SliderAnimationInterfaceFactory_createAnimation)(SliderAnimationInterfaceFactory* this, Animation** animationInterfaceArray) {
        return J_X(J_X(({ SliderAnimation_staticInit(); auto jo1 = J_X(J_L(J_F(this->scaleProperties)->scaleWidth)); auto jo2 = J_X(J_L(J_F(this->scaleProperties)->scaleHeight)); SliderAnimation_new(((IndexedAnimation**) animationInterfaceArray), jo1, jo2, J_X(({ void* c23_receiver = (void*) (J_F(this->base.animationBehaviorFactory)); ((typeof(&AnimationBehaviorFactory_getOrCreateInstance)) java_virtual_method(c23_receiver, "getOrCreateInstance", "getOrCreateInstance()", (void*) &AnimationBehaviorFactory_getOrCreateInstance))(c23_receiver); }))); })));
}


void SliderAnimationInterfaceFactory_setInitialScale(SliderAnimationInterfaceFactory* this, ScaleProperties* scaleProperties) {
        J_S(J_SET(this->scaleProperties, scaleProperties));
}

