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
-- package org.allbinary.game.canvas
module GDGameHelpPaintable (module GDGameHelpPaintable, module HelpPaintable) where

import HelpPaintable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, sINGLETON)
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
import qualified HelpPaintable -- org.allbinary.game.paint.help.HelpPaintable
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory

default (Int, Int64, Double)

data GDGameHelpPaintable = GDGameHelpPaintable
    { header_ :: JavaHeader
    , base :: HelpPaintable.HelpPaintable
    }

instance JavaNull GDGameHelpPaintable where
    javaNull = javaNullRecord "GDGameHelpPaintable"

instance JavaEquals GDGameHelpPaintable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameHelpPaintable where
    (==) = jrecordEquals

instance JavaObjectClass GDGameHelpPaintable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGameHelpPaintable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HelpPaintable.HelpPaintable) a => JavaFieldOf.JFieldOf n GDGameHelpPaintable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

sINGLETON :: IORef (HelpPaintable.HelpPaintable)
{-# NOINLINE sINGLETON #-}
sINGLETON = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: HelpPaintable.HelpPaintable) (new_)) >>= newIORef)

newRecord_ :: IO GDGameHelpPaintable
newRecord_ = do
    base <- HelpPaintable.newRecord_
    let header_ = base.header_
    let this = GDGameHelpPaintable header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: GDGameHelpPaintable -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (HelpPaintable.HelpPaintable)
getInstance = do
        jpure ((jget GDGameHelpPaintable.sINGLETON))

new_ :: IO GDGameHelpPaintable
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameHelpPaintable -> IO ()
init_ this = do
        HelpPaintable.init_3 this.base ("Help Screen") (jget ((jio (BasicColorFactory.getInstance))).bLACK) (jget ((jio (BasicColorFactory.getInstance))).rED)
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (HelpPaintable.setInputInfoP this (jarrayFromList ["Line 1", "Line 2"]))
        pure ()


