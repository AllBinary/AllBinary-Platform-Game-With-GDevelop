<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12127"/>
<xsl:call-template name="part24258"/>
<xsl:call-template name="part36372"/>
<xsl:call-template name="part48465"/>
<xsl:call-template name="part60540"/>
<xsl:call-template name="part72746"/>
<xsl:call-template name="part87296"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part95504"/>
<xsl:call-template name="part107670"/>
<xsl:call-template name="part119751"/>
<xsl:call-template name="part131849"/>
<xsl:call-template name="part145377"/>
<xsl:call-template name="part157456"/>
<xsl:call-template name="part170964"/>
<xsl:call-template name="part183281"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEPHASE1CANVAS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEPHASE1CANVAS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class CommandListener;

class Graphics;
class J2MEUtil;
class GDGameStaticInitializerFactory;
class GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder;
class AccelerometerSensorFactory;
class AllBinaryOrientationSensor;
class GyroSensorFactory;
class GDGameSoundsFactory;
class BasicArrayList;
class BasicArrayListD;



class OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
class SpecialAnimation;
class GameInfo;
class GameTypeFactory;
class IntermissionFactory;
class FullScreenUtil;
class DebugFactory;
class NoDebug;
class GDGameCommandFactory;

class GameSpeed;
class ChangedGameFeatureListener;
class Features;
class GameFeature;
class GameFeatureFactory;

#include &lt;org/allbinary/game/combat/canvas/CombatGameCanvas.h&gt;
class GameCommandsFactory;
class BaseMenuBehavior;
class GamePerformanceInitUpdatePaintable;


class PlayerGameInput;
class DownKeyEventHandler;
class UpKeyEventHandler;
class OptimizedGameInputLayerProcessorForCollidableLayer;
class AllBinaryGameLayerManager;


class GroupLayerManagerListener;
class BaseGDNodeStats;
class GDNodeStatsFactory;

class GDResources;


class NoHighScoresFactory;
class GameState;
class OptimizedTickableLayerProcessor;
class ProgressCanvas;
class ProgressCanvasFactory;
class BasicColor;

class SmallBasicColorCacheFactory;
class BasicColorUtil;

class MyCommandsFactory;
class MusicManagerFactory;
class GameNotificationEventHandler;
class CurrentDisplayableFactory;
class OpenGLFeatureFactory;
class NullPaintable;
class InitUpdatePaintable;
class NullInitUpdatePaintable;
class Paintable;
class PaintableInterface;
class ImageCache;
class ImageCacheFactory;
class LayerManagerEventHandler;
class SmallIntegerSingletonFactory;
class AllBinaryVibration;
class AllBinaryMediaManager;
class GameProcessor;
class InitGameProcessor;

class GD0GameMusicFactory;
class PlayerQueue;
class PrimaryPlayerQueueFactory;
class SecondaryPlayerQueueFactory;
class Sound;
class MusicManager;



class TimeDelayHelper;
class StringMaker;
class AbeClientInformationInterface;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameInputProcessor.h") &amp;&amp; __has_include("GDGameInputProcessor.h")
#include "GDGameInputProcessor.h"
#else
class GDGameInputProcessor;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimation.h") &amp;&amp; __has_include("GD0SpecialAnimation.h")
#include "GD0SpecialAnimation.h"
#else
class GD0SpecialAnimation;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/Object.h") &amp;&amp; __has_include("Object.h")
#include "Object.h"
#else
class Object;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas: public CombatGameCanvas {

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: ImageCache* imageCache;

    private: const std::string GD_LAYOUT_COLOR = "GDLayout1Color";

    private: const int32_t WAIT;

    private: const int32_t portion = 4;

    private: GDResources* gdResources;

    private: BaseGDNodeStats* gdNodeStatsFactory;

    private: StringMaker* stringBuilder;

    private: SpecialAnimation* specialAnimation;

    private: PaintableInterface* tileLayerPaintable;

    private: GDGameInputProcessor* gdGameInputProcessor;

    private: DownKeyEventHandler* downKeyEventHandler;

    private: UpKeyEventHandler* upKeyEventHandler;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: MusicManager* musicManager = {};

    private: AbeClientInformationInterface* abeClientInformation = {};

public: GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager);

    public: BaseMenuBehavior* getInGameMenuBehavior();

    private: InitGameProcessor* initGameProcessor;

    /*protected*/ public: void setProcessGameProcessorInit();

    public: void setPlayingGameState();

    public: void open();

    public: void close();

    /*protected*/ public: void initSpecialPaint();

                //@Throws(Exception.constructor)
            
    public: void mediaInit();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void updateTouch();

                //@Throws(Exception.constructor)
            //@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    /*protected*/ public: void initConfigurable(AbeClientInformationInterface* abeClientInformation);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void threadInit();

                //@Throws(Exception.constructor)
            
    public: void buildGame(bool isProgress);

                //@Throws(Exception.constructor)
            
    public: void setGameState(GameState* gameState);

    private: InitUpdatePaintable* gamePerformanceInitUpdatePaintable;

    private: AllBinaryOrientationSensor* gyroOrientationSensor;

    private: AllBinaryOrientationSensor* accelerometerOrientationSensor;

    public: void draw(Graphics* graphics);

    private: TimeDelayHelper* playerTimeDelayHelper;

    private: PlayerQueue* primaryPlayerQueue;

    private: PlayerQueue* secondaryPlayerQueue;

    private: Features* features;

    private: GameFeature* soundGameFeature;

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void processGame();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void processPlayingGame();

    public: void nextSong(Sound* nextSongSound, int32_t leftVolume, int32_t rightVolume);

                //@Throws(Exception.constructor)
            
    public: void endGameThread();

    public: void addCommands();

                //@Throws(Exception.constructor)
            
    public: void handleRawKey(int32_t keyCode, int32_t deviceId, bool repeated);

    public: void addKeyInputListener(PlayerGameInput* playerGameInput);

    /*protected*/ public: void removeAllGameKeyInputListenersOnBuild();

    public: void removeKeyInputListener(PlayerGameInput* playerGameInput);

    public: void setRunning(bool running);

    public: void end2();

    public: void end();


    public: using CombatGameCanvas::buildGame;
};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEPHASE1CANVAS_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMEPHASE1CANVAS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEPHASE1CANVAS_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/CommandListener.h&gt;)
#include &lt;javax/microedition/lcdui/CommandListener.h&gt;
#endif

#if __has_include(&lt;javax/microedition/lcdui/Graphics.h&gt;)
#include &lt;javax/microedition/lcdui/Graphics.h&gt;
#endif
#if __has_include(&lt;org/allbinary/J2MEUtil.h&gt;)
#include &lt;org/allbinary/J2MEUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;)
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/level/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder.h&gt;)
#include &lt;org/allbinary/game/level/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/accelerometer/AccelerometerSensorFactory.h&gt;)
#include &lt;org/allbinary/input/accelerometer/AccelerometerSensorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/gyro/AllBinaryOrientationSensor.h&gt;)
#include &lt;org/allbinary/input/gyro/AllBinaryOrientationSensor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/gyro/GyroSensorFactory.h&gt;)
#include &lt;org/allbinary/input/gyro/GyroSensorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/GDGameSoundsFactory.h&gt;)
#include &lt;org/allbinary/media/audio/GDGameSoundsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif



#if __has_include(&lt;org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.h&gt;)
#include &lt;org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/GameInfo.h&gt;)
#include &lt;org/allbinary/game/GameInfo.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/GameTypeFactory.h&gt;)
#include &lt;org/allbinary/game/GameTypeFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/IntermissionFactory.h&gt;)
#include &lt;org/allbinary/game/IntermissionFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/canvas/FullScreenUtil.h&gt;)
#include &lt;org/allbinary/canvas/FullScreenUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/debug/DebugFactory.h&gt;)
#include &lt;org/allbinary/debug/DebugFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/debug/NoDebug.h&gt;)
#include &lt;org/allbinary/debug/NoDebug.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/GDGameCommandFactory.h&gt;)
#include &lt;org/allbinary/game/GDGameCommandFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/configuration/GameSpeed.h&gt;)
#include &lt;org/allbinary/game/configuration/GameSpeed.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/event/ChangedGameFeatureListener.h&gt;)
#include &lt;org/allbinary/game/configuration/event/ChangedGameFeatureListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/feature/Features.h&gt;)
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/feature/GameFeature.h&gt;)
#include &lt;org/allbinary/game/configuration/feature/GameFeature.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/feature/GameFeatureFactory.h&gt;)
</xsl:text>
</xsl:template>

<xsl:template name="part12127">
<xsl:text>#include &lt;org/allbinary/game/configuration/feature/GameFeatureFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/combat/canvas/CombatGameCanvas.h&gt;)
#include &lt;org/allbinary/game/combat/canvas/CombatGameCanvas.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/commands/GameCommandsFactory.h&gt;)
#include &lt;org/allbinary/game/commands/GameCommandsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/displayable/canvas/BaseMenuBehavior.h&gt;)
#include &lt;org/allbinary/game/displayable/canvas/BaseMenuBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h&gt;)
#include &lt;org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/input/PlayerGameInput.h&gt;)
#include &lt;org/allbinary/game/input/PlayerGameInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/event/DownKeyEventHandler.h&gt;)
#include &lt;org/allbinary/game/input/event/DownKeyEventHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/event/UpKeyEventHandler.h&gt;)
#include &lt;org/allbinary/game/input/event/UpKeyEventHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.h&gt;)
#include &lt;org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;)
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;)
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/gd/resource/GDResources.h&gt;)
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/score/NoHighScoresFactory.h&gt;)
#include &lt;org/allbinary/game/score/NoHighScoresFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/state/GameState.h&gt;)
#include &lt;org/allbinary/game/state/GameState.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/tick/OptimizedTickableLayerProcessor.h&gt;)
#include &lt;org/allbinary/game/tick/OptimizedTickableLayerProcessor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h&gt;)
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;)
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColor.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;)
#include &lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/music/MusicManagerFactory.h&gt;)
#include &lt;org/allbinary/media/audio/music/MusicManagerFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h&gt;)
#include &lt;org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/opengles/CurrentDisplayableFactory.h&gt;)
#include &lt;org/allbinary/graphics/opengles/CurrentDisplayableFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;)
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/paint/NullPaintable.h&gt;)
#include &lt;org/allbinary/graphics/paint/NullPaintable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/paint/InitUpdatePaintable.h&gt;)
#include &lt;org/allbinary/graphics/paint/InitUpdatePaintable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/paint/NullInitUpdatePaintable.h&gt;)
#include &lt;org/allbinary/graphics/paint/NullInitUpdatePaintable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/paint/Paintable.h&gt;)
#include &lt;org/allbinary/graphics/paint/Paintable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/paint/PaintableInterface.h&gt;)
#include &lt;org/allbinary/graphics/paint/PaintableInterface.h&gt;
#endif
#if __has_include(&lt;org/allbinary/image/ImageCache.h&gt;)
#include &lt;org/allbinary/image/ImageCache.h&gt;
#endif
#if __has_include(&lt;org/allbinary/image/ImageCacheFactory.h&gt;)
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;)
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/AllBinaryVibration.h&gt;)
#include &lt;org/allbinary/media/AllBinaryVibration.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/AllBinaryMediaManager.h&gt;)
#include &lt;org/allbinary/media/audio/AllBinaryMediaManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;)
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;)
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#endif

#if __has_include(&lt;org/allbinary/media/audio/GD0GameMusicFactory.h&gt;)
#include &lt;org/allbinary/media/audio/GD0GameMusicFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/PlayerQueue.h&gt;)
#include &lt;org/allbinary/media/audio/PlayerQueue.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/PrimaryPlayerQueueFactory.h&gt;)
#include &lt;org/allbinary/media/audio/PrimaryPlayerQueueFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/SecondaryPlayerQueueFactory.h&gt;)
#include &lt;org/allbinary/media/audio/SecondaryPlayerQueueFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/Sound.h&gt;)
#include &lt;org/allbinary/media/audio/Sound.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/music/MusicManager.h&gt;)
#include &lt;org/allbinary/media/audio/music/MusicManager.h&gt;
#endif



#if __has_include(&lt;org/allbinary/time/TimeDelayHelper.h&gt;)
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;)
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameInputProcessor.h")
#include "org/allbinary/game/canvas/GDGameInputProcessor.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimation.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/Object.h")
#include "org/allbinary/game/canvas/Object.h"
#endif

        #endif
//@@ABSOURCE@@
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEPHASE1CANVAS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEPHASE1CANVAS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas.h"
        
