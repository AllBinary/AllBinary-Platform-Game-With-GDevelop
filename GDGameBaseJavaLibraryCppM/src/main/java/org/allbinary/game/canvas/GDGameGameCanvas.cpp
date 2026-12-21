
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEGAMECANVAS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEGAMECANVAS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGameGameCanvas.h"
        
#include <org/allbinary/game/canvas/GDGamePhase1Canvas.h>
#include <org/allbinary/game/canvas/GDGameTitleCanvas.h>
#include <org/allbinary/game/GDGameMIDlet.h>
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/game/layer/pickup/PickupLayer.h>
#include <org/allbinary/game/layer/weapon/WeaponLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/canvas/GDGameGameCanvas.h>
#include <org/allbinary/game/combat/canvas/CombatGameCanvas.h>
#include <org/allbinary/game/displayable/canvas/NullGameCanvas.h>
#include <org/allbinary/game/score/displayable/HighScoreTextBox.h>
#include <org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h>
#include <org/allbinary/graphics/form/ScrollCurrentSelectionForm.h>
#include <org/allbinary/game/ag/ai/scroller/TerrainPatrolAI.h>
#include <org/allbinary/game/configuration/GameDifficultyOptions.h>
#include <org/allbinary/game/configuration/LoadGameForm.h>
#include <org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h>
#include <org/allbinary/game/displayable/canvas/BasicPaintablesCanvas.h>
#include <org/allbinary/game/displayable/canvas/DemoCanvas.h>
#include <org/allbinary/game/displayable/canvas/GameInputMappingCanvas.h>
#include <org/allbinary/game/displayable/canvas/GameInputMappingInstructionsCanvas.h>
#include <org/allbinary/game/displayable/canvas/StartCanvas.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/game/score/displayable/HighScoresCanvas.h>
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h>
#include <org/allbinary/graphics/form/item/CustomTextBox.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/animation/image/sprite/AdjustedSpriteIndexedAnimation.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/displayable/canvas/GameCommandCanvas.h>
#include <org/allbinary/game/input/TestingInputSingleton.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/game/layer/geographic/map/ImageMiniMapLayer.h>
#include <org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h>
#include <org/allbinary/game/layer/PlayerGameInputGameLayer.h>
#include <org/allbinary/game/midlet/GameMidlet.h>
#include <org/allbinary/game/paint/OverScanColorFillPaintable.h>
#include <org/allbinary/game/resource/GDGameJ2MEResourceInitialization.h>
#include <org/allbinary/game/score/HighScoresCanvasLevelChangeInputProcessor.h>
#include <org/allbinary/input/motion/touch/action/ReleaseTouchInputToGameKeyEventAction.h>
#include <javax/microedition/lcdui/NullCanvas.h>
#include <org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h>
#include <org/allbinary/game/ag/layer/pickup/health/HealLayer.h>
#include <org/allbinary/game/ag/layer/pickup/life/LifeLayer.h>
#include <org/allbinary/game/ag/layer/pickup/points/PointsLayer.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/game/configuration/feature/GameFeatureCanvas.h>
#include <org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h>
#include <org/allbinary/game/displayable/canvas/CheatGameInputProcessor.h>
#include <org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h>
#include <org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h>
#include <org/allbinary/game/displayable/canvas/NullDisplayable.h>
#include <org/allbinary/game/displayable/canvas/OverlayPaintable.h>
#include <org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h>
#include <org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h>
#include <org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h>
#include <org/allbinary/game/init/GDGameResourceInitialization.h>
#include <org/allbinary/game/input/GameInputProcessorComposite.h>
#include <org/allbinary/game/input/PlayerInput.h>
#include <org/allbinary/game/layer/AllBinaryJ2METiledLayer.h>
#include <org/allbinary/game/layer/geographic/map/MiniMapLayer.h>
#include <org/allbinary/game/layer/pickup/IconLayer.h>
#include <org/allbinary/game/layer/waypoint/GDWaypointBehavior2.h>
#include <org/allbinary/game/paint/BasicGameDemoPaintable.h>
#include <org/allbinary/game/paint/ColorFillPaintable.h>
#include <org/allbinary/game/paint/help/InputMappingHelpPaintable.h>
#include <org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h>
#include <org/allbinary/graphics/displayable/MyCanvas.h>
#include <org/allbinary/graphics/paint/AnimationCompositePaintable.h>
#include <org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/microemu/graphics/form/item/CustomCustomItem.h>
#include <org/allbinary/android/input/motion/button/TouchButtonAndroidResources.h>
#include <org/allbinary/animation/image/BottomToTopImageAnimationFactory.h>
#include <org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/ImageAnimationFactory.h>
#include <org/allbinary/animation/image/ImageRotationAnimationFactory.h>
#include <org/allbinary/animation/image/LeftToRightImageAnimationFactory.h>
#include <org/allbinary/animation/image/RightToLeftImageAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/AllBinarySpriteRotationAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/ColorCompositeSpriteIndexedAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/SpriteIndexedAnimationFactory.h>
#include <org/allbinary/animation/image/TopToBottomImageAnimationFactory.h>
#include <org/allbinary/game/ag/life/HealthIncludingLifeBar.h>
#include <org/allbinary/game/configuration/InGameFeatures.h>
#include <org/allbinary/game/displayable/canvas/BaseGameBehavior.h>
#include <org/allbinary/game/displayable/canvas/BasicPopupMenuPaintable.h>
#include <org/allbinary/game/displayable/canvas/EndGamePaintable.h>
#include <org/allbinary/game/displayable/canvas/GameCanvasNonBotPaintable.h>
#include <org/allbinary/game/health/HealthBar.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameInputMapping.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/KeyFactoryInitializer.h>
#include <org/allbinary/game/input/PCGameInputMapping.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/layer/AllBinaryTiledLayer.h>
#include <org/allbinary/game/layer/PaintableLayerComposite.h>
#include <org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h>
#include <org/allbinary/game/layer/SWTBlackPaintable.h>
#include <org/allbinary/game/paint/AboutPaintable.h>
#include <org/allbinary/game/paint/ColorFillBasePaintable.h>
#include <org/allbinary/game/paint/FullScreenPaintable.h>
#include <org/allbinary/game/paint/help/HelpPaintable.h>
#include <org/allbinary/game/paint/MainGameDemoStatePaintable.h>
#include <org/allbinary/game/paint/OwnershipPaintable.h>
#include <org/allbinary/game/paint/PressStartMenuPaintable.h>
#include <org/allbinary/game/score/HighScoresPaintable.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/graphics/canvas/transition/progress/ProgressPaintable.h>
#include <org/allbinary/graphics/form/FormPaintable.h>
#include <org/allbinary/graphics/form/MultipleScrollSelectionFormRectPaintable.h>
#include <org/allbinary/graphics/paint/PaintableComposite.h>
#include <org/allbinary/graphics/paint/SimpleTextPaintable.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/input/motion/button/TouchButton.h>
#include <org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/input/motion/button/TouchButtonsMappingPaintable.h>
#include <org/allbinary/input/motion/button/TouchButtonsPaintable.h>
#include <org/allbinary/layer/AllBinaryLayer.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/layer/NullLayer.h>
#include <org/allbinary/logic/system/security/licensing/AbeClientInformation.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/audio/CompositeSound.h>
#include <org/allbinary/media/audio/GDGameSounds.h>
#include <org/allbinary/media/audio/PCClipWavPlayer.h>
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellHistoryProgress.h>
#include <org/allbinary/thread/NullABRunnable.h>
#include <org/allbinary/time/NoTimeDelayHelper.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <javax/microedition/lcdui/CommandListener.h>

      
#include <javax/microedition/lcdui/Font.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/NullCommandListener.h>

      
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>

      
#include <org/allbinary/game/state/GameStateFactory.h>

      
#include <org/allbinary/input/accelerometer/AccelerometerSensorFactory.h>

      
#include <org/allbinary/input/gyro/AllBinaryOrientationSensor.h>

      
#include <org/allbinary/input/gyro/GyroSensorFactory.h>

      
#include <org/allbinary/media/audio/GDGameSoundsFactory.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.h>

      
#include <org/allbinary/game/GameInfo.h>

      
#include <org/allbinary/game/GameTypeFactory.h>

      
#include <org/allbinary/game/IntermissionFactory.h>

      
#include <org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.h>

      
#include <org/allbinary/game/combat/canvas/CombatGameCanvas.h>

      
#include <org/allbinary/game/configuration/GameSpeed.h>

      
#include <org/allbinary/game/configuration/event/ChangedGameFeatureListener.h>

      
#include <org/allbinary/game/configuration/feature/Features.h>

      
#include <org/allbinary/game/configuration/feature/GameFeature.h>

      
#include <org/allbinary/game/configuration/feature/GameFeatureFactory.h>

      
#include <org/allbinary/game/configuration/feature/TouchFeatureFactory.h>

      
#include <org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h>

      
#include <org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h>

      
#include <org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h>

      
#include <org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.h>

      
#include <org/allbinary/game/layer/AllBinaryGameLayerManager.h>

      
#include <org/allbinary/game/layer/PlayerGameInputGameLayer.h>

      
#include <org/allbinary/game/layer/identification/GroupLayerManagerListener.h>

      
#include <org/allbinary/game/score/BasicHighScoresFactory.h>

      
#include <org/allbinary/game/state/GameState.h>

      
#include <org/allbinary/game/tick/OptimizedTickableLayerProcessor.h>

      
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h>

      
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
#include <org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h>

      
#include <org/allbinary/graphics/displayable/command/MyCommandsFactory.h>

      
#include <org/allbinary/input/motion/button/BaseTouchInput.h>

      
#include <org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder.h>

      
#include <org/allbinary/input/motion/button/GDGameTouchButtonsBuilder.h>

      
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>

      
#include <org/allbinary/media/AllBinaryVibration.h>

      
#include <org/allbinary/media/audio/AllBinaryMediaManager.h>

      
#include <org/allbinary/media/audio/PlayerQueue.h>

      
#include <org/allbinary/media/audio/PrimaryPlayerQueueFactory.h>

      
#include <org/allbinary/media/audio/SecondaryPlayerQueueFactory.h>

      
#include <org/allbinary/time/TimeDelayHelper.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameSoftwareInfo.h")
#include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
#elif __has_include("GDGameSoftwareInfo.h")
#include "GDGameSoftwareInfo.h"
#endif


