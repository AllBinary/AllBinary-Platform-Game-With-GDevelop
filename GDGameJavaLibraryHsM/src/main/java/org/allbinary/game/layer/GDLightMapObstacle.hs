{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDLightMapObstacle where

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
import qualified GDGameLayer -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Arrays -- java.util.Arrays
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDLightMapObstacle = GDLightMapObstacle
    { header_ :: JavaHeader
    , layer :: IORef (GDGameLayer.GDGameLayer)
    , vertices :: IORef (JavaArray (Double))
    , world :: IORef (JavaArray (Double))
    , width :: IORef (Double)
    , height :: IORef (Double)
    }

instance JavaNull GDLightMapObstacle where
    javaNull = javaNullRecord "GDLightMapObstacle"

instance JavaEquals GDLightMapObstacle where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDLightMapObstacle where
    (==) = jrecordEquals

instance JavaObjectClass GDLightMapObstacle where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDLightMapObstacle"

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "layer" GDLightMapObstacle a where
    jfieldOf object = object.layer

instance (a ~ (JavaArray (Double))) => JavaFieldOf.JFieldOf "vertices" GDLightMapObstacle a where
    jfieldOf object = object.vertices

instance (a ~ (JavaArray (Double))) => JavaFieldOf.JFieldOf "world" GDLightMapObstacle a where
    jfieldOf object = object.world

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "width" GDLightMapObstacle a where
    jfieldOf object = object.width

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "height" GDLightMapObstacle a where
    jfieldOf object = object.height

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDLightMapObstacle
newRecord_ = do
    header_ <- newJavaHeader
    layer <- newIORef javaNull
    vertices <- newIORef javaNull
    world <- newIORef javaNull
    width <- newIORef 0.0
    height <- newIORef 0.0
    let this = GDLightMapObstacle header_ layer vertices world width height
    jregisterLevel header_ this
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: GDLightMapObstacle -> IO ()
initFields_ this = do
    pure ()

new_4 :: GDGameLayer.GDGameLayer -> Double -> Double -> JavaArray (Double) -> IO GDLightMapObstacle
new_4 layer width height vertices = do
    this <- newRecord_
    init_4 this layer width height vertices
    pure this

init_4 :: GDLightMapObstacle -> GDGameLayer.GDGameLayer -> Double -> Double -> JavaArray (Double) -> IO ()
init_4 this layer width height vertices = do
        initFields_ this
        jset (this).layer (layer)
        jset (this).width (width)
        jset (this).height (height)
        jset (this).vertices (vertices)
        jset (this).world ((jnewArray ((jlength vertices)) 0.0 :: JavaArray (Double)))
        pure ()


update :: (JavaObjectClass this_) => this_ -> IO (())
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: GDLightMapObstacle))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (())
update_super object_ = (update_impl (javaCast object_ :: GDLightMapObstacle))

update_impl :: GDLightMapObstacle -> IO (())
update_impl this = do
        hoisted_N66196 <- (GDObject.angle_j0 ((jget ((jget (this).layer)).gdObject)))
        angle <- jpure (((Prelude.fromIntegral hoisted_N66196) * pi / 180))
        cos <- jpure ((Prelude.cos angle))
        sin <- jpure ((Prelude.sin angle))
        w <- jpure ((jget ((jget ((jget (this).layer)).gdObject)).width))
        h <- jpure ((jget ((jget ((jget (this).layer)).gdObject)).height))
        forM_ [0, 0 + (2) .. (jlength (jget (this).vertices)) - 1] $ \i -> javaIteration (pure ()) $ do
            x <- jpure ((((((jindex ((jget (this).vertices)) (i)) / (jget (this).width)) - 0.5)) * ((Prelude.fromIntegral w))))
            y <- jpure ((((((jindex ((jget (this).vertices)) ((jint (i + 1)))) / (jget (this).height)) - 0.5)) * ((Prelude.fromIntegral h))))
            hoisted_N66772 <- jpure ((jget (this).world))
            hoisted_N66807 <- (GDGameLayer.getXP ((jget (this).layer)))
            jsetIndex hoisted_N66772 (i) ((((((Prelude.fromIntegral hoisted_N66807)) + (((Prelude.fromIntegral w)) * 0.5)) + (cos * x)) - (sin * y)))
            hoisted_N66946 <- jpure ((jget (this).world))
            hoisted_N66981 <- (GDGameLayer.getYP ((jget (this).layer)))
            jsetIndex hoisted_N66946 ((jint (i + 1))) ((((((Prelude.fromIntegral hoisted_N66981)) + (((Prelude.fromIntegral h)) * 0.5)) + (sin * x)) + (cos * y)))
        pure ()


