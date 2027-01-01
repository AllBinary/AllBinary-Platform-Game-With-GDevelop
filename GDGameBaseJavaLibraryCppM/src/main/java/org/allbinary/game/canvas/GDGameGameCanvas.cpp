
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
#if __has_include("org/allbinary/game/canvas/InitUpdatePaintable.h")
#include "org/allbinary/game/canvas/InitUpdatePaintable.h"
#elif __has_include("InitUpdatePaintable.h")
#include "InitUpdatePaintable.h"
#endif
#if __has_include("org/allbinary/game/canvas/SensorGameUpdateProcessor.h")
#include "org/allbinary/game/canvas/SensorGameUpdateProcessor.h"
#elif __has_include("SensorGameUpdateProcessor.h")
#include "SensorGameUpdateProcessor.h"
#endif
#if __has_include("org/allbinary/game/canvas/IntermissionInterface.h")
#include "org/allbinary/game/canvas/IntermissionInterface.h"
#elif __has_include("IntermissionInterface.h")
#include "IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/canvas/Processor.h")
#include "org/allbinary/game/canvas/Processor.h"
#elif __has_include("Processor.h")
#include "Processor.h"
#endif
#if __has_include("org/allbinary/game/canvas/Paintable.h")
#include "org/allbinary/game/canvas/Paintable.h"
#elif __has_include("Paintable.h")
#include "Paintable.h"
#endif


GDGameGameCanvas::GDGameGameCanvas(JavaBlank javaBlank) : AllBinaryGameCanvas(javaBlank) {
            (void) javaBlank;
        }

        
GDGameGameCanvas::GDGameGameCanvas(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager) : GDGameGameCanvas(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(abeClientInformation, commandListener, allBinaryGameLayerManager));
        }
        
auto GDGameGameCanvas::javaConstruct(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager) -> void
            {

        static JavaOverrideCache javaCache1;
        using JavaOverride1 = JavaConstructionOverride<GDGameGameCanvas, void ()>;
        JavaOverride1 javaOverride1{this, "initSpecialPaint", &GDGameGameCanvas::initSpecialPaint, javaCache1};

        static JavaOverrideCache javaCache2;
        using JavaOverride2 = JavaConstructionOverride<GDGameGameCanvas, void ()>;
        JavaOverride2 javaOverride2{this, "mediaInit", &GDGameGameCanvas::mediaInit, javaCache2};

        static JavaOverrideCache javaCache3;
        using JavaOverride3 = JavaConstructionOverride<GDGameGameCanvas, void ()>;
        JavaOverride3 javaOverride3{this, "updateTouch", &GDGameGameCanvas::updateTouch, javaCache3};

        static JavaOverrideCache javaCache4;
        using JavaOverride4 = JavaConstructionOverride<GDGameGameCanvas, void (AbeClientInformationInterface* abeClientInformation)>;
        JavaOverride4 javaOverride4{this, "initConfigurable", &GDGameGameCanvas::initConfigurable, javaCache4};

        static JavaOverrideCache javaCache5;
        using JavaOverride5 = JavaConstructionOverride<GDGameGameCanvas, void ()>;
        JavaOverride5 javaOverride5{this, "threadInit", &GDGameGameCanvas::threadInit, javaCache5};

        static JavaOverrideCache javaCache6;
        using JavaOverride6 = JavaConstructionOverride<GDGameGameCanvas, void (GameState* gameState)>;
        JavaOverride6 javaOverride6{this, "setGameState", &GDGameGameCanvas::setGameState, javaCache6};

        static JavaOverrideCache javaCache7;
        using JavaOverride7 = JavaConstructionOverride<GDGameGameCanvas, void (Graphics* graphics)>;
        JavaOverride7 javaOverride7{this, "draw", &GDGameGameCanvas::draw, javaCache7};

        static JavaOverrideCache javaCache8;
        using JavaOverride8 = JavaConstructionOverride<GDGameGameCanvas, void ()>;
        JavaOverride8 javaOverride8{this, "processGame", &GDGameGameCanvas::processGame, javaCache8};
        (JavaTemps(), JavaSuper<AllBinaryGameCanvas>{this,javaOrdered( commandListener),javaOrdered( allBinaryGameLayerManager), JavaTemps().keep(JavaNew<BasicHighScoresFactory>(javaOrdered(abeClientInformation), JavaTemps().keep(GDGameSoftwareInfo::getInstance())).get()), JavaTemps().keep(JavaNew<GDGameStaticInitializerFactory>().get()), false});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
this->abeClientInformation= abeClientInformation;
    
}


    auto GDGameGameCanvas::initSpecialPaint() -> void{
(JavaTemps(), AllBinaryGameCanvas::initSpecialPaint());
    

//inner=true member= isStatic=
class GDStartIntermissionPaintable: public StartIntermissionPaintable {

    public: using JavaTwoStep = void;
    public: explicit GDStartIntermissionPaintable(JavaBlank javaBlank) : StartIntermissionPaintable(javaBlank) { (void) javaBlank; }

public: void javaConstruct(AllBinaryGameCanvas* combatGameCanvas){
        (JavaTemps(), JavaSuper<StartIntermissionPaintable>{this,javaOrdered( combatGameCanvas), JavaTemps().keep((JavaArray<std::string>
                                                {
                                                    JavaTemps().keep(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING)
                                                })), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->RED), JavaTemps().keep(Font::getDefaultFont())});


                            //For kotlin this is before the body of the constructor.
                    
this->lineYOffsetArray= {0};
    
}


};

            

                    //Otherwise - statement - EmptyStmt

