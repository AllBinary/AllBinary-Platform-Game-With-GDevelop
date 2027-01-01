// Generated Code Do Not Modify
#include "org/allbinary/animation/compound/ScrollBarAnimation.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/J2MEUtil.h"
#include "org/allbinary/animation/AnimationBehavior.h"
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


JAVA_REFS_OF(ScrollBarAnimation, &IndexedAnimation_refs, JAVA_FIELD_OFFSET(ScrollBarAnimation, animationInterfaceArray), JAVA_FIELD_OFFSET(ScrollBarAnimation, width), JAVA_FIELD_OFFSET(ScrollBarAnimation, height), JAVA_FIELD_OFFSET(ScrollBarAnimation, dy), JAVA_FIELD_OFFSET(ScrollBarAnimation, value), JAVA_FIELD_OFFSET(ScrollBarAnimation, hasFocus), -1);



static int32_t ScrollBarAnimation_dxhack(ScrollBarAnimation* this);


















static void ScrollBarAnimation_staticInitBody(void) {
    IndexedAnimation_staticInit();
}

void ScrollBarAnimation_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.animation.compound.ScrollBarAnimation", ScrollBarAnimation_staticInitBody);
}

void ScrollBarAnimation_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("ScrollBarAnimation", "IndexedAnimation");
    java_register_class_name("ScrollBarAnimation", "org.allbinary.animation.compound.ScrollBarAnimation");
    java_register_method("ScrollBarAnimation", "dxhack", (void*) ScrollBarAnimation_dxhack);
    java_register_method("ScrollBarAnimation", "dxhack()", (void*) ScrollBarAnimation_dxhack);
    java_register_method("ScrollBarAnimation", "dxhack@1", (void*) ScrollBarAnimation_dxhack);
    java_register_method("ScrollBarAnimation", "setFrame", (void*) ScrollBarAnimation_setFrame);
    java_register_method("ScrollBarAnimation", "setFrame(int|)", (void*) ScrollBarAnimation_setFrame);
    java_register_method("ScrollBarAnimation", "setFrame@2", (void*) ScrollBarAnimation_setFrame);
    java_register_method("ScrollBarAnimation", "getFrame", (void*) ScrollBarAnimation_getFrame);
    java_register_method("ScrollBarAnimation", "getFrame()", (void*) ScrollBarAnimation_getFrame);
    java_register_method("ScrollBarAnimation", "getFrame@1", (void*) ScrollBarAnimation_getFrame);
    java_register_method("ScrollBarAnimation", "getSize", (void*) ScrollBarAnimation_getSize);
    java_register_method("ScrollBarAnimation", "getSize()", (void*) ScrollBarAnimation_getSize);
    java_register_method("ScrollBarAnimation", "getSize@1", (void*) ScrollBarAnimation_getSize);
    java_register_method("ScrollBarAnimation", "previousFrame", (void*) ScrollBarAnimation_previousFrame);
    java_register_method("ScrollBarAnimation", "previousFrame()", (void*) ScrollBarAnimation_previousFrame);
    java_register_method("ScrollBarAnimation", "previousFrame@1", (void*) ScrollBarAnimation_previousFrame);
    java_register_method("ScrollBarAnimation", "setSequence", (void*) ScrollBarAnimation_setSequence);
    java_register_method("ScrollBarAnimation", "setSequence(int[]|)", (void*) ScrollBarAnimation_setSequence);
    java_register_method("ScrollBarAnimation", "setSequence@2", (void*) ScrollBarAnimation_setSequence);
    java_register_method("ScrollBarAnimation", "getSequence", (void*) ScrollBarAnimation_getSequence);
    java_register_method("ScrollBarAnimation", "getSequence()", (void*) ScrollBarAnimation_getSequence);
    java_register_method("ScrollBarAnimation", "getSequence@1", (void*) ScrollBarAnimation_getSequence);
    java_register_method("ScrollBarAnimation", "nextFrame", (void*) ScrollBarAnimation_nextFrame);
    java_register_method("ScrollBarAnimation", "nextFrame()", (void*) ScrollBarAnimation_nextFrame);
    java_register_method("ScrollBarAnimation", "nextFrame@1", (void*) ScrollBarAnimation_nextFrame);
    java_register_method("ScrollBarAnimation", "paintXY", (void*) ScrollBarAnimation_paintXY);
    java_register_method("ScrollBarAnimation", "paintXY(Graphics|int|int|)", (void*) ScrollBarAnimation_paintXY);
    java_register_method("ScrollBarAnimation", "paintXY@4", (void*) ScrollBarAnimation_paintXY);
    java_register_method("ScrollBarAnimation", "paintThreedXYZ", (void*) ScrollBarAnimation_paintThreedXYZ);
    java_register_method("ScrollBarAnimation", "paintThreedXYZ(Graphics|int|int|int|)", (void*) ScrollBarAnimation_paintThreedXYZ);
    java_register_method("ScrollBarAnimation", "paintThreedXYZ@5", (void*) ScrollBarAnimation_paintThreedXYZ);
    java_register_method("ScrollBarAnimation", "getAnimationInterfaceArray", (void*) ScrollBarAnimation_getAnimationInterfaceArray);
    java_register_method("ScrollBarAnimation", "getAnimationInterfaceArray()", (void*) ScrollBarAnimation_getAnimationInterfaceArray);
    java_register_method("ScrollBarAnimation", "getAnimationInterfaceArray@1", (void*) ScrollBarAnimation_getAnimationInterfaceArray);
    java_register_method("ScrollBarAnimation", "setAnimationInterfaceArray", (void*) ScrollBarAnimation_setAnimationInterfaceArray);
    java_register_method("ScrollBarAnimation", "setAnimationInterfaceArray(IndexedAnimation[]|)", (void*) ScrollBarAnimation_setAnimationInterfaceArray);
    java_register_method("ScrollBarAnimation", "setAnimationInterfaceArray@2", (void*) ScrollBarAnimation_setAnimationInterfaceArray);
    java_register_method("ScrollBarAnimation", "setValue", (void*) ScrollBarAnimation_setValue);
    java_register_method("ScrollBarAnimation", "setValue(int|)", (void*) ScrollBarAnimation_setValue);
    java_register_method("ScrollBarAnimation", "setValue@2", (void*) ScrollBarAnimation_setValue);
    java_register_method("ScrollBarAnimation", "setValue2", (void*) ScrollBarAnimation_setValue2);
    java_register_method("ScrollBarAnimation", "setValue2(int|)", (void*) ScrollBarAnimation_setValue2);
    java_register_method("ScrollBarAnimation", "setValue2@2", (void*) ScrollBarAnimation_setValue2);
    java_register_method("ScrollBarAnimation", "getThumbDy", (void*) ScrollBarAnimation_getThumbDy);
    java_register_method("ScrollBarAnimation", "getThumbDy()", (void*) ScrollBarAnimation_getThumbDy);
    java_register_method("ScrollBarAnimation", "getThumbDy@1", (void*) ScrollBarAnimation_getThumbDy);
    java_register_method("ScrollBarAnimation", "getThumbHeight", (void*) ScrollBarAnimation_getThumbHeight);
    java_register_method("ScrollBarAnimation", "getThumbHeight()", (void*) ScrollBarAnimation_getThumbHeight);
    java_register_method("ScrollBarAnimation", "getThumbHeight@1", (void*) ScrollBarAnimation_getThumbHeight);
    java_register_method("ScrollBarAnimation", "getValue", (void*) ScrollBarAnimation_getValue);
    java_register_method("ScrollBarAnimation", "getValue()", (void*) ScrollBarAnimation_getValue);
    java_register_method("ScrollBarAnimation", "getValue@1", (void*) ScrollBarAnimation_getValue);
    java_register_method("ScrollBarAnimation", "setFocus", (void*) ScrollBarAnimation_setFocus);
    java_register_method("ScrollBarAnimation", "setFocus(boolean|)", (void*) ScrollBarAnimation_setFocus);
    java_register_method("ScrollBarAnimation", "setFocus@2", (void*) ScrollBarAnimation_setFocus);
    registered = true;
}

