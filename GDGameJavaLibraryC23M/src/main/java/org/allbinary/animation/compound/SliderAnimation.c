// Generated Code Do Not Modify
#include "org/allbinary/animation/compound/SliderAnimation.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/J2MEUtil.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/animation/AnimationBehavior.h"
#include "org/allbinary/animation/text/CustomTextAnimation.h"
#include "org/allbinary/game/layer/SWTUtil.h"
#include "org/allbinary/logic/math/PrimitiveIntUtil.h"
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif


JAVA_REFS_OF(SliderAnimation, &IndexedAnimation_refs, JAVA_FIELD_OFFSET(SliderAnimation, animationInterfaceArray), JAVA_FIELD_OFFSET(SliderAnimation, width), JAVA_FIELD_OFFSET(SliderAnimation, height), JAVA_FIELD_OFFSET(SliderAnimation, dx), JAVA_FIELD_OFFSET(SliderAnimation, value), JAVA_FIELD_OFFSET(SliderAnimation, hasFocus), -1);



static int32_t SliderAnimation_dxhack(SliderAnimation* this);


















static void SliderAnimation_staticInitBody(void) {
    IndexedAnimation_staticInit();
}

void SliderAnimation_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.animation.compound.SliderAnimation", SliderAnimation_staticInitBody);
}

