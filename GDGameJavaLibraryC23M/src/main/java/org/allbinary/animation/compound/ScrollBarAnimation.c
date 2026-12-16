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




static int32_t ScrollBarAnimation_dxhack(ScrollBarAnimation* this);


















void ScrollBarAnimation_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void ScrollBarAnimation_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("ScrollBarAnimation", "IndexedAnimation");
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
}

static void ScrollBarAnimation_initFields(ScrollBarAnimation* this) {
    
    
    
    
    
    
}


void ScrollBarAnimation_init(ScrollBarAnimation* this, IndexedAnimation** animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior) {
    ScrollBarAnimation_register();
    ScrollBarAnimation_staticInit();
        IndexedAnimation_init(&this->base, animationBehavior);
        ScrollBarAnimation_initFields(this);
        this->animationInterfaceArray = animationInterfaceArray;
        this->dy = ({ void* c23_receiver = (void*) (this->animationInterfaceArray[3]); ((typeof(&Animation_getDy)) java_virtual_method(c23_receiver, "getDy", "getDy()", (void*) &Animation_getDy))(c23_receiver); });
        this->width = width;
        this->height = height;
}

ScrollBarAnimation* ScrollBarAnimation_new(IndexedAnimation** animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior) {
    ScrollBarAnimation* this = java_object_alloc(sizeof(ScrollBarAnimation), "ScrollBarAnimation");
    ScrollBarAnimation_init(this, animationInterfaceArray, width, height, animationBehavior);
    return this;
}


static int32_t ScrollBarAnimation_dxhack(ScrollBarAnimation* this) {
        if (J2MEUtil_isHTML()) {
            return this->height * 2 / 3;
        } else {
            return this->height;
        }
}


void ScrollBarAnimation_setFrame(ScrollBarAnimation* this, int32_t frameIndex) {
        for (int32_t index = java_array_length(this->animationInterfaceArray); --index >= 0; ) {
            ({ void* c23_receiver = (void*) (this->animationInterfaceArray[index]); ((typeof(&IndexedAnimation_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int|)", (void*) &IndexedAnimation_setFrame))(c23_receiver, frameIndex); });
        }
}


int32_t ScrollBarAnimation_getFrame(ScrollBarAnimation* this) {
        return ({ void* c23_receiver = (void*) (this->animationInterfaceArray[0]); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); });
}


int32_t ScrollBarAnimation_getSize(ScrollBarAnimation* this) {
        return ({ void* c23_receiver = (void*) (this->animationInterfaceArray[0]); ((typeof(&IndexedAnimation_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &IndexedAnimation_getSize))(c23_receiver); });
}


void ScrollBarAnimation_previousFrame(ScrollBarAnimation* this) {
        for (int32_t index = java_array_length(this->animationInterfaceArray); --index >= 0; ) {
            ({ void* c23_receiver = (void*) (this->animationInterfaceArray[index]); ((typeof(&IndexedAnimation_previousFrame)) java_virtual_method(c23_receiver, "previousFrame", "previousFrame()", (void*) &IndexedAnimation_previousFrame))(c23_receiver); });
        }
}


void (ScrollBarAnimation_setSequence)(ScrollBarAnimation* this, int32_t* sequence) {
}


int32_t* ScrollBarAnimation_getSequence(ScrollBarAnimation* this) {
        return PrimitiveIntUtil_getArrayInstance();
}


// throws Exception
void ScrollBarAnimation_nextFrame(ScrollBarAnimation* this) {
        for (int32_t index = java_array_length(this->animationInterfaceArray); --index >= 0; ) {
            ({ void* c23_receiver = (void*) (this->animationInterfaceArray[index]); ((typeof(&Animation_nextFrame)) java_virtual_method(c23_receiver, "nextFrame", "nextFrame()", (void*) &Animation_nextFrame))(c23_receiver); });
        }
}


void ScrollBarAnimation_paintXY(ScrollBarAnimation* this, Graphics* graphics, int32_t x, int32_t y) {
        int32_t size = java_array_length(this->animationInterfaceArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->animationInterfaceArray[index]); ((typeof(&Animation_paintXY)) java_virtual_method(c23_receiver, "paintXY", "paintXY(Graphics|int|int|)", (void*) &Animation_paintXY))(c23_receiver, graphics, x, y); });
        }
}


void ScrollBarAnimation_paintThreedXYZ(ScrollBarAnimation* this, Graphics* graphics, int32_t x, int32_t y, int32_t z) {
        int32_t size = java_array_length(this->animationInterfaceArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->animationInterfaceArray[index]); ((typeof(&Animation_paintThreedXYZ)) java_virtual_method(c23_receiver, "paintThreedXYZ", "paintThreedXYZ(Graphics|int|int|int|)", (void*) &Animation_paintThreedXYZ))(c23_receiver, graphics, x, y, z); });
        }
}


IndexedAnimation** ScrollBarAnimation_getAnimationInterfaceArray(ScrollBarAnimation* this) {
        return this->animationInterfaceArray;
}


void ScrollBarAnimation_setAnimationInterfaceArray(ScrollBarAnimation* this, IndexedAnimation** animationInterfaceArray) {
        this->animationInterfaceArray = animationInterfaceArray;
}


void ScrollBarAnimation_setValue(ScrollBarAnimation* this, int32_t value) {
        if (value >= 0 && value < 101) {
            this->value = value;
            int32_t newDy = this->dy + (value * this->height / 100);
            ({ void* c23_receiver = (void*) (this->animationInterfaceArray[3]); ((typeof(&Animation_setDy)) java_virtual_method(c23_receiver, "setDy", "setDy(int|)", (void*) &Animation_setDy))(c23_receiver, newDy); });
        }
}


void ScrollBarAnimation_setValue2(ScrollBarAnimation* this, int32_t thumbY) {
        int32_t usedThumbX = thumbY;
        int32_t maxY = this->height;
        if (thumbY >= this->dy && thumbY < this->dy + this->height) {
        } else if (thumbY < 0) {
            usedThumbX = 0;
        } else if (thumbY > maxY) {
            usedThumbX = maxY;
        }
        int32_t value = (100 * usedThumbX / this->height);
        if (value > 100) {
            value = 100;
        }
        ((typeof(&ScrollBarAnimation_setValue)) java_virtual_method(this, "setValue", "setValue(int|)", (void*) &ScrollBarAnimation_setValue))(this, value);
}


int32_t ScrollBarAnimation_getThumbDy(ScrollBarAnimation* this) {
        return ({ void* c23_receiver = (void*) (this->animationInterfaceArray[3]); ((typeof(&Animation_getDy)) java_virtual_method(c23_receiver, "getDy", "getDy()", (void*) &Animation_getDy))(c23_receiver); });
}


int32_t ScrollBarAnimation_getThumbHeight(ScrollBarAnimation* this) {
        return ({ void* c23_receiver = (void*) (this->animationInterfaceArray[3]); ((typeof(&IndexedAnimation_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &IndexedAnimation_getHeight))(c23_receiver); });
}


int32_t ScrollBarAnimation_getValue(ScrollBarAnimation* this) {
        return this->value;
}


void ScrollBarAnimation_setFocus(ScrollBarAnimation* this, bool hasFocus) {
        this->hasFocus = hasFocus;
}

