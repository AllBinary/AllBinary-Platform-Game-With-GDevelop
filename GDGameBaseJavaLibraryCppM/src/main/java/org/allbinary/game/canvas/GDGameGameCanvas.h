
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEGAMECANVAS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEGAMECANVAS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class CommandListener;
class Font;
class Graphics;

class GDGameStaticInitializerFactory;

class AccelerometerSensorFactory;
class AllBinaryOrientationSensor;
class GyroSensorFactory;
class GDGameSoundsFactory;
class BasicArrayList;
class BasicArrayListD;
class StringUtil;
class OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
class GameInfo;
class GameTypeFactory;
class IntermissionFactory;
class OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;

class GameSpeed;
class ChangedGameFeatureListener;
class Features;
class GameFeature;
class GameFeatureFactory;
class TouchFeatureFactory;
#include <org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h>
class GamePerformanceInitUpdatePaintable;
#include <org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h>
class OptimizedGameInputLayerProcessorForCollidableLayer;
class AllBinaryGameLayerManager;
class PlayerGameInputGameLayer;
class GroupLayerManagerListener;
class BasicHighScoresFactory;
class GameState;
class OptimizedTickableLayerProcessor;
class ProgressCanvas;
class ProgressCanvasFactory;
class BasicColorFactory;
class GameTickDisplayInfoSingleton;
class MyCommandsFactory;
class BaseTouchInput;
class GDGameNeededTouchButtonsBuilder;
class GDGameTouchButtonsBuilder;
class AbeClientInformationInterface;
class AllBinaryVibration;
class AllBinaryMediaManager;
class PlayerQueue;
class PrimaryPlayerQueueFactory;
class SecondaryPlayerQueueFactory;
class TimeDelayHelper;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameSoftwareInfo.h") && __has_include("GDGameSoftwareInfo.h")
#include "GDGameSoftwareInfo.h"
#else
class GDGameSoftwareInfo;
#endif
#if !__has_include("org/allbinary/game/canvas/InitUpdatePaintable.h") && __has_include("InitUpdatePaintable.h")
#include "InitUpdatePaintable.h"
#else
class InitUpdatePaintable;
#endif
#if !__has_include("org/allbinary/game/canvas/SensorGameUpdateProcessor.h") && __has_include("SensorGameUpdateProcessor.h")
#include "SensorGameUpdateProcessor.h"
#else
class SensorGameUpdateProcessor;
#endif
#if !__has_include("org/allbinary/game/canvas/IntermissionInterface.h") && __has_include("IntermissionInterface.h")
#include "IntermissionInterface.h"
#else
class IntermissionInterface;
#endif
#if !__has_include("org/allbinary/game/canvas/Processor.h") && __has_include("Processor.h")
#include "Processor.h"
#else
class Processor;
#endif
#if !__has_include("org/allbinary/game/canvas/Paintable.h") && __has_include("Paintable.h")
#include "Paintable.h"
#else
class Paintable;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameGameCanvas: public AllBinaryGameCanvas {

    public: using JavaTwoStep = void;
    public: explicit GDGameGameCanvas(JavaBlank javaBlank);
        
    private: /*final*/int32_t WAIT = {};

    private: const /*final*/int32_t portion = 4;

    private: /*final*/JavaFin<AbeClientInformationInterface*> abeClientInformation = {};

public: GDGameGameCanvas(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager);
public: void javaConstruct(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager);

    /*protected*/ public: virtual void initSpecialPaint();

                //@Throws(Exception.constructor)
            
    public: virtual void mediaInit();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void updateTouch();

                //@Throws(Exception.constructor)
            //@Synchronized

    /*protected*/ public: virtual void initConfigurable(AbeClientInformationInterface* abeClientInformation);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void threadInit();

                //@Throws(Exception.constructor)
            
    public: virtual void buildGameInit(bool isProgress);

                //@Throws(Exception.constructor)
            
    public: virtual void setGameState(GameState* gameState);

    private: /*final*/JavaFin<GamePerformanceInitUpdatePaintable*> gamePerformanceInitUpdatePaintable = {};

    private: /*final*/JavaFin<AllBinaryOrientationSensor*> gyroOrientationSensor = {};