GDGameGameCanvas::GDGameGameCanvas(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager) : AllBinaryGameCanvas(commandListener, allBinaryGameLayerManager, new BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo::getInstance()), new GDGameStaticInitializerFactory(), false), WAIT(GameSpeed::getInstance()->getDelay()), gamePerformanceInitUpdatePaintable(new GamePerformanceInitUpdatePaintable()), gyroOrientationSensor(GyroSensorFactory::getInstance()), accelerometerOrientationSensor(AccelerometerSensorFactory::getInstance()), playerTimeDelayHelper(new TimeDelayHelper(2000)), primaryPlayerQueue(PrimaryPlayerQueueFactory::getInstance()), secondaryPlayerQueue(SecondaryPlayerQueueFactory::getInstance()), features(Features::getInstance()), soundGameFeature(GameFeatureFactory::getInstance()->SOUND){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->abeClientInformation= abeClientInformation;
    
}


    auto GDGameGameCanvas::initSpecialPaint() -> void{
AllBinaryGameCanvas::initSpecialPaint();
    

//inner=true member= isStatic=
class GDStartIntermissionPaintable: public StartIntermissionPaintable {

public: GDStartIntermissionPaintable(AllBinaryGameCanvas* combatGameCanvas) : StartIntermissionPaintable(combatGameCanvas, std::vector<std::string>
                                                {
                                                    StringUtil::getInstance()->EMPTY_STRING
                                                }, BasicColorFactory::getInstance()->RED, Font::getDefaultFont()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->lineYOffsetArray= {0};
    
}


};

            

                    //Otherwise - statement - EmptyStmt

this->setStartIntermissionPaintable(new GDStartIntermissionPaintable(this));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::mediaInit() -> void{
this->logUtil->putF(this->commonStrings->START, this, "mediaInit");
    
AllBinaryMediaManager::init(GDGameSoundsFactory::getInstance());
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::updateTouch() -> void{

    GameInfo* gameInfo = this->gameLayerManager->getGameInfo();;
    

                        if(gameInfo->getGameType() != GameTypeFactory::getInstance()->BOT)
                        
                                    {
                                    
    BaseTouchInput* nextTouchInputFactory = GDGameTouchButtonsBuilder::getInstance(this->getSensorGameUpdateProcessor());;
    

                        if(Features::getInstance()->isFeature(TouchFeatureFactory::getInstance()->AUTO_HIDE_SHOW_SCREEN_BUTTONS))
                        
                                    {
                                    
                        if(gameInfo->getCurrentLevel() -this->getStartLevel() >= 1)
                        
                                    {
                                    nextTouchInputFactory= GDGameNeededTouchButtonsBuilder::getInstance(this->getSensorGameUpdateProcessor());
    

                                    }
                                

                                    }
                                
this->updateCurrentTouchInputFactory(nextTouchInputFactory);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            //@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto GDGameGameCanvas::initConfigurable(AbeClientInformationInterface* abeClientInformation) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);

        try {
            
    ProgressCanvas* progressCanvas = ProgressCanvasFactory::getInstance();;
    

                        if(ChangedGameFeatureListener::getInstance()->isChanged())
                        
                                    {
                                    AllBinaryGameCanvas::initConfigurable(abeClientInformation);
    
progressCanvas->addNormalPortion(this->portion, "Group Manager");
    
GroupLayerManagerListener::getInstance()->init(3);
    
AllBinaryVibration::init();
    
ChangedGameFeatureListener::getInstance()->setChanged(false);
    

                        if(!this->isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                                    }
                                
                        else {
                            progressCanvas->addNormalPortion(4, "Skipping Configurable");
    

                        }
                            

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, "initConfigurable", &e);
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::threadInit() -> void{

        try {
            
    int32_t portion = 60;;
    
AllBinaryGameCanvas::initApp(this->abeClientInformation);
    

                        if(!this->isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(!this->isInitialized())
                        
                                    {
                                    
                        if(!this->isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    ProgressCanvas* progressCanvas = ProgressCanvasFactory::getInstance();;
    
progressCanvas->addNormalPortion(this->portion, "Main Processors");
    
this->setWait(this->WAIT);
    
this->loadState();
    

    BasicArrayList* list = new BasicArrayListD();;
    

    Features* features = Features::getInstance();;
    

    GameFeatureFactory* gameFeatureFactory = GameFeatureFactory::getInstance();;
    

                        if(features->isFeature(gameFeatureFactory->ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer()));;
    

                                    }
                                

                        if(features->isFeature(gameFeatureFactory->GAME_INPUT_LAYER_PROCESSOR))
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, new OptimizedGameInputLayerProcessorForCollidableLayer()));;
    

                                    }
                                

                        if(features->isFeature(gameFeatureFactory->COLLIDABLE_INTERFACE_LAYER_PROCESSOR))
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, new OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer()));;
    

                                    }
                                

                        if(features->isFeature(gameFeatureFactory->TICKABLE_LAYER_PROCESSOR))
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, new OptimizedTickableLayerProcessor()));;
    

                                    }
                                
