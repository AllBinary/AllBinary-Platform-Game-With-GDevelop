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
-- package org.allbinary.game.layer
module GDSingleAnimationBehavior (module GDSingleAnimationBehavior, module GDAnimationBehaviorBase) where

import GDAnimationBehaviorBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, animate, animate_super, animate_impl, instance_, elapsedTime)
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
import qualified LogUtil -- same package or java.lang
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified GDAnimationBehaviorBase

default (Int, Int64, Double)

data GDSingleAnimationBehavior = GDSingleAnimationBehavior
    { header_ :: JavaHeader
    , base :: GDAnimationBehaviorBase.GDAnimationBehaviorBase
    , elapsedTime :: IORef (Int64)
    }

instance JavaNull GDSingleAnimationBehavior where
    javaNull = javaNullRecord "GDSingleAnimationBehavior"

instance JavaEquals GDSingleAnimationBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSingleAnimationBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDSingleAnimationBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDSingleAnimationBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDAnimationBehaviorBase.GDAnimationBehaviorBase) a => JavaFieldOf.JFieldOf n GDSingleAnimationBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "elapsedTime" GDSingleAnimationBehavior a where
    jfieldOf object = object.elapsedTime

instance_ :: GDSingleAnimationBehavior
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GDSingleAnimationBehavior
newRecord_ = do
    base <- GDAnimationBehaviorBase.newRecord_
    let header_ = base.header_
    elapsedTime <- newIORef 0
    let this = GDSingleAnimationBehavior header_ base elapsedTime
    jregisterLevel header_ this
    jregisterMethod header_ "animate" (\() -> animate_impl this)
    pure this

initFields_ :: GDSingleAnimationBehavior -> IO ()
initFields_ this = do
    jset this.elapsedTime (0)
    pure ()

new_ :: IO GDSingleAnimationBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDSingleAnimationBehavior -> IO ()
init_ this = do
    GDAnimationBehaviorBase.init_ this.base
    initFields_ this


getInstance :: IO (GDSingleAnimationBehavior)
getInstance = do
        jpure (GDSingleAnimationBehavior.instance_)


animate :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int64 -> IO (())
animate object_ a1 a2 a3 = jmethod object_ "animate" (\() -> (animate_impl (javaCast object_ :: GDSingleAnimationBehavior))) () a1 a2 a3

animate_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int64 -> IO (())
animate_super object_ a1 a2 a3 = (animate_impl (javaCast object_ :: GDSingleAnimationBehavior)) a1 a2 a3

animate_impl :: GDSingleAnimationBehavior -> GDObject.GDObject -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int64 -> IO (())
animate_impl this gdObject initIndexedAnimationInterfaceArray timeDelta = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).base.logUtil)) (jget (commonStrings).eXCEPTION) this "animate" e)
            ) $ do
            jset (this).elapsedTime (((jget (this).elapsedTime) + timeDelta))
            readIORef (this).elapsedTime >>= \javaGuardValue_ -> when (javaGuardValue_ > 200) $ do
                jset (this).elapsedTime (((jget (this).elapsedTime) - 200))
                Control.Monad.void (IndexedAnimation.nextFrame ((jindex initIndexedAnimationInterfaceArray ((jget (gdObject).animation)))))
        pure ()


