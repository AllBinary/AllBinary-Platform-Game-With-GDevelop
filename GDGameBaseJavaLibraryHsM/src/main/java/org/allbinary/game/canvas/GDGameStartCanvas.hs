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
module GDGameStartCanvas (module GDGameStartCanvas, module DemoCanvas) where

import DemoCanvas hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, initPostPaint, initPostPaint_super, initPostPaint_impl, getNextRandom, getNextRandom_super, getNextRandom_impl, createGameLayerManager, createGameLayerManager_super, createGameLayerManager_impl, createRunnable, createRunnable_super, createRunnable_impl, wAIT)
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
import qualified GD0SpecialAnimation -- same package or java.lang
import qualified GDGameGameCanvas -- same package or java.lang
import qualified AllBinaryGameCanvas -- same package or java.lang
import qualified GameRunnable -- same package or java.lang
import qualified GDGameSoftwareInfo -- org.allbinary.game.canvas.GDGameSoftwareInfo
import qualified GDGameMenuPaintable -- org.allbinary.game.canvas.GDGameMenuPaintable
import qualified CommandListener -- javax.microedition.lcdui.CommandListener
import qualified NullCommandListener -- javax.microedition.lcdui.NullCommandListener
import qualified GDGameStaticInitializerFactory -- org.allbinary.game.init.GDGameStaticInitializerFactory
import qualified GDGameLayerManager -- org.allbinary.game.layer.GDGameLayerManager
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified GameInfo -- org.allbinary.game.GameInfo
import qualified GameMode -- org.allbinary.game.GameMode
import qualified GameTypeFactory -- org.allbinary.game.GameTypeFactory
import qualified PlayerTypesFactory -- org.allbinary.game.PlayerTypesFactory
import qualified GameSpeed -- org.allbinary.game.configuration.GameSpeed
import qualified DemoCanvas -- org.allbinary.game.displayable.canvas.DemoCanvas
import qualified GameCanvasRunnableInterface -- org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified ColorFillPaintableFactory -- org.allbinary.game.paint.ColorFillPaintableFactory
import qualified BasicHighScoresFactory -- org.allbinary.game.score.BasicHighScoresFactory
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified FormPaintable -- org.allbinary.graphics.form.FormPaintable
import qualified NullInitUpdatePaintable -- org.allbinary.graphics.paint.NullInitUpdatePaintable
import qualified NullPaintable -- org.allbinary.graphics.paint.NullPaintable
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

default (Int, Int64, Double)

data GDGameStartCanvas = GDGameStartCanvas
    { header_ :: JavaHeader
    , base :: DemoCanvas.DemoCanvas
    , wAIT :: IORef (Int)
    }

instance JavaNull GDGameStartCanvas where
    javaNull = javaNullRecord "GDGameStartCanvas"

instance JavaEquals GDGameStartCanvas where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameStartCanvas where
    (==) = jrecordEquals

instance JavaObjectClass GDGameStartCanvas where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGameStartCanvas"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (DemoCanvas.DemoCanvas) a => JavaFieldOf.JFieldOf n GDGameStartCanvas a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "wAIT" GDGameStartCanvas a where
    jfieldOf object = object.wAIT

newRecord_ :: IO GDGameStartCanvas
newRecord_ = do
    base <- DemoCanvas.newRecord_
    let header_ = base.header_
    wAIT <- newIORef 0
    let this = GDGameStartCanvas header_ base wAIT
    jregisterLevel header_ this
    jregisterMethod header_ "initPostPaint" (\() -> initPostPaint_impl this)
    jregisterMethod header_ "getNextRandom" (\() -> getNextRandom_impl this)
    jregisterMethod header_ "createGameLayerManager" (\() -> createGameLayerManager_impl this)
    jregisterMethod header_ "createRunnable" (\() -> createRunnable_impl this)
    pure this

initFields_ :: GDGameStartCanvas -> IO ()
initFields_ this = do
    jset this.wAIT ((((((jio (GameSpeed.getDelay ((jio (GameSpeed.getInstance))))) * 3)) `Data.Bits.shiftR` 1)))
    pure ()

new_2 :: AbeClientInformationInterface.AbeClientInformationInterface -> CommandListener.CommandListener -> IO GDGameStartCanvas
new_2 abeClientInformation commandListener = do
    this <- newRecord_
    init_2 this abeClientInformation commandListener
    pure this