this->gameLayerManager->setLayerProcessorList(list);
    
progressCanvas->addNormalPortion(this->portion, "Initializing Game");
    

                                    }
                                
this->buildGameInit(false);
    

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, "_init", &e);
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::buildGameInit(bool isProgress) -> void{
this->loadResources(this->gameLayerManager->getGameInfo()->getCurrentLevel());
    

    ProgressCanvas* progressCanvas = ProgressCanvasFactory::getInstance();;
    

    int32_t portion = 30;;
    

                        if(isProgress && this->isMainCanvas())
                        
                                    {
                                    progressCanvas->start();
    
this->getCustomCommandListener()->commandAction(MyCommandsFactory::getInstance()->SET_DISPLAYABLE, progressCanvas);
    
portion= 4;
    

                                    }
                                
PrimaryPlayerQueueFactory::getInstance()->clear();
    
SecondaryPlayerQueueFactory::getInstance()->clear();
    
this->gameLayerManager->cleanup();
    

                        if(!this->isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
progressCanvas->addNormalPortion(this->portion, "Building Game Level");
    
progressCanvas->addNormalPortion(this->portion, "Set Background");
    

                        if(!this->isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->gameLayerManager->append(new PlayerGameInputGameLayer(int32_t(0)));
    
progressCanvas->addNormalPortion(this->portion, "Ending Custom Build");
    

                        if(this->gameLayerManager->getGameInfo()->getGameType() != GameTypeFactory::getInstance()->BOT)
                        
                                    {
                                    
                                    }
                                
AllBinaryGameCanvas::buildGame(this->portion);
    
this->getStartIntermissionInterface()->setEnabled(true);
    
this->getEndLevelIntermissionInterface()->setEnabled(false);
    
this->setGameState(this->gameStateFactory->PLAYING_GAME_STATE);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::setGameState(GameState* gameState) -> void{
AllBinaryGameCanvas::setGameState(gameState);
    

    IntermissionFactory* intermissionFactory = IntermissionFactory::getInstance();;
    

                        if(this->getGameState() == this->gameStateFactory->PLAYING_GAME_STATE)
                        
                                    {
                                    this->setMainStateProcessor(this->getProcessGameProcessor());
    

                                    }
                                
                             else 
                        if(this->getGameState() == intermissionFactory->WAIT_LEVEL_INTERMISSION_GAME_STATE || this->getGameState() == intermissionFactory->SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this->getGameState() == intermissionFactory->SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)
                        
                                    {
                                    
                                    }
                                
                        else {
                            this->setMainStateProcessor(this->getProcessGameProcessor());
    

                        }
                            
}


    auto GDGameGameCanvas::draw(Graphics* graphics) -> void{
this->clear(graphics);
    
this->basicSetColorUtil->setBasicColorP(graphics, this->gameLayerManager->getForegroundBasicColor());
    
this->gameLayerManager->paint(graphics, int32_t(0), int32_t(0));
    
([](auto* receiver, auto&&... values) -> decltype(receiver->paint(values...)) { if (auto* widget = dynamic_cast<OverScanColorFillPaintable*>(receiver)) return widget->OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast<AnimationDamageFloaters*>(receiver)) return widget->AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast<PtsDamageFloaters*>(receiver)) return widget->PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast<BufferedGameCanvasPaintHelper*>(receiver)) return widget->BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast<GameCanvasPaintHelper*>(receiver)) return widget->GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast<GamePerformanceInitUpdatePaintable*>(receiver)) return widget->GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast<OverlayPaintable*>(receiver)) return widget->OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast<StartIntermissionPaintable*>(receiver)) return widget->StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast<BasicGameDemoPaintable*>(receiver)) return widget->BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast<ColorFillPaintable*>(receiver)) return widget->ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast<InputMappingHelpPaintable*>(receiver)) return widget->InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast<AnimationCompositePaintable*>(receiver)) return widget->AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast<HealthIncludingLifeBar*>(receiver)) return widget->HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast<BasicPopupMenuPaintable*>(receiver)) return widget->BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast<EndGamePaintable*>(receiver)) return widget->EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast<GameCanvasNonBotPaintable*>(receiver)) return widget->GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast<HealthBar*>(receiver)) return widget->HealthBar::paint(values...); if (auto* widget = dynamic_cast<PaintableLayerComposite*>(receiver)) return widget->PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast<SWTBlackPaintable*>(receiver)) return widget->SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast<AboutPaintable*>(receiver)) return widget->AboutPaintable::paint(values...); if (auto* widget = dynamic_cast<ColorFillBasePaintable*>(receiver)) return widget->ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast<FullScreenPaintable*>(receiver)) return widget->FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast<HelpPaintable*>(receiver)) return widget->HelpPaintable::paint(values...); if (auto* widget = dynamic_cast<MainGameDemoStatePaintable*>(receiver)) return widget->MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast<OwnershipPaintable*>(receiver)) return widget->OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast<PressStartMenuPaintable*>(receiver)) return widget->PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast<HighScoresPaintable*>(receiver)) return widget->HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast<ProgressPaintable*>(receiver)) return widget->ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast<FormPaintable*>(receiver)) return widget->FormPaintable::paint(values...); if (auto* widget = dynamic_cast<MultipleScrollSelectionFormRectPaintable*>(receiver)) return widget->MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast<PaintableComposite*>(receiver)) return widget->PaintableComposite::paint(values...); if (auto* widget = dynamic_cast<SimpleTextPaintable*>(receiver)) return widget->SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast<TouchButton*>(receiver)) return widget->TouchButton::paint(values...); if (auto* widget = dynamic_cast<TouchButtonsMappingPaintable*>(receiver)) return widget->TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast<TouchButtonsPaintable*>(receiver)) return widget->TouchButtonsPaintable::paint(values...); return receiver->paint(values...); }(this->nonBotPaintable, graphics));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->paint(values...)) { if (auto* widget = dynamic_cast<OverScanColorFillPaintable*>(receiver)) return widget->OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast<AnimationDamageFloaters*>(receiver)) return widget->AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast<PtsDamageFloaters*>(receiver)) return widget->PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast<BufferedGameCanvasPaintHelper*>(receiver)) return widget->BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast<GameCanvasPaintHelper*>(receiver)) return widget->GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast<GamePerformanceInitUpdatePaintable*>(receiver)) return widget->GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast<OverlayPaintable*>(receiver)) return widget->OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast<StartIntermissionPaintable*>(receiver)) return widget->StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast<BasicGameDemoPaintable*>(receiver)) return widget->BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast<ColorFillPaintable*>(receiver)) return widget->ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast<InputMappingHelpPaintable*>(receiver)) return widget->InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast<AnimationCompositePaintable*>(receiver)) return widget->AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast<HealthIncludingLifeBar*>(receiver)) return widget->HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast<BasicPopupMenuPaintable*>(receiver)) return widget->BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast<EndGamePaintable*>(receiver)) return widget->EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast<GameCanvasNonBotPaintable*>(receiver)) return widget->GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast<HealthBar*>(receiver)) return widget->HealthBar::paint(values...); if (auto* widget = dynamic_cast<PaintableLayerComposite*>(receiver)) return widget->PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast<SWTBlackPaintable*>(receiver)) return widget->SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast<AboutPaintable*>(receiver)) return widget->AboutPaintable::paint(values...); if (auto* widget = dynamic_cast<ColorFillBasePaintable*>(receiver)) return widget->ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast<FullScreenPaintable*>(receiver)) return widget->FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast<HelpPaintable*>(receiver)) return widget->HelpPaintable::paint(values...); if (auto* widget = dynamic_cast<MainGameDemoStatePaintable*>(receiver)) return widget->MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast<OwnershipPaintable*>(receiver)) return widget->OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast<PressStartMenuPaintable*>(receiver)) return widget->PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast<HighScoresPaintable*>(receiver)) return widget->HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast<ProgressPaintable*>(receiver)) return widget->ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast<FormPaintable*>(receiver)) return widget->FormPaintable::paint(values...); if (auto* widget = dynamic_cast<MultipleScrollSelectionFormRectPaintable*>(receiver)) return widget->MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast<PaintableComposite*>(receiver)) return widget->PaintableComposite::paint(values...); if (auto* widget = dynamic_cast<SimpleTextPaintable*>(receiver)) return widget->SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast<TouchButton*>(receiver)) return widget->TouchButton::paint(values...); if (auto* widget = dynamic_cast<TouchButtonsMappingPaintable*>(receiver)) return widget->TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast<TouchButtonsPaintable*>(receiver)) return widget->TouchButtonsPaintable::paint(values...); return receiver->paint(values...); }(this->gameSpecificPaintable, graphics));;
    
