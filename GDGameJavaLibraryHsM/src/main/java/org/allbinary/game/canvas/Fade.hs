{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Fade where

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
import qualified Channel -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified ByteArrayOutputStream -- java.io.ByteArrayOutputStream
import qualified InputStream -- java.io.InputStream
import qualified OutputStream -- java.io.OutputStream
import qualified HttpURLConnection -- java.net.HttpURLConnection
import qualified URL -- java.net.URL
import qualified ArrayList -- java.util.ArrayList
import qualified ArrayDeque -- java.util.ArrayDeque
import qualified HashMap -- java.util.HashMap
import qualified Iterator -- java.util.Iterator
import qualified HashSet -- java.util.HashSet
import qualified Random -- java.util.Random
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified ConcurrentLinkedQueue -- java.util.concurrent.ConcurrentLinkedQueue
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDStrokeSurface -- org.allbinary.game.layer.GDStrokeSurface
import qualified GDLightMap -- org.allbinary.game.layer.GDLightMap
import qualified GDRichText -- org.allbinary.game.layer.GDRichText
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified GDViewControl -- org.allbinary.game.layer.GDViewControl
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage
import qualified GDButtonEffect -- org.allbinary.game.layer.GDButtonEffect
import qualified GDBitmapText -- org.allbinary.game.layer.GDBitmapText
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDPointer -- org.allbinary.game.layout.GDPointer
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener

default (Int, Int64, Double)

data Fade = Fade
    { header_ :: JavaHeader
    , channels :: IORef (HashMap.HashMap)
    , index :: IORef (Int)
    , channel :: IORef (Channel.Channel)
    , initial :: IORef (Int)
    , target :: IORef (Int)
    , start :: IORef (Int64)
    , duration :: IORef (Int64)
    }

instance JavaNull Fade where
    javaNull = javaNullRecord "Fade"

instance JavaEquals Fade where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Fade where
    (==) = jrecordEquals

instance JavaObjectClass Fade where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Fade"

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "channels" Fade a where
    jfieldOf object = object.channels

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "index" Fade a where
    jfieldOf object = object.index

instance (a ~ (Channel.Channel)) => JavaFieldOf.JFieldOf "channel" Fade a where
    jfieldOf object = object.channel

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "initial" Fade a where
    jfieldOf object = object.initial

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "target" Fade a where
    jfieldOf object = object.target

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "start" Fade a where
    jfieldOf object = object.start

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "duration" Fade a where
    jfieldOf object = object.duration

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Fade
newRecord_ = do
    header_ <- newJavaHeader
    channels <- newIORef javaNull
    index <- newIORef 0
    channel <- newIORef javaNull
    initial <- newIORef 0
    target <- newIORef 0
    start <- newIORef 0
    duration <- newIORef 0
    let this = Fade header_ channels index channel initial target start duration
    jregisterLevel header_ this
    jregisterMethod header_ "step" (\() -> step_impl this)
    pure this

initFields_ :: Fade -> IO ()
initFields_ this = do
    jset this.start =<< jcurrentTimeMillis
    pure ()

new_4 :: HashMap.HashMap -> Int -> Int -> Int64 -> IO Fade
new_4 channels index target duration = do
    this <- newRecord_
    init_4 this channels index target duration
    pure this

init_4 :: Fade -> HashMap.HashMap -> Int -> Int -> Int64 -> IO ()
init_4 this channels index target duration = do
        initFields_ this
        jset (this).channels (channels)
        jset (this).index (index)
        hoisted_N66892 <- (HashMap.get channels (index))
        jset (this).channel ((javaCast hoisted_N66892 :: Channel.Channel))
        jset (this).initial ((jget ((jget (this).channel)).volume))
        jset (this).target ((jmax (0) (jmin (100) (target))))
        jset (this).duration (duration)
        pure ()


step :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
step object_ a1 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: Fade))) () a1

step_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
step_super object_ a1 = (step_impl (javaCast object_ :: Fade)) a1

step_impl :: Fade -> Int64 -> IO (Bool)
step_impl this !now = do
    javaCatchReturn $ do
        when (((javaCast (jio (HashMap.get ((jget (this).channels)) ((jget (this).index)))) :: Channel.Channel)) /= (jget (this).channel)) $ do
            javaReturn (True :: Bool)
        hoisted_N67372 <- jpure ((jget (this).duration))
        ratio <- jpure ((if (hoisted_N67372 <= ((0 :: Int64))) then (1 :: Double) else (jmin (1 :: Double) (((Prelude.fromIntegral (jmax (0 :: Int64) (now - (jget (this).start))))) / (Prelude.fromIntegral (jget (this).duration))))))
        volume <- jpure ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral (jget (this).initial))) + (((Prelude.fromIntegral ((jint ((jget (this).target) - (jget (this).initial)))))) * ratio))))))
        Control.Monad.void (Channel.setVolume ((jget (this).channel)) volume)
        jset ((jget (this).channel)).volumeFraction ((0 :: Double))
        jpure ((ratio >= ((1 :: Double))))