#include &lt;org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas.h&gt;
#include &lt;org/allbinary/game/canvas/GDGameTitleCanvas.h&gt;
#include &lt;org/allbinary/game/GDGameMIDlet.h&gt;
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/game/layer/pickup/PickupLayer.h&gt;
#include &lt;org/allbinary/game/layer/weapon/WeaponLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/AdjustedLeftToRightImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/AdjustedRightToLeftImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/sprite/AllBinaryAdjustedSpriteRotationAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GDGameGameCanvas.h&gt;
#include &lt;org/allbinary/game/combat/canvas/CombatGameCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/NullGameCanvas.h&gt;
#include &lt;org/allbinary/game/score/displayable/HighScoreTextBox.h&gt;
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/AdjustedImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/image/BottomToTopImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/LeftToRightImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/RightToLeftImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/TopToBottomImageAnimation.h&gt;
#include &lt;org/allbinary/animation/NullRotationAnimation2.h&gt;
#include &lt;org/allbinary/animation/text/AdjustCustomTextAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/scroller/TerrainPatrolAI.h&gt;
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/configuration/GameDifficultyOptions.h&gt;
#include &lt;org/allbinary/game/configuration/LoadGameForm.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BasicPaintablesCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/DemoCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameInputMappingCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameInputMappingInstructionsCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartCanvas.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/game/map/GDGeographicMap.h&gt;
#include &lt;org/allbinary/game/score/displayable/HighScoresCanvas.h&gt;
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h&gt;
#include &lt;org/allbinary/graphics/form/item/CustomTextBox.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part24258">
<xsl:text>#include &lt;org/allbinary/animation/AdjustedVectorAnimation.h&gt;
#include &lt;org/allbinary/animation/ColorLessVectorAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/AutoCompoundRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/CompoundRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/image/AdjustedImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/AdjustedImageArrayAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageArrayBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageArraySpecialAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageSegmentAnimation.h&gt;
#include &lt;org/allbinary/animation/image/sprite/AdjustedSpriteIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/image/sprite/HackRotationSpriteIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/NullIndexedAnimationInner.h&gt;
#include &lt;org/allbinary/animation/special/TitleAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/animation/VectorBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCommandCanvas.h&gt;
#include &lt;org/allbinary/game/input/TestingInputSingleton.h&gt;
#include &lt;org/allbinary/game/layer/geographic/map/ImageMiniMapLayer.h&gt;
#include &lt;org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h&gt;
#include &lt;org/allbinary/game/layer/PlayerGameInputGameLayer.h&gt;
#include &lt;org/allbinary/game/midlet/GameMidlet.h&gt;
#include &lt;org/allbinary/game/paint/OverScanColorFillPaintable.h&gt;
#include &lt;org/allbinary/game/resource/GDGameJ2MEResourceInitialization.h&gt;
#include &lt;org/allbinary/game/score/HighScoresCanvasLevelChangeInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/displayable/screen/CommandForm.h&gt;
#include &lt;org/allbinary/graphics/form/item/SelectableTextItem.h&gt;
#include &lt;org/allbinary/input/motion/touch/action/ReleaseTouchInputToGameKeyEventAction.h&gt;
#include &lt;org/microemu/graphics/form/item/TextItem.h&gt;
#include &lt;javax/microedition/lcdui/NullCanvas.h&gt;
#include &lt;org/allbinary/animation/caption/CaptionAnimationHelper.h&gt;
#include &lt;org/allbinary/animation/caption/CaptionIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/CompoundIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/ScrollBarAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/SliderAnimation.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/ImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageArrayAnimation.h&gt;
#include &lt;org/allbinary/animation/image/sprite/SpriteIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/image/TweenedImageAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/text/TextAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/AdjustedCircleAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/ARectangleFilledAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/RectangleFilledAdjustedAnimation.h&gt;
#include &lt;org/allbinary/animation/VectorAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h&gt;
#include &lt;org/allbinary/game/ag/layer/pickup/health/HealLayer.h&gt;
#include &lt;org/allbinary/game/ag/layer/pickup/life/LifeLayer.h&gt;
#include &lt;org/allbinary/game/ag/layer/pickup/points/PointsLayer.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/game/configuration/feature/GameFeatureCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/CheatGameInputProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/NullDisplayable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/OverlayPaintable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h&gt;
#include &lt;org/allbinary/game/health/HealthBarTwodAnimation.h&gt;
#include &lt;org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h&gt;
#include &lt;org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h&gt;
#include &lt;org/allbinary/game/init/GDGameResourceInitialization.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/GameInputProcessorComposite.h&gt;
#include &lt;org/allbinary/game/input/PlayerInput.h&gt;
#include &lt;org/allbinary/game/layer/AllBinaryJ2METiledLayer.h&gt;
#include &lt;org/allbinary/game/layer/geographic/map/MiniMapLayer.h&gt;
#include &lt;org/allbinary/game/layer/pickup/IconLayer.h&gt;
#include &lt;org/allbinary/game/layer/waypoint/GDWaypointBehavior2.h&gt;
#include &lt;org/allbinary/game/paint/BasicGameDemoPaintable.h&gt;
#include &lt;org/allbinary/game/paint/ColorFillPaintable.h&gt;
#include &lt;org/allbinary/game/paint/help/InputMappingHelpPaintable.h&gt;
#include &lt;org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/graphics/paint/AnimationCompositePaintable.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintableComposite.h&gt;
#include &lt;org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/microemu/graphics/form/item/CustomCustomItem.h&gt;
#include &lt;org/allbinary/android/input/motion/AllAnalogControllerVisitor.h&gt;
#include &lt;org/allbinary/android/input/motion/button/TouchButtonAndroidResources.h&gt;
#include &lt;org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h&gt;
#include &lt;org/allbinary/android/input/motion/SingleAnalogControllerVisitor.h&gt;
#include &lt;org/allbinary/animation/caption/CaptionAnimation.h&gt;
#include &lt;org/allbinary/animation/caption/CaptionAnimationHelperBase.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/IndexedAnimationBehavior.h&gt;
#include &lt;org/allbinary/animation/vector/CircleAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/CircleFilledAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/LineAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/RectangleAdjustedAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/RectangleAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/RectangleFilledAnimation.h&gt;
#include &lt;org/allbinary/canvas/RunnableCanvasRefreshHelper.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/NextUnremoveableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/SetAndRemoveProcessor.h&gt;
#include &lt;org/allbinary/game/ag/life/HealthIncludingLifeBar.h&gt;
#include &lt;org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h&gt;
#include &lt;org/allbinary/game/configuration/event/GameFeatureEventHandler.h&gt;
#include &lt;org/allbinary/game/configuration/event/GameInitializedEventHandler.h&gt;
#include &lt;org/allbinary/game/configuration/InGameFeatures.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BaseGameBehavior.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BasicPopupMenuPaintable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGamePaintable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndLevelIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasNonBotPaintable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/health/HealthBar.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/PressGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameInputMapping.h&gt;
#include &lt;org/allbinary/game/input/KeyFactoryInitializer.h&gt;
#include &lt;org/allbinary/game/input/mapping/event/InputMappingEventHandler.h&gt;
#include &lt;org/allbinary/game/input/PCGameInputMapping.h&gt;
#include &lt;org/allbinary/game/layer/AllBinaryTiledLayer.h&gt;
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawing.h&gt;
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h&gt;
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h&gt;
#include &lt;org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h&gt;
#include &lt;org/allbinary/game/layer/PaintableLayerComposite.h&gt;
#include &lt;org/allbinary/game/layer/ScalableProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h&gt;
#include &lt;org/allbinary/game/layer/SWTBlackPaintable.h&gt;
#include &lt;org/allbinary/game/layer/TileLayerItem.h&gt;
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#include &lt;org/allbinary/game/midlet/DemoGameMidletEventHandler.h&gt;
#include &lt;org/allbinary/game/midlet/GameMidletEventHandler.h&gt;
#include &lt;org/allbinary/game/paint/AboutPaintable.h&gt;
#include &lt;org/allbinary/game/paint/ColorFillBasePaintable.h&gt;
#include &lt;org/allbinary/game/paint/FullScreenPaintable.h&gt;
#include &lt;org/allbinary/game/paint/help/HelpPaintable.h&gt;
#include &lt;org/allbinary/game/paint/MainGameDemoStatePaintable.h&gt;
#include &lt;org/allbinary/game/paint/OwnershipPaintable.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part36372">
<xsl:text>#include &lt;org/allbinary/game/paint/PressStartMenuPaintable.h&gt;
#include &lt;org/allbinary/game/score/HighScoresPaintable.h&gt;
#include &lt;org/allbinary/game/terrain/TerrainEventHandler.h&gt;
#include &lt;org/allbinary/game/tracking/TrackingEventHandler.h&gt;
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressPaintable.h&gt;
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h&gt;
#include &lt;org/allbinary/graphics/displayable/event/LastDisplayChangeEventHandler.h&gt;
#include &lt;org/allbinary/graphics/displayable/screen/ScreenRepaintProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/FormPaintable.h&gt;
#include &lt;org/allbinary/graphics/form/FormPlayerGameInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/HorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionFormRectPaintable.h&gt;
#include &lt;org/allbinary/graphics/form/TempHorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/VerticalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/UniformCameraPositionOpenGLProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/UniformLightColorOpenGLProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/UniformLightPositionOpenGLProcessor.h&gt;
#include &lt;org/allbinary/graphics/paint/PaintableComposite.h&gt;
#include &lt;org/allbinary/graphics/paint/SimpleTextPaintable.h&gt;
#include &lt;org/allbinary/graphics/paint/StringLocationPaintable.h&gt;
#include &lt;org/allbinary/input/DirectionalAnalogLocationInputProcessor.h&gt;
#include &lt;org/allbinary/input/event/VirtualKeyboardEventHandler.h&gt;
#include &lt;org/allbinary/input/gyro/GyroSensorUpdateProcessor.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButton.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsMappingPaintable.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintable.h&gt;
#include &lt;org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h&gt;
#include &lt;org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h&gt;
#include &lt;org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#include &lt;org/allbinary/layer/event/ScrollMapEventHandler.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/layer/NullLayer.h&gt;
#include &lt;org/allbinary/logic/io/AbFileInputStream.h&gt;
#include &lt;org/allbinary/logic/io/AbFileOutputStream.h&gt;
#include &lt;org/allbinary/logic/io/NullOutputStream.h&gt;
#include &lt;org/allbinary/logic/io/NullReader.h&gt;
#include &lt;org/allbinary/logic/io/NullWriter.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformation.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/audio/CompositeSound.h&gt;
#include &lt;org/allbinary/media/audio/GDGameSounds.h&gt;
#include &lt;org/allbinary/media/audio/NoPlayer.h&gt;
#include &lt;org/allbinary/media/audio/PCClipWavPlayer.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellHistoryProgress.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.h&gt;
#include &lt;org/allbinary/midlet/MidletExitProcessor.h&gt;
#include &lt;org/allbinary/physics/movement/BasicConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/ConstantVelocityNotifyViewChangeMovement.h&gt;
#include &lt;org/allbinary/physics/movement/NoZBasicConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/thread/NullABRunnable.h&gt;
#include &lt;org/allbinary/time/NoTimeDelayHelper.h&gt;
#include &lt;org/allbinary/view/event/ViewPositionEventHandler.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/CommandListener.h&gt;

      
#include &lt;javax/microedition/lcdui/Font.h&gt;

      
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;

      
#include &lt;org/allbinary/game/level/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder.h&gt;

      
#include &lt;org/allbinary/input/accelerometer/AccelerometerSensorFactory.h&gt;

      
#include &lt;org/allbinary/input/gyro/AllBinaryOrientationSensor.h&gt;

      
#include &lt;org/allbinary/input/gyro/GyroSensorFactory.h&gt;

      
#include &lt;org/allbinary/media/audio/GDGameSoundsFactory.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/GameInfo.h&gt;

      
#include &lt;org/allbinary/game/GameTypeFactory.h&gt;

      
#include &lt;org/allbinary/game/IntermissionFactory.h&gt;

      
#include &lt;org/allbinary/canvas/FullScreenUtil.h&gt;

      
#include &lt;org/allbinary/debug/DebugFactory.h&gt;

      
#include &lt;org/allbinary/debug/NoDebug.h&gt;

      
#include &lt;org/allbinary/game/GDGameCommandFactory.h&gt;

      
#include &lt;org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.h&gt;

      
#include &lt;org/allbinary/game/configuration/GameSpeed.h&gt;

      
#include &lt;org/allbinary/game/configuration/event/ChangedGameFeatureListener.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/GameFeature.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/GameFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h&gt;

      
#include &lt;org/allbinary/game/combat/canvas/CombatGameCanvas.h&gt;

      
#include &lt;org/allbinary/game/commands/GameCommandsFactory.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/BaseMenuBehavior.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h&gt;

      
#include &lt;org/allbinary/game/identification/GroupFactory.h&gt;

      
#include &lt;org/allbinary/game/input/PlayerGameInput.h&gt;

      
#include &lt;org/allbinary/game/input/event/DownKeyEventHandler.h&gt;

      
#include &lt;org/allbinary/game/input/event/UpKeyEventHandler.h&gt;

      
#include &lt;org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/PaintableLayerComposite.h&gt;

      
#include &lt;org/allbinary/game/layer/PlayerGameInputGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/map/GDGeographicMap.h&gt;

      
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;

      
#include &lt;org/allbinary/game/gd/resource/GDLazyResources.h&gt;

      
#include &lt;org/allbinary/game/score/BasicHighScoresFactory.h&gt;

      
#include &lt;org/allbinary/game/score/NoHighScoresFactory.h&gt;

      
#include &lt;org/allbinary/game/state/GameState.h&gt;

      
#include &lt;org/allbinary/game/tick/OptimizedTickableLayerProcessor.h&gt;

      
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h&gt;

      
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;

      
#include &lt;org/allbinary/media/audio/music/MusicManagerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/CurrentDisplayableFactory.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;

      
#include &lt;org/allbinary/graphics/paint/NullPaintable.h&gt;

      
#include &lt;org/allbinary/graphics/paint/InitUpdatePaintable.h&gt;

      
#include &lt;org/allbinary/graphics/paint/NullInitUpdatePaintable.h&gt;

      
#include &lt;org/allbinary/graphics/paint/Paintable.h&gt;

      
#include &lt;org/allbinary/graphics/paint/PaintableInterface.h&gt;

      
#include &lt;org/allbinary/image/ImageCache.h&gt;

      
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;

      
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/media/AllBinaryVibration.h&gt;

      
#include &lt;org/allbinary/media/audio/AllBinaryMediaManager.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD0LayoutUtil.h&gt;

      
#include &lt;org/allbinary/media/audio/GD0GameMusicFactory.h&gt;

      
#include &lt;org/allbinary/media/audio/PlayerQueue.h&gt;

      
#include &lt;org/allbinary/media/audio/PrimaryPlayerQueueFactory.h&gt;

      
#include &lt;org/allbinary/media/audio/SecondaryPlayerQueueFactory.h&gt;

      
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/media/audio/music/MusicManager.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameInputProcessor.h")
#include "org/allbinary/game/canvas/GDGameInputProcessor.h"
</xsl:text>
</xsl:template>

<xsl:template name="part48465">
<xsl:text>#elif __has_include("GDGameInputProcessor.h")
#include "GDGameInputProcessor.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimation.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimation.h"
#elif __has_include("GD0SpecialAnimation.h")
#include "GD0SpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/Object.h")
#include "org/allbinary/game/canvas/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif


GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager) : CombatGameCanvas(commandListener, allBinaryGameLayerManager, NoHighScoresFactory::getInstance(), new GDGameStaticInitializerFactory(), false), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), imageCache(ImageCacheFactory::getInstance()), WAIT(GameSpeed::getInstance()-&gt;getDelay()), gdResources(GDResources::getInstance()), gdNodeStatsFactory(GDNodeStatsFactory::getInstance()), stringBuilder(new StringMaker()), specialAnimation(SpecialAnimation::getInstance()), tileLayerPaintable(NullPaintable::getInstance()), gdGameInputProcessor(new GDGameInputProcessor()), downKeyEventHandler(DownKeyEventHandler::getInstance()), upKeyEventHandler(UpKeyEventHandler::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), initGameProcessor(new InitGameProcessor(this)), gamePerformanceInitUpdatePaintable(new GamePerformanceInitUpdatePaintable()), gyroOrientationSensor(GyroSensorFactory::getInstance()), accelerometerOrientationSensor(AccelerometerSensorFactory::getInstance()), playerTimeDelayHelper(new TimeDelayHelper(2000)), primaryPlayerQueue(PrimaryPlayerQueueFactory::getInstance()), secondaryPlayerQueue(SecondaryPlayerQueueFactory::getInstance()), features(Features::getInstance()), soundGameFeature(GameFeatureFactory::getInstance()-&gt;SOUND){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this-&gt;gdResources-&gt;currentLayoutRequiredTotal= 0;
    
this-&gt;abeClientInformation= abeClientInformation;
    
this-&gt;musicManager= MusicManagerFactory::createMusicManager(GD0GameMusicFactory::getInstance()-&gt;soundList);
    
this-&gt;cleanupGame();
    
LayerManagerEventHandler::getInstance()-&gt;addListener(GroupLayerManagerListener::getInstance());
    

    BasicColor* backgroundBasicColor = this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(this-&gt;basicColorUtil-&gt;getARGB(255, 99, 99, 99));;
    

    BasicColor* foregroundBasicColor = this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(this-&gt;basicColorUtil-&gt;getARGB(255, 255 -backgroundBasicColor-&gt;red, 255 -backgroundBasicColor-&gt;green, 255 -backgroundBasicColor-&gt;blue));;
    
this-&gt;gameLayerManager-&gt;setBackgroundBasicColor(backgroundBasicColor);
    
this-&gt;gameLayerManager-&gt;setForegroundBasicColor(foregroundBasicColor);
    
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::getInGameMenuBehavior() -&gt; BaseMenuBehavior*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return BaseMenuBehavior::getInstance();;
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::setProcessGameProcessorInit() -&gt; void{

                        if(ProgressCanvasFactory::getInstance()-&gt;isInGame())
                        
                                    {
                                    this-&gt;setProcessGameProcessor(new GameProcessor(this));
    

                        if(this-&gt;getMainStateProcessor() == this-&gt;initGameProcessor)
                        
                                    {
                                    
                        if(this-&gt;getGameState() == this-&gt;gameStateFactory-&gt;PLAYING_GAME_STATE)
                        
                                    {
                                    this-&gt;setMainStateProcessor(this-&gt;getProcessGameProcessor());
    

                                    }
                                

                                    }
                                

                                    }
                                
                        else {
                            this-&gt;setProcessGameProcessor(this-&gt;initGameProcessor);
    

                        }
                            
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::setPlayingGameState() -&gt; void{
this-&gt;setWait(this-&gt;WAIT);
    
this-&gt;setGameSpecificPaintableP([&amp;]() {
    static thread_local GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public Paintable {
    public:
    using Paintable::Paintable;
    GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas* outer = anonymousOuter0;

    SpecialAnimation* specialAnimation = GD0SpecialAnimation::getInstance();
    public: void paint(Graphics* graphics){
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;paintXY(values...)) { if (auto* widget = dynamic_cast&lt;TitleAnimation*&gt;(receiver)) return widget-&gt;TitleAnimation::paintXY(values...); return receiver-&gt;paintXY(values...); }(this-&gt;specialAnimation, graphics, int32_t(0), int32_t(0)));;
    
}

    public: void paintThreed(Graphics* graphics){
this-&gt;specialAnimation-&gt;paintThreedXYZ(graphics, int32_t(0), int32_t(0), int32_t(0));
    
}

    };
    return new Anonymous0();
}());
    
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::open() -&gt; void{
CombatGameCanvas::open();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;open(values...)) { if (auto* widget = dynamic_cast&lt;GD0SpecialAnimation*&gt;(receiver)) return widget-&gt;GD0SpecialAnimation::open(values...); if (auto* widget = dynamic_cast&lt;GD1SpecialAnimation*&gt;(receiver)) return widget-&gt;GD1SpecialAnimation::open(values...); return receiver-&gt;open(values...); }(this-&gt;specialAnimation));;
    
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::close() -&gt; void{
CombatGameCanvas::close();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;close(values...)) { if (auto* widget = dynamic_cast&lt;GD0SpecialAnimation*&gt;(receiver)) return widget-&gt;GD0SpecialAnimation::close(values...); if (auto* widget = dynamic_cast&lt;GD1SpecialAnimation*&gt;(receiver)) return widget-&gt;GD1SpecialAnimation::close(values...); return receiver-&gt;close(values...); }(this-&gt;specialAnimation));;
    
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::initSpecialPaint() -&gt; void{
CombatGameCanvas::initSpecialPaint();
    
GameNotificationEventHandler::getInstance()-&gt;enabled= false;
    
this-&gt;setStartIntermissionPaintable(NullInitUpdatePaintable::getInstance());
    
}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::mediaInit() -&gt; void{
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, "mediaInit");
    
AllBinaryMediaManager::init(GDGameSoundsFactory::getInstance());
    
}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::updateTouch() -&gt; void{

    GameInfo* gameInfo = this-&gt;gameLayerManager-&gt;getGameInfo();;
    
}


                //@Throws(Exception.constructor)
            //@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::initConfigurable(AbeClientInformationInterface* abeClientInformation) -&gt; void{
java::lang::Object::MonitorGuard methodMonitor(this);

        try {
            
    ProgressCanvas* progressCanvas = ProgressCanvasFactory::getInstance();;
    

                        if(ChangedGameFeatureListener::getInstance()-&gt;isChanged())
                        
                                    {
                                    CombatGameCanvas::initConfigurable(abeClientInformation);
    
AllBinaryVibration::init();
    
CombatGameCanvas::initConfigurablePortion(this-&gt;portion);
    
ChangedGameFeatureListener::getInstance()-&gt;setChanged(false);
    

                        if(!this-&gt;isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                                    }
                                
                        else {
                            progressCanvas-&gt;addNormalPortion(4, "Skipping Configurable");
    

                        }
                            

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, "initConfigurable", &amp;e);
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::threadInit() -&gt; void{

        try {
            
    int32_t portion = 60;;
    
CombatGameCanvas::initApp(this-&gt;abeClientInformation);
    

                        if(!this-&gt;isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(!this-&gt;isInitialized())
                        
                                    {
                                    
                        if(!this-&gt;isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    ProgressCanvas* progressCanvas = ProgressCanvasFactory::getInstance();;
    
progressCanvas-&gt;addNormalPortion(this-&gt;portion, "Main Processors");
    
this-&gt;setWait(this-&gt;WAIT);
    
this-&gt;loadState();
    

    BasicArrayList* list = new BasicArrayListD();;
    

    Features* features = Features::getInstance();;
</xsl:text>
</xsl:template>

<xsl:template name="part60540">
<xsl:text>    

    GameFeatureFactory* gameFeatureFactory = GameFeatureFactory::getInstance();;
    

                        if(features-&gt;isFeature(gameFeatureFactory-&gt;ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(list, new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer()));;
    

                                    }
                                

                        if(features-&gt;isFeature(gameFeatureFactory-&gt;GAME_INPUT_LAYER_PROCESSOR))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(list, new OptimizedGameInputLayerProcessorForCollidableLayer()));;
    

                                    }
                                

                        if(features-&gt;isFeature(gameFeatureFactory-&gt;TICKABLE_LAYER_PROCESSOR))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(list, new OptimizedTickableLayerProcessor()));;
    

                                    }
                                
this-&gt;gameLayerManager-&gt;setLayerProcessorList(list);
    
progressCanvas-&gt;addNormalPortion(this-&gt;portion, "Initializing Game");
    

                                    }
                                
this-&gt;addPlayerGameInput(this-&gt;gdGameInputProcessor-&gt;getPlayerGameInput());
    
this-&gt;buildGame(false);
    
FullScreenUtil::getInstance()-&gt;initOnRun(this, this-&gt;getCustomCommandListener());
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, "_init", &amp;e);
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::buildGame(bool isProgress) -&gt; void{
this-&gt;specialAnimation= GD0SpecialAnimation::getInstance(this, this-&gt;gameLayerManager);
    
this-&gt;setPlayingGameState();
    
this-&gt;loadResources(this-&gt;gameLayerManager-&gt;getGameInfo()-&gt;getCurrentLevel());
    

    ProgressCanvas* progressCanvas = ProgressCanvasFactory::getInstance();;
    

    int32_t portion = 30;;
    

                        if(isProgress &amp;&amp; this-&gt;isMainCanvas())
                        
                                    {
                                    progressCanvas-&gt;start();
    
this-&gt;getCustomCommandListener()-&gt;commandAction(MyCommandsFactory::getInstance()-&gt;SET_DISPLAYABLE, progressCanvas);
    
portion= 4;
    

                                    }
                                
PrimaryPlayerQueueFactory::getInstance()-&gt;clear();
    
SecondaryPlayerQueueFactory::getInstance()-&gt;clear();
    

                        if(!this-&gt;isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
progressCanvas-&gt;addNormalPortion(this-&gt;portion, "Building Game Level");
    

    AllBinaryGameLayerManager* layerManager = this-&gt;getLayerManager();;
    
(new GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder(layerManager))-&gt;build();
    
progressCanvas-&gt;addNormalPortion(this-&gt;portion, "Set Background");
    

                        if(!this-&gt;isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
progressCanvas-&gt;addNormalPortion(this-&gt;portion, "Ending Custom Build");
    

                        if(this-&gt;gameLayerManager-&gt;getGameInfo()-&gt;getGameType() != GameTypeFactory::getInstance()-&gt;BOT)
                        
                                    {
                                    
                                    }
                                
CombatGameCanvas::buildGame(this-&gt;portion);
    
this-&gt;getStartIntermissionInterface()-&gt;setEnabled(true);
    
this-&gt;getEndLevelIntermissionInterface()-&gt;setEnabled(false);
    
this-&gt;setGameState(this-&gt;gameStateFactory-&gt;PLAYING_GAME_STATE);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::setGameState(GameState* gameState) -&gt; void{
CombatGameCanvas::setGameState(gameState);
    

    IntermissionFactory* intermissionFactory = IntermissionFactory::getInstance();;
    

                        if(this-&gt;getGameState() == this-&gt;gameStateFactory-&gt;PLAYING_GAME_STATE)
                        
                                    {
                                    this-&gt;setMainStateProcessor(this-&gt;getProcessGameProcessor());
    

                                    }
                                
                             else 
                        if(this-&gt;getGameState() == intermissionFactory-&gt;WAIT_LEVEL_INTERMISSION_GAME_STATE || this-&gt;getGameState() == intermissionFactory-&gt;SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this-&gt;getGameState() == intermissionFactory-&gt;SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)
                        
                                    {
                                    
                                    }
                                
                        else {
                            this-&gt;setMainStateProcessor(this-&gt;getProcessGameProcessor());
    

                        }
                            
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::draw(Graphics* graphics) -&gt; void{
this-&gt;clear(graphics);
    
this-&gt;basicSetColorUtil-&gt;setBasicColorP(graphics, this-&gt;gameLayerManager-&gt;getForegroundBasicColor());
    
this-&gt;tileLayerPaintable-&gt;paint(graphics);
    
this-&gt;gameLayerManager-&gt;paint(graphics, int32_t(0), int32_t(0));
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;paint(values...)) { if (auto* widget = dynamic_cast&lt;OverScanColorFillPaintable*&gt;(receiver)) return widget-&gt;OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationDamageFloaters*&gt;(receiver)) return widget-&gt;AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;PtsDamageFloaters*&gt;(receiver)) return widget-&gt;PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;BufferedGameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GamePerformanceInitUpdatePaintable*&gt;(receiver)) return widget-&gt;GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OverlayPaintable*&gt;(receiver)) return widget-&gt;OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;StartIntermissionPaintable*&gt;(receiver)) return widget-&gt;StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;BasicGameDemoPaintable*&gt;(receiver)) return widget-&gt;BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillPaintable*&gt;(receiver)) return widget-&gt;ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;InputMappingHelpPaintable*&gt;(receiver)) return widget-&gt;InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationCompositePaintable*&gt;(receiver)) return widget-&gt;AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthIncludingLifeBar*&gt;(receiver)) return widget-&gt;HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast&lt;BasicPopupMenuPaintable*&gt;(receiver)) return widget-&gt;BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;EndGamePaintable*&gt;(receiver)) return widget-&gt;EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasNonBotPaintable*&gt;(receiver)) return widget-&gt;GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthBar*&gt;(receiver)) return widget-&gt;HealthBar::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableLayerComposite*&gt;(receiver)) return widget-&gt;PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SWTBlackPaintable*&gt;(receiver)) return widget-&gt;SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AboutPaintable*&gt;(receiver)) return widget-&gt;AboutPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillBasePaintable*&gt;(receiver)) return widget-&gt;ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FullScreenPaintable*&gt;(receiver)) return widget-&gt;FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HelpPaintable*&gt;(receiver)) return widget-&gt;HelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MainGameDemoStatePaintable*&gt;(receiver)) return widget-&gt;MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OwnershipPaintable*&gt;(receiver)) return widget-&gt;OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PressStartMenuPaintable*&gt;(receiver)) return widget-&gt;PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HighScoresPaintable*&gt;(receiver)) return widget-&gt;HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ProgressPaintable*&gt;(receiver)) return widget-&gt;ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FormPaintable*&gt;(receiver)) return widget-&gt;FormPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MultipleScrollSelectionFormRectPaintable*&gt;(receiver)) return widget-&gt;MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableComposite*&gt;(receiver)) return widget-&gt;PaintableComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SimpleTextPaintable*&gt;(receiver)) return widget-&gt;SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButton*&gt;(receiver)) return widget-&gt;TouchButton::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsMappingPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsPaintable::paint(values...); return receiver-&gt;paint(values...); }(this-&gt;nonBotPaintable, graphics));;
</xsl:text>
</xsl:template>

