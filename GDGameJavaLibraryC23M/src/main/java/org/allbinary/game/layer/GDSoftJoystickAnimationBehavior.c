// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/graphics/GPoint.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/SoftJoystickInterface.h")
#include "org/allbinary/game/layer/SoftJoystickInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/graphics/PointFactory.h")
#include "org/allbinary/graphics/PointFactory.h"
#endif





void GDSoftJoystickAnimationBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDSoftJoystickAnimationBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSoftJoystickAnimationBehavior", "GDAnimationBehaviorBase");
    java_register_method("GDSoftJoystickAnimationBehavior", "<new>", (void*) GDSoftJoystickAnimationBehavior_new);
    java_register_method("GDSoftJoystickAnimationBehavior", "init", (void*) GDSoftJoystickAnimationBehavior_initMethod);
    java_register_method("GDSoftJoystickAnimationBehavior", "init(GDObject|AnimationInterfaceFactoryInterface[]|)", (void*) GDSoftJoystickAnimationBehavior_initMethod);
    java_register_method("GDSoftJoystickAnimationBehavior", "init@3", (void*) GDSoftJoystickAnimationBehavior_initMethod);
    java_register_method("GDSoftJoystickAnimationBehavior", "set", (void*) GDSoftJoystickAnimationBehavior_set);
    java_register_method("GDSoftJoystickAnimationBehavior", "set(GDGameLayer|GDObject|)", (void*) GDSoftJoystickAnimationBehavior_set);
    java_register_method("GDSoftJoystickAnimationBehavior", "set@3", (void*) GDSoftJoystickAnimationBehavior_set);
}

static void GDSoftJoystickAnimationBehavior_initFields(GDSoftJoystickAnimationBehavior* this) {
    this->touchMotionGestureFactory = TouchMotionGestureFactory_getInstance();
    
    
}

void GDSoftJoystickAnimationBehavior_init(GDSoftJoystickAnimationBehavior* this) {
    GDSoftJoystickAnimationBehavior_register();
    GDSoftJoystickAnimationBehavior_staticInit();
    GDAnimationBehaviorBase_init(&this->base);
    GDSoftJoystickAnimationBehavior_initFields(this);
}

GDSoftJoystickAnimationBehavior* GDSoftJoystickAnimationBehavior_new(void) {
    GDSoftJoystickAnimationBehavior* this = java_object_alloc(sizeof(GDSoftJoystickAnimationBehavior), "GDSoftJoystickAnimationBehavior");
    GDSoftJoystickAnimationBehavior_init(this);
    return this;
}


IndexedAnimation** GDSoftJoystickAnimationBehavior_initMethod(GDSoftJoystickAnimationBehavior* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray) {
        IndexedAnimation** indexedAnimationArray = GDAnimationBehaviorBase_initMethod((&this->base), gdObject, animationInterfaceFactoryInterfaceArray);
        SimultaneousCompoundIndexedAnimation* simultaneousCompoundIndexedAnimation = ((SimultaneousCompoundIndexedAnimation*) indexedAnimationArray[0]);
        Animation* animation = ({ void* c23_receiver = (void*) (simultaneousCompoundIndexedAnimation); ((typeof(&SimultaneousCompoundIndexedAnimation_getAnimationInterfaceArray)) java_virtual_method(c23_receiver, "getAnimationInterfaceArray", "getAnimationInterfaceArray()", (void*) &SimultaneousCompoundIndexedAnimation_getAnimationInterfaceArray))(c23_receiver); })[1];
        this->initialX = ({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_getDx)) java_virtual_method(c23_receiver, "getDx", "getDx()", (void*) &Animation_getDx))(c23_receiver); });
        this->initialY = ({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_getDy)) java_virtual_method(c23_receiver, "getDy", "getDy()", (void*) &Animation_getDy))(c23_receiver); });
        return indexedAnimationArray;
}


// throws Exception
void GDSoftJoystickAnimationBehavior_set(GDSoftJoystickAnimationBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject) {
        SimultaneousCompoundIndexedAnimation* simultaneousCompoundIndexedAnimation = ((SimultaneousCompoundIndexedAnimation*) ({ void* c23_receiver = (void*) (gameLayer); ((typeof(&GDGameLayer_getIndexedAnimationInterfaceArray)) java_virtual_method(c23_receiver, "getIndexedAnimationInterfaceArray", "getIndexedAnimationInterfaceArray()", (void*) &GDGameLayer_getIndexedAnimationInterfaceArray))(c23_receiver); })[0]);
        Animation* animation = ({ void* c23_receiver = (void*) (simultaneousCompoundIndexedAnimation); ((typeof(&SimultaneousCompoundIndexedAnimation_getAnimationInterfaceArray)) java_virtual_method(c23_receiver, "getAnimationInterfaceArray", "getAnimationInterfaceArray()", (void*) &SimultaneousCompoundIndexedAnimation_getAnimationInterfaceArray))(c23_receiver); })[1];
        SoftJoystickInterface* softJoystickInterface = ((SoftJoystickInterface*) gdObject);
        GPoint* point = SoftJoystickInterface_getPoint(softJoystickInterface);
        if (point == PointFactory_getInstance()->ZERO_ZERO) {
            ({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDx)) java_virtual_method(c23_receiver, "setDx", "setDx(int|)", (void*) &Animation_setDx))(c23_receiver, this->initialX); });
            ({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDy)) java_virtual_method(c23_receiver, "setDy", "setDy(int|)", (void*) &Animation_setDy))(c23_receiver, this->initialY); });
        } else {
            ({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDx)) java_virtual_method(c23_receiver, "setDx", "setDx(int|)", (void*) &Animation_setDx))(c23_receiver, ({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }) - ({ void* c23_receiver = (void*) (gameLayer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }) - (({ void* c23_receiver = (void*) (gameLayer); ((typeof(&AllBinaryLayer_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &AllBinaryLayer_getWidth))(c23_receiver); }) >> 2)); });
            ({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDy)) java_virtual_method(c23_receiver, "setDy", "setDy(int|)", (void*) &Animation_setDy))(c23_receiver, ({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }) - ({ void* c23_receiver = (void*) (gameLayer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }) - (({ void* c23_receiver = (void*) (gameLayer); ((typeof(&AllBinaryLayer_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &AllBinaryLayer_getHeight))(c23_receiver); }) >> 2)); });
        }
}

