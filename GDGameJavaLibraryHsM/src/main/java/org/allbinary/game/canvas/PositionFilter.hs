{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module PositionFilter where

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
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified Array -- java.lang.reflect.Array
import qualified NumberFormat -- java.text.NumberFormat
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDRichText -- org.allbinary.game.layer.GDRichText
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data PositionFilter = PositionFilter
    { header_ :: JavaHeader
    , target :: IORef (String)
    , horizontal :: IORef (Bool)
    , op :: IORef (String)
    , threshold :: IORef (String)
    , inverted :: IORef (Bool)
    }

instance JavaNull PositionFilter where
    javaNull = javaNullRecord "PositionFilter"

instance JavaEquals PositionFilter where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PositionFilter where
    (==) = jrecordEquals

instance JavaObjectClass PositionFilter where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.PositionFilter"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "target" PositionFilter a where
    jfieldOf object = object.target

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "horizontal" PositionFilter a where
    jfieldOf object = object.horizontal

instance (a ~ (String)) => JavaFieldOf.JFieldOf "op" PositionFilter a where
    jfieldOf object = object.op

instance (a ~ (String)) => JavaFieldOf.JFieldOf "threshold" PositionFilter a where
    jfieldOf object = object.threshold

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "inverted" PositionFilter a where
    jfieldOf object = object.inverted

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PositionFilter
newRecord_ = do
    header_ <- newJavaHeader
    target <- newIORef ""
    horizontal <- newIORef False
    op <- newIORef ""
    threshold <- newIORef ""
    inverted <- newIORef False
    let this = PositionFilter header_ target horizontal op threshold inverted
    jregisterLevel header_ this
    pure this

initFields_ :: PositionFilter -> IO ()
initFields_ this = do
    pure ()

new_5 :: String -> Bool -> String -> String -> Bool -> IO PositionFilter
new_5 target horizontal op threshold inverted = do
    this <- newRecord_
    init_5 this target horizontal op threshold inverted
    pure this

init_5 :: PositionFilter -> String -> Bool -> String -> String -> Bool -> IO ()
init_5 this target horizontal op threshold inverted = do
        initFields_ this
        jset (this).target (jforceString (target))
        jset (this).horizontal (horizontal)
        jset (this).op (jforceString (op))
        jset (this).threshold (jforceString (threshold))
        jset (this).inverted (inverted)
        pure ()