<xsl:template name="part72746">
<xsl:text>    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;paint(values...)) { if (auto* widget = dynamic_cast&lt;OverScanColorFillPaintable*&gt;(receiver)) return widget-&gt;OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationDamageFloaters*&gt;(receiver)) return widget-&gt;AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;PtsDamageFloaters*&gt;(receiver)) return widget-&gt;PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;BufferedGameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GamePerformanceInitUpdatePaintable*&gt;(receiver)) return widget-&gt;GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OverlayPaintable*&gt;(receiver)) return widget-&gt;OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;StartIntermissionPaintable*&gt;(receiver)) return widget-&gt;StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;BasicGameDemoPaintable*&gt;(receiver)) return widget-&gt;BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillPaintable*&gt;(receiver)) return widget-&gt;ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;InputMappingHelpPaintable*&gt;(receiver)) return widget-&gt;InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationCompositePaintable*&gt;(receiver)) return widget-&gt;AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthIncludingLifeBar*&gt;(receiver)) return widget-&gt;HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast&lt;BasicPopupMenuPaintable*&gt;(receiver)) return widget-&gt;BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;EndGamePaintable*&gt;(receiver)) return widget-&gt;EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasNonBotPaintable*&gt;(receiver)) return widget-&gt;GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthBar*&gt;(receiver)) return widget-&gt;HealthBar::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableLayerComposite*&gt;(receiver)) return widget-&gt;PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SWTBlackPaintable*&gt;(receiver)) return widget-&gt;SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AboutPaintable*&gt;(receiver)) return widget-&gt;AboutPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillBasePaintable*&gt;(receiver)) return widget-&gt;ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FullScreenPaintable*&gt;(receiver)) return widget-&gt;FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HelpPaintable*&gt;(receiver)) return widget-&gt;HelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MainGameDemoStatePaintable*&gt;(receiver)) return widget-&gt;MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OwnershipPaintable*&gt;(receiver)) return widget-&gt;OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PressStartMenuPaintable*&gt;(receiver)) return widget-&gt;PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HighScoresPaintable*&gt;(receiver)) return widget-&gt;HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ProgressPaintable*&gt;(receiver)) return widget-&gt;ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FormPaintable*&gt;(receiver)) return widget-&gt;FormPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MultipleScrollSelectionFormRectPaintable*&gt;(receiver)) return widget-&gt;MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableComposite*&gt;(receiver)) return widget-&gt;PaintableComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SimpleTextPaintable*&gt;(receiver)) return widget-&gt;SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButton*&gt;(receiver)) return widget-&gt;TouchButton::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsMappingPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsPaintable::paint(values...); return receiver-&gt;paint(values...); }(this-&gt;gameSpecificPaintable, graphics));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;paint(values...)) { if (auto* widget = dynamic_cast&lt;OverScanColorFillPaintable*&gt;(receiver)) return widget-&gt;OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationDamageFloaters*&gt;(receiver)) return widget-&gt;AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;PtsDamageFloaters*&gt;(receiver)) return widget-&gt;PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;BufferedGameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GamePerformanceInitUpdatePaintable*&gt;(receiver)) return widget-&gt;GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OverlayPaintable*&gt;(receiver)) return widget-&gt;OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;StartIntermissionPaintable*&gt;(receiver)) return widget-&gt;StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;BasicGameDemoPaintable*&gt;(receiver)) return widget-&gt;BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillPaintable*&gt;(receiver)) return widget-&gt;ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;InputMappingHelpPaintable*&gt;(receiver)) return widget-&gt;InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationCompositePaintable*&gt;(receiver)) return widget-&gt;AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthIncludingLifeBar*&gt;(receiver)) return widget-&gt;HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast&lt;BasicPopupMenuPaintable*&gt;(receiver)) return widget-&gt;BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;EndGamePaintable*&gt;(receiver)) return widget-&gt;EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasNonBotPaintable*&gt;(receiver)) return widget-&gt;GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthBar*&gt;(receiver)) return widget-&gt;HealthBar::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableLayerComposite*&gt;(receiver)) return widget-&gt;PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SWTBlackPaintable*&gt;(receiver)) return widget-&gt;SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AboutPaintable*&gt;(receiver)) return widget-&gt;AboutPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillBasePaintable*&gt;(receiver)) return widget-&gt;ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FullScreenPaintable*&gt;(receiver)) return widget-&gt;FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HelpPaintable*&gt;(receiver)) return widget-&gt;HelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MainGameDemoStatePaintable*&gt;(receiver)) return widget-&gt;MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OwnershipPaintable*&gt;(receiver)) return widget-&gt;OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PressStartMenuPaintable*&gt;(receiver)) return widget-&gt;PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HighScoresPaintable*&gt;(receiver)) return widget-&gt;HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ProgressPaintable*&gt;(receiver)) return widget-&gt;ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FormPaintable*&gt;(receiver)) return widget-&gt;FormPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MultipleScrollSelectionFormRectPaintable*&gt;(receiver)) return widget-&gt;MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableComposite*&gt;(receiver)) return widget-&gt;PaintableComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SimpleTextPaintable*&gt;(receiver)) return widget-&gt;SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButton*&gt;(receiver)) return widget-&gt;TouchButton::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsMappingPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsPaintable::paint(values...); return receiver-&gt;paint(values...); }(this-&gt;touchPaintable, graphics));;
    
this-&gt;screenCapture-&gt;saveFrame();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;paint(values...)) { if (auto* widget = dynamic_cast&lt;OverScanColorFillPaintable*&gt;(receiver)) return widget-&gt;OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationDamageFloaters*&gt;(receiver)) return widget-&gt;AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;PtsDamageFloaters*&gt;(receiver)) return widget-&gt;PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;BufferedGameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GamePerformanceInitUpdatePaintable*&gt;(receiver)) return widget-&gt;GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OverlayPaintable*&gt;(receiver)) return widget-&gt;OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;StartIntermissionPaintable*&gt;(receiver)) return widget-&gt;StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;BasicGameDemoPaintable*&gt;(receiver)) return widget-&gt;BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillPaintable*&gt;(receiver)) return widget-&gt;ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;InputMappingHelpPaintable*&gt;(receiver)) return widget-&gt;InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationCompositePaintable*&gt;(receiver)) return widget-&gt;AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthIncludingLifeBar*&gt;(receiver)) return widget-&gt;HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast&lt;BasicPopupMenuPaintable*&gt;(receiver)) return widget-&gt;BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;EndGamePaintable*&gt;(receiver)) return widget-&gt;EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasNonBotPaintable*&gt;(receiver)) return widget-&gt;GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthBar*&gt;(receiver)) return widget-&gt;HealthBar::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableLayerComposite*&gt;(receiver)) return widget-&gt;PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SWTBlackPaintable*&gt;(receiver)) return widget-&gt;SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AboutPaintable*&gt;(receiver)) return widget-&gt;AboutPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillBasePaintable*&gt;(receiver)) return widget-&gt;ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FullScreenPaintable*&gt;(receiver)) return widget-&gt;FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HelpPaintable*&gt;(receiver)) return widget-&gt;HelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MainGameDemoStatePaintable*&gt;(receiver)) return widget-&gt;MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OwnershipPaintable*&gt;(receiver)) return widget-&gt;OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PressStartMenuPaintable*&gt;(receiver)) return widget-&gt;PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HighScoresPaintable*&gt;(receiver)) return widget-&gt;HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ProgressPaintable*&gt;(receiver)) return widget-&gt;ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FormPaintable*&gt;(receiver)) return widget-&gt;FormPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MultipleScrollSelectionFormRectPaintable*&gt;(receiver)) return widget-&gt;MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableComposite*&gt;(receiver)) return widget-&gt;PaintableComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SimpleTextPaintable*&gt;(receiver)) return widget-&gt;SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButton*&gt;(receiver)) return widget-&gt;TouchButton::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsMappingPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsPaintable::paint(values...); return receiver-&gt;paint(values...); }(this-&gt;getTouchPaintableP(), graphics));;
</xsl:text>
</xsl:template>

<xsl:template name="part87296">
<xsl:text>    
}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::processGame() -&gt; void{

                        if(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;isTimeTNT(values...)) { if (auto* widget = dynamic_cast&lt;NoTimeDelayHelper*&gt;(receiver)) return widget-&gt;NoTimeDelayHelper::isTimeTNT(values...); return receiver-&gt;isTimeTNT(values...); }(this-&gt;playerTimeDelayHelper)))
                        
                                    {
                                    
                        if(this-&gt;features-&gt;isFeature(this-&gt;soundGameFeature))
                        
                                    {
                                    
                                    }
                                

                                    }
                                
CombatGameCanvas::processGame();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;update(values...)) { if (auto* widget = dynamic_cast&lt;GamePerformanceInitUpdatePaintable*&gt;(receiver)) return widget-&gt;GamePerformanceInitUpdatePaintable::update(values...); if (auto* widget = dynamic_cast&lt;OverlayPaintable*&gt;(receiver)) return widget-&gt;OverlayPaintable::update(values...); if (auto* widget = dynamic_cast&lt;StartIntermissionPaintable*&gt;(receiver)) return widget-&gt;StartIntermissionPaintable::update(values...); return receiver-&gt;update(values...); }(this-&gt;gamePerformanceInitUpdatePaintable));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::processPlayingGame() -&gt; void{
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;reset(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::reset(values...); return receiver-&gt;reset(values...); }(this-&gt;gdNodeStatsFactory));;
    
this-&gt;musicManager-&gt;process();
    
this-&gt;gdGameInputProcessor-&gt;process(this-&gt;gameLayerManager, this-&gt;specialAnimation);
    
