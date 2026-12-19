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
-- package org.allbinary.game.layer.special
module TempMovementBehaviorFactory where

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
import qualified TempMovementBehavior -- same package or java.lang

default (Int, Int64, Double)

data TempMovementBehaviorFactory = TempMovementBehaviorFactory
    { header_ :: JavaHeader
    , movementBehavior :: IORef (TempMovementBehavior.TempMovementBehavior)
    }

instance JavaNull TempMovementBehaviorFactory where
    javaNull = javaNullRecord "TempMovementBehaviorFactory"

instance JavaEquals TempMovementBehaviorFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TempMovementBehaviorFactory where
    (==) = jrecordEquals

instance JavaObjectClass TempMovementBehaviorFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.special.TempMovementBehaviorFactory"

instance (a ~ (TempMovementBehavior.TempMovementBehavior)) => JavaFieldOf.JFieldOf "movementBehavior" TempMovementBehaviorFactory a where
    jfieldOf object = object.movementBehavior

instance_ :: TempMovementBehaviorFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TempMovementBehaviorFactory
newRecord_ = do
    header_ <- newJavaHeader
    movementBehavior <- newIORef javaNull
    let this = TempMovementBehaviorFactory header_ movementBehavior
    jregisterLevel header_ this
    pure this

initFields_ :: TempMovementBehaviorFactory -> IO ()
initFields_ this = do
    jset this.movementBehavior (TempMovementBehavior.nULL_TEMP_MOVEMENT_BEHAVIOR)
    pure ()

new_ :: IO TempMovementBehaviorFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TempMovementBehaviorFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (TempMovementBehaviorFactory)
getInstance = do
        jpure (TempMovementBehaviorFactory.instance_)


