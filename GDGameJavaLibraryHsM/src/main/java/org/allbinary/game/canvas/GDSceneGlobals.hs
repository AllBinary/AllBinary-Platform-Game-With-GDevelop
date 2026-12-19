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
-- package org.allbinary.game.canvas
module GDSceneGlobals where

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
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified InputFactory -- org.allbinary.game.input.InputFactory

default (Int, Int64, Double)

data GDSceneGlobals = GDSceneGlobals
    { header_ :: JavaHeader
    , anyKeyProcessorArray :: IORef (JavaArray (GameInputProcessor.GameInputProcessor))
    , inputProcessorArray :: IORef (JavaArray (GameInputProcessor.GameInputProcessor))
    , unmappedInputProcessorArray :: IORef (JavaArray (GameInputProcessor.GameInputProcessor))
    }

instance JavaNull GDSceneGlobals where
    javaNull = javaNullRecord "GDSceneGlobals"

instance JavaEquals GDSceneGlobals where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSceneGlobals where
    (==) = jrecordEquals

instance JavaObjectClass GDSceneGlobals where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDSceneGlobals"

instance (a ~ (JavaArray (GameInputProcessor.GameInputProcessor))) => JavaFieldOf.JFieldOf "anyKeyProcessorArray" GDSceneGlobals a where
    jfieldOf object = object.anyKeyProcessorArray

instance (a ~ (JavaArray (GameInputProcessor.GameInputProcessor))) => JavaFieldOf.JFieldOf "inputProcessorArray" GDSceneGlobals a where
    jfieldOf object = object.inputProcessorArray

instance (a ~ (JavaArray (GameInputProcessor.GameInputProcessor))) => JavaFieldOf.JFieldOf "unmappedInputProcessorArray" GDSceneGlobals a where
    jfieldOf object = object.unmappedInputProcessorArray

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDSceneGlobals
newRecord_ = do
    header_ <- newJavaHeader
    anyKeyProcessorArray <- newIORef javaNull
    inputProcessorArray <- newIORef javaNull
    unmappedInputProcessorArray <- newIORef javaNull
    let this = GDSceneGlobals header_ anyKeyProcessorArray inputProcessorArray unmappedInputProcessorArray
    jregisterLevel header_ this
    pure this

initFields_ :: GDSceneGlobals -> IO ()
initFields_ this = do
    jset this.anyKeyProcessorArray ((jnewArray (1) javaNull))
    jset this.inputProcessorArray ((jnewArray ((jget ((jio (InputFactory.getInstance))).mAX)) javaNull))
    jset this.unmappedInputProcessorArray ((jnewArray ((jget ((jio (InputFactory.getInstance))).mAX)) javaNull))
    pure ()

new_ :: IO GDSceneGlobals
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDSceneGlobals -> IO ()
init_ this = do
    initFields_ this


