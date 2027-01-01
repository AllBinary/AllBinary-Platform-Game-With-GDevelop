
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_H
        #define ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class ABToGBUtil;
class AllBinaryGameLayerManager;
class CollidableDestroyableDamageableLayer;
class GPoint;
class MotionGestureInput;
class TouchMotionGestureFactory;
class ForcedLogUtil;
class LogUtil;
class StringMaker;
class StringUtil;
class AllBinaryEventObject;
class RectangleCollisionUtil;
class CommonStrings;
class BasicArrayList;
class BasicArrayListD;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.h"
#if !__has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h") && __has_include("MotionGestureEvent.h")
#include "MotionGestureEvent.h"
#else
class MotionGestureEvent;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameMotionGestureListener
            : public virtual Object
            , public virtual MotionGestureEventListener {

    public: using JavaTwoStep = void;
    public: explicit GDGameMotionGestureListener(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    private: /*final*/JavaFin<CommonStrings*> commonStrings = {};

    private: /*final*/JavaFin<RectangleCollisionUtil*> rectangleCollisionUtil = {};

    private: JavaVar<BasicArrayList*> gameLayerDraggedList = {};

public: GDGameMotionGestureListener();
public: void javaConstruct();

    public: virtual void onEvent(AllBinaryEventObject* eventObject);

    public: virtual void onUpMotionGestureEvent(MotionGestureEvent* ev);

    public: virtual void onDownMotionGestureEvent(MotionGestureEvent* ev);

    public: virtual void onLeftMotionGestureEvent(MotionGestureEvent* ev);

    public: virtual void onRightMotionGestureEvent(MotionGestureEvent* ev);

    public: virtual void onDiagonalDownRightMotionGestureEvent(MotionGestureEvent* ev);

    public: virtual void onDiagonalDownLeftMotionGestureEvent(MotionGestureEvent* ev);

    public: virtual void onDiagonalUpRightMotionGestureEvent(MotionGestureEvent* ev);

    public: virtual void onDiagonalUpLeftMotionGestureEvent(MotionGestureEvent* ev);

    public: virtual void onScrolledMotionGestureEvent(MotionGestureEvent* motionGestureEvent);

    public: virtual void onPressedMotionGestureEvent(MotionGestureEvent* ev);

    public: virtual void released(MotionGestureEvent* ev);

    public: virtual void onMotionGestureEvent(MotionGestureEvent* ev);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_H_COMPLETE)
        #define ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_H_COMPLETE
        #if __has_include(<org/allbinary/game/canvas/ABToGBUtil.h>)
#include <org/allbinary/game/canvas/ABToGBUtil.h>
#endif
#if __has_include(<org/allbinary/game/layer/AllBinaryGameLayerManager.h>)
#include <org/allbinary/game/layer/AllBinaryGameLayerManager.h>
#endif
#if __has_include(<org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>)
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#endif
#if __has_include(<org/allbinary/graphics/GPoint.h>)
#include <org/allbinary/graphics/GPoint.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/MotionGestureInput.h>)
#include <org/allbinary/input/motion/gesture/MotionGestureInput.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h>)
#include <org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/ForcedLogUtil.h>)
#include <org/allbinary/logic/communication/log/ForcedLogUtil.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/logic/util/event/AllBinaryEventObject.h>)
#include <org/allbinary/logic/util/event/AllBinaryEventObject.h>
#endif
#if __has_include(<org/allbinary/math/RectangleCollisionUtil.h>)
#include <org/allbinary/math/RectangleCollisionUtil.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#endif

        #endif
    
