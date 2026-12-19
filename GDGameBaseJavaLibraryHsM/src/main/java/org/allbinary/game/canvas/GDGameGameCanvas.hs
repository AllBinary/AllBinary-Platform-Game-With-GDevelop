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
module GDGameGameCanvas (module GDGameGameCanvas, module AllBinaryGameCanvas) where

import AllBinaryGameCanvas hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, initSpecialPaint, initSpecialPaint_super, initSpecialPaint_impl, mediaInit, mediaInit_super, mediaInit_impl, updateTouch, updateTouch_super, updateTouch_impl, initConfigurable, initConfigurable_super, initConfigurable_impl, threadInit, threadInit_super, threadInit_impl, buildGameInit, buildGameInit_super, buildGameInit_impl, setGameState, setGameState_super, setGameState_impl, draw, draw_super, draw_impl, processGame, processGame_super, processGame_impl, wAIT, portion, abeClientInformation, gamePerformanceInitUpdatePaintable, gyroOrientationSensor, accelerometerOrientationSensor, playerTimeDelayHelper, primaryPlayerQueue, secondaryPlayerQueue, features, soundGameFeature)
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
import qualified GDGameSoftwareInfo -- same package or java.lang
import qualified GDStartIntermissionPaintable -- same package or java.lang
import qualified BasicColorSetUtil -- same package or java.lang
import qualified Paintable -- same package or java.lang
import qualified ScreenCapture -- same package or java.lang
import qualified LogUtil -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified IntermissionInterface -- same package or java.lang
import qualified RunnableCanvas -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified AllBinarySensor -- same package or java.lang
import qualified HighScoresBase -- same package or java.lang
import qualified BaseChangedGameFeatureListener -- same package or java.lang
import qualified LayerProcessor -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified GameRunnable -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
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

data GDGameGameCanvas = GDGameGameCanvas
    { header_ :: JavaHeader
    , base :: AllBinaryGameCanvas.AllBinaryGameCanvas
    , wAIT :: IORef (Int)
    , portion :: IORef (Int)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    , gamePerformanceInitUpdatePaintable :: IORef (GamePerformanceInitUpdatePaintable.GamePerformanceInitUpdatePaintable)
    , gyroOrientationSensor :: IORef (AllBinaryOrientationSensor.AllBinaryOrientationSensor)
    , accelerometerOrientationSensor :: IORef (AllBinaryOrientationSensor.AllBinaryOrientationSensor)
    , playerTimeDelayHelper :: IORef (TimeDelayHelper.TimeDelayHelper)
    , primaryPlayerQueue :: IORef (PlayerQueue.PlayerQueue)
    , secondaryPlayerQueue :: IORef (PlayerQueue.PlayerQueue)
    , features :: IORef (Features.Features)
    , soundGameFeature :: IORef (GameFeature.GameFeature)
    }

instance JavaNull GDGameGameCanvas where
    javaNull = javaNullRecord "GDGameGameCanvas"

instance JavaEquals GDGameGameCanvas where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameGameCanvas where
    (==) = jrecordEquals

instance JavaObjectClass GDGameGameCanvas where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGameGameCanvas"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AllBinaryGameCanvas.AllBinaryGameCanvas) a => JavaFieldOf.JFieldOf n GDGameGameCanvas a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "wAIT" GDGameGameCanvas a where
    jfieldOf object = object.wAIT

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "portion" GDGameGameCanvas a where
    jfieldOf object = object.portion

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) => JavaFieldOf.JFieldOf "abeClientInformation" GDGameGameCanvas a where
    jfieldOf object = object.abeClientInformation

instance (a ~ (GamePerformanceInitUpdatePaintable.GamePerformanceInitUpdatePaintable)) => JavaFieldOf.JFieldOf "gamePerformanceInitUpdatePaintable" GDGameGameCanvas a where
    jfieldOf object = object.gamePerformanceInitUpdatePaintable

instance (a ~ (AllBinaryOrientationSensor.AllBinaryOrientationSensor)) => JavaFieldOf.JFieldOf "gyroOrientationSensor" GDGameGameCanvas a where
    jfieldOf object = object.gyroOrientationSensor

