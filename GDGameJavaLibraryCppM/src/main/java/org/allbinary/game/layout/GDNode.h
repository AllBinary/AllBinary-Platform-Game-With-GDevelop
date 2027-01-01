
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODE_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDNODE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Runnable.h"
        
class GameKeyEvent;
class GDGameLayer;
class MotionGestureInput;
class MotionGestureEvent;
class NullUtil;
class LogUtil;
class CommonStrings;
class NullRunnable;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layout/BaseGDNodeStats.h") && __has_include("BaseGDNodeStats.h")
#include "BaseGDNodeStats.h"
#else
class BaseGDNodeStats;
#endif
#if !__has_include("org/allbinary/game/layout/GDObject.h") && __has_include("GDObject.h")
#include "GDObject.h"
#else
class GDObject;
#endif
#if !__has_include("org/allbinary/game/layout/GDNodeStatsFactory.h") && __has_include("GDNodeStatsFactory.h")
#include "GDNodeStatsFactory.h"
#else
class GDNodeStatsFactory;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDNode
            : public virtual Object
             {

    public: using JavaTwoStep = void;
    public: explicit GDNode(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    /*protected*/ public: /*final*/JavaFin<CommonStrings*> commonStrings = {};

    private: /*final*/JavaFin<BaseGDNodeStats*> nodeStatsFactory = {};

    /*protected*/ public: JavaVar<Runnable*> currentRunnable = {};

    public: bool matchedForElse = {};

    private: /*final*/int32_t name = {};

public: GDNode(int32_t name);
public: void javaConstruct(int32_t name);

    public: virtual void init();

    public: virtual void reset();

                //@Throws(Exception.constructor)
            
    public: virtual bool process();

    public: virtual bool processExtensionParams(JavaArray<Object*> objecArray, JavaArray<int32_t> intArray, JavaArray<int64_t> longArray, JavaArray<float> floatArray);
    public: //array parameters by reference: temporaries

    /*protected*/ public: virtual void processStats();

    /*protected*/ public: virtual void processStatsE();

                //@Throws(Exception.constructor)
            
    public: virtual bool processReleased();

    /*protected*/ public: virtual void processReleasedStats();

                //@Throws(Exception.constructor)
            
    public: virtual bool processGameKey(GameKeyEvent* gameKeyEvent);

                //@Throws(Exception.constructor)
            
    public: virtual bool processReleased(GameKeyEvent* gameKeyEvent);

                //@Throws(Exception.constructor)
            
    public: virtual bool processKeyAsInteger(int32_t keyAsInteger);

                //@Throws(Exception.constructor)
            
    public: virtual bool processReleased(int32_t keyAsInteger);

                //@Throws(Exception.constructor)
            
    public: virtual bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: virtual bool processScrolling(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

    /*protected*/ public: virtual void processMotionStats(MotionGestureEvent* motionGestureEvent);

                //@Throws(Exception.constructor)
            
    public: virtual bool processIndex(int32_t index);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void processIndexStats(int32_t index);

                //@Throws(Exception.constructor)
            
    public: virtual void processEnd();

                //@Throws(Exception.constructor)
            
    public: virtual void processIndexEnd(int32_t index, int32_t createIndex);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void processEndStats();

                //@Throws(Exception.constructor)
            
    public: virtual bool processCreate();

                //@Throws(Exception.constructor)
            
    public: virtual bool processCreateWithGDObject(GDObject* gdObject);

                //@Throws(Exception.constructor)
            
    public: virtual bool processCreateByName(GDObject* gdObject, std::string createString, int32_t createIndex);

                //@Throws(Exception.constructor)
            
    public: virtual bool processCreateGD(JavaArray<GDGameLayer*> gameLayerArray);
    public: //array parameters by reference: temporaries

    /*protected*/ public: virtual void processCreateStats(GDObject* gdObject);

    /*protected*/ public: virtual void processReleasedStats(GDObject* gdObject);

                //@Throws(Exception.constructor)
            
    public: virtual bool processGD(JavaArray<GDGameLayer*> gameLayerArray);
    public: //array parameters by reference: temporaries

    /*protected*/ public: virtual void processGDStats(JavaArray<GDGameLayer*> gameLayerArray);
    /*protected*/ public: //array parameters by reference: temporaries

    public: virtual void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y);

    public: virtual void processGDObject(GDObject* gdObject, int32_t x, int32_t y);

                //@Throws(Exception.constructor)
            
    public: virtual void processSub();

                //@Throws(Exception.constructor)
            
    public: virtual void processMotionSub(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: virtual void processArraySub(JavaArray<GDGameLayer*> gameLayerArray);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual bool processC();

    public: virtual Object* getReturnValue();

    public: virtual int64_t getName();

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDNODE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDNODE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDNODE_H_COMPLETE
        #if __has_include(<org/allbinary/game/input/event/GameKeyEvent.h>)
#include <org/allbinary/game/input/event/GameKeyEvent.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/MotionGestureInput.h>)
#include <org/allbinary/input/motion/gesture/MotionGestureInput.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>)
#include <org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>
#endif
#if __has_include(<org/allbinary/logic/NullUtil.h>)
#include <org/allbinary/logic/NullUtil.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/thread/NullRunnable.h>)
#include <org/allbinary/thread/NullRunnable.h>
#endif
#if __has_include("org/allbinary/game/layout/BaseGDNodeStats.h")
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif
#if __has_include("org/allbinary/game/layout/GDNodeStatsFactory.h")
#include "org/allbinary/game/layout/GDNodeStatsFactory.h"
#endif

        #endif
    
