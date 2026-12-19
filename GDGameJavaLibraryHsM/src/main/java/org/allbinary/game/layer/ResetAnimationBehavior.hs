{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.game.layer
module ResetAnimationBehavior where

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
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified FrameUtil -- org.allbinary.math.FrameUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data ResetAnimationBehavior = ResetAnimationBehavior
    { header_ :: JavaHeader
    }

instance JavaNull ResetAnimationBehavior where
    javaNull = javaNullRecord "ResetAnimationBehavior"

instance JavaEquals ResetAnimationBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ResetAnimationBehavior where
    (==) = jrecordEquals

instance JavaObjectClass ResetAnimationBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.ResetAnimationBehavior"

instance_ :: ResetAnimationBehavior
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ResetAnimationBehavior
newRecord_ = do
    header_ <- newJavaHeader
    let this = ResetAnimationBehavior header_
    jregisterLevel header_ this
    jregisterMethod header_ "resetAnimation" (\() -> resetAnimation_impl this)
    pure this

initFields_ :: ResetAnimationBehavior -> IO ()
initFields_ this = do
    pure ()

new_ :: IO ResetAnimationBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ResetAnimationBehavior -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (ResetAnimationBehavior)
getInstance = do
        jpure (ResetAnimationBehavior.instance_)


resetAnimation :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int -> IO (())
resetAnimation object_ a1 a2 = jmethod object_ "resetAnimation" (\() -> (resetAnimation_impl (javaCast object_ :: ResetAnimationBehavior))) () a1 a2

resetAnimation_super :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int -> IO (())
resetAnimation_super object_ a1 a2 = (resetAnimation_impl (javaCast object_ :: ResetAnimationBehavior)) a1 a2

resetAnimation_impl :: ResetAnimationBehavior -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int -> IO (())
resetAnimation_impl this indexedAnimationInterfaceArray animationIndex = do
        Control.Monad.void (IndexedAnimation.setFrame ((jindex indexedAnimationInterfaceArray (animationIndex))) 0)
        pure ()


