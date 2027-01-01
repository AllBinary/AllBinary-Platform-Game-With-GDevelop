{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDVoiceRecognition where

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

default (Int, Int64, Double)

data GDVoiceRecognition = GDVoiceRecognition
    { header_ :: JavaHeader
    , statusField :: IORef (String)
    , errorField :: IORef (String)
    , resultField :: IORef (String)
    , successField :: IORef (Bool)
    , failedField :: IORef (Bool)
    }

instance JavaNull GDVoiceRecognition where
    javaNull = javaNullRecord "GDVoiceRecognition"

instance JavaEquals GDVoiceRecognition where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDVoiceRecognition where
    (==) = jrecordEquals

instance JavaObjectClass GDVoiceRecognition where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDVoiceRecognition"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "statusField" GDVoiceRecognition a where
    jfieldOf object = object.statusField

instance (a ~ (String)) => JavaFieldOf.JFieldOf "errorField" GDVoiceRecognition a where
    jfieldOf object = object.errorField

instance (a ~ (String)) => JavaFieldOf.JFieldOf "resultField" GDVoiceRecognition a where
    jfieldOf object = object.resultField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "successField" GDVoiceRecognition a where
    jfieldOf object = object.successField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "failedField" GDVoiceRecognition a where
    jfieldOf object = object.failedField

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDVoiceRecognition
newRecord_ = do
    header_ <- newJavaHeader
    statusField <- newIORef ""
    errorField <- newIORef ""
    resultField <- newIORef ""
    successField <- newIORef False
    failedField <- newIORef False
    let this = GDVoiceRecognition header_ statusField errorField resultField successField failedField
    jregisterLevel header_ this
    jregisterMethod header_ "listen" (\() -> listen_impl this)
    jregisterMethod header_ "begin" (\() -> begin_impl this)
    jregisterMethod header_ "reject" (\() -> reject_impl this)
    jregisterMethod header_ "recognized" (\() -> recognized_impl this)
    jregisterMethod header_ "success" (\() -> success_impl this)
    jregisterMethod header_ "failed" (\() -> failed_impl this)
    jregisterMethod header_ "status" (\() -> status_impl this)
    jregisterMethod header_ "error" (\() -> error_impl this)
    jregisterMethod header_ "result" (\() -> result_impl this)
    pure this

initFields_ :: GDVoiceRecognition -> IO ()
initFields_ this = do
    jset this.statusField ("")
    jset this.errorField ("")
    jset this.resultField ("")
    pure ()

new_ :: IO GDVoiceRecognition
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDVoiceRecognition -> IO ()
init_ this = do
    initFields_ this


listen :: (JavaObjectClass this_) => this_ -> String -> IO (())
listen object_ a1 = jmethod object_ "listen" (\() -> (listen_impl (javaCast object_ :: GDVoiceRecognition))) () a1

listen_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
listen_super object_ a1 = (listen_impl (javaCast object_ :: GDVoiceRecognition)) a1

listen_impl :: GDVoiceRecognition -> String -> IO (())
listen_impl this !language = do
        Control.Monad.void (GDVoiceRecognition.reject this "Speech recognition unavailable")
        pure ()


begin :: (JavaObjectClass this_) => this_ -> String -> IO (())
begin object_ a1 = jmethod object_ "begin" (\() -> (begin_impl (javaCast object_ :: GDVoiceRecognition))) () a1

begin_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
begin_super object_ a1 = (begin_impl (javaCast object_ :: GDVoiceRecognition)) a1

begin_impl :: GDVoiceRecognition -> String -> IO (())
begin_impl this !message = do
        jset (this).successField (False)
        jset (this).failedField (False)
        jset (this).errorField (jforceString (""))
        jset (this).resultField (jforceString (""))
        jset (this).statusField (jforceString (message))
        pure ()


reject :: (JavaObjectClass this_) => this_ -> String -> IO (())
reject object_ a1 = jmethod object_ "reject" (\() -> (reject_impl (javaCast object_ :: GDVoiceRecognition))) () a1

reject_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
reject_super object_ a1 = (reject_impl (javaCast object_ :: GDVoiceRecognition)) a1

reject_impl :: GDVoiceRecognition -> String -> IO (())
reject_impl this !message = do
        Control.Monad.void (GDVoiceRecognition.begin this message)
        jset (this).errorField (jforceString (message))
        jset (this).failedField (True)
        pure ()


recognized :: (JavaObjectClass this_) => this_ -> String -> IO (())
recognized object_ a1 = jmethod object_ "recognized" (\() -> (recognized_impl (javaCast object_ :: GDVoiceRecognition))) () a1

recognized_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
recognized_super object_ a1 = (recognized_impl (javaCast object_ :: GDVoiceRecognition)) a1

recognized_impl :: GDVoiceRecognition -> String -> IO (())
recognized_impl this !text = do
        Control.Monad.void (GDVoiceRecognition.begin this "Recognized")
        jset (this).resultField (jforceString (text))
        jset (this).successField (True)
        pure ()


success :: (JavaObjectClass this_) => this_ -> IO (Bool)
success object_ = jmethod object_ "success" (\() -> (success_impl (javaCast object_ :: GDVoiceRecognition))) ()

success_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
success_super object_ = (success_impl (javaCast object_ :: GDVoiceRecognition))

success_impl :: GDVoiceRecognition -> IO (Bool)
success_impl this = do
        jpure ((jget (this).successField))


failed :: (JavaObjectClass this_) => this_ -> IO (Bool)
failed object_ = jmethod object_ "failed" (\() -> (failed_impl (javaCast object_ :: GDVoiceRecognition))) ()

failed_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
failed_super object_ = (failed_impl (javaCast object_ :: GDVoiceRecognition))

failed_impl :: GDVoiceRecognition -> IO (Bool)
failed_impl this = do
        jpure ((jget (this).failedField))


status :: (JavaObjectClass this_) => this_ -> IO (String)
status object_ = jmethod object_ "status" (\() -> (status_impl (javaCast object_ :: GDVoiceRecognition))) ()

status_super :: (JavaObjectClass this_) => this_ -> IO (String)
status_super object_ = (status_impl (javaCast object_ :: GDVoiceRecognition))

status_impl :: GDVoiceRecognition -> IO (String)
status_impl this = do
        jpure ((jget (this).statusField))


error :: (JavaObjectClass this_) => this_ -> IO (String)
error object_ = jmethod object_ "error" (\() -> (error_impl (javaCast object_ :: GDVoiceRecognition))) ()

error_super :: (JavaObjectClass this_) => this_ -> IO (String)
error_super object_ = (error_impl (javaCast object_ :: GDVoiceRecognition))

error_impl :: GDVoiceRecognition -> IO (String)
error_impl this = do
        jpure ((jget (this).errorField))


result :: (JavaObjectClass this_) => this_ -> IO (String)
result object_ = jmethod object_ "result" (\() -> (result_impl (javaCast object_ :: GDVoiceRecognition))) ()

result_super :: (JavaObjectClass this_) => this_ -> IO (String)
result_super object_ = (result_impl (javaCast object_ :: GDVoiceRecognition))

result_impl :: GDVoiceRecognition -> IO (String)
result_impl this = do
        jpure ((jget (this).resultField))


