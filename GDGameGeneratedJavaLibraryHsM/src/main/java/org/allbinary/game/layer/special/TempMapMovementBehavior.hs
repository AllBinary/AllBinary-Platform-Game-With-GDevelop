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
module TempMapMovementBehavior (module TempMapMovementBehavior, module TempMovementBehavior) where

import TempMovementBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_)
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
import qualified TempMovementBehavior

default (Int, Int64, Double)

data TempMapMovementBehavior = TempMapMovementBehavior
    { header_ :: JavaHeader
    , base :: TempMovementBehavior.TempMovementBehavior
    }

instance JavaNull TempMapMovementBehavior where
    javaNull = javaNullRecord "TempMapMovementBehavior"

instance JavaEquals TempMapMovementBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TempMapMovementBehavior where
    (==) = jrecordEquals

instance JavaObjectClass TempMapMovementBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.special.TempMapMovementBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (TempMovementBehavior.TempMovementBehavior) a => JavaFieldOf.JFieldOf n TempMapMovementBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: TempMapMovementBehavior
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO TempMapMovementBehavior
newRecord_ = do
    base <- TempMovementBehavior.newRecord_
    let header_ = base.header_
    let this = TempMapMovementBehavior header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: TempMapMovementBehavior -> IO ()
initFields_ this = do
    pure ()

new_ :: IO TempMapMovementBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TempMapMovementBehavior -> IO ()
init_ this = do
    TempMovementBehavior.init_ this.base
    initFields_ this


getInstance :: IO (TempMapMovementBehavior)
getInstance = do
        jpure (TempMapMovementBehavior.instance_)


