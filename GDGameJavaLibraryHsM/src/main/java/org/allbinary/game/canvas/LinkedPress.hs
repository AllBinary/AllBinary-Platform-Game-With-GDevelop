{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module LinkedPress where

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

data LinkedPress = LinkedPress
    { header_ :: JavaHeader
    , slots :: IORef (JavaArray (GDGameLayer.GDGameLayer))
    , sourceSlot :: IORef (Int)
    , targetSlot :: IORef (Int)
    , previousSource :: IORef (GDGameLayer.GDGameLayer)
    , previousTarget :: IORef (GDGameLayer.GDGameLayer)
    , previousPicks :: IORef (HashMap.HashMap)
    }

instance JavaNull LinkedPress where
    javaNull = javaNullRecord "LinkedPress"

instance JavaEquals LinkedPress where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq LinkedPress where
    (==) = jrecordEquals

instance JavaObjectClass LinkedPress where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.LinkedPress"

instance (a ~ (JavaArray (GDGameLayer.GDGameLayer))) => JavaFieldOf.JFieldOf "slots" LinkedPress a where
    jfieldOf object = object.slots

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sourceSlot" LinkedPress a where
    jfieldOf object = object.sourceSlot

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "targetSlot" LinkedPress a where
    jfieldOf object = object.targetSlot

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "previousSource" LinkedPress a where
    jfieldOf object = object.previousSource

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "previousTarget" LinkedPress a where
    jfieldOf object = object.previousTarget

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "previousPicks" LinkedPress a where
    jfieldOf object = object.previousPicks

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO LinkedPress
newRecord_ = do
    header_ <- newJavaHeader
    slots <- newIORef javaNull
    sourceSlot <- newIORef 0
    targetSlot <- newIORef 0
    previousSource <- newIORef javaNull
    previousTarget <- newIORef javaNull
    previousPicks <- newIORef javaNull
    let this = LinkedPress header_ slots sourceSlot targetSlot previousSource previousTarget previousPicks
    jregisterLevel header_ this
    pure this

initFields_ :: LinkedPress -> IO ()
initFields_ this = do
    pure ()

new_4 :: JavaArray (GDGameLayer.GDGameLayer) -> Int -> Int -> HashMap.HashMap -> IO LinkedPress
new_4 slots sourceSlot targetSlot picks = do
    this <- newRecord_
    init_4 this slots sourceSlot targetSlot picks
    pure this

init_4 :: LinkedPress -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> Int -> HashMap.HashMap -> IO ()
init_4 this slots sourceSlot targetSlot picks = do
        initFields_ this
        jset (this).slots (slots)
        jset (this).sourceSlot (sourceSlot)
        jset (this).targetSlot (targetSlot)
        jset (this).previousSource ((jindex slots (sourceSlot)))
        jset (this).previousTarget ((jindex slots (targetSlot)))
        assignedValue <- (HashMap.new_ >>= \copy_ -> HashMap.putAll copy_ (javaCast picks) >> pure copy_)
        jset (this).previousPicks (assignedValue)
        pure ()