instance (a ~ (AllBinaryOrientationSensor.AllBinaryOrientationSensor)) => JavaFieldOf.JFieldOf "accelerometerOrientationSensor" GDGameGameCanvas a where
    jfieldOf object = object.accelerometerOrientationSensor

instance (a ~ (TimeDelayHelper.TimeDelayHelper)) => JavaFieldOf.JFieldOf "playerTimeDelayHelper" GDGameGameCanvas a where
    jfieldOf object = object.playerTimeDelayHelper

instance (a ~ (PlayerQueue.PlayerQueue)) => JavaFieldOf.JFieldOf "primaryPlayerQueue" GDGameGameCanvas a where
    jfieldOf object = object.primaryPlayerQueue

instance (a ~ (PlayerQueue.PlayerQueue)) => JavaFieldOf.JFieldOf "secondaryPlayerQueue" GDGameGameCanvas a where
    jfieldOf object = object.secondaryPlayerQueue

instance (a ~ (Features.Features)) => JavaFieldOf.JFieldOf "features" GDGameGameCanvas a where
    jfieldOf object = object.features

instance (a ~ (GameFeature.GameFeature)) => JavaFieldOf.JFieldOf "soundGameFeature" GDGameGameCanvas a where
    jfieldOf object = object.soundGameFeature

newRecord_ :: IO GDGameGameCanvas
newRecord_ = do
    base <- AllBinaryGameCanvas.newRecord_
    let header_ = base.header_
    wAIT <- newIORef 0
    portion <- newIORef 0
    abeClientInformation <- newIORef javaNull
    gamePerformanceInitUpdatePaintable <- newIORef javaNull
    gyroOrientationSensor <- newIORef javaNull
    accelerometerOrientationSensor <- newIORef javaNull
    playerTimeDelayHelper <- newIORef javaNull
    primaryPlayerQueue <- newIORef javaNull
    secondaryPlayerQueue <- newIORef javaNull
    features <- newIORef javaNull
    soundGameFeature <- newIORef javaNull
    let this = GDGameGameCanvas header_ base wAIT portion abeClientInformation gamePerformanceInitUpdatePaintable gyroOrientationSensor accelerometerOrientationSensor playerTimeDelayHelper primaryPlayerQueue secondaryPlayerQueue features soundGameFeature
    jregisterLevel header_ this
    jregisterMethod header_ "initSpecialPaint" (\() -> initSpecialPaint_impl this)
    jregisterMethod header_ "mediaInit" (\() -> mediaInit_impl this)
    jregisterMethod header_ "updateTouch" (\() -> updateTouch_impl this)
    jregisterMethod header_ "initConfigurable" (\() -> initConfigurable_impl this)
    jregisterMethod header_ "threadInit" (\() -> threadInit_impl this)
    jregisterMethod header_ "buildGameInit" (\() -> buildGameInit_impl this)
    jregisterMethod header_ "setGameState" (\() -> setGameState_impl this)
    jregisterMethod header_ "draw" (\() -> draw_impl this)
    jregisterMethod header_ "processGame" (\() -> processGame_impl this)
    pure this

initFields_ :: GDGameGameCanvas -> IO ()
initFields_ this = do
    jset this.wAIT =<< (GameSpeed.getDelay ((jio (GameSpeed.getInstance))))
    jset this.portion (4)
    jset this.gamePerformanceInitUpdatePaintable =<< (GamePerformanceInitUpdatePaintable.new_)
    jset this.gyroOrientationSensor =<< (GyroSensorFactory.getInstance)
    jset this.accelerometerOrientationSensor =<< (AccelerometerSensorFactory.getInstance)
    jset this.playerTimeDelayHelper =<< (TimeDelayHelper.new_1 2000)
    jset this.primaryPlayerQueue =<< (PrimaryPlayerQueueFactory.getInstance)
    jset this.secondaryPlayerQueue =<< (SecondaryPlayerQueueFactory.getInstance)
    jset this.features =<< (Features.getInstance)
    jset this.soundGameFeature ((jget ((jio (GameFeatureFactory.getInstance))).sOUND))
    pure ()