(JavaTemps(), this->setStartIntermissionPaintable_construct(JavaTemps().keep(JavaNew<GDStartIntermissionPaintable>(this).get())));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::mediaInit() -> void{
(JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(javaHere(this->commonStrings)->START), this, "mediaInit"));
    
(JavaTemps(), AllBinaryMediaManager::init(JavaTemps().keep(GDGameSoundsFactory::getInstance())));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::updateTouch() -> void{

    JavaFin<GameInfo*> gameInfo = (JavaTemps(), javaFresh(javaHere(this->gameLayerManager)->getGameInfo()));;
    

                        if((JavaTemps(), gameInfo->getGameType() != javaHere(JavaTemps().keep(GameTypeFactory::getInstance()))->BOT))
                        
                                    {
                                    
    JavaVar<BaseTouchInput*> nextTouchInputFactory = (JavaTemps(), javaFresh(GDGameTouchButtonsBuilder::getInstance(JavaTemps().keep(this->getSensorGameUpdateProcessor_construct()))));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(Features::getInstance()))->isFeature(JavaTemps().keep(javaHere(JavaTemps().keep(TouchFeatureFactory::getInstance()))->AUTO_HIDE_SHOW_SCREEN_BUTTONS))))
                        
                                    {
                                    
                        if((JavaTemps(), gameInfo->getCurrentLevel() -this->getStartLevel_construct() >= 1))
                        
                                    {
                                    (JavaTemps(), nextTouchInputFactory= javaFresh(GDGameNeededTouchButtonsBuilder::getInstance(JavaTemps().keep(this->getSensorGameUpdateProcessor_construct()))));
    

                                    }
                                

                                    }
                                
