{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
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
module VariablePoint where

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

data VariablePoint = VariablePoint
    { header_ :: JavaHeader
    , x :: IORef (Double)
    , y :: IORef (Double)
    }

instance JavaNull VariablePoint where
    javaNull = javaNullRecord "VariablePoint"

instance JavaEquals VariablePoint where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq VariablePoint where
    (==) = jrecordEquals

instance JavaObjectClass VariablePoint where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.VariablePoint"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x" VariablePoint a where
    jfieldOf object = object.x

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y" VariablePoint a where
    jfieldOf object = object.y

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO VariablePoint
newRecord_ = do
    header_ <- newJavaHeader
    x <- newIORef 0.0
    y <- newIORef 0.0
    let this = VariablePoint header_ x y
    jregisterLevel header_ this
    pure this

initFields_ :: VariablePoint -> IO ()
initFields_ this = do
    pure ()

new_2 :: Double -> Double -> IO VariablePoint
new_2 x_Local y_Local = do
    this <- newRecord_
    init_2 this x_Local y_Local
    pure this

init_2 :: VariablePoint -> Double -> Double -> IO ()
init_2 this x_Local y_Local = do
        initFields_ this
        jset (this).x (x_Local)
        jset (this).y (y_Local)
        pure ()