new_3 :: AbeClientInformationInterface.AbeClientInformationInterface -> CommandListener.CommandListener -> AllBinaryGameLayerManager.AllBinaryGameLayerManager -> IO GDGameGameCanvas
new_3 abeClientInformation commandListener allBinaryGameLayerManager = do
    this <- newRecord_
    init_3 this abeClientInformation commandListener allBinaryGameLayerManager
    pure this

init_3 :: GDGameGameCanvas -> AbeClientInformationInterface.AbeClientInformationInterface -> CommandListener.CommandListener -> AllBinaryGameLayerManager.AllBinaryGameLayerManager -> IO ()
init_3 this abeClientInformation commandListener allBinaryGameLayerManager = do
        AllBinaryGameCanvas.init_5 this.base (commandListener) (allBinaryGameLayerManager) (javaCast (jio (BasicHighScoresFactory.new_2 abeClientInformation (jio (GDGameSoftwareInfo.getInstance))))) (javaCast (jio (GDGameStaticInitializerFactory.new_))) (False)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).abeClientInformation (abeClientInformation)
        pure ()


initSpecialPaint :: (JavaObjectClass this_) => this_ -> IO (())
initSpecialPaint object_ = jmethod object_ "initSpecialPaint" (\() -> (initSpecialPaint_impl (javaCast object_ :: GDGameGameCanvas))) ()

initSpecialPaint_super :: (JavaObjectClass this_) => this_ -> IO (())
initSpecialPaint_super object_ = (initSpecialPaint_impl (javaCast object_ :: GDGameGameCanvas))

initSpecialPaint_impl :: GDGameGameCanvas -> IO (())
initSpecialPaint_impl this = do
        Control.Monad.void (AllBinaryGameCanvas.initSpecialPaint_super this.base)
        Control.Monad.void (AllBinaryGameCanvas.setStartIntermissionPaintable this (javaCast (jio (GDStartIntermissionPaintable.new_2 this (javaCast this)))))
        pure ()


-- throws Exception
mediaInit :: (JavaObjectClass this_) => this_ -> IO (())
mediaInit object_ = jmethod object_ "mediaInit" (\() -> (mediaInit_impl (javaCast object_ :: GDGameGameCanvas))) ()

mediaInit_super :: (JavaObjectClass this_) => this_ -> IO (())
mediaInit_super object_ = (mediaInit_impl (javaCast object_ :: GDGameGameCanvas))

mediaInit_impl :: GDGameGameCanvas -> IO (())
mediaInit_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this "mediaInit")
        Control.Monad.void (AllBinaryMediaManager.init (jio (GDGameSoundsFactory.getInstance)))
        pure ()


-- throws Exception
updateTouch :: (JavaObjectClass this_) => this_ -> IO (())
updateTouch object_ = jmethod object_ "updateTouch" (\() -> (updateTouch_impl (javaCast object_ :: GDGameGameCanvas))) ()

updateTouch_super :: (JavaObjectClass this_) => this_ -> IO (())
updateTouch_super object_ = (updateTouch_impl (javaCast object_ :: GDGameGameCanvas))

