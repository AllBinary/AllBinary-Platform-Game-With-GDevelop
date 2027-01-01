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


JAVA_REFS_OF(ScrollBarAnimationInterfaceFactory, &CompoundAnimationInterfaceFactory_refs, JAVA_FIELD_OFFSET(ScrollBarAnimationInterfaceFactory, width), JAVA_FIELD_OFFSET(ScrollBarAnimationInterfaceFactory, height), JAVA_FIELD_OFFSET(ScrollBarAnimationInterfaceFactory, scaleProperties), -1);






static void ScrollBarAnimationInterfaceFactory_staticInitBody(void) {
    CompoundAnimationInterfaceFactory_staticInit();
}

void ScrollBarAnimationInterfaceFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory", ScrollBarAnimationInterfaceFactory_staticInitBody);
}

void ScrollBarAnimationInterfaceFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("ScrollBarAnimationInterfaceFactory", "CompoundAnimationInterfaceFactory");
    java_register_class_name("ScrollBarAnimationInterfaceFactory", "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory");
    java_register_method("ScrollBarAnimationInterfaceFactory", "createArray", (void*) ScrollBarAnimationInterfaceFactory_createArray);
    java_register_method("ScrollBarAnimationInterfaceFactory", "createArray(int|)", (void*) ScrollBarAnimationInterfaceFactory_createArray);
    java_register_method("ScrollBarAnimationInterfaceFactory", "createArray@2", (void*) ScrollBarAnimationInterfaceFactory_createArray);
    java_register_method("ScrollBarAnimationInterfaceFactory", "createAnimation", (void*) ScrollBarAnimationInterfaceFactory_createAnimation);
    java_register_method("ScrollBarAnimationInterfaceFactory", "createAnimation(Animation[]|)", (void*) ScrollBarAnimationInterfaceFactory_createAnimation);
    java_register_method("ScrollBarAnimationInterfaceFactory", "createAnimation@2", (void*) ScrollBarAnimationInterfaceFactory_createAnimation);
    java_register_method("ScrollBarAnimationInterfaceFactory", "setInitialScale", (void*) ScrollBarAnimationInterfaceFactory_setInitialScale);
    java_register_method("ScrollBarAnimationInterfaceFactory", "setInitialScale(ScaleProperties|)", (void*) ScrollBarAnimationInterfaceFactory_setInitialScale);
    java_register_method("ScrollBarAnimationInterfaceFactory", "setInitialScale@2", (void*) ScrollBarAnimationInterfaceFactory_setInitialScale);
    registered = true;
}

static void ScrollBarAnimationInterfaceFactory_initFields(ScrollBarAnimationInterfaceFactory* this) {
    
    
    J_S(J_SET(this->scaleProperties, J_LS(ScaleProperties_staticInit(), ScaleProperties_instance)));
}


void ScrollBarAnimationInterfaceFactory_init(ScrollBarAnimationInterfaceFactory* this, AnimationInterfaceFactoryInterface** basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory) {
    ScrollBarAnimationInterfaceFactory_register();
    ScrollBarAnimationInterfaceFactory_staticInit();
        J_S(CompoundAnimationInterfaceFactory_init(&this->base, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory));
        ScrollBarAnimationInterfaceFactory_initFields(this);
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
}

ScrollBarAnimationInterfaceFactory* ScrollBarAnimationInterfaceFactory_new(AnimationInterfaceFactoryInterface** basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory) {
    ScrollBarAnimationInterfaceFactory* this = JAVA_NEW(ScrollBarAnimationInterfaceFactory);
    ScrollBarAnimationInterfaceFactory_init(this, basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory);
    return this;
}


Animation** ScrollBarAnimationInterfaceFactory_createArray(ScrollBarAnimationInterfaceFactory* this, int32_t size) {
        return J_X(J_X(JAVA_ARRAY_NEW(IndexedAnimation*, size)));
}


Animation* (ScrollBarAnimationInterfaceFactory_createAnimation)(ScrollBarAnimationInterfaceFactory* this, Animation** animationInterfaceArray) {
        return J_X(J_X(({ ScrollBarAnimation_staticInit(); auto jo1 = J_X(J_L(J_F(this->scaleProperties)->scaleWidth)); auto jo2 = J_X(J_L(J_F(this->scaleProperties)->scaleHeight)); ScrollBarAnimation_new(((IndexedAnimation**) animationInterfaceArray), jo1, jo2, J_X(({ void* c23_receiver = (void*) (J_F(this->base.animationBehaviorFactory)); ((typeof(&AnimationBehaviorFactory_getOrCreateInstance)) java_virtual_method(c23_receiver, "getOrCreateInstance", "getOrCreateInstance()", (void*) &AnimationBehaviorFactory_getOrCreateInstance))(c23_receiver); }))); })));
}


void ScrollBarAnimationInterfaceFactory_setInitialScale(ScrollBarAnimationInterfaceFactory* this, ScaleProperties* scaleProperties) {
        J_S(J_SET(this->scaleProperties, scaleProperties));
}

