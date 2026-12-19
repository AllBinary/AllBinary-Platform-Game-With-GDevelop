{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
module GDMultipleInstructionMetadata where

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
import qualified GDExpressionMetadata -- same package or java.lang
import qualified GDInstructionMetadata -- same package or java.lang

default (Int, Int64, Double)

data GDMultipleInstructionMetadata = GDMultipleInstructionMetadata
    { header_ :: JavaHeader
    , expression :: IORef (GDExpressionMetadata.GDExpressionMetadata)
    , conditionInstructionMetadata :: IORef (GDInstructionMetadata.GDInstructionMetadata)
    , actionInstructionMetadata :: IORef (GDInstructionMetadata.GDInstructionMetadata)
    }

instance JavaNull GDMultipleInstructionMetadata where
    javaNull = javaNullRecord "GDMultipleInstructionMetadata"

instance JavaEquals GDMultipleInstructionMetadata where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDMultipleInstructionMetadata where
    (==) = jrecordEquals

instance JavaObjectClass GDMultipleInstructionMetadata where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata"

instance (a ~ (GDExpressionMetadata.GDExpressionMetadata)) => JavaFieldOf.JFieldOf "expression" GDMultipleInstructionMetadata a where
    jfieldOf object = object.expression

instance (a ~ (GDInstructionMetadata.GDInstructionMetadata)) => JavaFieldOf.JFieldOf "conditionInstructionMetadata" GDMultipleInstructionMetadata a where
    jfieldOf object = object.conditionInstructionMetadata

instance (a ~ (GDInstructionMetadata.GDInstructionMetadata)) => JavaFieldOf.JFieldOf "actionInstructionMetadata" GDMultipleInstructionMetadata a where
    jfieldOf object = object.actionInstructionMetadata

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDMultipleInstructionMetadata
newRecord_ = do
    header_ <- newJavaHeader
    expression <- newIORef javaNull
    conditionInstructionMetadata <- newIORef javaNull
    actionInstructionMetadata <- newIORef javaNull
    let this = GDMultipleInstructionMetadata header_ expression conditionInstructionMetadata actionInstructionMetadata
    jregisterLevel header_ this
    jregisterMethod header_ "addParameter" (\() -> addParameter_impl this)
    jregisterMethod header_ "useStandardParameters" (\() -> useStandardParameters_impl this)
    pure this

initFields_ :: GDMultipleInstructionMetadata -> IO ()
initFields_ this = do
    pure ()

new_3 :: GDExpressionMetadata.GDExpressionMetadata -> GDInstructionMetadata.GDInstructionMetadata -> GDInstructionMetadata.GDInstructionMetadata -> IO GDMultipleInstructionMetadata
new_3 expression conditionInstructionMetadata actionInstructionMetadata = do
    this <- newRecord_
    init_3 this expression conditionInstructionMetadata actionInstructionMetadata
    pure this

init_3 :: GDMultipleInstructionMetadata -> GDExpressionMetadata.GDExpressionMetadata -> GDInstructionMetadata.GDInstructionMetadata -> GDInstructionMetadata.GDInstructionMetadata -> IO ()
init_3 this expression conditionInstructionMetadata actionInstructionMetadata = do
        initFields_ this
        jset (this).expression (expression)
        jset (this).conditionInstructionMetadata (conditionInstructionMetadata)
        jset (this).actionInstructionMetadata (actionInstructionMetadata)
        pure ()


addParameter :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Bool -> IO (GDMultipleInstructionMetadata)
addParameter object_ a1 a2 a3 a4 = jmethod object_ "addParameter" (\() -> (addParameter_impl (javaCast object_ :: GDMultipleInstructionMetadata))) () a1 a2 a3 a4

addParameter_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Bool -> IO (GDMultipleInstructionMetadata)
addParameter_super object_ a1 a2 a3 a4 = (addParameter_impl (javaCast object_ :: GDMultipleInstructionMetadata)) a1 a2 a3 a4

addParameter_impl :: GDMultipleInstructionMetadata -> String -> String -> String -> Bool -> IO (GDMultipleInstructionMetadata)
addParameter_impl this type_ label optionalObjectType parameterIsOptional = do
        Control.Monad.void (GDExpressionMetadata.addParameter ((jget (this).expression)) type_ label optionalObjectType parameterIsOptional)
        Control.Monad.void (GDInstructionMetadata.addParameter ((jget (this).conditionInstructionMetadata)) type_ label optionalObjectType parameterIsOptional)
        Control.Monad.void (GDInstructionMetadata.addParameter ((jget (this).actionInstructionMetadata)) type_ label optionalObjectType parameterIsOptional)
        jpure (this)


useStandardParameters :: (JavaObjectClass this_) => this_ -> String -> IO (GDMultipleInstructionMetadata)
useStandardParameters object_ a1 = jmethod object_ "useStandardParameters" (\() -> (useStandardParameters_impl (javaCast object_ :: GDMultipleInstructionMetadata))) () a1

useStandardParameters_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDMultipleInstructionMetadata)
useStandardParameters_super object_ a1 = (useStandardParameters_impl (javaCast object_ :: GDMultipleInstructionMetadata)) a1

useStandardParameters_impl :: GDMultipleInstructionMetadata -> String -> IO (GDMultipleInstructionMetadata)
useStandardParameters_impl this type_ = do
        Control.Monad.void (GDInstructionMetadata.useStandardRelationalOperatorParameters ((jget (this).conditionInstructionMetadata)) type_)
        Control.Monad.void (GDInstructionMetadata.useStandardOperatorParameters ((jget (this).actionInstructionMetadata)) type_)
        jpure (this)


