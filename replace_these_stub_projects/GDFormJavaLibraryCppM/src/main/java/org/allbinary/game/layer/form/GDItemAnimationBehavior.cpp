
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/form/GDItemAnimationBehavior.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/game/input/GameKey.h>

      
#include <org/allbinary/game/input/GameKeyFactory.h>

      
#include <org/allbinary/game/layer/GDAnimationBehaviorBase.h>

      
#include <org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDItemAnimationBehavior::GDItemAnimationBehavior() : gameKeyFactory(GameKeyFactory::getInstance()) {
        }
        
    auto GDItemAnimationBehavior::select(GameKey* gameKey, int32_t keyCode) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDItemAnimationBehavior::onMotionGestureEvent(MotionGestureEvent* motionGestureEvent) -> void{
}


    auto GDItemAnimationBehavior::keyPressed(int32_t keyCode) -> void{
}


    auto GDItemAnimationBehavior::isFocusable() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDItemAnimationBehavior::setFocus(bool hasFocus_) -> void{
this->hasFocus_= hasFocus_;
    
}


    auto GDItemAnimationBehavior::hasFocus() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->hasFocus_;
}


    auto GDItemAnimationBehavior::traverse(int32_t gameKeyCode, int32_t top, int32_t bottom, bool action) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_CPP