    private: /*final*/JavaFin<AllBinaryOrientationSensor*> accelerometerOrientationSensor = {};

    public: virtual void draw(Graphics* graphics);

    private: JavaVar<TimeDelayHelper*> playerTimeDelayHelper = {};

    private: /*final*/JavaFin<PlayerQueue*> primaryPlayerQueue = {};

    private: /*final*/JavaFin<PlayerQueue*> secondaryPlayerQueue = {};

    private: /*final*/JavaFin<Features*> features = {};

    private: /*final*/JavaFin<GameFeature*> soundGameFeature = {};

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void processGame();

    private: void javaFields();

    /*protected*/ public: virtual void setStartIntermissionPaintable_construct(InitUpdatePaintable* startIntermissionPaintable);

    /*protected*/ public: virtual SensorGameUpdateProcessor* getSensorGameUpdateProcessor_construct();

    /*protected*/ public: virtual int32_t getStartLevel_construct();

    /*protected*/ public: virtual void updateCurrentTouchInputFactory_construct(BaseTouchInput* nextTouchInput);

    /*protected*/ public: virtual bool isRunning_construct();

    /*protected*/ public: virtual bool isInitialized_construct();

    /*protected*/ public: virtual void setWait_construct(int32_t wait);

    /*protected*/ public: virtual void loadState_construct();

    /*protected*/ public: virtual void buildGameInit_construct(bool isProgress);

    /*protected*/ public: virtual void loadResources_construct(int32_t level);

    /*protected*/ public: virtual bool isMainCanvas_construct();

    /*protected*/ public: virtual CommandListener* getCustomCommandListener_construct();

    /*protected*/ public: virtual IntermissionInterface* getStartIntermissionInterface_construct();

    /*protected*/ public: virtual IntermissionInterface* getEndLevelIntermissionInterface_construct();

    /*protected*/ public: virtual void setGameState_construct(GameState* gameState);

    /*protected*/ public: virtual GameState* getGameState_construct();

    /*protected*/ public: virtual void setMainStateProcessor_construct(Processor* mainStateProcessor);

    /*protected*/ public: virtual Processor* getProcessGameProcessor_construct();

    /*protected*/ public: virtual void clear_construct(Graphics* graphics);

    /*protected*/ public: virtual Paintable* getTouchPaintableP_construct();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEGAMECANVAS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMEGAMECANVAS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEGAMECANVAS_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/CommandListener.h>)
#include <javax/microedition/lcdui/CommandListener.h>
#endif
#if __has_include(<javax/microedition/lcdui/Font.h>)
#include <javax/microedition/lcdui/Font.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif

#if __has_include(<org/allbinary/game/init/GDGameStaticInitializerFactory.h>)
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#endif

#if __has_include(<org/allbinary/input/accelerometer/AccelerometerSensorFactory.h>)
#include <org/allbinary/input/accelerometer/AccelerometerSensorFactory.h>
#endif
#if __has_include(<org/allbinary/input/gyro/AllBinaryOrientationSensor.h>)
#include <org/allbinary/input/gyro/AllBinaryOrientationSensor.h>
#endif
#if __has_include(<org/allbinary/input/gyro/GyroSensorFactory.h>)
#include <org/allbinary/input/gyro/GyroSensorFactory.h>
#endif
#if __has_include(<org/allbinary/media/audio/GDGameSoundsFactory.h>)
#include <org/allbinary/media/audio/GDGameSoundsFactory.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.h>)
#include <org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.h>
#endif
#if __has_include(<org/allbinary/game/GameInfo.h>)
#include <org/allbinary/game/GameInfo.h>
#endif
#if __has_include(<org/allbinary/game/GameTypeFactory.h>)
#include <org/allbinary/game/GameTypeFactory.h>
#endif
#if __has_include(<org/allbinary/game/IntermissionFactory.h>)
#include <org/allbinary/game/IntermissionFactory.h>
#endif
#if __has_include(<org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.h>)
#include <org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.h>
#endif

