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
module ResetRotationAnimationBehavior (module ResetRotationAnimationBehavior, module ResetAnimationBehavior) where

import ResetAnimationBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, resetAnimation, resetAnimation_super, resetAnimation_impl, instance_, frameUtil)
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
import qualified FrameUtil -- org.allbinary.math.FrameUtil
import qualified ResetAnimationBehavior

default (Int, Int64, Double)

data ResetRotationAnimationBehavior = ResetRotationAnimationBehavior
    { header_ :: JavaHeader
    , base :: ResetAnimationBehavior.ResetAnimationBehavior
    , frameUtil :: IORef (FrameUtil.FrameUtil)
    }

instance JavaNull ResetRotationAnimationBehavior where
    javaNull = javaNullRecord "ResetRotationAnimationBehavior"

instance JavaEquals ResetRotationAnimationBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ResetRotationAnimationBehavior where
    (==) = jrecordEquals

instance JavaObjectClass ResetRotationAnimationBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.ResetRotationAnimationBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ResetAnimationBehavior.ResetAnimationBehavior) a => JavaFieldOf.JFieldOf n ResetRotationAnimationBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (FrameUtil.FrameUtil)) => JavaFieldOf.JFieldOf "frameUtil" ResetRotationAnimationBehavior a where
    jfieldOf object = object.frameUtil

instance_ :: ResetRotationAnimationBehavior
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO ResetRotationAnimationBehavior
newRecord_ = do
    base <- ResetAnimationBehavior.newRecord_
    let header_ = base.header_
    frameUtil <- newIORef javaNull
    let this = ResetRotationAnimationBehavior header_ base frameUtil
    jregisterLevel header_ this
    jregisterMethod header_ "resetAnimation" (\() -> resetAnimation_impl this)
    pure this

initFields_ :: ResetRotationAnimationBehavior -> IO ()
initFields_ this = do
    jset this.frameUtil =<< (FrameUtil.getInstance)
    pure ()

new_ :: IO ResetRotationAnimationBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ResetRotationAnimationBehavior -> IO ()
init_ this = do
    ResetAnimationBehavior.init_ this.base
    initFields_ this


getInstance :: IO (ResetRotationAnimationBehavior)
getInstance = do
        jpure (ResetRotationAnimationBehavior.instance_)


resetAnimation :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int -> IO (())
resetAnimation object_ a1 a2 = jmethod object_ "resetAnimation" (\() -> (resetAnimation_impl (javaCast object_ :: ResetRotationAnimationBehavior))) () a1 a2

resetAnimation_super :: (JavaObjectClass this_) => this_ -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int -> IO (())
resetAnimation_super object_ a1 a2 = (resetAnimation_impl (javaCast object_ :: ResetRotationAnimationBehavior)) a1 a2

resetAnimation_impl :: ResetRotationAnimationBehavior -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int -> IO (())
resetAnimation_impl this indexedAnimationInterfaceArray animationIndex = do
        Control.Monad.void (IndexedAnimation.setFrame ((jindex indexedAnimationInterfaceArray (animationIndex))) (jio (FrameUtil.getFrameForAngle ((jget (this).frameUtil)) (Prelude.fromIntegral (0 :: Int)) 1)))
        pure ()