init_2 :: GDGameStartCanvas -> AbeClientInformationInterface.AbeClientInformationInterface -> CommandListener.CommandListener -> IO ()
init_2 this abeClientInformation commandListener = do
        DemoCanvas.init_7 this.base (abeClientInformation) (commandListener) (javaCast (jio (BasicHighScoresFactory.new_2 abeClientInformation (jio (GDGameSoftwareInfo.getInstance))))) (jio (NullPaintable.getInstance)) (jio (NullInitUpdatePaintable.getInstance)) (javaCast (jio (GDGameStaticInitializerFactory.new_))) (False)
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (DemoCanvas.setWait this (jget (this).wAIT))
        Control.Monad.void (GD0SpecialAnimation.getInstance_j2 (javaCast this) (jio (AllBinaryGameLayerManager.getNullInstance)))
        pure ()


-- throws Exception
initPostPaint :: (JavaObjectClass this_) => this_ -> IO (())
initPostPaint object_ = jmethod object_ "initPostPaint" (\() -> (initPostPaint_impl (javaCast object_ :: GDGameStartCanvas))) ()

initPostPaint_super :: (JavaObjectClass this_) => this_ -> IO (())
initPostPaint_super object_ = (initPostPaint_impl (javaCast object_ :: GDGameStartCanvas))

initPostPaint_impl :: GDGameStartCanvas -> IO (())
initPostPaint_impl this = do
        Control.Monad.void (DemoCanvas.setBasicGameDemoPaintable this (javaCast (jio (GDGameMenuPaintable.new_1 (javaCast (jio (FormPaintable.new_1 (javaCast (jio (DemoCanvas.getMenuForm this))))))))))
        Control.Monad.void (DemoCanvas.setSpecialAnimationInterface this (javaCast (jio (GD0SpecialAnimation.getInstance_j0))))
        Control.Monad.void (DemoCanvas.setDefaultPaintableInterface this (javaCast (jio (ColorFillPaintableFactory.getInstance_j2 ((jio (ColorFillPaintableFactory.getInstance_j0))) (jget ((jio (BasicColorFactory.getInstance))).rED) False))))
        pure ()


getNextRandom :: (JavaObjectClass this_) => this_ -> IO (Int)
getNextRandom object_ = jmethod object_ "getNextRandom" (\() -> (getNextRandom_impl (javaCast object_ :: GDGameStartCanvas))) ()

getNextRandom_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getNextRandom_super object_ = (getNextRandom_impl (javaCast object_ :: GDGameStartCanvas))

getNextRandom_impl :: GDGameStartCanvas -> IO (Int)
getNextRandom_impl this = do
        Control.Monad.void (PreLogUtil.put "******************Demo Next Random Is Always 1" this "getNextRandom")
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (1) :: Int32) :: Int))


-- throws Exception
createGameLayerManager :: (JavaObjectClass this_) => this_ -> Int -> IO (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
createGameLayerManager object_ a1 = jmethod object_ "createGameLayerManager" (\() -> (createGameLayerManager_impl (javaCast object_ :: GDGameStartCanvas))) () a1

createGameLayerManager_super :: (JavaObjectClass this_) => this_ -> Int -> IO (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
createGameLayerManager_super object_ a1 = (createGameLayerManager_impl (javaCast object_ :: GDGameStartCanvas)) a1

createGameLayerManager_impl :: GDGameStartCanvas -> Int -> IO (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
createGameLayerManager_impl this randomValue = do
        gameInfo <- (GameInfo.new_5 (jget ((jio (GameTypeFactory.getInstance))).bOT) (jget GameMode.sERVER) (jget ((jio (PlayerTypesFactory.getInstance))).pLAYER_TYPE_ONE) (jget GDGameLayerManager.mAX_LEVEL) randomValue)
        basicColorFactory <- (BasicColorFactory.getInstance)
        (fmap (\value_ -> javaCast value_ :: AllBinaryGameLayerManager.AllBinaryGameLayerManager) (GDGameLayerManager.new_3 (jget (basicColorFactory).nULL_COLOR) (jget (basicColorFactory).nULL_COLOR) gameInfo))


-- throws Exception
createRunnable :: (JavaObjectClass this_) => this_ -> Int -> IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createRunnable object_ a1 = jmethod object_ "createRunnable" (\() -> (createRunnable_impl (javaCast object_ :: GDGameStartCanvas))) () a1

createRunnable_super :: (JavaObjectClass this_) => this_ -> Int -> IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createRunnable_super object_ a1 = (createRunnable_impl (javaCast object_ :: GDGameStartCanvas)) a1

createRunnable_impl :: GDGameStartCanvas -> Int -> IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createRunnable_impl this randomValue = do
        (fmap (\value_ -> javaCast value_ :: GameCanvasRunnableInterface.GameCanvasRunnableInterface) (GDGameGameCanvas.new_3 (jget (JavaFieldOf.jfieldOf @"abeClientInformation" (this))) (javaCast NullCommandListener.nULL_COMMAND_LISTENER) (jio (GDGameStartCanvas.createGameLayerManager this (jio (GDGameStartCanvas.getNextRandom this))))))