#if __has_include(<org/allbinary/game/configuration/GameSpeed.h>)
#include <org/allbinary/game/configuration/GameSpeed.h>
#endif
#if __has_include(<org/allbinary/game/configuration/event/ChangedGameFeatureListener.h>)
#include <org/allbinary/game/configuration/event/ChangedGameFeatureListener.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/Features.h>)
#include <org/allbinary/game/configuration/feature/Features.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/GameFeature.h>)
#include <org/allbinary/game/configuration/feature/GameFeature.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/GameFeatureFactory.h>)
#include <org/allbinary/game/configuration/feature/GameFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/TouchFeatureFactory.h>)
#include <org/allbinary/game/configuration/feature/TouchFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h>)
#include <org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h>
#endif
#if __has_include(<org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h>)
#include <org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h>
#endif
#if __has_include(<org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h>)
#include <org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h>
#endif
#if __has_include(<org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.h>)
#include <org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/AllBinaryGameLayerManager.h>)
#include <org/allbinary/game/layer/AllBinaryGameLayerManager.h>
#endif
#if __has_include(<org/allbinary/game/layer/PlayerGameInputGameLayer.h>)
#include <org/allbinary/game/layer/PlayerGameInputGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/identification/GroupLayerManagerListener.h>)
#include <org/allbinary/game/layer/identification/GroupLayerManagerListener.h>
#endif
#if __has_include(<org/allbinary/game/score/BasicHighScoresFactory.h>)
#include <org/allbinary/game/score/BasicHighScoresFactory.h>
#endif
#if __has_include(<org/allbinary/game/state/GameState.h>)
#include <org/allbinary/game/state/GameState.h>
#endif
#if __has_include(<org/allbinary/game/tick/OptimizedTickableLayerProcessor.h>)
#include <org/allbinary/game/tick/OptimizedTickableLayerProcessor.h>
#endif
#if __has_include(<org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h>)
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h>
#endif
#if __has_include(<org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h>)
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h>)
#include <org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h>
#endif
#if __has_include(<org/allbinary/graphics/displayable/command/MyCommandsFactory.h>)
#include <org/allbinary/graphics/displayable/command/MyCommandsFactory.h>
#endif
#if __has_include(<org/allbinary/input/motion/button/BaseTouchInput.h>)
#include <org/allbinary/input/motion/button/BaseTouchInput.h>
#endif
#if __has_include(<org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder.h>)
#include <org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder.h>
#endif
#if __has_include(<org/allbinary/input/motion/button/GDGameTouchButtonsBuilder.h>)
#include <org/allbinary/input/motion/button/GDGameTouchButtonsBuilder.h>
#endif
#if __has_include(<org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>)
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>
#endif
#if __has_include(<org/allbinary/media/AllBinaryVibration.h>)
#include <org/allbinary/media/AllBinaryVibration.h>
#endif
#if __has_include(<org/allbinary/media/audio/AllBinaryMediaManager.h>)
#include <org/allbinary/media/audio/AllBinaryMediaManager.h>
#endif
#if __has_include(<org/allbinary/media/audio/PlayerQueue.h>)
#include <org/allbinary/media/audio/PlayerQueue.h>
#endif
#if __has_include(<org/allbinary/media/audio/PrimaryPlayerQueueFactory.h>)
#include <org/allbinary/media/audio/PrimaryPlayerQueueFactory.h>
#endif
#if __has_include(<org/allbinary/media/audio/SecondaryPlayerQueueFactory.h>)
#include <org/allbinary/media/audio/SecondaryPlayerQueueFactory.h>
#endif
#if __has_include(<org/allbinary/time/TimeDelayHelper.h>)
#include <org/allbinary/time/TimeDelayHelper.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDGameSoftwareInfo.h")
#include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/InitUpdatePaintable.h")
#include "org/allbinary/game/canvas/InitUpdatePaintable.h"
#endif
#if __has_include("org/allbinary/game/canvas/SensorGameUpdateProcessor.h")
#include "org/allbinary/game/canvas/SensorGameUpdateProcessor.h"
#endif
#if __has_include("org/allbinary/game/canvas/IntermissionInterface.h")
#include "org/allbinary/game/canvas/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/canvas/Processor.h")
#include "org/allbinary/game/canvas/Processor.h"
#endif
#if __has_include("org/allbinary/game/canvas/Paintable.h")
#include "org/allbinary/game/canvas/Paintable.h"
#endif

        #endif
    
