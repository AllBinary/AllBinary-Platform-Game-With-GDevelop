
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_CPP
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/form/GDFormInput.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Integer.h"
        
#include <org/allbinary/game/input/KeyInterface.h>

      
#include <org/allbinary/game/input/event/DownGameKeyEventListenerInterface.h>

      
#include <org/allbinary/game/input/event/DownKeyEventListenerInterface.h>

      
#include <org/allbinary/game/input/event/GameKeyEvent.h>

      
#include <org/allbinary/game/input/event/GameKeyEventListenerInterface.h>

      
#include <org/allbinary/game/input/event/RawKeyEventListener.h>

      
#include <org/allbinary/game/input/event/UpGameKeyEventListenerInterface.h>

      
#include <org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h>

      
#include <org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>

      
#include <org/allbinary/logic/util/event/AllBinaryEventObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDFormInput::GDFormInput() {
        }
        
    auto GDFormInput::onEventRaw(int32_t keyCode, int32_t deviceId, bool repeated) -> void{
}


    auto GDFormInput::onEvent(AllBinaryEventObject* eventObject) -> void{
}


    auto GDFormInput::onPressGameKeyEvent(GameKeyEvent* gameKeyEvent) -> void{
}


    auto GDFormInput::onDownGameKeyEvent(GameKeyEvent* gameKeyEvent) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDFormInput::onDownKeyEvent(GameKeyEvent* keyInteger) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDFormInput::onDownKey(int32_t keyInteger) -> void{
}


    auto GDFormInput::onUpGameKeyEvent(GameKeyEvent* gameKeyEvent) -> void{
}


    auto GDFormInput::onMotionGestureEvent(MotionGestureEvent* motionGestureEvent) -> void{
}


    auto GDFormInput::onScrolledMotionGestureEvent(MotionGestureEvent* motionGestureEvent) -> void{
}


    auto GDFormInput::keyPressed(int32_t keyCode) -> void{
}


    auto GDFormInput::keyReleased(int32_t keyCode) -> void{
}


    auto GDFormInput::keyPressedByDevice(int32_t keyCode, int32_t deviceId) -> void{
}


    auto GDFormInput::keyReleasedByDevice(int32_t keyCode, int32_t deviceId) -> void{
}


    auto GDFormInput::reset() -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_CPP