this->gamePerformanceInitUpdatePaintable->paint(graphics);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->paint(values...)) { if (auto* widget = dynamic_cast<OverScanColorFillPaintable*>(receiver)) return widget->OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast<AnimationDamageFloaters*>(receiver)) return widget->AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast<PtsDamageFloaters*>(receiver)) return widget->PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast<BufferedGameCanvasPaintHelper*>(receiver)) return widget->BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast<GameCanvasPaintHelper*>(receiver)) return widget->GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast<GamePerformanceInitUpdatePaintable*>(receiver)) return widget->GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast<OverlayPaintable*>(receiver)) return widget->OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast<StartIntermissionPaintable*>(receiver)) return widget->StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast<BasicGameDemoPaintable*>(receiver)) return widget->BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast<ColorFillPaintable*>(receiver)) return widget->ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast<InputMappingHelpPaintable*>(receiver)) return widget->InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast<AnimationCompositePaintable*>(receiver)) return widget->AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast<HealthIncludingLifeBar*>(receiver)) return widget->HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast<BasicPopupMenuPaintable*>(receiver)) return widget->BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast<EndGamePaintable*>(receiver)) return widget->EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast<GameCanvasNonBotPaintable*>(receiver)) return widget->GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast<HealthBar*>(receiver)) return widget->HealthBar::paint(values...); if (auto* widget = dynamic_cast<PaintableLayerComposite*>(receiver)) return widget->PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast<SWTBlackPaintable*>(receiver)) return widget->SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast<AboutPaintable*>(receiver)) return widget->AboutPaintable::paint(values...); if (auto* widget = dynamic_cast<ColorFillBasePaintable*>(receiver)) return widget->ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast<FullScreenPaintable*>(receiver)) return widget->FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast<HelpPaintable*>(receiver)) return widget->HelpPaintable::paint(values...); if (auto* widget = dynamic_cast<MainGameDemoStatePaintable*>(receiver)) return widget->MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast<OwnershipPaintable*>(receiver)) return widget->OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast<PressStartMenuPaintable*>(receiver)) return widget->PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast<HighScoresPaintable*>(receiver)) return widget->HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast<ProgressPaintable*>(receiver)) return widget->ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast<FormPaintable*>(receiver)) return widget->FormPaintable::paint(values...); if (auto* widget = dynamic_cast<MultipleScrollSelectionFormRectPaintable*>(receiver)) return widget->MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast<PaintableComposite*>(receiver)) return widget->PaintableComposite::paint(values...); if (auto* widget = dynamic_cast<SimpleTextPaintable*>(receiver)) return widget->SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast<TouchButton*>(receiver)) return widget->TouchButton::paint(values...); if (auto* widget = dynamic_cast<TouchButtonsMappingPaintable*>(receiver)) return widget->TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast<TouchButtonsPaintable*>(receiver)) return widget->TouchButtonsPaintable::paint(values...); return receiver->paint(values...); }(this->touchPaintable, graphics));;
    
