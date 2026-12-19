{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
module SoftJoystickInterface where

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
import qualified GPoint -- org.allbinary.graphics.GPoint

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data SoftJoystickInterface = SoftJoystickInterface
    { header_ :: JavaHeader
    }

instance JavaNull SoftJoystickInterface where
    javaNull = javaNullRecord "SoftJoystickInterface"

instance JavaEquals SoftJoystickInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SoftJoystickInterface where
    (==) = jrecordEquals

instance JavaObjectClass SoftJoystickInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.SoftJoystickInterface"

fromHeader_ :: JavaHeader -> SoftJoystickInterface
fromHeader_ header = SoftJoystickInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (SoftJoystickInterface header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


setId :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setId object_ a1 = jmethod object_ "setId" (\() -> (setId_impl (javaCast object_ :: SoftJoystickInterface))) () a1

setId_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setId_super object_ a1 = (setId_impl (javaCast object_ :: SoftJoystickInterface)) a1

setId_impl :: SoftJoystickInterface -> Int -> IO (())
setId_impl this id = javaAbstractMethod "setId"


getId :: (JavaObjectClass this_) => this_ -> IO (Int)
getId object_ = jmethod object_ "getId" (\() -> (getId_impl (javaCast object_ :: SoftJoystickInterface))) ()

getId_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getId_super object_ = (getId_impl (javaCast object_ :: SoftJoystickInterface))

getId_impl :: SoftJoystickInterface -> IO (Int)
getId_impl this = javaAbstractMethod "getId"


setPoint :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (())
setPoint object_ a1 = jmethod object_ "setPoint" (\() -> (setPoint_impl (javaCast object_ :: SoftJoystickInterface))) () a1

setPoint_super :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (())
setPoint_super object_ a1 = (setPoint_impl (javaCast object_ :: SoftJoystickInterface)) a1

setPoint_impl :: SoftJoystickInterface -> GPoint.GPoint -> IO (())
setPoint_impl this point = javaAbstractMethod "setPoint"


getPoint :: (JavaObjectClass this_) => this_ -> IO (GPoint.GPoint)
getPoint object_ = jmethod object_ "getPoint" (\() -> (getPoint_impl (javaCast object_ :: SoftJoystickInterface))) ()

getPoint_super :: (JavaObjectClass this_) => this_ -> IO (GPoint.GPoint)
getPoint_super object_ = (getPoint_impl (javaCast object_ :: SoftJoystickInterface))

getPoint_impl :: SoftJoystickInterface -> IO (GPoint.GPoint)
getPoint_impl this = javaAbstractMethod "getPoint"


setStickForceX :: (JavaObjectClass this_) => this_ -> Float -> IO (())
setStickForceX object_ a1 = jmethod object_ "setStickForceX" (\() -> (setStickForceX_impl (javaCast object_ :: SoftJoystickInterface))) () a1

setStickForceX_super :: (JavaObjectClass this_) => this_ -> Float -> IO (())
setStickForceX_super object_ a1 = (setStickForceX_impl (javaCast object_ :: SoftJoystickInterface)) a1

setStickForceX_impl :: SoftJoystickInterface -> Float -> IO (())
setStickForceX_impl this stickForceX = javaAbstractMethod "setStickForceX"


setStickForceY :: (JavaObjectClass this_) => this_ -> Float -> IO (())
setStickForceY object_ a1 = jmethod object_ "setStickForceY" (\() -> (setStickForceY_impl (javaCast object_ :: SoftJoystickInterface))) () a1

setStickForceY_super :: (JavaObjectClass this_) => this_ -> Float -> IO (())
setStickForceY_super object_ a1 = (setStickForceY_impl (javaCast object_ :: SoftJoystickInterface)) a1

setStickForceY_impl :: SoftJoystickInterface -> Float -> IO (())
setStickForceY_impl this stickForceY = javaAbstractMethod "setStickForceY"


stickForceX :: (JavaObjectClass this_) => this_ -> IO (Float)
stickForceX object_ = jmethod object_ "stickForceX" (\() -> (stickForceX_impl (javaCast object_ :: SoftJoystickInterface))) ()

stickForceX_super :: (JavaObjectClass this_) => this_ -> IO (Float)
stickForceX_super object_ = (stickForceX_impl (javaCast object_ :: SoftJoystickInterface))

stickForceX_impl :: SoftJoystickInterface -> IO (Float)
stickForceX_impl this = javaAbstractMethod "StickForceX"


stickForceY :: (JavaObjectClass this_) => this_ -> IO (Float)
stickForceY object_ = jmethod object_ "stickForceY" (\() -> (stickForceY_impl (javaCast object_ :: SoftJoystickInterface))) ()

stickForceY_super :: (JavaObjectClass this_) => this_ -> IO (Float)
stickForceY_super object_ = (stickForceY_impl (javaCast object_ :: SoftJoystickInterface))

stickForceY_impl :: SoftJoystickInterface -> IO (Float)
stickForceY_impl this = javaAbstractMethod "StickForceY"


