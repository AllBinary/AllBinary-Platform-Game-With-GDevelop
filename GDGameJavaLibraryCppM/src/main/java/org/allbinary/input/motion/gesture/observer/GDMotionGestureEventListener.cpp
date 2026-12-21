
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2026 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_CPP
        #define ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/util/event/AllBinaryEventObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h")
#include "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h"
#elif __has_include("BaseMotionGestureEventListener.h")
#include "BaseMotionGestureEventListener.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#elif __has_include("MotionGestureEvent.h")
#include "MotionGestureEvent.h"
#endif


GDMotionGestureEventListener::GDMotionGestureEventListener() {
        }
        auto GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER_owner() -> GDMotionGestureEventListener* { static std::unique_ptr<GDMotionGestureEventListener> value(new GDMotionGestureEventListener()); return value.get(); }
GDMotionGestureEventListener* GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER = GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER_owner();

    auto GDMotionGestureEventListener::onEvent(AllBinaryEventObject* eventObject) -> void{
}


    auto GDMotionGestureEventListener::onMotionGestureEvent(MotionGestureEvent* motionGestureEvent) -> void{
}


    auto GDMotionGestureEventListener::onScrolledMotionGestureEvent(MotionGestureEvent* motionGestureEvent) -> void{
}




        #endif //ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_CPP