updateTouch_impl :: GDGameGameCanvas -> IO (())
updateTouch_impl this = do
        gameInfo <- (AllBinaryGameLayerManager.getGameInfo ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))
        (GameInfo.getGameType gameInfo) >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget ((jio (GameTypeFactory.getInstance))).bOT)) $ do
            nextTouchInputFactory <- newIORef =<< (GDGameTouchButtonsBuilder.getInstance (jio (AllBinaryGameCanvas.getSensorGameUpdateProcessor this)))
            (Features.isFeature ((jio (Features.getInstance))) (javaCast (jget ((jio (TouchFeatureFactory.getInstance))).aUTO_HIDE_SHOW_SCREEN_BUTTONS))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                when (((jio (GameInfo.getCurrentLevel gameInfo)) - (jio (AllBinaryGameCanvas.getStartLevel this))) >= 1) $ do
                    assignedValue <- (GDGameNeededTouchButtonsBuilder.getInstance (jio (AllBinaryGameCanvas.getSensorGameUpdateProcessor this)))
                    jset nextTouchInputFactory (assignedValue)
            Control.Monad.void (AllBinaryGameCanvas.updateCurrentTouchInputFactory this (jget nextTouchInputFactory))
        pure ()


-- throws Exception
initConfigurable :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
initConfigurable object_ a1 = jmethod object_ "initConfigurable" (\() -> (initConfigurable_impl (javaCast object_ :: GDGameGameCanvas))) () a1

initConfigurable_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
initConfigurable_super object_ a1 = (initConfigurable_impl (javaCast object_ :: GDGameGameCanvas)) a1

initConfigurable_impl :: GDGameGameCanvas -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
initConfigurable_impl this abeClientInformation = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "initConfigurable" e)
            ) $ do
            progressCanvas <- (ProgressCanvasFactory.getInstance)
            (ChangedGameFeatureListener.isChanged ((jio (ChangedGameFeatureListener.getInstance)))) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (AllBinaryGameCanvas.initConfigurable_super this.base abeClientInformation)
                Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Group Manager")
                Control.Monad.void (GroupLayerManagerListener.init ((jio (GroupLayerManagerListener.getInstance))) 3)
                Control.Monad.void (AllBinaryVibration.init)
                Control.Monad.void (ChangedGameFeatureListener.setChanged ((jio (ChangedGameFeatureListener.getInstance))) False)
                (AllBinaryGameCanvas.isRunning this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    javaReturn (())
            else do
                Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas 4 "Skipping Configurable")
    pure ()


-- throws Exception
threadInit :: (JavaObjectClass this_) => this_ -> IO (())
threadInit object_ = jmethod object_ "threadInit" (\() -> (threadInit_impl (javaCast object_ :: GDGameGameCanvas))) ()

threadInit_super :: (JavaObjectClass this_) => this_ -> IO (())
threadInit_super object_ = (threadInit_impl (javaCast object_ :: GDGameGameCanvas))

