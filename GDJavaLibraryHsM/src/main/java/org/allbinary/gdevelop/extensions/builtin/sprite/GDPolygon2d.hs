{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
module GDPolygon2d where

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
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDPolygon2d = GDPolygon2d
    { header_ :: JavaHeader
    , pointList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDPolygon2d where
    javaNull = javaNullRecord "GDPolygon2d"

instance JavaEquals GDPolygon2d where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPolygon2d where
    (==) = jrecordEquals

instance JavaObjectClass GDPolygon2d where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d"

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "pointList" GDPolygon2d a where
    jfieldOf object = object.pointList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPolygon2d
newRecord_ = do
    header_ <- newJavaHeader
    pointList <- newIORef javaNull
    let this = GDPolygon2d header_ pointList
    jregisterLevel header_ this
    pure this

initFields_ :: GDPolygon2d -> IO ()
initFields_ this = do
    jset this.pointList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONArray.JSONArray -> IO GDPolygon2d
new_1 jsonArray = do
    this <- newRecord_
    init_1 this jsonArray
    pure this

init_1 :: GDPolygon2d -> JSONArray.JSONArray -> IO ()
init_1 this jsonArray = do
        initFields_ this
        pointFactory <- (PointFactory.getInstance)
        projectStrings <- (GDProjectStrings.getInstance)
        size <- (JSONArray.length jsonArray)
        jsonObject <- newIORef =<< jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject jsonArray index)
            jset jsonObject (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jget (this).pointList)) (jio (PointFactory.createXY pointFactory (jio (JSONObject.getInt ((jget jsonObject)) (jget (projectStrings).x))) (jio (JSONObject.getInt ((jget jsonObject)) (jget (projectStrings).y))))))
        pure ()


