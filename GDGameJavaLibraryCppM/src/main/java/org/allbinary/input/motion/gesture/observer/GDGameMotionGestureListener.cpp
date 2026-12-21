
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_CPP
        #define ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/displayable/canvas/ImmediateCommandFormInputProcessor.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/animation/compound/AutoCompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/CompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h>
#include <org/allbinary/animation/image/ImageSegmentAnimation.h>
#include <org/allbinary/animation/image/sprite/HackRotationSpriteIndexedAnimation.h>
#include <org/allbinary/animation/special/TitleAnimation.h>
#include <org/allbinary/animation/VectorBaseRotationAnimation.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/displayable/canvas/NoMenuInputProcessor.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h>
#include <org/allbinary/game/view/TileLayerPositionIntoViewPosition.h>
#include <org/allbinary/view/StaticViewPosition.h>
#include <org/allbinary/animation/caption/CaptionIndexedAnimation.h>
#include <org/allbinary/animation/compound/CompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/ScrollBarAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/SliderAnimation.h>
#include <org/allbinary/animation/image/ImageAnimation.h>
#include <org/allbinary/animation/image/ImageArrayAnimation.h>
#include <org/allbinary/animation/image/sprite/SpriteIndexedAnimation.h>
#include <org/allbinary/animation/image/TweenedImageAnimation.h>
#include <org/allbinary/animation/RotationAnimation.h>
#include <org/allbinary/animation/VectorAnimation.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/game/input/PlayerInput.h>
#include <org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/view/ViewPosition.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/layout/GDNodeStatsFactory.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/graphics/CustomGPoint.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/layer/AllBinaryLayer.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/layer/relationship/RelativeLayerRelationship.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/microemu/util/RecordStoreImpl.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/canvas/ABToGBUtil.h>

      
#include <org/allbinary/game/layer/AllBinaryGameLayerManager.h>

      
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>

      
#include <org/allbinary/graphics/GPoint.h>

      
#include <org/allbinary/input/motion/gesture/MotionGestureInput.h>

      
#include <org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h>

      
#include <org/allbinary/logic/communication/log/ForcedLogUtil.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/logic/util/event/AllBinaryEventObject.h>

      
#include <org/allbinary/math/RectangleCollisionUtil.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.h"
#elif __has_include("MotionGestureEventListener.h")
#include "MotionGestureEventListener.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#elif __has_include("MotionGestureEvent.h")
#include "MotionGestureEvent.h"
#endif


