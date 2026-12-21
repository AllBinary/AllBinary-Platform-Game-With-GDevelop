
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/form/GDSliderAnimationBehavior.h"
        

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


GDSliderAnimationBehavior::GDSliderAnimationBehavior(){
}


    auto GDSliderAnimationBehavior::init(GDObject* gdObject, std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray) -> std::vector<IndexedAnimation*>{



                            throw RuntimeException();
                    
}


    auto GDSliderAnimationBehavior::setAnimationArray(std::vector<IndexedAnimation*> animationArray) -> void{
}


    auto GDSliderAnimationBehavior::setValue(int32_t value) -> void{
}


    auto GDSliderAnimationBehavior::add(GDGameLayer* gameLayer) -> void{
}


    auto GDSliderAnimationBehavior::itemStateChanged(GDGameLayer* gameLayerAsItem) -> void{
}


    auto GDSliderAnimationBehavior::Value() -> int32_t{



                            throw RuntimeException();
                    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIOR_CPP
