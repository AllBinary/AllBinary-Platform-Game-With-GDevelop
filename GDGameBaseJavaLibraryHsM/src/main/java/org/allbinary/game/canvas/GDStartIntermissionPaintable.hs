{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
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
module GDStartIntermissionPaintable (module GDStartIntermissionPaintable, module StartIntermissionPaintable) where

import StartIntermissionPaintable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, jouter)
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
import qualified GDGameGameCanvas -- same package or java.lang
import qualified CommandListener -- javax.microedition.lcdui.CommandListener
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified NullCommandListener -- javax.microedition.lcdui.NullCommandListener
import qualified GDGameStaticInitializerFactory -- org.allbinary.game.init.GDGameStaticInitializerFactory
import qualified GameStateFactory -- org.allbinary.game.state.GameStateFactory
import qualified AccelerometerSensorFactory -- org.allbinary.input.accelerometer.AccelerometerSensorFactory
import qualified AllBinaryOrientationSensor -- org.allbinary.input.gyro.AllBinaryOrientationSensor
import qualified GyroSensorFactory -- org.allbinary.input.gyro.GyroSensorFactory
import qualified GDGameSoundsFactory -- org.allbinary.media.audio.GDGameSoundsFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer -- org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
import qualified GameInfo -- org.allbinary.game.GameInfo
import qualified GameTypeFactory -- org.allbinary.game.GameTypeFactory
import qualified IntermissionFactory -- org.allbinary.game.IntermissionFactory
import qualified OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer -- org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
import qualified CombatGameCanvas -- org.allbinary.game.combat.canvas.CombatGameCanvas
import qualified GameSpeed -- org.allbinary.game.configuration.GameSpeed
import qualified ChangedGameFeatureListener -- org.allbinary.game.configuration.event.ChangedGameFeatureListener
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GameFeature -- org.allbinary.game.configuration.feature.GameFeature
import qualified GameFeatureFactory -- org.allbinary.game.configuration.feature.GameFeatureFactory
import qualified TouchFeatureFactory -- org.allbinary.game.configuration.feature.TouchFeatureFactory
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified GamePerformanceInitUpdatePaintable -- org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
import qualified StartIntermissionPaintable -- org.allbinary.game.displayable.canvas.StartIntermissionPaintable
import qualified OptimizedGameInputLayerProcessorForCollidableLayer -- org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified PlayerGameInputGameLayer -- org.allbinary.game.layer.PlayerGameInputGameLayer
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified BasicHighScoresFactory -- org.allbinary.game.score.BasicHighScoresFactory
import qualified GameState -- org.allbinary.game.state.GameState
import qualified OptimizedTickableLayerProcessor -- org.allbinary.game.tick.OptimizedTickableLayerProcessor
import qualified ProgressCanvas -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
import qualified ProgressCanvasFactory -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MyCommandsFactory -- org.allbinary.graphics.displayable.command.MyCommandsFactory
import qualified BaseTouchInput -- org.allbinary.input.motion.button.BaseTouchInput
import qualified GDGameNeededTouchButtonsBuilder -- org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder
import qualified GDGameTouchButtonsBuilder -- org.allbinary.input.motion.button.GDGameTouchButtonsBuilder
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified AllBinaryVibration -- org.allbinary.media.AllBinaryVibration
import qualified AllBinaryMediaManager -- org.allbinary.media.audio.AllBinaryMediaManager
import qualified PlayerQueue -- org.allbinary.media.audio.PlayerQueue
import qualified PrimaryPlayerQueueFactory -- org.allbinary.media.audio.PrimaryPlayerQueueFactory
import qualified SecondaryPlayerQueueFactory -- org.allbinary.media.audio.SecondaryPlayerQueueFactory
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper

default (Int, Int64, Double)

data GDStartIntermissionPaintable = GDStartIntermissionPaintable
    { header_ :: JavaHeader
    , base :: StartIntermissionPaintable.StartIntermissionPaintable
    , jouter :: IORef (GDGameGameCanvas.GDGameGameCanvas)
    }

instance JavaNull GDStartIntermissionPaintable where
    javaNull = javaNullRecord "GDStartIntermissionPaintable"

instance JavaEquals GDStartIntermissionPaintable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDStartIntermissionPaintable where
    (==) = jrecordEquals

instance JavaObjectClass GDStartIntermissionPaintable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDStartIntermissionPaintable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (StartIntermissionPaintable.StartIntermissionPaintable) a => JavaFieldOf.JFieldOf n GDStartIntermissionPaintable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDGameGameCanvas.GDGameGameCanvas)) => JavaFieldOf.JFieldOf "jouter" GDStartIntermissionPaintable a where
    jfieldOf object = object.jouter

newRecord_ :: IO GDStartIntermissionPaintable
newRecord_ = do
    base <- StartIntermissionPaintable.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    let this = GDStartIntermissionPaintable header_ base jouter
    jregisterLevel header_ this
    pure this

initFields_ :: GDStartIntermissionPaintable -> IO ()
initFields_ this = do
    pure ()

new_2 :: GDGameGameCanvas.GDGameGameCanvas -> AllBinaryGameCanvas.AllBinaryGameCanvas -> IO GDStartIntermissionPaintable
new_2 jouter combatGameCanvas = do
    this <- newRecord_
    init_2 this jouter combatGameCanvas
    pure this

init_2 :: GDStartIntermissionPaintable -> GDGameGameCanvas.GDGameGameCanvas -> AllBinaryGameCanvas.AllBinaryGameCanvas -> IO ()
init_2 this jouter combatGameCanvas = do
        StartIntermissionPaintable.init_4 this.base (combatGameCanvas) (jarrayFromList [(jget ((jio (StringUtil.getInstance))).eMPTY_STRING)]) (jget ((jio (BasicColorFactory.getInstance))).rED) (jio (Font.getDefaultFont))
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        jset (JavaFieldOf.jfieldOf @"lineYOffsetArray" (this)) ((jarrayFromList [0] :: JavaArray Int))
        pure ()