CombatGameCanvas::processPlayingGame();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;process(values...)) { if (auto* widget = dynamic_cast&lt;GD0SpecialAnimation*&gt;(receiver)) return widget-&gt;GD0SpecialAnimation::process(values...); if (auto* widget = dynamic_cast&lt;GD1SpecialAnimation*&gt;(receiver)) return widget-&gt;GD1SpecialAnimation::process(values...); return receiver-&gt;process(values...); }(this-&gt;specialAnimation));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;log(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::log(values...); return receiver-&gt;log(values...); }(this-&gt;gdNodeStatsFactory, this-&gt;stringBuilder, this));;
    
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::nextSong(Sound* nextSongSound, int32_t leftVolume, int32_t rightVolume) -&gt; void{
this-&gt;musicManager-&gt;nextSong(nextSongSound, leftVolume, rightVolume);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::endGameThread() -&gt; void{
CombatGameCanvas::endGameThread();
    
this-&gt;musicManager-&gt;stop();
    
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::addCommands() -&gt; void{

    GDGameCommandFactory* gdGameCommandFactory = GDGameCommandFactory::getInstance();;
    

    GameCommandsFactory* gameCommandsFactory = GameCommandsFactory::getInstance();;
    

    MyCommandsFactory* myCommandsFactory = MyCommandsFactory::getInstance();;
    

                        if(DebugFactory::getInstance() != NoDebug::getInstance())
                        
                                    {
                                    this-&gt;addCommand(gameCommandsFactory-&gt;START_TRACE);
    

                                    }
                                
this-&gt;addCommand(gameCommandsFactory-&gt;RESTART_COMMAND);
    
this-&gt;addCommand(myCommandsFactory-&gt;PAUSE_COMMAND);
    
this-&gt;addCommand(gameCommandsFactory-&gt;QUIT_COMMAND);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::handleRawKey(int32_t keyCode, int32_t deviceId, bool repeated) -&gt; void{
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::addKeyInputListener(PlayerGameInput* playerGameInput) -&gt; void{
CombatGameCanvas::addKeyInputListener(playerGameInput);
    
this-&gt;downKeyEventHandler-&gt;getInstanceForPlayer(playerGameInput-&gt;getPlayerInputId())-&gt;addListenerSingleThreaded(playerGameInput);
    
this-&gt;upKeyEventHandler-&gt;getInstanceForPlayer(playerGameInput-&gt;getPlayerInputId())-&gt;addListenerSingleThreaded(playerGameInput);
    
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::removeAllGameKeyInputListenersOnBuild() -&gt; void{
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::removeKeyInputListener(PlayerGameInput* playerGameInput) -&gt; void{
CombatGameCanvas::removeKeyInputListener(playerGameInput);
    
this-&gt;downKeyEventHandler-&gt;removeListener(playerGameInput);
    
this-&gt;upKeyEventHandler-&gt;removeListener(playerGameInput);
    
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::setRunning(bool running) -&gt; void{
CombatGameCanvas::setRunning(running);
    

        try {
            
    Features* features = Features::getInstance();;
    

                        if((features-&gt;isDefault(OpenGLFeatureFactory::getInstance()-&gt;OPENGL) || J2MEUtil::isHTML()) &amp;&amp; !running)
                        
                                    {
                                    
    CurrentDisplayableFactory* currentDisplayableFactory = CurrentDisplayableFactory::getInstance();;
    
currentDisplayableFactory-&gt;clearRunnable();
    
this-&gt;end();
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, SET_RUNNING, &amp;e);
    
}

}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::end2() -&gt; void{
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::end() -&gt; void{

        try {
            CombatGameCanvas::end();
    
this-&gt;musicManager-&gt;stop();
    
this-&gt;cleanupManager();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;reset(values...)) { if (auto* widget = dynamic_cast&lt;GD0SpecialAnimation*&gt;(receiver)) return widget-&gt;GD0SpecialAnimation::reset(values...); if (auto* widget = dynamic_cast&lt;GD1SpecialAnimation*&gt;(receiver)) return widget-&gt;GD1SpecialAnimation::reset(values...); if (auto* widget = dynamic_cast&lt;TitleAnimation*&gt;(receiver)) return widget-&gt;TitleAnimation::reset(values...); return receiver-&gt;reset(values...); }(this-&gt;specialAnimation));;
    
GDGameGlobals::getInstance()-&gt;reset();
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;END);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;END, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEPHASE1CANVAS_CPP</xsl:text>
</xsl:template>

<xsl:template name="part95504">
<xsl:text>/*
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMETITLECANVAS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMETITLECANVAS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class CommandListener;

class Graphics;
class J2MEUtil;
class GDGameStaticInitializerFactory;
class GDGameTitleLevelBuilder;
class AccelerometerSensorFactory;
class AllBinaryOrientationSensor;
class GyroSensorFactory;
class GDGameSoundsFactory;
class BasicArrayList;
class BasicArrayListD;



class OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
class SpecialAnimation;
class GameInfo;
class GameTypeFactory;
class IntermissionFactory;

class DebugFactory;
class NoDebug;
class GDGameCommandFactory;

class GameSpeed;
class ChangedGameFeatureListener;
class Features;
class GameFeature;
class GameFeatureFactory;

#include &lt;org/allbinary/game/combat/canvas/CombatGameCanvas.h&gt;
class GameCommandsFactory;
class BaseMenuBehavior;
class GamePerformanceInitUpdatePaintable;


class PlayerGameInput;
class DownKeyEventHandler;
class UpKeyEventHandler;
class OptimizedGameInputLayerProcessorForCollidableLayer;
class AllBinaryGameLayerManager;


class GroupLayerManagerListener;
class BaseGDNodeStats;
class GDNodeStatsFactory;

class GDResources;


class NoHighScoresFactory;
class GameState;
class OptimizedTickableLayerProcessor;
class ProgressCanvas;
class ProgressCanvasFactory;
class BasicColor;

class SmallBasicColorCacheFactory;
class BasicColorUtil;

class MyCommandsFactory;
class MusicManagerFactory;
class GameNotificationEventHandler;
class CurrentDisplayableFactory;
class OpenGLFeatureFactory;
class NullPaintable;
class InitUpdatePaintable;
class NullInitUpdatePaintable;
class Paintable;
class PaintableInterface;
class ImageCache;
class ImageCacheFactory;
class LayerManagerEventHandler;
class SmallIntegerSingletonFactory;
class AllBinaryVibration;
class AllBinaryMediaManager;
class GameProcessor;
class InitGameProcessor;

class GD1GameMusicFactory;
class PlayerQueue;
class PrimaryPlayerQueueFactory;
class SecondaryPlayerQueueFactory;
class Sound;
class MusicManager;



class TimeDelayHelper;
class StringMaker;
class AbeClientInformationInterface;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameInputProcessor.h") &amp;&amp; __has_include("GDGameInputProcessor.h")
#include "GDGameInputProcessor.h"
#else
class GDGameInputProcessor;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimation.h") &amp;&amp; __has_include("GD1SpecialAnimation.h")
#include "GD1SpecialAnimation.h"
#else
class GD1SpecialAnimation;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/Object.h") &amp;&amp; __has_include("Object.h")
#include "Object.h"
#else
class Object;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameTitleCanvas: public CombatGameCanvas {

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: ImageCache* imageCache;

    private: const std::string GD_LAYOUT_COLOR = "GDLayout2Color";

    private: const int32_t WAIT;

    private: const int32_t portion = 4;

    private: GDResources* gdResources;

    private: BaseGDNodeStats* gdNodeStatsFactory;

    private: StringMaker* stringBuilder;

    private: SpecialAnimation* specialAnimation;

    private: PaintableInterface* tileLayerPaintable;

    private: GDGameInputProcessor* gdGameInputProcessor;

    private: DownKeyEventHandler* downKeyEventHandler;

    private: UpKeyEventHandler* upKeyEventHandler;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: MusicManager* musicManager = {};

    private: AbeClientInformationInterface* abeClientInformation = {};

public: GDGameTitleCanvas(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager);

    public: BaseMenuBehavior* getInGameMenuBehavior();

    private: InitGameProcessor* initGameProcessor;

    /*protected*/ public: void setProcessGameProcessorInit();

    public: void setPlayingGameState();

    public: void open();

    public: void close();

    /*protected*/ public: void initSpecialPaint();

                //@Throws(Exception.constructor)
            
    public: void mediaInit();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void updateTouch();

                //@Throws(Exception.constructor)
            //@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    /*protected*/ public: void initConfigurable(AbeClientInformationInterface* abeClientInformation);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void threadInit();

                //@Throws(Exception.constructor)
            
    public: void buildGame(bool isProgress);

                //@Throws(Exception.constructor)
            
    public: void setGameState(GameState* gameState);

    private: InitUpdatePaintable* gamePerformanceInitUpdatePaintable;

    private: AllBinaryOrientationSensor* gyroOrientationSensor;

    private: AllBinaryOrientationSensor* accelerometerOrientationSensor;

    public: void draw(Graphics* graphics);

    private: TimeDelayHelper* playerTimeDelayHelper;

    private: PlayerQueue* primaryPlayerQueue;

    private: PlayerQueue* secondaryPlayerQueue;

    private: Features* features;

    private: GameFeature* soundGameFeature;

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void processGame();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void processPlayingGame();

    public: void nextSong(Sound* nextSongSound, int32_t leftVolume, int32_t rightVolume);

                //@Throws(Exception.constructor)
            
    public: void endGameThread();

    public: void addCommands();

                //@Throws(Exception.constructor)
            
    public: void handleRawKey(int32_t keyCode, int32_t deviceId, bool repeated);

    public: void addKeyInputListener(PlayerGameInput* playerGameInput);

    public: void removeKeyInputListener(PlayerGameInput* playerGameInput);

    public: void setRunning(bool running);

    public: void end2();

    public: void end();


    public: using CombatGameCanvas::buildGame;
};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMETITLECANVAS_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMETITLECANVAS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMETITLECANVAS_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/CommandListener.h&gt;)
#include &lt;javax/microedition/lcdui/CommandListener.h&gt;
#endif

#if __has_include(&lt;javax/microedition/lcdui/Graphics.h&gt;)
#include &lt;javax/microedition/lcdui/Graphics.h&gt;
#endif
#if __has_include(&lt;org/allbinary/J2MEUtil.h&gt;)
#include &lt;org/allbinary/J2MEUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;)
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/level/GDGameTitleLevelBuilder.h&gt;)
#include &lt;org/allbinary/game/level/GDGameTitleLevelBuilder.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/accelerometer/AccelerometerSensorFactory.h&gt;)
#include &lt;org/allbinary/input/accelerometer/AccelerometerSensorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/gyro/AllBinaryOrientationSensor.h&gt;)
#include &lt;org/allbinary/input/gyro/AllBinaryOrientationSensor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/gyro/GyroSensorFactory.h&gt;)
#include &lt;org/allbinary/input/gyro/GyroSensorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/GDGameSoundsFactory.h&gt;)
#include &lt;org/allbinary/media/audio/GDGameSoundsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif



#if __has_include(&lt;org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.h&gt;)
#include &lt;org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/GameInfo.h&gt;)
#include &lt;org/allbinary/game/GameInfo.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/GameTypeFactory.h&gt;)
#include &lt;org/allbinary/game/GameTypeFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/IntermissionFactory.h&gt;)
#include &lt;org/allbinary/game/IntermissionFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/debug/DebugFactory.h&gt;)
#include &lt;org/allbinary/debug/DebugFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/debug/NoDebug.h&gt;)
#include &lt;org/allbinary/debug/NoDebug.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/GDGameCommandFactory.h&gt;)
#include &lt;org/allbinary/game/GDGameCommandFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/configuration/GameSpeed.h&gt;)
#include &lt;org/allbinary/game/configuration/GameSpeed.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/event/ChangedGameFeatureListener.h&gt;)
#include &lt;org/allbinary/game/configuration/event/ChangedGameFeatureListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/feature/Features.h&gt;)
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/feature/GameFeature.h&gt;)
#include &lt;org/allbinary/game/configuration/feature/GameFeature.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/configuration/feature/GameFeatureFactory.h&gt;)
#include &lt;org/allbinary/game/configuration/feature/GameFeatureFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/combat/canvas/CombatGameCanvas.h&gt;)
#include &lt;org/allbinary/game/combat/canvas/CombatGameCanvas.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/commands/GameCommandsFactory.h&gt;)
#include &lt;org/allbinary/game/commands/GameCommandsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/displayable/canvas/BaseMenuBehavior.h&gt;)
#include &lt;org/allbinary/game/displayable/canvas/BaseMenuBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h&gt;)
</xsl:text>
</xsl:template>

<xsl:template name="part107670">
<xsl:text>#include &lt;org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/input/PlayerGameInput.h&gt;)
#include &lt;org/allbinary/game/input/PlayerGameInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/event/DownKeyEventHandler.h&gt;)
#include &lt;org/allbinary/game/input/event/DownKeyEventHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/event/UpKeyEventHandler.h&gt;)
#include &lt;org/allbinary/game/input/event/UpKeyEventHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.h&gt;)
#include &lt;org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;)
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;)
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/gd/resource/GDResources.h&gt;)
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/score/NoHighScoresFactory.h&gt;)
#include &lt;org/allbinary/game/score/NoHighScoresFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/state/GameState.h&gt;)
#include &lt;org/allbinary/game/state/GameState.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/tick/OptimizedTickableLayerProcessor.h&gt;)
#include &lt;org/allbinary/game/tick/OptimizedTickableLayerProcessor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h&gt;)
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;)
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColor.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;)
#include &lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/music/MusicManagerFactory.h&gt;)
#include &lt;org/allbinary/media/audio/music/MusicManagerFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h&gt;)
#include &lt;org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/opengles/CurrentDisplayableFactory.h&gt;)
#include &lt;org/allbinary/graphics/opengles/CurrentDisplayableFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;)
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/paint/NullPaintable.h&gt;)
#include &lt;org/allbinary/graphics/paint/NullPaintable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/paint/InitUpdatePaintable.h&gt;)
#include &lt;org/allbinary/graphics/paint/InitUpdatePaintable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/paint/NullInitUpdatePaintable.h&gt;)
#include &lt;org/allbinary/graphics/paint/NullInitUpdatePaintable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/paint/Paintable.h&gt;)
#include &lt;org/allbinary/graphics/paint/Paintable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/paint/PaintableInterface.h&gt;)
#include &lt;org/allbinary/graphics/paint/PaintableInterface.h&gt;
#endif
#if __has_include(&lt;org/allbinary/image/ImageCache.h&gt;)
#include &lt;org/allbinary/image/ImageCache.h&gt;
#endif
#if __has_include(&lt;org/allbinary/image/ImageCacheFactory.h&gt;)
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;)
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/AllBinaryVibration.h&gt;)
#include &lt;org/allbinary/media/AllBinaryVibration.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/AllBinaryMediaManager.h&gt;)
#include &lt;org/allbinary/media/audio/AllBinaryMediaManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;)
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;)
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#endif

#if __has_include(&lt;org/allbinary/media/audio/GD1GameMusicFactory.h&gt;)
#include &lt;org/allbinary/media/audio/GD1GameMusicFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/PlayerQueue.h&gt;)
#include &lt;org/allbinary/media/audio/PlayerQueue.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/PrimaryPlayerQueueFactory.h&gt;)
#include &lt;org/allbinary/media/audio/PrimaryPlayerQueueFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/SecondaryPlayerQueueFactory.h&gt;)
#include &lt;org/allbinary/media/audio/SecondaryPlayerQueueFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/Sound.h&gt;)
#include &lt;org/allbinary/media/audio/Sound.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/music/MusicManager.h&gt;)
#include &lt;org/allbinary/media/audio/music/MusicManager.h&gt;
#endif



#if __has_include(&lt;org/allbinary/time/TimeDelayHelper.h&gt;)
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;)
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameInputProcessor.h")
#include "org/allbinary/game/canvas/GDGameInputProcessor.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimation.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/Object.h")
#include "org/allbinary/game/canvas/Object.h"
#endif

        #endif
//@@ABSOURCE@@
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMETITLECANVAS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMETITLECANVAS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGameTitleCanvas.h"
        