static void ScrollBarAnimation_initFields(ScrollBarAnimation* this) {
    
    
    
    
    
    
}


void ScrollBarAnimation_init(ScrollBarAnimation* this, IndexedAnimation** animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior) {
    ScrollBarAnimation_register();
    ScrollBarAnimation_staticInit();
        J_S(IndexedAnimation_init(&this->base, animationBehavior));
        ScrollBarAnimation_initFields(this);
        J_S(J_SET(this->animationInterfaceArray, animationInterfaceArray));
        J_S(J_SET(this->dy, J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 3)))); ((typeof(&Animation_getDy)) java_virtual_method(c23_receiver, "getDy", "getDy()", (void*) &Animation_getDy))(c23_receiver); }))));
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
}

ScrollBarAnimation* ScrollBarAnimation_new(IndexedAnimation** animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior) {
    ScrollBarAnimation* this = JAVA_NEW(ScrollBarAnimation);
    ScrollBarAnimation_init(this, animationInterfaceArray, width, height, animationBehavior);
    return this;
}


static int32_t ScrollBarAnimation_dxhack(ScrollBarAnimation* this) {
        if (J_X(J2MEUtil_isHTML())) {
            return J_X(J_X(J_X(J_F(this->height) * 2) / 3));
        } else {
            return J_X(J_F(this->height));
        }
}


void ScrollBarAnimation_setFrame(ScrollBarAnimation* this, int32_t frameIndex) {
        for (int32_t index = J_X(J_X(java_array_length(J_F(this->animationInterfaceArray)))); --index >= 0; ) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), index)))); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, frameIndex); }));
        }
}


int32_t ScrollBarAnimation_getFrame(ScrollBarAnimation* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 0)))); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); })));
}


