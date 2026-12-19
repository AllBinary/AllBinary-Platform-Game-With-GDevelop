{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.project
module GDProjectBehaviorsSharedData where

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
import qualified StringUtil -- org.allbinary.logic.string.StringUtil

default (Int, Int64, Double)

data GDProjectBehaviorsSharedData = GDProjectBehaviorsSharedData
    { header_ :: JavaHeader
    , type_ :: IORef (String)
    }

instance JavaNull GDProjectBehaviorsSharedData where
    javaNull = javaNullRecord "GDProjectBehaviorsSharedData"

instance JavaEquals GDProjectBehaviorsSharedData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDProjectBehaviorsSharedData where
    (==) = jrecordEquals

instance JavaObjectClass GDProjectBehaviorsSharedData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" GDProjectBehaviorsSharedData a where
    jfieldOf object = object.type_

nULL_GDBEHAVIORSHAREDDATA :: GDProjectBehaviorsSharedData
{-# NOINLINE nULL_GDBEHAVIORSHAREDDATA #-}
nULL_GDBEHAVIORSHAREDDATA = unsafePerformIO ((new_1 (jget ((jio (StringUtil.getInstance))).nULL_STRING)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDProjectBehaviorsSharedData
newRecord_ = do
    header_ <- newJavaHeader
    type_ <- newIORef ""
    let this = GDProjectBehaviorsSharedData header_ type_
    jregisterLevel header_ this
    pure this

initFields_ :: GDProjectBehaviorsSharedData -> IO ()
initFields_ this = do
    pure ()

new_1 :: String -> IO GDProjectBehaviorsSharedData
new_1 type_ = do
    this <- newRecord_
    init_1 this type_
    pure this

init_1 :: GDProjectBehaviorsSharedData -> String -> IO ()
init_1 this type_ = do
        initFields_ this
        jset (this).type_ (type_)
        pure ()


