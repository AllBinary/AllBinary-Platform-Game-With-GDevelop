{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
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
-- package org.allbinary.game.canvas
module PhysicalKey where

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
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GameInputProcessor -- same package or java.lang
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified ConcurrentLinkedQueue -- java.util.concurrent.ConcurrentLinkedQueue
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified Animation -- org.allbinary.animation.Animation
import qualified GDRGameInputProcessor -- org.allbinary.game.input.GDRGameInputProcessor
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameInputStrings -- org.allbinary.game.input.GameInputStrings
import qualified PlayerGameInput -- org.allbinary.game.input.PlayerGameInput
import qualified PlayerInput -- org.allbinary.game.input.PlayerInput
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data PhysicalKey = PhysicalKey
    { header_ :: JavaHeader
    , code :: IORef (Int)
    , edges :: IORef (ConcurrentLinkedQueue.ConcurrentLinkedQueue)
    , bound :: IORef (Bool)
    , held :: IORef (Bool)
    }

instance JavaNull PhysicalKey where
    javaNull = javaNullRecord "PhysicalKey"

instance JavaEquals PhysicalKey where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PhysicalKey where
    (==) = jrecordEquals

instance JavaObjectClass PhysicalKey where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.PhysicalKey"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "code" PhysicalKey a where
    jfieldOf object = object.code

instance (a ~ (ConcurrentLinkedQueue.ConcurrentLinkedQueue)) => JavaFieldOf.JFieldOf "edges" PhysicalKey a where
    jfieldOf object = object.edges

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "bound" PhysicalKey a where
    jfieldOf object = object.bound

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "held" PhysicalKey a where
    jfieldOf object = object.held

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PhysicalKey
newRecord_ = do
    header_ <- newJavaHeader
    code <- newIORef 0
    edges <- newIORef javaNull
    bound <- newIORef False
    held <- newIORef False
    let this = PhysicalKey header_ code edges bound held
    jregisterLevel header_ this
    jregisterMethod header_ "enqueue" (\() -> enqueue_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: PhysicalKey -> IO ()
initFields_ this = do
    jset this.edges =<< (ConcurrentLinkedQueue.new_)
    pure ()

new_1 :: Int -> IO PhysicalKey
new_1 code = do
    this <- newRecord_
    init_1 this code
    pure this

init_1 :: PhysicalKey -> Int -> IO ()
init_1 this code = do
        initFields_ this
        jset (this).code (code)
        pure ()


enqueue :: (JavaObjectClass this_) => this_ -> Bool -> IO (Bool)
enqueue object_ a1 = jmethod object_ "enqueue" (\() -> (enqueue_impl (javaCast object_ :: PhysicalKey))) () a1

enqueue_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (Bool)
enqueue_super object_ a1 = (enqueue_impl (javaCast object_ :: PhysicalKey)) a1

enqueue_impl :: PhysicalKey -> Bool -> IO (Bool)
enqueue_impl this !down = do
    javaCatchReturn $ do
        readIORef (this).bound >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        Control.Monad.void (ConcurrentLinkedQueue.offer ((jget (this).edges)) (down))
        jpure (True)


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
process object_ a1 a2 a3 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: PhysicalKey))) () a1 a2 a3

process_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
process_super object_ a1 a2 a3 = (process_impl (javaCast object_ :: PhysicalKey)) a1 a2 a3

process_impl :: PhysicalKey -> GDSceneGlobals.GDSceneGlobals -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
process_impl this globals manager key = do
    javaCatchReturn $ do
        hasHandler <- jpure ((javaInstanceOf (jindex ((jget (globals).inputProcessorArray)) ((jget (this).code))) "GDRGameInputProcessor"))
        when ((Prelude.not hasHandler) && (Prelude.not (jio (GDInstructionState.pollsPhysicalKey ((jget (globals).instructions)) (jget (this).code))))) $ do
            readIORef (this).bound >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                jset (this).bound (False)
                Control.Monad.void (ConcurrentLinkedQueue.clear ((jget (this).edges)))
            jset (this).held (False)
            javaReturn (())
        jset (this).bound (True)
        hoisted_N66720 <- (ConcurrentLinkedQueue.poll ((jget (this).edges)))
        edge <- jpure ((javaCast hoisted_N66720 :: Bool))
        when (edge /= javaNull) $ do
            jset (this).held ((edge))
            Control.Monad.void (GDInstructionState.key ((jget (globals).instructions)) (jget (this).code) (jget (this).held))
            when ((Prelude.not (jget (this).held)) && hasHandler) $ do
                Control.Monad.void (GameInputProcessor.processReleasedEvent ((jindex ((jget (globals).inputProcessorArray)) ((jget (this).code)))) manager key)
        readIORef (this).held >>= \javaGuardValue_ -> when (javaGuardValue_ && hasHandler) $ do
            Control.Monad.void (GameInputProcessor.processEvent ((jindex ((jget (globals).inputProcessorArray)) ((jget (this).code)))) manager key)
    pure ()