int32_t ScrollBarAnimation_getSize(ScrollBarAnimation* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 0)))); ((typeof(&IndexedAnimation_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &IndexedAnimation_getSize))(c23_receiver); })));
}


void ScrollBarAnimation_previousFrame(ScrollBarAnimation* this) {
        for (int32_t index = J_X(J_X(java_array_length(J_F(this->animationInterfaceArray)))); --index >= 0; ) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), index)))); ((typeof(&IndexedAnimation_previousFrame)) java_virtual_method(c23_receiver, "previousFrame", "previousFrame()", (void*) &IndexedAnimation_previousFrame))(c23_receiver); }));
        }
}


void (ScrollBarAnimation_setSequence)(ScrollBarAnimation* this, int32_t* sequence) {
}


int32_t* ScrollBarAnimation_getSequence(ScrollBarAnimation* this) {
        return J_X(J_X(PrimitiveIntUtil_getArrayInstance()));
}


// throws Exception
void ScrollBarAnimation_nextFrame(ScrollBarAnimation* this) {
        for (int32_t index = J_X(J_X(java_array_length(J_F(this->animationInterfaceArray)))); --index >= 0; ) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), index)))); ((typeof(&Animation_nextFrame)) java_virtual_method(c23_receiver, "nextFrame", "nextFrame()", (void*) &Animation_nextFrame))(c23_receiver); }));
        }
}


void ScrollBarAnimation_paintXY(ScrollBarAnimation* this, Graphics* graphics, int32_t x, int32_t y) {
        int32_t size = J_X(J_X(java_array_length(J_F(this->animationInterfaceArray))));
        for (int32_t index = 0; index < size; index++) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), index)))); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, graphics, x, y); }));
        }
}


void ScrollBarAnimation_paintThreedXYZ(ScrollBarAnimation* this, Graphics* graphics, int32_t x, int32_t y, int32_t z) {
        int32_t size = J_X(J_X(java_array_length(J_F(this->animationInterfaceArray))));
        for (int32_t index = 0; index < size; index++) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), index)))); ((typeof(&Animation_paintThreedXYZ)) java_virtual_method(c23_receiver, "paintThreedXYZ", "paintThreedXYZ(Graphics|int|int|int|)", (void*) &Animation_paintThreedXYZ))(c23_receiver, graphics, x, y, z); }));
        }
}


IndexedAnimation** ScrollBarAnimation_getAnimationInterfaceArray(ScrollBarAnimation* this) {
        return J_X(J_F(this->animationInterfaceArray));
}


void ScrollBarAnimation_setAnimationInterfaceArray(ScrollBarAnimation* this, IndexedAnimation** animationInterfaceArray) {
        J_S(J_SET(this->animationInterfaceArray, animationInterfaceArray));
}


void ScrollBarAnimation_setValue(ScrollBarAnimation* this, int32_t value) {
        if (value >= 0 && value < 101) {
            J_S(J_SET(this->value, value));
            int32_t newDy = J_X(J_X(J_F(this->dy) + (J_X(J_X(value * J_F(this->height)) / 100))));
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 3)))); ((typeof(&Animation_setDy)) java_virtual_method(c23_receiver, "setDy", "setDy(int|)", (void*) &Animation_setDy))(c23_receiver, newDy); }));
        }
}


void ScrollBarAnimation_setValue2(ScrollBarAnimation* this, int32_t thumbY) {
        int32_t usedThumbX = thumbY;
        int32_t maxY = J_X(J_F(this->height));
        if (J_X(J_X(thumbY >= J_F(this->dy)) && J_X(thumbY < J_X(J_F(this->dy) + J_F(this->height))))) {
        } else if (thumbY < 0) {
            usedThumbX = 0;
        } else if (thumbY > maxY) {
            usedThumbX = maxY;
        }
        int32_t value = J_X((J_X(java_int32_divide(100 * usedThumbX, J_F(this->height)))));
        if (value > 100) {
            value = 100;
        }
        J_S(((typeof(&ScrollBarAnimation_setValue)) java_virtual_method(this, "setValue", "setValue(int|)", (void*) &ScrollBarAnimation_setValue))(this, value));
}


int32_t ScrollBarAnimation_getThumbDy(ScrollBarAnimation* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 3)))); ((typeof(&Animation_getDy)) java_virtual_method(c23_receiver, "getDy", "getDy()", (void*) &Animation_getDy))(c23_receiver); })));
}


int32_t ScrollBarAnimation_getThumbHeight(ScrollBarAnimation* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->animationInterfaceArray), 3)))); ((typeof(&IndexedAnimation_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &IndexedAnimation_getHeight))(c23_receiver); })));
}


int32_t ScrollBarAnimation_getValue(ScrollBarAnimation* this) {
        return J_X(J_F(this->value));
}


void ScrollBarAnimation_setFocus(ScrollBarAnimation* this, bool hasFocus) {
        J_S(J_SET(this->hasFocus, hasFocus));
}

