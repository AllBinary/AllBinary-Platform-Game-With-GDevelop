{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event
module GDExpression where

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

default (Int, Int64, Double)

data GDExpression = GDExpression
    { header_ :: JavaHeader
    , plainString :: IORef (String)
    }

instance JavaNull GDExpression where
    javaNull = javaNullRecord "GDExpression"

instance JavaEquals GDExpression where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDExpression where
    (==) = jrecordEquals

instance JavaObjectClass GDExpression where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.GDExpression"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "plainString" GDExpression a where
    jfieldOf object = object.plainString

newRecord_ :: IO GDExpression
newRecord_ = do
    header_ <- newJavaHeader
    plainString <- newIORef ""
    let this = GDExpression header_ plainString
    jregisterLevel header_ this
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: GDExpression -> IO ()
initFields_ this = do
    pure ()

new_1 :: String -> IO GDExpression
new_1 plainString = do
    this <- newRecord_
    init_1 this plainString
    pure this

init_1 :: GDExpression -> String -> IO ()
init_1 this plainString = do
        initFields_ this
        jset (this).plainString (plainString)
        pure ()


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: GDExpression))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: GDExpression))

toString_impl :: GDExpression -> IO (String)
toString_impl this = do
        jpure ((jget (this).plainString))


