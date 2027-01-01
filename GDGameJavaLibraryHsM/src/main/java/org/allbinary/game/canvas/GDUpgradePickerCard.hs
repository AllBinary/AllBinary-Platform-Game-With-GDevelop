{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDUpgradePickerCard where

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

default (Int, Int64, Double)

data GDUpgradePickerCard = GDUpgradePickerCard
    { header_ :: JavaHeader
    , id :: IORef (String)
    , title :: IORef (String)
    , description :: IORef (String)
    , icon :: IORef (String)
    , rarity :: IORef (String)
    , badge :: IORef (String)
    , stat :: IORef (String)
    }

instance JavaNull GDUpgradePickerCard where
    javaNull = javaNullRecord "GDUpgradePickerCard"

instance JavaEquals GDUpgradePickerCard where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDUpgradePickerCard where
    (==) = jrecordEquals

instance JavaObjectClass GDUpgradePickerCard where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDUpgradePickerCard"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "id" GDUpgradePickerCard a where
    jfieldOf object = object.id

instance (a ~ (String)) => JavaFieldOf.JFieldOf "title" GDUpgradePickerCard a where
    jfieldOf object = object.title

instance (a ~ (String)) => JavaFieldOf.JFieldOf "description" GDUpgradePickerCard a where
    jfieldOf object = object.description

instance (a ~ (String)) => JavaFieldOf.JFieldOf "icon" GDUpgradePickerCard a where
    jfieldOf object = object.icon

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rarity" GDUpgradePickerCard a where
    jfieldOf object = object.rarity

instance (a ~ (String)) => JavaFieldOf.JFieldOf "badge" GDUpgradePickerCard a where
    jfieldOf object = object.badge

instance (a ~ (String)) => JavaFieldOf.JFieldOf "stat" GDUpgradePickerCard a where
    jfieldOf object = object.stat

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDUpgradePickerCard
newRecord_ = do
    header_ <- newJavaHeader
    id <- newIORef ""
    title <- newIORef ""
    description <- newIORef ""
    icon <- newIORef ""
    rarity <- newIORef ""
    badge <- newIORef ""
    stat <- newIORef ""
    let this = GDUpgradePickerCard header_ id title description icon rarity badge stat
    jregisterLevel header_ this
    jregisterMethod header_ "color" (\() -> color_impl this)
    pure this

initFields_ :: GDUpgradePickerCard -> IO ()
initFields_ this = do
    pure ()

new_7 :: String -> String -> String -> String -> String -> String -> String -> IO GDUpgradePickerCard
new_7 id title description icon rarity badge stat = do
    this <- newRecord_
    init_7 this id title description icon rarity badge stat
    pure this

init_7 :: GDUpgradePickerCard -> String -> String -> String -> String -> String -> String -> String -> IO ()
init_7 this id title description icon rarity badge stat = do
        initFields_ this
        jset (this).id (jforceString (id))
        jset (this).title (jforceString (title))
        jset (this).description (jforceString (description))
        jset (this).icon (jforceString (icon))
        jset (this).rarity (jforceString (rarity))
        jset (this).badge (jforceString (badge))
        jset (this).stat (jforceString (stat))
        pure ()


color :: (JavaObjectClass this_) => this_ -> IO (Int)
color object_ = jmethod object_ "color" (\() -> (color_impl (javaCast object_ :: GDUpgradePickerCard))) ()

color_super :: (JavaObjectClass this_) => this_ -> IO (Int)
color_super object_ = (color_impl (javaCast object_ :: GDUpgradePickerCard))

color_impl :: GDUpgradePickerCard -> IO (Int)
color_impl this = do
    javaCatchReturn $ do
        when (Prelude.map Data.Char.toLower "Legendary" == Prelude.map Data.Char.toLower (jget (this).rarity)) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0xffbd42) :: Int32) :: Int) :: Int)
        when (Prelude.map Data.Char.toLower "Epic" == Prelude.map Data.Char.toLower (jget (this).rarity)) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0xc48aff) :: Int32) :: Int) :: Int)
        when (Prelude.map Data.Char.toLower "Rare" == Prelude.map Data.Char.toLower (jget (this).rarity)) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0x61c9ff) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0x7be3b2) :: Int32) :: Int))