#include &lt;org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas.h&gt;
#include &lt;org/allbinary/game/canvas/GDGameTitleCanvas.h&gt;
#include &lt;org/allbinary/game/GDGameMIDlet.h&gt;
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/game/layer/pickup/PickupLayer.h&gt;
#include &lt;org/allbinary/game/layer/weapon/WeaponLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/AdjustedLeftToRightImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/AdjustedRightToLeftImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/sprite/AllBinaryAdjustedSpriteRotationAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GDGameGameCanvas.h&gt;
#include &lt;org/allbinary/game/combat/canvas/CombatGameCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/NullGameCanvas.h&gt;
#include &lt;org/allbinary/game/score/displayable/HighScoreTextBox.h&gt;
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/AdjustedImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/image/BottomToTopImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/LeftToRightImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/RightToLeftImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/TopToBottomImageAnimation.h&gt;
#include &lt;org/allbinary/animation/NullRotationAnimation2.h&gt;
#include &lt;org/allbinary/animation/text/AdjustCustomTextAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/scroller/TerrainPatrolAI.h&gt;
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/configuration/GameDifficultyOptions.h&gt;
#include &lt;org/allbinary/game/configuration/LoadGameForm.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BasicPaintablesCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/DemoCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameInputMappingCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameInputMappingInstructionsCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartCanvas.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/game/map/GDGeographicMap.h&gt;
#include &lt;org/allbinary/game/score/displayable/HighScoresCanvas.h&gt;
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h&gt;
#include &lt;org/allbinary/graphics/form/item/CustomTextBox.h&gt;
#include &lt;org/allbinary/animation/AdjustedVectorAnimation.h&gt;
#include &lt;org/allbinary/animation/ColorLessVectorAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/AutoCompoundRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/CompoundRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/image/AdjustedImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/AdjustedImageArrayAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageArrayBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageArraySpecialAnimation.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part119751">
<xsl:text>#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageSegmentAnimation.h&gt;
#include &lt;org/allbinary/animation/image/sprite/AdjustedSpriteIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/image/sprite/HackRotationSpriteIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/NullIndexedAnimationInner.h&gt;
#include &lt;org/allbinary/animation/special/TitleAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/animation/VectorBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCommandCanvas.h&gt;
#include &lt;org/allbinary/game/input/TestingInputSingleton.h&gt;
#include &lt;org/allbinary/game/layer/geographic/map/ImageMiniMapLayer.h&gt;
#include &lt;org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h&gt;
#include &lt;org/allbinary/game/layer/PlayerGameInputGameLayer.h&gt;
#include &lt;org/allbinary/game/midlet/GameMidlet.h&gt;
#include &lt;org/allbinary/game/paint/OverScanColorFillPaintable.h&gt;
#include &lt;org/allbinary/game/resource/GDGameJ2MEResourceInitialization.h&gt;
#include &lt;org/allbinary/game/score/HighScoresCanvasLevelChangeInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/displayable/screen/CommandForm.h&gt;
#include &lt;org/allbinary/graphics/form/item/SelectableTextItem.h&gt;
#include &lt;org/allbinary/input/motion/touch/action/ReleaseTouchInputToGameKeyEventAction.h&gt;
#include &lt;org/microemu/graphics/form/item/TextItem.h&gt;
#include &lt;javax/microedition/lcdui/NullCanvas.h&gt;
#include &lt;org/allbinary/animation/caption/CaptionAnimationHelper.h&gt;
#include &lt;org/allbinary/animation/caption/CaptionIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/CompoundIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/ScrollBarAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/compound/SliderAnimation.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/ImageAnimation.h&gt;
#include &lt;org/allbinary/animation/image/ImageArrayAnimation.h&gt;
#include &lt;org/allbinary/animation/image/sprite/SpriteIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/image/TweenedImageAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/animation/text/TextAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/AdjustedCircleAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/ARectangleFilledAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/RectangleFilledAdjustedAnimation.h&gt;
#include &lt;org/allbinary/animation/VectorAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h&gt;
#include &lt;org/allbinary/game/ag/layer/pickup/health/HealLayer.h&gt;
#include &lt;org/allbinary/game/ag/layer/pickup/life/LifeLayer.h&gt;
#include &lt;org/allbinary/game/ag/layer/pickup/points/PointsLayer.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/game/configuration/feature/GameFeatureCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/CheatGameInputProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/NullDisplayable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/OverlayPaintable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h&gt;
#include &lt;org/allbinary/game/health/HealthBarTwodAnimation.h&gt;
#include &lt;org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h&gt;
#include &lt;org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h&gt;
#include &lt;org/allbinary/game/init/GDGameResourceInitialization.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/GameInputProcessorComposite.h&gt;
#include &lt;org/allbinary/game/input/PlayerInput.h&gt;
#include &lt;org/allbinary/game/layer/AllBinaryJ2METiledLayer.h&gt;
#include &lt;org/allbinary/game/layer/geographic/map/MiniMapLayer.h&gt;
#include &lt;org/allbinary/game/layer/pickup/IconLayer.h&gt;
#include &lt;org/allbinary/game/layer/waypoint/GDWaypointBehavior2.h&gt;
#include &lt;org/allbinary/game/paint/BasicGameDemoPaintable.h&gt;
#include &lt;org/allbinary/game/paint/ColorFillPaintable.h&gt;
#include &lt;org/allbinary/game/paint/help/InputMappingHelpPaintable.h&gt;
#include &lt;org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/graphics/paint/AnimationCompositePaintable.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintableComposite.h&gt;
#include &lt;org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/microemu/graphics/form/item/CustomCustomItem.h&gt;
#include &lt;org/allbinary/android/input/motion/AllAnalogControllerVisitor.h&gt;
#include &lt;org/allbinary/android/input/motion/button/TouchButtonAndroidResources.h&gt;
#include &lt;org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h&gt;
#include &lt;org/allbinary/android/input/motion/SingleAnalogControllerVisitor.h&gt;
#include &lt;org/allbinary/animation/caption/CaptionAnimation.h&gt;
#include &lt;org/allbinary/animation/caption/CaptionAnimationHelperBase.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/IndexedAnimationBehavior.h&gt;
#include &lt;org/allbinary/animation/vector/CircleAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/CircleFilledAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/LineAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/RectangleAdjustedAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/RectangleAnimation.h&gt;
#include &lt;org/allbinary/animation/vector/RectangleFilledAnimation.h&gt;
#include &lt;org/allbinary/canvas/RunnableCanvasRefreshHelper.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/NextUnremoveableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/SetAndRemoveProcessor.h&gt;
#include &lt;org/allbinary/game/ag/life/HealthIncludingLifeBar.h&gt;
#include &lt;org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h&gt;
#include &lt;org/allbinary/game/configuration/event/GameFeatureEventHandler.h&gt;
#include &lt;org/allbinary/game/configuration/event/GameInitializedEventHandler.h&gt;
#include &lt;org/allbinary/game/configuration/InGameFeatures.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BaseGameBehavior.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BasicPopupMenuPaintable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGamePaintable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndLevelIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasNonBotPaintable.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/health/HealthBar.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/PressGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameInputMapping.h&gt;
#include &lt;org/allbinary/game/input/KeyFactoryInitializer.h&gt;
#include &lt;org/allbinary/game/input/mapping/event/InputMappingEventHandler.h&gt;
#include &lt;org/allbinary/game/input/PCGameInputMapping.h&gt;
#include &lt;org/allbinary/game/layer/AllBinaryTiledLayer.h&gt;
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawing.h&gt;
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h&gt;
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h&gt;
#include &lt;org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h&gt;
#include &lt;org/allbinary/game/layer/PaintableLayerComposite.h&gt;
#include &lt;org/allbinary/game/layer/ScalableProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h&gt;
#include &lt;org/allbinary/game/layer/SWTBlackPaintable.h&gt;
#include &lt;org/allbinary/game/layer/TileLayerItem.h&gt;
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#include &lt;org/allbinary/game/midlet/DemoGameMidletEventHandler.h&gt;
#include &lt;org/allbinary/game/midlet/GameMidletEventHandler.h&gt;
#include &lt;org/allbinary/game/paint/AboutPaintable.h&gt;
#include &lt;org/allbinary/game/paint/ColorFillBasePaintable.h&gt;
#include &lt;org/allbinary/game/paint/FullScreenPaintable.h&gt;
#include &lt;org/allbinary/game/paint/help/HelpPaintable.h&gt;
#include &lt;org/allbinary/game/paint/MainGameDemoStatePaintable.h&gt;
#include &lt;org/allbinary/game/paint/OwnershipPaintable.h&gt;
#include &lt;org/allbinary/game/paint/PressStartMenuPaintable.h&gt;
#include &lt;org/allbinary/game/score/HighScoresPaintable.h&gt;
#include &lt;org/allbinary/game/terrain/TerrainEventHandler.h&gt;
#include &lt;org/allbinary/game/tracking/TrackingEventHandler.h&gt;
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressPaintable.h&gt;
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h&gt;
#include &lt;org/allbinary/graphics/displayable/event/LastDisplayChangeEventHandler.h&gt;
#include &lt;org/allbinary/graphics/displayable/screen/ScreenRepaintProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/FormPaintable.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part131849">
<xsl:text>#include &lt;org/allbinary/graphics/form/FormPlayerGameInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/HorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionFormRectPaintable.h&gt;
#include &lt;org/allbinary/graphics/form/TempHorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/VerticalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/UniformCameraPositionOpenGLProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/UniformLightColorOpenGLProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/UniformLightPositionOpenGLProcessor.h&gt;
#include &lt;org/allbinary/graphics/paint/PaintableComposite.h&gt;
#include &lt;org/allbinary/graphics/paint/SimpleTextPaintable.h&gt;
#include &lt;org/allbinary/graphics/paint/StringLocationPaintable.h&gt;
#include &lt;org/allbinary/input/DirectionalAnalogLocationInputProcessor.h&gt;
#include &lt;org/allbinary/input/event/VirtualKeyboardEventHandler.h&gt;
#include &lt;org/allbinary/input/gyro/GyroSensorUpdateProcessor.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButton.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsMappingPaintable.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintable.h&gt;
#include &lt;org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h&gt;
#include &lt;org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h&gt;
#include &lt;org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#include &lt;org/allbinary/layer/event/ScrollMapEventHandler.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/layer/NullLayer.h&gt;
#include &lt;org/allbinary/logic/io/AbFileInputStream.h&gt;
#include &lt;org/allbinary/logic/io/AbFileOutputStream.h&gt;
#include &lt;org/allbinary/logic/io/NullOutputStream.h&gt;
#include &lt;org/allbinary/logic/io/NullReader.h&gt;
#include &lt;org/allbinary/logic/io/NullWriter.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformation.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/audio/CompositeSound.h&gt;
#include &lt;org/allbinary/media/audio/GDGameSounds.h&gt;
#include &lt;org/allbinary/media/audio/NoPlayer.h&gt;
#include &lt;org/allbinary/media/audio/PCClipWavPlayer.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCellHistoryProgress.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.h&gt;
#include &lt;org/allbinary/midlet/MidletExitProcessor.h&gt;
#include &lt;org/allbinary/physics/movement/BasicConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/physics/movement/ConstantVelocityNotifyViewChangeMovement.h&gt;
#include &lt;org/allbinary/physics/movement/NoZBasicConstantVelocityMovement.h&gt;
#include &lt;org/allbinary/thread/NullABRunnable.h&gt;
#include &lt;org/allbinary/time/NoTimeDelayHelper.h&gt;
#include &lt;org/allbinary/view/event/ViewPositionEventHandler.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/CommandListener.h&gt;

      
#include &lt;javax/microedition/lcdui/Font.h&gt;

      
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;

      
#include &lt;org/allbinary/game/level/GDGameTitleLevelBuilder.h&gt;

      
#include &lt;org/allbinary/input/accelerometer/AccelerometerSensorFactory.h&gt;

      
#include &lt;org/allbinary/input/gyro/AllBinaryOrientationSensor.h&gt;

      
#include &lt;org/allbinary/input/gyro/GyroSensorFactory.h&gt;

      
#include &lt;org/allbinary/media/audio/GDGameSoundsFactory.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/GameInfo.h&gt;

      
#include &lt;org/allbinary/game/GameTypeFactory.h&gt;

      
#include &lt;org/allbinary/game/IntermissionFactory.h&gt;

      
#include &lt;org/allbinary/canvas/FullScreenUtil.h&gt;

      
#include &lt;org/allbinary/debug/DebugFactory.h&gt;

      
#include &lt;org/allbinary/debug/NoDebug.h&gt;

      
#include &lt;org/allbinary/game/GDGameCommandFactory.h&gt;

      
#include &lt;org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.h&gt;

      
#include &lt;org/allbinary/game/configuration/GameSpeed.h&gt;

      
#include &lt;org/allbinary/game/configuration/event/ChangedGameFeatureListener.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/GameFeature.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/GameFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h&gt;

      
#include &lt;org/allbinary/game/combat/canvas/CombatGameCanvas.h&gt;

      
#include &lt;org/allbinary/game/commands/GameCommandsFactory.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/BaseMenuBehavior.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h&gt;

      
#include &lt;org/allbinary/game/identification/GroupFactory.h&gt;

      
#include &lt;org/allbinary/game/input/PlayerGameInput.h&gt;

      
#include &lt;org/allbinary/game/input/event/DownKeyEventHandler.h&gt;

      
#include &lt;org/allbinary/game/input/event/UpKeyEventHandler.h&gt;

      
#include &lt;org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/PaintableLayerComposite.h&gt;

      
#include &lt;org/allbinary/game/layer/PlayerGameInputGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/map/GDGeographicMap.h&gt;

      
#include &lt;org/allbinary/game/gd/resource/GDResources.h&gt;

      
#include &lt;org/allbinary/game/gd/resource/GDLazyResources.h&gt;

      
#include &lt;org/allbinary/game/score/BasicHighScoresFactory.h&gt;

      
#include &lt;org/allbinary/game/score/NoHighScoresFactory.h&gt;

      
#include &lt;org/allbinary/game/state/GameState.h&gt;

      
#include &lt;org/allbinary/game/tick/OptimizedTickableLayerProcessor.h&gt;

      
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h&gt;

      
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;

      
#include &lt;org/allbinary/media/audio/music/MusicManagerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/CurrentDisplayableFactory.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;

      
#include &lt;org/allbinary/graphics/paint/NullPaintable.h&gt;

      
#include &lt;org/allbinary/graphics/paint/InitUpdatePaintable.h&gt;

      
#include &lt;org/allbinary/graphics/paint/NullInitUpdatePaintable.h&gt;

      
#include &lt;org/allbinary/graphics/paint/Paintable.h&gt;

      
#include &lt;org/allbinary/graphics/paint/PaintableInterface.h&gt;

      
#include &lt;org/allbinary/image/ImageCache.h&gt;

      
#include &lt;org/allbinary/image/ImageCacheFactory.h&gt;

      
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/media/AllBinaryVibration.h&gt;

      
#include &lt;org/allbinary/media/audio/AllBinaryMediaManager.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;

      
#include &lt;org/allbinary/game/canvas/GD1LayoutUtil.h&gt;

      
#include &lt;org/allbinary/media/audio/GD1GameMusicFactory.h&gt;

      
#include &lt;org/allbinary/media/audio/PlayerQueue.h&gt;

      
#include &lt;org/allbinary/media/audio/PrimaryPlayerQueueFactory.h&gt;

      
#include &lt;org/allbinary/media/audio/SecondaryPlayerQueueFactory.h&gt;

      
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/media/audio/music/MusicManager.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMap.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.h&gt;

      
#include &lt;org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameInputProcessor.h")
#include "org/allbinary/game/canvas/GDGameInputProcessor.h"
#elif __has_include("GDGameInputProcessor.h")
#include "GDGameInputProcessor.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimation.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimation.h"
#elif __has_include("GD1SpecialAnimation.h")
#include "GD1SpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/Object.h")
#include "org/allbinary/game/canvas/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif


