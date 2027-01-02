{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Drag where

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
import qualified Layer -- same package or java.lang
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

data Drag = Drag
    { header_ :: JavaHeader
    , layer :: IORef (GDGameLayer.GDGameLayer)
    , behavior :: IORef (String)
    , offsetX :: IORef (Int)
    , offsetY :: IORef (Int)
    }

instance JavaNull Drag where
    javaNull = javaNullRecord "Drag"

instance JavaEquals Drag where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Drag where
    (==) = jrecordEquals

instance JavaObjectClass Drag where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Drag"

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "layer" Drag a where
    jfieldOf object = object.layer

instance (a ~ (String)) => JavaFieldOf.JFieldOf "behavior" Drag a where
    jfieldOf object = object.behavior

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "offsetX" Drag a where
    jfieldOf object = object.offsetX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "offsetY" Drag a where
    jfieldOf object = object.offsetY

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Drag
newRecord_ = do
    header_ <- newJavaHeader
    layer <- newIORef javaNull
    behavior <- newIORef ""
    offsetX <- newIORef 0
    offsetY <- newIORef 0
    let this = Drag header_ layer behavior offsetX offsetY
    jregisterLevel header_ this
    pure this

initFields_ :: Drag -> IO ()
initFields_ this = do
    pure ()

new_4 :: GDGameLayer.GDGameLayer -> String -> Int -> Int -> IO Drag
new_4 layer behavior x y = do
    this <- newRecord_
    init_4 this layer behavior x y
    pure this

init_4 :: Drag -> GDGameLayer.GDGameLayer -> String -> Int -> Int -> IO ()
init_4 this layer behavior x y = do
        initFields_ this
        jset (this).layer (layer)
        jset (this).behavior (jforceString (behavior))
        hoisted_N66720 <- (GDGameLayer.getXP layer)
        jset (this).offsetX ((jint (x - hoisted_N66720)))
        hoisted_N66769 <- (GDGameLayer.getYP layer)
        jset (this).offsetY ((jint (y - hoisted_N66769)))
        pure ()


