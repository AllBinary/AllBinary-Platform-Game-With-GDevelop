{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDSceneSave where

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
import qualified JavaForEach
import qualified Profiles -- same package or java.lang
import qualified GDExtensionObjectList -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Definition -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified GDPhysicsWorld -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject

default (Int, Int64, Double)

data GDSceneSave = GDSceneSave
    { header_ :: JavaHeader
    , settings :: IORef (HashMap.HashMap)
    , saveFrame :: IORef (Int64)
    , loadFrame :: IORef (Int64)
    , lastSave :: IORef (Int64)
    , lastLoad :: IORef (Int64)
    , saved :: IORef (Bool)
    , loaded :: IORef (Bool)
    }

instance JavaNull GDSceneSave where
    javaNull = javaNullRecord "GDSceneSave"

instance JavaEquals GDSceneSave where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSceneSave where
    (==) = jrecordEquals

instance JavaObjectClass GDSceneSave where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDSceneSave"

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "settings" GDSceneSave a where
    jfieldOf object = object.settings

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "saveFrame" GDSceneSave a where
    jfieldOf object = object.saveFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "loadFrame" GDSceneSave a where
    jfieldOf object = object.loadFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "lastSave" GDSceneSave a where
    jfieldOf object = object.lastSave

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "lastLoad" GDSceneSave a where
    jfieldOf object = object.lastLoad

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "saved" GDSceneSave a where
    jfieldOf object = object.saved

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "loaded" GDSceneSave a where
    jfieldOf object = object.loaded

dEFAULT :: String
dEFAULT = "default"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDSceneSave
newRecord_ = do
    header_ <- newJavaHeader
    settings <- newIORef javaNull
    saveFrame <- newIORef 0
    loadFrame <- newIORef 0
    lastSave <- newIORef 0
    lastLoad <- newIORef 0
    saved <- newIORef False
    loaded <- newIORef False
    let this = GDSceneSave header_ settings saveFrame loadFrame lastSave lastLoad saved loaded
    jregisterLevel header_ this
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    jregisterMethod header_ "configure" (\() -> configure_impl this)
    jregisterMethod header_ "completed" (\() -> completed_impl this)
    jregisterMethod header_ "elapsed" (\() -> elapsed_impl this)
    jregisterMethod header_ "allowed" (\() -> allowed_impl this)
    jregisterMethod header_ "variables" (\() -> variables_impl this)
    jregisterMethod header_ "run" (\() -> run_impl this)
    pure this

initFields_ :: GDSceneSave -> IO ()
initFields_ this = do
    jset this.settings =<< (HashMap.new_)
    jset this.saveFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.loadFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.lastSave ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.lastLoad ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    pure ()

new_ :: IO GDSceneSave
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDSceneSave -> IO ()
init_ this = do
    initFields_ this


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: GDSceneSave))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: GDSceneSave))

clear_impl :: GDSceneSave -> IO (())
clear_impl this = do
        jset (this).saveFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).loadFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).lastSave ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).lastLoad ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        Control.Monad.void (HashMap.clear ((jget (this).settings)))
        pure ()


configure :: (JavaObjectClass this_) => this_ -> String -> Bool -> String -> IO (())
configure object_ a1 a2 a3 = jmethod object_ "configure" (\() -> (configure_impl (javaCast object_ :: GDSceneSave))) () a1 a2 a3

configure_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> String -> IO (())
configure_super object_ a1 a2 a3 = (configure_impl (javaCast object_ :: GDSceneSave)) a1 a2 a3

configure_impl :: GDSceneSave -> String -> Bool -> String -> IO (())
configure_impl this !name !standard !profiles = do
        hoisted_N67777 <- (Profiles.new_2 standard profiles)
        Control.Monad.void (HashMap.put ((jget (this).settings)) name (hoisted_N67777))
        pure ()


completed :: (JavaObjectClass this_) => this_ -> Bool -> Bool -> Int64 -> IO (Bool)
completed object_ a1 a2 a3 = jmethod object_ "completed" (\() -> (completed_impl (javaCast object_ :: GDSceneSave))) () a1 a2 a3

