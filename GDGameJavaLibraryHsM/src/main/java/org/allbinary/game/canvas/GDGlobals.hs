{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDGlobals where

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
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil

default (Int, Int64, Double)

data GDGlobals = GDGlobals
    { header_ :: JavaHeader
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , groupFactory :: IORef (GroupFactory.GroupFactory)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    }

instance JavaNull GDGlobals where
    javaNull = javaNullRecord "GDGlobals"

instance JavaEquals GDGlobals where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGlobals where
    (==) = jrecordEquals

instance JavaObjectClass GDGlobals where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGlobals"

instance (a ~ (NullUtil.NullUtil)) => JavaFieldOf.JFieldOf "nullUtil" GDGlobals a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) => JavaFieldOf.JFieldOf "arrayUtil" GDGlobals a where
    jfieldOf object = object.arrayUtil

instance (a ~ (GroupFactory.GroupFactory)) => JavaFieldOf.JFieldOf "groupFactory" GDGlobals a where
    jfieldOf object = object.groupFactory

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" GDGlobals a where
    jfieldOf object = object.commonStrings

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGlobals
newRecord_ = do
    header_ <- newJavaHeader
    nullUtil <- newIORef javaNull
    arrayUtil <- newIORef javaNull
    groupFactory <- newIORef javaNull
    commonStrings <- newIORef javaNull
    let this = GDGlobals header_ nullUtil arrayUtil groupFactory commonStrings
    jregisterLevel header_ this
    pure this

initFields_ :: GDGlobals -> IO ()
initFields_ this = do
    jset this.nullUtil =<< (NullUtil.getInstance)
    jset this.arrayUtil =<< (ArrayUtil.getInstance)
    jset this.groupFactory =<< (GroupFactory.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_ :: IO GDGlobals
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGlobals -> IO ()
init_ this = do
    initFields_ this


