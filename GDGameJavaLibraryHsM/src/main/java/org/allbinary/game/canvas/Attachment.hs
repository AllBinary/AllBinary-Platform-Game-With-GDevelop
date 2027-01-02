{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Attachment where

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

data Attachment = Attachment
    { header_ :: JavaHeader
    , base_ :: IORef (GDGameLayer.GDGameLayer)
    , dx :: IORef (Int)
    , dy :: IORef (Int)
    , start :: IORef (Int)
    , offset :: IORef (Int)
    , baseX :: IORef (Float)
    , baseY :: IORef (Float)
    , lastX :: IORef (Float)
    , lastY :: IORef (Float)
    }

instance JavaNull Attachment where
    javaNull = javaNullRecord "Attachment"

instance JavaEquals Attachment where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Attachment where
    (==) = jrecordEquals

instance JavaObjectClass Attachment where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Attachment"

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "base_" Attachment a where
    jfieldOf object = object.base_

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dx" Attachment a where
    jfieldOf object = object.dx

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dy" Attachment a where
    jfieldOf object = object.dy

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "start" Attachment a where
    jfieldOf object = object.start

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "offset" Attachment a where
    jfieldOf object = object.offset

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "baseX" Attachment a where
    jfieldOf object = object.baseX

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "baseY" Attachment a where
    jfieldOf object = object.baseY

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "lastX" Attachment a where
    jfieldOf object = object.lastX

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "lastY" Attachment a where
    jfieldOf object = object.lastY

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Attachment
newRecord_ = do
    header_ <- newJavaHeader
    base_ <- newIORef javaNull
    dx <- newIORef 0
    dy <- newIORef 0
    start <- newIORef 0
    offset <- newIORef 0
    baseX <- newIORef 0.0
    baseY <- newIORef 0.0
    lastX <- newIORef 0.0
    lastY <- newIORef 0.0
    let this = Attachment header_ base_ dx dy start offset baseX baseY lastX lastY
    jregisterLevel header_ this
    jregisterMethod header_ "apply" (\() -> apply_impl this)
    pure this

initFields_ :: Attachment -> IO ()
initFields_ this = do
    pure ()

new_2 :: GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO Attachment
new_2 child base_ = do
    this <- newRecord_
    init_2 this child base_
    pure this

init_2 :: Attachment -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO ()
init_2 this child base_ = do
        initFields_ this
        jset (this).base_ (base_)
        hoisted_N66815 <- (GDObject.angle_j0 ((jget (base_).gdObject)))
        jset (this).start ((Prelude.fromIntegral (Prelude.fromIntegral hoisted_N66815 :: Int)))
        jset (this).baseX ((jmax (0.0001) (Prelude.abs (jget ((jget (base_).gdObject)).scaleX))))
        jset (this).baseY ((jmax (0.0001) (Prelude.abs (jget ((jget (base_).gdObject)).scaleY))))
        jset (this).lastX ((jget (this).baseX))
        jset (this).lastY ((jget (this).baseY))
        hoisted_N67157 <- (GDObject.angle_j0 ((jget (child).gdObject)))
        jset (this).offset ((jint (((Prelude.fromIntegral (Prelude.fromIntegral hoisted_N67157 :: Int))) - (jget (this).start))))
        hoisted_N67234 <- (GDObject.centerX ((jget (child).gdObject)))
        hoisted_N67264 <- (GDObject.centerX ((jget (base_).gdObject)))
        jset (this).dx ((jint (hoisted_N67234 - hoisted_N67264)))
        hoisted_N67324 <- (GDObject.centerY ((jget (child).gdObject)))
        hoisted_N67354 <- (GDObject.centerY ((jget (base_).gdObject)))
        jset (this).dy ((jint (hoisted_N67324 - hoisted_N67354)))
        pure ()


-- throws Exception
apply :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
apply object_ a1 = jmethod object_ "apply" (\() -> (apply_impl (javaCast object_ :: Attachment))) () a1

apply_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
apply_super object_ a1 = (apply_impl (javaCast object_ :: Attachment)) a1

apply_impl :: Attachment -> GDGameLayer.GDGameLayer -> IO (())
apply_impl this child = do
        hoisted_N67473 <- (GDObject.angle_j0 ((jget ((jget (this).base_)).gdObject)))
        angle <- jpure ((Prelude.fromIntegral (Prelude.fromIntegral hoisted_N67473 :: Int)))
        radians <- jpure (((Prelude.fromIntegral (jint (angle - (jget (this).start)))) * pi / 180))
        cos <- jpure ((Prelude.cos radians))
        sin <- jpure ((Prelude.sin radians))
        sx <- jpure ((jmax (0.0001) (Prelude.abs (jget ((jget ((jget (this).base_)).gdObject)).scaleX))))
        sy <- jpure ((jmax (0.0001) (Prelude.abs (jget ((jget ((jget (this).base_)).gdObject)).scaleY))))
        dx <- jpure ((jf2d ((((Prelude.fromIntegral (jget (this).dx))) * sx) / (jget (this).baseX))))
        dy <- jpure ((jf2d ((((Prelude.fromIntegral (jget (this).dy))) * sy) / (jget (this).baseY))))
        when ((sx /= (jget (this).lastX)) || (sy /= (jget (this).lastY))) $ do
            jset ((jget (child).gdObject)).scaleX (((jget ((jget (child).gdObject)).scaleX) * (sx / (jget (this).lastX))))
            jset ((jget (child).gdObject)).scaleY (((jget ((jget (child).gdObject)).scaleY) * (sy / (jget (this).lastY))))
            Control.Monad.void (GDGameLayer.updateSize child)
            jset (this).lastX (sx)
            jset (this).lastY (sy)
        hoisted_N68482 <- jpure ((jget (this).base_))
        hoisted_N68464 <- (GDObject.centerX ((jget (hoisted_N68482).gdObject)))
        hoisted_N68588 <- jpure ((jget ((jget (child).gdObject)).width))
        hoisted_N68654 <- jpure ((jget (this).base_))
        hoisted_N68636 <- (GDObject.centerY ((jget (hoisted_N68654).gdObject)))
        hoisted_N68760 <- jpure ((jget ((jget (child).gdObject)).height))
        hoisted_N68798 <- (GDGameLayer.getZP child)
        Control.Monad.void (GDGameLayer.setPosition child (jint ((jint (hoisted_N68464 + (jint (Prelude.fromIntegral (jroundd ((dx * cos) - (dy * sin))))))) - (jidiv hoisted_N68588 2))) (jint ((jint (hoisted_N68636 + (jint (Prelude.fromIntegral (jroundd ((dx * sin) + (dy * cos))))))) - (jidiv hoisted_N68760 2))) (hoisted_N68798))
        Control.Monad.void (GDObject.setAngle_j2 ((jget (child).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral ((jint (angle + (jget (this).offset)))) :: Int16)) child)
        Control.Monad.void (GDGameLayer.updateGDObject child (0 :: Int64))
        pure ()


