// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGameGameCanvas.h"
#include "javax/microedition/lcdui/CommandListener.h"
#include "javax/microedition/lcdui/Font.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/init/GDGameStaticInitializerFactory.h"
#include "org/allbinary/input/accelerometer/AccelerometerSensorFactory.h"
#include "org/allbinary/input/gyro/AllBinaryOrientationSensor.h"
#include "org/allbinary/input/gyro/GyroSensorFactory.h"
#include "org/allbinary/media/audio/GDGameSoundsFactory.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.h"
#include "org/allbinary/game/GameInfo.h"
#include "org/allbinary/game/GameTypeFactory.h"
#include "org/allbinary/game/IntermissionFactory.h"
#include "org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.h"
#include "org/allbinary/game/configuration/GameSpeed.h"
#include "org/allbinary/game/configuration/event/ChangedGameFeatureListener.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/configuration/feature/GameFeature.h"
#include "org/allbinary/game/configuration/feature/GameFeatureFactory.h"
#include "org/allbinary/game/configuration/feature/TouchFeatureFactory.h"
#include "org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h"
#include "org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h"
#include "org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.h"
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#include "org/allbinary/game/layer/PlayerGameInputGameLayer.h"
#include "org/allbinary/game/layer/identification/GroupLayerManagerListener.h"
#include "org/allbinary/game/score/BasicHighScoresFactory.h"
#include "org/allbinary/game/state/GameState.h"
#include "org/allbinary/game/tick/OptimizedTickableLayerProcessor.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
#include "org/allbinary/graphics/displayable/command/MyCommandsFactory.h"
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#include "org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder.h"
#include "org/allbinary/input/motion/button/GDGameTouchButtonsBuilder.h"
#include "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h"
#include "org/allbinary/media/AllBinaryVibration.h"
#include "org/allbinary/media/audio/AllBinaryMediaManager.h"
#include "org/allbinary/media/audio/PlayerQueue.h"
#include "org/allbinary/media/audio/PrimaryPlayerQueueFactory.h"
#include "org/allbinary/media/audio/SecondaryPlayerQueueFactory.h"
#include "org/allbinary/time/TimeDelayHelper.h"
#if __has_include("org/allbinary/game/canvas/GDGameSoftwareInfo.h")
#include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
#endif
#if __has_include("org/allbinary/game/configuration/GameSpeed.h")
#include "org/allbinary/game/configuration/GameSpeed.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/GameTypeFactory.h")
#include "org/allbinary/game/GameTypeFactory.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/Features.h")
#include "org/allbinary/game/configuration/feature/Features.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/TouchFeatureFactory.h")
#include "org/allbinary/game/configuration/feature/TouchFeatureFactory.h"
#endif
#if __has_include("org/allbinary/game/configuration/event/ChangedGameFeatureListener.h")
#include "org/allbinary/game/configuration/event/ChangedGameFeatureListener.h"
#endif
#if __has_include("org/allbinary/game/layer/identification/GroupLayerManagerListener.h")
#include "org/allbinary/game/layer/identification/GroupLayerManagerListener.h"
#endif
#if __has_include("org/allbinary/game/configuration/event/ChangedGameFeatureListener.h")
#include "org/allbinary/game/configuration/event/ChangedGameFeatureListener.h"
#endif
#if __has_include("org/allbinary/game/GameInfo.h")
#include "org/allbinary/game/GameInfo.h"
#endif
#if __has_include("javax/microedition/lcdui/CommandListener.h")
#include "javax/microedition/lcdui/CommandListener.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/command/MyCommandsFactory.h")
#include "org/allbinary/graphics/displayable/command/MyCommandsFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/PlayerQueue.h")
#include "org/allbinary/media/audio/PlayerQueue.h"
#endif
#if __has_include("org/allbinary/media/audio/PlayerQueue.h")
#include "org/allbinary/media/audio/PlayerQueue.h"
#endif
#if __has_include("org/allbinary/game/GameInfo.h")
#include "org/allbinary/game/GameInfo.h"
#endif
#if __has_include("org/allbinary/game/GameTypeFactory.h")
#include "org/allbinary/game/GameTypeFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/IntermissionInterface.h")
#include "org/allbinary/game/canvas/IntermissionInterface.h"
#endif
#if __has_include("javax/microedition/lcdui/IntermissionInterface.h")
#include "javax/microedition/lcdui/IntermissionInterface.h"
#endif
#if __has_include("javax/microedition/lcdui/IntermissionInterface.h")
#include "javax/microedition/lcdui/IntermissionInterface.h"
#endif
#if __has_include("javax/microedition/lcdui/IntermissionInterface.h")
#include "javax/microedition/lcdui/IntermissionInterface.h"
#endif
#if __has_include("javax/microedition/lcdui/IntermissionInterface.h")
#include "javax/microedition/lcdui/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/init/IntermissionInterface.h")
#include "org/allbinary/game/init/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/state/IntermissionInterface.h")
#include "org/allbinary/game/state/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/accelerometer/IntermissionInterface.h")
#include "org/allbinary/input/accelerometer/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/gyro/IntermissionInterface.h")
#include "org/allbinary/input/gyro/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/gyro/IntermissionInterface.h")
#include "org/allbinary/input/gyro/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/audio/IntermissionInterface.h")
#include "org/allbinary/media/audio/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/util/IntermissionInterface.h")
#include "org/allbinary/util/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/util/IntermissionInterface.h")
#include "org/allbinary/util/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/logic/string/IntermissionInterface.h")
#include "org/allbinary/logic/string/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/ai/IntermissionInterface.h")
#include "org/allbinary/ai/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/IntermissionInterface.h")
#include "org/allbinary/game/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/IntermissionInterface.h")
#include "org/allbinary/game/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/IntermissionInterface.h")
#include "org/allbinary/game/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/collision/IntermissionInterface.h")
#include "org/allbinary/game/collision/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/combat/canvas/IntermissionInterface.h")
#include "org/allbinary/game/combat/canvas/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/IntermissionInterface.h")
#include "org/allbinary/game/configuration/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/event/IntermissionInterface.h")
#include "org/allbinary/game/configuration/event/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/IntermissionInterface.h")
#include "org/allbinary/game/configuration/feature/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/IntermissionInterface.h")
#include "org/allbinary/game/configuration/feature/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/IntermissionInterface.h")
#include "org/allbinary/game/configuration/feature/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/IntermissionInterface.h")
#include "org/allbinary/game/configuration/feature/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/displayable/canvas/IntermissionInterface.h")
#include "org/allbinary/game/displayable/canvas/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/displayable/canvas/IntermissionInterface.h")
#include "org/allbinary/game/displayable/canvas/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/displayable/canvas/IntermissionInterface.h")
#include "org/allbinary/game/displayable/canvas/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/input/IntermissionInterface.h")
#include "org/allbinary/game/input/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/IntermissionInterface.h")
#include "org/allbinary/game/layer/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/IntermissionInterface.h")
#include "org/allbinary/game/layer/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/identification/IntermissionInterface.h")
#include "org/allbinary/game/layer/identification/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/score/IntermissionInterface.h")
#include "org/allbinary/game/score/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/state/IntermissionInterface.h")
#include "org/allbinary/game/state/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/tick/IntermissionInterface.h")
#include "org/allbinary/game/tick/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/graphics/canvas/transition/progress/IntermissionInterface.h")
#include "org/allbinary/graphics/canvas/transition/progress/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/graphics/canvas/transition/progress/IntermissionInterface.h")
#include "org/allbinary/graphics/canvas/transition/progress/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/graphics/color/IntermissionInterface.h")
#include "org/allbinary/graphics/color/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/IntermissionInterface.h")
#include "org/allbinary/graphics/displayable/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/command/IntermissionInterface.h")
#include "org/allbinary/graphics/displayable/command/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/motion/button/IntermissionInterface.h")
#include "org/allbinary/input/motion/button/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/motion/button/IntermissionInterface.h")
#include "org/allbinary/input/motion/button/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/motion/button/IntermissionInterface.h")
#include "org/allbinary/input/motion/button/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/IntermissionInterface.h")
#include "org/allbinary/logic/system/security/licensing/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/IntermissionInterface.h")
#include "org/allbinary/media/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/audio/IntermissionInterface.h")
#include "org/allbinary/media/audio/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/audio/IntermissionInterface.h")
#include "org/allbinary/media/audio/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/audio/IntermissionInterface.h")
#include "org/allbinary/media/audio/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/audio/IntermissionInterface.h")
#include "org/allbinary/media/audio/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/time/IntermissionInterface.h")
#include "org/allbinary/time/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/IntermissionInterface.h")
#include "org/allbinary/game/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/canvas/IntermissionInterface.h")
#include "org/allbinary/game/canvas/IntermissionInterface.h"
#endif
#if __has_include("javax/microedition/lcdui/IntermissionInterface.h")
#include "javax/microedition/lcdui/IntermissionInterface.h"
#endif
#if __has_include("javax/microedition/lcdui/IntermissionInterface.h")
#include "javax/microedition/lcdui/IntermissionInterface.h"
#endif
#if __has_include("javax/microedition/lcdui/IntermissionInterface.h")
#include "javax/microedition/lcdui/IntermissionInterface.h"
#endif
#if __has_include("javax/microedition/lcdui/IntermissionInterface.h")
#include "javax/microedition/lcdui/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/init/IntermissionInterface.h")
#include "org/allbinary/game/init/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/state/IntermissionInterface.h")
#include "org/allbinary/game/state/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/accelerometer/IntermissionInterface.h")
#include "org/allbinary/input/accelerometer/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/gyro/IntermissionInterface.h")
#include "org/allbinary/input/gyro/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/gyro/IntermissionInterface.h")
#include "org/allbinary/input/gyro/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/audio/IntermissionInterface.h")
#include "org/allbinary/media/audio/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/util/IntermissionInterface.h")
#include "org/allbinary/util/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/util/IntermissionInterface.h")
#include "org/allbinary/util/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/logic/string/IntermissionInterface.h")
#include "org/allbinary/logic/string/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/ai/IntermissionInterface.h")
#include "org/allbinary/ai/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/IntermissionInterface.h")
#include "org/allbinary/game/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/IntermissionInterface.h")
#include "org/allbinary/game/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/IntermissionInterface.h")
#include "org/allbinary/game/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/collision/IntermissionInterface.h")
#include "org/allbinary/game/collision/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/combat/canvas/IntermissionInterface.h")
#include "org/allbinary/game/combat/canvas/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/IntermissionInterface.h")
#include "org/allbinary/game/configuration/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/event/IntermissionInterface.h")
#include "org/allbinary/game/configuration/event/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/IntermissionInterface.h")
#include "org/allbinary/game/configuration/feature/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/IntermissionInterface.h")
#include "org/allbinary/game/configuration/feature/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/IntermissionInterface.h")
#include "org/allbinary/game/configuration/feature/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/IntermissionInterface.h")
#include "org/allbinary/game/configuration/feature/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/displayable/canvas/IntermissionInterface.h")
#include "org/allbinary/game/displayable/canvas/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/displayable/canvas/IntermissionInterface.h")
#include "org/allbinary/game/displayable/canvas/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/displayable/canvas/IntermissionInterface.h")
#include "org/allbinary/game/displayable/canvas/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/input/IntermissionInterface.h")
#include "org/allbinary/game/input/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/IntermissionInterface.h")
#include "org/allbinary/game/layer/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/IntermissionInterface.h")
#include "org/allbinary/game/layer/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/identification/IntermissionInterface.h")
#include "org/allbinary/game/layer/identification/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/score/IntermissionInterface.h")
#include "org/allbinary/game/score/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/state/IntermissionInterface.h")
#include "org/allbinary/game/state/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/tick/IntermissionInterface.h")
#include "org/allbinary/game/tick/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/graphics/canvas/transition/progress/IntermissionInterface.h")
#include "org/allbinary/graphics/canvas/transition/progress/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/graphics/canvas/transition/progress/IntermissionInterface.h")
#include "org/allbinary/graphics/canvas/transition/progress/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/graphics/color/IntermissionInterface.h")
#include "org/allbinary/graphics/color/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/IntermissionInterface.h")
#include "org/allbinary/graphics/displayable/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/command/IntermissionInterface.h")
#include "org/allbinary/graphics/displayable/command/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/motion/button/IntermissionInterface.h")
#include "org/allbinary/input/motion/button/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/motion/button/IntermissionInterface.h")
#include "org/allbinary/input/motion/button/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/input/motion/button/IntermissionInterface.h")
#include "org/allbinary/input/motion/button/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/IntermissionInterface.h")
#include "org/allbinary/logic/system/security/licensing/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/IntermissionInterface.h")
#include "org/allbinary/media/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/audio/IntermissionInterface.h")
#include "org/allbinary/media/audio/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/audio/IntermissionInterface.h")
#include "org/allbinary/media/audio/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/audio/IntermissionInterface.h")
#include "org/allbinary/media/audio/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/media/audio/IntermissionInterface.h")
#include "org/allbinary/media/audio/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/time/IntermissionInterface.h")
#include "org/allbinary/time/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/game/IntermissionInterface.h")
#include "org/allbinary/game/IntermissionInterface.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h")
#include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
#endif
#if __has_include("org/allbinary/game/canvas/Paintable.h")
#include "org/allbinary/game/canvas/Paintable.h"
#endif
#if __has_include("javax/microedition/lcdui/Paintable.h")
#include "javax/microedition/lcdui/Paintable.h"
#endif
#if __has_include("javax/microedition/lcdui/Paintable.h")
#include "javax/microedition/lcdui/Paintable.h"
#endif
#if __has_include("javax/microedition/lcdui/Paintable.h")
#include "javax/microedition/lcdui/Paintable.h"
#endif
#if __has_include("javax/microedition/lcdui/Paintable.h")
#include "javax/microedition/lcdui/Paintable.h"
#endif
#if __has_include("org/allbinary/game/init/Paintable.h")
#include "org/allbinary/game/init/Paintable.h"
#endif
#if __has_include("org/allbinary/game/state/Paintable.h")
#include "org/allbinary/game/state/Paintable.h"
#endif
#if __has_include("org/allbinary/input/accelerometer/Paintable.h")
#include "org/allbinary/input/accelerometer/Paintable.h"
#endif
#if __has_include("org/allbinary/input/gyro/Paintable.h")
#include "org/allbinary/input/gyro/Paintable.h"
#endif
#if __has_include("org/allbinary/input/gyro/Paintable.h")
#include "org/allbinary/input/gyro/Paintable.h"
#endif
#if __has_include("org/allbinary/media/audio/Paintable.h")
#include "org/allbinary/media/audio/Paintable.h"
#endif
#if __has_include("org/allbinary/util/Paintable.h")
#include "org/allbinary/util/Paintable.h"
#endif
#if __has_include("org/allbinary/util/Paintable.h")
#include "org/allbinary/util/Paintable.h"
#endif
#if __has_include("org/allbinary/logic/string/Paintable.h")
#include "org/allbinary/logic/string/Paintable.h"
#endif
#if __has_include("org/allbinary/ai/Paintable.h")
#include "org/allbinary/ai/Paintable.h"
#endif
#if __has_include("org/allbinary/game/Paintable.h")
#include "org/allbinary/game/Paintable.h"
#endif
#if __has_include("org/allbinary/game/Paintable.h")
#include "org/allbinary/game/Paintable.h"
#endif
#if __has_include("org/allbinary/game/Paintable.h")
#include "org/allbinary/game/Paintable.h"
#endif
#if __has_include("org/allbinary/game/collision/Paintable.h")
#include "org/allbinary/game/collision/Paintable.h"
#endif
#if __has_include("org/allbinary/game/combat/canvas/Paintable.h")
#include "org/allbinary/game/combat/canvas/Paintable.h"
#endif
#if __has_include("org/allbinary/game/configuration/Paintable.h")
#include "org/allbinary/game/configuration/Paintable.h"
#endif
#if __has_include("org/allbinary/game/configuration/event/Paintable.h")
#include "org/allbinary/game/configuration/event/Paintable.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/Paintable.h")
#include "org/allbinary/game/configuration/feature/Paintable.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/Paintable.h")
#include "org/allbinary/game/configuration/feature/Paintable.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/Paintable.h")
#include "org/allbinary/game/configuration/feature/Paintable.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/Paintable.h")
#include "org/allbinary/game/configuration/feature/Paintable.h"
#endif
#if __has_include("org/allbinary/game/displayable/canvas/Paintable.h")
#include "org/allbinary/game/displayable/canvas/Paintable.h"
#endif
#if __has_include("org/allbinary/game/displayable/canvas/Paintable.h")
#include "org/allbinary/game/displayable/canvas/Paintable.h"
#endif
#if __has_include("org/allbinary/game/displayable/canvas/Paintable.h")
#include "org/allbinary/game/displayable/canvas/Paintable.h"
#endif
#if __has_include("org/allbinary/game/input/Paintable.h")
#include "org/allbinary/game/input/Paintable.h"
#endif
#if __has_include("org/allbinary/game/layer/Paintable.h")
#include "org/allbinary/game/layer/Paintable.h"
#endif
#if __has_include("org/allbinary/game/layer/Paintable.h")
#include "org/allbinary/game/layer/Paintable.h"
#endif
#if __has_include("org/allbinary/game/layer/identification/Paintable.h")
#include "org/allbinary/game/layer/identification/Paintable.h"
#endif
#if __has_include("org/allbinary/game/score/Paintable.h")
#include "org/allbinary/game/score/Paintable.h"
#endif
#if __has_include("org/allbinary/game/state/Paintable.h")
#include "org/allbinary/game/state/Paintable.h"
#endif
#if __has_include("org/allbinary/game/tick/Paintable.h")
#include "org/allbinary/game/tick/Paintable.h"
#endif
#if __has_include("org/allbinary/graphics/canvas/transition/progress/Paintable.h")
#include "org/allbinary/graphics/canvas/transition/progress/Paintable.h"
#endif
#if __has_include("org/allbinary/graphics/canvas/transition/progress/Paintable.h")
#include "org/allbinary/graphics/canvas/transition/progress/Paintable.h"
#endif
#if __has_include("org/allbinary/graphics/color/Paintable.h")
#include "org/allbinary/graphics/color/Paintable.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/Paintable.h")
#include "org/allbinary/graphics/displayable/Paintable.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/command/Paintable.h")
#include "org/allbinary/graphics/displayable/command/Paintable.h"
#endif
#if __has_include("org/allbinary/input/motion/button/Paintable.h")
#include "org/allbinary/input/motion/button/Paintable.h"
#endif
#if __has_include("org/allbinary/input/motion/button/Paintable.h")
#include "org/allbinary/input/motion/button/Paintable.h"
#endif
#if __has_include("org/allbinary/input/motion/button/Paintable.h")
#include "org/allbinary/input/motion/button/Paintable.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Paintable.h")
#include "org/allbinary/logic/system/security/licensing/Paintable.h"
#endif
#if __has_include("org/allbinary/media/Paintable.h")
#include "org/allbinary/media/Paintable.h"
#endif
#if __has_include("org/allbinary/media/audio/Paintable.h")
#include "org/allbinary/media/audio/Paintable.h"
#endif
#if __has_include("org/allbinary/media/audio/Paintable.h")
#include "org/allbinary/media/audio/Paintable.h"
#endif
#if __has_include("org/allbinary/media/audio/Paintable.h")
#include "org/allbinary/media/audio/Paintable.h"
#endif
#if __has_include("org/allbinary/media/audio/Paintable.h")
#include "org/allbinary/media/audio/Paintable.h"
#endif
#if __has_include("org/allbinary/time/Paintable.h")
#include "org/allbinary/time/Paintable.h"
#endif
#if __has_include("org/allbinary/graphics/paint/Paintable.h")
#include "org/allbinary/graphics/paint/Paintable.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/GameFeatureFactory.h")
#include "org/allbinary/game/configuration/feature/GameFeatureFactory.h"
#endif


