{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions
module GDPlatformExtension (module GDPlatformExtension, module GDBehaviorMetadata) where

import GDBehaviorMetadata hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, nAMESPACE_SEP)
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
import qualified GDBehaviorMetadata -- org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata
import qualified GDProjectBehavior -- org.allbinary.gdevelop.project.GDProjectBehavior
import qualified GDProjectBehaviorsSharedData -- org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
import qualified StringUtil -- org.allbinary.logic.string.StringUtil

default (Int, Int64, Double)

data GDPlatformExtension = GDPlatformExtension
    { header_ :: JavaHeader
    , base :: GDBehaviorMetadata.GDBehaviorMetadata
    , nAMESPACE_SEP :: IORef (String)
    }

instance JavaNull GDPlatformExtension where
    javaNull = javaNullRecord "GDPlatformExtension"

instance JavaEquals GDPlatformExtension where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPlatformExtension where
    (==) = jrecordEquals

instance JavaObjectClass GDPlatformExtension where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.GDPlatformExtension"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDBehaviorMetadata.GDBehaviorMetadata) a => JavaFieldOf.JFieldOf n GDPlatformExtension a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nAMESPACE_SEP" GDPlatformExtension a where
    jfieldOf object = object.nAMESPACE_SEP

instance_ :: GDPlatformExtension
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GDPlatformExtension
newRecord_ = do
    base <- GDBehaviorMetadata.newRecord_
    let header_ = base.header_
    nAMESPACE_SEP <- newIORef ""
    let this = GDPlatformExtension header_ base nAMESPACE_SEP
    jregisterLevel header_ this
    pure this

initFields_ :: GDPlatformExtension -> IO ()
initFields_ this = do
    jset this.nAMESPACE_SEP ("::")
    pure ()


getInstance :: IO (GDPlatformExtension)
getInstance = do
        jpure (GDPlatformExtension.instance_)

new_ :: IO GDPlatformExtension
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPlatformExtension -> IO ()
init_ this = do
        GDBehaviorMetadata.init_10 this.base (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (GDProjectBehavior.nULL_GDBEHAVIOR) (GDProjectBehaviorsSharedData.nULL_GDBEHAVIORSHAREDDATA)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