void SliderAnimation_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("SliderAnimation", "IndexedAnimation");
    java_register_class_name("SliderAnimation", "org.allbinary.animation.compound.SliderAnimation");
    java_register_method("SliderAnimation", "dxhack", (void*) SliderAnimation_dxhack);
    java_register_method("SliderAnimation", "dxhack()", (void*) SliderAnimation_dxhack);
    java_register_method("SliderAnimation", "dxhack@1", (void*) SliderAnimation_dxhack);
    java_register_method("SliderAnimation", "setFrame", (void*) SliderAnimation_setFrame);
    java_register_method("SliderAnimation", "setFrame(int|)", (void*) SliderAnimation_setFrame);
    java_register_method("SliderAnimation", "setFrame@2", (void*) SliderAnimation_setFrame);
    java_register_method("SliderAnimation", "getFrame", (void*) SliderAnimation_getFrame);
    java_register_method("SliderAnimation", "getFrame()", (void*) SliderAnimation_getFrame);
    java_register_method("SliderAnimation", "getFrame@1", (void*) SliderAnimation_getFrame);
    java_register_method("SliderAnimation", "getSize", (void*) SliderAnimation_getSize);
    java_register_method("SliderAnimation", "getSize()", (void*) SliderAnimation_getSize);
    java_register_method("SliderAnimation", "getSize@1", (void*) SliderAnimation_getSize);
    java_register_method("SliderAnimation", "previousFrame", (void*) SliderAnimation_previousFrame);
    java_register_method("SliderAnimation", "previousFrame()", (void*) SliderAnimation_previousFrame);
    java_register_method("SliderAnimation", "previousFrame@1", (void*) SliderAnimation_previousFrame);
    java_register_method("SliderAnimation", "setSequence", (void*) SliderAnimation_setSequence);
    java_register_method("SliderAnimation", "setSequence(int[]|)", (void*) SliderAnimation_setSequence);
    java_register_method("SliderAnimation", "setSequence@2", (void*) SliderAnimation_setSequence);
    java_register_method("SliderAnimation", "getSequence", (void*) SliderAnimation_getSequence);
    java_register_method("SliderAnimation", "getSequence()", (void*) SliderAnimation_getSequence);
    java_register_method("SliderAnimation", "getSequence@1", (void*) SliderAnimation_getSequence);
    java_register_method("SliderAnimation", "nextFrame", (void*) SliderAnimation_nextFrame);
    java_register_method("SliderAnimation", "nextFrame()", (void*) SliderAnimation_nextFrame);
    java_register_method("SliderAnimation", "nextFrame@1", (void*) SliderAnimation_nextFrame);
    java_register_method("SliderAnimation", "paintXY", (void*) SliderAnimation_paintXY);
    java_register_method("SliderAnimation", "paintXY(Graphics|int|int|)", (void*) SliderAnimation_paintXY);
    java_register_method("SliderAnimation", "paintXY@4", (void*) SliderAnimation_paintXY);
    java_register_method("SliderAnimation", "paintThreedXYZ", (void*) SliderAnimation_paintThreedXYZ);
    java_register_method("SliderAnimation", "paintThreedXYZ(Graphics|int|int|int|)", (void*) SliderAnimation_paintThreedXYZ);
    java_register_method("SliderAnimation", "paintThreedXYZ@5", (void*) SliderAnimation_paintThreedXYZ);
    java_register_method("SliderAnimation", "getAnimationInterfaceArray", (void*) SliderAnimation_getAnimationInterfaceArray);
    java_register_method("SliderAnimation", "getAnimationInterfaceArray()", (void*) SliderAnimation_getAnimationInterfaceArray);
    java_register_method("SliderAnimation", "getAnimationInterfaceArray@1", (void*) SliderAnimation_getAnimationInterfaceArray);
    java_register_method("SliderAnimation", "setAnimationInterfaceArray", (void*) SliderAnimation_setAnimationInterfaceArray);
    java_register_method("SliderAnimation", "setAnimationInterfaceArray(IndexedAnimation[]|)", (void*) SliderAnimation_setAnimationInterfaceArray);
    java_register_method("SliderAnimation", "setAnimationInterfaceArray@2", (void*) SliderAnimation_setAnimationInterfaceArray);
    java_register_method("SliderAnimation", "setValue", (void*) SliderAnimation_setValue);
    java_register_method("SliderAnimation", "setValue(int|)", (void*) SliderAnimation_setValue);
    java_register_method("SliderAnimation", "setValue@2", (void*) SliderAnimation_setValue);
    java_register_method("SliderAnimation", "setValue2", (void*) SliderAnimation_setValue2);
    java_register_method("SliderAnimation", "setValue2(int|)", (void*) SliderAnimation_setValue2);
    java_register_method("SliderAnimation", "setValue2@2", (void*) SliderAnimation_setValue2);
    java_register_method("SliderAnimation", "getThumbDx", (void*) SliderAnimation_getThumbDx);
    java_register_method("SliderAnimation", "getThumbDx()", (void*) SliderAnimation_getThumbDx);
    java_register_method("SliderAnimation", "getThumbDx@1", (void*) SliderAnimation_getThumbDx);
    java_register_method("SliderAnimation", "getThumbWidth", (void*) SliderAnimation_getThumbWidth);
    java_register_method("SliderAnimation", "getThumbWidth()", (void*) SliderAnimation_getThumbWidth);
    java_register_method("SliderAnimation", "getThumbWidth@1", (void*) SliderAnimation_getThumbWidth);
    java_register_method("SliderAnimation", "getValue", (void*) SliderAnimation_getValue);
    java_register_method("SliderAnimation", "getValue()", (void*) SliderAnimation_getValue);
    java_register_method("SliderAnimation", "getValue@1", (void*) SliderAnimation_getValue);
    java_register_method("SliderAnimation", "setFocus", (void*) SliderAnimation_setFocus);
    java_register_method("SliderAnimation", "setFocus(boolean|)", (void*) SliderAnimation_setFocus);
    java_register_method("SliderAnimation", "setFocus@2", (void*) SliderAnimation_setFocus);
    registered = true;
}

static void SliderAnimation_initFields(SliderAnimation* this) {
    
    
    
    
    
    
}