GDGameTitleCanvas::GDGameTitleCanvas(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager) : CombatGameCanvas(commandListener, allBinaryGameLayerManager, NoHighScoresFactory::getInstance(), new GDGameStaticInitializerFactory(), false), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), imageCache(ImageCacheFactory::getInstance()), WAIT(GameSpeed::getInstance()-&gt;getDelay()), gdResources(GDResources::getInstance()), gdNodeStatsFactory(GDNodeStatsFactory::getInstance()), stringBuilder(new StringMaker()), specialAnimation(SpecialAnimation::getInstance()), tileLayerPaintable(NullPaintable::getInstance()), gdGameInputProcessor(new GDGameInputProcessor()), downKeyEventHandler(DownKeyEventHandler::getInstance()), upKeyEventHandler(UpKeyEventHandler::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), initGameProcessor(new InitGameProcessor(this)), gamePerformanceInitUpdatePaintable(new GamePerformanceInitUpdatePaintable()), gyroOrientationSensor(GyroSensorFactory::getInstance()), accelerometerOrientationSensor(AccelerometerSensorFactory::getInstance()), playerTimeDelayHelper(new TimeDelayHelper(2000)), primaryPlayerQueue(PrimaryPlayerQueueFactory::getInstance()), secondaryPlayerQueue(SecondaryPlayerQueueFactory::getInstance()), features(Features::getInstance()), soundGameFeature(GameFeatureFactory::getInstance()-&gt;SOUND){
</xsl:text>
</xsl:template>

<xsl:template name="part145377">
<xsl:text>
                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this-&gt;imageCache-&gt;initProgress();
    

    std::vector&lt;std::string&gt; resourceStringArray = this-&gt;gdResources-&gt;resourceStringArray;;
    
this-&gt;gdResources-&gt;currentLayoutRequiredTotal= static_cast&lt;int32_t&gt;(resourceStringArray.size());
    
this-&gt;abeClientInformation= abeClientInformation;
    
this-&gt;musicManager= MusicManagerFactory::createMusicManager(GD1GameMusicFactory::getInstance()-&gt;soundList);
    
this-&gt;cleanupGame();
    
LayerManagerEventHandler::getInstance()-&gt;addListener(GroupLayerManagerListener::getInstance());
    

    BasicColor* backgroundBasicColor = this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(this-&gt;basicColorUtil-&gt;getARGB(255, 209, 209, 209));;
    

    BasicColor* foregroundBasicColor = this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(this-&gt;basicColorUtil-&gt;getARGB(255, 255 -backgroundBasicColor-&gt;red, 255 -backgroundBasicColor-&gt;green, 255 -backgroundBasicColor-&gt;blue));;
    
this-&gt;gameLayerManager-&gt;setBackgroundBasicColor(backgroundBasicColor);
    
this-&gt;gameLayerManager-&gt;setForegroundBasicColor(foregroundBasicColor);
    
}


    auto GDGameTitleCanvas::getInGameMenuBehavior() -&gt; BaseMenuBehavior*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return BaseMenuBehavior::getInstance();;
}


    auto GDGameTitleCanvas::setProcessGameProcessorInit() -&gt; void{

                        if(ProgressCanvasFactory::getInstance()-&gt;isInGame())
                        
                                    {
                                    this-&gt;setProcessGameProcessor(new GameProcessor(this));
    

                        if(this-&gt;getMainStateProcessor() == this-&gt;initGameProcessor)
                        
                                    {
                                    
                        if(this-&gt;getGameState() == this-&gt;gameStateFactory-&gt;PLAYING_GAME_STATE)
                        
                                    {
                                    this-&gt;setMainStateProcessor(this-&gt;getProcessGameProcessor());
    

                                    }
                                

                                    }
                                

                                    }
                                
                        else {
                            this-&gt;setProcessGameProcessor(this-&gt;initGameProcessor);
    

                        }
                            
}


    auto GDGameTitleCanvas::setPlayingGameState() -&gt; void{
this-&gt;setWait(this-&gt;WAIT);
    
this-&gt;setGameSpecificPaintableP([&amp;]() {
    static thread_local GDGameTitleCanvas* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public Paintable {
    public:
    using Paintable::Paintable;
    GDGameTitleCanvas* outer = anonymousOuter0;

    SpecialAnimation* specialAnimation = GD1SpecialAnimation::getInstance();
    public: void paint(Graphics* graphics){
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;paintXY(values...)) { if (auto* widget = dynamic_cast&lt;TitleAnimation*&gt;(receiver)) return widget-&gt;TitleAnimation::paintXY(values...); return receiver-&gt;paintXY(values...); }(this-&gt;specialAnimation, graphics, int32_t(0), int32_t(0)));;
    
}

    public: void paintThreed(Graphics* graphics){
this-&gt;specialAnimation-&gt;paintThreedXYZ(graphics, int32_t(0), int32_t(0), int32_t(0));
    
}

    };
    return new Anonymous0();
}());
    
}


    auto GDGameTitleCanvas::open() -&gt; void{
CombatGameCanvas::open();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;open(values...)) { if (auto* widget = dynamic_cast&lt;GD0SpecialAnimation*&gt;(receiver)) return widget-&gt;GD0SpecialAnimation::open(values...); if (auto* widget = dynamic_cast&lt;GD1SpecialAnimation*&gt;(receiver)) return widget-&gt;GD1SpecialAnimation::open(values...); return receiver-&gt;open(values...); }(this-&gt;specialAnimation));;
    
}


    auto GDGameTitleCanvas::close() -&gt; void{
CombatGameCanvas::close();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;close(values...)) { if (auto* widget = dynamic_cast&lt;GD0SpecialAnimation*&gt;(receiver)) return widget-&gt;GD0SpecialAnimation::close(values...); if (auto* widget = dynamic_cast&lt;GD1SpecialAnimation*&gt;(receiver)) return widget-&gt;GD1SpecialAnimation::close(values...); return receiver-&gt;close(values...); }(this-&gt;specialAnimation));;
    
}


    auto GDGameTitleCanvas::initSpecialPaint() -&gt; void{
CombatGameCanvas::initSpecialPaint();
    
GameNotificationEventHandler::getInstance()-&gt;enabled= false;
    
this-&gt;setStartIntermissionPaintable(NullInitUpdatePaintable::getInstance());
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleCanvas::mediaInit() -&gt; void{
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, "mediaInit");
    
AllBinaryMediaManager::init(GDGameSoundsFactory::getInstance());
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleCanvas::updateTouch() -&gt; void{

    GameInfo* gameInfo = this-&gt;gameLayerManager-&gt;getGameInfo();;
    
}


                //@Throws(Exception.constructor)
            //@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto GDGameTitleCanvas::initConfigurable(AbeClientInformationInterface* abeClientInformation) -&gt; void{
java::lang::Object::MonitorGuard methodMonitor(this);

        try {
            
    ProgressCanvas* progressCanvas = ProgressCanvasFactory::getInstance();;
    

                        if(ChangedGameFeatureListener::getInstance()-&gt;isChanged())
                        
                                    {
                                    CombatGameCanvas::initConfigurable(abeClientInformation);
    
AllBinaryVibration::init();
    
CombatGameCanvas::initConfigurablePortion(this-&gt;portion);
    
ChangedGameFeatureListener::getInstance()-&gt;setChanged(false);
    

                        if(!this-&gt;isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                                    }
                                
                        else {
                            progressCanvas-&gt;addNormalPortion(4, "Skipping Configurable");
    

                        }
                            

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, "initConfigurable", &amp;e);
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleCanvas::threadInit() -&gt; void{

        try {
            
    int32_t portion = 60;;
    
CombatGameCanvas::initApp(this-&gt;abeClientInformation);
    

                        if(!this-&gt;isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(!this-&gt;isInitialized())
                        
                                    {
                                    
                        if(!this-&gt;isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    ProgressCanvas* progressCanvas = ProgressCanvasFactory::getInstance();;
    
progressCanvas-&gt;addNormalPortion(this-&gt;portion, "Main Processors");
    
this-&gt;setWait(this-&gt;WAIT);
    
this-&gt;loadState();
    

    BasicArrayList* list = new BasicArrayListD();;
    

    Features* features = Features::getInstance();;
    

    GameFeatureFactory* gameFeatureFactory = GameFeatureFactory::getInstance();;
    

                        if(features-&gt;isFeature(gameFeatureFactory-&gt;ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(list, new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer()));;
    

                                    }
                                

                        if(features-&gt;isFeature(gameFeatureFactory-&gt;GAME_INPUT_LAYER_PROCESSOR))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(list, new OptimizedGameInputLayerProcessorForCollidableLayer()));;
    

                                    }
                                

                        if(features-&gt;isFeature(gameFeatureFactory-&gt;TICKABLE_LAYER_PROCESSOR))
                        
                                    {
                                    ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(list, new OptimizedTickableLayerProcessor()));;
    

                                    }
                                
this-&gt;gameLayerManager-&gt;setLayerProcessorList(list);
    
progressCanvas-&gt;addNormalPortion(this-&gt;portion, "Initializing Game");
    

                                    }
                                
this-&gt;addPlayerGameInput(this-&gt;gdGameInputProcessor-&gt;getPlayerGameInput());
    
this-&gt;buildGame(false);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, "_init", &amp;e);
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleCanvas::buildGame(bool isProgress) -&gt; void{
this-&gt;specialAnimation= GD1SpecialAnimation::getInstance(this, this-&gt;gameLayerManager);
    
this-&gt;setPlayingGameState();
    
this-&gt;loadResources(this-&gt;gameLayerManager-&gt;getGameInfo()-&gt;getCurrentLevel());
    

    ProgressCanvas* progressCanvas = ProgressCanvasFactory::getInstance();;
    

    int32_t portion = 30;;
    

                        if(isProgress &amp;&amp; this-&gt;isMainCanvas())
                        
                                    {
                                    progressCanvas-&gt;start();
</xsl:text>
</xsl:template>

<xsl:template name="part157456">
<xsl:text>    
this-&gt;getCustomCommandListener()-&gt;commandAction(MyCommandsFactory::getInstance()-&gt;SET_DISPLAYABLE, progressCanvas);
    
portion= 4;
    

                                    }
                                
PrimaryPlayerQueueFactory::getInstance()-&gt;clear();
    
SecondaryPlayerQueueFactory::getInstance()-&gt;clear();
    

                        if(!this-&gt;isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
progressCanvas-&gt;addNormalPortion(this-&gt;portion, "Building Game Level");
    

    AllBinaryGameLayerManager* layerManager = this-&gt;getLayerManager();;
    
(new GDGameTitleLevelBuilder(layerManager))-&gt;build();
    
progressCanvas-&gt;addNormalPortion(this-&gt;portion, "Set Background");
    

                        if(!this-&gt;isRunning())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
progressCanvas-&gt;addNormalPortion(this-&gt;portion, "Ending Custom Build");
    

                        if(this-&gt;gameLayerManager-&gt;getGameInfo()-&gt;getGameType() != GameTypeFactory::getInstance()-&gt;BOT)
                        
                                    {
                                    
                                    }
                                
CombatGameCanvas::buildGame(this-&gt;portion);
    
this-&gt;getStartIntermissionInterface()-&gt;setEnabled(true);
    
this-&gt;getEndLevelIntermissionInterface()-&gt;setEnabled(false);
    
this-&gt;setGameState(this-&gt;gameStateFactory-&gt;PLAYING_GAME_STATE);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleCanvas::setGameState(GameState* gameState) -&gt; void{
CombatGameCanvas::setGameState(gameState);
    

    IntermissionFactory* intermissionFactory = IntermissionFactory::getInstance();;
    

                        if(this-&gt;getGameState() == this-&gt;gameStateFactory-&gt;PLAYING_GAME_STATE)
                        
                                    {
                                    this-&gt;setMainStateProcessor(this-&gt;getProcessGameProcessor());
    

                                    }
                                
                             else 
                        if(this-&gt;getGameState() == intermissionFactory-&gt;WAIT_LEVEL_INTERMISSION_GAME_STATE || this-&gt;getGameState() == intermissionFactory-&gt;SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this-&gt;getGameState() == intermissionFactory-&gt;SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)
                        
                                    {
                                    
                                    }
                                
                        else {
                            this-&gt;setMainStateProcessor(this-&gt;getProcessGameProcessor());
    

                        }
                            
}


    auto GDGameTitleCanvas::draw(Graphics* graphics) -&gt; void{
this-&gt;clear(graphics);
    
this-&gt;basicSetColorUtil-&gt;setBasicColorP(graphics, this-&gt;gameLayerManager-&gt;getForegroundBasicColor());
    
this-&gt;tileLayerPaintable-&gt;paint(graphics);
    
this-&gt;gameLayerManager-&gt;paint(graphics, int32_t(0), int32_t(0));
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;paint(values...)) { if (auto* widget = dynamic_cast&lt;OverScanColorFillPaintable*&gt;(receiver)) return widget-&gt;OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationDamageFloaters*&gt;(receiver)) return widget-&gt;AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;PtsDamageFloaters*&gt;(receiver)) return widget-&gt;PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;BufferedGameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GamePerformanceInitUpdatePaintable*&gt;(receiver)) return widget-&gt;GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OverlayPaintable*&gt;(receiver)) return widget-&gt;OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;StartIntermissionPaintable*&gt;(receiver)) return widget-&gt;StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;BasicGameDemoPaintable*&gt;(receiver)) return widget-&gt;BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillPaintable*&gt;(receiver)) return widget-&gt;ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;InputMappingHelpPaintable*&gt;(receiver)) return widget-&gt;InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationCompositePaintable*&gt;(receiver)) return widget-&gt;AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthIncludingLifeBar*&gt;(receiver)) return widget-&gt;HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast&lt;BasicPopupMenuPaintable*&gt;(receiver)) return widget-&gt;BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;EndGamePaintable*&gt;(receiver)) return widget-&gt;EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasNonBotPaintable*&gt;(receiver)) return widget-&gt;GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthBar*&gt;(receiver)) return widget-&gt;HealthBar::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableLayerComposite*&gt;(receiver)) return widget-&gt;PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SWTBlackPaintable*&gt;(receiver)) return widget-&gt;SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AboutPaintable*&gt;(receiver)) return widget-&gt;AboutPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillBasePaintable*&gt;(receiver)) return widget-&gt;ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FullScreenPaintable*&gt;(receiver)) return widget-&gt;FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HelpPaintable*&gt;(receiver)) return widget-&gt;HelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MainGameDemoStatePaintable*&gt;(receiver)) return widget-&gt;MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OwnershipPaintable*&gt;(receiver)) return widget-&gt;OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PressStartMenuPaintable*&gt;(receiver)) return widget-&gt;PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HighScoresPaintable*&gt;(receiver)) return widget-&gt;HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ProgressPaintable*&gt;(receiver)) return widget-&gt;ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FormPaintable*&gt;(receiver)) return widget-&gt;FormPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MultipleScrollSelectionFormRectPaintable*&gt;(receiver)) return widget-&gt;MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableComposite*&gt;(receiver)) return widget-&gt;PaintableComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SimpleTextPaintable*&gt;(receiver)) return widget-&gt;SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButton*&gt;(receiver)) return widget-&gt;TouchButton::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsMappingPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsPaintable::paint(values...); return receiver-&gt;paint(values...); }(this-&gt;nonBotPaintable, graphics));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;paint(values...)) { if (auto* widget = dynamic_cast&lt;OverScanColorFillPaintable*&gt;(receiver)) return widget-&gt;OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationDamageFloaters*&gt;(receiver)) return widget-&gt;AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;PtsDamageFloaters*&gt;(receiver)) return widget-&gt;PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;BufferedGameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GamePerformanceInitUpdatePaintable*&gt;(receiver)) return widget-&gt;GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OverlayPaintable*&gt;(receiver)) return widget-&gt;OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;StartIntermissionPaintable*&gt;(receiver)) return widget-&gt;StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;BasicGameDemoPaintable*&gt;(receiver)) return widget-&gt;BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillPaintable*&gt;(receiver)) return widget-&gt;ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;InputMappingHelpPaintable*&gt;(receiver)) return widget-&gt;InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationCompositePaintable*&gt;(receiver)) return widget-&gt;AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthIncludingLifeBar*&gt;(receiver)) return widget-&gt;HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast&lt;BasicPopupMenuPaintable*&gt;(receiver)) return widget-&gt;BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;EndGamePaintable*&gt;(receiver)) return widget-&gt;EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasNonBotPaintable*&gt;(receiver)) return widget-&gt;GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthBar*&gt;(receiver)) return widget-&gt;HealthBar::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableLayerComposite*&gt;(receiver)) return widget-&gt;PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SWTBlackPaintable*&gt;(receiver)) return widget-&gt;SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AboutPaintable*&gt;(receiver)) return widget-&gt;AboutPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillBasePaintable*&gt;(receiver)) return widget-&gt;ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FullScreenPaintable*&gt;(receiver)) return widget-&gt;FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HelpPaintable*&gt;(receiver)) return widget-&gt;HelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MainGameDemoStatePaintable*&gt;(receiver)) return widget-&gt;MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OwnershipPaintable*&gt;(receiver)) return widget-&gt;OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PressStartMenuPaintable*&gt;(receiver)) return widget-&gt;PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HighScoresPaintable*&gt;(receiver)) return widget-&gt;HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ProgressPaintable*&gt;(receiver)) return widget-&gt;ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FormPaintable*&gt;(receiver)) return widget-&gt;FormPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MultipleScrollSelectionFormRectPaintable*&gt;(receiver)) return widget-&gt;MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableComposite*&gt;(receiver)) return widget-&gt;PaintableComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SimpleTextPaintable*&gt;(receiver)) return widget-&gt;SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButton*&gt;(receiver)) return widget-&gt;TouchButton::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsMappingPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsPaintable::paint(values...); return receiver-&gt;paint(values...); }(this-&gt;gameSpecificPaintable, graphics));;
</xsl:text>
</xsl:template>