typedef struct GDStartIntermissionPaintable GDStartIntermissionPaintable;
struct GDStartIntermissionPaintable {
    StartIntermissionPaintable base;
};


GDStartIntermissionPaintable* GDStartIntermissionPaintable_new(AllBinaryGameCanvas* combatGameCanvas);
        
void GDStartIntermissionPaintable_init(GDStartIntermissionPaintable* this, AllBinaryGameCanvas* combatGameCanvas);
#define GDStartIntermissionPaintable_new1 GDStartIntermissionPaintable_new
#define GDStartIntermissionPaintable_init1 GDStartIntermissionPaintable_init
#ifndef GDStartIntermissionPaintable_updateMeasurement
#define GDStartIntermissionPaintable_updateMeasurement StartIntermissionPaintable_updateMeasurement
#endif
#ifndef GDStartIntermissionPaintable_paint
#define GDStartIntermissionPaintable_paint StartIntermissionPaintable_paint
#endif
#ifndef GDStartIntermissionPaintable_update
#define GDStartIntermissionPaintable_update StartIntermissionPaintable_update
#endif
#ifndef GDStartIntermissionPaintable_setBasicColorP
#define GDStartIntermissionPaintable_setBasicColorP StartIntermissionPaintable_setBasicColorP
#endif
#ifndef GDStartIntermissionPaintable_getBasicColorP
#define GDStartIntermissionPaintable_getBasicColorP StartIntermissionPaintable_getBasicColorP
#endif
#ifndef GDStartIntermissionPaintable_update
#define GDStartIntermissionPaintable_update InitUpdatePaintable_update
#endif
#ifndef GDStartIntermissionPaintable_setBasicColorP
#define GDStartIntermissionPaintable_setBasicColorP Paintable_setBasicColorP
#endif
#ifndef GDStartIntermissionPaintable_paint
#define GDStartIntermissionPaintable_paint Paintable_paint
#endif
#ifndef GDStartIntermissionPaintable_paintThreed
#define GDStartIntermissionPaintable_paintThreed Paintable_paintThreed
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDStartIntermissionPaintable_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDStartIntermissionPaintable_register(void);












