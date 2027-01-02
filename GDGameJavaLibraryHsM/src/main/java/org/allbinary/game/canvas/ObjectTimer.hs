{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module ObjectTimer where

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

data ObjectTimer = ObjectTimer
    { header_ :: JavaHeader
    , start :: IORef (Int64)
    , pausedAt :: IORef (Int64)
    }

instance JavaNull ObjectTimer where
    javaNull = javaNullRecord "ObjectTimer"

instance JavaEquals ObjectTimer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ObjectTimer where
    (==) = jrecordEquals

instance JavaObjectClass ObjectTimer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.ObjectTimer"

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "start" ObjectTimer a where
    jfieldOf object = object.start

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "pausedAt" ObjectTimer a where
    jfieldOf object = object.pausedAt

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ObjectTimer
newRecord_ = do
    header_ <- newJavaHeader
    start <- newIORef 0
    pausedAt <- newIORef 0
    let this = ObjectTimer header_ start pausedAt
    jregisterLevel header_ this
    jregisterMethod header_ "elapsed" (\() -> elapsed_impl this)
    pure this

initFields_ :: ObjectTimer -> IO ()
initFields_ this = do
    jset this.pausedAt ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    pure ()

new_1 :: Int64 -> IO ObjectTimer
new_1 now = do
    this <- newRecord_
    init_1 this now
    pure this

init_1 :: ObjectTimer -> Int64 -> IO ()
init_1 this now = do
        initFields_ this
        jset (this).start (now)
        pure ()


elapsed :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
elapsed object_ a1 = jmethod object_ "elapsed" (\() -> (elapsed_impl (javaCast object_ :: ObjectTimer))) () a1

elapsed_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
elapsed_super object_ a1 = (elapsed_impl (javaCast object_ :: ObjectTimer)) a1

elapsed_impl :: ObjectTimer -> Int64 -> IO (Int64)
elapsed_impl this !now = do
        jpure ((((if ((jget (this).pausedAt) < ((0 :: Int64))) then now else (jget (this).pausedAt))) - (jget (this).start)))


