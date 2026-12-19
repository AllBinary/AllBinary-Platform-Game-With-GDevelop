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
-- package org.allbinary.game.layout
module GDObjectFactory where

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
import qualified GDObject -- same package or java.lang

default (Int, Int64, Double)

data GDObjectFactory = GDObjectFactory
    { header_ :: JavaHeader
    }

instance JavaNull GDObjectFactory where
    javaNull = javaNullRecord "GDObjectFactory"

instance JavaEquals GDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDObjectFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDObjectFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDObjectFactory header_
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -> get_impl this)
    pure this

initFields_ :: GDObjectFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDObjectFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDObjectFactory -> IO ()
init_ this = do
    initFields_ this


get :: (JavaObjectClass this_) => this_ -> Int -> Int -> String -> IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: GDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> String -> IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: GDObjectFactory)) a1 a2 a3

get_impl :: GDObjectFactory -> Int -> Int -> String -> IO (GDObject.GDObject)
get_impl this width height name = do
        javaThrow ((JavaException "RuntimeException" ""))