void GDGameGameCanvas_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameGameCanvas_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameGameCanvas", "AllBinaryGameCanvas");
    java_register_method("GDGameGameCanvas", "initSpecialPaint", (void*) GDGameGameCanvas_initSpecialPaint);
    java_register_method("GDGameGameCanvas", "initSpecialPaint()", (void*) GDGameGameCanvas_initSpecialPaint);
    java_register_method("GDGameGameCanvas", "initSpecialPaint@1", (void*) GDGameGameCanvas_initSpecialPaint);
    java_register_method("GDGameGameCanvas", "mediaInit", (void*) GDGameGameCanvas_mediaInit);
    java_register_method("GDGameGameCanvas", "mediaInit()", (void*) GDGameGameCanvas_mediaInit);
    java_register_method("GDGameGameCanvas", "mediaInit@1", (void*) GDGameGameCanvas_mediaInit);
    java_register_method("GDGameGameCanvas", "updateTouch", (void*) GDGameGameCanvas_updateTouch);
    java_register_method("GDGameGameCanvas", "updateTouch()", (void*) GDGameGameCanvas_updateTouch);
    java_register_method("GDGameGameCanvas", "updateTouch@1", (void*) GDGameGameCanvas_updateTouch);
    java_register_method("GDGameGameCanvas", "initConfigurable", (void*) GDGameGameCanvas_initConfigurable);
    java_register_method("GDGameGameCanvas", "initConfigurable(AbeClientInformationInterface|)", (void*) GDGameGameCanvas_initConfigurable);
    java_register_method("GDGameGameCanvas", "initConfigurable@2", (void*) GDGameGameCanvas_initConfigurable);
    java_register_method("GDGameGameCanvas", "threadInit", (void*) GDGameGameCanvas_threadInit);
    java_register_method("GDGameGameCanvas", "threadInit()", (void*) GDGameGameCanvas_threadInit);
    java_register_method("GDGameGameCanvas", "threadInit@1", (void*) GDGameGameCanvas_threadInit);
    java_register_method("GDGameGameCanvas", "buildGameInit", (void*) GDGameGameCanvas_buildGameInit);
    java_register_method("GDGameGameCanvas", "buildGameInit(boolean|)", (void*) GDGameGameCanvas_buildGameInit);
    java_register_method("GDGameGameCanvas", "buildGameInit@2", (void*) GDGameGameCanvas_buildGameInit);
    java_register_method("GDGameGameCanvas", "setGameState", (void*) GDGameGameCanvas_setGameState);
    java_register_method("GDGameGameCanvas", "setGameState(GameState|)", (void*) GDGameGameCanvas_setGameState);
    java_register_method("GDGameGameCanvas", "setGameState@2", (void*) GDGameGameCanvas_setGameState);
    java_register_method("GDGameGameCanvas", "draw", (void*) GDGameGameCanvas_draw);
    java_register_method("GDGameGameCanvas", "draw(Graphics|)", (void*) GDGameGameCanvas_draw);
    java_register_method("GDGameGameCanvas", "draw@2", (void*) GDGameGameCanvas_draw);
    java_register_method("GDGameGameCanvas", "processGame", (void*) GDGameGameCanvas_processGame);
    java_register_method("GDGameGameCanvas", "processGame()", (void*) GDGameGameCanvas_processGame);
    java_register_method("GDGameGameCanvas", "processGame@1", (void*) GDGameGameCanvas_processGame);
}

