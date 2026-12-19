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
module TempGameLayerUtil where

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

default (Int, Int64, Double)

data TempGameLayerUtil = TempGameLayerUtil
    { header_ :: JavaHeader
    , gameLayerArray :: IORef (JavaArray (CollidableCompositeLayer.CollidableCompositeLayer))
    }

instance JavaNull TempGameLayerUtil where
    javaNull = javaNullRecord "TempGameLayerUtil"

instance JavaEquals TempGameLayerUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TempGameLayerUtil where
    (==) = jrecordEquals

instance JavaObjectClass TempGameLayerUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.special.TempGameLayerUtil"

instance (a ~ (JavaArray (CollidableCompositeLayer.CollidableCompositeLayer))) => JavaFieldOf.JFieldOf "gameLayerArray" TempGameLayerUtil a where
    jfieldOf object = object.gameLayerArray

instance_ :: TempGameLayerUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TempGameLayerUtil
newRecord_ = do
    header_ <- newJavaHeader
    gameLayerArray <- newIORef javaNull
    let this = TempGameLayerUtil header_ gameLayerArray
    jregisterLevel header_ this
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    jregisterMethod header_ "clear2" (\() -> clear2_impl this)
    pure this

initFields_ :: TempGameLayerUtil -> IO ()
initFields_ this = do
    jset this.gameLayerArray ((jnewArray (5) javaNull))
    pure ()

new_ :: IO TempGameLayerUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TempGameLayerUtil -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (TempGameLayerUtil)
getInstance = do
        jpure (TempGameLayerUtil.instance_)


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: TempGameLayerUtil))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: TempGameLayerUtil))

clear_impl :: TempGameLayerUtil -> IO (())
clear_impl this = do
        forM_ [0 .. 5 - 1] $ \index -> javaIteration (pure ()) $ do
            jsetIndex ((jget (this).gameLayerArray)) (index) (javaNull)
        pure ()


clear2 :: (JavaObjectClass this_) => this_ -> IO (())
clear2 object_ = jmethod object_ "clear2" (\() -> (clear2_impl (javaCast object_ :: TempGameLayerUtil))) ()

clear2_super :: (JavaObjectClass this_) => this_ -> IO (())
clear2_super object_ = (clear2_impl (javaCast object_ :: TempGameLayerUtil))

clear2_impl :: TempGameLayerUtil -> IO (())
clear2_impl this = do
        Control.Monad.void (TempGameLayerUtil.clear this)
        pure ()