GDGameMotionGestureListener::GDGameMotionGestureListener() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), rectangleCollisionUtil(RectangleCollisionUtil::getInstance()), gameLayerDraggedList(new BasicArrayListD()){
this->logUtil->putF(this->commonStrings->START, this, this->commonStrings->CONSTRUCTOR);
    
}


    auto GDGameMotionGestureListener::onEvent(AllBinaryEventObject* eventObject) -> void{
ForcedLogUtil::log(this->commonStrings->NOT_IMPLEMENTED, this);
    
}


    auto GDGameMotionGestureListener::onUpMotionGestureEvent(MotionGestureEvent* ev) -> void{
this->onMotionGestureEvent(ev);
    
}


    auto GDGameMotionGestureListener::onDownMotionGestureEvent(MotionGestureEvent* ev) -> void{
this->onMotionGestureEvent(ev);
    
}


    auto GDGameMotionGestureListener::onLeftMotionGestureEvent(MotionGestureEvent* ev) -> void{
this->onMotionGestureEvent(ev);
    
}


    auto GDGameMotionGestureListener::onRightMotionGestureEvent(MotionGestureEvent* ev) -> void{
this->onMotionGestureEvent(ev);
    
}


    auto GDGameMotionGestureListener::onDiagonalDownRightMotionGestureEvent(MotionGestureEvent* ev) -> void{
this->onMotionGestureEvent(ev);
    
}


    auto GDGameMotionGestureListener::onDiagonalDownLeftMotionGestureEvent(MotionGestureEvent* ev) -> void{
this->onMotionGestureEvent(ev);
    
}


    auto GDGameMotionGestureListener::onDiagonalUpRightMotionGestureEvent(MotionGestureEvent* ev) -> void{
this->onMotionGestureEvent(ev);
    
}


    auto GDGameMotionGestureListener::onDiagonalUpLeftMotionGestureEvent(MotionGestureEvent* ev) -> void{
this->onMotionGestureEvent(ev);
    
}


    auto GDGameMotionGestureListener::onScrolledMotionGestureEvent(MotionGestureEvent* motionGestureEvent) -> void{
}


    auto GDGameMotionGestureListener::onPressedMotionGestureEvent(MotionGestureEvent* ev) -> void{

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil->allBinaryGameLayerManager;;
    

    GPoint* point = ev->getCurrentPoint();;
    

    int32_t size = allBinaryGameLayerManager->getSize();;
    

    CollidableDestroyableDamageableLayer* draggableGameLayer;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
draggableGameLayer= dynamic_cast<CollidableDestroyableDamageableLayer*>(allBinaryGameLayerManager->getLayerAt(index));
    

                        if(this->gameLayerDraggedList->size() == 0)
                        
                                    {
                                    
                        if(draggableGameLayer->isDraggable)
                        
                                    {
                                    
                        if(this->rectangleCollisionUtil->isInside(draggableGameLayer->getXP(), draggableGameLayer->getYP(), draggableGameLayer->getX2(), draggableGameLayer->getY2(), ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(point)), ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(point))))
                        
                                    {
                                    draggableGameLayer->isDropped= false;
    
draggableGameLayer->isDragged= true;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->gameLayerDraggedList, draggableGameLayer));;
    

                                    }
                                

                                    }
                                

                                    }
                                
}

}


    auto GDGameMotionGestureListener::released(MotionGestureEvent* ev) -> void{

        try {
            
    int32_t size = this->gameLayerDraggedList->size();;
    

    CollidableDestroyableDamageableLayer* draggableGameLayer;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
draggableGameLayer= dynamic_cast<CollidableDestroyableDamageableLayer*>(this->gameLayerDraggedList->get(index));
    
draggableGameLayer->isDragged= false;
    
draggableGameLayer->isDropped= true;
    
}

this->gameLayerDraggedList->clear();
    

                //: 
} catch(Exception& e) 
            {

    StringMaker* stringBuffer = new StringMaker();;
    
stringBuffer->append(this->commonStrings->EXCEPTION_LABEL);
    
stringBuffer->append(StringUtil::getInstance()->toString(ev->getMotionGesture()));
    
this->logUtil->put(JavaString::valueOf(stringBuffer), this, "release", &e);
    
}

}


    auto GDGameMotionGestureListener::onMotionGestureEvent(MotionGestureEvent* ev) -> void{

        try {
            
    MotionGestureInput* motionGestureInput = ev->getMotionGesture();;
    

                        if((dynamic_cast<const void*>(motionGestureInput) == dynamic_cast<const void*>(TouchMotionGestureFactory::getInstance()->PRESSED)))
                        
                                    {
                                    this->onPressedMotionGestureEvent(ev);
    

                                    }
                                
                             else 
                        if((dynamic_cast<const void*>(motionGestureInput) == dynamic_cast<const void*>(TouchMotionGestureFactory::getInstance()->RELEASED)))
                        
                                    {
                                    this->released(ev);
    

                                    }
                                

                //: 
} catch(Exception& e) 
            {

    StringMaker* stringBuffer = new StringMaker();;
    
stringBuffer->append(this->commonStrings->EXCEPTION_LABEL);
    
stringBuffer->append(StringUtil::getInstance()->toString(ev->getMotionGesture()));
    
this->logUtil->put(JavaString::valueOf(stringBuffer), this, "onMotionGestureEvent", &e);
    
}

}




        #endif //ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_CPP