static void GDGameGameCanvas_initFields(GDGameGameCanvas* this) {
    this->WAIT = ({ void* c23_receiver = (void*) (GameSpeed_getInstance()); ((typeof(&GameSpeed_getDelay)) java_virtual_method(c23_receiver, "getDelay", "getDelay()", (void*) &GameSpeed_getDelay))(c23_receiver); });
    this->portion = 4;
    
    this->gamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable_new();
    this->gyroOrientationSensor = GyroSensorFactory_getInstance();
    this->accelerometerOrientationSensor = AccelerometerSensorFactory_getInstance();
    this->playerTimeDelayHelper = TimeDelayHelper_new(2000);
    this->primaryPlayerQueue = PrimaryPlayerQueueFactory_getInstance();
    this->secondaryPlayerQueue = SecondaryPlayerQueueFactory_getInstance();
    this->features = Features_getInstance();
    this->soundGameFeature = GameFeatureFactory_getInstance()->SOUND;
}


void GDGameGameCanvas_init(GDGameGameCanvas* this, AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager) {
    GDGameGameCanvas_register();
    GDGameGameCanvas_staticInit();
        AllBinaryGameCanvas_init(&this->base, commandListener, allBinaryGameLayerManager, BasicHighScoresFactory_new(abeClientInformation, GDGameSoftwareInfo_getInstance()), GDGameStaticInitializerFactory_new(), false);
        GDGameGameCanvas_initFields(this);
        this->abeClientInformation = abeClientInformation;
}

