{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
module GDSprite where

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
import qualified GDPoint -- same package or java.lang
import qualified GDPolygon2d -- same package or java.lang
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDSprite = GDSprite
    { header_ :: JavaHeader
    , hasCustomCollisionMask :: IORef (Bool)
    , imageAsString :: IORef (String)
    , pointList :: IORef (BasicArrayList.BasicArrayList)
    , originPoint :: IORef (GDPoint.GDPoint)
    , centerPoint :: IORef (GDPoint.GDPoint)
    , polygon2dList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDSprite where
    javaNull = javaNullRecord "GDSprite"

instance JavaEquals GDSprite where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSprite where
    (==) = jrecordEquals

instance JavaObjectClass GDSprite where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "hasCustomCollisionMask" GDSprite a where
    jfieldOf object = object.hasCustomCollisionMask

instance (a ~ (String)) => JavaFieldOf.JFieldOf "imageAsString" GDSprite a where
    jfieldOf object = object.imageAsString

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "pointList" GDSprite a where
    jfieldOf object = object.pointList

instance (a ~ (GDPoint.GDPoint)) => JavaFieldOf.JFieldOf "originPoint" GDSprite a where
    jfieldOf object = object.originPoint

instance (a ~ (GDPoint.GDPoint)) => JavaFieldOf.JFieldOf "centerPoint" GDSprite a where
    jfieldOf object = object.centerPoint

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "polygon2dList" GDSprite a where
    jfieldOf object = object.polygon2dList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDSprite
newRecord_ = do
    header_ <- newJavaHeader
    hasCustomCollisionMask <- newIORef False
    imageAsString <- newIORef ""
    pointList <- newIORef javaNull
    originPoint <- newIORef javaNull
    centerPoint <- newIORef javaNull
    polygon2dList <- newIORef javaNull
    let this = GDSprite header_ hasCustomCollisionMask imageAsString pointList originPoint centerPoint polygon2dList
    jregisterLevel header_ this
    pure this

initFields_ :: GDSprite -> IO ()
initFields_ this = do
    jset this.pointList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.polygon2dList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDSprite
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDSprite -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        projectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (projectStrings).hAS_CUSTOM_COLLISION_MASK))
        jset (this).hasCustomCollisionMask (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (projectStrings).iMAGE))
        jset (this).imageAsString (assignedValue)
        jsonArray <- (JSONObject.getJSONArray jsonObject (jget (projectStrings).pOINTS))
        size <- (JSONArray.length jsonArray)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.add ((jget (this).pointList)) (jio (GDPoint.new_1 (jio (JSONArray.getJSONObject jsonArray index)))))
        assignedValue <- (GDPoint.new_1 (jio (JSONObject.getJSONObject jsonObject (jget (projectStrings).oRIGIN_POINTS))))
        jset (this).originPoint (assignedValue)
        assignedValue <- (GDPoint.new_1 (jio (JSONObject.getJSONObject jsonObject (jget (projectStrings).cENTER_POINTS))))
        jset (this).centerPoint (assignedValue)
        polygon2dJSONArray <- (JSONObject.getJSONArray jsonObject (jget (projectStrings).cUSTOM_COLLISION_MASK))
        size2 <- (JSONArray.length polygon2dJSONArray)
        forM_ [0 .. size2 - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.add ((jget (this).polygon2dList)) (jio (GDPolygon2d.new_1 (jio (JSONArray.getJSONArray polygon2dJSONArray index)))))
        pure ()


