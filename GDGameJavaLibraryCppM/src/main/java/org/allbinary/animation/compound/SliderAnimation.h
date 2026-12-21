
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

    private: std::vector<IndexedAnimation*> animationInterfaceArray;

    private: int32_t width= 0;

    private: int32_t height= 0;

    private: int32_t dx= 0;

    private: int32_t value= 0;

    /*protected*/ public: bool hasFocus= false;

public: SliderAnimation(std::vector<IndexedAnimation*> animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior);

    private: int32_t dxhack();

    public: void setFrame(int32_t frameIndex);

    public: int32_t getFrame();

    public: int32_t getSize();

    public: void previousFrame();

    public: void setSequence(std::vector<int32_t> sequence);

    public: std::vector<int32_t> getSequence();

                //@Throws(Exception.constructor)
            
    public: void nextFrame();

    public: void paintXY(Graphics* graphics, int32_t x, int32_t y);

    public: void paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z);

    public: std::vector<IndexedAnimation*>& getAnimationInterfaceArray();

    public: void setAnimationInterfaceArray(std::vector<IndexedAnimation*> animationInterfaceArray);

    public: void setValue(int32_t value);

    public: void setValue2(int32_t thumbX);

    public: int32_t getThumbDx();

    public: int32_t getThumbWidth();

    public: int32_t getValue();

    public: void setFocus(bool hasFocus);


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
    
