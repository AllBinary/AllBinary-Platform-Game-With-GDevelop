{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDSkeletalSpriteTexture where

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
import qualified GDWorldImage -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDSkeletalSpriteTexture = GDSkeletalSpriteTexture
    { header_ :: JavaHeader
    , width :: IORef (Int)
    , height :: IORef (Int)
    , pixels :: IORef (JavaArray (Int))
    }

instance JavaNull GDSkeletalSpriteTexture where
    javaNull = javaNullRecord "GDSkeletalSpriteTexture"

instance JavaEquals GDSkeletalSpriteTexture where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSkeletalSpriteTexture where
    (==) = jrecordEquals

instance JavaObjectClass GDSkeletalSpriteTexture where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDSkeletalSpriteTexture"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDSkeletalSpriteTexture a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDSkeletalSpriteTexture a where
    jfieldOf object = object.height

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDSkeletalSpriteTexture a where
    jfieldOf object = object.pixels

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDSkeletalSpriteTexture
newRecord_ = do
    header_ <- newJavaHeader
    width <- newIORef 0
    height <- newIORef 0
    pixels <- newIORef javaNull
    let this = GDSkeletalSpriteTexture header_ width height pixels
    jregisterLevel header_ this
    pure this

initFields_ :: GDSkeletalSpriteTexture -> IO ()
initFields_ this = do
    pure ()

new_1 :: String -> IO GDSkeletalSpriteTexture
new_1 asset = do
    this <- newRecord_
    init_1 this asset
    pure this

init_1 :: GDSkeletalSpriteTexture -> String -> IO ()
init_1 this asset = do
        initFields_ this
        source <- (GDWorldImage.load asset)
        assignedValue <- (Image.getWidth source)
        jset (this).width (assignedValue)
        assignedValue <- (Image.getHeight source)
        jset (this).height (assignedValue)
        jset (this).pixels ((jnewArray ((jint ((jget (this).width) * (jget (this).height)))) 0 :: JavaArray (Int)))
        Control.Monad.void (Image.getRGB source (jget (this).pixels) 0 (jget (this).width) 0 0 (jget (this).width) (jget (this).height))
        pure ()


