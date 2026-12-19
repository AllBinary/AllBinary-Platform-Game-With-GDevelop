{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDIdeLayout where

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
import qualified GDEditorSettings -- same package or java.lang
import qualified GDProjectStrings -- same package or java.lang
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDIdeLayout = GDIdeLayout
    { header_ :: JavaHeader
    , editorSettings :: IORef (GDEditorSettings.GDEditorSettings)
    , objectsGroups :: IORef (JSONArray.JSONArray)
    }

instance JavaNull GDIdeLayout where
    javaNull = javaNullRecord "GDIdeLayout"

instance JavaEquals GDIdeLayout where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDIdeLayout where
    (==) = jrecordEquals

instance JavaObjectClass GDIdeLayout where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDIdeLayout"

instance (a ~ (GDEditorSettings.GDEditorSettings)) => JavaFieldOf.JFieldOf "editorSettings" GDIdeLayout a where
    jfieldOf object = object.editorSettings

instance (a ~ (JSONArray.JSONArray)) => JavaFieldOf.JFieldOf "objectsGroups" GDIdeLayout a where
    jfieldOf object = object.objectsGroups

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDIdeLayout
newRecord_ = do
    header_ <- newJavaHeader
    editorSettings <- newIORef javaNull
    objectsGroups <- newIORef javaNull
    let this = GDIdeLayout header_ editorSettings objectsGroups
    jregisterLevel header_ this
    pure this

initFields_ :: GDIdeLayout -> IO ()
initFields_ this = do
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDIdeLayout
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDIdeLayout -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        assignedValue <- (GDEditorSettings.new_1 (jio (JSONObject.getJSONObject jsonObject (jget (gdProjectStrings).eDITOR_SETTINGS))))
        jset (this).editorSettings (assignedValue)
        assignedValue <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).oBJECT_GROUPS))
        jset (this).objectsGroups (assignedValue)
        pure ()