(JavaTemps(), this->updateCurrentTouchInputFactory_construct(javaRaw(nextTouchInputFactory)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            //@Synchronized

    auto GDGameGameCanvas::initConfigurable(AbeClientInformationInterface* abeClientInformation) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);

        try {
            
    JavaFin<ProgressCanvas*> progressCanvas = (JavaTemps(), javaFresh(ProgressCanvasFactory::getInstance()));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(ChangedGameFeatureListener::getInstance()))->isChanged()))
                        
                                    {
                                    (JavaTemps(), AllBinaryGameCanvas::initConfigurable(abeClientInformation));
    
(JavaTemps(), progressCanvas->addNormalPortion(javaRaw(this->portion), "Group Manager"));
    
(JavaTemps(), javaHere(JavaTemps().keep(GroupLayerManagerListener::getInstance()))->init(3));
    
(JavaTemps(), AllBinaryVibration::init());
    
(JavaTemps(), javaHere(JavaTemps().keep(ChangedGameFeatureListener::getInstance()))->setChanged(false));
    

                        if((JavaTemps(), !this->isRunning_construct()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                                    }
                                
                        else {
                            (JavaTemps(), progressCanvas->addNormalPortion(4, "Skipping Configurable"));
    

                        }
                            

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, "initConfigurable", &e));
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::threadInit() -> void{

        try {
            
    int32_t portion = 60;;
    
(JavaTemps(), AllBinaryGameCanvas::initApp(javaRaw(this->abeClientInformation)));
    

                        if((JavaTemps(), !this->isRunning_construct()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), !this->isInitialized_construct()))
                        
                                    {
                                    
                        if((JavaTemps(), !this->isRunning_construct()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<ProgressCanvas*> progressCanvas = (JavaTemps(), javaFresh(ProgressCanvasFactory::getInstance()));;
    
(JavaTemps(), progressCanvas->addNormalPortion(javaRaw(this->portion), "Main Processors"));
    
(JavaTemps(), this->setWait_construct(javaRaw(this->WAIT)));
    
(JavaTemps(), this->loadState_construct());
    

    JavaFin<BasicArrayList*> list = (JavaTemps(), javaFresh(JavaNew<BasicArrayListD>().get()));;
    

    JavaFin<Features*> features = (JavaTemps(), javaFresh(Features::getInstance()));;
    

    JavaFin<GameFeatureFactory*> gameFeatureFactory = (JavaTemps(), javaFresh(GameFeatureFactory::getInstance()));;
    

                        if((JavaTemps(), features->isFeature(JavaTemps().keep(gameFeatureFactory->ARTIFICIAL_INTELLEGENCE_PROCESSOR))))
                        
                                    {
                                    (JavaTemps(), list->add(JavaTemps().keep(JavaNew<OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer>().get())));
    

                                    }
                                

                        if((JavaTemps(), features->isFeature(JavaTemps().keep(gameFeatureFactory->GAME_INPUT_LAYER_PROCESSOR))))
                        
                                    {
                                    (JavaTemps(), list->add(JavaTemps().keep(JavaNew<OptimizedGameInputLayerProcessorForCollidableLayer>().get())));
    

                                    }
                                

                        if((JavaTemps(), features->isFeature(JavaTemps().keep(gameFeatureFactory->COLLIDABLE_INTERFACE_LAYER_PROCESSOR))))
                        
                                    {
                                    (JavaTemps(), list->add(JavaTemps().keep(JavaNew<OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer>().get())));
    

                                    }
                                

                        if((JavaTemps(), features->isFeature(JavaTemps().keep(gameFeatureFactory->TICKABLE_LAYER_PROCESSOR))))
                        
                                    {
                                    (JavaTemps(), list->add(JavaTemps().keep(JavaNew<OptimizedTickableLayerProcessor>().get())));
    

                                    }
                                
(JavaTemps(), javaHere(this->gameLayerManager)->setLayerProcessorList(javaRaw(list)));
    
(JavaTemps(), progressCanvas->addNormalPortion(javaRaw(this->portion), "Initializing Game"));
    

                                    }
                                
(JavaTemps(), this->buildGameInit_construct(false));
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, "_init", &e));
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::buildGameInit(bool isProgress) -> void{
(JavaTemps(), this->loadResources_construct(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->gameLayerManager)->getGameInfo()))->getCurrentLevel())));
    

    JavaFin<ProgressCanvas*> progressCanvas = (JavaTemps(), javaFresh(ProgressCanvasFactory::getInstance()));;
    

    int32_t portion = 30;;
    

                        if((JavaTemps(), isProgress && this->isMainCanvas_construct()))
                        
                                    {
                                    (JavaTemps(), progressCanvas->start());
    
(JavaTemps(), javaHere(JavaTemps().keep(this->getCustomCommandListener_construct()))->commandAction(JavaTemps().keep(javaHere(JavaTemps().keep(MyCommandsFactory::getInstance()))->SET_DISPLAYABLE), javaRaw(progressCanvas)));
    
portion= 4;
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(PrimaryPlayerQueueFactory::getInstance()))->clear());
    
(JavaTemps(), javaHere(JavaTemps().keep(SecondaryPlayerQueueFactory::getInstance()))->clear());
    
(JavaTemps(), javaHere(this->gameLayerManager)->cleanup());
    

                        if((JavaTemps(), !this->isRunning_construct()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), progressCanvas->addNormalPortion(javaRaw(this->portion), "Building Game Level"));
    
(JavaTemps(), progressCanvas->addNormalPortion(javaRaw(this->portion), "Set Background"));
    

                        if((JavaTemps(), !this->isRunning_construct()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(this->gameLayerManager)->append(JavaTemps().keep(JavaNew<PlayerGameInputGameLayer>(int32_t(0)).get())));
    
(JavaTemps(), progressCanvas->addNormalPortion(javaRaw(this->portion), "Ending Custom Build"));
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->gameLayerManager)->getGameInfo()))->getGameType() != javaHere(JavaTemps().keep(GameTypeFactory::getInstance()))->BOT))
                        
                                    {
                                    
                                    }
                                
