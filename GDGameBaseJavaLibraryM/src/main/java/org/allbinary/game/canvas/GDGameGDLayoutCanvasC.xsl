<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">C23 desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>CANVAS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>CANVAS_H
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

#include &lt;ctype.h&gt;
#include &lt;math.h&gt;
#include &lt;stdint.h&gt;
#include &lt;stdio.h&gt;
#include &lt;stdlib.h&gt;
#include &lt;string.h&gt;
#include &lt;strings.h&gt;
#include "allbinary_java.h"
typedef struct GDGameInputProcessor GDGameInputProcessor;
typedef struct GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation;
typedef struct GDGameGlobals GDGameGlobals;
typedef struct CommandListener CommandListener;
typedef struct Graphics Graphics;
typedef struct J2MEUtil J2MEUtil;
typedef struct GDGameStaticInitializerFactory GDGameStaticInitializerFactory;
typedef struct GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;
typedef struct AccelerometerSensorFactory AccelerometerSensorFactory;
typedef struct AllBinaryOrientationSensor AllBinaryOrientationSensor;
typedef struct GyroSensorFactory GyroSensorFactory;
typedef struct GDGameSoundsFactory GDGameSoundsFactory;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
typedef struct SpecialAnimation SpecialAnimation;
typedef struct GameInfo GameInfo;
typedef struct GameTypeFactory GameTypeFactory;
typedef struct IntermissionFactory IntermissionFactory;
typedef struct FullScreenUtil FullScreenUtil;
typedef struct DebugFactory DebugFactory;
typedef struct NoDebug NoDebug;
typedef struct GDGameCommandFactory GDGameCommandFactory;
typedef struct GameSpeed GameSpeed;
typedef struct ChangedGameFeatureListener ChangedGameFeatureListener;
typedef struct Features Features;
typedef struct GameFeature GameFeature;
typedef struct GameFeatureFactory GameFeatureFactory;
typedef struct CombatGameCanvas CombatGameCanvas;
typedef struct GameCommandsFactory GameCommandsFactory;
typedef struct BaseMenuBehavior BaseMenuBehavior;
typedef struct GamePerformanceInitUpdatePaintable GamePerformanceInitUpdatePaintable;
typedef struct PlayerGameInput PlayerGameInput;
typedef struct DownKeyEventHandler DownKeyEventHandler;
typedef struct UpKeyEventHandler UpKeyEventHandler;
typedef struct OptimizedGameInputLayerProcessorForCollidableLayer OptimizedGameInputLayerProcessorForCollidableLayer;
typedef struct AllBinaryGameLayerManager AllBinaryGameLayerManager;
typedef struct GroupLayerManagerListener GroupLayerManagerListener;
typedef struct BaseGDNodeStats BaseGDNodeStats;
typedef struct GDNodeStatsFactory GDNodeStatsFactory;
typedef struct GDResources GDResources;
typedef struct NoHighScoresFactory NoHighScoresFactory;
typedef struct GameState GameState;
typedef struct OptimizedTickableLayerProcessor OptimizedTickableLayerProcessor;
typedef struct ProgressCanvas ProgressCanvas;
typedef struct ProgressCanvasFactory ProgressCanvasFactory;
typedef struct BasicColor BasicColor;
typedef struct SmallBasicColorCacheFactory SmallBasicColorCacheFactory;
typedef struct BasicColorUtil BasicColorUtil;
typedef struct MyCommandsFactory MyCommandsFactory;
typedef struct MusicManagerFactory MusicManagerFactory;
typedef struct GameNotificationEventHandler GameNotificationEventHandler;
typedef struct CurrentDisplayableFactory CurrentDisplayableFactory;
typedef struct OpenGLFeatureFactory OpenGLFeatureFactory;
typedef struct NullPaintable NullPaintable;
typedef struct InitUpdatePaintable InitUpdatePaintable;
typedef struct NullInitUpdatePaintable NullInitUpdatePaintable;
typedef struct Paintable Paintable;
typedef struct PaintableInterface PaintableInterface;
typedef struct ImageCache ImageCache;
typedef struct ImageCacheFactory ImageCacheFactory;
typedef struct LayerManagerEventHandler LayerManagerEventHandler;
typedef struct SmallIntegerSingletonFactory SmallIntegerSingletonFactory;
typedef struct AllBinaryVibration AllBinaryVibration;
typedef struct AllBinaryMediaManager AllBinaryMediaManager;
typedef struct GameProcessor GameProcessor;
typedef struct InitGameProcessor InitGameProcessor;
typedef struct GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory;
typedef struct PlayerQueue PlayerQueue;
typedef struct PrimaryPlayerQueueFactory PrimaryPlayerQueueFactory;
typedef struct SecondaryPlayerQueueFactory SecondaryPlayerQueueFactory;
typedef struct Sound Sound;
typedef struct MusicManager MusicManager;
typedef struct TimeDelayHelper TimeDelayHelper;
typedef struct StringMaker StringMaker;
typedef struct AbeClientInformationInterface AbeClientInformationInterface;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "javax/microedition/lcdui/Font.h"
// #include "org/allbinary/string/CommonStrings.h"
// #include "org/allbinary/logic/string/StringUtil.h"
// #include "org/allbinary/logic/communication/log/LogUtil.h"
// #include "org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.h"
// #include "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h"
#include "org/allbinary/game/combat/canvas/CombatGameCanvas.h"
// #include "org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h"
// #include "org/allbinary/game/identification/GroupFactory.h"
// #include "org/allbinary/game/layer/PaintableLayerComposite.h"
// #include "org/allbinary/game/layer/PlayerGameInputGameLayer.h"
// #include "org/allbinary/game/map/GDGeographicMap.h"
// #include "org/allbinary/game/gd/resource/GDLazyResources.h"
// #include "org/allbinary/game/score/BasicHighScoresFactory.h"
// #include "org/allbinary/graphics/color/BasicColorFactory.h"
// #include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
// #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.h"
// #include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
// #include "org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.h"
// #include "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
struct GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas {
    CombatGameCanvas base;
    BasicColorUtil* basicColorUtil;
    SmallBasicColorCacheFactory* smallBasicColorCacheFactory;
    ImageCache* imageCache;
    const char* GD_LAYOUT_COLOR;
    int32_t WAIT;
    int32_t portion;
    GDResources* gdResources;
    BaseGDNodeStats* gdNodeStatsFactory;
    StringMaker* stringBuilder;
    SpecialAnimation* specialAnimation;
    PaintableInterface* tileLayerPaintable;
    GDGameInputProcessor* gdGameInputProcessor;
    DownKeyEventHandler* downKeyEventHandler;
    UpKeyEventHandler* upKeyEventHandler;
    SmallIntegerSingletonFactory* smallIntegerSingletonFactory;
    MusicManager* musicManager;
    AbeClientInformationInterface* abeClientInformation;
    InitGameProcessor* initGameProcessor;
    InitUpdatePaintable* gamePerformanceInitUpdatePaintable;
    AllBinaryOrientationSensor* gyroOrientationSensor;
    AllBinaryOrientationSensor* accelerometerOrientationSensor;
    TimeDelayHelper* playerTimeDelayHelper;
    PlayerQueue* primaryPlayerQueue;
    PlayerQueue* secondaryPlayerQueue;
    Features* features;
    GameFeature* soundGameFeature;
};


GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_new(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_init(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager);

BaseMenuBehavior* GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_getInGameMenuBehavior(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setProcessGameProcessorInit(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setPlayingGameState(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_open(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_close(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initSpecialPaint(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_mediaInit(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_updateTouch(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initConfigurable(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, AbeClientInformationInterface* abeClientInformation);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_threadInit(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_buildGame(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, bool isProgress);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setGameState(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, GameState* gameState);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_draw(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, Graphics* graphics);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_processGame(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_processPlayingGame(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_nextSong(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, Sound* nextSongSound, int32_t leftVolume, int32_t rightVolume);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_endGameThread(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_addCommands(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_handleRawKey(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, int32_t keyCode, int32_t deviceId, bool repeated);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_addKeyInputListener(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, PlayerGameInput* playerGameInput);

</xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_removeAllGameKeyInputListenersOnBuild(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);
</xsl:text></xsl:if>
<xsl:text>
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_removeKeyInputListener(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, PlayerGameInput* playerGameInput);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setRunning(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, bool running);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end2(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this);
#define GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_new3 GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_new
#define GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_init3 GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>CANVAS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>CANVAS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>CANVAS_H_AFTER_STRUCT

// #include "javax/microedition/lcdui/Font.h"
// #include "org/allbinary/string/CommonStrings.h"
// #include "org/allbinary/logic/string/StringUtil.h"
// #include "org/allbinary/logic/communication/log/LogUtil.h"
// #include "org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.h"
// #include "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h"
#include "org/allbinary/game/combat/canvas/CombatGameCanvas.h"
// #include "org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h"
// #include "org/allbinary/game/identification/GroupFactory.h"
// #include "org/allbinary/game/layer/PaintableLayerComposite.h"
// #include "org/allbinary/game/layer/PlayerGameInputGameLayer.h"
// #include "org/allbinary/game/map/GDGeographicMap.h"
// #include "org/allbinary/game/gd/resource/GDLazyResources.h"
// #include "org/allbinary/game/score/BasicHighScoresFactory.h"
// #include "org/allbinary/graphics/color/BasicColorFactory.h"
// #include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
// #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.h"
// #include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
// #include "org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.h"
// #include "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h"

#if __has_include("org/allbinary/input/gyro/AllBinaryOrientationSensor.h")
#include "org/allbinary/input/gyro/AllBinaryOrientationSensor.h"
#endif
#if __has_include("org/allbinary/animation/special/SpecialAnimation.h")
#include "org/allbinary/animation/special/SpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/Features.h")
#include "org/allbinary/game/configuration/feature/Features.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/GameFeature.h")
#include "org/allbinary/game/configuration/feature/GameFeature.h"
#endif
#if __has_include("org/allbinary/game/input/event/DownKeyEventHandler.h")
#include "org/allbinary/game/input/event/DownKeyEventHandler.h"
#endif
#if __has_include("org/allbinary/game/input/event/UpKeyEventHandler.h")
#include "org/allbinary/game/input/event/UpKeyEventHandler.h"
#endif
#if __has_include("org/allbinary/game/layout/BaseGDNodeStats.h")
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/gd/resource/GDResources.h")
#include "org/allbinary/game/gd/resource/GDResources.h"
#endif
#if __has_include("org/allbinary/graphics/color/SmallBasicColorCacheFactory.h")
#include "org/allbinary/graphics/color/SmallBasicColorCacheFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorUtil.h")
#include "org/allbinary/graphics/color/BasicColorUtil.h"
#endif
#if __has_include("org/allbinary/graphics/paint/InitUpdatePaintable.h")
#include "org/allbinary/graphics/paint/InitUpdatePaintable.h"
#endif
#if __has_include("org/allbinary/graphics/paint/PaintableInterface.h")
#include "org/allbinary/graphics/paint/PaintableInterface.h"
#endif
#if __has_include("org/allbinary/image/ImageCache.h")
#include "org/allbinary/image/ImageCache.h"
#endif
#if __has_include("org/allbinary/logic/math/SmallIntegerSingletonFactory.h")
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#endif
#if __has_include("org/allbinary/game/displayable/canvas/InitGameProcessor.h")
#include "org/allbinary/game/displayable/canvas/InitGameProcessor.h"
#endif
#if __has_include("org/allbinary/media/audio/PlayerQueue.h")
#include "org/allbinary/media/audio/PlayerQueue.h"
#endif
#if __has_include("org/allbinary/media/audio/music/MusicManager.h")
#include "org/allbinary/media/audio/music/MusicManager.h"
#endif
#if __has_include("org/allbinary/time/TimeDelayHelper.h")
#include "org/allbinary/time/TimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h")
#include "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameInputProcessor.h")
#include "org/allbinary/game/canvas/GDGameInputProcessor.h"
#endif

#if __has_include("org/allbinary/game/displayable/canvas/BaseMenuBehavior.h")
#include "org/allbinary/game/displayable/canvas/BaseMenuBehavior.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>CANVAS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.h"
#include "javax/microedition/lcdui/CommandListener.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/J2MEUtil.h"
#include "org/allbinary/game/init/GDGameStaticInitializerFactory.h"
#include "org/allbinary/game/level/GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.h"
#include "org/allbinary/input/accelerometer/AccelerometerSensorFactory.h"
#include "org/allbinary/input/gyro/AllBinaryOrientationSensor.h"
#include "org/allbinary/input/gyro/GyroSensorFactory.h"
#include "org/allbinary/media/audio/GDGameSoundsFactory.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.h"
#include "org/allbinary/animation/special/SpecialAnimation.h"
#include "org/allbinary/game/GameInfo.h"
#include "org/allbinary/game/GameTypeFactory.h"
#include "org/allbinary/game/IntermissionFactory.h"
#include "org/allbinary/canvas/FullScreenUtil.h"
#include "org/allbinary/debug/DebugFactory.h"
#include "org/allbinary/debug/NoDebug.h"
#include "org/allbinary/game/GDGameCommandFactory.h"
#include "org/allbinary/game/configuration/GameSpeed.h"
#include "org/allbinary/game/configuration/event/ChangedGameFeatureListener.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/configuration/feature/GameFeature.h"
#include "org/allbinary/game/configuration/feature/GameFeatureFactory.h"
#include "org/allbinary/game/commands/GameCommandsFactory.h"
#include "org/allbinary/game/displayable/canvas/BaseMenuBehavior.h"
#include "org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h"
#include "org/allbinary/game/input/PlayerGameInput.h"
#include "org/allbinary/game/input/event/DownKeyEventHandler.h"
#include "org/allbinary/game/input/event/UpKeyEventHandler.h"
#include "org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.h"
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#include "org/allbinary/game/layer/identification/GroupLayerManagerListener.h"
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#include "org/allbinary/game/layout/GDNodeStatsFactory.h"
#include "org/allbinary/game/gd/resource/GDResources.h"
#include "org/allbinary/game/score/NoHighScoresFactory.h"
#include "org/allbinary/game/state/GameState.h"
#include "org/allbinary/game/tick/OptimizedTickableLayerProcessor.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/graphics/color/SmallBasicColorCacheFactory.h"
#include "org/allbinary/graphics/color/BasicColorUtil.h"
#include "org/allbinary/graphics/displayable/command/MyCommandsFactory.h"
#include "org/allbinary/media/audio/music/MusicManagerFactory.h"
#include "org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h"
#include "org/allbinary/graphics/opengles/CurrentDisplayableFactory.h"
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"
#include "org/allbinary/graphics/paint/NullPaintable.h"
#include "org/allbinary/graphics/paint/InitUpdatePaintable.h"
#include "org/allbinary/graphics/paint/NullInitUpdatePaintable.h"
#include "org/allbinary/graphics/paint/Paintable.h"
#include "org/allbinary/graphics/paint/PaintableInterface.h"
#include "org/allbinary/image/ImageCache.h"
#include "org/allbinary/image/ImageCacheFactory.h"
#include "org/allbinary/layer/event/LayerManagerEventHandler.h"
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#include "org/allbinary/media/AllBinaryVibration.h"
#include "org/allbinary/media/audio/AllBinaryMediaManager.h"
#include "org/allbinary/game/displayable/canvas/GameProcessor.h"
#include "org/allbinary/game/displayable/canvas/InitGameProcessor.h"
#include "org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.h"
#include "org/allbinary/media/audio/PlayerQueue.h"
#include "org/allbinary/media/audio/PrimaryPlayerQueueFactory.h"
#include "org/allbinary/media/audio/SecondaryPlayerQueueFactory.h"
#include "org/allbinary/media/audio/Sound.h"
#include "org/allbinary/media/audio/music/MusicManager.h"
#include "org/allbinary/time/TimeDelayHelper.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h"
#if __has_include("org/allbinary/game/canvas/GDGameInputProcessor.h")
#include "org/allbinary/game/canvas/GDGameInputProcessor.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.h")
#include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/configuration/GameSpeed.h")
#include "org/allbinary/game/configuration/GameSpeed.h"
#endif
#if __has_include("org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.h")
#include "org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.h"
#endif
#if __has_include("org/allbinary/layer/event/LayerManagerEventHandler.h")
#include "org/allbinary/layer/event/LayerManagerEventHandler.h"
#endif
#if __has_include("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h")
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h")
#include "org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h"
#endif
#if __has_include("org/allbinary/game/configuration/event/ChangedGameFeatureListener.h")
#include "org/allbinary/game/configuration/event/ChangedGameFeatureListener.h"
#endif
#if __has_include("org/allbinary/game/configuration/event/ChangedGameFeatureListener.h")
#include "org/allbinary/game/configuration/event/ChangedGameFeatureListener.h"
#endif
#if __has_include("org/allbinary/canvas/FullScreenUtil.h")
#include "org/allbinary/canvas/FullScreenUtil.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/command/MyCommandsFactory.h")
#include "org/allbinary/graphics/displayable/command/MyCommandsFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/PrimaryPlayerQueueFactory.h")
#include "org/allbinary/media/audio/PrimaryPlayerQueueFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/SecondaryPlayerQueueFactory.h")
#include "org/allbinary/media/audio/SecondaryPlayerQueueFactory.h"
#endif
#if __has_include("org/allbinary/game/GameTypeFactory.h")
#include "org/allbinary/game/GameTypeFactory.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/GameFeatureFactory.h")
#include "org/allbinary/game/configuration/feature/GameFeatureFactory.h"
#endif
#if __has_include("org/allbinary/graphics/opengles/OpenGLFeatureFactory.h")
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"
#endif

// Java anonymous class new Paintable() { ... }
typedef struct GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1 GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1;
static void* GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_alloc(void* outer_this);
static void* GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_initFields(void* java_self);





























void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "CombatGameCanvas");
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "getInGameMenuBehavior", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_getInGameMenuBehavior);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "getInGameMenuBehavior()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_getInGameMenuBehavior);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "getInGameMenuBehavior@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_getInGameMenuBehavior);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setProcessGameProcessorInit", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setProcessGameProcessorInit);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setProcessGameProcessorInit()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setProcessGameProcessorInit);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setProcessGameProcessorInit@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setProcessGameProcessorInit);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setPlayingGameState", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setPlayingGameState);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setPlayingGameState()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setPlayingGameState);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setPlayingGameState@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setPlayingGameState);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "open", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_open);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "open()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_open);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "open@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_open);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "close", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_close);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "close()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_close);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "close@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_close);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "initSpecialPaint", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initSpecialPaint);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "initSpecialPaint()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initSpecialPaint);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "initSpecialPaint@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initSpecialPaint);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "mediaInit", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_mediaInit);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "mediaInit()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_mediaInit);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "mediaInit@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_mediaInit);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "updateTouch", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_updateTouch);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "updateTouch()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_updateTouch);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "updateTouch@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_updateTouch);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "initConfigurable", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initConfigurable);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "initConfigurable(AbeClientInformationInterface|)", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initConfigurable);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "initConfigurable@2", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initConfigurable);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "threadInit", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_threadInit);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "threadInit()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_threadInit);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "threadInit@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_threadInit);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "buildGame", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_buildGame);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "buildGame(boolean|)", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_buildGame);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "buildGame@2", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_buildGame);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setGameState", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setGameState);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setGameState(GameState|)", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setGameState);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setGameState@2", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setGameState);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "draw", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_draw);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "draw(Graphics|)", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_draw);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "draw@2", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_draw);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "processGame", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_processGame);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "processGame()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_processGame);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "processGame@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_processGame);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "processPlayingGame", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_processPlayingGame);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "processPlayingGame()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_processPlayingGame);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "processPlayingGame@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_processPlayingGame);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "nextSong", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_nextSong);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "nextSong(Sound|int|int|)", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_nextSong);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "nextSong@4", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_nextSong);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "endGameThread", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_endGameThread);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "endGameThread()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_endGameThread);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "endGameThread@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_endGameThread);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "addCommands", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_addCommands);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "addCommands()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_addCommands);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "addCommands@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_addCommands);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "handleRawKey", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_handleRawKey);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "handleRawKey(int|int|boolean|)", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_handleRawKey);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "handleRawKey@4", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_handleRawKey);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "addKeyInputListener", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_addKeyInputListener);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "addKeyInputListener(PlayerGameInput|)", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_addKeyInputListener);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "addKeyInputListener@2", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_addKeyInputListener);
</xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "removeAllGameKeyInputListenersOnBuild", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_removeAllGameKeyInputListenersOnBuild);
</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "removeAllGameKeyInputListenersOnBuild()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_removeAllGameKeyInputListenersOnBuild);
</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "removeAllGameKeyInputListenersOnBuild@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_removeAllGameKeyInputListenersOnBuild);
</xsl:text></xsl:if>
<xsl:text>    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "removeKeyInputListener", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_removeKeyInputListener);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "removeKeyInputListener(PlayerGameInput|)", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_removeKeyInputListener);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "removeKeyInputListener@2", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_removeKeyInputListener);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setRunning", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setRunning);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setRunning(boolean|)", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setRunning);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "setRunning@2", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setRunning);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "end2", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end2);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "end2()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end2);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "end2@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end2);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "end", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "end()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas", "end@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end);
}

