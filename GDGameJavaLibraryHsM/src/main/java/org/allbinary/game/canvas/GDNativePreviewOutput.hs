{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDNativePreviewOutput where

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
import qualified File -- java.io.File
import qualified FileOutputStream -- java.io.FileOutputStream
import qualified IOException -- java.io.IOException
import qualified InputStream -- java.io.InputStream
import qualified HttpURLConnection -- java.net.HttpURLConnection
import qualified URL -- java.net.URL
import qualified URLEncoder -- java.net.URLEncoder
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified Runnable

default (Int, Int64, Double)

-- implements Runnable
data GDNativePreviewOutput = GDNativePreviewOutput
    { header_ :: JavaHeader
    , input :: IORef (InputStream.InputStream)
    }

instance JavaNull GDNativePreviewOutput where
    javaNull = javaNullRecord "GDNativePreviewOutput"

instance JavaEquals GDNativePreviewOutput where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDNativePreviewOutput where
    (==) = jrecordEquals

instance JavaObjectClass GDNativePreviewOutput where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDNativePreviewOutput"

instance (a ~ (InputStream.InputStream)) => JavaFieldOf.JFieldOf "input" GDNativePreviewOutput a where
    jfieldOf object = object.input

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDNativePreviewOutput
newRecord_ = do
    header_ <- newJavaHeader
    input <- newIORef javaNull
    let this = GDNativePreviewOutput header_ input
    jregisterLevel header_ this
    Runnable.registerInterface_ header_
    jregisterMethod header_ "run" (\() -> run_impl this)
    pure this

initFields_ :: GDNativePreviewOutput -> IO ()
initFields_ this = do
    pure ()

new_1 :: InputStream.InputStream -> IO GDNativePreviewOutput
new_1 input = do
    this <- newRecord_
    init_1 this input
    pure this

init_1 :: GDNativePreviewOutput -> InputStream.InputStream -> IO ()
init_1 this input = do
        initFields_ this
        jset (this).input (input)
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: GDNativePreviewOutput))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: GDNativePreviewOutput))

run_impl :: GDNativePreviewOutput -> IO (())
run_impl this = do
        bytes <- jpure ((jnewArray (4096) 0 :: JavaArray (Int8)))
        Control.Exception.handle (\(javaCaught_ :: JavaException) -> if jexceptionIs javaCaught_ "IOException" then (let closed = javaCaught_ in do
            pure ()
            ) else throwIO javaCaught_) $ do
            fix $ \loop -> pure () >>= \() -> (InputStream.read ((jget (this).input)) bytes) >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ javaIteration (loop) $ do
                pure ()
        pure ()


