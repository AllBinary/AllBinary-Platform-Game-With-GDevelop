{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDProject where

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
import qualified GDIde -- same package or java.lang
import qualified GDResourcesManager -- same package or java.lang
import qualified GDProjectStrings -- same package or java.lang
import qualified GDObjectFactory -- same package or java.lang
import qualified GDVariable -- same package or java.lang
import qualified GDLayout -- same package or java.lang
import qualified GDExternalLayout -- same package or java.lang
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified RectangleFactory -- org.allbinary.graphics.RectangleFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONException -- org.json.JSONException
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDProject = GDProject
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , lOAD :: IORef (String)
    , oBJECTS :: IORef (String)
    , vARIABLES :: IORef (String)
    , lAYOUTS :: IORef (String)
    , eXTERNAL_LAYOUT :: IORef (String)
    , gdIde :: IORef (GDIde.GDIde)
    , packageName :: IORef (String)
    , name :: IORef (String)
    , version :: IORef (String)
    , gameResolutionSize :: IORef (Rectangle.Rectangle)
    , maxFPS :: IORef (Int)
    , minFPS :: IORef (Int)
    , verticalSyncActivatedByDefault :: IORef (Bool)
    , scaleMode :: IORef (String)
    , adaptGameResolutionAtRuntime :: IORef (Bool)
    , sizeOnStartupMode :: IORef (String)
    , projectUuid :: IORef (String)
    , resourcesManager :: IORef (GDResourcesManager.GDResourcesManager)
    , objectList :: IORef (BasicArrayList.BasicArrayList)
    , variableList :: IORef (BasicArrayList.BasicArrayList)
    , layoutList :: IORef (BasicArrayList.BasicArrayList)
    , externalLayoutList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDProject where
    javaNull = javaNullRecord "GDProject"

instance JavaEquals GDProject where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDProject where
    (==) = jrecordEquals

instance JavaObjectClass GDProject where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDProject"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDProject a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOAD" GDProject a where
    jfieldOf object = object.lOAD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECTS" GDProject a where
    jfieldOf object = object.oBJECTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vARIABLES" GDProject a where
    jfieldOf object = object.vARIABLES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lAYOUTS" GDProject a where
    jfieldOf object = object.lAYOUTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eXTERNAL_LAYOUT" GDProject a where
    jfieldOf object = object.eXTERNAL_LAYOUT

instance (a ~ (GDIde.GDIde)) => JavaFieldOf.JFieldOf "gdIde" GDProject a where
    jfieldOf object = object.gdIde

instance (a ~ (String)) => JavaFieldOf.JFieldOf "packageName" GDProject a where
    jfieldOf object = object.packageName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDProject a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "version" GDProject a where
    jfieldOf object = object.version

instance (a ~ (Rectangle.Rectangle)) => JavaFieldOf.JFieldOf "gameResolutionSize" GDProject a where
    jfieldOf object = object.gameResolutionSize

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "maxFPS" GDProject a where
    jfieldOf object = object.maxFPS

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "minFPS" GDProject a where
    jfieldOf object = object.minFPS

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "verticalSyncActivatedByDefault" GDProject a where
    jfieldOf object = object.verticalSyncActivatedByDefault

instance (a ~ (String)) => JavaFieldOf.JFieldOf "scaleMode" GDProject a where
    jfieldOf object = object.scaleMode

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "adaptGameResolutionAtRuntime" GDProject a where
    jfieldOf object = object.adaptGameResolutionAtRuntime

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sizeOnStartupMode" GDProject a where
    jfieldOf object = object.sizeOnStartupMode

instance (a ~ (String)) => JavaFieldOf.JFieldOf "projectUuid" GDProject a where
    jfieldOf object = object.projectUuid

instance (a ~ (GDResourcesManager.GDResourcesManager)) => JavaFieldOf.JFieldOf "resourcesManager" GDProject a where
    jfieldOf object = object.resourcesManager

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "objectList" GDProject a where
    jfieldOf object = object.objectList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "variableList" GDProject a where
    jfieldOf object = object.variableList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "layoutList" GDProject a where
    jfieldOf object = object.layoutList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "externalLayoutList" GDProject a where
    jfieldOf object = object.externalLayoutList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDProject
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    lOAD <- newIORef ""
    oBJECTS <- newIORef ""
    vARIABLES <- newIORef ""
    lAYOUTS <- newIORef ""
    eXTERNAL_LAYOUT <- newIORef ""
    gdIde <- newIORef javaNull
    packageName <- newIORef ""
    name <- newIORef ""
    version <- newIORef ""
    gameResolutionSize <- newIORef javaNull
    maxFPS <- newIORef 0
    minFPS <- newIORef 0
    verticalSyncActivatedByDefault <- newIORef False
    scaleMode <- newIORef ""
    adaptGameResolutionAtRuntime <- newIORef False
    sizeOnStartupMode <- newIORef ""
    projectUuid <- newIORef ""
    resourcesManager <- newIORef javaNull
    objectList <- newIORef javaNull
    variableList <- newIORef javaNull
    layoutList <- newIORef javaNull
    externalLayoutList <- newIORef javaNull
    let this = GDProject header_ logUtil lOAD oBJECTS vARIABLES lAYOUTS eXTERNAL_LAYOUT gdIde packageName name version gameResolutionSize maxFPS minFPS verticalSyncActivatedByDefault scaleMode adaptGameResolutionAtRuntime sizeOnStartupMode projectUuid resourcesManager objectList variableList layoutList externalLayoutList
    jregisterLevel header_ this
    jregisterMethod header_ "load" (\() -> load_impl this)
    pure this

initFields_ :: GDProject -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.lOAD ("load")
    jset this.oBJECTS ("GDObjects: ")
    jset this.vARIABLES ("GDVariables: ")
    jset this.lAYOUTS ("GDLayouts: ")
    jset this.eXTERNAL_LAYOUT ("GDExternalLayouts: ")
    jset this.gdIde =<< (GDIde.new_)
    jset this.packageName ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.name ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.version ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.gameResolutionSize (RectangleFactory.sINGLETON)
    jset this.scaleMode ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.sizeOnStartupMode ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.projectUuid ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    jset this.resourcesManager (GDResourcesManager.nULL_GDRESOURCEMANAGER)
    jset this.objectList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.variableList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.layoutList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.externalLayoutList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_ :: IO GDProject
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDProject -> IO ()
init_ this = do
    initFields_ this


-- throws JSONException
load :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> IO (())
load object_ a1 = jmethod object_ "load" (\() -> (load_impl (javaCast object_ :: GDProject))) () a1

load_super :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> IO (())
load_super object_ a1 = (load_impl (javaCast object_ :: GDProject)) a1

load_impl :: GDProject -> JSONObject.JSONObject -> IO (())
load_impl this gameAsConfiguration = do
        gdProjectStrings <- (GDProjectStrings.getInstance)
        Control.Monad.void (GDIde.load ((jget (this).gdIde)) gameAsConfiguration)
        properties <- (JSONObject.getJSONObject gameAsConfiguration (jget (gdProjectStrings).pROPERTIES))
        assignedValue <- (JSONObject.getString properties (jget (gdProjectStrings).pACKAGE_NAME))
        jset (this).packageName (assignedValue)
        assignedValue <- (JSONObject.getString properties (jget (gdProjectStrings).nAME))
        jset (this).name (assignedValue)
        assignedValue <- (JSONObject.getString properties (jget (gdProjectStrings).vERSION))
        jset (this).version (assignedValue)
        width <- (JSONObject.getInt properties (jget (gdProjectStrings).wINDOW_WIDTH))
        height <- (JSONObject.getInt properties (jget (gdProjectStrings).wINDOW_HEIGHT))
        hoisted_N67321 <- (PointFactory.getInstance)
        assignedValue <- (Rectangle.new_3 (jget (hoisted_N67321).zERO_ZERO) width height)
        jset (this).gameResolutionSize (assignedValue)
        assignedValue <- (JSONObject.getInt properties (jget (gdProjectStrings).mAX_FPS))
        jset (this).maxFPS (assignedValue)
        assignedValue <- (JSONObject.getInt properties (jget (gdProjectStrings).mIN_FPS))
        jset (this).minFPS (assignedValue)
        assignedValue <- (JSONObject.getBoolean properties (jget (gdProjectStrings).vERTICAL_SYNC))
        jset (this).verticalSyncActivatedByDefault (assignedValue)
        assignedValue <- (JSONObject.getString properties (jget (gdProjectStrings).sCALE_MODE))
        jset (this).scaleMode (assignedValue)
        hoisted_N67600 <- (JSONObject.has properties (jget (gdProjectStrings).aDAPT_GAME_RESOLUTION_AT_RUNTIME))
        jset (this).adaptGameResolutionAtRuntime ((hoisted_N67600 && (jio (JSONObject.getBoolean properties (jget (gdProjectStrings).aDAPT_GAME_RESOLUTION_AT_RUNTIME)))))
        assignedValue <- (JSONObject.getString properties (jget (gdProjectStrings).sIZE_ON_STARTUP_MODE))
        jset (this).sizeOnStartupMode (assignedValue)
        hoisted_N67749 <- (JSONObject.has properties (jget (gdProjectStrings).pROJECT_UUID))
        jset (this).projectUuid (jforceString ((if hoisted_N67749 then (jio (JSONObject.getString properties (jget (gdProjectStrings).pROJECT_UUID))) else (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))))
        resourceJSONObject <- (JSONObject.getJSONObject gameAsConfiguration (jget (gdProjectStrings).rESOURCES))
        assignedValue <- (GDResourcesManager.new_1 resourceJSONObject)
        jset (this).resourcesManager (assignedValue)
        objectFactory <- (GDObjectFactory.getInstance)
        objectJSONArray <- (JSONObject.getJSONArray gameAsConfiguration (jget (gdProjectStrings).oBJECTS))
        size <- newIORef =<< (JSONArray.length objectJSONArray)
        objectJSONObject <- newIORef =<< jpure (javaNull)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject objectJSONArray index)
            jset objectJSONObject (assignedValue)
            hoisted_N68218 <- (GDObjectFactory.create objectFactory (jget objectJSONObject))
            Control.Monad.void (BasicArrayList.add ((jget (this).objectList)) (hoisted_N68218))
        hoisted_N68352 <- (BasicArrayList.size ((jget (this).objectList)))
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jconcatStrings [((jget (this).oBJECTS)), (javaToString hoisted_N68352)]) this (jget (this).lOAD))
        variableJSONArray <- (JSONObject.getJSONArray gameAsConfiguration (jget (gdProjectStrings).vARIABLES))
        assignedValue <- (JSONArray.length variableJSONArray)
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N68535 <- (JSONArray.getJSONObject variableJSONArray index)
            hoisted_N68522 <- (GDVariable.new_1 (hoisted_N68535))
            Control.Monad.void (BasicArrayList.add ((jget (this).variableList)) (hoisted_N68522))
        hoisted_N68671 <- (BasicArrayList.size ((jget (this).variableList)))
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jconcatStrings [((jget (this).vARIABLES)), (javaToString hoisted_N68671)]) this (jget (this).lOAD))
        layoutsJSONArray <- (JSONObject.getJSONArray gameAsConfiguration (jget (gdProjectStrings).lAYOUTS))
        assignedValue <- (JSONArray.length layoutsJSONArray)
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject layoutsJSONArray index)
            jset objectJSONObject (assignedValue)
            hoisted_N68885 <- (GDLayout.new_1 (jget objectJSONObject))
            Control.Monad.void (BasicArrayList.add ((jget (this).layoutList)) (hoisted_N68885))
        hoisted_N69015 <- (BasicArrayList.size ((jget (this).layoutList)))
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jconcatStrings [((jget (this).lAYOUTS)), (javaToString hoisted_N69015)]) this (jget (this).lOAD))
        externalLayoutsJSONArray <- (JSONObject.getJSONArray gameAsConfiguration (jget (gdProjectStrings).eXTERNAL_LAYOUTS))
        assignedValue <- (JSONArray.length externalLayoutsJSONArray)
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (JSONArray.getJSONObject externalLayoutsJSONArray index)
            jset objectJSONObject (assignedValue)
            hoisted_N69229 <- (GDExternalLayout.new_1 (jget objectJSONObject))
            Control.Monad.void (BasicArrayList.add ((jget (this).externalLayoutList)) (hoisted_N69229))
        hoisted_N69359 <- (BasicArrayList.size ((jget (this).externalLayoutList)))
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jconcatStrings [((jget (this).eXTERNAL_LAYOUT)), (javaToString hoisted_N69359)]) this (jget (this).lOAD))
        pure ()


