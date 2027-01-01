{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
module GDContent where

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
import qualified Number -- same package or java.lang
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDContent = GDContent
    { header_ :: JavaHeader
    , tilemapJsonFile :: IORef (String)
    , tilesetJsonFile :: IORef (String)
    , tilemapAtlasImage :: IORef (String)
    , displayMode :: IORef (String)
    , layerIndex :: IORef (Int)
    , levelIndex :: IORef (Int)
    , animationSpeedScale :: IORef (Number.Number)
    , animationFps :: IORef (Number.Number)
    , directionList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDContent where
    javaNull = javaNullRecord "GDContent"

instance JavaEquals GDContent where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDContent where
    (==) = jrecordEquals

instance JavaObjectClass GDContent where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tilemapJsonFile" GDContent a where
    jfieldOf object = object.tilemapJsonFile

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tilesetJsonFile" GDContent a where
    jfieldOf object = object.tilesetJsonFile

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tilemapAtlasImage" GDContent a where
    jfieldOf object = object.tilemapAtlasImage

instance (a ~ (String)) => JavaFieldOf.JFieldOf "displayMode" GDContent a where
    jfieldOf object = object.displayMode

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "layerIndex" GDContent a where
    jfieldOf object = object.layerIndex

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "levelIndex" GDContent a where
    jfieldOf object = object.levelIndex

instance (a ~ (Number.Number)) => JavaFieldOf.JFieldOf "animationSpeedScale" GDContent a where
    jfieldOf object = object.animationSpeedScale

instance (a ~ (Number.Number)) => JavaFieldOf.JFieldOf "animationFps" GDContent a where
    jfieldOf object = object.animationFps

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "directionList" GDContent a where
    jfieldOf object = object.directionList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDContent
newRecord_ = do
    header_ <- newJavaHeader
    tilemapJsonFile <- newIORef ""
    tilesetJsonFile <- newIORef ""
    tilemapAtlasImage <- newIORef ""
    displayMode <- newIORef ""
    layerIndex <- newIORef 0
    levelIndex <- newIORef 0
    animationSpeedScale <- newIORef javaNull
    animationFps <- newIORef javaNull
    directionList <- newIORef javaNull
    let this = GDContent header_ tilemapJsonFile tilesetJsonFile tilemapAtlasImage displayMode layerIndex levelIndex animationSpeedScale animationFps directionList
    jregisterLevel header_ this
    pure this

initFields_ :: GDContent -> IO ()
initFields_ this = do
    jset this.directionList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDContent
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDContent -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        projectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getString jsonObject (jget (projectStrings).tILEMAP_JSON_FILE))
        jset (this).tilemapJsonFile (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (projectStrings).tILESET_JSON_FILE))
        jset (this).tilesetJsonFile (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (projectStrings).tILEMAP_ATLAS_IMAGE))
        jset (this).tilemapAtlasImage (assignedValue)
        assignedValue <- (JSONObject.getString jsonObject (jget (projectStrings).dISPLAY_MODE))
        jset (this).displayMode (assignedValue)
        assignedValue <- (JSONObject.getInt jsonObject (jget (projectStrings).lAYER_INDEX))
        jset (this).layerIndex (assignedValue)
        levelIndex <- newIORef =<< jpure (0 :: Int)
        (JSONObject.has jsonObject (jget (projectStrings).lEVEL_INDEX)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            assignedValue <- (JSONObject.getInt jsonObject (jget (projectStrings).lEVEL_INDEX))
            jset levelIndex (assignedValue)
        jset (this).levelIndex ((jget levelIndex))
        hoisted_N66528 <- (JSONObject.getDouble jsonObject (jget (projectStrings).aNIMATION_SPEED_SCALE))
        jset (this).animationSpeedScale ((Prelude.realToFrac (hoisted_N66528) :: Double))
        hoisted_N66602 <- (JSONObject.getDouble jsonObject (jget (projectStrings).aNIMATION_FPS))
        jset (this).animationFps ((Prelude.realToFrac (hoisted_N66602) :: Double))
        pure ()


