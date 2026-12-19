{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
module GDSpriteObject (module GDSpriteObject, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, animationList)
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
import qualified GDAnimation -- same package or java.lang
import qualified GDObject -- org.allbinary.gdevelop.json.GDObject
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDSpriteObject = GDSpriteObject
    { header_ :: JavaHeader
    , base :: GDObject.GDObject
    , animationList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDSpriteObject where
    javaNull = javaNullRecord "GDSpriteObject"

instance JavaEquals GDSpriteObject where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSpriteObject where
    (==) = jrecordEquals

instance JavaObjectClass GDSpriteObject where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a => JavaFieldOf.JFieldOf n GDSpriteObject a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "animationList" GDSpriteObject a where
    jfieldOf object = object.animationList

newRecord_ :: IO GDSpriteObject
newRecord_ = do
    base <- GDObject.newRecord_
    let header_ = base.header_
    animationList <- newIORef javaNull
    let this = GDSpriteObject header_ base animationList
    jregisterLevel header_ this
    pure this

initFields_ :: GDSpriteObject -> IO ()
initFields_ this = do
    jset this.animationList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_2 :: String -> JSONObject.JSONObject -> IO GDSpriteObject
new_2 type_ jsonObject = do
    this <- newRecord_
    init_2 this type_ jsonObject
    pure this

init_2 :: GDSpriteObject -> String -> JSONObject.JSONObject -> IO ()
init_2 this type_ jsonObject = do
        GDObject.init_2 this.base (type_) (jsonObject)
        initFields_ this
        pure () -- super(...) is in the record above
        projectStrings <- (GDProjectStrings.getInstance)
        jsonArray <- (JSONObject.getJSONArray jsonObject (jget (projectStrings).aNIMATIONS))
        size <- (JSONArray.length jsonArray)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.add ((jget (this).animationList)) (jio (GDAnimation.new_1 (jio (JSONArray.getJSONObject jsonArray index)))))
        pure ()