completed_super :: (JavaObjectClass this_) => this_ -> Bool -> Bool -> Int64 -> IO (Bool)
completed_super object_ a1 a2 a3 = (completed_impl (javaCast object_ :: GDSceneSave)) a1 a2 a3

completed_impl :: GDSceneSave -> Bool -> Bool -> Int64 -> IO (Bool)
completed_impl this !save !success !frame = do
        jpure ((if save then (((jget (this).saveFrame) == frame) && ((jget (this).saved) == success)) else (((jget (this).loadFrame) == frame) && ((jget (this).loaded) == success))))


elapsed :: (JavaObjectClass this_) => this_ -> Bool -> Int64 -> IO (Double)
elapsed object_ a1 a2 = jmethod object_ "elapsed" (\() -> (elapsed_impl (javaCast object_ :: GDSceneSave))) () a1 a2

elapsed_super :: (JavaObjectClass this_) => this_ -> Bool -> Int64 -> IO (Double)
elapsed_super object_ a1 a2 = (elapsed_impl (javaCast object_ :: GDSceneSave)) a1 a2

elapsed_impl :: GDSceneSave -> Bool -> Int64 -> IO (Double)
elapsed_impl this !save !now = do
        then_ <- jpure ((if save then (jget (this).lastSave) else (jget (this).lastLoad)))
        jpure ((if (then_ < ((0 :: Int64))) then (Prelude.fromIntegral ((Prelude.negate 1) :: Int)) else (((Prelude.fromIntegral ((now - then_)))) * 0.001)))


allowed :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
allowed object_ a1 a2 = jmethod object_ "allowed" (\() -> (allowed_impl (javaCast object_ :: GDSceneSave))) () a1 a2

allowed_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
allowed_super object_ a1 a2 = (allowed_impl (javaCast object_ :: GDSceneSave)) a1 a2

allowed_impl :: GDSceneSave -> String -> String -> IO (Bool)
allowed_impl this !variable !profile = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).settings)) variable) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N68432 <- (HashMap.get ((jget (this).settings)) variable)
            javaReturn =<< (Profiles.allows (((javaCast hoisted_N68432 :: Profiles.Profiles))) profile)
        jpure (((Prelude.null profile) || (GDSceneSave.dEFAULT == profile)))


-- throws Exception
variables :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GDInstructionVariables.GDInstructionVariables -> o2 -> ArrayList.ArrayList -> String -> JSONObject.JSONObject -> Bool -> IO (())
variables object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "variables" (\() -> (variables_impl (javaCast object_ :: GDSceneSave))) () a1 (jtoObject a2) a3 a4 a5 a6

variables_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GDInstructionVariables.GDInstructionVariables -> o2 -> ArrayList.ArrayList -> String -> JSONObject.JSONObject -> Bool -> IO (())
variables_super object_ a1 a2 a3 a4 a5 a6 = (variables_impl (javaCast object_ :: GDSceneSave)) a1 (jtoObject a2) a3 a4 a5 a6

