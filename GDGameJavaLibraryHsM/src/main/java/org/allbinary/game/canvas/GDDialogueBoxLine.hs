{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDDialogueBoxLine where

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

data GDDialogueBoxLine = GDDialogueBoxLine
    { header_ :: JavaHeader
    , speaker :: IORef (String)
    , body :: IORef (String)
    , portrait :: IORef (String)
    }

instance JavaNull GDDialogueBoxLine where
    javaNull = javaNullRecord "GDDialogueBoxLine"

instance JavaEquals GDDialogueBoxLine where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDDialogueBoxLine where
    (==) = jrecordEquals

instance JavaObjectClass GDDialogueBoxLine where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDDialogueBoxLine"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "speaker" GDDialogueBoxLine a where
    jfieldOf object = object.speaker

instance (a ~ (String)) => JavaFieldOf.JFieldOf "body" GDDialogueBoxLine a where
    jfieldOf object = object.body

instance (a ~ (String)) => JavaFieldOf.JFieldOf "portrait" GDDialogueBoxLine a where
    jfieldOf object = object.portrait

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDDialogueBoxLine
newRecord_ = do
    header_ <- newJavaHeader
    speaker <- newIORef ""
    body <- newIORef ""
    portrait <- newIORef ""
    let this = GDDialogueBoxLine header_ speaker body portrait
    jregisterLevel header_ this
    pure this

initFields_ :: GDDialogueBoxLine -> IO ()
initFields_ this = do
    pure ()

new_3 :: String -> String -> String -> IO GDDialogueBoxLine
new_3 speaker body portrait = do
    this <- newRecord_
    init_3 this speaker body portrait
    pure this

init_3 :: GDDialogueBoxLine -> String -> String -> String -> IO ()
init_3 this speaker body portrait = do
        initFields_ this
        jset (this).speaker (jforceString (speaker))
        jset (this).body (jforceString (body))
        jset (this).portrait (jforceString (portrait))
        pure ()