GDGameGameCanvas* GDGameGameCanvas_new(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager) {
    GDGameGameCanvas* this = java_object_alloc(sizeof(GDGameGameCanvas), "GDGameGameCanvas");
    GDGameGameCanvas_init(this, abeClientInformation, commandListener, allBinaryGameLayerManager);
    return this;
}


void GDGameGameCanvas_initSpecialPaint(GDGameGameCanvas* this) {
        AllBinaryGameCanvas_initSpecialPaint((&this->base));
        /* Java local class GDStartIntermissionPaintable: at file scope */
        ((typeof(&AllBinaryGameCanvas_setStartIntermissionPaintable)) java_virtual_method(this, "setStartIntermissionPaintable", "setStartIntermissionPaintable(InitUpdatePaintable|)", (void*) &AllBinaryGameCanvas_setStartIntermissionPaintable))((void*) this, GDStartIntermissionPaintable_new(this));
}


// throws Exception
void GDGameGameCanvas_mediaInit(GDGameGameCanvas* this) {
        ({ void* c23_receiver = (void*) (this->base.base.base.logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, this->base.base.base.commonStrings->START, this, "mediaInit"); });
        AllBinaryMediaManager_initMethod(GDGameSoundsFactory_getInstance());
}


// throws Exception
void GDGameGameCanvas_updateTouch(GDGameGameCanvas* this) {
        GameInfo* gameInfo = ({ void* c23_receiver = (void*) (this->base.gameLayerManager); ((typeof(&AllBinaryGameLayerManager_getGameInfo)) java_virtual_method(c23_receiver, "getGameInfo", "getGameInfo()", (void*) &AllBinaryGameLayerManager_getGameInfo))(c23_receiver); });
        if (({ void* c23_receiver = (void*) (gameInfo); ((typeof(&GameInfo_getGameType)) java_virtual_method(c23_receiver, "getGameType", "getGameType()", (void*) &GameInfo_getGameType))(c23_receiver); }) != GameTypeFactory_getInstance()->BOT) {
            BaseTouchInput* nextTouchInputFactory = GDGameTouchButtonsBuilder_getInstance(((typeof(&AllBinaryGameCanvas_getSensorGameUpdateProcessor)) java_virtual_method(this, "getSensorGameUpdateProcessor", "getSensorGameUpdateProcessor()", (void*) &AllBinaryGameCanvas_getSensorGameUpdateProcessor))((void*) this));
            if (({ void* c23_receiver = (void*) (Features_getInstance()); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, TouchFeatureFactory_getInstance()->AUTO_HIDE_SHOW_SCREEN_BUTTONS); })) {
                if (({ void* c23_receiver = (void*) (gameInfo); ((typeof(&GameInfo_getCurrentLevel)) java_virtual_method(c23_receiver, "getCurrentLevel", "getCurrentLevel()", (void*) &GameInfo_getCurrentLevel))(c23_receiver); }) - ((typeof(&AllBinaryGameCanvas_getStartLevel)) java_virtual_method(this, "getStartLevel", "getStartLevel()", (void*) &AllBinaryGameCanvas_getStartLevel))((void*) this) >= 1) {
                    nextTouchInputFactory = GDGameNeededTouchButtonsBuilder_getInstance(((typeof(&AllBinaryGameCanvas_getSensorGameUpdateProcessor)) java_virtual_method(this, "getSensorGameUpdateProcessor", "getSensorGameUpdateProcessor()", (void*) &AllBinaryGameCanvas_getSensorGameUpdateProcessor))((void*) this));
                }
            }
            ((typeof(&AllBinaryGameCanvas_updateCurrentTouchInputFactory)) java_virtual_method(this, "updateCurrentTouchInputFactory", "updateCurrentTouchInputFactory(BaseTouchInput|)", (void*) &AllBinaryGameCanvas_updateCurrentTouchInputFactory))((void*) this, nextTouchInputFactory);
        }
}