(JavaTemps(), AllBinaryGameCanvas::buildGame(javaRaw(this->portion)));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->getStartIntermissionInterface_construct()))->setEnabled(true));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->getEndLevelIntermissionInterface_construct()))->setEnabled(false));
    
(JavaTemps(), this->setGameState_construct(JavaTemps().keep(javaHere(this->gameStateFactory)->PLAYING_GAME_STATE)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::setGameState(GameState* gameState) -> void{
(JavaTemps(), AllBinaryGameCanvas::setGameState(gameState));
    

    JavaFin<IntermissionFactory*> intermissionFactory = (JavaTemps(), javaFresh(IntermissionFactory::getInstance()));;
    

                        if((JavaTemps(), this->getGameState_construct() == javaHere(this->gameStateFactory)->PLAYING_GAME_STATE))
                        
                                    {
                                    (JavaTemps(), this->setMainStateProcessor_construct(JavaTemps().keep(this->getProcessGameProcessor_construct())));
    

                                    }
                                
                             else 
                        if((JavaTemps(), this->getGameState_construct() == intermissionFactory->WAIT_LEVEL_INTERMISSION_GAME_STATE || this->getGameState_construct() == intermissionFactory->SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this->getGameState_construct() == intermissionFactory->SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE))
                        
                                    {
                                    
                                    }
                                
                        else {
                            (JavaTemps(), this->setMainStateProcessor_construct(JavaTemps().keep(this->getProcessGameProcessor_construct())));
    

                        }
                            
}


    auto GDGameGameCanvas::draw(Graphics* graphics) -> void{
(JavaTemps(), this->clear_construct(graphics));
    
(JavaTemps(), javaHere(this->basicSetColorUtil)->setBasicColorP(graphics, JavaTemps().keep(javaHere(this->gameLayerManager)->getForegroundBasicColor())));
    
(JavaTemps(), javaHere(this->gameLayerManager)->paint(graphics, int32_t(0), int32_t(0)));
    
(JavaTemps(), javaHere(this->nonBotPaintable)->paint(graphics));
    
(JavaTemps(), javaHere(this->gameSpecificPaintable)->paint(graphics));
    
(JavaTemps(), javaHere(this->gamePerformanceInitUpdatePaintable)->paint(graphics));
    
(JavaTemps(), javaHere(this->touchPaintable)->paint(graphics));
    
(JavaTemps(), javaHere(this->screenCapture)->saveFrame());
    

    int32_t halfHeight = (JavaTemps(), javaHere(JavaTemps().keep(GameTickDisplayInfoSingleton::getInstance()))->getLastHalfHeight());;
    
(JavaTemps(), javaHere(graphics)->drawString(JavaTemps().keep(JavaString::valueOf(javaRaw(this->gyroOrientationSensor))), int32_t(0), halfHeight +30 +60, int32_t(0)));
    
(JavaTemps(), javaHere(graphics)->drawString(JavaTemps().keep(JavaString::valueOf(javaRaw(this->accelerometerOrientationSensor))), int32_t(0), halfHeight +30 +75, int32_t(0)));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->getTouchPaintableP_construct()))->paint(graphics));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameGameCanvas::processGame() -> void{

                        if((JavaTemps(), javaHere(this->playerTimeDelayHelper)->isTimeTNT()))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(this->features)->isFeature(javaRaw(this->soundGameFeature))))
                        
                                    {
                                    
                                    }
                                

                                    }
                                
(JavaTemps(), AllBinaryGameCanvas::processGame());
    
(JavaTemps(), javaHere(this->gamePerformanceInitUpdatePaintable)->update());
    
}


    auto GDGameGameCanvas::javaFields() -> void{
(JavaTemps(), this->WAIT= javaFresh(javaHere(JavaTemps().keep(GameSpeed::getInstance()))->getDelay()));
    
(JavaTemps(), this->gamePerformanceInitUpdatePaintable= javaFresh(JavaNew<GamePerformanceInitUpdatePaintable>().get()));
    
(JavaTemps(), this->gyroOrientationSensor= javaFresh(GyroSensorFactory::getInstance()));
    
(JavaTemps(), this->accelerometerOrientationSensor= javaFresh(AccelerometerSensorFactory::getInstance()));
    
(JavaTemps(), this->playerTimeDelayHelper= javaFresh(JavaNew<TimeDelayHelper>(2000).get()));
    
(JavaTemps(), this->primaryPlayerQueue= javaFresh(PrimaryPlayerQueueFactory::getInstance()));
    
(JavaTemps(), this->secondaryPlayerQueue= javaFresh(SecondaryPlayerQueueFactory::getInstance()));
    
(JavaTemps(), this->features= javaFresh(Features::getInstance()));
    
(JavaTemps(), this->soundGameFeature= javaFresh(javaHere(JavaTemps().keep(GameFeatureFactory::getInstance()))->SOUND));
    
}


    auto GDGameGameCanvas::setStartIntermissionPaintable_construct(InitUpdatePaintable* startIntermissionPaintable) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (InitUpdatePaintable* startIntermissionPaintable)>(this, "setStartIntermissionPaintable", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), startIntermissionPaintable);
