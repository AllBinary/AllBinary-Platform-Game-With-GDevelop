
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
        #if !__has_include("org/allbinary/game/layout/GDNodeStatsFactory.h") && __has_include("GDNodeStatsFactory.h")
#include "GDNodeStatsFactory.h"
#else
class GDNodeStatsFactory;
#endif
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

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDNode
            : public virtual Object
             {

    /*protected*/ public: LogUtil* logUtil;

    /*protected*/ public: CommonStrings* commonStrings;

    private: BaseGDNodeStats* nodeStatsFactory;

    /*protected*/ public: Runnable* currentRunnable;

    private: int32_t name= 0;

public: GDNode(int32_t name);

    public: void init();

    public: void reset();

                //@Throws(Exception.constructor)
            
    public: bool process();

    public: bool processExtensionParams(std::vector<Object*> objecArray, std::vector<int32_t> intArray, std::vector<int64_t> longArray, std::vector<float> floatArray);

    /*protected*/ public: void processStats();

    /*protected*/ public: void processStatsE();

                //@Throws(Exception.constructor)
            
    public: bool processReleased();

    /*protected*/ public: void processReleasedStats();

                //@Throws(Exception.constructor)
            
    public: bool processGameKey(GameKeyEvent* gameKeyEvent);

                //@Throws(Exception.constructor)
            
    public: bool processReleased(GameKeyEvent* gameKeyEvent);

                //@Throws(Exception.constructor)
            
    public: bool processKeyAsInteger(int32_t keyAsInteger);

                //@Throws(Exception.constructor)
            
    public: bool processReleased(int32_t keyAsInteger);

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: bool processScrolling(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

    /*protected*/ public: void processMotionStats(MotionGestureEvent* motionGestureEvent);

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void processIndexStats(int32_t index);

                //@Throws(Exception.constructor)
            
    public: void processEnd();

                //@Throws(Exception.constructor)
            
    public: void processIndexEnd(int32_t index, int32_t createIndex);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void processEndStats();

                //@Throws(Exception.constructor)
            
    public: bool processCreate();

                //@Throws(Exception.constructor)
            
    public: bool processCreateWithGDObject(GDObject* gdObject);

                //@Throws(Exception.constructor)
            
    public: bool processCreateByName(GDObject* gdObject, std::string createString, int32_t createIndex);

                //@Throws(Exception.constructor)
            
    public: bool processCreateGD(std::vector<GDGameLayer*> gameLayerArray);

    /*protected*/ public: void processCreateStats(GDObject* gdObject);

    /*protected*/ public: void processReleasedStats(GDObject* gdObject);

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector<GDGameLayer*> gameLayerArray);

    /*protected*/ public: void processGDStats(std::vector<GDGameLayer*> gameLayerArray);

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y);

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y);

                //@Throws(Exception.constructor)
            
    public: void processSub();

                //@Throws(Exception.constructor)
            
    public: void processMotionSub(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

                //@Throws(Exception.constructor)
            
    public: void processArraySub(std::vector<GDGameLayer*> gameLayerArray);

                //@Throws(Exception.constructor)
            
    public: bool processC();

    public: Object* getReturnValue();

    public: int64_t getName();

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
#if __has_include("org/allbinary/game/layout/GDNodeStatsFactory.h")
#include "org/allbinary/game/layout/GDNodeStatsFactory.h"
#endif
#if __has_include("org/allbinary/game/layout/BaseGDNodeStats.h")
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif

        #endif
    
