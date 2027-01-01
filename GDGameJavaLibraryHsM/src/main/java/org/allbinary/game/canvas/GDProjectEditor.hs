{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDProjectEditor where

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
import qualified Graphics -- javax.microedition.lcdui.Graphics

default (Int, Int64, Double)

data GDProjectEditor = GDProjectEditor
    { header_ :: JavaHeader
    }

instance JavaNull GDProjectEditor where
    javaNull = javaNullRecord "GDProjectEditor"

instance JavaEquals GDProjectEditor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDProjectEditor where
    (==) = jrecordEquals

instance JavaObjectClass GDProjectEditor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDProjectEditor"

service :: IORef (GDProjectEditor)
{-# NOINLINE service #-}
service = unsafePerformIO ((new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDProjectEditor
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDProjectEditor header_
    jregisterLevel header_ this
    jregisterMethod header_ "run" (\() -> run_impl this)
    jregisterMethod header_ "text" (\() -> text_impl this)
    jregisterMethod header_ "number" (\() -> number_impl this)
    jregisterMethod header_ "mayClose" (\() -> mayClose_impl this)
    jregisterMethod header_ "paintPart" (\() -> paintPart_impl this)
    pure this

initFields_ :: GDProjectEditor -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDProjectEditor
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDProjectEditor -> IO ()
init_ this = do
    initFields_ this


install :: GDProjectEditor -> IO (())
install service = do
        jset GDProjectEditor.service (service)
        pure ()


getInstance :: IO (GDProjectEditor)
getInstance = do
        jpure ((jget GDProjectEditor.service))


run :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
run object_ a1 a2 = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: GDProjectEditor))) () a1 a2

run_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
run_super object_ a1 a2 = (run_impl (javaCast object_ :: GDProjectEditor)) a1 a2

run_impl :: GDProjectEditor -> String -> String -> IO (String)
run_impl this !command !argument = do
        jpure ("")


text :: (JavaObjectClass this_) => this_ -> String -> Int -> String -> IO (String)
text object_ a1 a2 a3 = jmethod object_ "text" (\() -> (text_impl (javaCast object_ :: GDProjectEditor))) () a1 a2 a3

text_super :: (JavaObjectClass this_) => this_ -> String -> Int -> String -> IO (String)
text_super object_ a1 a2 a3 = (text_impl (javaCast object_ :: GDProjectEditor)) a1 a2 a3

text_impl :: GDProjectEditor -> String -> Int -> String -> IO (String)
text_impl this !part !row !key = do
        jpure ("")


number :: (JavaObjectClass this_) => this_ -> String -> Int -> String -> IO (Int)
number object_ a1 a2 a3 = jmethod object_ "number" (\() -> (number_impl (javaCast object_ :: GDProjectEditor))) () a1 a2 a3

number_super :: (JavaObjectClass this_) => this_ -> String -> Int -> String -> IO (Int)
number_super object_ a1 a2 a3 = (number_impl (javaCast object_ :: GDProjectEditor)) a1 a2 a3

number_impl :: GDProjectEditor -> String -> Int -> String -> IO (Int)
number_impl this !part !row !key = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


mayClose :: (JavaObjectClass this_) => this_ -> IO (Bool)
mayClose object_ = jmethod object_ "mayClose" (\() -> (mayClose_impl (javaCast object_ :: GDProjectEditor))) ()

mayClose_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
mayClose_super object_ = (mayClose_impl (javaCast object_ :: GDProjectEditor))

mayClose_impl :: GDProjectEditor -> IO (Bool)
mayClose_impl this = do
        jpure (True)


paintPart :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> String -> Int -> Int -> Int -> Int -> IO (())
paintPart object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "paintPart" (\() -> (paintPart_impl (javaCast object_ :: GDProjectEditor))) () a1 a2 a3 a4 a5 a6

paintPart_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> String -> Int -> Int -> Int -> Int -> IO (())
paintPart_super object_ a1 a2 a3 a4 a5 a6 = (paintPart_impl (javaCast object_ :: GDProjectEditor)) a1 a2 a3 a4 a5 a6

paintPart_impl :: GDProjectEditor -> Graphics.Graphics -> String -> Int -> Int -> Int -> Int -> IO (())
paintPart_impl this graphics !part !x !y !width !height = do
        pure ()


