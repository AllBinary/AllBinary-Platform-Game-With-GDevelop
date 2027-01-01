{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Row where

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
import qualified GDSettingsDialogItem -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified JSONObject -- org.json.me.JSONObject

default (Int, Int64, Double)

data Row = Row
    { header_ :: JavaHeader
    , item :: IORef (GDSettingsDialogItem.GDSettingsDialogItem)
    , caption :: IORef (String)
    , category :: IORef (String)
    , description :: IORef (String)
    }

instance JavaNull Row where
    javaNull = javaNullRecord "Row"

instance JavaEquals Row where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Row where
    (==) = jrecordEquals

instance JavaObjectClass Row where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Row"

instance (a ~ (GDSettingsDialogItem.GDSettingsDialogItem)) => JavaFieldOf.JFieldOf "item" Row a where
    jfieldOf object = object.item

instance (a ~ (String)) => JavaFieldOf.JFieldOf "caption" Row a where
    jfieldOf object = object.caption

instance (a ~ (String)) => JavaFieldOf.JFieldOf "category" Row a where
    jfieldOf object = object.category

instance (a ~ (String)) => JavaFieldOf.JFieldOf "description" Row a where
    jfieldOf object = object.description

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Row
newRecord_ = do
    header_ <- newJavaHeader
    item <- newIORef javaNull
    caption <- newIORef ""
    category <- newIORef ""
    description <- newIORef ""
    let this = Row header_ item caption category description
    jregisterLevel header_ this
    pure this

initFields_ :: Row -> IO ()
initFields_ this = do
    jset this.description ("")
    pure ()

new_3 :: GDSettingsDialogItem.GDSettingsDialogItem -> String -> String -> IO Row
new_3 item caption category = do
    this <- newRecord_
    init_3 this item caption category
    pure this

init_3 :: Row -> GDSettingsDialogItem.GDSettingsDialogItem -> String -> String -> IO ()
init_3 this item caption category = do
        initFields_ this
        jset (this).item (item)
        jset (this).caption (jforceString (caption))
        jset (this).category (jforceString (category))
        pure ()