variables_impl :: GDSceneSave -> GDInstructionVariables.GDInstructionVariables -> JavaObject -> ArrayList.ArrayList -> String -> JSONObject.JSONObject -> Bool -> IO (())
variables_impl this vars scopeObject_ names !profile data_ !save = do
        let scope = jtoObject scopeObject_
        jpure (names) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: String) >>= \name -> javaIteration (pure ()) $ do
            (GDSceneSave.allowed this (jget name) profile) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                throwIO JavaContinue
            if save then do
                value <- (GDInstructionVariables.get vars scope (jget name))
                when (((javaInstanceOf value "Number") || (javaInstanceOf value "String")) || (javaInstanceOf value "Boolean")) $ do
                    Control.Monad.void (JSONObject.put data_ (jget name) value)
            else (JSONObject.has data_ (jget name)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                hoisted_N68803 <- (JSONObject.get data_ (jget name))
                Control.Monad.void (GDInstructionVariables.set vars scope (jget name) (hoisted_N68803))
        pure ()


-- throws Exception
capture :: GDExtensionObjectList.GDExtensionObjectList -> IO (JSONArray.JSONArray)
capture factory = do
        records <- (JSONArray.new_)
        forM_ [0 .. (jio (BasicArrayList.size ((jget (factory).instances)))) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N69379 <- (BasicArrayList.get ((jget (factory).instances)) i)
            layer <- jpure ((javaCast hoisted_N69379 :: GDGameLayer.GDGameLayer))
            (GDGameLayer.isDestroyed layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            anyType <- jpure ((jget (layer).gdObject))
            row <- (JSONObject.new_)
            hoisted_N69614 <- (GDObject.x anyType)
            Control.Monad.void (JSONObject.put row "x" (hoisted_N69614))
            hoisted_N69667 <- (GDObject.y anyType)
            Control.Monad.void (JSONObject.put row "y" (hoisted_N69667))
            hoisted_N69724 <- (GDObject.angle_j0 anyType)
            Control.Monad.void (JSONObject.put row "angle" (Prelude.fromIntegral (Prelude.fromIntegral hoisted_N69724 :: Int)))
            Control.Monad.void (JSONObject.put row "animation" (jget (anyType).animation))
            Control.Monad.void (JSONObject.put row "z" (jget (anyType).zOrder))
            Control.Monad.void (JSONObject.put row "layer" (jget (anyType).gdLayerName))
            hoisted_N69945 <- (GDGameLayer.isVisible layer)
            Control.Monad.void (JSONObject.put row "visible" (hoisted_N69945))
            Control.Monad.void (JSONArray.put_j1 records row)
        jpure (records)


-- throws Exception
restore :: GDInstructionState.GDInstructionState -> GDExtensionObjectList.GDExtensionObjectList -> JSONArray.JSONArray -> IO (())
restore state factory records = do
        forM_ [(jint ((jio (BasicArrayList.size ((jget (factory).instances)))) - 1)), (jint ((jio (BasicArrayList.size ((jget (factory).instances)))) - 1)) + (-1) .. (jio (JSONArray.length records))] $ \i -> javaIteration (pure ()) $ do
            hoisted_N70212 <- (BasicArrayList.get ((jget (factory).instances)) i)
            Control.Monad.void (GDGameLayer.setDestroyed (((javaCast hoisted_N70212 :: GDGameLayer.GDGameLayer))) True)
        forM_ [0 .. (jio (JSONArray.length records)) - 1] $ \i -> javaIteration (pure ()) $ do
            row <- (JSONArray.getJSONObject records i)
            x <- (JSONObject.getInt row "x")
            y <- (JSONObject.getInt row "y")
            layerName <- (JSONObject.getString row "layer")
            hoisted_N70683 <- (BasicArrayList.size ((jget (factory).instances)))
            layer <- jpure ((if (i < hoisted_N70683) then (javaCast (jio (BasicArrayList.get ((jget (factory).instances)) i)) :: GDGameLayer.GDGameLayer) else (javaCast (jio (GDExtensionObjectList.create factory state x y layerName)) :: GDGameLayer.GDGameLayer)))
            anyType <- jpure ((jget (layer).gdObject))
            jset (anyType).gdLayerName (jforceString (layerName))
            assignedValue <- (JSONObject.getInt row "z")
            jset (anyType).zOrder (assignedValue)
            Control.Monad.void (GDGameLayer.setPosition layer x y (jget (anyType).zOrder))
            Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
            (GDObject.setAnimationByIndex anyType (jio (JSONObject.getInt row "animation"))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDGameLayer.resetAnimation layer)
            hoisted_N71216 <- (JSONObject.getInt row "angle")
            Control.Monad.void (GDObject.setAngle_j2 anyType (Prelude.fromIntegral (Prelude.fromIntegral hoisted_N71216 :: Int16)) layer)
            (GDInstructionState.hasPhysics state) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDPhysicsWorld.restorePlacement ((jio (GDInstructionState.physics state))) layer)
            hoisted_N71359 <- (JSONObject.getBoolean row "visible")
            Control.Monad.void (GDGameLayer.setVisible layer (hoisted_N71359))
        pure ()


run :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> Definition.Definition -> String -> String -> Bool -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (Bool)
run object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: GDSceneSave))) () a1 a2 a3 a4 a5 a6 a7 a8