<xsl:template name="part170964">
<xsl:text>    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;paint(values...)) { if (auto* widget = dynamic_cast&lt;OverScanColorFillPaintable*&gt;(receiver)) return widget-&gt;OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationDamageFloaters*&gt;(receiver)) return widget-&gt;AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;PtsDamageFloaters*&gt;(receiver)) return widget-&gt;PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;BufferedGameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GamePerformanceInitUpdatePaintable*&gt;(receiver)) return widget-&gt;GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OverlayPaintable*&gt;(receiver)) return widget-&gt;OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;StartIntermissionPaintable*&gt;(receiver)) return widget-&gt;StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;BasicGameDemoPaintable*&gt;(receiver)) return widget-&gt;BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillPaintable*&gt;(receiver)) return widget-&gt;ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;InputMappingHelpPaintable*&gt;(receiver)) return widget-&gt;InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationCompositePaintable*&gt;(receiver)) return widget-&gt;AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthIncludingLifeBar*&gt;(receiver)) return widget-&gt;HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast&lt;BasicPopupMenuPaintable*&gt;(receiver)) return widget-&gt;BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;EndGamePaintable*&gt;(receiver)) return widget-&gt;EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasNonBotPaintable*&gt;(receiver)) return widget-&gt;GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthBar*&gt;(receiver)) return widget-&gt;HealthBar::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableLayerComposite*&gt;(receiver)) return widget-&gt;PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SWTBlackPaintable*&gt;(receiver)) return widget-&gt;SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AboutPaintable*&gt;(receiver)) return widget-&gt;AboutPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillBasePaintable*&gt;(receiver)) return widget-&gt;ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FullScreenPaintable*&gt;(receiver)) return widget-&gt;FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HelpPaintable*&gt;(receiver)) return widget-&gt;HelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MainGameDemoStatePaintable*&gt;(receiver)) return widget-&gt;MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OwnershipPaintable*&gt;(receiver)) return widget-&gt;OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PressStartMenuPaintable*&gt;(receiver)) return widget-&gt;PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HighScoresPaintable*&gt;(receiver)) return widget-&gt;HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ProgressPaintable*&gt;(receiver)) return widget-&gt;ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FormPaintable*&gt;(receiver)) return widget-&gt;FormPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MultipleScrollSelectionFormRectPaintable*&gt;(receiver)) return widget-&gt;MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableComposite*&gt;(receiver)) return widget-&gt;PaintableComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SimpleTextPaintable*&gt;(receiver)) return widget-&gt;SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButton*&gt;(receiver)) return widget-&gt;TouchButton::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsMappingPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsPaintable::paint(values...); return receiver-&gt;paint(values...); }(this-&gt;touchPaintable, graphics));;
    
this-&gt;screenCapture-&gt;saveFrame();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;paint(values...)) { if (auto* widget = dynamic_cast&lt;OverScanColorFillPaintable*&gt;(receiver)) return widget-&gt;OverScanColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationDamageFloaters*&gt;(receiver)) return widget-&gt;AnimationDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;PtsDamageFloaters*&gt;(receiver)) return widget-&gt;PtsDamageFloaters::paint(values...); if (auto* widget = dynamic_cast&lt;BufferedGameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;BufferedGameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasPaintHelper*&gt;(receiver)) return widget-&gt;GameCanvasPaintHelper::paint(values...); if (auto* widget = dynamic_cast&lt;GamePerformanceInitUpdatePaintable*&gt;(receiver)) return widget-&gt;GamePerformanceInitUpdatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OverlayPaintable*&gt;(receiver)) return widget-&gt;OverlayPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;StartIntermissionPaintable*&gt;(receiver)) return widget-&gt;StartIntermissionPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;BasicGameDemoPaintable*&gt;(receiver)) return widget-&gt;BasicGameDemoPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillPaintable*&gt;(receiver)) return widget-&gt;ColorFillPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;InputMappingHelpPaintable*&gt;(receiver)) return widget-&gt;InputMappingHelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AnimationCompositePaintable*&gt;(receiver)) return widget-&gt;AnimationCompositePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthIncludingLifeBar*&gt;(receiver)) return widget-&gt;HealthIncludingLifeBar::paint(values...); if (auto* widget = dynamic_cast&lt;BasicPopupMenuPaintable*&gt;(receiver)) return widget-&gt;BasicPopupMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;EndGamePaintable*&gt;(receiver)) return widget-&gt;EndGamePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;GameCanvasNonBotPaintable*&gt;(receiver)) return widget-&gt;GameCanvasNonBotPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HealthBar*&gt;(receiver)) return widget-&gt;HealthBar::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableLayerComposite*&gt;(receiver)) return widget-&gt;PaintableLayerComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SWTBlackPaintable*&gt;(receiver)) return widget-&gt;SWTBlackPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;AboutPaintable*&gt;(receiver)) return widget-&gt;AboutPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ColorFillBasePaintable*&gt;(receiver)) return widget-&gt;ColorFillBasePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FullScreenPaintable*&gt;(receiver)) return widget-&gt;FullScreenPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HelpPaintable*&gt;(receiver)) return widget-&gt;HelpPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MainGameDemoStatePaintable*&gt;(receiver)) return widget-&gt;MainGameDemoStatePaintable::paint(values...); if (auto* widget = dynamic_cast&lt;OwnershipPaintable*&gt;(receiver)) return widget-&gt;OwnershipPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PressStartMenuPaintable*&gt;(receiver)) return widget-&gt;PressStartMenuPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;HighScoresPaintable*&gt;(receiver)) return widget-&gt;HighScoresPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;ProgressPaintable*&gt;(receiver)) return widget-&gt;ProgressPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;FormPaintable*&gt;(receiver)) return widget-&gt;FormPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;MultipleScrollSelectionFormRectPaintable*&gt;(receiver)) return widget-&gt;MultipleScrollSelectionFormRectPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;PaintableComposite*&gt;(receiver)) return widget-&gt;PaintableComposite::paint(values...); if (auto* widget = dynamic_cast&lt;SimpleTextPaintable*&gt;(receiver)) return widget-&gt;SimpleTextPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButton*&gt;(receiver)) return widget-&gt;TouchButton::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsMappingPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsMappingPaintable::paint(values...); if (auto* widget = dynamic_cast&lt;TouchButtonsPaintable*&gt;(receiver)) return widget-&gt;TouchButtonsPaintable::paint(values...); return receiver-&gt;paint(values...); }(this-&gt;getTouchPaintableP(), graphics));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleCanvas::processGame() -&gt; void{

                        if(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;isTimeTNT(values...)) { if (auto* widget = dynamic_cast&lt;NoTimeDelayHelper*&gt;(receiver)) return widget-&gt;NoTimeDelayHelper::isTimeTNT(values...); return receiver-&gt;isTimeTNT(values...); }(this-&gt;playerTimeDelayHelper)))
                        
                                    {
                                    
                        if(this-&gt;features-&gt;isFeature(this-&gt;soundGameFeature))
                        
                                    {
                                    
                                    }
                                

                                    }
                                
CombatGameCanvas::processGame();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;update(values...)) { if (auto* widget = dynamic_cast&lt;GamePerformanceInitUpdatePaintable*&gt;(receiver)) return widget-&gt;GamePerformanceInitUpdatePaintable::update(values...); if (auto* widget = dynamic_cast&lt;OverlayPaintable*&gt;(receiver)) return widget-&gt;OverlayPaintable::update(values...); if (auto* widget = dynamic_cast&lt;StartIntermissionPaintable*&gt;(receiver)) return widget-&gt;StartIntermissionPaintable::update(values...); return receiver-&gt;update(values...); }(this-&gt;gamePerformanceInitUpdatePaintable));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleCanvas::processPlayingGame() -&gt; void{
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;reset(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::reset(values...); return receiver-&gt;reset(values...); }(this-&gt;gdNodeStatsFactory));;
    
this-&gt;musicManager-&gt;process();
    
this-&gt;gdGameInputProcessor-&gt;process(this-&gt;gameLayerManager, this-&gt;specialAnimation);
    
CombatGameCanvas::processPlayingGame();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;process(values...)) { if (auto* widget = dynamic_cast&lt;GD0SpecialAnimation*&gt;(receiver)) return widget-&gt;GD0SpecialAnimation::process(values...); if (auto* widget = dynamic_cast&lt;GD1SpecialAnimation*&gt;(receiver)) return widget-&gt;GD1SpecialAnimation::process(values...); return receiver-&gt;process(values...); }(this-&gt;specialAnimation));;
</xsl:text>
</xsl:template>

<xsl:template name="part183281">
<xsl:text>    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;log(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::log(values...); return receiver-&gt;log(values...); }(this-&gt;gdNodeStatsFactory, this-&gt;stringBuilder, this));;
    
}


    auto GDGameTitleCanvas::nextSong(Sound* nextSongSound, int32_t leftVolume, int32_t rightVolume) -&gt; void{
this-&gt;musicManager-&gt;nextSong(nextSongSound, leftVolume, rightVolume);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleCanvas::endGameThread() -&gt; void{
CombatGameCanvas::endGameThread();
    
this-&gt;musicManager-&gt;stop();
    
}


    auto GDGameTitleCanvas::addCommands() -&gt; void{

    GDGameCommandFactory* gdGameCommandFactory = GDGameCommandFactory::getInstance();;
    

    GameCommandsFactory* gameCommandsFactory = GameCommandsFactory::getInstance();;
    

    MyCommandsFactory* myCommandsFactory = MyCommandsFactory::getInstance();;
    

                        if(DebugFactory::getInstance() != NoDebug::getInstance())
                        
                                    {
                                    this-&gt;addCommand(gameCommandsFactory-&gt;START_TRACE);
    

                                    }
                                
this-&gt;addCommand(gameCommandsFactory-&gt;RESTART_COMMAND);
    
this-&gt;addCommand(myCommandsFactory-&gt;PAUSE_COMMAND);
    
this-&gt;addCommand(gameCommandsFactory-&gt;QUIT_COMMAND);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameTitleCanvas::handleRawKey(int32_t keyCode, int32_t deviceId, bool repeated) -&gt; void{
}


    auto GDGameTitleCanvas::addKeyInputListener(PlayerGameInput* playerGameInput) -&gt; void{
CombatGameCanvas::addKeyInputListener(playerGameInput);
    
this-&gt;downKeyEventHandler-&gt;getInstanceForPlayer(playerGameInput-&gt;getPlayerInputId())-&gt;addListenerSingleThreaded(playerGameInput);
    
this-&gt;upKeyEventHandler-&gt;getInstanceForPlayer(playerGameInput-&gt;getPlayerInputId())-&gt;addListenerSingleThreaded(playerGameInput);
    
}


    auto GDGameTitleCanvas::removeKeyInputListener(PlayerGameInput* playerGameInput) -&gt; void{
CombatGameCanvas::removeKeyInputListener(playerGameInput);
    
this-&gt;downKeyEventHandler-&gt;removeListener(playerGameInput);
    
this-&gt;upKeyEventHandler-&gt;removeListener(playerGameInput);
    
}


    auto GDGameTitleCanvas::setRunning(bool running) -&gt; void{
CombatGameCanvas::setRunning(running);
    

        try {
            
    Features* features = Features::getInstance();;
    

                        if((features-&gt;isDefault(OpenGLFeatureFactory::getInstance()-&gt;OPENGL) || J2MEUtil::isHTML()) &amp;&amp; !running)
                        
                                    {
                                    
    CurrentDisplayableFactory* currentDisplayableFactory = CurrentDisplayableFactory::getInstance();;
    
currentDisplayableFactory-&gt;clearRunnable();
    
this-&gt;end();
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, SET_RUNNING, &amp;e);
    
}

}


    auto GDGameTitleCanvas::end2() -&gt; void{
}


    auto GDGameTitleCanvas::end() -&gt; void{

        try {
            CombatGameCanvas::end();
    
this-&gt;musicManager-&gt;stop();
    
this-&gt;cleanupManager();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;reset(values...)) { if (auto* widget = dynamic_cast&lt;GD0SpecialAnimation*&gt;(receiver)) return widget-&gt;GD0SpecialAnimation::reset(values...); if (auto* widget = dynamic_cast&lt;GD1SpecialAnimation*&gt;(receiver)) return widget-&gt;GD1SpecialAnimation::reset(values...); if (auto* widget = dynamic_cast&lt;TitleAnimation*&gt;(receiver)) return widget-&gt;TitleAnimation::reset(values...); return receiver-&gt;reset(values...); }(this-&gt;specialAnimation));;
    
GDGameGlobals::getInstance()-&gt;reset();
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;END);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;END, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMETITLECANVAS_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
