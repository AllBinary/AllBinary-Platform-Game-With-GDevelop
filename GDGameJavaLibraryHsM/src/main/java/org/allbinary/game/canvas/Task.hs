{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Task where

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

data Task = Task
    { header_ :: JavaHeader
    , title :: IORef (String)
    , target :: IORef (Int)
    , reward :: IORef (Int)
    , progress :: IORef (Int)
    , claimed :: IORef (Bool)
    }

instance JavaNull Task where
    javaNull = javaNullRecord "Task"

instance JavaEquals Task where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Task where
    (==) = jrecordEquals

instance JavaObjectClass Task where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Task"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "title" Task a where
    jfieldOf object = object.title

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "target" Task a where
    jfieldOf object = object.target

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "reward" Task a where
    jfieldOf object = object.reward

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "progress" Task a where
    jfieldOf object = object.progress

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "claimed" Task a where
    jfieldOf object = object.claimed

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Task
newRecord_ = do
    header_ <- newJavaHeader
    title <- newIORef ""
    target <- newIORef 0
    reward <- newIORef 0
    progress <- newIORef 0
    claimed <- newIORef False
    let this = Task header_ title target reward progress claimed
    jregisterLevel header_ this
    pure this

initFields_ :: Task -> IO ()
initFields_ this = do
    pure ()

new_3 :: String -> Int -> Int -> IO Task
new_3 title target reward = do
    this <- newRecord_
    init_3 this title target reward
    pure this

init_3 :: Task -> String -> Int -> Int -> IO ()
init_3 this title target reward = do
        initFields_ this
        jset (this).title (jforceString (title))
        jset (this).target ((jmax (1) (target)))
        jset (this).reward (reward)
        pure ()


