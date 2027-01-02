{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Orbit where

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
import qualified GDInstructionState -- same package or java.lang
import qualified GDExtensionObjectList -- same package or java.lang
import qualified GDEventForces -- same package or java.lang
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

data Orbit = Orbit
    { header_ :: JavaHeader
    , quantity :: IORef (Double)
    , speed :: IORef (Double)
    , radiusX :: IORef (Double)
    , radiusY :: IORef (Double)
    , spin :: IORef (Double)
    , angle :: IORef (Double)
    , depth :: IORef (Int)
    , fillGap :: IORef (Bool)
    , offsets :: IORef (WeakHashMap.WeakHashMap)
    }

instance JavaNull Orbit where
    javaNull = javaNullRecord "Orbit"

instance JavaEquals Orbit where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Orbit where
    (==) = jrecordEquals

instance JavaObjectClass Orbit where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Orbit"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "quantity" Orbit a where
    jfieldOf object = object.quantity

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speed" Orbit a where
    jfieldOf object = object.speed

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "radiusX" Orbit a where
    jfieldOf object = object.radiusX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "radiusY" Orbit a where
    jfieldOf object = object.radiusY

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "spin" Orbit a where
    jfieldOf object = object.spin

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "angle" Orbit a where
    jfieldOf object = object.angle

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "depth" Orbit a where
    jfieldOf object = object.depth

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "fillGap" Orbit a where
    jfieldOf object = object.fillGap

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "offsets" Orbit a where
    jfieldOf object = object.offsets

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Orbit
newRecord_ = do
    header_ <- newJavaHeader
    quantity <- newIORef 0.0
    speed <- newIORef 0.0
    radiusX <- newIORef 0.0
    radiusY <- newIORef 0.0
    spin <- newIORef 0.0
    angle <- newIORef 0.0
    depth <- newIORef 0
    fillGap <- newIORef False
    offsets <- newIORef javaNull
    let this = Orbit header_ quantity speed radiusX radiusY spin angle depth fillGap offsets
    jregisterLevel header_ this
    jregisterMethod header_ "animate" (\() -> animate_impl this)
    pure this

initFields_ :: Orbit -> IO ()
initFields_ this = do
    jset this.offsets =<< (WeakHashMap.new_)
    pure ()

new_ :: IO Orbit
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Orbit -> IO ()
init_ this = do
    initFields_ this


-- throws Exception
animate :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> GDExtensionObjectList.GDExtensionObjectList -> Double -> IO (())
animate object_ a1 a2 a3 a4 = jmethod object_ "animate" (\() -> (animate_impl (javaCast object_ :: Orbit))) () a1 a2 a3 a4

animate_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> GDExtensionObjectList.GDExtensionObjectList -> Double -> IO (())
animate_super object_ a1 a2 a3 a4 = (animate_impl (javaCast object_ :: Orbit)) a1 a2 a3 a4

animate_impl :: Orbit -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> GDExtensionObjectList.GDExtensionObjectList -> Double -> IO (())
animate_impl this state center factory !seconds = do
        children <- (ArrayList.new_)
        forM_ [0 .. (jio (BasicArrayList.size ((jget (factory).instances)))) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N66840 <- (BasicArrayList.get ((jget (factory).instances)) index)
            child <- jpure ((javaCast hoisted_N66840 :: GDGameLayer.GDGameLayer))
            when ((Prelude.not (jio (GDGameLayer.isDestroyed child))) && (jio (BasicArrayList.contains ((jget (center).linkedGDGameLayerList)) child))) $ do
                Control.Monad.void (ArrayList.add children child)
        count <- jpure ((jmax (0) (jd2i (jget (this).quantity))))
        hoisted_N67233 <- (ArrayList.size children)
        changed <- jpure ((count /= hoisted_N67233))
        fix $ \loop -> pure () >>= \() -> (ArrayList.size children) >>= \javaGuardValue_ -> when (javaGuardValue_ > count) $ javaIteration (loop) $ do
            hoisted_N67319 <- (ArrayList.size children)
            hoisted_N67293 <- (ArrayList.remove children (jint (hoisted_N67319 - 1)))
            removed <- jpure ((javaCast hoisted_N67293 :: GDGameLayer.GDGameLayer))
            Control.Monad.void (BasicArrayList.remove ((jget (center).linkedGDGameLayerList)) removed)
            Control.Monad.void (BasicArrayList.remove ((jget (removed).linkedGDGameLayerList)) center)
            Control.Monad.void (WeakHashMap.remove ((jget (this).offsets)) removed)
            Control.Monad.void (GDGameLayer.setDestroyed removed True)
        fix $ \loop -> pure () >>= \() -> (ArrayList.size children) >>= \javaGuardValue_ -> when (javaGuardValue_ < count) $ javaIteration (loop) $ do
            hoisted_N67630 <- (GDGameLayer.getXP center)
            hoisted_N67649 <- (GDGameLayer.getYP center)
            child <- (GDExtensionObjectList.create factory state (hoisted_N67630) (hoisted_N67649) (jget ((jget (center).gdObject)).gdLayerName))
            Control.Monad.void (BasicArrayList.add ((jget (center).linkedGDGameLayerList)) child)
            Control.Monad.void (BasicArrayList.add ((jget (child).linkedGDGameLayerList)) center)
            Control.Monad.void (ArrayList.add children child)
        jset (this).angle (((let { remainderLeft_ = (((jget (this).angle) + ((jget (this).speed) * seconds))); remainderRight_ = ((360 :: Double)) } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))
        forM_ [0 .. count - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N68012 <- (ArrayList.get children index)
            child <- jpure ((javaCast hoisted_N68012 :: GDGameLayer.GDGameLayer))
            when ((Prelude.not (jio (WeakHashMap.containsKey ((jget (this).offsets)) child))) || ((changed && (jget (this).fillGap)))) $ do
                Control.Monad.void (WeakHashMap.put ((jget (this).offsets)) child (Prelude.realToFrac ((360.0 * ((Prelude.fromIntegral ((jint (index + 1)))))) / ((Prelude.fromIntegral count))) :: Double))
            hoisted_N68319 <- jpure ((jget (this).angle))
            hoisted_N68343 <- (WeakHashMap.get ((jget (this).offsets)) child)
            radians <- jpure (((hoisted_N68319 + ((javaCast hoisted_N68343 :: Double))) * pi / 180))
            hoisted_N68424 <- (GDGameLayer.getXP center)
            hoisted_N68488 <- jpure ((jget ((jget (center).gdObject)).width))
            hoisted_N68519 <- jpure ((jget ((jget (child).gdObject)).width))
            hoisted_N68566 <- jpure ((jget (this).radiusX))
            x <- jpure ((jint (hoisted_N68424 + (jint (Prelude.fromIntegral (jroundd ((((Prelude.fromIntegral ((jint (hoisted_N68488 - hoisted_N68519))))) * 0.5) + (hoisted_N68566 * (Prelude.cos radians)))))))))
            hoisted_N68654 <- (GDGameLayer.getYP center)
            hoisted_N68718 <- jpure ((jget ((jget (center).gdObject)).height))
            hoisted_N68749 <- jpure ((jget ((jget (child).gdObject)).height))
            hoisted_N68796 <- jpure ((jget (this).radiusY))
            y <- jpure ((jint (hoisted_N68654 + (jint (Prelude.fromIntegral (jroundd ((((Prelude.fromIntegral ((jint (hoisted_N68718 - hoisted_N68749))))) * 0.5) + (hoisted_N68796 * (Prelude.sin radians)))))))))
            hoisted_N68884 <- (GDGameLayer.getZP center)
            z <- jpure ((jint (hoisted_N68884 + (jget (this).depth))))
            hoisted_N68953 <- (GDGameLayer.getZP child)
            reorder <- jpure ((hoisted_N68953 /= z))
            Control.Monad.void (GDGameLayer.setPosition child x y z)
            jset ((jget (child).gdObject)).zOrder (z)
            Control.Monad.void (GDGameLayer.updateGDObject child (0 :: Int64))
            when reorder $ do
                Control.Monad.void (GDInstructionState.updateDepth state child)
            readIORef (this).spin >>= \javaGuardValue_ -> when (javaGuardValue_ /= ((0 :: Double))) $ do
                Control.Monad.void (GDEventForces.rotate ((jget (state).eventForces)) child ((jget (this).spin) * seconds))
        pure ()


