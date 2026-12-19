{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package org.allbinary.game.input
module GDRGameInputProcessor (module GDRGameInputProcessor, module GameInputProcessor) where

import GameInputProcessor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, processReleasedEvent, processReleasedEvent_super, processReleasedEvent_impl, releasedGameInputProcessor)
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
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified GameInputProcessor

default (Int, Int64, Double)

data GDRGameInputProcessor = GDRGameInputProcessor
    { header_ :: JavaHeader
    , base :: GameInputProcessor.GameInputProcessor
    , releasedGameInputProcessor :: IORef (GameInputProcessor.GameInputProcessor)
    }

instance JavaNull GDRGameInputProcessor where
    javaNull = javaNullRecord "GDRGameInputProcessor"

instance JavaEquals GDRGameInputProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDRGameInputProcessor where
    (==) = jrecordEquals

instance JavaObjectClass GDRGameInputProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.GDRGameInputProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GameInputProcessor.GameInputProcessor) a => JavaFieldOf.JFieldOf n GDRGameInputProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GameInputProcessor.GameInputProcessor)) => JavaFieldOf.JFieldOf "releasedGameInputProcessor" GDRGameInputProcessor a where
    jfieldOf object = object.releasedGameInputProcessor

newRecord_ :: IO GDRGameInputProcessor
newRecord_ = do
    base <- GameInputProcessor.newRecord_
    let header_ = base.header_
    releasedGameInputProcessor <- newIORef javaNull
    let this = GDRGameInputProcessor header_ base releasedGameInputProcessor
    jregisterLevel header_ this
    jregisterMethod header_ "processReleasedEvent" (\() -> processReleasedEvent_impl this)
    pure this

initFields_ :: GDRGameInputProcessor -> IO ()
initFields_ this = do
    jset this.releasedGameInputProcessor =<< (GameInputProcessor.getInstance)
    pure ()

new_ :: IO GDRGameInputProcessor
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDRGameInputProcessor -> IO ()
init_ this = do
    GameInputProcessor.init_ this.base
    initFields_ this


-- throws Exception
processReleasedEvent :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
processReleasedEvent object_ a1 a2 = jmethod object_ "processReleasedEvent" (\() -> (processReleasedEvent_impl (javaCast object_ :: GDRGameInputProcessor))) () a1 a2

processReleasedEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
processReleasedEvent_super object_ a1 a2 = (processReleasedEvent_impl (javaCast object_ :: GDRGameInputProcessor)) a1 a2

processReleasedEvent_impl :: GDRGameInputProcessor -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
processReleasedEvent_impl this allbinaryLayerManager gameKeyEvent = do
        pure ()


