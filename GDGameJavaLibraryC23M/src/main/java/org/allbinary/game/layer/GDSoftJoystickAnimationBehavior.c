// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h"
#include "org/allbinary/game/layout/GDConfig.h"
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
#if __has_include("org/allbinary/game/layout/GDConfig.h")
#include "org/allbinary/game/layout/GDConfig.h"
#endif
#if __has_include("org/allbinary/graphics/PointFactory.h")
#include "org/allbinary/graphics/PointFactory.h"
#endif


JAVA_REFS_OF(GDSoftJoystickAnimationBehavior, &GDAnimationBehaviorBase_refs, JAVA_FIELD_OFFSET(GDSoftJoystickAnimationBehavior, touchMotionGestureFactory), JAVA_FIELD_OFFSET(GDSoftJoystickAnimationBehavior, initialX), JAVA_FIELD_OFFSET(GDSoftJoystickAnimationBehavior, initialY), -1);




static void GDSoftJoystickAnimationBehavior_staticInitBody(void) {
    GDAnimationBehaviorBase_staticInit();
}

void GDSoftJoystickAnimationBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior", GDSoftJoystickAnimationBehavior_staticInitBody);
}

void GDSoftJoystickAnimationBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSoftJoystickAnimationBehavior", "GDAnimationBehaviorBase");
    java_register_class_name("GDSoftJoystickAnimationBehavior", "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior");
    java_register_method("GDSoftJoystickAnimationBehavior", "<new>", (void*) GDSoftJoystickAnimationBehavior_new);
    java_register_method("GDSoftJoystickAnimationBehavior", "init", (void*) GDSoftJoystickAnimationBehavior_initMethod);
    java_register_method("GDSoftJoystickAnimationBehavior", "init(GDObject|AnimationInterfaceFactoryInterface[]|)", (void*) GDSoftJoystickAnimationBehavior_initMethod);
    java_register_method("GDSoftJoystickAnimationBehavior", "init@3", (void*) GDSoftJoystickAnimationBehavior_initMethod);
    java_register_method("GDSoftJoystickAnimationBehavior", "set", (void*) GDSoftJoystickAnimationBehavior_set);
    java_register_method("GDSoftJoystickAnimationBehavior", "set(GDGameLayer|GDObject|)", (void*) GDSoftJoystickAnimationBehavior_set);
    java_register_method("GDSoftJoystickAnimationBehavior", "set@3", (void*) GDSoftJoystickAnimationBehavior_set);
    registered = true;
}

static void GDSoftJoystickAnimationBehavior_initFields(GDSoftJoystickAnimationBehavior* this) {
    J_S(J_SET(this->touchMotionGestureFactory, J_X(TouchMotionGestureFactory_getInstance())));
    
    
}

void GDSoftJoystickAnimationBehavior_init(GDSoftJoystickAnimationBehavior* this) {
    GDSoftJoystickAnimationBehavior_register();
    GDSoftJoystickAnimationBehavior_staticInit();
    GDAnimationBehaviorBase_init(&this->base);
    GDSoftJoystickAnimationBehavior_initFields(this);
}

GDSoftJoystickAnimationBehavior* GDSoftJoystickAnimationBehavior_new(void) {
    GDSoftJoystickAnimationBehavior* this = JAVA_NEW(GDSoftJoystickAnimationBehavior);
    GDSoftJoystickAnimationBehavior_init(this);
    return this;
}


