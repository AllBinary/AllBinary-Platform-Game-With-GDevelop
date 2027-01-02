
        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                *  
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                *  
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                *  
                *  Created By: Travis Berthelot  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_H
        #define ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Integer.h"
        
class Graphics;
class J2MEUtil;
class Animation;
class AnimationBehavior;
#include <org/allbinary/animation/IndexedAnimation.h>
class CustomTextAnimation;
class SWTUtil;
class PrimitiveIntUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Similar to ScollBar
class SliderAnimation: public IndexedAnimation {

    public: using JavaTwoStep = void;
    public: explicit SliderAnimation(JavaBlank javaBlank);
        
    private: JavaArray<IndexedAnimation*> animationInterfaceArray = {};

    private: /*final*/int32_t width = {};

    private: /*final*/int32_t height = {};

    private: int32_t dx = {};

    private: int32_t value = {};

    /*protected*/ public: bool hasFocus = {};

public: SliderAnimation(JavaArray<IndexedAnimation*> animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior);
public: void javaConstruct(JavaArray<IndexedAnimation*> animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior);
    public: //array parameters by reference: temporaries

    private: int32_t dxhack();

    public: virtual void setFrame(int32_t frameIndex);

    public: virtual int32_t getFrame();

    public: virtual int32_t getSize();

    public: virtual void previousFrame();

    public: virtual void setSequence(JavaArray<int32_t> sequence);
    public: //array parameters by reference: temporaries

    public: virtual JavaArray<int32_t> getSequence();

                //@Throws(Exception.constructor)
            
    public: virtual void nextFrame();

    public: virtual void paintXY(Graphics* graphics, int32_t x, int32_t y);

    public: virtual void paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z);

    public: virtual JavaArray<IndexedAnimation*> getAnimationInterfaceArray();

    public: virtual void setAnimationInterfaceArray(JavaArray<IndexedAnimation*> animationInterfaceArray);
    public: //array parameters by reference: temporaries

    public: virtual void setValue(int32_t value);

    public: virtual void setValue2(int32_t thumbX);

    public: virtual int32_t getThumbDx();

    public: virtual int32_t getThumbWidth();

    public: virtual int32_t getValue();

    public: virtual void setFocus(bool hasFocus);


};

            


        #endif //ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_H_COMPLETE)
        #define ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/J2MEUtil.h>)
#include <org/allbinary/J2MEUtil.h>
#endif
#if __has_include(<org/allbinary/animation/Animation.h>)
#include <org/allbinary/animation/Animation.h>
#endif
#if __has_include(<org/allbinary/animation/AnimationBehavior.h>)
#include <org/allbinary/animation/AnimationBehavior.h>
#endif
#if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/animation/text/CustomTextAnimation.h>)
#include <org/allbinary/animation/text/CustomTextAnimation.h>
#endif
#if __has_include(<org/allbinary/game/layer/SWTUtil.h>)
#include <org/allbinary/game/layer/SWTUtil.h>
#endif
#if __has_include(<org/allbinary/logic/math/PrimitiveIntUtil.h>)
#include <org/allbinary/logic/math/PrimitiveIntUtil.h>
#endif

        #endif
    
