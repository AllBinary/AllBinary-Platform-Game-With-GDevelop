{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDQuestUIItem where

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
import qualified LinkedHashMap -- java.util.LinkedHashMap
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDQuestUIItem = GDQuestUIItem
    { header_ :: JavaHeader
    , name :: IORef (String)
    , consumable :: IORef (Bool)
    , count :: IORef (Int)
    , equipped :: IORef (Bool)
    }

instance JavaNull GDQuestUIItem where
    javaNull = javaNullRecord "GDQuestUIItem"

instance JavaEquals GDQuestUIItem where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDQuestUIItem where
    (==) = jrecordEquals

instance JavaObjectClass GDQuestUIItem where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDQuestUIItem"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDQuestUIItem a where
    jfieldOf object = object.name

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "consumable" GDQuestUIItem a where
    jfieldOf object = object.consumable

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "count" GDQuestUIItem a where
    jfieldOf object = object.count

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "equipped" GDQuestUIItem a where
    jfieldOf object = object.equipped

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDQuestUIItem
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    consumable <- newIORef False
    count <- newIORef 0
    equipped <- newIORef False
    let this = GDQuestUIItem header_ name consumable count equipped
    jregisterLevel header_ this
    pure this

initFields_ :: GDQuestUIItem -> IO ()
initFields_ this = do
    pure ()

new_2 :: String -> Bool -> IO GDQuestUIItem
new_2 name consumable = do
    this <- newRecord_
    init_2 this name consumable
    pure this

init_2 :: GDQuestUIItem -> String -> Bool -> IO ()
init_2 this name consumable = do
        initFields_ this
        jset (this).name (jforceString (name))
        jset (this).consumable (consumable)
        pure ()


