{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Definition where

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
import qualified Profiles -- same package or java.lang
import qualified GDExtensionObjectList -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject

default (Int, Int64, Double)

data Definition = Definition
    { header_ :: JavaHeader
    , profiles :: IORef (HashMap.HashMap)
    , types :: IORef (HashMap.HashMap)
    , globals :: IORef (ArrayList.ArrayList)
    , locals :: IORef (ArrayList.ArrayList)
    }

instance JavaNull Definition where
    javaNull = javaNullRecord "Definition"

instance JavaEquals Definition where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Definition where
    (==) = jrecordEquals

instance JavaObjectClass Definition where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Definition"

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "profiles" Definition a where
    jfieldOf object = object.profiles

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "types" Definition a where
    jfieldOf object = object.types

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "globals" Definition a where
    jfieldOf object = object.globals

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "locals" Definition a where
    jfieldOf object = object.locals

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Definition
newRecord_ = do
    header_ <- newJavaHeader
    profiles <- newIORef javaNull
    types <- newIORef javaNull
    globals <- newIORef javaNull
    locals <- newIORef javaNull
    let this = Definition header_ profiles types globals locals
    jregisterLevel header_ this
    jregisterMethod header_ "variable" (\() -> variable_impl this)
    jregisterMethod header_ "anyType" (\() -> anyType_impl this)
    pure this

initFields_ :: Definition -> IO ()
initFields_ this = do
    jset this.profiles =<< (HashMap.new_)
    jset this.types =<< (HashMap.new_)
    jset this.globals =<< (ArrayList.new_)
    jset this.locals =<< (ArrayList.new_)
    pure ()

new_ :: IO Definition
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Definition -> IO ()
init_ this = do
    initFields_ this


variable :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
variable object_ a1 a2 = jmethod object_ "variable" (\() -> (variable_impl (javaCast object_ :: Definition))) () a1 a2

variable_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
variable_super object_ a1 a2 = (variable_impl (javaCast object_ :: Definition)) a1 a2

variable_impl :: Definition -> String -> Bool -> IO (())
variable_impl this !name !global = do
        if global then do
            Control.Monad.void (ArrayList.add ((jget (this).globals)) name)
        else do
            Control.Monad.void (ArrayList.add ((jget (this).locals)) name)
        pure ()


anyType :: (JavaObjectClass this_) => this_ -> String -> GDExtensionObjectList.GDExtensionObjectList -> Bool -> String -> IO (())
anyType object_ a1 a2 a3 a4 = jmethod object_ "anyType" (\() -> (anyType_impl (javaCast object_ :: Definition))) () a1 a2 a3 a4

anyType_super :: (JavaObjectClass this_) => this_ -> String -> GDExtensionObjectList.GDExtensionObjectList -> Bool -> String -> IO (())
anyType_super object_ a1 a2 a3 a4 = (anyType_impl (javaCast object_ :: Definition)) a1 a2 a3 a4

anyType_impl :: Definition -> String -> GDExtensionObjectList.GDExtensionObjectList -> Bool -> String -> IO (())
anyType_impl this !name factory !standard !profiles = do
        hoisted_N66219 <- (Profiles.new_2 standard profiles)
        Control.Monad.void (HashMap.put ((jget (this).profiles)) name (hoisted_N66219))
        Control.Monad.void (HashMap.put ((jget (this).types)) name factory)
        pure ()


