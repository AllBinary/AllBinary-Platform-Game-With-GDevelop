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
-- package org.allbinary.logic.system.security.licensing
module GDGameClientInformationInterfaceFactory (module GDGameClientInformationInterfaceFactory, module ClientInformationFactory) where

import ClientInformationFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getFactoryInstance, getFactoryInstance_super, getFactoryInstance_impl, getInstance, getInstance_super, getInstance_impl, instance_)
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
import qualified GDGamePCClientInformation -- same package or java.lang
import qualified ClientInformation -- same package or java.lang
import qualified ClientInformationFactory

default (Int, Int64, Double)

data GDGameClientInformationInterfaceFactory = GDGameClientInformationInterfaceFactory
    { header_ :: JavaHeader
    , base :: ClientInformationFactory.ClientInformationFactory
    }

instance JavaNull GDGameClientInformationInterfaceFactory where
    javaNull = javaNullRecord "GDGameClientInformationInterfaceFactory"

instance JavaEquals GDGameClientInformationInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameClientInformationInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDGameClientInformationInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ClientInformationFactory.ClientInformationFactory) a => JavaFieldOf.JFieldOf n GDGameClientInformationInterfaceFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: ClientInformationFactory.ClientInformationFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: ClientInformationFactory.ClientInformationFactory) (new_)))

newRecord_ :: IO GDGameClientInformationInterfaceFactory
newRecord_ = do
    base <- ClientInformationFactory.newRecord_
    let header_ = base.header_
    let this = GDGameClientInformationInterfaceFactory header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "getInstance" (\() -> getInstance_impl this)
    pure this

initFields_ :: GDGameClientInformationInterfaceFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDGameClientInformationInterfaceFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameClientInformationInterfaceFactory -> IO ()
init_ this = do
    ClientInformationFactory.init_ this.base
    initFields_ this


getFactoryInstance :: IO (ClientInformationFactory.ClientInformationFactory)
getFactoryInstance = do
        jpure (GDGameClientInformationInterfaceFactory.instance_)


getInstance :: (JavaObjectClass this_) => this_ -> IO (ClientInformation.ClientInformation)
getInstance object_ = jmethod object_ "getInstance" (\() -> (getInstance_impl (javaCast object_ :: GDGameClientInformationInterfaceFactory))) ()

getInstance_super :: (JavaObjectClass this_) => this_ -> IO (ClientInformation.ClientInformation)
getInstance_super object_ = (getInstance_impl (javaCast object_ :: GDGameClientInformationInterfaceFactory))

getInstance_impl :: GDGameClientInformationInterfaceFactory -> IO (ClientInformation.ClientInformation)
getInstance_impl this = do
        jpure ((javaCast GDGamePCClientInformation.instance_ :: ClientInformation.ClientInformation))