// throws Exception
// synchronized
void GDGameGameCanvas_initConfigurable(GDGameGameCanvas* this, AbeClientInformationInterface* abeClientInformation) {
        JAVA_TRY_NAMED(c23_frame_N85018) {
            ProgressCanvas* progressCanvas = ProgressCanvasFactory_getInstance();
            if (({ void* c23_receiver = (void*) (ChangedGameFeatureListener_getInstance()); ((typeof(&BaseChangedGameFeatureListener_isChanged)) java_virtual_method(c23_receiver, "isChanged", "isChanged()", (void*) &BaseChangedGameFeatureListener_isChanged))(c23_receiver); })) {
                AllBinaryGameCanvas_initConfigurable((&this->base), abeClientInformation);
                ({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, this->portion, "Group Manager"); });
                ({ void* c23_receiver = (void*) (GroupLayerManagerListener_getInstance()); ((typeof(&GroupLayerManagerListener_initMethod)) java_virtual_method(c23_receiver, "init", "init(int|)", (void*) &GroupLayerManagerListener_initMethod))(c23_receiver, 3); });
                AllBinaryVibration_initMethod();
                ({ void* c23_receiver = (void*) (ChangedGameFeatureListener_getInstance()); ((typeof(&BaseChangedGameFeatureListener_setChanged)) java_virtual_method(c23_receiver, "setChanged", "setChanged(boolean|)", (void*) &BaseChangedGameFeatureListener_setChanged))(c23_receiver, false); });
                if (!((typeof(&RunnableCanvas_isRunning)) java_virtual_method(this, "isRunning", "isRunning()", (void*) &RunnableCanvas_isRunning))((void*) this)) {
                    return;
                }
            } else {
                ({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, 4, "Skipping Configurable"); });
            }
        } JAVA_CATCH(Exception, e) {
            ({ void* c23_receiver = (void*) (this->base.base.base.logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, this->base.base.base.commonStrings->EXCEPTION, this, "initConfigurable", e); });
        } JAVA_END_TRY;
}


// throws Exception
void GDGameGameCanvas_threadInit(GDGameGameCanvas* this) {
        JAVA_TRY_NAMED(c23_frame_N85509) {
            int32_t portion = 60;
            AllBinaryGameCanvas_initApp((&this->base), this->abeClientInformation);
            if (!((typeof(&RunnableCanvas_isRunning)) java_virtual_method(this, "isRunning", "isRunning()", (void*) &RunnableCanvas_isRunning))((void*) this)) {
                return;
            }
            if (!((typeof(&AllBinaryGameCanvas_isInitialized)) java_virtual_method(this, "isInitialized", "isInitialized()", (void*) &AllBinaryGameCanvas_isInitialized))((void*) this)) {
                if (!((typeof(&RunnableCanvas_isRunning)) java_virtual_method(this, "isRunning", "isRunning()", (void*) &RunnableCanvas_isRunning))((void*) this)) {
                    return;
                }
                ProgressCanvas* progressCanvas = ProgressCanvasFactory_getInstance();
                ({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, this->portion, "Main Processors"); });
                ((typeof(&RunnableCanvas_setWait)) java_virtual_method(this, "setWait", "setWait(int|)", (void*) &RunnableCanvas_setWait))((void*) this, this->WAIT);
                ((typeof(&AllBinaryGameCanvas_loadState)) java_virtual_method(this, "loadState", "loadState()", (void*) &AllBinaryGameCanvas_loadState))((void*) this);
                BasicArrayList* list = BasicArrayListD_new();
                Features* features = Features_getInstance();
                GameFeatureFactory* gameFeatureFactory = GameFeatureFactory_getInstance();
                if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, gameFeatureFactory->ARTIFICIAL_INTELLEGENCE_PROCESSOR); })) {
                    ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_new()); });
                }
                if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, gameFeatureFactory->GAME_INPUT_LAYER_PROCESSOR); })) {
                    ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, OptimizedGameInputLayerProcessorForCollidableLayer_new()); });
                }
                if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, gameFeatureFactory->COLLIDABLE_INTERFACE_LAYER_PROCESSOR); })) {
                    ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_new()); });
                }
                if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, gameFeatureFactory->TICKABLE_LAYER_PROCESSOR); })) {
                    ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, OptimizedTickableLayerProcessor_new()); });
                }
                ({ void* c23_receiver = (void*) (this->base.gameLayerManager); ((typeof(&AllBinaryGameLayerManager_setLayerProcessorList)) java_virtual_method(c23_receiver, "setLayerProcessorList", "setLayerProcessorList(BasicArrayList|)", (void*) &AllBinaryGameLayerManager_setLayerProcessorList))(c23_receiver, list); });
                ({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, this->portion, "Initializing Game"); });
            }
            ((typeof(&GDGameGameCanvas_buildGameInit)) java_virtual_method(this, "buildGameInit", "buildGameInit(boolean|)", (void*) &GDGameGameCanvas_buildGameInit))(this, false);
        } JAVA_CATCH(Exception, e) {
            ({ void* c23_receiver = (void*) (this->base.base.base.logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, this->base.base.base.commonStrings->EXCEPTION, this, "_init", e); });
        } JAVA_END_TRY;
}


