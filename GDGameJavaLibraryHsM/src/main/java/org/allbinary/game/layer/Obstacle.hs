{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module Obstacle where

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
import qualified ArrayList -- java.util.ArrayList
import qualified Arrays -- java.util.Arrays
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data Obstacle = Obstacle
    { header_ :: JavaHeader
    , layer :: IORef (GDGameLayer.GDGameLayer)
    , vertices :: IORef (JavaArray (Double))
    , world :: IORef (JavaArray (Double))
    , width :: IORef (Double)
    , height :: IORef (Double)
    }

instance JavaNull Obstacle where
    javaNull = javaNullRecord "Obstacle"

instance JavaEquals Obstacle where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Obstacle where
    (==) = jrecordEquals

instance JavaObjectClass Obstacle where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.Obstacle"

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "layer" Obstacle a where
    jfieldOf object = object.layer

instance (a ~ (JavaArray (Double))) => JavaFieldOf.JFieldOf "vertices" Obstacle a where
    jfieldOf object = object.vertices

instance (a ~ (JavaArray (Double))) => JavaFieldOf.JFieldOf "world" Obstacle a where
    jfieldOf object = object.world

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "width" Obstacle a where
    jfieldOf object = object.width

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "height" Obstacle a where
    jfieldOf object = object.height

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Obstacle
newRecord_ = do
    header_ <- newJavaHeader
    layer <- newIORef javaNull
    vertices <- newIORef javaNull
    world <- newIORef javaNull
    width <- newIORef 0.0
    height <- newIORef 0.0
    let this = Obstacle header_ layer vertices world width height
    jregisterLevel header_ this
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: Obstacle -> IO ()
initFields_ this = do
    pure ()

new_4 :: GDGameLayer.GDGameLayer -> Double -> Double -> JavaArray (Double) -> IO Obstacle
new_4 layer width height vertices = do
    this <- newRecord_
    init_4 this layer width height vertices
    pure this

init_4 :: Obstacle -> GDGameLayer.GDGameLayer -> Double -> Double -> JavaArray (Double) -> IO ()
init_4 this layer width height vertices = do
        initFields_ this
        jset (this).layer (layer)
        jset (this).width (width)
        jset (this).height (height)
        jset (this).vertices (vertices)
        jset (this).world ((jnewArray ((jlength vertices)) 0.0 :: JavaArray (Double)))
        pure ()


update :: (JavaObjectClass this_) => this_ -> IO (())
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: Obstacle))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (())
update_super object_ = (update_impl (javaCast object_ :: Obstacle))

update_impl :: Obstacle -> IO (())
update_impl this = do
        hoisted_N66151 <- (GDObject.angle_j0 ((jget ((jget (this).layer)).gdObject)))
        angle <- jpure (((hoisted_N66151) * pi / 180))
        cos <- jpure ((Prelude.cos angle))
        sin <- jpure ((Prelude.sin angle))
        w <- jpure ((jget ((jget ((jget (this).layer)).gdObject)).width))
        h <- jpure ((jget ((jget ((jget (this).layer)).gdObject)).height))
        forM_ [0, 0 + (2) .. (jlength (jget (this).vertices)) - 1] $ \i -> javaIteration (pure ()) $ do
            x <- jpure ((((((jindex ((jget (this).vertices)) (i)) / (jget (this).width)) - 0.5)) * (Prelude.fromIntegral w)))
            y <- jpure ((((((jindex ((jget (this).vertices)) ((jint (i + 1)))) / (jget (this).height)) - 0.5)) * (Prelude.fromIntegral h)))
            hoisted_N66645 <- jpure ((jget (this).world))
            hoisted_N66669 <- (GDGameLayer.getXP ((jget (this).layer)))
            jsetIndex hoisted_N66645 (i) ((((hoisted_N66669 + ((Prelude.fromIntegral w) * 0.5)) + (cos * x)) - (sin * y)))
            hoisted_N66779 <- jpure ((jget (this).world))
            hoisted_N66803 <- (GDGameLayer.getYP ((jget (this).layer)))
            jsetIndex hoisted_N66779 ((jint (i + 1))) ((((hoisted_N66803 + ((Prelude.fromIntegral h) * 0.5)) + (sin * x)) + (cos * y)))
        pure ()