IndexedAnimation** GDSoftJoystickAnimationBehavior_initMethod(GDSoftJoystickAnimationBehavior* this, GDObject* gdObject, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray) {
        J_VAR(IndexedAnimation**, indexedAnimationArray, J_X(GDAnimationBehaviorBase_initMethod((&this->base), gdObject, animationInterfaceFactoryInterfaceArray)));
        J_VAR(SimultaneousCompoundIndexedAnimation*, simultaneousCompoundIndexedAnimation, J_X(((SimultaneousCompoundIndexedAnimation*) J_F((*JAVA_AT(indexedAnimationArray, 0))))));
        J_VAR(Animation*, animation, J_L((*JAVA_AT(J_X(({ void* c23_receiver = (void*) (simultaneousCompoundIndexedAnimation); ((typeof(&SimultaneousCompoundIndexedAnimation_getAnimationInterfaceArray)) java_virtual_method(c23_receiver, "getAnimationInterfaceArray", "getAnimationInterfaceArray()", (void*) &SimultaneousCompoundIndexedAnimation_getAnimationInterfaceArray))(c23_receiver); })), 1))));
        if (J_X(({ void* c23_receiver = (void*) (J_X(GDConfig_getInstance())); ((typeof(&GDConfig_isFingerControls)) java_virtual_method(c23_receiver, "isFingerControls", "isFingerControls()", (void*) &GDConfig_isFingerControls))(c23_receiver); }))) {
            J_S(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDx)) java_virtual_method(c23_receiver, "setDx", "setDx(int|)", (void*) &Animation_setDx))(c23_receiver, J_X(J_F(gdObject->width) >> 2)); }));
            J_S(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDy)) java_virtual_method(c23_receiver, "setDy", "setDy(int|)", (void*) &Animation_setDy))(c23_receiver, J_X(J_F(gdObject->height) >> 2)); }));
        }
        J_S(J_SET(this->initialX, J_X(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_getDx)) java_virtual_method(c23_receiver, "getDx", "getDx()", (void*) &Animation_getDx))(c23_receiver); }))));
        J_S(J_SET(this->initialY, J_X(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_getDy)) java_virtual_method(c23_receiver, "getDy", "getDy()", (void*) &Animation_getDy))(c23_receiver); }))));
        return J_X(indexedAnimationArray);
}


// throws Exception
void GDSoftJoystickAnimationBehavior_set(GDSoftJoystickAnimationBehavior* this, GDGameLayer* gameLayer, GDObject* gdObject) {
        J_VAR(SimultaneousCompoundIndexedAnimation*, simultaneousCompoundIndexedAnimation, J_X(((SimultaneousCompoundIndexedAnimation*) J_L((*JAVA_AT(J_X(({ void* c23_receiver = (void*) (gameLayer); ((typeof(&GDGameLayer_getIndexedAnimationInterfaceArray)) java_virtual_method(c23_receiver, "getIndexedAnimationInterfaceArray", "getIndexedAnimationInterfaceArray()", (void*) &GDGameLayer_getIndexedAnimationInterfaceArray))(c23_receiver); })), 0))))));
        J_VAR(Animation*, animation, J_L((*JAVA_AT(J_X(({ void* c23_receiver = (void*) (simultaneousCompoundIndexedAnimation); ((typeof(&SimultaneousCompoundIndexedAnimation_getAnimationInterfaceArray)) java_virtual_method(c23_receiver, "getAnimationInterfaceArray", "getAnimationInterfaceArray()", (void*) &SimultaneousCompoundIndexedAnimation_getAnimationInterfaceArray))(c23_receiver); })), 1))));
        J_VAR(SoftJoystickInterface*, softJoystickInterface, ((SoftJoystickInterface*) gdObject));
        J_VAR(GPoint*, point, J_X(SoftJoystickInterface_getPoint(softJoystickInterface)));
        if (J_X(point == J_L(J_X(PointFactory_getInstance())->ZERO_ZERO))) {
            J_S(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDx)) java_virtual_method(c23_receiver, "setDx", "setDx(int|)", (void*) &Animation_setDx))(c23_receiver, J_F(this->initialX)); }));
            J_S(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDy)) java_virtual_method(c23_receiver, "setDy", "setDy(int|)", (void*) &Animation_setDy))(c23_receiver, J_F(this->initialY)); }));
        } else {
            J_S(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDx)) java_virtual_method(c23_receiver, "setDx", "setDx(int|)", (void*) &Animation_setDx))(c23_receiver, J_X(({ auto jo1 = J_X(J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo2 - J_X(({ void* c23_receiver = (void*) (gameLayer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); }))); jo1 - (J_X(J_X(({ void* c23_receiver = (void*) (gameLayer); ((typeof(&AllBinaryLayer_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &AllBinaryLayer_getWidth))(c23_receiver); })) >> 2)); }))); }));
            J_S(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDy)) java_virtual_method(c23_receiver, "setDy", "setDy(int|)", (void*) &Animation_setDy))(c23_receiver, J_X(({ auto jo3 = J_X(J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo4 - J_X(({ void* c23_receiver = (void*) (gameLayer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); }))); jo3 - (J_X(J_X(({ void* c23_receiver = (void*) (gameLayer); ((typeof(&AllBinaryLayer_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &AllBinaryLayer_getHeight))(c23_receiver); })) >> 2)); }))); }));
        }
}