run_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> Definition.Definition -> String -> String -> Bool -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (Bool)
run_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (run_impl (javaCast object_ :: GDSceneSave)) a1 a2 a3 a4 a5 a6 a7 a8

run_impl :: GDSceneSave -> GDInstructionState.GDInstructionState -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> Definition.Definition -> String -> String -> Bool -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (Bool)
run_impl this state scene globals definition !slot !profile !save client = do
        name <- jpure ((jconcatStrings [("GDState_"), ((jstringReplace (jstringReplace slot '/' '_') '\\' '_'))]))
        Control.Exception.handle (\(failure :: JavaException) -> do
            if save then do
                jset (this).saved (False)
            else do
                jset (this).loaded (False)
            ) $ do
            data_ <- newIORef =<< jpure (javaNull)
            if save then do
                assignedValue <- (JSONObject.new_)
                jset data_ (assignedValue)
                hoisted_N71929 <- (JSONObject.new_)
                Control.Monad.void (JSONObject.put ((jget data_)) "globals" (hoisted_N71929))
                hoisted_N71977 <- (JSONObject.new_)
                Control.Monad.void (JSONObject.put ((jget data_)) "scene" (hoisted_N71977))
                hoisted_N72025 <- (JSONObject.new_)
                Control.Monad.void (JSONObject.put ((jget data_)) "sprites" (hoisted_N72025))
            else do
                assignedValue <- (JSONObject.getJSONObject ((jio (JSONObject.getJSONObject ((jio (GDInstructionState.load state name client False))) "snapshot"))) "value")
                jset data_ (assignedValue)
            hoisted_N72062 <- jpure ((jget (state).variables))
            hoisted_N72093 <- jpure ((jget (definition).globals))
            hoisted_N72123 <- (JSONObject.getJSONObject ((jget data_)) "globals")
            Control.Monad.void (GDSceneSave.variables this (hoisted_N72062) globals (hoisted_N72093) profile (hoisted_N72123) save)
            hoisted_N72181 <- jpure ((jget (state).variables))
            hoisted_N72212 <- jpure ((jget (definition).locals))
            hoisted_N72242 <- (JSONObject.getJSONObject ((jget data_)) "scene")
            Control.Monad.void (GDSceneSave.variables this (hoisted_N72181) scene (hoisted_N72212) profile (hoisted_N72242) save)
            sprites <- (JSONObject.getJSONObject ((jget data_)) "sprites")
            (HashMap.keySet ((jget (definition).types))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: String) >>= \type_ -> javaIteration (pure ()) $ do
                (Profiles.allows (((javaCast (jio (HashMap.get ((jget (definition).profiles)) (jget type_))) :: Profiles.Profiles))) profile) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    throwIO JavaContinue
                hoisted_N72472 <- (HashMap.get ((jget (definition).types)) (jget type_))
                factory <- jpure ((javaCast hoisted_N72472 :: GDExtensionObjectList.GDExtensionObjectList))
                if save then do
                    hoisted_N72707 <- (GDSceneSave.capture factory)
                    Control.Monad.void (JSONObject.put sprites (jget type_) (hoisted_N72707))
                else (JSONObject.has sprites (jget type_)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N72628 <- (JSONObject.getJSONArray sprites (jget type_))
                    Control.Monad.void (GDSceneSave.restore state factory (hoisted_N72628))
            if save then do
                hoisted_N72937 <- (JSONObject.new_)
                Control.Monad.void (GDInstructionState.storeValue state name (hoisted_N72937) "snapshot" (jget data_) client)
                assignedValue <- (GDInstructionState.sceneTime state)
                jset (this).lastSave (assignedValue)
                jset (this).saved (True)
            else do
                assignedValue <- (GDInstructionState.sceneTime state)
                jset (this).lastLoad (assignedValue)
                jset (this).loaded (True)
        if save then do
            assignedValue <- (GDInstructionState.frameIndex state)
            jset (this).saveFrame (assignedValue)
        else do
            assignedValue <- (GDInstructionState.frameIndex state)
            jset (this).loadFrame (assignedValue)
        jpure ((if save then (jget (this).saved) else (jget (this).loaded)))

-- Java nested class Profiles: move it to its own module Profiles
-- Java nested class Definition: move it to its own module Definition

