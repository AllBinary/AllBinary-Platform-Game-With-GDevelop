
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/form/GDTextInputAnimationBehavior.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/RuntimeException.h"
        
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/form/GDItemAnimationBehavior.h")
#include "org/allbinary/game/layer/form/GDItemAnimationBehavior.h"
#elif __has_include("GDItemAnimationBehavior.h")
#include "GDItemAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/form/GDGameLayerItemStateListener.h")
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"
#elif __has_include("GDGameLayerItemStateListener.h")
#include "GDGameLayerItemStateListener.h"
#endif


GDTextInputAnimationBehavior::GDTextInputAnimationBehavior(){
}


    auto GDTextInputAnimationBehavior::init(GDObject* gdObject, std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray) -> std::vector<IndexedAnimation*>{



                            throw RuntimeException();
                    
}


    auto GDTextInputAnimationBehavior::setAnimationArray(std::vector<IndexedAnimation*> animationArray) -> void{
}


    auto GDTextInputAnimationBehavior::add(GDGameLayer* gameLayer) -> void{
}


    auto GDTextInputAnimationBehavior::itemStateChanged(GDGameLayer* gameLayerAsItem) -> void{
}


    auto GDTextInputAnimationBehavior::onMotionGestureEvent(MotionGestureEvent* motionGestureEvent) -> void{
}


    auto GDTextInputAnimationBehavior::keyPressed(int32_t keyCode) -> void{
}


    auto GDTextInputAnimationBehavior::setFocus(bool hasFocus) -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIOR_CPP
