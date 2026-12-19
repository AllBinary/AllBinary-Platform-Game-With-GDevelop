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
module GDIndividualAnimationBehavior (module GDIndividualAnimationBehavior, module GDAnimationBehaviorBase) where

import GDAnimationBehaviorBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, animate, animate_super, animate_impl, instance_)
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
import qualified IndexedAnimationBehavior -- org.allbinary.animation.IndexedAnimationBehavior
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified GDAnimationBehaviorBase

default (Int, Int64, Double)

data GDIndividualAnimationBehavior = GDIndividualAnimationBehavior
    { header_ :: JavaHeader
    , base :: GDAnimationBehaviorBase.GDAnimationBehaviorBase
    }

instance JavaNull GDIndividualAnimationBehavior where
    javaNull = javaNullRecord "GDIndividualAnimationBehavior"

instance JavaEquals GDIndividualAnimationBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDIndividualAnimationBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDIndividualAnimationBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDIndividualAnimationBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDAnimationBehaviorBase.GDAnimationBehaviorBase) a => JavaFieldOf.JFieldOf n GDIndividualAnimationBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: GDIndividualAnimationBehavior
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GDIndividualAnimationBehavior
newRecord_ = do
    base <- GDAnimationBehaviorBase.newRecord_
    let header_ = base.header_
    let this = GDIndividualAnimationBehavior header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "animate" (\() -> animate_impl this)
    pure this

initFields_ :: GDIndividualAnimationBehavior -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDIndividualAnimationBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDIndividualAnimationBehavior -> IO ()
init_ this = do
    GDAnimationBehaviorBase.init_ this.base
    initFields_ this


getInstance :: IO (GDIndividualAnimationBehavior)
getInstance = do
        jpure (GDIndividualAnimationBehavior.instance_)


animate :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int64 -> IO (())
animate object_ a1 a2 a3 = jmethod object_ "animate" (\() -> (animate_impl (javaCast object_ :: GDIndividualAnimationBehavior))) () a1 a2 a3

animate_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int64 -> IO (())
animate_super object_ a1 a2 a3 = (animate_impl (javaCast object_ :: GDIndividualAnimationBehavior)) a1 a2 a3

animate_impl :: GDIndividualAnimationBehavior -> GDObject.GDObject -> JavaArray (IndexedAnimation.IndexedAnimation) -> Int64 -> IO (())
animate_impl this gdObject initIndexedAnimationInterfaceArray timeDelta = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).base.logUtil)) (jget (commonStrings).eXCEPTION) this "animate" e)
            ) $ do
            indexedAnimation <- jpure ((jindex initIndexedAnimationInterfaceArray ((jget (gdObject).animation))))
            indexedAnimationBehavior <- jpure ((javaCast (jio (IndexedAnimation.getAnimationBehavior indexedAnimation)) :: IndexedAnimationBehavior.IndexedAnimationBehavior))
            when (((jget (indexedAnimationBehavior).loopTotal) < 0) || (Prelude.not (jio (IndexedAnimation.isLastFrame indexedAnimation)))) $ do
                jset (indexedAnimationBehavior).elapsedTime (((jget (indexedAnimationBehavior).elapsedTime) + timeDelta))
                readIORef (indexedAnimationBehavior).elapsedTime >>= \javaGuardValue_ -> when ((Prelude.fromIntegral javaGuardValue_) > (((Prelude.fromIntegral (jget (indexedAnimationBehavior).frameDelayTime)) / (Prelude.abs (jget (gdObject).timeScale))))) $ do
                    jset (indexedAnimationBehavior).elapsedTime (0)
                    readIORef (gdObject).timeScale >>= \javaGuardValue_ -> if (javaGuardValue_ > 0.0) then do
                        Control.Monad.void (IndexedAnimation.nextFrame indexedAnimation)
                    else do
                        Control.Monad.void (IndexedAnimation.previousFrame indexedAnimation)
        pure ()


