{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- To change this template, choose Tools | Templates 
-- and open the template in the editor.  
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDFlagResources (module GDFlagResources, module FlagGameResources) where

import FlagGameResources hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_)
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
import qualified Any -- same package or java.lang
import qualified FlagGameResources -- org.allbinary.game.layer.waypoint.FlagGameResources
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GDFlagResources = GDFlagResources
    { header_ :: JavaHeader
    , base :: FlagGameResources.FlagGameResources
    }

instance JavaNull GDFlagResources where
    javaNull = javaNullRecord "GDFlagResources"

instance JavaEquals GDFlagResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDFlagResources where
    (==) = jrecordEquals

instance JavaObjectClass GDFlagResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDFlagResources"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (FlagGameResources.FlagGameResources) a => JavaFieldOf.JFieldOf n GDFlagResources a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GDFlagResources
newRecord_ = do
    base <- FlagGameResources.newRecord_
    let header_ = base.header_
    let this = GDFlagResources header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: GDFlagResources -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (FlagGameResources.FlagGameResources)
getInstance = do
        readIORef GDFlagResources.instance_ >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue <- (fmap jtoObject (new_))
            jset GDFlagResources.instance_ (assignedValue)
        jpure ((javaCast (javaCast (jget GDFlagResources.instance_) :: GDFlagResources) :: FlagGameResources.FlagGameResources))

new_ :: IO GDFlagResources
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDFlagResources -> IO ()
init_ this = do
        FlagGameResources.init_ this.base
        initFields_ this
        rOOT <- jpure ("/gd_flag")
        sMALL <- jpure ("_64_by_64.png")
        mEDIUM <- jpure (sMALL)
        sIZE_FOUR <- jpure (sMALL)
        sIZE_FIVE <- jpure (sMALL)
        sIZE_SIX <- jpure (sMALL)
        sIZE <- jpure ((jarrayFromList [sMALL, mEDIUM, sIZE_FOUR, sIZE_FIVE, sIZE_SIX]))
        Control.Monad.void (FlagGameResources.init_super this.base rOOT sIZE)
        jset (JavaFieldOf.jfieldOf @"nAME" (this)) ("Player Waypoint")
        pure ()


