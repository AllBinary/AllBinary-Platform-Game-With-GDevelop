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
-- package org.allbinary.game.gd.input
module GDGameGameInputMappingFactory where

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
import qualified GameKeyFactory -- org.allbinary.game.input.GameKeyFactory
import qualified GameInputMapping -- org.allbinary.game.input.mapping.GameInputMapping

default (Int, Int64, Double)

data GDGameGameInputMappingFactory = GDGameGameInputMappingFactory
    { header_ :: JavaHeader
    , gameInputMappingArray :: IORef (JavaArray (GameInputMapping.GameInputMapping))
    }

instance JavaNull GDGameGameInputMappingFactory where
    javaNull = javaNullRecord "GDGameGameInputMappingFactory"

instance JavaEquals GDGameGameInputMappingFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameGameInputMappingFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDGameGameInputMappingFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.gd.input.GDGameGameInputMappingFactory"

instance (a ~ (JavaArray (GameInputMapping.GameInputMapping))) => JavaFieldOf.JFieldOf "gameInputMappingArray" GDGameGameInputMappingFactory a where
    jfieldOf object = object.gameInputMappingArray

sINGLETON :: GDGameGameInputMappingFactory
{-# NOINLINE sINGLETON #-}
sINGLETON = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGameGameInputMappingFactory
newRecord_ = do
    header_ <- newJavaHeader
    gameInputMappingArray <- newIORef javaNull
    let this = GDGameGameInputMappingFactory header_ gameInputMappingArray
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -> get_impl this)
    pure this

initFields_ :: GDGameGameInputMappingFactory -> IO ()
initFields_ this = do
    jset this.gameInputMappingArray ((jnewArray (7) javaNull))
    pure ()


getInstance :: IO (GDGameGameInputMappingFactory)
getInstance = do
        jpure (GDGameGameInputMappingFactory.sINGLETON)

new_ :: IO GDGameGameInputMappingFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameGameInputMappingFactory -> IO ()
init_ this = do
        initFields_ this
        gameKeyFactory <- (GameKeyFactory.getInstance)
        assignedValue <- (GameInputMapping.new_2 "Fire" (jget (gameKeyFactory).kEY_NUM1))
        jsetIndex ((jget (this).gameInputMappingArray)) (0) (assignedValue)
        assignedValue <- (GameInputMapping.new_2 "Up" (jget (gameKeyFactory).uP))
        jsetIndex ((jget (this).gameInputMappingArray)) (1) (assignedValue)
        assignedValue <- (GameInputMapping.new_2 "Left" (jget (gameKeyFactory).lEFT))
        jsetIndex ((jget (this).gameInputMappingArray)) (2) (assignedValue)
        assignedValue <- (GameInputMapping.new_2 "Right" (jget (gameKeyFactory).rIGHT))
        jsetIndex ((jget (this).gameInputMappingArray)) (3) (assignedValue)
        assignedValue <- (GameInputMapping.new_2 "Down" (jget (gameKeyFactory).dOWN))
        jsetIndex ((jget (this).gameInputMappingArray)) (4) (assignedValue)
        assignedValue <- (GameInputMapping.new_2 "Zoom Out" (jget (gameKeyFactory).kEY_NUM3))
        jsetIndex ((jget (this).gameInputMappingArray)) (5) (assignedValue)
        assignedValue <- (GameInputMapping.new_2 "Zoom In" (jget (gameKeyFactory).kEY_NUM0))
        jsetIndex ((jget (this).gameInputMappingArray)) (6) (assignedValue)
        pure ()


get :: (JavaObjectClass this_) => this_ -> IO (JavaArray (GameInputMapping.GameInputMapping))
get object_ = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: GDGameGameInputMappingFactory))) ()

get_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (GameInputMapping.GameInputMapping))
get_super object_ = (get_impl (javaCast object_ :: GDGameGameInputMappingFactory))

get_impl :: GDGameGameInputMappingFactory -> IO (JavaArray (GameInputMapping.GameInputMapping))
get_impl this = do
        jpure ((jget (this).gameInputMappingArray))