this->screenCapture->saveFrame();
    

    int32_t halfHeight = GameTickDisplayInfoSingleton::getInstance()->getLastHalfHeight();;
    
graphics->drawString(JavaString::valueOf(this->gyroOrientationSensor), int32_t(0), halfHeight +30 +60, int32_t(0));
    
graphics->drawString(JavaString::valueOf(this->accelerometerOrientationSensor), int32_t(0), halfHeight +30 +75, int32_t(0));
    
([](auto* receiver, auto&&... values) -> decltype(receiver->paint(values...)) { if (auto* widget = dynamic_cast<OverScanColorFillPaintable*>(receiver)) return widget->OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast<AnimationDamageFloaters*>(receiver)) return widget->AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast<PtsDamageFloaters*>(receiver)) return widget->PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast<BufferedGameCanvasPaintHelper*>(receiver)) return widget->BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast<GameCanvasPaintHelper*>(receiver)) return widget->GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast<GamePerformanceInitUpdatePaintable*>(receiver)) return widget->GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast<OverlayPaintable*>(receiver)) return widget->OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast<StartIntermissionPaintable*>(receiver)) return widget->StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast<BasicGameDemoPaintable*>(receiver)) return widget->BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast<ColorFillPaintable*>(receiver)) return widget->ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast<InputMappingHelpPaintable*>(receiver)) return widget->InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast<AnimationCompositePaintable*>(receiver)) return widget->AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast<HealthIncludingLifeBar*>(receiver)) return widget->HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast<BasicPopupMenuPaintable*>(receiver)) return widget->BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast<EndGamePaintable*>(receiver)) return widget->EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast<GameCanvasNonBotPaintable*>(receiver)) return widget->GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast<HealthBar*>(receiver)) return widget->HealthBar::paint(values...); if (auto* widget = dynamic_cast<PaintableLayerComposite*>(receiver)) return widget->PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast<SWTBlackPaintable*>(receiver)) return widget->SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast<AboutPaintable*>(receiver)) return widget->AboutPaintable::paint(values...); if (auto* widget = dynamic_cast<ColorFillBasePaintable*>(receiver)) return widget->ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast<FullScreenPaintable*>(receiver)) return widget->FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast<HelpPaintable*>(receiver)) return widget->HelpPaintable::paint(values...); if (auto* widget = dynamic_cast<MainGameDemoStatePaintable*>(receiver)) return widget->MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast<OwnershipPaintable*>(receiver)) return widget->OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast<PressStartMenuPaintable*>(receiver)) return widget->PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast<HighScoresPaintable*>(receiver)) return widget->HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast<ProgressPaintable*>(receiver)) return widget->ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast<FormPaintable*>(receiver)) return widget->FormPaintable::paint(values...); if (auto* widget = dynamic_cast<MultipleScrollSelectionFormRectPaintable*>(receiver)) return widget->MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast<PaintableComposite*>(receiver)) return widget->PaintableComposite::paint(values...); if (auto* widget = dynamic_cast<SimpleTextPaintable*>(receiver)) return widget->SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast<TouchButton*>(receiver)) return widget->TouchButton::paint(values...); if (auto* widget = dynamic_cast<TouchButtonsMappingPaintable*>(receiver)) return widget->TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast<TouchButtonsPaintable*>(receiver)) return widget->TouchButtonsPaintable::paint(values...); return receiver->paint(values...); }(this->getTouchPaintableP(), graphics));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::processGame() -> void{

                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->isTimeTNT(values...)) { if (auto* widget = dynamic_cast<NoTimeDelayHelper*>(receiver)) return widget->NoTimeDelayHelper::isTimeTNT(values...); return receiver->isTimeTNT(values...); }(this->playerTimeDelayHelper)))
                        
                                    {
                                    
                        if(this->features->isFeature(this->soundGameFeature))
                        
                                    {
                                    
                                    }
                                

                                    }
                                
AllBinaryGameCanvas::processGame();
    
this->gamePerformanceInitUpdatePaintable->update();
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEGAMECANVAS_CPP
