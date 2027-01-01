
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODE_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDNODE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDNode.h"
        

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
        
#include <org/allbinary/game/input/event/GameKeyEvent.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/input/motion/gesture/MotionGestureInput.h>

      
#include <org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>

      
#include <org/allbinary/logic/NullUtil.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/thread/NullRunnable.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layout/BaseGDNodeStats.h")
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#elif __has_include("BaseGDNodeStats.h")
#include "BaseGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#elif __has_include("GDObject.h")
#include "GDObject.h"
#endif
#if __has_include("org/allbinary/game/layout/GDNodeStatsFactory.h")
#include "org/allbinary/game/layout/GDNodeStatsFactory.h"
#elif __has_include("GDNodeStatsFactory.h")
#include "GDNodeStatsFactory.h"
#endif


GDNode::GDNode(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDNode::GDNode(int32_t name) : GDNode(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(name));
        }
        
auto GDNode::javaConstruct(int32_t name) -> void
            {
        (JavaTemps(), this->javaFields());
this->name= name;
    
(JavaTemps(), this->init());
    
}


    auto GDNode::init() -> void{
}


    auto GDNode::reset() -> void{
(JavaTemps(), this->currentRunnable= javaFresh(NullRunnable::getInstance()));
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::process() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDNode::processExtensionParams(JavaArray<Object*> objecArray, JavaArray<int32_t> intArray, JavaArray<int64_t> longArray, JavaArray<float> floatArray) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDNode::processStats() -> void{
(JavaTemps(), javaHere(this->nodeStatsFactory)->push(2, javaRaw(this->name)));
    
}


    auto GDNode::processStatsE() -> void{
(JavaTemps(), javaHere(this->nodeStatsFactory)->push(3, javaRaw(this->name)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processReleased() -> bool{
(JavaTemps(), this->processReleasedStats());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDNode::processReleasedStats() -> void{
(JavaTemps(), javaHere(this->nodeStatsFactory)->push(4, javaRaw(this->name)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processGameKey(GameKeyEvent* gameKeyEvent) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processReleased(GameKeyEvent* gameKeyEvent) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processKeyAsInteger(int32_t keyAsInteger) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processReleased(int32_t keyAsInteger) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processScrolling(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDNode::processMotionStats(MotionGestureEvent* motionGestureEvent) -> void{
(JavaTemps(), javaHere(this->nodeStatsFactory)->push(5, javaRaw(this->name)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processIndex(int32_t index) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processIndexStats(int32_t index) -> void{
(JavaTemps(), javaHere(this->nodeStatsFactory)->push(6, javaRaw(this->name)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processEnd() -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processIndexEnd(int32_t index, int32_t createIndex) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processEndStats() -> void{
(JavaTemps(), javaHere(this->nodeStatsFactory)->push(7, javaRaw(this->name)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processCreate() -> bool{

                        if(true)
                        throw (JavaTemps(), RuntimeException());



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processCreateWithGDObject(GDObject* gdObject) -> bool{

                        if(true)
                        throw (JavaTemps(), RuntimeException());



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processCreateByName(GDObject* gdObject, std::string createString, int32_t createIndex) -> bool{

                        if(true)
                        throw (JavaTemps(), RuntimeException());



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processCreateGD(JavaArray<GDGameLayer*> gameLayerArray) -> bool{

                        if(true)
                        throw (JavaTemps(), RuntimeException());



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDNode::processCreateStats(GDObject* gdObject) -> void{
(JavaTemps(), javaHere(this->nodeStatsFactory)->push(10, javaRaw(this->name)));
    
}


    auto GDNode::processReleasedStats(GDObject* gdObject) -> void{
(JavaTemps(), javaHere(this->nodeStatsFactory)->push(11, javaRaw(this->name)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processGD(JavaArray<GDGameLayer*> gameLayerArray) -> bool{
(JavaTemps(), this->processGDStats(gameLayerArray));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDNode::processGDStats(JavaArray<GDGameLayer*> gameLayerArray) -> void{
(JavaTemps(), javaHere(this->nodeStatsFactory)->push(14, javaRaw(this->name)));
    
}


    auto GDNode::processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y) -> void{
throw (JavaTemps(), RuntimeException());
}


    auto GDNode::processGDObject(GDObject* gdObject, int32_t x, int32_t y) -> void{
throw (JavaTemps(), RuntimeException());
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processSub() -> void{
throw (JavaTemps(), RuntimeException());
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processMotionSub(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -> void{
throw (JavaTemps(), RuntimeException());
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processArraySub(JavaArray<GDGameLayer*> gameLayerArray) -> void{
throw (JavaTemps(), RuntimeException());
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processC() -> bool{
throw (JavaTemps(), RuntimeException());
}


    auto GDNode::getReturnValue() -> Object*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(NullUtil::getInstance()))->NULL_OBJECT)));
}


    auto GDNode::getName() -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->name;
}


    auto GDNode::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->commonStrings= javaFresh(CommonStrings::getInstance()));
    
(JavaTemps(), this->nodeStatsFactory= javaFresh(GDNodeStatsFactory::getInstance()));
    
(JavaTemps(), this->currentRunnable= javaFresh(NullRunnable::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDNODE_CPP
