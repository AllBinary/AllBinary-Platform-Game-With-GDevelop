{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDShopDialogItem where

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
import qualified HashMap -- java.util.HashMap
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage
import qualified JSONObject -- org.json.me.JSONObject

default (Int, Int64, Double)

data GDShopDialogItem = GDShopDialogItem
    { header_ :: JavaHeader
    , id :: IORef (String)
    , title :: IORef (String)
    , description :: IORef (String)
    , icon :: IORef (String)
    , category :: IORef (String)
    , base_ :: IORef (Int)
    , currency :: IORef (String)
    , lockReason :: IORef (String)
    , multiplier :: IORef (Double)
    , level :: IORef (Int)
    , max :: IORef (Int)
    , equip :: IORef (Bool)
    , locked :: IORef (Bool)
    }

instance JavaNull GDShopDialogItem where
    javaNull = javaNullRecord "GDShopDialogItem"

instance JavaEquals GDShopDialogItem where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDShopDialogItem where
    (==) = jrecordEquals

instance JavaObjectClass GDShopDialogItem where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDShopDialogItem"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "id" GDShopDialogItem a where
    jfieldOf object = object.id

instance (a ~ (String)) => JavaFieldOf.JFieldOf "title" GDShopDialogItem a where
    jfieldOf object = object.title

instance (a ~ (String)) => JavaFieldOf.JFieldOf "description" GDShopDialogItem a where
    jfieldOf object = object.description

instance (a ~ (String)) => JavaFieldOf.JFieldOf "icon" GDShopDialogItem a where
    jfieldOf object = object.icon

instance (a ~ (String)) => JavaFieldOf.JFieldOf "category" GDShopDialogItem a where
    jfieldOf object = object.category

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "base_" GDShopDialogItem a where
    jfieldOf object = object.base_

instance (a ~ (String)) => JavaFieldOf.JFieldOf "currency" GDShopDialogItem a where
    jfieldOf object = object.currency

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lockReason" GDShopDialogItem a where
    jfieldOf object = object.lockReason

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "multiplier" GDShopDialogItem a where
    jfieldOf object = object.multiplier

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "level" GDShopDialogItem a where
    jfieldOf object = object.level

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "max" GDShopDialogItem a where
    jfieldOf object = object.max

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "equip" GDShopDialogItem a where
    jfieldOf object = object.equip

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "locked" GDShopDialogItem a where
    jfieldOf object = object.locked

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDShopDialogItem
newRecord_ = do
    header_ <- newJavaHeader
    id <- newIORef ""
    title <- newIORef ""
    description <- newIORef ""
    icon <- newIORef ""
    category <- newIORef ""
    base_ <- newIORef 0
    currency <- newIORef ""
    lockReason <- newIORef ""
    multiplier <- newIORef 0.0
    level <- newIORef 0
    max <- newIORef 0
    equip <- newIORef False
    locked <- newIORef False
    let this = GDShopDialogItem header_ id title description icon category base_ currency lockReason multiplier level max equip locked
    jregisterLevel header_ this
    jregisterMethod header_ "price" (\() -> price_impl this)
    jregisterMethod header_ "maxed" (\() -> maxed_impl this)
    pure this

initFields_ :: GDShopDialogItem -> IO ()
initFields_ this = do
    jset this.currency ("Coins")
    jset this.lockReason ("")
    jset this.multiplier ((1 :: Double))
    jset this.max (1)
    pure ()

new_6 :: String -> String -> String -> Int -> String -> String -> IO GDShopDialogItem
new_6 id title description price icon category = do
    this <- newRecord_
    init_6 this id title description price icon category
    pure this

init_6 :: GDShopDialogItem -> String -> String -> String -> Int -> String -> String -> IO ()
init_6 this id title description price icon category = do
        initFields_ this
        jset (this).id (jforceString (id))
        jset (this).title (jforceString (title))
        jset (this).description (jforceString (description))
        jset (this).base_ ((jmax (0) (price)))
        jset (this).icon (jforceString (icon))
        jset (this).category (jforceString (category))
        pure ()


price :: (JavaObjectClass this_) => this_ -> IO (Int)
price object_ = jmethod object_ "price" (\() -> (price_impl (javaCast object_ :: GDShopDialogItem))) ()

price_super :: (JavaObjectClass this_) => this_ -> IO (Int)
price_super object_ = (price_impl (javaCast object_ :: GDShopDialogItem))

price_impl :: GDShopDialogItem -> IO (Int)
price_impl this = do
        hoisted_N66589 <- jpure ((jget (this).base_))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral (jmin (Prelude.fromIntegral (2147483647 :: Int)) (jroundd (((Prelude.fromIntegral hoisted_N66589)) * (((jget (this).multiplier)) ** ((Prelude.fromIntegral (jget (this).level)))))))))) :: Int32) :: Int))


maxed :: (JavaObjectClass this_) => this_ -> IO (Bool)
maxed object_ = jmethod object_ "maxed" (\() -> (maxed_impl (javaCast object_ :: GDShopDialogItem))) ()

maxed_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
maxed_super object_ = (maxed_impl (javaCast object_ :: GDShopDialogItem))

maxed_impl :: GDShopDialogItem -> IO (Bool)
maxed_impl this = do
        jpure ((((jget (this).max) > 0) && ((jget (this).level) >= (jget (this).max))))


