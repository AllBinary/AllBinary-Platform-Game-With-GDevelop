{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDCharacterSelectorCard where

import Prelude hiding (id)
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
import qualified ArrayList -- java.util.ArrayList
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage

default (Int, Int64, Double)

data GDCharacterSelectorCard = GDCharacterSelectorCard
    { header_ :: JavaHeader
    , id :: IORef (String)
    , name :: IORef (String)
    , description :: IORef (String)
    , animation :: IORef (String)
    , stats :: IORef (JavaArray (Int))
    , images :: IORef (JavaArray (GDWorldImage.GDWorldImage))
    , locked :: IORef (Bool)
    , price :: IORef (Int)
    }

instance JavaNull GDCharacterSelectorCard where
    javaNull = javaNullRecord "GDCharacterSelectorCard"

instance JavaEquals GDCharacterSelectorCard where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDCharacterSelectorCard where
    (==) = jrecordEquals

instance JavaObjectClass GDCharacterSelectorCard where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDCharacterSelectorCard"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "id" GDCharacterSelectorCard a where
    jfieldOf object = object.id

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDCharacterSelectorCard a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "description" GDCharacterSelectorCard a where
    jfieldOf object = object.description

instance (a ~ (String)) => JavaFieldOf.JFieldOf "animation" GDCharacterSelectorCard a where
    jfieldOf object = object.animation

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "stats" GDCharacterSelectorCard a where
    jfieldOf object = object.stats

instance (a ~ (JavaArray (GDWorldImage.GDWorldImage))) => JavaFieldOf.JFieldOf "images" GDCharacterSelectorCard a where
    jfieldOf object = object.images

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "locked" GDCharacterSelectorCard a where
    jfieldOf object = object.locked

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "price" GDCharacterSelectorCard a where
    jfieldOf object = object.price

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDCharacterSelectorCard
newRecord_ = do
    header_ <- newJavaHeader
    id <- newIORef ""
    name <- newIORef ""
    description <- newIORef ""
    animation <- newIORef ""
    stats <- newIORef javaNull
    images <- newIORef javaNull
    locked <- newIORef False
    price <- newIORef 0
    let this = GDCharacterSelectorCard header_ id name description animation stats images locked price
    jregisterLevel header_ this
    pure this

initFields_ :: GDCharacterSelectorCard -> IO ()
initFields_ this = do
    jset this.stats ((jnewArray (3) 0 :: JavaArray (Int)))
    jset this.images ((jnewArray (0) javaNull))
    pure ()

new_4 :: String -> String -> String -> String -> IO GDCharacterSelectorCard
new_4 id name description animation = do
    this <- newRecord_
    init_4 this id name description animation
    pure this

init_4 :: GDCharacterSelectorCard -> String -> String -> String -> String -> IO ()
init_4 this id name description animation = do
        initFields_ this
        jset (this).id (jforceString (id))
        jset (this).name (jforceString (name))
        jset (this).description (jforceString (description))
        jset (this).animation (jforceString (animation))
        pure ()