threadInit_impl :: GDGameGameCanvas -> IO (())
threadInit_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "_init" e)
            ) $ do
            portion <- jpure (60)
            Control.Monad.void (AllBinaryGameCanvas.initApp_super this.base (jget (this).abeClientInformation))
            (AllBinaryGameCanvas.isRunning this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                javaReturn (())
            (AllBinaryGameCanvas.isInitialized this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                (AllBinaryGameCanvas.isRunning this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    javaReturn (())
                progressCanvas <- (ProgressCanvasFactory.getInstance)
                Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Main Processors")
                Control.Monad.void (AllBinaryGameCanvas.setWait this (jget (this).wAIT))
                Control.Monad.void (AllBinaryGameCanvas.loadState this)
                list <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
                features <- (Features.getInstance)
                gameFeatureFactory <- (GameFeatureFactory.getInstance)
                (Features.isFeature features (javaCast (jget (gameFeatureFactory).aRTIFICIAL_INTELLEGENCE_PROCESSOR))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (BasicArrayList.add list (jio (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.new_)))
                (Features.isFeature features (javaCast (jget (gameFeatureFactory).gAME_INPUT_LAYER_PROCESSOR))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (BasicArrayList.add list (jio (OptimizedGameInputLayerProcessorForCollidableLayer.new_)))
                (Features.isFeature features (javaCast (jget (gameFeatureFactory).cOLLIDABLE_INTERFACE_LAYER_PROCESSOR))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (BasicArrayList.add list (jio (OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.new_)))
                (Features.isFeature features (javaCast (jget (gameFeatureFactory).tICKABLE_LAYER_PROCESSOR))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (BasicArrayList.add list (jio (OptimizedTickableLayerProcessor.new_)))
                Control.Monad.void (AllBinaryGameLayerManager.setLayerProcessorList ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) list)
                Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Initializing Game")
            Control.Monad.void (GDGameGameCanvas.buildGameInit this False)
    pure ()


-- throws Exception
buildGameInit :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
buildGameInit object_ a1 = jmethod object_ "buildGameInit" (\() -> (buildGameInit_impl (javaCast object_ :: GDGameGameCanvas))) () a1

buildGameInit_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
buildGameInit_super object_ a1 = (buildGameInit_impl (javaCast object_ :: GDGameGameCanvas)) a1

buildGameInit_impl :: GDGameGameCanvas -> Bool -> IO (())
buildGameInit_impl this isProgress = do
    javaCatchReturn $ do
        Control.Monad.void (AllBinaryGameCanvas.loadResources this (jio (GameInfo.getCurrentLevel ((jio (AllBinaryGameLayerManager.getGameInfo ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this))))))))))
        progressCanvas <- (ProgressCanvasFactory.getInstance)
        portion <- newIORef =<< jpure (30 :: Int)
        when (isProgress && (jio (AllBinaryGameCanvas.isMainCanvas this))) $ do
            Control.Monad.void (ProgressCanvas.start progressCanvas)
            Control.Monad.void (CommandListener.commandAction ((jio (AllBinaryGameCanvas.getCustomCommandListener this))) (jget ((jio (MyCommandsFactory.getInstance))).sET_DISPLAYABLE) (javaCast progressCanvas))
            jset portion (4)
        Control.Monad.void (PlayerQueue.clear ((jio (PrimaryPlayerQueueFactory.getInstance))))
        Control.Monad.void (PlayerQueue.clear ((jio (SecondaryPlayerQueueFactory.getInstance))))
        Control.Monad.void (AllBinaryGameLayerManager.cleanup ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))
        (AllBinaryGameCanvas.isRunning this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Building Game Level")
        Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Set Background")
        (AllBinaryGameCanvas.isRunning this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        Control.Monad.void (AllBinaryGameLayerManager.append ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) (javaCast (jio (PlayerGameInputGameLayer.new_1 0))))
        Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas (jget (this).portion) "Ending Custom Build")
        (GameInfo.getGameType ((jio (AllBinaryGameLayerManager.getGameInfo ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))))) >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget ((jio (GameTypeFactory.getInstance))).bOT)) $ do
            pure ()
        Control.Monad.void (AllBinaryGameCanvas.buildGame_super this.base (jget (this).portion))
        Control.Monad.void (IntermissionInterface.setEnabled ((jio (AllBinaryGameCanvas.getStartIntermissionInterface this))) True)
        Control.Monad.void (IntermissionInterface.setEnabled ((jio (AllBinaryGameCanvas.getEndLevelIntermissionInterface this))) False)
        Control.Monad.void (GDGameGameCanvas.setGameState this (jget ((jget (JavaFieldOf.jfieldOf @"gameStateFactory" (this)))).pLAYING_GAME_STATE))
    pure ()


-- throws Exception
setGameState :: (JavaObjectClass this_) => this_ -> GameState.GameState -> IO (())
setGameState object_ a1 = jmethod object_ "setGameState" (\() -> (setGameState_impl (javaCast object_ :: GDGameGameCanvas))) () a1

setGameState_super :: (JavaObjectClass this_) => this_ -> GameState.GameState -> IO (())
setGameState_super object_ a1 = (setGameState_impl (javaCast object_ :: GDGameGameCanvas)) a1

