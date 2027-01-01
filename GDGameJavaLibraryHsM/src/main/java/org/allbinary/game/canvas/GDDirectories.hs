{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDDirectories where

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
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem

default (Int, Int64, Double)

data GDDirectories = GDDirectories
    { header_ :: JavaHeader
    }

instance JavaNull GDDirectories where
    javaNull = javaNullRecord "GDDirectories"

instance JavaEquals GDDirectories where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDDirectories where
    (==) = jrecordEquals

instance JavaObjectClass GDDirectories where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDDirectories"

oK :: String
oK = "ok"

eRROR :: String
eRROR = "error"

service :: IORef (GDDirectories)
{-# NOINLINE service #-}
service = unsafePerformIO ((new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDDirectories
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDDirectories header_
    jregisterLevel header_ this
    jregisterMethod header_ "desktopPath" (\() -> desktopPath_impl this)
    jregisterMethod header_ "documentsPath" (\() -> documentsPath_impl this)
    jregisterMethod header_ "makeDirectory" (\() -> makeDirectory_impl this)
    pure this

initFields_ :: GDDirectories -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDDirectories
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDDirectories -> IO ()
init_ this = do
    initFields_ this


install :: GDDirectories -> IO (())
install service = do
        jset GDDirectories.service (service)
        pure ()


getInstance :: IO (GDDirectories)
getInstance = do
        jpure ((jget GDDirectories.service))


desktopPath :: (JavaObjectClass this_) => this_ -> IO (String)
desktopPath object_ = jmethod object_ "desktopPath" (\() -> (desktopPath_impl (javaCast object_ :: GDDirectories))) ()

desktopPath_super :: (JavaObjectClass this_) => this_ -> IO (String)
desktopPath_super object_ = (desktopPath_impl (javaCast object_ :: GDDirectories))

desktopPath_impl :: GDDirectories -> IO (String)
desktopPath_impl this = do
        (FileSystem.desktopPath)


documentsPath :: (JavaObjectClass this_) => this_ -> IO (String)
documentsPath object_ = jmethod object_ "documentsPath" (\() -> (documentsPath_impl (javaCast object_ :: GDDirectories))) ()

documentsPath_super :: (JavaObjectClass this_) => this_ -> IO (String)
documentsPath_super object_ = (documentsPath_impl (javaCast object_ :: GDDirectories))

documentsPath_impl :: GDDirectories -> IO (String)
documentsPath_impl this = do
        jpure ("")


makeDirectory :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
makeDirectory object_ a1 = jmethod object_ "makeDirectory" (\() -> (makeDirectory_impl (javaCast object_ :: GDDirectories))) () a1

makeDirectory_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
makeDirectory_super object_ a1 = (makeDirectory_impl (javaCast object_ :: GDDirectories)) a1

makeDirectory_impl :: GDDirectories -> String -> IO (Bool)
makeDirectory_impl this !path = do
        jpure (False)


