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
-- package org.allbinary.game.combat.destroy
module GDDestroyableSimpleBehavior (module GDDestroyableSimpleBehavior, module DestroyableSimpleBehavior) where

import DestroyableSimpleBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, setDestroyed, setDestroyed_super, setDestroyed_impl, logUtil)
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
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified DestroyableSimpleBehavior

default (Int, Int64, Double)

data GDDestroyableSimpleBehavior = GDDestroyableSimpleBehavior
    { header_ :: JavaHeader
    , base :: DestroyableSimpleBehavior.DestroyableSimpleBehavior
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull GDDestroyableSimpleBehavior where
    javaNull = javaNullRecord "GDDestroyableSimpleBehavior"

instance JavaEquals GDDestroyableSimpleBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDDestroyableSimpleBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDDestroyableSimpleBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (DestroyableSimpleBehavior.DestroyableSimpleBehavior) a => JavaFieldOf.JFieldOf n GDDestroyableSimpleBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDDestroyableSimpleBehavior a where
    jfieldOf object = object.logUtil

newRecord_ :: IO GDDestroyableSimpleBehavior
newRecord_ = do
    base <- DestroyableSimpleBehavior.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = GDDestroyableSimpleBehavior header_ base logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "setDestroyed" (\() -> setDestroyed_impl this)
    pure this

initFields_ :: GDDestroyableSimpleBehavior -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: CollidableCompositeLayer.CollidableCompositeLayer -> IO GDDestroyableSimpleBehavior
new_1 ownerLayer = do
    this <- newRecord_
    init_1 this ownerLayer
    pure this

init_1 :: GDDestroyableSimpleBehavior -> CollidableCompositeLayer.CollidableCompositeLayer -> IO ()
init_1 this ownerLayer = do
        DestroyableSimpleBehavior.init_1 this.base (ownerLayer)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


setDestroyed :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setDestroyed object_ a1 = jmethod object_ "setDestroyed" (\() -> (setDestroyed_impl (javaCast object_ :: GDDestroyableSimpleBehavior))) () a1

setDestroyed_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setDestroyed_super object_ a1 = (setDestroyed_impl (javaCast object_ :: GDDestroyableSimpleBehavior)) a1

setDestroyed_impl :: GDDestroyableSimpleBehavior -> Bool -> IO (())
setDestroyed_impl this destroyed = do
        Control.Monad.void (DestroyableSimpleBehavior.setDestroyed_super this.base destroyed)
        pure ()