// throws Exception
void GDGameGameCanvas_buildGameInit(GDGameGameCanvas* this, bool isProgress) {
        ((typeof(&AllBinaryGameCanvas_loadResources)) java_virtual_method(this, "loadResources", "loadResources(int|)", (void*) &AllBinaryGameCanvas_loadResources))((void*) this, ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->base.gameLayerManager); ((typeof(&AllBinaryGameLayerManager_getGameInfo)) java_virtual_method(c23_receiver, "getGameInfo", "getGameInfo()", (void*) &AllBinaryGameLayerManager_getGameInfo))(c23_receiver); })); ((typeof(&GameInfo_getCurrentLevel)) java_virtual_method(c23_receiver, "getCurrentLevel", "getCurrentLevel()", (void*) &GameInfo_getCurrentLevel))(c23_receiver); }));
        ProgressCanvas* progressCanvas = ProgressCanvasFactory_getInstance();
        int32_t portion = 30;
        if (isProgress && ((typeof(&RunnableCanvas_isMainCanvas)) java_virtual_method(this, "isMainCanvas", "isMainCanvas()", (void*) &RunnableCanvas_isMainCanvas))((void*) this)) {
            ({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_start)) java_virtual_method(c23_receiver, "start", "start()", (void*) &ProgressCanvas_start))(c23_receiver); });
            CommandListener_commandAction(((typeof(&MyCanvas_getCustomCommandListener)) java_virtual_method(this, "getCustomCommandListener", "getCustomCommandListener()", (void*) &MyCanvas_getCustomCommandListener))((void*) this), MyCommandsFactory_getInstance()->SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        ({ void* c23_receiver = (void*) (PrimaryPlayerQueueFactory_getInstance()); ((typeof(&PlayerQueue_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &PlayerQueue_clear))(c23_receiver); });
        ({ void* c23_receiver = (void*) (SecondaryPlayerQueueFactory_getInstance()); ((typeof(&PlayerQueue_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &PlayerQueue_clear))(c23_receiver); });
        ({ void* c23_receiver = (void*) (this->base.gameLayerManager); ((typeof(&AllBinaryLayerManager_cleanup)) java_virtual_method(c23_receiver, "cleanup", "cleanup()", (void*) &AllBinaryLayerManager_cleanup))(c23_receiver); });
        if (!((typeof(&RunnableCanvas_isRunning)) java_virtual_method(this, "isRunning", "isRunning()", (void*) &RunnableCanvas_isRunning))((void*) this)) {
            return;
        }
        ({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, this->portion, "Building Game Level"); });
        ({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, this->portion, "Set Background"); });
        if (!((typeof(&RunnableCanvas_isRunning)) java_virtual_method(this, "isRunning", "isRunning()", (void*) &RunnableCanvas_isRunning))((void*) this)) {
            return;
        }
        ({ void* c23_receiver = (void*) (this->base.gameLayerManager); ((typeof(&AllBinaryLayerManager_append)) java_virtual_method(c23_receiver, "append", "append(AllBinaryLayer|)", (void*) &AllBinaryLayerManager_append))(c23_receiver, PlayerGameInputGameLayer_new(0)); });
        ({ void* c23_receiver = (void*) (progressCanvas); ((typeof(&ProgressCanvas_addNormalPortion)) java_virtual_method(c23_receiver, "addNormalPortion", "addNormalPortion(int|String|)", (void*) &ProgressCanvas_addNormalPortion))(c23_receiver, this->portion, "Ending Custom Build"); });
        if (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (this->base.gameLayerManager); ((typeof(&AllBinaryGameLayerManager_getGameInfo)) java_virtual_method(c23_receiver, "getGameInfo", "getGameInfo()", (void*) &AllBinaryGameLayerManager_getGameInfo))(c23_receiver); })); ((typeof(&GameInfo_getGameType)) java_virtual_method(c23_receiver, "getGameType", "getGameType()", (void*) &GameInfo_getGameType))(c23_receiver); }) != GameTypeFactory_getInstance()->BOT) {
        }
        AllBinaryGameCanvas_buildGame((&this->base), this->portion);
        IntermissionInterface_setEnabled(((typeof(&AllBinaryGameCanvas_getStartIntermissionInterface)) java_virtual_method(this, "getStartIntermissionInterface", "getStartIntermissionInterface()", (void*) &AllBinaryGameCanvas_getStartIntermissionInterface))((void*) this), true);
        IntermissionInterface_setEnabled(((typeof(&AllBinaryGameCanvas_getEndLevelIntermissionInterface)) java_virtual_method(this, "getEndLevelIntermissionInterface", "getEndLevelIntermissionInterface()", (void*) &AllBinaryGameCanvas_getEndLevelIntermissionInterface))((void*) this), false);
        ((typeof(&GDGameGameCanvas_setGameState)) java_virtual_method(this, "setGameState", "setGameState(GameState|)", (void*) &GDGameGameCanvas_setGameState))(this, this->base.gameStateFactory->PLAYING_GAME_STATE);
}


// throws Exception
void GDGameGameCanvas_setGameState(GDGameGameCanvas* this, GameState* gameState) {
        AllBinaryGameCanvas_setGameState((&this->base), gameState);
        IntermissionFactory* intermissionFactory = IntermissionFactory_getInstance();
        if (((typeof(&AllBinaryGameCanvas_getGameState)) java_virtual_method(this, "getGameState", "getGameState()", (void*) &AllBinaryGameCanvas_getGameState))((void*) this) == this->base.gameStateFactory->PLAYING_GAME_STATE) {
            ((typeof(&AllBinaryGameCanvas_setMainStateProcessor)) java_virtual_method(this, "setMainStateProcessor", "setMainStateProcessor(Processor|)", (void*) &AllBinaryGameCanvas_setMainStateProcessor))((void*) this, ((typeof(&AllBinaryGameCanvas_getProcessGameProcessor)) java_virtual_method(this, "getProcessGameProcessor", "getProcessGameProcessor()", (void*) &AllBinaryGameCanvas_getProcessGameProcessor))((void*) this));
        } else if (((typeof(&AllBinaryGameCanvas_getGameState)) java_virtual_method(this, "getGameState", "getGameState()", (void*) &AllBinaryGameCanvas_getGameState))((void*) this) == intermissionFactory->WAIT_LEVEL_INTERMISSION_GAME_STATE || ((typeof(&AllBinaryGameCanvas_getGameState)) java_virtual_method(this, "getGameState", "getGameState()", (void*) &AllBinaryGameCanvas_getGameState))((void*) this) == intermissionFactory->SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || ((typeof(&AllBinaryGameCanvas_getGameState)) java_virtual_method(this, "getGameState", "getGameState()", (void*) &AllBinaryGameCanvas_getGameState))((void*) this) == intermissionFactory->SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            ((typeof(&AllBinaryGameCanvas_setMainStateProcessor)) java_virtual_method(this, "setMainStateProcessor", "setMainStateProcessor(Processor|)", (void*) &AllBinaryGameCanvas_setMainStateProcessor))((void*) this, ((typeof(&AllBinaryGameCanvas_getProcessGameProcessor)) java_virtual_method(this, "getProcessGameProcessor", "getProcessGameProcessor()", (void*) &AllBinaryGameCanvas_getProcessGameProcessor))((void*) this));
        }
}


