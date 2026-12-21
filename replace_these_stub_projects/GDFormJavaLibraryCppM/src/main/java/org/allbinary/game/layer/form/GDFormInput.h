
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_H
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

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
class GameKeyEvent;

#include <org/allbinary/game/input/event/RawKeyEventListener.h>

#include <org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h>
class MotionGestureEvent;
class AllBinaryEventObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDFormInput
            : public virtual Object
            , public virtual KeyInterface, public virtual DownGameKeyEventListenerInterface, public virtual BaseMotionGestureEventListener, public virtual RawKeyEventListener, public virtual DownKeyEventListenerInterface {


            
    public: GDFormInput();
        
    public: void onEventRaw(int32_t keyCode, int32_t deviceId, bool repeated);

    public: void onEvent(AllBinaryEventObject* eventObject);

    public: void onPressGameKeyEvent(GameKeyEvent* gameKeyEvent);

    public: void onDownGameKeyEvent(GameKeyEvent* gameKeyEvent);

                //@Throws(Exception.constructor)
            
    public: void onDownKeyEvent(GameKeyEvent* keyInteger);

                //@Throws(Exception.constructor)
            
    public: void onDownKey(int32_t keyInteger);

    public: void onUpGameKeyEvent(GameKeyEvent* gameKeyEvent);

    public: void onMotionGestureEvent(MotionGestureEvent* motionGestureEvent);

    public: void onScrolledMotionGestureEvent(MotionGestureEvent* motionGestureEvent);

    public: void keyPressed(int32_t keyCode);

    public: void keyReleased(int32_t keyCode);

    public: void keyPressedByDevice(int32_t keyCode, int32_t deviceId);

    public: void keyReleasedByDevice(int32_t keyCode, int32_t deviceId);

    public: void reset();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUT_H_COMPLETE
        #if __has_include(<org/allbinary/game/input/KeyInterface.h>)
#include <org/allbinary/game/input/KeyInterface.h>
#endif
#if __has_include(<org/allbinary/game/input/event/DownGameKeyEventListenerInterface.h>)
#include <org/allbinary/game/input/event/DownGameKeyEventListenerInterface.h>
#endif
#if __has_include(<org/allbinary/game/input/event/DownKeyEventListenerInterface.h>)
#include <org/allbinary/game/input/event/DownKeyEventListenerInterface.h>
#endif
#if __has_include(<org/allbinary/game/input/event/GameKeyEvent.h>)
#include <org/allbinary/game/input/event/GameKeyEvent.h>
#endif

#if __has_include(<org/allbinary/game/input/event/RawKeyEventListener.h>)
#include <org/allbinary/game/input/event/RawKeyEventListener.h>
#endif

#if __has_include(<org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h>)
#include <org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>)
#include <org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>
#endif
#if __has_include(<org/allbinary/logic/util/event/AllBinaryEventObject.h>)
#include <org/allbinary/logic/util/event/AllBinaryEventObject.h>
#endif

        #endif
    
