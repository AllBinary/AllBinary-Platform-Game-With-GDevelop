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
-- package org.allbinary.game
module StartRunnable where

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
import qualified AllBinaryMidlet -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified InputMapping -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
import qualified DemoGameMidlet -- org.allbinary.game.midlet.DemoGameMidlet
import qualified DemoGameMidletEvent -- org.allbinary.game.midlet.DemoGameMidletEvent
import qualified DemoGameMidletEventHandler -- org.allbinary.game.midlet.DemoGameMidletEventHandler
import qualified DemoGameMidletStateFactory -- org.allbinary.game.midlet.DemoGameMidletStateFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ProgressCanvasFactory -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import qualified MyCommandsFactory -- org.allbinary.graphics.displayable.command.MyCommandsFactory
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified Runnable

default (Int, Int64, Double)

-- implements Runnable
data StartRunnable = StartRunnable
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , demoGameMidlet :: IORef (DemoGameMidlet.DemoGameMidlet)
    , startDemoGameMidletEvent :: IORef (DemoGameMidletEvent.DemoGameMidletEvent)
    }

instance JavaNull StartRunnable where
    javaNull = javaNullRecord "StartRunnable"

instance JavaEquals StartRunnable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq StartRunnable where
    (==) = jrecordEquals

instance JavaObjectClass StartRunnable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.StartRunnable"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" StartRunnable a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" StartRunnable a where
    jfieldOf object = object.commonStrings

instance (a ~ (DemoGameMidlet.DemoGameMidlet)) => JavaFieldOf.JFieldOf "demoGameMidlet" StartRunnable a where
    jfieldOf object = object.demoGameMidlet

instance (a ~ (DemoGameMidletEvent.DemoGameMidletEvent)) => JavaFieldOf.JFieldOf "startDemoGameMidletEvent" StartRunnable a where
    jfieldOf object = object.startDemoGameMidletEvent

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO StartRunnable
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    demoGameMidlet <- newIORef javaNull
    startDemoGameMidletEvent <- newIORef javaNull
    let this = StartRunnable header_ logUtil commonStrings demoGameMidlet startDemoGameMidletEvent
    jregisterLevel header_ this
    Runnable.registerInterface_ header_
    jregisterMethod header_ "run" (\() -> run_impl this)
    pure this

initFields_ :: StartRunnable -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_1 :: DemoGameMidlet.DemoGameMidlet -> IO StartRunnable
new_1 demoGameMidlet = do
    this <- newRecord_
    init_1 this demoGameMidlet
    pure this

init_1 :: StartRunnable -> DemoGameMidlet.DemoGameMidlet -> IO ()
init_1 this demoGameMidlet = do
        initFields_ this
        jset (this).demoGameMidlet (demoGameMidlet)
        assignedValue <- (DemoGameMidletEvent.new_2 (jget (this).demoGameMidlet) (jget ((jio (DemoGameMidletStateFactory.getInstance))).sTART_DEMO))
        jset (this).startDemoGameMidletEvent (assignedValue)
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: StartRunnable))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: StartRunnable))

run_impl :: StartRunnable -> IO (())
run_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).rUN) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget ((jio (CommonLabels.getInstance))).sTART_LABEL) ++ "GameCanvasRunnableInterface") this (jget ((jget (this).commonStrings)).rUN))
            Control.Monad.void (DemoGameMidlet.commandAction ((jget (this).demoGameMidlet)) (jget ((jio (MyCommandsFactory.getInstance))).sET_DISPLAYABLE) (javaCast (jio (ProgressCanvasFactory.getInstance))))
            Control.Monad.void (DemoGameMidlet.setGameCanvasRunnableInterface ((jget (this).demoGameMidlet)) (jio (DemoGameMidlet.createDemoGameCanvasRunnableInterface ((jget (this).demoGameMidlet)))))
            Control.Monad.void (DemoGameMidlet.demoSetup ((jget (this).demoGameMidlet)))
            Control.Monad.void (DemoGameMidletEventHandler.fireEvent ((jio (DemoGameMidletEventHandler.getInstance))) (javaCast (jget (this).startDemoGameMidletEvent)))
            Control.Monad.void (DemoGameMidlet.startGameCanvasRunnableInterface ((jget (this).demoGameMidlet)))
            Control.Monad.void (DemoGameMidlet.postDemoSetup ((jget (this).demoGameMidlet)))
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eND_RUNNABLE) this (jget ((jget (this).commonStrings)).rUN))
        pure ()


