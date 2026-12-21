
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGameInputProcessor.h"
        
#include <org/allbinary/game/score/displayable/HighScoreTextBox.h>
#include <org/allbinary/game/ag/ai/scroller/TerrainPatrolAI.h>
#include <org/allbinary/game/canvas/GD0SpecialAnimation.h>
#include <org/allbinary/game/canvas/GD1SpecialAnimation.h>
#include <org/allbinary/game/configuration/GameDifficultyOptions.h>
#include <org/allbinary/game/configuration/LoadGameForm.h>
#include <org/allbinary/game/displayable/canvas/GameInputMappingCanvas.h>
#include <org/allbinary/game/displayable/canvas/PopupCommandFormInputProcessor.h>
#include <org/allbinary/game/input/TestingInputSingleton.h>
#include <org/allbinary/game/layer/PlayerGameInputGameLayer.h>
#include <org/allbinary/game/score/HighScoresCanvasLevelChangeInputProcessor.h>
#include <org/allbinary/input/motion/touch/action/ReleaseTouchInputToGameKeyEventAction.h>
#include <org/allbinary/game/displayable/canvas/CheatGameInputProcessor.h>
#include <org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h>
#include <org/allbinary/game/displayable/canvas/OverlayPaintable.h>
#include <org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h>
#include <org/allbinary/game/input/GameInputProcessorComposite.h>
#include <org/allbinary/game/input/PlayerInput.h>
#include <org/allbinary/game/layer/special/Special1GameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/Special1GameInputProcessor.h>
#include <org/allbinary/game/layer/special/Special2GameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/Special2GameInputProcessor.h>
#include <org/allbinary/game/layer/special/Special3GameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/Special3GameInputProcessor.h>
#include <org/allbinary/game/layer/special/Special4GameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/Special4GameInputProcessor.h>
#include <org/allbinary/game/layer/special/Special5GameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/Special5GameInputProcessor.h>
#include <org/allbinary/game/layer/special/SpecialDownGameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/SpecialDownGameInputProcessor.h>
#include <org/allbinary/game/layer/special/SpecialFireGameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/SpecialFireGameInputProcessor.h>
#include <org/allbinary/game/layer/special/SpecialLeftGameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/SpecialLeftGameInputProcessor.h>
#include <org/allbinary/game/layer/special/SpecialRightGameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/SpecialRightGameInputProcessor.h>
#include <org/allbinary/game/layer/special/SpecialStrafeLeftGameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/SpecialStrafeLeftGameInputProcessor.h>
#include <org/allbinary/game/layer/special/SpecialStrafeRightGameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/SpecialStrafeRightGameInputProcessor.h>
#include <org/allbinary/game/layer/special/SpecialUpGameInputInterfaceProcessor.h>
#include <org/allbinary/game/layer/special/SpecialUpGameInputProcessor.h>
#include <org/allbinary/android/input/motion/AllAnalogControllerVisitor.h>
#include <org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h>
#include <org/allbinary/android/input/motion/SingleAnalogControllerVisitor.h>
#include <org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h>
#include <org/allbinary/game/configuration/event/GameFeatureEventHandler.h>
#include <org/allbinary/game/configuration/event/GameInitializedEventHandler.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/PressGameKeyEventHandler.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GDRGameInputProcessor.h>
#include <org/allbinary/game/input/mapping/event/InputMappingEventHandler.h>
#include <org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h>
#include <org/allbinary/game/layer/ScalableProcessor.h>
#include <org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h>
#include <org/allbinary/game/midlet/DemoGameMidletEventHandler.h>
#include <org/allbinary/game/midlet/GameMidletEventHandler.h>
#include <org/allbinary/game/terrain/TerrainEventHandler.h>
#include <org/allbinary/game/tracking/TrackingEventHandler.h>
#include <org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h>
#include <org/allbinary/graphics/displayable/event/LastDisplayChangeEventHandler.h>
#include <org/allbinary/graphics/opengles/shader/UniformCameraPositionOpenGLProcessor.h>
#include <org/allbinary/graphics/opengles/shader/UniformLightColorOpenGLProcessor.h>
#include <org/allbinary/graphics/opengles/shader/UniformLightPositionOpenGLProcessor.h>
#include <org/allbinary/input/DirectionalAnalogLocationInputProcessor.h>
#include <org/allbinary/input/event/VirtualKeyboardEventHandler.h>
#include <org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h>
#include <org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h>
#include <org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h>
#include <org/allbinary/layer/event/LayerManagerEventHandler.h>
#include <org/allbinary/layer/event/ScrollMapEventHandler.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h>
#include <org/allbinary/view/event/ViewPositionEventHandler.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Integer.h"
        
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/special/SpecialAnimation.h>

      
#include <org/allbinary/game/input/GameInputStrings.h>

      
#include <org/allbinary/game/input/PlayerGameInput.h>

      
#include <org/allbinary/game/input/PlayerInput.h>

      
#include <org/allbinary/game/input/event/GameKeyEvent.h>

      
#include <org/allbinary/layer/AllBinaryLayerManager.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#elif __has_include("GDSpecialAnimation.h")
#include "GDSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif


