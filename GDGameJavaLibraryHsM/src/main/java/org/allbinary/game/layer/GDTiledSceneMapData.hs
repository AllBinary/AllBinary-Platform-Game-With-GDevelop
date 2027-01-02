{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDTiledSceneMapData where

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
import qualified HashMap -- java.util.HashMap
import qualified Arrays -- java.util.Arrays
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDTiledSceneMapData = GDTiledSceneMapData
    { header_ :: JavaHeader
    , layers :: IORef (JavaArray (JavaArray (Int)))
    , animated :: IORef (Bool)
    , tileSize :: IORef (Int)
    }

instance JavaNull GDTiledSceneMapData where
    javaNull = javaNullRecord "GDTiledSceneMapData"

instance JavaEquals GDTiledSceneMapData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDTiledSceneMapData where
    (==) = jrecordEquals

instance JavaObjectClass GDTiledSceneMapData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDTiledSceneMapData"

instance (a ~ (JavaArray (JavaArray (Int)))) => JavaFieldOf.JFieldOf "layers" GDTiledSceneMapData a where
    jfieldOf object = object.layers

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "animated" GDTiledSceneMapData a where
    jfieldOf object = object.animated

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "tileSize" GDTiledSceneMapData a where
    jfieldOf object = object.tileSize

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDTiledSceneMapData
newRecord_ = do
    header_ <- newJavaHeader
    layers <- newIORef javaNull
    animated <- newIORef False
    tileSize <- newIORef 0
    let this = GDTiledSceneMapData header_ layers animated tileSize
    jregisterLevel header_ this
    pure this

initFields_ :: GDTiledSceneMapData -> IO ()
initFields_ this = do
    pure ()

new_3 :: Int -> Bool -> JavaArray (String) -> IO GDTiledSceneMapData
new_3 tileSize animated layers = do
    this <- newRecord_
    init_3 this tileSize animated layers
    pure this

init_3 :: GDTiledSceneMapData -> Int -> Bool -> JavaArray (String) -> IO ()
init_3 this tileSize animated layers = do
        initFields_ this
        jset (this).tileSize (tileSize)
        jset (this).animated (animated)
        jset (this).layers ((jnewArray ((jlength layers)) javaNull))
        forM_ [0 .. (jlength layers) - 1] $ \i -> javaIteration (pure ()) $ do
            tokens <- (pure (jstringSplit (jindex layers (i)) ","))
            jsetIndex ((jget (this).layers)) (i) ((jnewArray ((jlength tokens)) 0 :: JavaArray (Int)))
            forM_ [0 .. (jlength tokens) - 1] $ \k -> javaIteration (pure ()) $ do
                hoisted_N66021 <- jpure ((jindex ((jget (this).layers)) (i)))
                assignedValue <- (jparseInt (jindex tokens (k)))
                jsetIndex hoisted_N66021 (k) (assignedValue)
        pure ()


