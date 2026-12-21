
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
        
#include <org/allbinary/game/layer/geographic/map/ImageMiniMapLayer.h>
#include <org/allbinary/game/resource/GDGameJ2MEResourceInitialization.h>
#include <org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h>
#include <org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h>
#include <org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h>
#include <org/allbinary/game/init/GDGameResourceInitialization.h>
#include <org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h>
#include <org/allbinary/android/input/motion/button/TouchButtonAndroidResources.h>
#include <org/allbinary/game/configuration/InGameFeatures.h>
#include <org/allbinary/game/displayable/canvas/BaseGameBehavior.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/KeyFactoryInitializer.h>
#include <org/allbinary/game/layout/GDNodeStatsFactory.h>
#include <org/allbinary/logic/system/security/licensing/AbeClientInformation.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/audio/CompositeSound.h>
#include <org/allbinary/media/audio/GDGameSounds.h>
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellHistoryProgress.h>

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
        #if __has_include("org/allbinary/game/layout/GDNodeStatsFactory.h")
#include "org/allbinary/game/layout/GDNodeStatsFactory.h"
#elif __has_include("GDNodeStatsFactory.h")
#include "GDNodeStatsFactory.h"
#endif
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


GDNode::GDNode(int32_t name) : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), nodeStatsFactory(GDNodeStatsFactory::getInstance()), currentRunnable(NullRunnable::getInstance()){
this->name= name;
    
this->init();
    
}


    auto GDNode::init() -> void{
}


    auto GDNode::reset() -> void{
this->currentRunnable= NullRunnable::getInstance();
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::process() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDNode::processExtensionParams(std::vector<Object*> objecArray, std::vector<int32_t> intArray, std::vector<int64_t> longArray, std::vector<float> floatArray) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDNode::processStats() -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->push(values...)) { if (auto* widget = dynamic_cast<GDNodeStatsFactory*>(receiver)) return widget->GDNodeStatsFactory::push(values...); return receiver->push(values...); }(this->nodeStatsFactory, 2, this->name));;
    
}


    auto GDNode::processStatsE() -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->push(values...)) { if (auto* widget = dynamic_cast<GDNodeStatsFactory*>(receiver)) return widget->GDNodeStatsFactory::push(values...); return receiver->push(values...); }(this->nodeStatsFactory, 3, this->name));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processReleased() -> bool{
this->processReleasedStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDNode::processReleasedStats() -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->push(values...)) { if (auto* widget = dynamic_cast<GDNodeStatsFactory*>(receiver)) return widget->GDNodeStatsFactory::push(values...); return receiver->push(values...); }(this->nodeStatsFactory, 4, this->name));;
    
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
([](auto* receiver, auto&&... values) -> decltype(receiver->push(values...)) { if (auto* widget = dynamic_cast<GDNodeStatsFactory*>(receiver)) return widget->GDNodeStatsFactory::push(values...); return receiver->push(values...); }(this->nodeStatsFactory, 5, this->name));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processIndex(int32_t index) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processIndexStats(int32_t index) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->push(values...)) { if (auto* widget = dynamic_cast<GDNodeStatsFactory*>(receiver)) return widget->GDNodeStatsFactory::push(values...); return receiver->push(values...); }(this->nodeStatsFactory, 6, this->name));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processEnd() -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processIndexEnd(int32_t index, int32_t createIndex) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processEndStats() -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->push(values...)) { if (auto* widget = dynamic_cast<GDNodeStatsFactory*>(receiver)) return widget->GDNodeStatsFactory::push(values...); return receiver->push(values...); }(this->nodeStatsFactory, 7, this->name));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processCreate() -> bool{

                        if(true)
                        
                                    throw RuntimeException();
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processCreateWithGDObject(GDObject* gdObject) -> bool{

                        if(true)
                        
                                    throw RuntimeException();
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processCreateByName(GDObject* gdObject, std::string createString, int32_t createIndex) -> bool{

                        if(true)
                        
                                    throw RuntimeException();
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processCreateGD(std::vector<GDGameLayer*> gameLayerArray) -> bool{

                        if(true)
                        
                                    throw RuntimeException();
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDNode::processCreateStats(GDObject* gdObject) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->push(values...)) { if (auto* widget = dynamic_cast<GDNodeStatsFactory*>(receiver)) return widget->GDNodeStatsFactory::push(values...); return receiver->push(values...); }(this->nodeStatsFactory, 10, this->name));;
    
}


    auto GDNode::processReleasedStats(GDObject* gdObject) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->push(values...)) { if (auto* widget = dynamic_cast<GDNodeStatsFactory*>(receiver)) return widget->GDNodeStatsFactory::push(values...); return receiver->push(values...); }(this->nodeStatsFactory, 11, this->name));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processGD(std::vector<GDGameLayer*> gameLayerArray) -> bool{
this->processGDStats(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDNode::processGDStats(std::vector<GDGameLayer*> gameLayerArray) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->push(values...)) { if (auto* widget = dynamic_cast<GDNodeStatsFactory*>(receiver)) return widget->GDNodeStatsFactory::push(values...); return receiver->push(values...); }(this->nodeStatsFactory, 14, this->name));;
    
}


    auto GDNode::processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y) -> void{



                            throw RuntimeException();
                    
}


    auto GDNode::processGDObject(GDObject* gdObject, int32_t x, int32_t y) -> void{



                            throw RuntimeException();
                    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processSub() -> void{



                            throw RuntimeException();
                    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processMotionSub(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) -> void{



                            throw RuntimeException();
                    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processArraySub(std::vector<GDGameLayer*> gameLayerArray) -> void{



                            throw RuntimeException();
                    
}


                //@Throws(Exception.constructor)
            
    auto GDNode::processC() -> bool{



                            throw RuntimeException();
                    
}


    auto GDNode::getReturnValue() -> Object*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaBoxes::toObject(NullUtil::getInstance()->NULL_OBJECT);
}


    auto GDNode::getName() -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->name;
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDNODE_CPP
