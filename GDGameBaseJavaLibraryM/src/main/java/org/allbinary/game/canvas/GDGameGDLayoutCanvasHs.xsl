<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
--
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
--
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
--
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas (module GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, module CombatGameCanvas) where

</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>import CombatGameCanvas hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInGameMenuBehavior, getInGameMenuBehavior_super, getInGameMenuBehavior_impl, setProcessGameProcessorInit, setProcessGameProcessorInit_super, setProcessGameProcessorInit_impl, setPlayingGameState, setPlayingGameState_super, setPlayingGameState_impl, open, open_super, open_impl, close, close_super, close_impl, initSpecialPaint, initSpecialPaint_super, initSpecialPaint_impl, mediaInit, mediaInit_super, mediaInit_impl, updateTouch, updateTouch_super, updateTouch_impl, initConfigurable, initConfigurable_super, initConfigurable_impl, threadInit, threadInit_super, threadInit_impl, buildGame, buildGame_super, buildGame_impl, setGameState, setGameState_super, setGameState_impl, draw, draw_super, draw_impl, processGame, processGame_super, processGame_impl, processPlayingGame, processPlayingGame_super, processPlayingGame_impl, nextSong, nextSong_super, nextSong_impl, endGameThread, endGameThread_super, endGameThread_impl, addCommands, addCommands_super, addCommands_impl, handleRawKey, handleRawKey_super, handleRawKey_impl, addKeyInputListener, addKeyInputListener_super, addKeyInputListener_impl, removeAllGameKeyInputListenersOnBuild, removeAllGameKeyInputListenersOnBuild_super, removeAllGameKeyInputListenersOnBuild_impl, removeKeyInputListener, removeKeyInputListener_super, removeKeyInputListener_impl, setRunning, setRunning_super, setRunning_impl, end2, end2_super, end2_impl, end, end_super, end_impl, basicColorUtil, smallBasicColorCacheFactory, imageCache, gD_LAYOUT_COLOR, wAIT, portion, gdResources, gdNodeStatsFactory, stringBuilder, specialAnimation, tileLayerPaintable, gdGameInputProcessor, downKeyEventHandler, upKeyEventHandler, smallIntegerSingletonFactory, musicManager, abeClientInformation, initGameProcessor, gamePerformanceInitUpdatePaintable, gyroOrientationSensor, accelerometerOrientationSensor, playerTimeDelayHelper, primaryPlayerQueue, secondaryPlayerQueue, features, soundGameFeature)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified GDGameInputProcessor -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation -- same package or java.lang
import qualified GDGameGlobals -- same package or java.lang
import qualified BasicColorSetUtil -- same package or java.lang
import qualified GameStateFactory -- same package or java.lang
import qualified ScreenCapture -- same package or java.lang
import qualified IntermissionInterface -- same package or java.lang
import qualified DownKeyEventHandlerBase -- same package or java.lang
import qualified UpKeyEventHandlerBase -- same package or java.lang
import qualified RunnableCanvas -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified AllBinarySensor -- same package or java.lang
import qualified BaseChangedGameFeatureListener -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified ImageCacheBase -- same package or java.lang
import qualified HighScoresBase -- same package or java.lang
import qualified LayerProcessor -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified GameRunnable -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
import qualified CommandListener -- javax.microedition.lcdui.CommandListener
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDGameStaticInitializerFactory -- org.allbinary.game.init.GDGameStaticInitializerFactory
import qualified GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder -- org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
import qualified AccelerometerSensorFactory -- org.allbinary.input.accelerometer.AccelerometerSensorFactory
import qualified AllBinaryOrientationSensor -- org.allbinary.input.gyro.AllBinaryOrientationSensor
import qualified GyroSensorFactory -- org.allbinary.input.gyro.GyroSensorFactory
import qualified GDGameSoundsFactory -- org.allbinary.media.audio.GDGameSoundsFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer -- org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameInfo -- org.allbinary.game.GameInfo
import qualified GameTypeFactory -- org.allbinary.game.GameTypeFactory
import qualified IntermissionFactory -- org.allbinary.game.IntermissionFactory
import qualified FullScreenUtil -- org.allbinary.canvas.FullScreenUtil
import qualified DebugFactory -- org.allbinary.debug.DebugFactory
import qualified NoDebug -- org.allbinary.debug.NoDebug
import qualified GDGameCommandFactory -- org.allbinary.game.GDGameCommandFactory
import qualified OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer -- org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
import qualified GameSpeed -- org.allbinary.game.configuration.GameSpeed
import qualified ChangedGameFeatureListener -- org.allbinary.game.configuration.event.ChangedGameFeatureListener
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GameFeature -- org.allbinary.game.configuration.feature.GameFeature
import qualified GameFeatureFactory -- org.allbinary.game.configuration.feature.GameFeatureFactory
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified CombatGameCanvas -- org.allbinary.game.combat.canvas.CombatGameCanvas
import qualified GameCommandsFactory -- org.allbinary.game.commands.GameCommandsFactory
import qualified BaseMenuBehavior -- org.allbinary.game.displayable.canvas.BaseMenuBehavior
import qualified GamePerformanceInitUpdatePaintable -- org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
import qualified StartIntermissionPaintable -- org.allbinary.game.displayable.canvas.StartIntermissionPaintable
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified PlayerGameInput -- org.allbinary.game.input.PlayerGameInput
import qualified DownKeyEventHandler -- org.allbinary.game.input.event.DownKeyEventHandler
import qualified UpKeyEventHandler -- org.allbinary.game.input.event.UpKeyEventHandler
import qualified OptimizedGameInputLayerProcessorForCollidableLayer -- org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified PaintableLayerComposite -- org.allbinary.game.layer.PaintableLayerComposite
import qualified PlayerGameInputGameLayer -- org.allbinary.game.layer.PlayerGameInputGameLayer
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified BaseGDNodeStats -- org.allbinary.game.layout.BaseGDNodeStats
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDGeographicMap -- org.allbinary.game.map.GDGeographicMap
import qualified GDResources -- org.allbinary.game.gd.resource.GDResources
import qualified GDLazyResources -- org.allbinary.game.gd.resource.GDLazyResources
import qualified BasicHighScoresFactory -- org.allbinary.game.score.BasicHighScoresFactory
import qualified NoHighScoresFactory -- org.allbinary.game.score.NoHighScoresFactory
import qualified GameState -- org.allbinary.game.state.GameState
import qualified OptimizedTickableLayerProcessor -- org.allbinary.game.tick.OptimizedTickableLayerProcessor
import qualified ProgressCanvas -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
import qualified ProgressCanvasFactory -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MyCommandsFactory -- org.allbinary.graphics.displayable.command.MyCommandsFactory
import qualified MusicManagerFactory -- org.allbinary.media.audio.music.MusicManagerFactory
import qualified GameNotificationEventHandler -- org.allbinary.game.layer.hud.event.GameNotificationEventHandler
import qualified CurrentDisplayableFactory -- org.allbinary.graphics.opengles.CurrentDisplayableFactory
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified NullPaintable -- org.allbinary.graphics.paint.NullPaintable
import qualified InitUpdatePaintable -- org.allbinary.graphics.paint.InitUpdatePaintable
import qualified NullInitUpdatePaintable -- org.allbinary.graphics.paint.NullInitUpdatePaintable
import qualified Paintable -- org.allbinary.graphics.paint.Paintable
import qualified PaintableInterface -- org.allbinary.graphics.paint.PaintableInterface
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified ImageCacheFactory -- org.allbinary.image.ImageCacheFactory
import qualified LayerManagerEventHandler -- org.allbinary.layer.event.LayerManagerEventHandler
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified AllBinaryVibration -- org.allbinary.media.AllBinaryVibration
import qualified AllBinaryMediaManager -- org.allbinary.media.audio.AllBinaryMediaManager
import qualified GameProcessor -- org.allbinary.game.displayable.canvas.GameProcessor
import qualified InitGameProcessor -- org.allbinary.game.displayable.canvas.InitGameProcessor
import qualified GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
import qualified GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory -- org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory
import qualified PlayerQueue -- org.allbinary.media.audio.PlayerQueue
import qualified PrimaryPlayerQueueFactory -- org.allbinary.media.audio.PrimaryPlayerQueueFactory
import qualified SecondaryPlayerQueueFactory -- org.allbinary.media.audio.SecondaryPlayerQueueFactory
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified MusicManager -- org.allbinary.media.audio.music.MusicManager
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified BasicGeographicMapUtil -- org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
import qualified GeographicMapCompositeInterface -- org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

default (Int, Int64, Double)

data GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
    { header_ :: JavaHeader
    , base :: CombatGameCanvas.CombatGameCanvas
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , imageCache :: IORef (ImageCache.ImageCache)
    , gD_LAYOUT_COLOR :: IORef (String)
    , wAIT :: IORef (Int)
    , portion :: IORef (Int)
    , gdResources :: IORef (GDResources.GDResources)
    , gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)
    , stringBuilder :: IORef (StringMaker.StringMaker)
    , specialAnimation :: IORef (SpecialAnimation.SpecialAnimation)
    , tileLayerPaintable :: IORef (PaintableInterface.PaintableInterface)
    , gdGameInputProcessor :: IORef (GDGameInputProcessor.GDGameInputProcessor)
    , downKeyEventHandler :: IORef (DownKeyEventHandler.DownKeyEventHandler)
    , upKeyEventHandler :: IORef (UpKeyEventHandler.UpKeyEventHandler)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , musicManager :: IORef (MusicManager.MusicManager)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    , initGameProcessor :: IORef (InitGameProcessor.InitGameProcessor)
    , gamePerformanceInitUpdatePaintable :: IORef (InitUpdatePaintable.InitUpdatePaintable)
    , gyroOrientationSensor :: IORef (AllBinaryOrientationSensor.AllBinaryOrientationSensor)
    , accelerometerOrientationSensor :: IORef (AllBinaryOrientationSensor.AllBinaryOrientationSensor)
    , playerTimeDelayHelper :: IORef (TimeDelayHelper.TimeDelayHelper)
    , primaryPlayerQueue :: IORef (PlayerQueue.PlayerQueue)
    , secondaryPlayerQueue :: IORef (PlayerQueue.PlayerQueue)
    , features :: IORef (Features.Features)
    , soundGameFeature :: IORef (GameFeature.GameFeature)
    }

instance JavaNull GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas where
    javaNull = javaNullRecord "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas"

instance JavaEquals GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas where
    (==) = jrecordEquals

instance JavaObjectClass GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CombatGameCanvas.CombatGameCanvas) a =&gt; JavaFieldOf.JFieldOf n GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (ImageCache.ImageCache)) =&gt; JavaFieldOf.JFieldOf "imageCache" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.imageCache

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "gD_LAYOUT_COLOR" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gD_LAYOUT_COLOR

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "wAIT" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.wAIT

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "portion" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.portion

instance (a ~ (GDResources.GDResources)) =&gt; JavaFieldOf.JFieldOf "gdResources" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gdResources

instance (a ~ (BaseGDNodeStats.BaseGDNodeStats)) =&gt; JavaFieldOf.JFieldOf "gdNodeStatsFactory" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gdNodeStatsFactory