void SliderAnimation_init(SliderAnimation* this, IndexedAnimation** animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior) {
    SliderAnimation_register();
    SliderAnimation_staticInit();
        J_S(IndexedAnimation_init(&this->base, animationBehavior));
        SliderAnimation_initFields(this);
        J_S(J_SET(this->animationInterfaceArray, animationInterfaceArray));
        J_S(J_SET(this->dx, J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 3)))); ((typeof(&Animation_getDx)) java_virtual_method(c23_receiver, "getDx", "getDx()", (void*) &Animation_getDx))(c23_receiver); }))));
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_VAR(Animation*, animation, J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 4))));
        if (J_LS(SWTUtil_staticInit(), SWTUtil_isSWT)) {
            int32_t h = J_X(J_X(SliderAnimation_dxhack(this)));
            J_S(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDy)) java_virtual_method(c23_receiver, "setDy", "setDy(int|)", (void*) &Animation_setDy))(c23_receiver, -h / 3 * 2); }));
        } else {
            int32_t h = J_X(J_X(SliderAnimation_dxhack(this)));
            J_S(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_setDy)) java_virtual_method(c23_receiver, "setDy", "setDy(int|)", (void*) &Animation_setDy))(c23_receiver, -h + (h / 10)); }));
        }
}

SliderAnimation* SliderAnimation_new(IndexedAnimation** animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior) {
    SliderAnimation* this = JAVA_NEW(SliderAnimation);
    SliderAnimation_init(this, animationInterfaceArray, width, height, animationBehavior);
    return this;
}


static int32_t SliderAnimation_dxhack(SliderAnimation* this) {
        if (J_X(J2MEUtil_isHTML())) {
            return J_X(J_X(J_X(J_F(this->height) * 2) / 3));
        } else {
            return J_X(J_F(this->height));
        }
}


void SliderAnimation_setFrame(SliderAnimation* this, int32_t frameIndex) {
        for (int32_t index = J_X(J_X(java_array_length(J_F(this->animationInterfaceArray)))); --index >= 0; ) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), index)))); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, frameIndex); }));
        }
}


int32_t SliderAnimation_getFrame(SliderAnimation* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 0)))); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); })));
}


int32_t SliderAnimation_getSize(SliderAnimation* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 0)))); ((typeof(&IndexedAnimation_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &IndexedAnimation_getSize))(c23_receiver); })));
}


void SliderAnimation_previousFrame(SliderAnimation* this) {
        for (int32_t index = J_X(J_X(java_array_length(J_F(this->animationInterfaceArray)))); --index >= 0; ) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), index)))); ((typeof(&IndexedAnimation_previousFrame)) java_virtual_method(c23_receiver, "previousFrame", "previousFrame()", (void*) &IndexedAnimation_previousFrame))(c23_receiver); }));
        }
}


void (SliderAnimation_setSequence)(SliderAnimation* this, int32_t* sequence) {
}


int32_t* SliderAnimation_getSequence(SliderAnimation* this) {
        return J_X(J_X(PrimitiveIntUtil_getArrayInstance()));
}


// throws Exception
void SliderAnimation_nextFrame(SliderAnimation* this) {
        for (int32_t index = J_X(J_X(java_array_length(J_F(this->animationInterfaceArray)))); --index >= 0; ) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), index)))); ((typeof(&Animation_nextFrame)) java_virtual_method(c23_receiver, "nextFrame", "nextFrame()", (void*) &Animation_nextFrame))(c23_receiver); }));
        }
}


void SliderAnimation_paintXY(SliderAnimation* this, Graphics* graphics, int32_t x, int32_t y) {
        int32_t size = J_X(J_X(java_array_length(J_F(this->animationInterfaceArray))));
        for (int32_t index = 0; index < size; index++) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), index)))); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, graphics, x, y); }));
        }
}


void SliderAnimation_paintThreedXYZ(SliderAnimation* this, Graphics* graphics, int32_t x, int32_t y, int32_t z) {
        int32_t size = J_X(J_X(java_array_length(J_F(this->animationInterfaceArray))));
        for (int32_t index = 0; index < size; index++) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), index)))); ((typeof(&Animation_paintThreedXYZ)) java_virtual_method(c23_receiver, "paintThreedXYZ", "paintThreedXYZ(Graphics|int|int|int|)", (void*) &Animation_paintThreedXYZ))(c23_receiver, graphics, x, y, z); }));
        }
}


