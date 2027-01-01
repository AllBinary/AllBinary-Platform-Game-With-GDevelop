{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
module GDScreenshot where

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

default (Int, Int64, Double)

data GDScreenshot = GDScreenshot
    { header_ :: JavaHeader
    }

instance JavaNull GDScreenshot where
    javaNull = javaNullRecord "GDScreenshot"

instance JavaEquals GDScreenshot where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDScreenshot where
    (==) = jrecordEquals

instance JavaObjectClass GDScreenshot where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDScreenshot"

backend :: IORef (GDScreenshot)
{-# NOINLINE backend #-}
backend = unsafePerformIO ((new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDScreenshot
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDScreenshot header_
    jregisterLevel header_ this
    jregisterMethod header_ "desktopPath" (\() -> desktopPath_impl this)
    jregisterMethod header_ "save" (\() -> save_impl this)
    pure this

initFields_ :: GDScreenshot -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDScreenshot
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDScreenshot -> IO ()
init_ this = do
    initFields_ this


install :: GDScreenshot -> IO (())
install service = do
        jset GDScreenshot.backend (service)
        pure ()


getInstance :: IO (GDScreenshot)
getInstance = do
        jpure ((jget GDScreenshot.backend))


desktopPath :: (JavaObjectClass this_) => this_ -> IO (String)
desktopPath object_ = jmethod object_ "desktopPath" (\() -> (desktopPath_impl (javaCast object_ :: GDScreenshot))) ()

desktopPath_super :: (JavaObjectClass this_) => this_ -> IO (String)
desktopPath_super object_ = (desktopPath_impl (javaCast object_ :: GDScreenshot))

desktopPath_impl :: GDScreenshot -> IO (String)
desktopPath_impl this = do
        hoisted_N65823 <- (jgetProperty "user.home")
        (File.getPath ((jio (File.new_2 (hoisted_N65823) "Desktop"))))


-- throws Exception
save :: (JavaObjectClass this_) => this_ -> String -> IO (())
save object_ a1 = jmethod object_ "save" (\() -> (save_impl (javaCast object_ :: GDScreenshot))) () a1

save_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
save_super object_ a1 = (save_impl (javaCast object_ :: GDScreenshot)) a1

save_impl :: GDScreenshot -> String -> IO (())
save_impl this !filename = do
        javaThrow ((JavaException "UnsupportedOperationException" "No screenshot backend installed"))
        pure ()