instance (a ~ (StringMaker.StringMaker)) =&gt; JavaFieldOf.JFieldOf "stringBuilder" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.stringBuilder

instance (a ~ (SpecialAnimation.SpecialAnimation)) =&gt; JavaFieldOf.JFieldOf "specialAnimation" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.specialAnimation

instance (a ~ (PaintableInterface.PaintableInterface)) =&gt; JavaFieldOf.JFieldOf "tileLayerPaintable" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.tileLayerPaintable

instance (a ~ (GDGameInputProcessor.GDGameInputProcessor)) =&gt; JavaFieldOf.JFieldOf "gdGameInputProcessor" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gdGameInputProcessor

instance (a ~ (DownKeyEventHandler.DownKeyEventHandler)) =&gt; JavaFieldOf.JFieldOf "downKeyEventHandler" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.downKeyEventHandler

instance (a ~ (UpKeyEventHandler.UpKeyEventHandler)) =&gt; JavaFieldOf.JFieldOf "upKeyEventHandler" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.upKeyEventHandler

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (MusicManager.MusicManager)) =&gt; JavaFieldOf.JFieldOf "musicManager" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.musicManager

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) =&gt; JavaFieldOf.JFieldOf "abeClientInformation" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.abeClientInformation

instance (a ~ (InitGameProcessor.InitGameProcessor)) =&gt; JavaFieldOf.JFieldOf "initGameProcessor" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.initGameProcessor

instance (a ~ (InitUpdatePaintable.InitUpdatePaintable)) =&gt; JavaFieldOf.JFieldOf "gamePerformanceInitUpdatePaintable" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gamePerformanceInitUpdatePaintable

instance (a ~ (AllBinaryOrientationSensor.AllBinaryOrientationSensor)) =&gt; JavaFieldOf.JFieldOf "gyroOrientationSensor" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gyroOrientationSensor

instance (a ~ (AllBinaryOrientationSensor.AllBinaryOrientationSensor)) =&gt; JavaFieldOf.JFieldOf "accelerometerOrientationSensor" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.accelerometerOrientationSensor

instance (a ~ (TimeDelayHelper.TimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "playerTimeDelayHelper" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.playerTimeDelayHelper

instance (a ~ (PlayerQueue.PlayerQueue)) =&gt; JavaFieldOf.JFieldOf "primaryPlayerQueue" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.primaryPlayerQueue

instance (a ~ (PlayerQueue.PlayerQueue)) =&gt; JavaFieldOf.JFieldOf "secondaryPlayerQueue" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.secondaryPlayerQueue

instance (a ~ (Features.Features)) =&gt; JavaFieldOf.JFieldOf "features" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.features

instance (a ~ (GameFeature.GameFeature)) =&gt; JavaFieldOf.JFieldOf "soundGameFeature" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.soundGameFeature

newRecord_ :: IO GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
newRecord_ = do
    base &lt;- CombatGameCanvas.newRecord_
    let header_ = base.header_
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    imageCache &lt;- newIORef javaNull
    gD_LAYOUT_COLOR &lt;- newIORef ""
    wAIT &lt;- newIORef 0
    portion &lt;- newIORef 0
    gdResources &lt;- newIORef javaNull
    gdNodeStatsFactory &lt;- newIORef javaNull
    stringBuilder &lt;- newIORef javaNull
    specialAnimation &lt;- newIORef javaNull
    tileLayerPaintable &lt;- newIORef javaNull
    gdGameInputProcessor &lt;- newIORef javaNull
    downKeyEventHandler &lt;- newIORef javaNull
    upKeyEventHandler &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    musicManager &lt;- newIORef javaNull
    abeClientInformation &lt;- newIORef javaNull
    initGameProcessor &lt;- newIORef javaNull
    gamePerformanceInitUpdatePaintable &lt;- newIORef javaNull
    gyroOrientationSensor &lt;- newIORef javaNull
    accelerometerOrientationSensor &lt;- newIORef javaNull
    playerTimeDelayHelper &lt;- newIORef javaNull
    primaryPlayerQueue &lt;- newIORef javaNull
    secondaryPlayerQueue &lt;- newIORef javaNull
    features &lt;- newIORef javaNull
    soundGameFeature &lt;- newIORef javaNull
    let this = GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas header_ base basicColorUtil smallBasicColorCacheFactory imageCache gD_LAYOUT_COLOR wAIT portion gdResources gdNodeStatsFactory stringBuilder specialAnimation tileLayerPaintable gdGameInputProcessor downKeyEventHandler upKeyEventHandler smallIntegerSingletonFactory musicManager abeClientInformation initGameProcessor gamePerformanceInitUpdatePaintable gyroOrientationSensor accelerometerOrientationSensor playerTimeDelayHelper primaryPlayerQueue secondaryPlayerQueue features soundGameFeature
    jregisterLevel header_ this
    jregisterMethod header_ "getInGameMenuBehavior" (\() -&gt; getInGameMenuBehavior_impl this)
    jregisterMethod header_ "setProcessGameProcessorInit" (\() -&gt; setProcessGameProcessorInit_impl this)
    jregisterMethod header_ "setPlayingGameState" (\() -&gt; setPlayingGameState_impl this)
    jregisterMethod header_ "open" (\() -&gt; open_impl this)
    jregisterMethod header_ "close" (\() -&gt; close_impl this)
    jregisterMethod header_ "initSpecialPaint" (\() -&gt; initSpecialPaint_impl this)
    jregisterMethod header_ "mediaInit" (\() -&gt; mediaInit_impl this)
    jregisterMethod header_ "updateTouch" (\() -&gt; updateTouch_impl this)
    jregisterMethod header_ "initConfigurable" (\() -&gt; initConfigurable_impl this)
    jregisterMethod header_ "threadInit" (\() -&gt; threadInit_impl this)
    jregisterMethod header_ "buildGame" (\() -&gt; buildGame_impl this)
    jregisterMethod header_ "setGameState" (\() -&gt; setGameState_impl this)
    jregisterMethod header_ "draw" (\() -&gt; draw_impl this)
    jregisterMethod header_ "processGame" (\() -&gt; processGame_impl this)
    jregisterMethod header_ "processPlayingGame" (\() -&gt; processPlayingGame_impl this)
    jregisterMethod header_ "nextSong" (\() -&gt; nextSong_impl this)
    jregisterMethod header_ "endGameThread" (\() -&gt; endGameThread_impl this)
    jregisterMethod header_ "addCommands" (\() -&gt; addCommands_impl this)
    jregisterMethod header_ "handleRawKey" (\() -&gt; handleRawKey_impl this)
    jregisterMethod header_ "addKeyInputListener" (\() -&gt; addKeyInputListener_impl this)
    jregisterMethod header_ "removeAllGameKeyInputListenersOnBuild" (\() -&gt; removeAllGameKeyInputListenersOnBuild_impl this)
    jregisterMethod header_ "removeKeyInputListener" (\() -&gt; removeKeyInputListener_impl this)
    jregisterMethod header_ "setRunning" (\() -&gt; setRunning_impl this)
    jregisterMethod header_ "end2" (\() -&gt; end2_impl this)
    jregisterMethod header_ "end" (\() -&gt; end_impl this)
    pure this

initFields_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO ()
initFields_ this = do
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.imageCache =&lt;&lt; (ImageCacheFactory.getInstance)
    jset this.gD_LAYOUT_COLOR ("GDLayout1Color")
    jset this.wAIT =&lt;&lt; (GameSpeed.getDelay ((jio (GameSpeed.getInstance))))
    jset this.portion (4)
    jset this.gdResources =&lt;&lt; (GDResources.getInstance)
    jset this.gdNodeStatsFactory =&lt;&lt; (GDNodeStatsFactory.getInstance)
    jset this.stringBuilder =&lt;&lt; (StringMaker.new_)
    jset this.specialAnimation =&lt;&lt; (SpecialAnimation.getInstance)
    jset this.tileLayerPaintable =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: PaintableInterface.PaintableInterface) (NullPaintable.getInstance))
    jset this.gdGameInputProcessor =&lt;&lt; (GDGameInputProcessor.new_)
    jset this.downKeyEventHandler =&lt;&lt; (DownKeyEventHandler.getInstance)
    jset this.upKeyEventHandler =&lt;&lt; (UpKeyEventHandler.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.initGameProcessor =&lt;&lt; (InitGameProcessor.new_1 (javaCast this))
    jset this.gamePerformanceInitUpdatePaintable =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: InitUpdatePaintable.InitUpdatePaintable) (GamePerformanceInitUpdatePaintable.new_))
    jset this.gyroOrientationSensor =&lt;&lt; (GyroSensorFactory.getInstance)
    jset this.accelerometerOrientationSensor =&lt;&lt; (AccelerometerSensorFactory.getInstance)
    jset this.playerTimeDelayHelper =&lt;&lt; (TimeDelayHelper.new_1 2000)
    jset this.primaryPlayerQueue =&lt;&lt; (PrimaryPlayerQueueFactory.getInstance)
    jset this.secondaryPlayerQueue =&lt;&lt; (SecondaryPlayerQueueFactory.getInstance)
    jset this.features =&lt;&lt; (Features.getInstance)
    jset this.soundGameFeature ((jget ((jio (GameFeatureFactory.getInstance))).sOUND))
    pure ()

new_3 :: AbeClientInformationInterface.AbeClientInformationInterface -&gt; CommandListener.CommandListener -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
new_3 abeClientInformation commandListener allBinaryGameLayerManager = do
    this &lt;- newRecord_
    init_3 this abeClientInformation commandListener allBinaryGameLayerManager
    pure this

init_3 :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; AbeClientInformationInterface.AbeClientInformationInterface -&gt; CommandListener.CommandListener -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO ()
init_3 this abeClientInformation commandListener allBinaryGameLayerManager = do
        CombatGameCanvas.init_5 this.base (commandListener) (allBinaryGameLayerManager) (javaCast (jio (NoHighScoresFactory.getInstance))) (javaCast (jio (GDGameStaticInitializerFactory.new_))) (False)
        initFields_ this
        pure () -- super(...) is in the record above
        jset ((jget (this).gdResources)).currentLayoutRequiredTotal (0)
        jset (this).abeClientInformation (abeClientInformation)
        assignedValue &lt;- (MusicManagerFactory.createMusicManager (jget ((jio (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.getInstance))).soundList))
        jset (this).musicManager (assignedValue)
        Control.Monad.void (CombatGameCanvas.cleanupGame this)
        Control.Monad.void (LayerManagerEventHandler.addListener ((jio (LayerManagerEventHandler.getInstance))) (javaCast (jio (GroupLayerManagerListener.getInstance))))
        backgroundBasicColor &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jio (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 99 99 99)))
        foregroundBasicColor &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jio (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 (255 - (Prelude.fromIntegral (jget (backgroundBasicColor).red) :: Int)) (255 - (Prelude.fromIntegral (jget (backgroundBasicColor).green) :: Int)) (255 - (Prelude.fromIntegral (jget (backgroundBasicColor).blue) :: Int)))))
        Control.Monad.void (AllBinaryGameLayerManager.setBackgroundBasicColor ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) backgroundBasicColor)
        Control.Monad.void (AllBinaryGameLayerManager.setForegroundBasicColor ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) foregroundBasicColor)
        pure ()


