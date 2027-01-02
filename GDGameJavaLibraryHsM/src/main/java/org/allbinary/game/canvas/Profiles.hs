{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Profiles where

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
import qualified GDSceneSave -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject

default (Int, Int64, Double)

data Profiles = Profiles
    { header_ :: JavaHeader
    , standard :: IORef (Bool)
    , names :: IORef (JavaArray (String))
    }

instance JavaNull Profiles where
    javaNull = javaNullRecord "Profiles"

instance JavaEquals Profiles where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Profiles where
    (==) = jrecordEquals

instance JavaObjectClass Profiles where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Profiles"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "standard" Profiles a where
    jfieldOf object = object.standard

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "names" Profiles a where
    jfieldOf object = object.names

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Profiles
newRecord_ = do
    header_ <- newJavaHeader
    standard <- newIORef False
    names <- newIORef javaNull
    let this = Profiles header_ standard names
    jregisterLevel header_ this
    jregisterMethod header_ "allows" (\() -> allows_impl this)
    pure this

initFields_ :: Profiles -> IO ()
initFields_ this = do
    pure ()

new_2 :: Bool -> String -> IO Profiles
new_2 standard names = do
    this <- newRecord_
    init_2 this standard names
    pure this

init_2 :: Profiles -> Bool -> String -> IO ()
init_2 this standard names = do
        initFields_ this
        jset (this).standard (standard)
        assignedValue <- (pure (jstringSplit names ","))
        jset (this).names (assignedValue)
        pure ()


allows :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
allows object_ a1 = jmethod object_ "allows" (\() -> (allows_impl (javaCast object_ :: Profiles))) () a1

allows_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
allows_super object_ a1 = (allows_impl (javaCast object_ :: Profiles)) a1

allows_impl :: Profiles -> String -> IO (Bool)
allows_impl this !profile = do
    javaCatchReturn $ do
        (pure (jstringSplit profile ",")) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \candidate -> javaIteration (pure ()) $ do
            value <- jpure ((jstringTrim (jget candidate)))
            when ((((Prelude.null value) || (GDSceneSave.dEFAULT == value))) && (jget (this).standard)) $ do
                javaReturn (True :: Bool)
            when (Prelude.null value) $ do
                throwIO JavaContinue
            jpure ((jget (this).names)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \name -> javaIteration (pure ()) $ do
                when (value == (jstringTrim (jget name))) $ do
                    javaReturn (True :: Bool)
        jpure (False)