GDGameInputProcessor::GDGameInputProcessor() : logUtil(LogUtil::getInstance()), gameInputStrings(GameInputStrings::getInstance()), gameKeyEventList(new BasicArrayListD()), removalGameKeyEventList(new BasicArrayListD()), keyEventList(new BasicArrayListD()), removalKeyEventList(new BasicArrayListD()), playerGameInput(new PlayerInput(this->keyEventList, this->removalKeyEventList, this->gameKeyEventList, this->removalGameKeyEventList, int32_t(0))) {
        }
        
                //@Throws(Exception.constructor)
            
    auto GDGameInputProcessor::process(AllBinaryLayerManager* allbinaryLayerManager, Animation* specialAnimation) -> void{

                        if((dynamic_cast<const void*>(specialAnimation) == dynamic_cast<const void*>(SpecialAnimation::getInstance())))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    GDSceneGlobals* globals = ([](auto* receiver, auto&&... values) -> decltype(receiver->getGlobals(values...)) { if (auto* widget = dynamic_cast<GD0SpecialAnimation*>(receiver)) return widget->GD0SpecialAnimation::getGlobals(values...); if (auto* widget = dynamic_cast<GD1SpecialAnimation*>(receiver)) return widget->GD1SpecialAnimation::getGlobals(values...); return receiver->getGlobals(values...); }((dynamic_cast<GDSpecialAnimation*>(specialAnimation))));;
    

    GameKeyEvent* gameKeyEvent;;
    

    int32_t size = this->gameKeyEventList->size();;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
gameKeyEvent= dynamic_cast<GameKeyEvent*>(this->gameKeyEventList->get(index));
    
globals->inputProcessorArray[gameKeyEvent->getKey()]->processEvent(allbinaryLayerManager, gameKeyEvent);
    
}


    int32_t size2 = this->removalGameKeyEventList->size();;
    



        
                        for (
    int32_t index = 0;index < size2; index++)
        {
gameKeyEvent= dynamic_cast<GameKeyEvent*>(this->removalGameKeyEventList->get(index));
    
globals->inputProcessorArray[gameKeyEvent->getKey()]->processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
    
}


    int32_t keyAsInteger;;
    

    int32_t size3 = this->keyEventList->size();;
    

                        if(size3 > 0)
                        
                                    {
                                    keyAsInteger= JavaBoxes::unbox<int32_t>(this->keyEventList->get(int32_t(0)));
    
globals->anyKeyProcessorArray[0]->process(allbinaryLayerManager, keyAsInteger);
    

                                    }
                                



        
                        for (
    int32_t index = 0;index < size3; index++)
        {
keyAsInteger= JavaBoxes::unbox<int32_t>(this->keyEventList->get(index));
    
globals->unmappedInputProcessorArray[keyAsInteger]->process(allbinaryLayerManager, keyAsInteger);
    
}


    int32_t size4 = this->removalKeyEventList->size();;
    



        
                        for (
    int32_t index = 0;index < size4; index++)
        {
keyAsInteger= JavaBoxes::unbox<int32_t>(this->removalKeyEventList->get(index));
    
globals->unmappedInputProcessorArray[keyAsInteger]->processReleased(allbinaryLayerManager, keyAsInteger);
    
}

this->processInput(allbinaryLayerManager);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameInputProcessor::processInput(AllBinaryLayerManager* allbinaryLayerManager) -> void{

        try {
            ([](auto* receiver, auto&&... values) -> decltype(receiver->update(values...)) { if (auto* widget = dynamic_cast<HighScoresCanvasLevelChangeInputProcessor*>(receiver)) return widget->HighScoresCanvasLevelChangeInputProcessor::update(values...); if (auto* widget = dynamic_cast<CheatGameInputProcessor*>(receiver)) return widget->CheatGameInputProcessor::update(values...); if (auto* widget = dynamic_cast<GameInputProcessorComposite*>(receiver)) return widget->GameInputProcessorComposite::update(values...); if (auto* widget = dynamic_cast<PlayerInput*>(receiver)) return widget->PlayerInput::update(values...); return receiver->update(values...); }(this->playerGameInput));;
    

                //: 
} catch(Exception& e) 
            {

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
this->logUtil->putF(commonStrings->EXCEPTION, this, this->gameInputStrings->PROCESS_INPUT);
    
}

}


    auto GDGameInputProcessor::getPlayerGameInput() -> PlayerGameInput*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->playerGameInput;
}


    auto GDGameInputProcessor::getGameKeyEventList() -> BasicArrayList*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->gameKeyEventList;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_CPP
