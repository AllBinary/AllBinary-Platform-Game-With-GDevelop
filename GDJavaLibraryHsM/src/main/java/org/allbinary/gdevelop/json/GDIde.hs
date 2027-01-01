{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDIde where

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
import qualified GDProjectStrings -- same package or java.lang
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified JSONArray -- org.json.JSONArray
import qualified JSONException -- org.json.JSONException
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDIde = GDIde
    { header_ :: JavaHeader
    , major :: IORef (Int)
    , minor :: IORef (Int)
    , build :: IORef (Int)
    , revision :: IORef (Int)
    , author :: IORef (String)
    , packageName :: IORef (String)
    , orientation :: IORef (String)
    , folderProject :: IORef (Bool)
    , latestCompilationDirectory :: IORef (String)
    , platformSpecificAssets :: IORef (JSONObject.JSONObject)
    , loadingScreen :: IORef (JSONObject.JSONObject)
    , extensionProperties :: IORef (JSONArray.JSONArray)
    , currentPlatformName :: IORef (String)
    , platforms :: IORef (JSONArray.JSONArray)
    , objectsGroups :: IORef (JSONArray.JSONArray)
    , externalEvents :: IORef (JSONArray.JSONArray)
    , eventsFunctionsExtensions :: IORef (JSONArray.JSONArray)
    }

instance JavaNull GDIde where
    javaNull = javaNullRecord "GDIde"

instance JavaEquals GDIde where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDIde where
    (==) = jrecordEquals

instance JavaObjectClass GDIde where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDIde"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "major" GDIde a where
    jfieldOf object = object.major

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "minor" GDIde a where
    jfieldOf object = object.minor

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "build" GDIde a where
    jfieldOf object = object.build

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "revision" GDIde a where
    jfieldOf object = object.revision

instance (a ~ (String)) => JavaFieldOf.JFieldOf "author" GDIde a where
    jfieldOf object = object.author

instance (a ~ (String)) => JavaFieldOf.JFieldOf "packageName" GDIde a where
    jfieldOf object = object.packageName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "orientation" GDIde a where
    jfieldOf object = object.orientation

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "folderProject" GDIde a where
    jfieldOf object = object.folderProject

instance (a ~ (String)) => JavaFieldOf.JFieldOf "latestCompilationDirectory" GDIde a where
    jfieldOf object = object.latestCompilationDirectory

instance (a ~ (JSONObject.JSONObject)) => JavaFieldOf.JFieldOf "platformSpecificAssets" GDIde a where
    jfieldOf object = object.platformSpecificAssets

instance (a ~ (JSONObject.JSONObject)) => JavaFieldOf.JFieldOf "loadingScreen" GDIde a where
    jfieldOf object = object.loadingScreen

instance (a ~ (JSONArray.JSONArray)) => JavaFieldOf.JFieldOf "extensionProperties" GDIde a where
    jfieldOf object = object.extensionProperties

instance (a ~ (String)) => JavaFieldOf.JFieldOf "currentPlatformName" GDIde a where
    jfieldOf object = object.currentPlatformName

instance (a ~ (JSONArray.JSONArray)) => JavaFieldOf.JFieldOf "platforms" GDIde a where
    jfieldOf object = object.platforms

instance (a ~ (JSONArray.JSONArray)) => JavaFieldOf.JFieldOf "objectsGroups" GDIde a where
    jfieldOf object = object.objectsGroups

instance (a ~ (JSONArray.JSONArray)) => JavaFieldOf.JFieldOf "externalEvents" GDIde a where
    jfieldOf object = object.externalEvents

instance (a ~ (JSONArray.JSONArray)) => JavaFieldOf.JFieldOf "eventsFunctionsExtensions" GDIde a where
    jfieldOf object = object.eventsFunctionsExtensions

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDIde
newRecord_ = do
    header_ <- newJavaHeader
    major <- newIORef 0
    minor <- newIORef 0
    build <- newIORef 0
    revision <- newIORef 0
    author <- newIORef ""
    packageName <- newIORef ""
    orientation <- newIORef ""
    folderProject <- newIORef False
    latestCompilationDirectory <- newIORef ""
    platformSpecificAssets <- newIORef javaNull
    loadingScreen <- newIORef javaNull
    extensionProperties <- newIORef javaNull
    currentPlatformName <- newIORef ""
    platforms <- newIORef javaNull
    objectsGroups <- newIORef javaNull
    externalEvents <- newIORef javaNull
    eventsFunctionsExtensions <- newIORef javaNull
    let this = GDIde header_ major minor build revision author packageName orientation folderProject latestCompilationDirectory platformSpecificAssets loadingScreen extensionProperties currentPlatformName platforms objectsGroups externalEvents eventsFunctionsExtensions
    jregisterLevel header_ this
    jregisterMethod header_ "load" (\() -> load_impl this)
    pure this

initFields_ :: GDIde -> IO ()
initFields_ this = do
    jset this.author ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.packageName ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.orientation ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.latestCompilationDirectory ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.platformSpecificAssets (JSONObject.nULL_JSONOBJECT)
    jset this.loadingScreen (JSONObject.nULL_JSONOBJECT)
    jset this.extensionProperties (JSONArray.nULL_JSONARRAY)
    jset this.currentPlatformName ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.platforms (JSONArray.nULL_JSONARRAY)
    jset this.objectsGroups (JSONArray.nULL_JSONARRAY)
    jset this.externalEvents (JSONArray.nULL_JSONARRAY)
    jset this.eventsFunctionsExtensions (JSONArray.nULL_JSONARRAY)
    pure ()

new_ :: IO GDIde
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDIde -> IO ()
init_ this = do
    initFields_ this


-- throws JSONException
load :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> IO (())
load object_ a1 = jmethod object_ "load" (\() -> (load_impl (javaCast object_ :: GDIde))) () a1

load_super :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> IO (())
load_super object_ a1 = (load_impl (javaCast object_ :: GDIde)) a1

load_impl :: GDIde -> JSONObject.JSONObject -> IO (())
load_impl this gameAsConfiguration = do
        gdProjectStrings <- (GDProjectStrings.getInstance)
        versionJSONObject <- (JSONObject.getJSONObject gameAsConfiguration (jget (gdProjectStrings).gD_VERSION))
        assignedValue <- (JSONObject.getInt versionJSONObject (jget (gdProjectStrings).mAJOR))
        jset (this).major (assignedValue)
        assignedValue <- (JSONObject.getInt versionJSONObject (jget (gdProjectStrings).mINOR))
        jset (this).minor (assignedValue)
        assignedValue <- (JSONObject.getInt versionJSONObject (jget (gdProjectStrings).bUILD))
        jset (this).build (assignedValue)
        assignedValue <- (JSONObject.getInt versionJSONObject (jget (gdProjectStrings).rEVISION))
        jset (this).revision (assignedValue)
        propertiesJSONObject <- (JSONObject.getJSONObject gameAsConfiguration (jget (gdProjectStrings).pROPERTIES))
        assignedValue <- (JSONObject.getString propertiesJSONObject (jget (gdProjectStrings).aUTHOR))
        jset (this).author (assignedValue)
        assignedValue <- (JSONObject.getString propertiesJSONObject (jget (gdProjectStrings).pACKAGE_NAME))
        jset (this).packageName (assignedValue)
        assignedValue <- (JSONObject.getString propertiesJSONObject (jget (gdProjectStrings).oRIENTATION))
        jset (this).orientation (assignedValue)
        assignedValue <- (JSONObject.getBoolean propertiesJSONObject (jget (gdProjectStrings).fOLDER_PROJECT))
        jset (this).folderProject (assignedValue)
        assignedValue <- (JSONObject.getString propertiesJSONObject (jget (gdProjectStrings).lATEST_COMPILATION_DIRECTORY))
        jset (this).latestCompilationDirectory (assignedValue)
        assignedValue <- (JSONObject.getJSONObject propertiesJSONObject (jget (gdProjectStrings).pLATFORM_SPECIFIC_ASSETS))
        jset (this).platformSpecificAssets (assignedValue)
        assignedValue <- (JSONObject.getJSONObject propertiesJSONObject (jget (gdProjectStrings).lOADING_SCREEN))
        jset (this).loadingScreen (assignedValue)
        hoisted_N67225 <- (JSONObject.has propertiesJSONObject (jget (gdProjectStrings).eXTENSION_PROPERTIES))
        jset (this).extensionProperties ((if hoisted_N67225 then (jio (JSONObject.getJSONArray propertiesJSONObject (jget (gdProjectStrings).eXTENSION_PROPERTIES))) else JSONArray.nULL_JSONARRAY))
        assignedValue <- (JSONObject.getString propertiesJSONObject (jget (gdProjectStrings).cURRENT_PLATFORM))
        jset (this).currentPlatformName (assignedValue)
        assignedValue <- (JSONObject.getJSONArray propertiesJSONObject (jget (gdProjectStrings).pLATFORMS))
        jset (this).platforms (assignedValue)
        assignedValue <- (JSONObject.getJSONArray gameAsConfiguration (jget (gdProjectStrings).oBJECT_GROUPS))
        jset (this).objectsGroups (assignedValue)
        assignedValue <- (JSONObject.getJSONArray gameAsConfiguration (jget (gdProjectStrings).eXTERNAL_EVENTS))
        jset (this).externalEvents (assignedValue)
        assignedValue <- (JSONObject.getJSONArray gameAsConfiguration (jget (gdProjectStrings).eVENTS_FUNCTIONS_EXTENSIONS))
        jset (this).eventsFunctionsExtensions (assignedValue)
        pure ()


