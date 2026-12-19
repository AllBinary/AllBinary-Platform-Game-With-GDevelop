{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.game.layer
module GDAnimationBehaviorBaseFactory where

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
import qualified GDAnimationBehaviorBase -- same package or java.lang

default (Int, Int64, Double)

data GDAnimationBehaviorBaseFactory = GDAnimationBehaviorBaseFactory
    { header_ :: JavaHeader
    }

instance JavaNull GDAnimationBehaviorBaseFactory where
    javaNull = javaNullRecord "GDAnimationBehaviorBaseFactory"

instance JavaEquals GDAnimationBehaviorBaseFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDAnimationBehaviorBaseFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDAnimationBehaviorBaseFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDAnimationBehaviorBaseFactory"

instance_ :: GDAnimationBehaviorBaseFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDAnimationBehaviorBaseFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDAnimationBehaviorBaseFactory header_
    jregisterLevel header_ this
    jregisterMethod header_ "create" (\() -> create_impl this)
    pure this

initFields_ :: GDAnimationBehaviorBaseFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDAnimationBehaviorBaseFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDAnimationBehaviorBaseFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDAnimationBehaviorBaseFactory)
getInstance = do
        jpure (GDAnimationBehaviorBaseFactory.instance_)


create :: (JavaObjectClass this_) => this_ -> IO (GDAnimationBehaviorBase.GDAnimationBehaviorBase)
create object_ = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: GDAnimationBehaviorBaseFactory))) ()

create_super :: (JavaObjectClass this_) => this_ -> IO (GDAnimationBehaviorBase.GDAnimationBehaviorBase)
create_super object_ = (create_impl (javaCast object_ :: GDAnimationBehaviorBaseFactory))

create_impl :: GDAnimationBehaviorBaseFactory -> IO (GDAnimationBehaviorBase.GDAnimationBehaviorBase)
create_impl this = do
        (GDAnimationBehaviorBase.getInstance)


