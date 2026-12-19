{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
module GDDirection where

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
import qualified GDSprite -- same package or java.lang
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDDirection = GDDirection
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , looping :: IORef (Bool)
    , timeBetweenFrames :: IORef (Int)
    , spriteList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDDirection where
    javaNull = javaNullRecord "GDDirection"

instance JavaEquals GDDirection where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDDirection where
    (==) = jrecordEquals

instance JavaObjectClass GDDirection where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDDirection a where
    jfieldOf object = object.logUtil

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "looping" GDDirection a where
    jfieldOf object = object.looping

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "timeBetweenFrames" GDDirection a where
    jfieldOf object = object.timeBetweenFrames

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "spriteList" GDDirection a where
    jfieldOf object = object.spriteList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDDirection
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    looping <- newIORef False
    timeBetweenFrames <- newIORef 0
    spriteList <- newIORef javaNull
    let this = GDDirection header_ logUtil looping timeBetweenFrames spriteList
    jregisterLevel header_ this
    pure this

initFields_ :: GDDirection -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.spriteList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDDirection
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDDirection -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        projectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (JSONObject.getBoolean jsonObject (jget (projectStrings).lOOPING))
        jset (this).looping (assignedValue)
        assignedValue <- (JSONObject.getInt jsonObject (jget (projectStrings).tIME_BETWEEN_FRAMES))
        jset (this).timeBetweenFrames (assignedValue)
        jsonArray <- (JSONObject.getJSONArray jsonObject (jget (projectStrings).sPRITES))
        size <- (JSONArray.length jsonArray)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.add ((jget (this).spriteList)) (jio (GDSprite.new_1 (jio (JSONArray.getJSONObject jsonArray index)))))
        pure ()