static void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initFields(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
    this-&gt;basicColorUtil = BasicColorUtil_getInstance();
    this-&gt;smallBasicColorCacheFactory = SmallBasicColorCacheFactory_getInstance();
    this-&gt;imageCache = ImageCacheFactory_getInstance();
    this-&gt;GD_LAYOUT_COLOR = "GDLayout</xsl:text><xsl:value-of select="position()"/><xsl:text>Color";
    this-&gt;WAIT = GameSpeed_getDelay(GameSpeed_getInstance());
    this-&gt;portion = 4;
    this-&gt;gdResources = GDResources_getInstance();
    this-&gt;gdNodeStatsFactory = GDNodeStatsFactory_getInstance();
    this-&gt;stringBuilder = StringMaker_new();
    this-&gt;specialAnimation = SpecialAnimation_getInstance();
    this-&gt;tileLayerPaintable = NullPaintable_getInstance();
    this-&gt;gdGameInputProcessor = GDGameInputProcessor_new();
    this-&gt;downKeyEventHandler = DownKeyEventHandler_getInstance();
    this-&gt;upKeyEventHandler = UpKeyEventHandler_getInstance();
    this-&gt;smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
    
    
    this-&gt;initGameProcessor = InitGameProcessor_new(this);
    this-&gt;gamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable_new();
    this-&gt;gyroOrientationSensor = GyroSensorFactory_getInstance();
    this-&gt;accelerometerOrientationSensor = AccelerometerSensorFactory_getInstance();
    this-&gt;playerTimeDelayHelper = TimeDelayHelper_new(2000);
    this-&gt;primaryPlayerQueue = PrimaryPlayerQueueFactory_getInstance();
    this-&gt;secondaryPlayerQueue = SecondaryPlayerQueueFactory_getInstance();
    this-&gt;features = Features_getInstance();
    this-&gt;soundGameFeature = GameFeatureFactory_getInstance()-&gt;SOUND;
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_init(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager) {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_register();
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_staticInit();
        CombatGameCanvas_init(&amp;this-&gt;base, commandListener, allBinaryGameLayerManager, NoHighScoresFactory_getInstance(), GDGameStaticInitializerFactory_new(), false);
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initFields(this);
</xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>        ImageCache_initProgress(this-&gt;imageCache);
        const char** resourceStringArray = this-&gt;gdResources-&gt;resourceStringArray;
        this-&gt;gdResources-&gt;currentLayoutRequiredTotal = java_array_length(resourceStringArray);
</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>        this-&gt;gdResources-&gt;currentLayoutRequiredTotal = 0;
</xsl:text></xsl:if>
<xsl:text>        this-&gt;abeClientInformation = abeClientInformation;
        this-&gt;musicManager = MusicManagerFactory_createMusicManager(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory_getInstance()-&gt;soundList);
        CombatGameCanvas_cleanupGame((void*) this);
        LayerManagerEventHandler_addListener(LayerManagerEventHandler_getInstance(), GroupLayerManagerListener_getInstance());
        BasicColor* backgroundBasicColor = SmallBasicColorCacheFactory_getAndOrCreate(this-&gt;smallBasicColorCacheFactory, BasicColorUtil_getARGB(this-&gt;basicColorUtil, 255, </xsl:text><xsl:choose>
    <xsl:when test="events/events/events/actions[type/value = 'SceneBackground']">
        <xsl:for-each select="(events/events/events/actions[type/value = 'SceneBackground'])[1]/parameters">
            <xsl:value-of select="translate(translate(text(), '\&quot;', ''), ';', ',')"/>
        </xsl:for-each>
    </xsl:when>
    <xsl:otherwise><xsl:value-of select="concat(r, ', ', v, ', ', b)"/></xsl:otherwise>
</xsl:choose><xsl:text>));
        BasicColor* foregroundBasicColor = SmallBasicColorCacheFactory_getAndOrCreate(this-&gt;smallBasicColorCacheFactory, BasicColorUtil_getARGB(this-&gt;basicColorUtil, 255, 255 - backgroundBasicColor-&gt;red, 255 - backgroundBasicColor-&gt;green, 255 - backgroundBasicColor-&gt;blue));
        JAVA_CALL(this-&gt;base.base.gameLayerManager, setBackgroundBasicColor, backgroundBasicColor);
        JAVA_CALL(this-&gt;base.base.gameLayerManager, setForegroundBasicColor, foregroundBasicColor);
}

GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_new(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener, AllBinaryGameLayerManager* allBinaryGameLayerManager) {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this = java_object_alloc(sizeof(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas), "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas");
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_init(this, abeClientInformation, commandListener, allBinaryGameLayerManager);
    return this;
}


BaseMenuBehavior* GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_getInGameMenuBehavior(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        return BaseMenuBehavior_getInstance();
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setProcessGameProcessorInit(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        if (ProgressCanvas_isInGame(ProgressCanvasFactory_getInstance())) {
            CombatGameCanvas_setProcessGameProcessor((void*) this, GameProcessor_new(this));
            if (CombatGameCanvas_getMainStateProcessor((void*) this) == this-&gt;initGameProcessor) {
                if (CombatGameCanvas_getGameState((void*) this) == this-&gt;base.base.gameStateFactory-&gt;PLAYING_GAME_STATE) {
                    CombatGameCanvas_setMainStateProcessor((void*) this, CombatGameCanvas_getProcessGameProcessor((void*) this));
                }
            }
        } else {
            CombatGameCanvas_setProcessGameProcessor((void*) this, this-&gt;initGameProcessor);
        }
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setPlayingGameState(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        CombatGameCanvas_setWait((void*) this, this-&gt;WAIT);
        CombatGameCanvas_setGameSpecificPaintableP((void*) this, GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_initFields(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_alloc(this)));
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_open(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        CombatGameCanvas_open((&amp;this-&gt;base));
        JAVA_CALL(this-&gt;specialAnimation, open);
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_close(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        CombatGameCanvas_close((&amp;this-&gt;base));
        JAVA_CALL(this-&gt;specialAnimation, close);
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initSpecialPaint(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        CombatGameCanvas_initSpecialPaint((&amp;this-&gt;base));
        GameNotificationEventHandler_getInstance()-&gt;enabled = false;
        CombatGameCanvas_setStartIntermissionPaintable((void*) this, NullInitUpdatePaintable_getInstance());
}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_mediaInit(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        JAVA_CALL(this-&gt;base.base.base.base.logUtil, putF, this-&gt;base.base.base.base.commonStrings-&gt;START, this, "mediaInit");
        AllBinaryMediaManager_initMethod(GDGameSoundsFactory_getInstance());
}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_updateTouch(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        GameInfo* gameInfo = JAVA_CALL(this-&gt;base.base.gameLayerManager, getGameInfo);
}


// throws Exception
// synchronized
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_initConfigurable(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, AbeClientInformationInterface* abeClientInformation) {
        JAVA_TRY_NAMED(c23_frame_N71119) {
            ProgressCanvas* progressCanvas = ProgressCanvasFactory_getInstance();
            if (ChangedGameFeatureListener_isChanged(ChangedGameFeatureListener_getInstance())) {
                CombatGameCanvas_initConfigurable((&amp;this-&gt;base), abeClientInformation);
                AllBinaryVibration_initMethod();
                CombatGameCanvas_initConfigurablePortion((&amp;this-&gt;base), this-&gt;portion);
                ChangedGameFeatureListener_setChanged(ChangedGameFeatureListener_getInstance(), false);
                if (!CombatGameCanvas_isRunning((void*) this)) {
                    return;
                }
            } else {
                ProgressCanvas_addNormalPortion(progressCanvas, 4, "Skipping Configurable");
            }
        } JAVA_CATCH(Exception, e) {
            JAVA_CALL(this-&gt;base.base.base.base.logUtil, put, this-&gt;base.base.base.base.commonStrings-&gt;EXCEPTION, this, "initConfigurable", e);
        } JAVA_END_TRY;
}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_threadInit(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        JAVA_TRY_NAMED(c23_frame_N71566) {
            int32_t portion = 60;
            CombatGameCanvas_initApp((&amp;this-&gt;base), this-&gt;abeClientInformation);
            if (!CombatGameCanvas_isRunning((void*) this)) {
                return;
            }
            if (!CombatGameCanvas_isInitialized((void*) this)) {
                if (!CombatGameCanvas_isRunning((void*) this)) {
                    return;
                }
                ProgressCanvas* progressCanvas = ProgressCanvasFactory_getInstance();
                ProgressCanvas_addNormalPortion(progressCanvas, this-&gt;portion, "Main Processors");
                CombatGameCanvas_setWait((void*) this, this-&gt;WAIT);
                CombatGameCanvas_loadState((void*) this);
                BasicArrayList* list = BasicArrayListD_new();
                Features* features = Features_getInstance();
                GameFeatureFactory* gameFeatureFactory = GameFeatureFactory_getInstance();
                if (Features_isFeature(features, gameFeatureFactory-&gt;ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    BasicArrayList_add(list, OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_new());
                }
                if (Features_isFeature(features, gameFeatureFactory-&gt;GAME_INPUT_LAYER_PROCESSOR)) {
                    BasicArrayList_add(list, OptimizedGameInputLayerProcessorForCollidableLayer_new());
                }
                if (Features_isFeature(features, gameFeatureFactory-&gt;TICKABLE_LAYER_PROCESSOR)) {
                    BasicArrayList_add(list, OptimizedTickableLayerProcessor_new());
                }
                JAVA_CALL(this-&gt;base.base.gameLayerManager, setLayerProcessorList, list);
                ProgressCanvas_addNormalPortion(progressCanvas, this-&gt;portion, "Initializing Game");
            }
            CombatGameCanvas_addPlayerGameInput((void*) this, GDGameInputProcessor_getPlayerGameInput(this-&gt;gdGameInputProcessor));
            ((typeof(&amp;GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_buildGame)) java_virtual_method(this, "buildGame", "buildGame(boolean|)", (void*) &amp;GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_buildGame))(this, false);
</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>            FullScreenUtil_initOnRun(FullScreenUtil_getInstance(), this, CombatGameCanvas_getCustomCommandListener((void*) this));
</xsl:text></xsl:if>
<xsl:text>        } JAVA_CATCH(Exception, e) {
            JAVA_CALL(this-&gt;base.base.base.base.logUtil, put, this-&gt;base.base.base.base.commonStrings-&gt;EXCEPTION, this, "_init", e);
        } JAVA_END_TRY;
}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_buildGame(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, bool isProgress) {
        this-&gt;specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation_getInstance2((MyCanvas*) this, this-&gt;base.base.gameLayerManager);
        ((typeof(&amp;GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setPlayingGameState)) java_virtual_method(this, "setPlayingGameState", "setPlayingGameState()", (void*) &amp;GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setPlayingGameState))(this);
        CombatGameCanvas_loadResources((void*) this, GameInfo_getCurrentLevel(AllBinaryGameLayerManager_getGameInfo(this-&gt;base.base.gameLayerManager)));
        ProgressCanvas* progressCanvas = ProgressCanvasFactory_getInstance();
        int32_t portion = 30;
        if (isProgress &amp;&amp; CombatGameCanvas_isMainCanvas((void*) this)) {
            ProgressCanvas_start(progressCanvas);
            JAVA_CALL(CombatGameCanvas_getCustomCommandListener((void*) this), commandAction, MyCommandsFactory_getInstance()-&gt;SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        PlayerQueue_clear(PrimaryPlayerQueueFactory_getInstance());
        PlayerQueue_clear(SecondaryPlayerQueueFactory_getInstance());
        if (!CombatGameCanvas_isRunning((void*) this)) {
            return;
        }
        ProgressCanvas_addNormalPortion(progressCanvas, this-&gt;portion, "Building Game Level");
        AllBinaryGameLayerManager* layerManager = CombatGameCanvas_getLayerManager((void*) this);
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_build(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_new(layerManager));
        ProgressCanvas_addNormalPortion(progressCanvas, this-&gt;portion, "Set Background");
        if (!CombatGameCanvas_isRunning((void*) this)) {
            return;
        }
        ProgressCanvas_addNormalPortion(progressCanvas, this-&gt;portion, "Ending Custom Build");
        if (JAVA_CALL(JAVA_CALL(this-&gt;base.base.gameLayerManager, getGameInfo), getGameType) != GameTypeFactory_getInstance()-&gt;BOT) {
        }
        CombatGameCanvas_buildGame((&amp;this-&gt;base), this-&gt;portion);
        JAVA_CALL(CombatGameCanvas_getStartIntermissionInterface((void*) this), setEnabled, true);
        JAVA_CALL(CombatGameCanvas_getEndLevelIntermissionInterface((void*) this), setEnabled, false);
        ((typeof(&amp;GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setGameState)) java_virtual_method(this, "setGameState", "setGameState(GameState|)", (void*) &amp;GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setGameState))(this, this-&gt;base.base.gameStateFactory-&gt;PLAYING_GAME_STATE);
}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setGameState(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, GameState* gameState) {
        CombatGameCanvas_setGameState((&amp;this-&gt;base), gameState);
        IntermissionFactory* intermissionFactory = IntermissionFactory_getInstance();
        if (CombatGameCanvas_getGameState((void*) this) == this-&gt;base.base.gameStateFactory-&gt;PLAYING_GAME_STATE) {
            CombatGameCanvas_setMainStateProcessor((void*) this, CombatGameCanvas_getProcessGameProcessor((void*) this));
        } else if (CombatGameCanvas_getGameState((void*) this) == intermissionFactory-&gt;WAIT_LEVEL_INTERMISSION_GAME_STATE || CombatGameCanvas_getGameState((void*) this) == intermissionFactory-&gt;SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || CombatGameCanvas_getGameState((void*) this) == intermissionFactory-&gt;SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            CombatGameCanvas_setMainStateProcessor((void*) this, CombatGameCanvas_getProcessGameProcessor((void*) this));
        }
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_draw(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, Graphics* graphics) {
        CombatGameCanvas_clear((void*) this, graphics);
        JAVA_CALL(this-&gt;base.base.basicSetColorUtil, setBasicColorP, graphics, JAVA_CALL(this-&gt;base.base.gameLayerManager, getForegroundBasicColor));
        PaintableInterface_paint(this-&gt;tileLayerPaintable, graphics);
        JAVA_CALL(this-&gt;base.base.gameLayerManager, paint, graphics, 0, 0);
        JAVA_CALL(this-&gt;base.base.nonBotPaintable, paint, graphics);
        JAVA_CALL(this-&gt;base.base.gameSpecificPaintable, paint, graphics);
        JAVA_CALL(this-&gt;base.base.touchPaintable, paint, graphics);
        JAVA_CALL(this-&gt;base.base.screenCapture, saveFrame);
        JAVA_CALL(CombatGameCanvas_getTouchPaintableP((void*) this), paint, graphics);
}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_processGame(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        if (TimeDelayHelper_isTimeTNT(this-&gt;playerTimeDelayHelper)) {
            if (Features_isFeature(this-&gt;features, this-&gt;soundGameFeature)) {
            }
        }
        CombatGameCanvas_processGame((&amp;this-&gt;base));
        InitUpdatePaintable_update(this-&gt;gamePerformanceInitUpdatePaintable);
}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_processPlayingGame(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        BaseGDNodeStats_reset(this-&gt;gdNodeStatsFactory);
        MusicManager_process(this-&gt;musicManager);
        GDGameInputProcessor_process(this-&gt;gdGameInputProcessor, this-&gt;base.base.gameLayerManager, this-&gt;specialAnimation);
        CombatGameCanvas_processPlayingGame((&amp;this-&gt;base));
        JAVA_CALL(this-&gt;specialAnimation, process);
        BaseGDNodeStats_log(this-&gt;gdNodeStatsFactory, this-&gt;stringBuilder, this);
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_nextSong(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, Sound* nextSongSound, int32_t leftVolume, int32_t rightVolume) {
        MusicManager_nextSong(this-&gt;musicManager, nextSongSound, leftVolume, rightVolume);
}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_endGameThread(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        CombatGameCanvas_endGameThread((&amp;this-&gt;base));
        MusicManager_stop(this-&gt;musicManager);
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_addCommands(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        GDGameCommandFactory* gdGameCommandFactory = GDGameCommandFactory_getInstance();
        GameCommandsFactory* gameCommandsFactory = GameCommandsFactory_getInstance();
        MyCommandsFactory* myCommandsFactory = MyCommandsFactory_getInstance();
        if (DebugFactory_getInstance() != NoDebug_getInstance()) {
            CombatGameCanvas_addCommand((void*) this, gameCommandsFactory-&gt;START_TRACE);
        }
        CombatGameCanvas_addCommand((void*) this, gameCommandsFactory-&gt;RESTART_COMMAND);
        CombatGameCanvas_addCommand((void*) this, myCommandsFactory-&gt;PAUSE_COMMAND);
        CombatGameCanvas_addCommand((void*) this, gameCommandsFactory-&gt;QUIT_COMMAND);
</xsl:text>
<xsl:for-each select="../layouts[contains(name, 'in_game_options')]"><xsl:text>        CombatGameCanvas_addCommand((void*) this, gdGameCommandFactory-&gt;</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT);
</xsl:text></xsl:for-each>
<xsl:text>}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_handleRawKey(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, int32_t keyCode, int32_t deviceId, bool repeated) {
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_addKeyInputListener(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, PlayerGameInput* playerGameInput) {
        CombatGameCanvas_addKeyInputListener((&amp;this-&gt;base), playerGameInput);
        JAVA_CALL(DownKeyEventHandler_getInstanceForPlayer(this-&gt;downKeyEventHandler, PlayerGameInput_getPlayerInputId(playerGameInput)), addListenerSingleThreaded, playerGameInput);
        JAVA_CALL(UpKeyEventHandler_getInstanceForPlayer(this-&gt;upKeyEventHandler, PlayerGameInput_getPlayerInputId(playerGameInput)), addListenerSingleThreaded, playerGameInput);
}


</xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_removeAllGameKeyInputListenersOnBuild(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
}
</xsl:text></xsl:if>
<xsl:text>

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_removeKeyInputListener(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, PlayerGameInput* playerGameInput) {
        CombatGameCanvas_removeKeyInputListener((&amp;this-&gt;base), playerGameInput);
        DownKeyEventHandler_removeListener(this-&gt;downKeyEventHandler, playerGameInput);
        UpKeyEventHandler_removeListener(this-&gt;upKeyEventHandler, playerGameInput);
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_setRunning(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this, bool running) {
        CombatGameCanvas_setRunning((&amp;this-&gt;base), running);
        JAVA_TRY_NAMED(c23_frame_N76136) {
            Features* features = Features_getInstance();
            if ((Features_isDefault(features, OpenGLFeatureFactory_getInstance()-&gt;OPENGL) || J2MEUtil_isHTML()) &amp;&amp; !running) {
                CurrentDisplayableFactory* currentDisplayableFactory = CurrentDisplayableFactory_getInstance();
                CurrentDisplayableFactory_clearRunnable(currentDisplayableFactory);
                ((typeof(&amp;GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end)) java_virtual_method(this, "end", "end()", (void*) &amp;GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end))(this);
            }
        } JAVA_CATCH(Exception, e) {
            JAVA_CALL(this-&gt;base.base.base.base.logUtil, put, this-&gt;base.base.base.base.commonStrings-&gt;EXCEPTION, this, this-&gt;base.base.base.SET_RUNNING, e);
        } JAVA_END_TRY;
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end2(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_end(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this) {
        JAVA_TRY_NAMED(c23_frame_N76573) {
            CombatGameCanvas_end((&amp;this-&gt;base));
            MusicManager_stop(this-&gt;musicManager);
            CombatGameCanvas_cleanupManager((void*) this);
            JAVA_CALL(this-&gt;specialAnimation, reset);
            GDGameGlobals_reset(GDGameGlobals_getInstance());
            JAVA_CALL(this-&gt;base.base.base.base.logUtil, putF, this-&gt;base.base.base.base.commonStrings-&gt;END, this, this-&gt;base.base.base.base.commonStrings-&gt;END);
        } JAVA_CATCH(Exception, e) {
            JAVA_CALL(this-&gt;base.base.base.base.logUtil, put, this-&gt;base.base.base.base.commonStrings-&gt;EXCEPTION, this, this-&gt;base.base.base.base.commonStrings-&gt;END, e);
        } JAVA_END_TRY;
}

struct GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1 {
    void* outer_this;
    SpecialAnimation* specialAnimation;
};

static void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_paint(void* java_self, Graphics* graphics);
static void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_paintThreed(void* java_self, Graphics* graphics);

static void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_paint(void* java_self, Graphics* graphics) {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1* java_anon = java_self;
    (void) java_anon;
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this = java_anon-&gt;outer_this;
    (void) this;
                GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation_paint((GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation*) java_anon-&gt;specialAnimation, graphics, 0, 0);
}

static void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_paintThreed(void* java_self, Graphics* graphics) {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1* java_anon = java_self;
    (void) java_anon;
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this = java_anon-&gt;outer_this;
    (void) this;
                SpecialAnimation_paintThreedXYZ(java_anon-&gt;specialAnimation, graphics, 0, 0, 0);
}

static void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1", nullptr);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1", "paint", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_paint);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1", "paintThreed", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_paintThreed);
}

static void* GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_alloc(void* outer_this) {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_register();
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1* java_anon = java_object_alloc(sizeof(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1), "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1");
    java_anon-&gt;outer_this = outer_this;
    return java_anon;
}

static void* GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1_initFields(void* java_self) {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon1* java_anon = java_self;
    (void) java_anon;
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas* this = java_anon-&gt;outer_this;
    (void) this;
    java_anon-&gt;specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation_getInstance0();
    return java_anon;
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
