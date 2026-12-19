{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.game.layout
module GDObjectStrings where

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

data GDObjectStrings = GDObjectStrings
    { header_ :: JavaHeader
    , gDOBJECT :: IORef (String)
    , nAME :: IORef (String)
    , gD_GAME_LAYER_WAS_NULL :: IORef (String)
    , cALLING_GDNODE :: IORef (String)
    }

instance JavaNull GDObjectStrings where
    javaNull = javaNullRecord "GDObjectStrings"

instance JavaEquals GDObjectStrings where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDObjectStrings where
    (==) = jrecordEquals

instance JavaObjectClass GDObjectStrings where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDObjectStrings"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gDOBJECT" GDObjectStrings a where
    jfieldOf object = object.gDOBJECT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nAME" GDObjectStrings a where
    jfieldOf object = object.nAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gD_GAME_LAYER_WAS_NULL" GDObjectStrings a where
    jfieldOf object = object.gD_GAME_LAYER_WAS_NULL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cALLING_GDNODE" GDObjectStrings a where
    jfieldOf object = object.cALLING_GDNODE

instance_ :: GDObjectStrings
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDObjectStrings
newRecord_ = do
    header_ <- newJavaHeader
    gDOBJECT <- newIORef ""
    nAME <- newIORef ""
    gD_GAME_LAYER_WAS_NULL <- newIORef ""
    cALLING_GDNODE <- newIORef ""
    let this = GDObjectStrings header_ gDOBJECT nAME gD_GAME_LAYER_WAS_NULL cALLING_GDNODE
    jregisterLevel header_ this
    pure this

initFields_ :: GDObjectStrings -> IO ()
initFields_ this = do
    jset this.gDOBJECT ("GDObject")
    jset this.nAME ("name")
    jset this.gD_GAME_LAYER_WAS_NULL ("GDGameLayer was null")
    jset this.cALLING_GDNODE (" calling GDNode: ")
    pure ()

new_ :: IO GDObjectStrings
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDObjectStrings -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDObjectStrings)
getInstance = do
        jpure (GDObjectStrings.instance_)