void GDGameGameCanvas_draw(GDGameGameCanvas* this, Graphics* graphics) {
        ((typeof(&AllBinaryGameCanvas_clear)) java_virtual_method(this, "clear", "clear(Graphics|)", (void*) &AllBinaryGameCanvas_clear))((void*) this, graphics);
        ({ void* c23_receiver = (void*) (this->base.basicSetColorUtil); ((typeof(&BasicColorSetUtil_setBasicColorP)) java_virtual_method(c23_receiver, "setBasicColorP", "setBasicColorP(Graphics|BasicColor|)", (void*) &BasicColorSetUtil_setBasicColorP))(c23_receiver, graphics, ({ void* c23_receiver = (void*) (this->base.gameLayerManager); ((typeof(&AllBinaryGameLayerManager_getForegroundBasicColor)) java_virtual_method(c23_receiver, "getForegroundBasicColor", "getForegroundBasicColor()", (void*) &AllBinaryGameLayerManager_getForegroundBasicColor))(c23_receiver); })); });
        ({ void* c23_receiver = (void*) (this->base.gameLayerManager); ((typeof(&LayerManager_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|int|int|)", (void*) &LayerManager_paint))(c23_receiver, graphics, 0, 0); });
        ({ void* c23_receiver = (void*) (this->base.nonBotPaintable); ((typeof(&Paintable_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|)", (void*) &Paintable_paint))(c23_receiver, graphics); });
        ({ void* c23_receiver = (void*) (this->base.gameSpecificPaintable); ((typeof(&Paintable_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|)", (void*) &Paintable_paint))(c23_receiver, graphics); });
        ({ void* c23_receiver = (void*) (this->gamePerformanceInitUpdatePaintable); ((typeof(&GamePerformanceInitUpdatePaintable_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|)", (void*) &GamePerformanceInitUpdatePaintable_paint))(c23_receiver, graphics); });
        ({ void* c23_receiver = (void*) (this->base.touchPaintable); ((typeof(&Paintable_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|)", (void*) &Paintable_paint))(c23_receiver, graphics); });
        ({ void* c23_receiver = (void*) (this->base.screenCapture); ((typeof(&ScreenCapture_saveFrame)) java_virtual_method(c23_receiver, "saveFrame", "saveFrame()", (void*) &ScreenCapture_saveFrame))(c23_receiver); });
        int32_t halfHeight = ({ void* c23_receiver = (void*) (GameTickDisplayInfoSingleton_getInstance()); ((typeof(&GameTickDisplayInfoSingleton_getLastHalfHeight)) java_virtual_method(c23_receiver, "getLastHalfHeight", "getLastHalfHeight()", (void*) &GameTickDisplayInfoSingleton_getLastHalfHeight))(c23_receiver); });
        ({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawString)) java_virtual_method(c23_receiver, "drawString", "drawString(String|int|int|int|)", (void*) &Graphics_drawString))(c23_receiver, java_string_of(this->gyroOrientationSensor), 0, halfHeight + 30 + 60, 0); });
        ({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawString)) java_virtual_method(c23_receiver, "drawString", "drawString(String|int|int|int|)", (void*) &Graphics_drawString))(c23_receiver, java_string_of(this->accelerometerOrientationSensor), 0, halfHeight + 30 + 75, 0); });
        ({ void* c23_receiver = (void*) (((typeof(&AllBinaryGameCanvas_getTouchPaintableP)) java_virtual_method(this, "getTouchPaintableP", "getTouchPaintableP()", (void*) &AllBinaryGameCanvas_getTouchPaintableP))((void*) this)); ((typeof(&Paintable_paint)) java_virtual_method(c23_receiver, "paint", "paint(Graphics|)", (void*) &Paintable_paint))(c23_receiver, graphics); });
}


// throws Exception
void GDGameGameCanvas_processGame(GDGameGameCanvas* this) {
        if (({ void* c23_receiver = (void*) (this->playerTimeDelayHelper); ((typeof(&TimeDelayHelper_isTimeTNT)) java_virtual_method(c23_receiver, "isTimeTNT", "isTimeTNT()", (void*) &TimeDelayHelper_isTimeTNT))(c23_receiver); })) {
            if (({ void* c23_receiver = (void*) (this->features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, this->soundGameFeature); })) {
            }
        }
        AllBinaryGameCanvas_processGame((&this->base));
        ({ void* c23_receiver = (void*) (this->gamePerformanceInitUpdatePaintable); ((typeof(&GamePerformanceInitUpdatePaintable_update)) java_virtual_method(c23_receiver, "update", "update()", (void*) &GamePerformanceInitUpdatePaintable_update))(c23_receiver); });
}


        

void GDStartIntermissionPaintable_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDStartIntermissionPaintable_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDStartIntermissionPaintable", "StartIntermissionPaintable");
}
        

        void GDStartIntermissionPaintable_init(GDStartIntermissionPaintable* this, AllBinaryGameCanvas* combatGameCanvas) {
    GDStartIntermissionPaintable_register();
    GDStartIntermissionPaintable_staticInit();
                StartIntermissionPaintable_init(&this->base, combatGameCanvas, ((const char**) java_array_from(sizeof(const char*), sizeof((const char*[]){ StringUtil_getInstance()->EMPTY_STRING }) / sizeof(const char*), (const char*[]){ StringUtil_getInstance()->EMPTY_STRING })), BasicColorFactory_getInstance()->RED, Font_getDefaultFont());
                this->base.lineYOffsetArray = ((int32_t*) java_array_from(sizeof(int32_t), sizeof((int32_t[]){ 0 }) / sizeof(int32_t), (int32_t[]){ 0 }));
        }

        GDStartIntermissionPaintable* GDStartIntermissionPaintable_new(AllBinaryGameCanvas* combatGameCanvas) {
            GDStartIntermissionPaintable* this = java_object_alloc(sizeof(GDStartIntermissionPaintable), "GDStartIntermissionPaintable");
            GDStartIntermissionPaintable_init(this, combatGameCanvas);
            return this;
        }