(JavaTemps(), this->setStartIntermissionPaintable(startIntermissionPaintable));
    
}


    auto GDGameGameCanvas::getSensorGameUpdateProcessor_construct() -> SensorGameUpdateProcessor*{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<SensorGameUpdateProcessor* ()>(this, "getSensorGameUpdateProcessor", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getSensorGameUpdateProcessor());;
}


    auto GDGameGameCanvas::getStartLevel_construct() -> int32_t{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<int32_t ()>(this, "getStartLevel", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getStartLevel());;
}


    auto GDGameGameCanvas::updateCurrentTouchInputFactory_construct(BaseTouchInput* nextTouchInput) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (BaseTouchInput* nextTouchInput)>(this, "updateCurrentTouchInputFactory", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), nextTouchInput);
(JavaTemps(), this->updateCurrentTouchInputFactory(nextTouchInput));
    
}


    auto GDGameGameCanvas::isRunning_construct() -> bool{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<bool ()>(this, "isRunning", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->isRunning());;
}


    auto GDGameGameCanvas::isInitialized_construct() -> bool{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<bool ()>(this, "isInitialized", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->isInitialized());;
}


    auto GDGameGameCanvas::setWait_construct(int32_t wait) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (int32_t wait)>(this, "setWait", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), wait);
(JavaTemps(), this->setWait(wait));
    
}


    auto GDGameGameCanvas::loadState_construct() -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void ()>(this, "loadState", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));
(JavaTemps(), this->loadState());
    
}


    auto GDGameGameCanvas::buildGameInit_construct(bool isProgress) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (bool isProgress)>(this, "buildGameInit", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), isProgress);
(JavaTemps(), this->buildGameInit(isProgress));
    
}


    auto GDGameGameCanvas::loadResources_construct(int32_t level) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (int32_t level)>(this, "loadResources", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), level);
(JavaTemps(), this->loadResources(level));
    
}


    auto GDGameGameCanvas::isMainCanvas_construct() -> bool{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<bool ()>(this, "isMainCanvas", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->isMainCanvas());;
}


    auto GDGameGameCanvas::getCustomCommandListener_construct() -> CommandListener*{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<CommandListener* ()>(this, "getCustomCommandListener", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getCustomCommandListener());;
}


    auto GDGameGameCanvas::getStartIntermissionInterface_construct() -> IntermissionInterface*{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<IntermissionInterface* ()>(this, "getStartIntermissionInterface", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getStartIntermissionInterface());;
}


    auto GDGameGameCanvas::getEndLevelIntermissionInterface_construct() -> IntermissionInterface*{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<IntermissionInterface* ()>(this, "getEndLevelIntermissionInterface", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getEndLevelIntermissionInterface());;
}


    auto GDGameGameCanvas::setGameState_construct(GameState* gameState) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (GameState* gameState)>(this, "setGameState", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), gameState);
(JavaTemps(), this->setGameState(gameState));
    
}


    auto GDGameGameCanvas::getGameState_construct() -> GameState*{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<GameState* ()>(this, "getGameState", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getGameState());;
}


    auto GDGameGameCanvas::setMainStateProcessor_construct(Processor* mainStateProcessor) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (Processor* mainStateProcessor)>(this, "setMainStateProcessor", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), mainStateProcessor);
(JavaTemps(), this->setMainStateProcessor(mainStateProcessor));
    
}


    auto GDGameGameCanvas::getProcessGameProcessor_construct() -> Processor*{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<Processor* ()>(this, "getProcessGameProcessor", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getProcessGameProcessor());;
}


    auto GDGameGameCanvas::clear_construct(Graphics* graphics) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (Graphics* graphics)>(this, "clear", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), graphics);
(JavaTemps(), this->clear(graphics));
    
}


    auto GDGameGameCanvas::getTouchPaintableP_construct() -> Paintable*{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<Paintable* ()>(this, "getTouchPaintableP", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getTouchPaintableP());;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEGAMECANVAS_CPP
