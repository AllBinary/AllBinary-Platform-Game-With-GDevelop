{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
module GDAnimation where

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
import qualified GDDirection -- same package or java.lang
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDAnimation = GDAnimation
    { header_ :: JavaHeader
    , name :: IORef (String)
    , useMultipleDirections :: IORef (Bool)
    , directionList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDAnimation where
    javaNull = javaNullRecord "GDAnimation"

instance JavaEquals GDAnimation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDAnimation where
    (==) = jrecordEquals

instance JavaObjectClass GDAnimation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.sprite.GDAnimation"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDAnimation a where
    jfieldOf object = object.name

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "useMultipleDirections" GDAnimation a where
    jfieldOf object = object.useMultipleDirections

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "directionList" GDAnimation a where
    jfieldOf object = object.directionList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDAnimation
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    useMultipleDirections <- newIORef False
    directionList <- newIORef javaNull
    let this = GDAnimation header_ name useMultipleDirections directionList
    jregisterLevel header_ this
    pure this

initFields_ :: GDAnimation -> IO ()
initFields_ this = do
    jset this.directionList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDAnimation
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDAnimation -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        projectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getString jsonObject (jget (projectStrings).nAME))
        jset (this).name (assignedValue)
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (projectStrings).uSE_MULTIPLE_DIRECTIONS))
        jset (this).useMultipleDirections (assignedValue)
        jsonArray <- (JSONObject.getJSONArray jsonObject (jget (projectStrings).dIRECTIONS))
        size <- (JSONArray.length jsonArray)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.add ((jget (this).directionList)) (jio (GDDirection.new_1 (jio (JSONArray.getJSONObject jsonArray index)))))
        pure ()