IndexedAnimation** SliderAnimation_getAnimationInterfaceArray(SliderAnimation* this) {
        return J_X(J_F(this->animationInterfaceArray));
}


void SliderAnimation_setAnimationInterfaceArray(SliderAnimation* this, IndexedAnimation** animationInterfaceArray) {
        J_S(J_SET(this->animationInterfaceArray, animationInterfaceArray));
}


void SliderAnimation_setValue(SliderAnimation* this, int32_t value) {
        if (value >= 0 && value < 101) {
            J_S(J_SET(this->value, value));
            int32_t newDx = J_X(J_X(J_F(this->dx) + (J_X(J_X(value * J_F(this->width)) / 100))));
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 3)))); ((typeof(&Animation_setDx)) java_virtual_method(c23_receiver, "setDx", "setDx(int|)", (void*) &Animation_setDx))(c23_receiver, newDx); }));
            J_VAR(CustomTextAnimation*, customTextAnimation, (J_X(((CustomTextAnimation*) J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 4)))))));
            J_S(({ void* c23_receiver = (void*) (customTextAnimation); ((typeof(&CustomTextAnimation_setText)) java_virtual_method(c23_receiver, "setText", "setText(String|)", (void*) &CustomTextAnimation_setText))(c23_receiver, J_X(java_string_of(J_F(this->value)))); }));
            J_S(({ void* c23_receiver = (void*) (customTextAnimation); ((typeof(&Animation_setDx)) java_virtual_method(c23_receiver, "setDx", "setDx(int|)", (void*) &Animation_setDx))(c23_receiver, J_X(({ auto jo1 = J_X(J_X(newDx + (J_X(J_X(((typeof(&SliderAnimation_getThumbWidth)) java_virtual_method(this, "getThumbWidth", "getThumbWidth()", (void*) &SliderAnimation_getThumbWidth))(this)) / 2)))); jo1 - (J_X(J_X(({ void* c23_receiver = (void*) (customTextAnimation); ((typeof(&CustomTextAnimation_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &CustomTextAnimation_getWidth))(c23_receiver); })) / 2)); }))); }));
        }
}


void SliderAnimation_setValue2(SliderAnimation* this, int32_t thumbX) {
        int32_t usedThumbX = thumbX;
        int32_t maxX = J_X(J_F(this->width));
        if (J_X(J_X(thumbX >= J_F(this->dx)) && J_X(thumbX < J_X(J_F(this->dx) + J_F(this->width))))) {
        } else if (thumbX < 0) {
            usedThumbX = 0;
        } else if (thumbX > maxX) {
            usedThumbX = maxX;
        }
        int32_t value = J_X((J_X(java_int32_divide(100 * usedThumbX, J_F(this->width)))));
        if (value > 100) {
            value = 100;
        }
        J_S(((typeof(&SliderAnimation_setValue)) java_virtual_method(this, "setValue", "setValue(int|)", (void*) &SliderAnimation_setValue))(this, value));
}


int32_t SliderAnimation_getThumbDx(SliderAnimation* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 3)))); ((typeof(&Animation_getDx)) java_virtual_method(c23_receiver, "getDx", "getDx()", (void*) &Animation_getDx))(c23_receiver); })));
}


int32_t SliderAnimation_getThumbWidth(SliderAnimation* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 3)))); ((typeof(&IndexedAnimation_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &IndexedAnimation_getWidth))(c23_receiver); })));
}


int32_t SliderAnimation_getValue(SliderAnimation* this) {
        return J_X(J_F(this->value));
}


void SliderAnimation_setFocus(SliderAnimation* this, bool hasFocus) {
        J_S(J_SET(this->hasFocus, hasFocus));
}

