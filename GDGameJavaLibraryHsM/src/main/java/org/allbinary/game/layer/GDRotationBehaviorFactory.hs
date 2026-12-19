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
module GDRotationBehaviorFactory (module GDRotationBehaviorFactory, module GDAnimationBehaviorBaseFactory) where

import GDAnimationBehaviorBaseFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, create, create_super, create_impl, instance_)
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
import qualified GDRotationBehavior -- same package or java.lang
import qualified GDAnimationBehaviorBase -- same package or java.lang
import qualified GDAnimationBehaviorBaseFactory

default (Int, Int64, Double)

data GDRotationBehaviorFactory = GDRotationBehaviorFactory
    { header_ :: JavaHeader
    , base :: GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory
    }

instance JavaNull GDRotationBehaviorFactory where
    javaNull = javaNullRecord "GDRotationBehaviorFactory"

instance JavaEquals GDRotationBehaviorFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDRotationBehaviorFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDRotationBehaviorFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDRotationBehaviorFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory) a => JavaFieldOf.JFieldOf n GDRotationBehaviorFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: GDRotationBehaviorFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GDRotationBehaviorFactory
newRecord_ = do
    base <- GDAnimationBehaviorBaseFactory.newRecord_
    let header_ = base.header_
    let this = GDRotationBehaviorFactory header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "create" (\() -> create_impl this)
    pure this

initFields_ :: GDRotationBehaviorFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDRotationBehaviorFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDRotationBehaviorFactory -> IO ()
init_ this = do
    GDAnimationBehaviorBaseFactory.init_ this.base
    initFields_ this


getInstance :: IO (GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory)
getInstance = do
        jpure ((javaCast GDRotationBehaviorFactory.instance_ :: GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory))


create :: (JavaObjectClass this_) => this_ -> IO (GDAnimationBehaviorBase.GDAnimationBehaviorBase)
create object_ = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: GDRotationBehaviorFactory))) ()

create_super :: (JavaObjectClass this_) => this_ -> IO (GDAnimationBehaviorBase.GDAnimationBehaviorBase)
create_super object_ = (create_impl (javaCast object_ :: GDRotationBehaviorFactory))

create_impl :: GDRotationBehaviorFactory -> IO (GDAnimationBehaviorBase.GDAnimationBehaviorBase)
create_impl this = do
        (fmap (\value_ -> javaCast value_ :: GDAnimationBehaviorBase.GDAnimationBehaviorBase) (GDRotationBehavior.new_))


