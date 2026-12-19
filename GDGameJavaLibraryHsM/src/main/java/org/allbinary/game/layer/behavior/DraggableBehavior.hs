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
-- package org.allbinary.game.layer.behavior
module DraggableBehavior (module DraggableBehavior, module GDBehavior) where

import GDBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, process, process_super, process_impl, instance_)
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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified GDBehavior

default (Int, Int64, Double)

data DraggableBehavior = DraggableBehavior
    { header_ :: JavaHeader
    , base :: GDBehavior.GDBehavior
    }

instance JavaNull DraggableBehavior where
    javaNull = javaNullRecord "DraggableBehavior"

instance JavaEquals DraggableBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DraggableBehavior where
    (==) = jrecordEquals

instance JavaObjectClass DraggableBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.behavior.DraggableBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDBehavior.GDBehavior) a => JavaFieldOf.JFieldOf n DraggableBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: DraggableBehavior
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO DraggableBehavior
newRecord_ = do
    base <- GDBehavior.newRecord_
    let header_ = base.header_
    let this = DraggableBehavior header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: DraggableBehavior -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (DraggableBehavior)
getInstance = do
        jpure (DraggableBehavior.instance_)

new_ :: IO DraggableBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: DraggableBehavior -> IO ()
init_ this = do
        GDBehavior.init_ this.base
        initFields_ this
        pure ()
        pure ()


process :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process object_ a1 a2 a3 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: DraggableBehavior))) () a1 a2 a3

process_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process_super object_ a1 a2 a3 = (process_impl (javaCast object_ :: DraggableBehavior)) a1 a2 a3

process_impl :: DraggableBehavior -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process_impl this gameLayerList index graphics = do
        jpure (False)


