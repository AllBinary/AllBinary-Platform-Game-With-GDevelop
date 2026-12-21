
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/RuntimeException.h"
        
class AnimationInterfaceFactoryInterface;
class IndexedAnimation;
class GDGameLayer;
class GDObject;
class MotionGestureEvent;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/form/GDItemAnimationBehavior.h"
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDTextInputAnimationBehavior: public GDItemAnimationBehavior, public virtual GDGameLayerItemStateListener {

public: GDTextInputAnimationBehavior();

    public: std::vector<IndexedAnimation*> init(GDObject* gdObject, std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray);

    public: void setAnimationArray(std::vector<IndexedAnimation*> animationArray);

    public: void add(GDGameLayer* gameLayer);

    public: void itemStateChanged(GDGameLayer* gameLayerAsItem);

    public: void onMotionGestureEvent(MotionGestureEvent* motionGestureEvent);

    public: void keyPressed(int32_t keyCode);

    public: void setFocus(bool hasFocus);


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/animation/AnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>)
#include <org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>
#endif
#if __has_include("org/allbinary/game/layer/form/GDItemAnimationBehavior.h")
#include "org/allbinary/game/layer/form/GDItemAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/form/GDGameLayerItemStateListener.h")
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"
#endif

        #endif
    