getInGameMenuBehavior :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (BaseMenuBehavior.BaseMenuBehavior)
getInGameMenuBehavior object_ = jmethod object_ "getInGameMenuBehavior" (\() -&gt; (getInGameMenuBehavior_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

getInGameMenuBehavior_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (BaseMenuBehavior.BaseMenuBehavior)
getInGameMenuBehavior_super object_ = (getInGameMenuBehavior_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

getInGameMenuBehavior_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (BaseMenuBehavior.BaseMenuBehavior)
getInGameMenuBehavior_impl this = do
        (BaseMenuBehavior.getInstance)


setProcessGameProcessorInit :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
setProcessGameProcessorInit object_ = jmethod object_ "setProcessGameProcessorInit" (\() -&gt; (setProcessGameProcessorInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

setProcessGameProcessorInit_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
setProcessGameProcessorInit_super object_ = (setProcessGameProcessorInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

setProcessGameProcessorInit_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
setProcessGameProcessorInit_impl this = do
        (ProgressCanvas.isInGame ((jio (ProgressCanvasFactory.getInstance)))) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
            Control.Monad.void (CombatGameCanvas.setProcessGameProcessor this (javaCast (jio (GameProcessor.new_1 (javaCast this)))))
            (CombatGameCanvas.getMainStateProcessor this) &gt;&gt;= \javaGuardValue_ -&gt; when ((jtoObject javaGuardValue_) == (jtoObject (jget (this).initGameProcessor))) $ do
                (CombatGameCanvas.getGameState this) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget (JavaFieldOf.jfieldOf @"gameStateFactory" (this)))).pLAYING_GAME_STATE)) $ do
                    Control.Monad.void (CombatGameCanvas.setMainStateProcessor this (jio (CombatGameCanvas.getProcessGameProcessor this)))
        else do
            Control.Monad.void (CombatGameCanvas.setProcessGameProcessor this (javaCast (jget (this).initGameProcessor)))
        pure ()


setPlayingGameState :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
setPlayingGameState object_ = jmethod object_ "setPlayingGameState" (\() -&gt; (setPlayingGameState_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

setPlayingGameState_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
setPlayingGameState_super object_ = (setPlayingGameState_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

setPlayingGameState_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
setPlayingGameState_impl this = do
        Control.Monad.void (CombatGameCanvas.setWait this (jget (this).wAIT))
        Control.Monad.void (CombatGameCanvas.setGameSpecificPaintableP this (jio (Paintable.new_ &gt;&gt;= anonymousGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas0_ this)))
        pure ()


open :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
open object_ = jmethod object_ "open" (\() -&gt; (open_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

open_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
open_super object_ = (open_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

open_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
open_impl this = do
        Control.Monad.void (CombatGameCanvas.open_super this.base)
        Control.Monad.void (SpecialAnimation.open ((jget (this).specialAnimation)))
        pure ()


close :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
close object_ = jmethod object_ "close" (\() -&gt; (close_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

close_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
close_super object_ = (close_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

close_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
close_impl this = do
        Control.Monad.void (CombatGameCanvas.close_super this.base)
        Control.Monad.void (SpecialAnimation.close ((jget (this).specialAnimation)))
        pure ()


initSpecialPaint :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
initSpecialPaint object_ = jmethod object_ "initSpecialPaint" (\() -&gt; (initSpecialPaint_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

initSpecialPaint_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
initSpecialPaint_super object_ = (initSpecialPaint_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

initSpecialPaint_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
initSpecialPaint_impl this = do
        Control.Monad.void (CombatGameCanvas.initSpecialPaint_super this.base)
        jset ((jio (GameNotificationEventHandler.getInstance))).enabled (False)
        Control.Monad.void (CombatGameCanvas.setStartIntermissionPaintable this (jio (NullInitUpdatePaintable.getInstance)))
        pure ()


-- throws Exception
mediaInit :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
mediaInit object_ = jmethod object_ "mediaInit" (\() -&gt; (mediaInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

mediaInit_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
mediaInit_super object_ = (mediaInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

mediaInit_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
mediaInit_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this "mediaInit")
        Control.Monad.void (AllBinaryMediaManager.init (jio (GDGameSoundsFactory.getInstance)))
        pure ()


-- throws Exception
updateTouch :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
updateTouch object_ = jmethod object_ "updateTouch" (\() -&gt; (updateTouch_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

updateTouch_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
updateTouch_super object_ = (updateTouch_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

updateTouch_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
updateTouch_impl this = do
        gameInfo &lt;- (AllBinaryGameLayerManager.getGameInfo ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))
        pure ()
        pure ()


-- throws Exception
initConfigurable :: (JavaObjectClass this_) =&gt; this_ -&gt; AbeClientInformationInterface.AbeClientInformationInterface -&gt; IO (())
initConfigurable object_ a1 = jmethod object_ "initConfigurable" (\() -&gt; (initConfigurable_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

initConfigurable_super :: (JavaObjectClass this_) =&gt; this_ -&gt; AbeClientInformationInterface.AbeClientInformationInterface -&gt; IO (())
initConfigurable_super object_ a1 = (initConfigurable_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

initConfigurable_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; AbeClientInformationInterface.AbeClientInformationInterface -&gt; IO (())
initConfigurable_impl this abeClientInformation = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "initConfigurable" e)
            ) $ do
            progressCanvas &lt;- (ProgressCanvasFactory.getInstance)
            (ChangedGameFeatureListener.isChanged ((jio (ChangedGameFeatureListener.getInstance)))) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
                Control.Monad.void (CombatGameCanvas.initConfigurable_super this.base abeClientInformation)
                Control.Monad.void (AllBinaryVibration.init)
                Control.Monad.void (CombatGameCanvas.initConfigurablePortion_super this.base (jget (this).portion))
                Control.Monad.void (ChangedGameFeatureListener.setChanged ((jio (ChangedGameFeatureListener.getInstance))) False)
                (CombatGameCanvas.isRunning this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                    javaReturn (())
            else do
                Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas 4 "Skipping Configurable")
    pure ()


-- throws Exception
threadInit :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
threadInit object_ = jmethod object_ "threadInit" (\() -&gt; (threadInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

threadInit_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
threadInit_super object_ = (threadInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

threadInit_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
threadInit_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "_init" e)
            ) $ do
            portion &lt;- jpure (60)
            Control.Monad.void (CombatGameCanvas.initApp_super this.base (jget (this).abeClientInformation))
            (CombatGameCanvas.isRunning this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                javaReturn (())
            (CombatGameCanvas.isInitialized this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                (CombatGameCanvas.isRunning this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                    javaReturn (())
                progressCanvas &lt;- (ProgressCanvasFactory.getInstance)
                Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Main Processors")
                Control.Monad.void (CombatGameCanvas.setWait this (jget (this).wAIT))
                Control.Monad.void (CombatGameCanvas.loadState this)
                list &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
                features &lt;- (Features.getInstance)
                gameFeatureFactory &lt;- (GameFeatureFactory.getInstance)
                (Features.isFeature features (javaCast (jget (gameFeatureFactory).aRTIFICIAL_INTELLEGENCE_PROCESSOR))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                    Control.Monad.void (BasicArrayList.add list (jio (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.new_)))
                (Features.isFeature features (javaCast (jget (gameFeatureFactory).gAME_INPUT_LAYER_PROCESSOR))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                    Control.Monad.void (BasicArrayList.add list (jio (OptimizedGameInputLayerProcessorForCollidableLayer.new_)))
                (Features.isFeature features (javaCast (jget (gameFeatureFactory).tICKABLE_LAYER_PROCESSOR))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                    Control.Monad.void (BasicArrayList.add list (jio (OptimizedTickableLayerProcessor.new_)))
                Control.Monad.void (AllBinaryGameLayerManager.setLayerProcessorList ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) list)
                Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Initializing Game")
            Control.Monad.void (CombatGameCanvas.addPlayerGameInput this (jio (GDGameInputProcessor.getPlayerGameInput ((jget (this).gdGameInputProcessor)))))
            Control.Monad.void (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.buildGame this False)
            Control.Monad.void (FullScreenUtil.initOnRun ((jio (FullScreenUtil.getInstance))) (javaCast this) (jio (CombatGameCanvas.getCustomCommandListener this)))
    pure ()


-- throws Exception
buildGame :: (JavaObjectClass this_) =&gt; this_ -&gt; Bool -&gt; IO (())
buildGame object_ a1 = jmethod object_ "buildGame" (\() -&gt; (buildGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

buildGame_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Bool -&gt; IO (())
buildGame_super object_ a1 = (buildGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

buildGame_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; Bool -&gt; IO (())
buildGame_impl this isProgress = do
    javaCatchReturn $ do
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: SpecialAnimation.SpecialAnimation) (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance_j2 (javaCast this) (jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))
        jset (this).specialAnimation (assignedValue)
        Control.Monad.void (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.setPlayingGameState this)
        Control.Monad.void (CombatGameCanvas.loadResources this (jio (GameInfo.getCurrentLevel ((jio (AllBinaryGameLayerManager.getGameInfo ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this))))))))))
        progressCanvas &lt;- (ProgressCanvasFactory.getInstance)
        portion &lt;- newIORef =&lt;&lt; jpure (30 :: Int)
        when (isProgress &amp;&amp; (jio (CombatGameCanvas.isMainCanvas this))) $ do
            Control.Monad.void (ProgressCanvas.start progressCanvas)
            Control.Monad.void (CommandListener.commandAction ((jio (CombatGameCanvas.getCustomCommandListener this))) (jget ((jio (MyCommandsFactory.getInstance))).sET_DISPLAYABLE) (javaCast progressCanvas))
            jset portion (4)
        Control.Monad.void (PlayerQueue.clear ((jio (PrimaryPlayerQueueFactory.getInstance))))
        Control.Monad.void (PlayerQueue.clear ((jio (SecondaryPlayerQueueFactory.getInstance))))
        (CombatGameCanvas.isRunning this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Building Game Level")
        layerManager &lt;- (CombatGameCanvas.getLayerManager this)
        Control.Monad.void (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.build ((jio (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.new_1 layerManager))))
        Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Set Background")
        (CombatGameCanvas.isRunning this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Ending Custom Build")
        (GameInfo.getGameType ((jio (AllBinaryGameLayerManager.getGameInfo ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))))) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jio (GameTypeFactory.getInstance))).bOT)) $ do
            pure ()
        Control.Monad.void (CombatGameCanvas.buildGame_super this.base (jget (this).portion))
        Control.Monad.void (IntermissionInterface.setEnabled ((jio (CombatGameCanvas.getStartIntermissionInterface this))) True)
        Control.Monad.void (IntermissionInterface.setEnabled ((jio (CombatGameCanvas.getEndLevelIntermissionInterface this))) False)
        Control.Monad.void (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.setGameState this (jget ((jget (JavaFieldOf.jfieldOf @"gameStateFactory" (this)))).pLAYING_GAME_STATE))
    pure ()


-- throws Exception
setGameState :: (JavaObjectClass this_) =&gt; this_ -&gt; GameState.GameState -&gt; IO (())
setGameState object_ a1 = jmethod object_ "setGameState" (\() -&gt; (setGameState_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

setGameState_super :: (JavaObjectClass this_) =&gt; this_ -&gt; GameState.GameState -&gt; IO (())
setGameState_super object_ a1 = (setGameState_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

setGameState_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; GameState.GameState -&gt; IO (())
setGameState_impl this gameState = do
        Control.Monad.void (CombatGameCanvas.setGameState_super this.base gameState)
        intermissionFactory &lt;- (IntermissionFactory.getInstance)
        (CombatGameCanvas.getGameState this) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == (jget ((jget (JavaFieldOf.jfieldOf @"gameStateFactory" (this)))).pLAYING_GAME_STATE)) then do
            Control.Monad.void (CombatGameCanvas.setMainStateProcessor this (jio (CombatGameCanvas.getProcessGameProcessor this)))
        else if ((((jio (CombatGameCanvas.getGameState this)) == (jget (intermissionFactory).wAIT_LEVEL_INTERMISSION_GAME_STATE)) || ((jio (CombatGameCanvas.getGameState this)) == (jget (intermissionFactory).sHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) || ((jio (CombatGameCanvas.getGameState this)) == (jget (intermissionFactory).sHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE))) then do
            pure ()
        else do
            Control.Monad.void (CombatGameCanvas.setMainStateProcessor this (jio (CombatGameCanvas.getProcessGameProcessor this)))
        pure ()


draw :: (JavaObjectClass this_) =&gt; this_ -&gt; Graphics.Graphics -&gt; IO (())
draw object_ a1 = jmethod object_ "draw" (\() -&gt; (draw_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

draw_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Graphics.Graphics -&gt; IO (())
draw_super object_ a1 = (draw_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

draw_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; Graphics.Graphics -&gt; IO (())
draw_impl this graphics = do
        Control.Monad.void (CombatGameCanvas.clear this graphics)
        Control.Monad.void (BasicColorSetUtil.setBasicColorP ((jget (JavaFieldOf.jfieldOf @"basicSetColorUtil" (this)))) graphics (jio (AllBinaryGameLayerManager.getForegroundBasicColor ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))))
        Control.Monad.void (PaintableInterface.paint ((jget (this).tileLayerPaintable)) graphics)
        Control.Monad.void (AllBinaryGameLayerManager.paint ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) graphics 0 0)
        Control.Monad.void (Paintable.paint ((jget (JavaFieldOf.jfieldOf @"nonBotPaintable" (this)))) graphics)
        Control.Monad.void (Paintable.paint ((jget (JavaFieldOf.jfieldOf @"gameSpecificPaintable" (this)))) graphics)
        Control.Monad.void (Paintable.paint ((jget (JavaFieldOf.jfieldOf @"touchPaintable" (this)))) graphics)
        Control.Monad.void (ScreenCapture.saveFrame ((jget (JavaFieldOf.jfieldOf @"screenCapture" (this)))))
        Control.Monad.void (Paintable.paint ((jio (CombatGameCanvas.getTouchPaintableP this))) graphics)
        pure ()


-- throws Exception
processGame :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processGame object_ = jmethod object_ "processGame" (\() -&gt; (processGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

processGame_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processGame_super object_ = (processGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

processGame_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
processGame_impl this = do
        (TimeDelayHelper.isTimeTNT ((jget (this).playerTimeDelayHelper))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            (Features.isFeature ((jget (this).features)) (javaCast (jget (this).soundGameFeature))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                pure ()
        Control.Monad.void (CombatGameCanvas.processGame_super this.base)
        Control.Monad.void (InitUpdatePaintable.update ((jget (this).gamePerformanceInitUpdatePaintable)))
        pure ()


-- throws Exception
processPlayingGame :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processPlayingGame object_ = jmethod object_ "processPlayingGame" (\() -&gt; (processPlayingGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

processPlayingGame_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processPlayingGame_super object_ = (processPlayingGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

processPlayingGame_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
processPlayingGame_impl this = do
        Control.Monad.void (BaseGDNodeStats.reset ((jget (this).gdNodeStatsFactory)))
        Control.Monad.void (MusicManager.process ((jget (this).musicManager)))
        Control.Monad.void (GDGameInputProcessor.process ((jget (this).gdGameInputProcessor)) (javaCast (jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) (javaCast (jget (this).specialAnimation)))
        Control.Monad.void (CombatGameCanvas.processPlayingGame_super this.base)
        Control.Monad.void (SpecialAnimation.process ((jget (this).specialAnimation)))
        Control.Monad.void (BaseGDNodeStats.log ((jget (this).gdNodeStatsFactory)) (jget (this).stringBuilder) this)
        pure ()


nextSong :: (JavaObjectClass this_) =&gt; this_ -&gt; Sound.Sound -&gt; Int -&gt; Int -&gt; IO (())
nextSong object_ a1 a2 a3 = jmethod object_ "nextSong" (\() -&gt; (nextSong_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1 a2 a3

nextSong_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Sound.Sound -&gt; Int -&gt; Int -&gt; IO (())
nextSong_super object_ a1 a2 a3 = (nextSong_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1 a2 a3

nextSong_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; Sound.Sound -&gt; Int -&gt; Int -&gt; IO (())
nextSong_impl this nextSongSound leftVolume rightVolume = do
        Control.Monad.void (MusicManager.nextSong ((jget (this).musicManager)) nextSongSound leftVolume rightVolume)
        pure ()


-- throws Exception
endGameThread :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
endGameThread object_ = jmethod object_ "endGameThread" (\() -&gt; (endGameThread_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

endGameThread_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
endGameThread_super object_ = (endGameThread_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

endGameThread_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
endGameThread_impl this = do
        Control.Monad.void (CombatGameCanvas.endGameThread_super this.base)
        Control.Monad.void (MusicManager.stop ((jget (this).musicManager)))
        pure ()


addCommands :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addCommands object_ = jmethod object_ "addCommands" (\() -&gt; (addCommands_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

addCommands_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addCommands_super object_ = (addCommands_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

addCommands_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
addCommands_impl this = do
        gdGameCommandFactory &lt;- (GDGameCommandFactory.getInstance)
        gameCommandsFactory &lt;- (GameCommandsFactory.getInstance)
        myCommandsFactory &lt;- (MyCommandsFactory.getInstance)
        (DebugFactory.getInstance) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jio (NoDebug.getInstance))) $ do
            Control.Monad.void (CombatGameCanvas.addCommand this (jget (gameCommandsFactory).sTART_TRACE))
        Control.Monad.void (CombatGameCanvas.addCommand this (jget (gameCommandsFactory).rESTART_COMMAND))
        Control.Monad.void (CombatGameCanvas.addCommand this (jget (myCommandsFactory).pAUSE_COMMAND))
        Control.Monad.void (CombatGameCanvas.addCommand this (jget (gameCommandsFactory).qUIT_COMMAND))
        pure ()


-- throws Exception
handleRawKey :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; Bool -&gt; IO (())
handleRawKey object_ a1 a2 a3 = jmethod object_ "handleRawKey" (\() -&gt; (handleRawKey_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1 a2 a3

handleRawKey_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; Bool -&gt; IO (())
handleRawKey_super object_ a1 a2 a3 = (handleRawKey_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1 a2 a3

handleRawKey_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; Int -&gt; Int -&gt; Bool -&gt; IO (())
handleRawKey_impl this keyCode deviceId repeated = do
        pure ()


addKeyInputListener :: (JavaObjectClass this_) =&gt; this_ -&gt; PlayerGameInput.PlayerGameInput -&gt; IO (())
addKeyInputListener object_ a1 = jmethod object_ "addKeyInputListener" (\() -&gt; (addKeyInputListener_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

addKeyInputListener_super :: (JavaObjectClass this_) =&gt; this_ -&gt; PlayerGameInput.PlayerGameInput -&gt; IO (())
addKeyInputListener_super object_ a1 = (addKeyInputListener_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

addKeyInputListener_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; PlayerGameInput.PlayerGameInput -&gt; IO (())
addKeyInputListener_impl this playerGameInput = do
        Control.Monad.void (CombatGameCanvas.addKeyInputListener_super this.base playerGameInput)
        Control.Monad.void (DownKeyEventHandlerBase.addListenerSingleThreaded ((jio (DownKeyEventHandler.getInstanceForPlayer ((jget (this).downKeyEventHandler)) (jio (PlayerGameInput.getPlayerInputId playerGameInput))))) (javaCast playerGameInput))
        Control.Monad.void (UpKeyEventHandlerBase.addListenerSingleThreaded ((jio (UpKeyEventHandler.getInstanceForPlayer ((jget (this).upKeyEventHandler)) (jio (PlayerGameInput.getPlayerInputId playerGameInput))))) (javaCast playerGameInput))
        pure ()


removeAllGameKeyInputListenersOnBuild :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
removeAllGameKeyInputListenersOnBuild object_ = jmethod object_ "removeAllGameKeyInputListenersOnBuild" (\() -&gt; (removeAllGameKeyInputListenersOnBuild_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

removeAllGameKeyInputListenersOnBuild_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
removeAllGameKeyInputListenersOnBuild_super object_ = (removeAllGameKeyInputListenersOnBuild_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

removeAllGameKeyInputListenersOnBuild_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
removeAllGameKeyInputListenersOnBuild_impl this = do
</xsl:text></xsl:when><xsl:otherwise><xsl:text>import CombatGameCanvas hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInGameMenuBehavior, getInGameMenuBehavior_super, getInGameMenuBehavior_impl, setProcessGameProcessorInit, setProcessGameProcessorInit_super, setProcessGameProcessorInit_impl, setPlayingGameState, setPlayingGameState_super, setPlayingGameState_impl, open, open_super, open_impl, close, close_super, close_impl, initSpecialPaint, initSpecialPaint_super, initSpecialPaint_impl, mediaInit, mediaInit_super, mediaInit_impl, updateTouch, updateTouch_super, updateTouch_impl, initConfigurable, initConfigurable_super, initConfigurable_impl, threadInit, threadInit_super, threadInit_impl, buildGame, buildGame_super, buildGame_impl, setGameState, setGameState_super, setGameState_impl, draw, draw_super, draw_impl, processGame, processGame_super, processGame_impl, processPlayingGame, processPlayingGame_super, processPlayingGame_impl, nextSong, nextSong_super, nextSong_impl, endGameThread, endGameThread_super, endGameThread_impl, addCommands, addCommands_super, addCommands_impl, handleRawKey, handleRawKey_super, handleRawKey_impl, addKeyInputListener, addKeyInputListener_super, addKeyInputListener_impl, removeKeyInputListener, removeKeyInputListener_super, removeKeyInputListener_impl, setRunning, setRunning_super, setRunning_impl, end2, end2_super, end2_impl, end, end_super, end_impl, basicColorUtil, smallBasicColorCacheFactory, imageCache, gD_LAYOUT_COLOR, wAIT, portion, gdResources, gdNodeStatsFactory, stringBuilder, specialAnimation, tileLayerPaintable, gdGameInputProcessor, downKeyEventHandler, upKeyEventHandler, smallIntegerSingletonFactory, musicManager, abeClientInformation, initGameProcessor, gamePerformanceInitUpdatePaintable, gyroOrientationSensor, accelerometerOrientationSensor, playerTimeDelayHelper, primaryPlayerQueue, secondaryPlayerQueue, features, soundGameFeature)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified GDGameInputProcessor -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation -- same package or java.lang
import qualified GDGameGlobals -- same package or java.lang
import qualified BasicColorSetUtil -- same package or java.lang
import qualified GameStateFactory -- same package or java.lang
import qualified ScreenCapture -- same package or java.lang
import qualified IntermissionInterface -- same package or java.lang
import qualified DownKeyEventHandlerBase -- same package or java.lang
import qualified UpKeyEventHandlerBase -- same package or java.lang
import qualified RunnableCanvas -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified AllBinarySensor -- same package or java.lang
import qualified BaseChangedGameFeatureListener -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified ImageCacheBase -- same package or java.lang
import qualified HighScoresBase -- same package or java.lang
import qualified LayerProcessor -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified GameRunnable -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
import qualified CommandListener -- javax.microedition.lcdui.CommandListener
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDGameStaticInitializerFactory -- org.allbinary.game.init.GDGameStaticInitializerFactory
import qualified GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder -- org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
import qualified AccelerometerSensorFactory -- org.allbinary.input.accelerometer.AccelerometerSensorFactory
import qualified AllBinaryOrientationSensor -- org.allbinary.input.gyro.AllBinaryOrientationSensor
import qualified GyroSensorFactory -- org.allbinary.input.gyro.GyroSensorFactory
import qualified GDGameSoundsFactory -- org.allbinary.media.audio.GDGameSoundsFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer -- org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameInfo -- org.allbinary.game.GameInfo
import qualified GameTypeFactory -- org.allbinary.game.GameTypeFactory
import qualified IntermissionFactory -- org.allbinary.game.IntermissionFactory
import qualified FullScreenUtil -- org.allbinary.canvas.FullScreenUtil
import qualified DebugFactory -- org.allbinary.debug.DebugFactory
import qualified NoDebug -- org.allbinary.debug.NoDebug
import qualified GDGameCommandFactory -- org.allbinary.game.GDGameCommandFactory
import qualified OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer -- org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
import qualified GameSpeed -- org.allbinary.game.configuration.GameSpeed
import qualified ChangedGameFeatureListener -- org.allbinary.game.configuration.event.ChangedGameFeatureListener
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GameFeature -- org.allbinary.game.configuration.feature.GameFeature
import qualified GameFeatureFactory -- org.allbinary.game.configuration.feature.GameFeatureFactory
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified CombatGameCanvas -- org.allbinary.game.combat.canvas.CombatGameCanvas
import qualified GameCommandsFactory -- org.allbinary.game.commands.GameCommandsFactory
import qualified BaseMenuBehavior -- org.allbinary.game.displayable.canvas.BaseMenuBehavior
import qualified GamePerformanceInitUpdatePaintable -- org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
import qualified StartIntermissionPaintable -- org.allbinary.game.displayable.canvas.StartIntermissionPaintable
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified PlayerGameInput -- org.allbinary.game.input.PlayerGameInput
import qualified DownKeyEventHandler -- org.allbinary.game.input.event.DownKeyEventHandler
import qualified UpKeyEventHandler -- org.allbinary.game.input.event.UpKeyEventHandler
import qualified OptimizedGameInputLayerProcessorForCollidableLayer -- org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified PaintableLayerComposite -- org.allbinary.game.layer.PaintableLayerComposite
import qualified PlayerGameInputGameLayer -- org.allbinary.game.layer.PlayerGameInputGameLayer
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified BaseGDNodeStats -- org.allbinary.game.layout.BaseGDNodeStats
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDGeographicMap -- org.allbinary.game.map.GDGeographicMap
import qualified GDResources -- org.allbinary.game.gd.resource.GDResources
import qualified GDLazyResources -- org.allbinary.game.gd.resource.GDLazyResources
import qualified BasicHighScoresFactory -- org.allbinary.game.score.BasicHighScoresFactory
import qualified NoHighScoresFactory -- org.allbinary.game.score.NoHighScoresFactory
import qualified GameState -- org.allbinary.game.state.GameState
import qualified OptimizedTickableLayerProcessor -- org.allbinary.game.tick.OptimizedTickableLayerProcessor
import qualified ProgressCanvas -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
import qualified ProgressCanvasFactory -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MyCommandsFactory -- org.allbinary.graphics.displayable.command.MyCommandsFactory
import qualified MusicManagerFactory -- org.allbinary.media.audio.music.MusicManagerFactory
import qualified GameNotificationEventHandler -- org.allbinary.game.layer.hud.event.GameNotificationEventHandler
import qualified CurrentDisplayableFactory -- org.allbinary.graphics.opengles.CurrentDisplayableFactory
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified NullPaintable -- org.allbinary.graphics.paint.NullPaintable
import qualified InitUpdatePaintable -- org.allbinary.graphics.paint.InitUpdatePaintable
import qualified NullInitUpdatePaintable -- org.allbinary.graphics.paint.NullInitUpdatePaintable
import qualified Paintable -- org.allbinary.graphics.paint.Paintable
import qualified PaintableInterface -- org.allbinary.graphics.paint.PaintableInterface
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified ImageCacheFactory -- org.allbinary.image.ImageCacheFactory
import qualified LayerManagerEventHandler -- org.allbinary.layer.event.LayerManagerEventHandler
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified AllBinaryVibration -- org.allbinary.media.AllBinaryVibration
import qualified AllBinaryMediaManager -- org.allbinary.media.audio.AllBinaryMediaManager
import qualified GameProcessor -- org.allbinary.game.displayable.canvas.GameProcessor
import qualified InitGameProcessor -- org.allbinary.game.displayable.canvas.InitGameProcessor
import qualified GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
import qualified GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory -- org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory
import qualified PlayerQueue -- org.allbinary.media.audio.PlayerQueue
import qualified PrimaryPlayerQueueFactory -- org.allbinary.media.audio.PrimaryPlayerQueueFactory
import qualified SecondaryPlayerQueueFactory -- org.allbinary.media.audio.SecondaryPlayerQueueFactory
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified MusicManager -- org.allbinary.media.audio.music.MusicManager
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified BasicGeographicMapUtil -- org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
import qualified GeographicMapCompositeInterface -- org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

default (Int, Int64, Double)

data GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
    { header_ :: JavaHeader
    , base :: CombatGameCanvas.CombatGameCanvas
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , imageCache :: IORef (ImageCache.ImageCache)
    , gD_LAYOUT_COLOR :: IORef (String)
    , wAIT :: IORef (Int)
    , portion :: IORef (Int)
    , gdResources :: IORef (GDResources.GDResources)
    , gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)
    , stringBuilder :: IORef (StringMaker.StringMaker)
    , specialAnimation :: IORef (SpecialAnimation.SpecialAnimation)
    , tileLayerPaintable :: IORef (PaintableInterface.PaintableInterface)
    , gdGameInputProcessor :: IORef (GDGameInputProcessor.GDGameInputProcessor)
    , downKeyEventHandler :: IORef (DownKeyEventHandler.DownKeyEventHandler)
    , upKeyEventHandler :: IORef (UpKeyEventHandler.UpKeyEventHandler)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , musicManager :: IORef (MusicManager.MusicManager)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    , initGameProcessor :: IORef (InitGameProcessor.InitGameProcessor)
    , gamePerformanceInitUpdatePaintable :: IORef (InitUpdatePaintable.InitUpdatePaintable)
    , gyroOrientationSensor :: IORef (AllBinaryOrientationSensor.AllBinaryOrientationSensor)
    , accelerometerOrientationSensor :: IORef (AllBinaryOrientationSensor.AllBinaryOrientationSensor)
    , playerTimeDelayHelper :: IORef (TimeDelayHelper.TimeDelayHelper)
    , primaryPlayerQueue :: IORef (PlayerQueue.PlayerQueue)
    , secondaryPlayerQueue :: IORef (PlayerQueue.PlayerQueue)
    , features :: IORef (Features.Features)
    , soundGameFeature :: IORef (GameFeature.GameFeature)
    }

instance JavaNull GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas where
    javaNull = javaNullRecord "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas"

instance JavaEquals GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas where
    (==) = jrecordEquals

instance JavaObjectClass GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CombatGameCanvas.CombatGameCanvas) a =&gt; JavaFieldOf.JFieldOf n GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (ImageCache.ImageCache)) =&gt; JavaFieldOf.JFieldOf "imageCache" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.imageCache

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "gD_LAYOUT_COLOR" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gD_LAYOUT_COLOR

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "wAIT" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.wAIT

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "portion" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.portion

instance (a ~ (GDResources.GDResources)) =&gt; JavaFieldOf.JFieldOf "gdResources" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gdResources

instance (a ~ (BaseGDNodeStats.BaseGDNodeStats)) =&gt; JavaFieldOf.JFieldOf "gdNodeStatsFactory" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gdNodeStatsFactory

instance (a ~ (StringMaker.StringMaker)) =&gt; JavaFieldOf.JFieldOf "stringBuilder" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.stringBuilder

instance (a ~ (SpecialAnimation.SpecialAnimation)) =&gt; JavaFieldOf.JFieldOf "specialAnimation" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.specialAnimation

instance (a ~ (PaintableInterface.PaintableInterface)) =&gt; JavaFieldOf.JFieldOf "tileLayerPaintable" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.tileLayerPaintable

instance (a ~ (GDGameInputProcessor.GDGameInputProcessor)) =&gt; JavaFieldOf.JFieldOf "gdGameInputProcessor" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gdGameInputProcessor

instance (a ~ (DownKeyEventHandler.DownKeyEventHandler)) =&gt; JavaFieldOf.JFieldOf "downKeyEventHandler" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.downKeyEventHandler

instance (a ~ (UpKeyEventHandler.UpKeyEventHandler)) =&gt; JavaFieldOf.JFieldOf "upKeyEventHandler" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.upKeyEventHandler

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (MusicManager.MusicManager)) =&gt; JavaFieldOf.JFieldOf "musicManager" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.musicManager

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) =&gt; JavaFieldOf.JFieldOf "abeClientInformation" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.abeClientInformation

instance (a ~ (InitGameProcessor.InitGameProcessor)) =&gt; JavaFieldOf.JFieldOf "initGameProcessor" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.initGameProcessor

instance (a ~ (InitUpdatePaintable.InitUpdatePaintable)) =&gt; JavaFieldOf.JFieldOf "gamePerformanceInitUpdatePaintable" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gamePerformanceInitUpdatePaintable

instance (a ~ (AllBinaryOrientationSensor.AllBinaryOrientationSensor)) =&gt; JavaFieldOf.JFieldOf "gyroOrientationSensor" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.gyroOrientationSensor

instance (a ~ (AllBinaryOrientationSensor.AllBinaryOrientationSensor)) =&gt; JavaFieldOf.JFieldOf "accelerometerOrientationSensor" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.accelerometerOrientationSensor

instance (a ~ (TimeDelayHelper.TimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "playerTimeDelayHelper" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.playerTimeDelayHelper

instance (a ~ (PlayerQueue.PlayerQueue)) =&gt; JavaFieldOf.JFieldOf "primaryPlayerQueue" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.primaryPlayerQueue

instance (a ~ (PlayerQueue.PlayerQueue)) =&gt; JavaFieldOf.JFieldOf "secondaryPlayerQueue" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.secondaryPlayerQueue

instance (a ~ (Features.Features)) =&gt; JavaFieldOf.JFieldOf "features" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.features

instance (a ~ (GameFeature.GameFeature)) =&gt; JavaFieldOf.JFieldOf "soundGameFeature" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas a where
    jfieldOf object = object.soundGameFeature

newRecord_ :: IO GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
newRecord_ = do
    base &lt;- CombatGameCanvas.newRecord_
    let header_ = base.header_
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    imageCache &lt;- newIORef javaNull
    gD_LAYOUT_COLOR &lt;- newIORef ""
    wAIT &lt;- newIORef 0
    portion &lt;- newIORef 0
    gdResources &lt;- newIORef javaNull
    gdNodeStatsFactory &lt;- newIORef javaNull
    stringBuilder &lt;- newIORef javaNull
    specialAnimation &lt;- newIORef javaNull
    tileLayerPaintable &lt;- newIORef javaNull
    gdGameInputProcessor &lt;- newIORef javaNull
    downKeyEventHandler &lt;- newIORef javaNull
    upKeyEventHandler &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    musicManager &lt;- newIORef javaNull
    abeClientInformation &lt;- newIORef javaNull
    initGameProcessor &lt;- newIORef javaNull
    gamePerformanceInitUpdatePaintable &lt;- newIORef javaNull
    gyroOrientationSensor &lt;- newIORef javaNull
    accelerometerOrientationSensor &lt;- newIORef javaNull
    playerTimeDelayHelper &lt;- newIORef javaNull
    primaryPlayerQueue &lt;- newIORef javaNull
    secondaryPlayerQueue &lt;- newIORef javaNull
    features &lt;- newIORef javaNull
    soundGameFeature &lt;- newIORef javaNull
    let this = GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas header_ base basicColorUtil smallBasicColorCacheFactory imageCache gD_LAYOUT_COLOR wAIT portion gdResources gdNodeStatsFactory stringBuilder specialAnimation tileLayerPaintable gdGameInputProcessor downKeyEventHandler upKeyEventHandler smallIntegerSingletonFactory musicManager abeClientInformation initGameProcessor gamePerformanceInitUpdatePaintable gyroOrientationSensor accelerometerOrientationSensor playerTimeDelayHelper primaryPlayerQueue secondaryPlayerQueue features soundGameFeature
    jregisterLevel header_ this
    jregisterMethod header_ "getInGameMenuBehavior" (\() -&gt; getInGameMenuBehavior_impl this)
    jregisterMethod header_ "setProcessGameProcessorInit" (\() -&gt; setProcessGameProcessorInit_impl this)
    jregisterMethod header_ "setPlayingGameState" (\() -&gt; setPlayingGameState_impl this)
    jregisterMethod header_ "open" (\() -&gt; open_impl this)
    jregisterMethod header_ "close" (\() -&gt; close_impl this)
    jregisterMethod header_ "initSpecialPaint" (\() -&gt; initSpecialPaint_impl this)
    jregisterMethod header_ "mediaInit" (\() -&gt; mediaInit_impl this)
    jregisterMethod header_ "updateTouch" (\() -&gt; updateTouch_impl this)
    jregisterMethod header_ "initConfigurable" (\() -&gt; initConfigurable_impl this)
    jregisterMethod header_ "threadInit" (\() -&gt; threadInit_impl this)
    jregisterMethod header_ "buildGame" (\() -&gt; buildGame_impl this)
    jregisterMethod header_ "setGameState" (\() -&gt; setGameState_impl this)
    jregisterMethod header_ "draw" (\() -&gt; draw_impl this)
    jregisterMethod header_ "processGame" (\() -&gt; processGame_impl this)
    jregisterMethod header_ "processPlayingGame" (\() -&gt; processPlayingGame_impl this)
    jregisterMethod header_ "nextSong" (\() -&gt; nextSong_impl this)
    jregisterMethod header_ "endGameThread" (\() -&gt; endGameThread_impl this)
    jregisterMethod header_ "addCommands" (\() -&gt; addCommands_impl this)
    jregisterMethod header_ "handleRawKey" (\() -&gt; handleRawKey_impl this)
    jregisterMethod header_ "addKeyInputListener" (\() -&gt; addKeyInputListener_impl this)
    jregisterMethod header_ "removeKeyInputListener" (\() -&gt; removeKeyInputListener_impl this)
    jregisterMethod header_ "setRunning" (\() -&gt; setRunning_impl this)
    jregisterMethod header_ "end2" (\() -&gt; end2_impl this)
    jregisterMethod header_ "end" (\() -&gt; end_impl this)
    pure this

initFields_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO ()
initFields_ this = do
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.imageCache =&lt;&lt; (ImageCacheFactory.getInstance)
    jset this.gD_LAYOUT_COLOR ("GDLayout2Color")
    jset this.wAIT =&lt;&lt; (GameSpeed.getDelay ((jio (GameSpeed.getInstance))))
    jset this.portion (4)
    jset this.gdResources =&lt;&lt; (GDResources.getInstance)
    jset this.gdNodeStatsFactory =&lt;&lt; (GDNodeStatsFactory.getInstance)
    jset this.stringBuilder =&lt;&lt; (StringMaker.new_)
    jset this.specialAnimation =&lt;&lt; (SpecialAnimation.getInstance)
    jset this.tileLayerPaintable =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: PaintableInterface.PaintableInterface) (NullPaintable.getInstance))
    jset this.gdGameInputProcessor =&lt;&lt; (GDGameInputProcessor.new_)
    jset this.downKeyEventHandler =&lt;&lt; (DownKeyEventHandler.getInstance)
    jset this.upKeyEventHandler =&lt;&lt; (UpKeyEventHandler.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.initGameProcessor =&lt;&lt; (InitGameProcessor.new_1 (javaCast this))
    jset this.gamePerformanceInitUpdatePaintable =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: InitUpdatePaintable.InitUpdatePaintable) (GamePerformanceInitUpdatePaintable.new_))
    jset this.gyroOrientationSensor =&lt;&lt; (GyroSensorFactory.getInstance)
    jset this.accelerometerOrientationSensor =&lt;&lt; (AccelerometerSensorFactory.getInstance)
    jset this.playerTimeDelayHelper =&lt;&lt; (TimeDelayHelper.new_1 2000)
    jset this.primaryPlayerQueue =&lt;&lt; (PrimaryPlayerQueueFactory.getInstance)
    jset this.secondaryPlayerQueue =&lt;&lt; (SecondaryPlayerQueueFactory.getInstance)
    jset this.features =&lt;&lt; (Features.getInstance)
    jset this.soundGameFeature ((jget ((jio (GameFeatureFactory.getInstance))).sOUND))
    pure ()

new_3 :: AbeClientInformationInterface.AbeClientInformationInterface -&gt; CommandListener.CommandListener -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
new_3 abeClientInformation commandListener allBinaryGameLayerManager = do
    this &lt;- newRecord_
    init_3 this abeClientInformation commandListener allBinaryGameLayerManager
    pure this

init_3 :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; AbeClientInformationInterface.AbeClientInformationInterface -&gt; CommandListener.CommandListener -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO ()
init_3 this abeClientInformation commandListener allBinaryGameLayerManager = do
        CombatGameCanvas.init_5 this.base (commandListener) (allBinaryGameLayerManager) (javaCast (jio (NoHighScoresFactory.getInstance))) (javaCast (jio (GDGameStaticInitializerFactory.new_))) (False)
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (ImageCache.initProgress ((jget (this).imageCache)))
        resourceStringArray &lt;- jpure ((jget ((jget (this).gdResources)).resourceStringArray))
        jset ((jget (this).gdResources)).currentLayoutRequiredTotal ((jlength resourceStringArray))
        jset (this).abeClientInformation (abeClientInformation)
        assignedValue &lt;- (MusicManagerFactory.createMusicManager (jget ((jio (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.getInstance))).soundList))
        jset (this).musicManager (assignedValue)
        Control.Monad.void (CombatGameCanvas.cleanupGame this)
        Control.Monad.void (LayerManagerEventHandler.addListener ((jio (LayerManagerEventHandler.getInstance))) (javaCast (jio (GroupLayerManagerListener.getInstance))))
        backgroundBasicColor &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jio (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 209 209 209)))
        foregroundBasicColor &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jio (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 (255 - (Prelude.fromIntegral (jget (backgroundBasicColor).red) :: Int)) (255 - (Prelude.fromIntegral (jget (backgroundBasicColor).green) :: Int)) (255 - (Prelude.fromIntegral (jget (backgroundBasicColor).blue) :: Int)))))
        Control.Monad.void (AllBinaryGameLayerManager.setBackgroundBasicColor ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) backgroundBasicColor)
        Control.Monad.void (AllBinaryGameLayerManager.setForegroundBasicColor ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) foregroundBasicColor)
        pure ()


getInGameMenuBehavior :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (BaseMenuBehavior.BaseMenuBehavior)
getInGameMenuBehavior object_ = jmethod object_ "getInGameMenuBehavior" (\() -&gt; (getInGameMenuBehavior_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

getInGameMenuBehavior_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (BaseMenuBehavior.BaseMenuBehavior)
getInGameMenuBehavior_super object_ = (getInGameMenuBehavior_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

getInGameMenuBehavior_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (BaseMenuBehavior.BaseMenuBehavior)
getInGameMenuBehavior_impl this = do
        (BaseMenuBehavior.getInstance)


setProcessGameProcessorInit :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
setProcessGameProcessorInit object_ = jmethod object_ "setProcessGameProcessorInit" (\() -&gt; (setProcessGameProcessorInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

setProcessGameProcessorInit_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
setProcessGameProcessorInit_super object_ = (setProcessGameProcessorInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

setProcessGameProcessorInit_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
setProcessGameProcessorInit_impl this = do
        (ProgressCanvas.isInGame ((jio (ProgressCanvasFactory.getInstance)))) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
            Control.Monad.void (CombatGameCanvas.setProcessGameProcessor this (javaCast (jio (GameProcessor.new_1 (javaCast this)))))
            (CombatGameCanvas.getMainStateProcessor this) &gt;&gt;= \javaGuardValue_ -&gt; when ((jtoObject javaGuardValue_) == (jtoObject (jget (this).initGameProcessor))) $ do
                (CombatGameCanvas.getGameState this) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget (JavaFieldOf.jfieldOf @"gameStateFactory" (this)))).pLAYING_GAME_STATE)) $ do
                    Control.Monad.void (CombatGameCanvas.setMainStateProcessor this (jio (CombatGameCanvas.getProcessGameProcessor this)))
        else do
            Control.Monad.void (CombatGameCanvas.setProcessGameProcessor this (javaCast (jget (this).initGameProcessor)))
        pure ()


setPlayingGameState :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
setPlayingGameState object_ = jmethod object_ "setPlayingGameState" (\() -&gt; (setPlayingGameState_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

setPlayingGameState_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
setPlayingGameState_super object_ = (setPlayingGameState_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

setPlayingGameState_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
setPlayingGameState_impl this = do
        Control.Monad.void (CombatGameCanvas.setWait this (jget (this).wAIT))
        Control.Monad.void (CombatGameCanvas.setGameSpecificPaintableP this (jio (Paintable.new_ &gt;&gt;= anonymousGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas0_ this)))
        pure ()


open :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
open object_ = jmethod object_ "open" (\() -&gt; (open_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

open_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
open_super object_ = (open_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

open_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
open_impl this = do
        Control.Monad.void (CombatGameCanvas.open_super this.base)
        Control.Monad.void (SpecialAnimation.open ((jget (this).specialAnimation)))
        pure ()


close :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
close object_ = jmethod object_ "close" (\() -&gt; (close_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

close_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
close_super object_ = (close_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

close_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
close_impl this = do
        Control.Monad.void (CombatGameCanvas.close_super this.base)
        Control.Monad.void (SpecialAnimation.close ((jget (this).specialAnimation)))
        pure ()


initSpecialPaint :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
initSpecialPaint object_ = jmethod object_ "initSpecialPaint" (\() -&gt; (initSpecialPaint_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

initSpecialPaint_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
initSpecialPaint_super object_ = (initSpecialPaint_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

initSpecialPaint_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
initSpecialPaint_impl this = do
        Control.Monad.void (CombatGameCanvas.initSpecialPaint_super this.base)
        jset ((jio (GameNotificationEventHandler.getInstance))).enabled (False)
        Control.Monad.void (CombatGameCanvas.setStartIntermissionPaintable this (jio (NullInitUpdatePaintable.getInstance)))
        pure ()


-- throws Exception
mediaInit :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
mediaInit object_ = jmethod object_ "mediaInit" (\() -&gt; (mediaInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

mediaInit_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
mediaInit_super object_ = (mediaInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

mediaInit_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
mediaInit_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this "mediaInit")
        Control.Monad.void (AllBinaryMediaManager.init (jio (GDGameSoundsFactory.getInstance)))
        pure ()


-- throws Exception
updateTouch :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
updateTouch object_ = jmethod object_ "updateTouch" (\() -&gt; (updateTouch_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

updateTouch_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
updateTouch_super object_ = (updateTouch_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

updateTouch_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
updateTouch_impl this = do
        gameInfo &lt;- (AllBinaryGameLayerManager.getGameInfo ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))
        pure ()
        pure ()


-- throws Exception
initConfigurable :: (JavaObjectClass this_) =&gt; this_ -&gt; AbeClientInformationInterface.AbeClientInformationInterface -&gt; IO (())
initConfigurable object_ a1 = jmethod object_ "initConfigurable" (\() -&gt; (initConfigurable_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

initConfigurable_super :: (JavaObjectClass this_) =&gt; this_ -&gt; AbeClientInformationInterface.AbeClientInformationInterface -&gt; IO (())
initConfigurable_super object_ a1 = (initConfigurable_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

initConfigurable_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; AbeClientInformationInterface.AbeClientInformationInterface -&gt; IO (())
initConfigurable_impl this abeClientInformation = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "initConfigurable" e)
            ) $ do
            progressCanvas &lt;- (ProgressCanvasFactory.getInstance)
            (ChangedGameFeatureListener.isChanged ((jio (ChangedGameFeatureListener.getInstance)))) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
                Control.Monad.void (CombatGameCanvas.initConfigurable_super this.base abeClientInformation)
                Control.Monad.void (AllBinaryVibration.init)
                Control.Monad.void (CombatGameCanvas.initConfigurablePortion_super this.base (jget (this).portion))
                Control.Monad.void (ChangedGameFeatureListener.setChanged ((jio (ChangedGameFeatureListener.getInstance))) False)
                (CombatGameCanvas.isRunning this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                    javaReturn (())
            else do
                Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas 4 "Skipping Configurable")
    pure ()


-- throws Exception
threadInit :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
threadInit object_ = jmethod object_ "threadInit" (\() -&gt; (threadInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

threadInit_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
threadInit_super object_ = (threadInit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

threadInit_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
threadInit_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "_init" e)
            ) $ do
            portion &lt;- jpure (60)
            Control.Monad.void (CombatGameCanvas.initApp_super this.base (jget (this).abeClientInformation))
            (CombatGameCanvas.isRunning this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                javaReturn (())
            (CombatGameCanvas.isInitialized this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                (CombatGameCanvas.isRunning this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                    javaReturn (())
                progressCanvas &lt;- (ProgressCanvasFactory.getInstance)
                Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Main Processors")
                Control.Monad.void (CombatGameCanvas.setWait this (jget (this).wAIT))
                Control.Monad.void (CombatGameCanvas.loadState this)
                list &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
                features &lt;- (Features.getInstance)
                gameFeatureFactory &lt;- (GameFeatureFactory.getInstance)
                (Features.isFeature features (javaCast (jget (gameFeatureFactory).aRTIFICIAL_INTELLEGENCE_PROCESSOR))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                    Control.Monad.void (BasicArrayList.add list (jio (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.new_)))
                (Features.isFeature features (javaCast (jget (gameFeatureFactory).gAME_INPUT_LAYER_PROCESSOR))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                    Control.Monad.void (BasicArrayList.add list (jio (OptimizedGameInputLayerProcessorForCollidableLayer.new_)))
                (Features.isFeature features (javaCast (jget (gameFeatureFactory).tICKABLE_LAYER_PROCESSOR))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                    Control.Monad.void (BasicArrayList.add list (jio (OptimizedTickableLayerProcessor.new_)))
                Control.Monad.void (AllBinaryGameLayerManager.setLayerProcessorList ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) list)
                Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Initializing Game")
            Control.Monad.void (CombatGameCanvas.addPlayerGameInput this (jio (GDGameInputProcessor.getPlayerGameInput ((jget (this).gdGameInputProcessor)))))
            Control.Monad.void (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.buildGame this False)
    pure ()


-- throws Exception
buildGame :: (JavaObjectClass this_) =&gt; this_ -&gt; Bool -&gt; IO (())
buildGame object_ a1 = jmethod object_ "buildGame" (\() -&gt; (buildGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

buildGame_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Bool -&gt; IO (())
buildGame_super object_ a1 = (buildGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

buildGame_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; Bool -&gt; IO (())
buildGame_impl this isProgress = do
    javaCatchReturn $ do
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: SpecialAnimation.SpecialAnimation) (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance_j2 (javaCast this) (jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))
        jset (this).specialAnimation (assignedValue)
        Control.Monad.void (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.setPlayingGameState this)
        Control.Monad.void (CombatGameCanvas.loadResources this (jio (GameInfo.getCurrentLevel ((jio (AllBinaryGameLayerManager.getGameInfo ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this))))))))))
        progressCanvas &lt;- (ProgressCanvasFactory.getInstance)
        portion &lt;- newIORef =&lt;&lt; jpure (30 :: Int)
        when (isProgress &amp;&amp; (jio (CombatGameCanvas.isMainCanvas this))) $ do
            Control.Monad.void (ProgressCanvas.start progressCanvas)
            Control.Monad.void (CommandListener.commandAction ((jio (CombatGameCanvas.getCustomCommandListener this))) (jget ((jio (MyCommandsFactory.getInstance))).sET_DISPLAYABLE) (javaCast progressCanvas))
            jset portion (4)
        Control.Monad.void (PlayerQueue.clear ((jio (PrimaryPlayerQueueFactory.getInstance))))
        Control.Monad.void (PlayerQueue.clear ((jio (SecondaryPlayerQueueFactory.getInstance))))
        (CombatGameCanvas.isRunning this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Building Game Level")
        layerManager &lt;- (CombatGameCanvas.getLayerManager this)
        Control.Monad.void (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.build ((jio (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.new_1 layerManager))))
        Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Set Background")
        (CombatGameCanvas.isRunning this) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Ending Custom Build")
        (GameInfo.getGameType ((jio (AllBinaryGameLayerManager.getGameInfo ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))))) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jio (GameTypeFactory.getInstance))).bOT)) $ do
            pure ()
        Control.Monad.void (CombatGameCanvas.buildGame_super this.base (jget (this).portion))
        Control.Monad.void (IntermissionInterface.setEnabled ((jio (CombatGameCanvas.getStartIntermissionInterface this))) True)
        Control.Monad.void (IntermissionInterface.setEnabled ((jio (CombatGameCanvas.getEndLevelIntermissionInterface this))) False)
        Control.Monad.void (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.setGameState this (jget ((jget (JavaFieldOf.jfieldOf @"gameStateFactory" (this)))).pLAYING_GAME_STATE))
    pure ()


-- throws Exception
setGameState :: (JavaObjectClass this_) =&gt; this_ -&gt; GameState.GameState -&gt; IO (())
setGameState object_ a1 = jmethod object_ "setGameState" (\() -&gt; (setGameState_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

setGameState_super :: (JavaObjectClass this_) =&gt; this_ -&gt; GameState.GameState -&gt; IO (())
setGameState_super object_ a1 = (setGameState_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

setGameState_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; GameState.GameState -&gt; IO (())
setGameState_impl this gameState = do
        Control.Monad.void (CombatGameCanvas.setGameState_super this.base gameState)
        intermissionFactory &lt;- (IntermissionFactory.getInstance)
        (CombatGameCanvas.getGameState this) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == (jget ((jget (JavaFieldOf.jfieldOf @"gameStateFactory" (this)))).pLAYING_GAME_STATE)) then do
            Control.Monad.void (CombatGameCanvas.setMainStateProcessor this (jio (CombatGameCanvas.getProcessGameProcessor this)))
        else if ((((jio (CombatGameCanvas.getGameState this)) == (jget (intermissionFactory).wAIT_LEVEL_INTERMISSION_GAME_STATE)) || ((jio (CombatGameCanvas.getGameState this)) == (jget (intermissionFactory).sHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) || ((jio (CombatGameCanvas.getGameState this)) == (jget (intermissionFactory).sHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE))) then do
            pure ()
        else do
            Control.Monad.void (CombatGameCanvas.setMainStateProcessor this (jio (CombatGameCanvas.getProcessGameProcessor this)))
        pure ()


draw :: (JavaObjectClass this_) =&gt; this_ -&gt; Graphics.Graphics -&gt; IO (())
draw object_ a1 = jmethod object_ "draw" (\() -&gt; (draw_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

draw_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Graphics.Graphics -&gt; IO (())
draw_super object_ a1 = (draw_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

draw_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; Graphics.Graphics -&gt; IO (())
draw_impl this graphics = do
        Control.Monad.void (CombatGameCanvas.clear this graphics)
        Control.Monad.void (BasicColorSetUtil.setBasicColorP ((jget (JavaFieldOf.jfieldOf @"basicSetColorUtil" (this)))) graphics (jio (AllBinaryGameLayerManager.getForegroundBasicColor ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))))
        Control.Monad.void (PaintableInterface.paint ((jget (this).tileLayerPaintable)) graphics)
        Control.Monad.void (AllBinaryGameLayerManager.paint ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) graphics 0 0)
        Control.Monad.void (Paintable.paint ((jget (JavaFieldOf.jfieldOf @"nonBotPaintable" (this)))) graphics)
        Control.Monad.void (Paintable.paint ((jget (JavaFieldOf.jfieldOf @"gameSpecificPaintable" (this)))) graphics)
        Control.Monad.void (Paintable.paint ((jget (JavaFieldOf.jfieldOf @"touchPaintable" (this)))) graphics)
        Control.Monad.void (ScreenCapture.saveFrame ((jget (JavaFieldOf.jfieldOf @"screenCapture" (this)))))
        Control.Monad.void (Paintable.paint ((jio (CombatGameCanvas.getTouchPaintableP this))) graphics)
        pure ()


-- throws Exception
processGame :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processGame object_ = jmethod object_ "processGame" (\() -&gt; (processGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

processGame_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processGame_super object_ = (processGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

processGame_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
processGame_impl this = do
        (TimeDelayHelper.isTimeTNT ((jget (this).playerTimeDelayHelper))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            (Features.isFeature ((jget (this).features)) (javaCast (jget (this).soundGameFeature))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                pure ()
        Control.Monad.void (CombatGameCanvas.processGame_super this.base)
        Control.Monad.void (InitUpdatePaintable.update ((jget (this).gamePerformanceInitUpdatePaintable)))
        pure ()


-- throws Exception
processPlayingGame :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processPlayingGame object_ = jmethod object_ "processPlayingGame" (\() -&gt; (processPlayingGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

processPlayingGame_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processPlayingGame_super object_ = (processPlayingGame_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

processPlayingGame_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
processPlayingGame_impl this = do
        Control.Monad.void (BaseGDNodeStats.reset ((jget (this).gdNodeStatsFactory)))
        Control.Monad.void (MusicManager.process ((jget (this).musicManager)))
        Control.Monad.void (GDGameInputProcessor.process ((jget (this).gdGameInputProcessor)) (javaCast (jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) (javaCast (jget (this).specialAnimation)))
        Control.Monad.void (CombatGameCanvas.processPlayingGame_super this.base)
        Control.Monad.void (SpecialAnimation.process ((jget (this).specialAnimation)))
        Control.Monad.void (BaseGDNodeStats.log ((jget (this).gdNodeStatsFactory)) (jget (this).stringBuilder) this)
        pure ()


nextSong :: (JavaObjectClass this_) =&gt; this_ -&gt; Sound.Sound -&gt; Int -&gt; Int -&gt; IO (())
nextSong object_ a1 a2 a3 = jmethod object_ "nextSong" (\() -&gt; (nextSong_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1 a2 a3

nextSong_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Sound.Sound -&gt; Int -&gt; Int -&gt; IO (())
nextSong_super object_ a1 a2 a3 = (nextSong_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1 a2 a3

nextSong_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; Sound.Sound -&gt; Int -&gt; Int -&gt; IO (())
nextSong_impl this nextSongSound leftVolume rightVolume = do
        Control.Monad.void (MusicManager.nextSong ((jget (this).musicManager)) nextSongSound leftVolume rightVolume)
        pure ()


-- throws Exception
endGameThread :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
endGameThread object_ = jmethod object_ "endGameThread" (\() -&gt; (endGameThread_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

endGameThread_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
endGameThread_super object_ = (endGameThread_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

endGameThread_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
endGameThread_impl this = do
        Control.Monad.void (CombatGameCanvas.endGameThread_super this.base)
        Control.Monad.void (MusicManager.stop ((jget (this).musicManager)))
        pure ()


addCommands :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addCommands object_ = jmethod object_ "addCommands" (\() -&gt; (addCommands_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

addCommands_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addCommands_super object_ = (addCommands_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

addCommands_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
addCommands_impl this = do
        gdGameCommandFactory &lt;- (GDGameCommandFactory.getInstance)
        gameCommandsFactory &lt;- (GameCommandsFactory.getInstance)
        myCommandsFactory &lt;- (MyCommandsFactory.getInstance)
        (DebugFactory.getInstance) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jio (NoDebug.getInstance))) $ do
            Control.Monad.void (CombatGameCanvas.addCommand this (jget (gameCommandsFactory).sTART_TRACE))
        Control.Monad.void (CombatGameCanvas.addCommand this (jget (gameCommandsFactory).rESTART_COMMAND))
        Control.Monad.void (CombatGameCanvas.addCommand this (jget (myCommandsFactory).pAUSE_COMMAND))
        Control.Monad.void (CombatGameCanvas.addCommand this (jget (gameCommandsFactory).qUIT_COMMAND))
        pure ()


-- throws Exception
handleRawKey :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; Bool -&gt; IO (())
handleRawKey object_ a1 a2 a3 = jmethod object_ "handleRawKey" (\() -&gt; (handleRawKey_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1 a2 a3

handleRawKey_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; Bool -&gt; IO (())
handleRawKey_super object_ a1 a2 a3 = (handleRawKey_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1 a2 a3

handleRawKey_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; Int -&gt; Int -&gt; Bool -&gt; IO (())
handleRawKey_impl this keyCode deviceId repeated = do
        pure ()


addKeyInputListener :: (JavaObjectClass this_) =&gt; this_ -&gt; PlayerGameInput.PlayerGameInput -&gt; IO (())
addKeyInputListener object_ a1 = jmethod object_ "addKeyInputListener" (\() -&gt; (addKeyInputListener_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

addKeyInputListener_super :: (JavaObjectClass this_) =&gt; this_ -&gt; PlayerGameInput.PlayerGameInput -&gt; IO (())
addKeyInputListener_super object_ a1 = (addKeyInputListener_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

addKeyInputListener_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; PlayerGameInput.PlayerGameInput -&gt; IO (())
addKeyInputListener_impl this playerGameInput = do
        Control.Monad.void (CombatGameCanvas.addKeyInputListener_super this.base playerGameInput)
        Control.Monad.void (DownKeyEventHandlerBase.addListenerSingleThreaded ((jio (DownKeyEventHandler.getInstanceForPlayer ((jget (this).downKeyEventHandler)) (jio (PlayerGameInput.getPlayerInputId playerGameInput))))) (javaCast playerGameInput))
        Control.Monad.void (UpKeyEventHandlerBase.addListenerSingleThreaded ((jio (UpKeyEventHandler.getInstanceForPlayer ((jget (this).upKeyEventHandler)) (jio (PlayerGameInput.getPlayerInputId playerGameInput))))) (javaCast playerGameInput))
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>        pure ()


removeKeyInputListener :: (JavaObjectClass this_) =&gt; this_ -&gt; PlayerGameInput.PlayerGameInput -&gt; IO (())
removeKeyInputListener object_ a1 = jmethod object_ "removeKeyInputListener" (\() -&gt; (removeKeyInputListener_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

removeKeyInputListener_super :: (JavaObjectClass this_) =&gt; this_ -&gt; PlayerGameInput.PlayerGameInput -&gt; IO (())
removeKeyInputListener_super object_ a1 = (removeKeyInputListener_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

removeKeyInputListener_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; PlayerGameInput.PlayerGameInput -&gt; IO (())
removeKeyInputListener_impl this playerGameInput = do
        Control.Monad.void (CombatGameCanvas.removeKeyInputListener_super this.base playerGameInput)
        Control.Monad.void (DownKeyEventHandler.removeListener ((jget (this).downKeyEventHandler)) (javaCast playerGameInput))
        Control.Monad.void (UpKeyEventHandler.removeListener ((jget (this).upKeyEventHandler)) (javaCast playerGameInput))
        pure ()


setRunning :: (JavaObjectClass this_) =&gt; this_ -&gt; Bool -&gt; IO (())
setRunning object_ a1 = jmethod object_ "setRunning" (\() -&gt; (setRunning_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) () a1

setRunning_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Bool -&gt; IO (())
setRunning_super object_ a1 = (setRunning_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) a1

setRunning_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; Bool -&gt; IO (())
setRunning_impl this running = do
        Control.Monad.void (CombatGameCanvas.setRunning_super this.base running)
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget (JavaFieldOf.jfieldOf @"sET_RUNNING" this)) e)
            ) $ do
            features &lt;- (Features.getInstance)
            when ((((jio (Features.isDefault features (javaCast (jget ((jio (OpenGLFeatureFactory.getInstance))).oPENGL)))) || (jio (J2MEUtil.isHTML)))) &amp;&amp; (Prelude.not running)) $ do
                currentDisplayableFactory &lt;- (CurrentDisplayableFactory.getInstance)
                Control.Monad.void (CurrentDisplayableFactory.clearRunnable currentDisplayableFactory)
                Control.Monad.void (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.end this)
        pure ()


end2 :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
end2 object_ = jmethod object_ "end2" (\() -&gt; (end2_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

end2_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
end2_super object_ = (end2_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

end2_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
end2_impl this = do
        pure ()


end :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
end object_ = jmethod object_ "end" (\() -&gt; (end_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))) ()

end_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
end_super object_ = (end_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))

end_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas -&gt; IO (())
end_impl this = do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) e)
            ) $ do
            Control.Monad.void (CombatGameCanvas.end_super this.base)
            Control.Monad.void (MusicManager.stop ((jget (this).musicManager)))
            Control.Monad.void (CombatGameCanvas.cleanupManager this)
            Control.Monad.void (SpecialAnimation.reset ((jget (this).specialAnimation)))
            Control.Monad.void (GDGameGlobals.reset ((jio (GDGameGlobals.getInstance))))
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND))
        pure ()


-- Java anonymous class new Paintable() {...}
anonymousGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas0_ (this :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas) (anonymous_ :: Paintable.Paintable) = do
    specialAnimation &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: SpecialAnimation.SpecialAnimation) (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance_j0)
    jregisterMethod (jheaderOf anonymous_) "paint" (\() -&gt; anonymousGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas0_paint this specialAnimation anonymous_)
    jregisterMethod (jheaderOf anonymous_) "paintThreed" (\() -&gt; anonymousGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas0_paintThreed this specialAnimation anonymous_)
    pure anonymous_

anonymousGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas0_paint (this :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas) (specialAnimation :: IORef (SpecialAnimation.SpecialAnimation)) (anonymous_ :: Paintable.Paintable) (graphics :: Graphics.Graphics) = ( do
                Control.Monad.void (SpecialAnimation.paintXY ((jget specialAnimation)) graphics 0 0)
                pure ()
 ) :: IO (())

anonymousGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas0_paintThreed (this :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas) (specialAnimation :: IORef (SpecialAnimation.SpecialAnimation)) (anonymous_ :: Paintable.Paintable) (graphics :: Graphics.Graphics) = ( do
                Control.Monad.void (SpecialAnimation.paintThreedXYZ ((jget specialAnimation)) graphics 0 0 0)
                pure ()
 ) :: IO (())

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