setGameState_impl :: GDGameGameCanvas -> GameState.GameState -> IO (())
setGameState_impl this gameState = do
        Control.Monad.void (AllBinaryGameCanvas.setGameState_super this.base gameState)
        intermissionFactory <- (IntermissionFactory.getInstance)
        (AllBinaryGameCanvas.getGameState this) >>= \javaGuardValue_ -> if (javaGuardValue_ == (jget ((jget (JavaFieldOf.jfieldOf @"gameStateFactory" (this)))).pLAYING_GAME_STATE)) then do
            Control.Monad.void (AllBinaryGameCanvas.setMainStateProcessor this (jio (AllBinaryGameCanvas.getProcessGameProcessor this)))
        else if ((((jio (AllBinaryGameCanvas.getGameState this)) == (jget (intermissionFactory).wAIT_LEVEL_INTERMISSION_GAME_STATE)) || ((jio (AllBinaryGameCanvas.getGameState this)) == (jget (intermissionFactory).sHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) || ((jio (AllBinaryGameCanvas.getGameState this)) == (jget (intermissionFactory).sHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE))) then do
            pure ()
        else do
            Control.Monad.void (AllBinaryGameCanvas.setMainStateProcessor this (jio (AllBinaryGameCanvas.getProcessGameProcessor this)))
        pure ()


draw :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
draw object_ a1 = jmethod object_ "draw" (\() -> (draw_impl (javaCast object_ :: GDGameGameCanvas))) () a1

draw_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
draw_super object_ a1 = (draw_impl (javaCast object_ :: GDGameGameCanvas)) a1

draw_impl :: GDGameGameCanvas -> Graphics.Graphics -> IO (())
draw_impl this graphics = do
        Control.Monad.void (AllBinaryGameCanvas.clear this graphics)
        Control.Monad.void (BasicColorSetUtil.setBasicColorP ((jget (JavaFieldOf.jfieldOf @"basicSetColorUtil" (this)))) graphics (jio (AllBinaryGameLayerManager.getForegroundBasicColor ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))))))
        Control.Monad.void (AllBinaryGameLayerManager.paint ((jget (JavaFieldOf.jfieldOf @"gameLayerManager" (this)))) graphics 0 0)
        Control.Monad.void (Paintable.paint ((jget (JavaFieldOf.jfieldOf @"nonBotPaintable" (this)))) graphics)
        Control.Monad.void (Paintable.paint ((jget (JavaFieldOf.jfieldOf @"gameSpecificPaintable" (this)))) graphics)
        Control.Monad.void (GamePerformanceInitUpdatePaintable.paint ((jget (this).gamePerformanceInitUpdatePaintable)) graphics)
        Control.Monad.void (Paintable.paint ((jget (JavaFieldOf.jfieldOf @"touchPaintable" (this)))) graphics)
        Control.Monad.void (ScreenCapture.saveFrame ((jget (JavaFieldOf.jfieldOf @"screenCapture" (this)))))
        halfHeight <- (GameTickDisplayInfoSingleton.getLastHalfHeight ((jio (GameTickDisplayInfoSingleton.getInstance))))
        Control.Monad.void (Graphics.drawString graphics (jio (AllBinaryOrientationSensor.toString ((jget (this).gyroOrientationSensor)))) 0 ((halfHeight + 30) + 60) 0)
        Control.Monad.void (Graphics.drawString graphics (jio (AllBinaryOrientationSensor.toString ((jget (this).accelerometerOrientationSensor)))) 0 ((halfHeight + 30) + 75) 0)
        Control.Monad.void (Paintable.paint ((jio (AllBinaryGameCanvas.getTouchPaintableP this))) graphics)
        pure ()


-- throws Exception
processGame :: (JavaObjectClass this_) => this_ -> IO (())
processGame object_ = jmethod object_ "processGame" (\() -> (processGame_impl (javaCast object_ :: GDGameGameCanvas))) ()

processGame_super :: (JavaObjectClass this_) => this_ -> IO (())
processGame_super object_ = (processGame_impl (javaCast object_ :: GDGameGameCanvas))

processGame_impl :: GDGameGameCanvas -> IO (())
processGame_impl this = do
        (TimeDelayHelper.isTimeTNT ((jget (this).playerTimeDelayHelper))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            (Features.isFeature ((jget (this).features)) (javaCast (jget (this).soundGameFeature))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                pure ()
        Control.Monad.void (AllBinaryGameCanvas.processGame_super this.base)
        Control.Monad.void (GamePerformanceInitUpdatePaintable.update ((jget (this).gamePerformanceInitUpdatePaintable)))
        pure ()

-- Java nested class GDStartIntermissionPaintable: move it to its own module GDStartIntermissionPaintable

