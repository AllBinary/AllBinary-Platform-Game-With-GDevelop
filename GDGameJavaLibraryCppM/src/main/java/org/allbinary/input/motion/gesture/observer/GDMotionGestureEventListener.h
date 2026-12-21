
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_H
        #define ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class AllBinaryEventObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h"
#if !__has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h") && __has_include("MotionGestureEvent.h")
#include "MotionGestureEvent.h"
#else
class MotionGestureEvent;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDMotionGestureEventListener
            : public virtual Object
            , public virtual BaseMotionGestureEventListener {

    private: static GDMotionGestureEventListener* NULL_GD_MOTION_GESTURE_EVENT_LISTENER_owner();
    public: static GDMotionGestureEventListener* NULL_GD_MOTION_GESTURE_EVENT_LISTENER;


            
    public: GDMotionGestureEventListener();
        
    public: bool initialized = false;

    public: void onEvent(AllBinaryEventObject* eventObject);

    public: void onMotionGestureEvent(MotionGestureEvent* motionGestureEvent);

    public: void onScrolledMotionGestureEvent(MotionGestureEvent* motionGestureEvent);

};

            


        #endif //ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_H_COMPLETE)
        #define ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDMOTIONGESTUREEVENTLISTENER_H_COMPLETE
        #if __has_include(<org/allbinary/logic/util/event/AllBinaryEventObject.h>)
#include <org/allbinary/logic/util/event/AllBinaryEventObject.h>
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h")
#include "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#endif

        #endif
    
