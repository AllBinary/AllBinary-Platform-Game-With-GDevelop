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
module GDGameInputMappingHelpPaintable (module GDGameInputMappingHelpPaintable, module InputMappingHelpPaintable) where

import InputMappingHelpPaintable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, paintXY, paintXY_super, paintXY_impl, paintThreedXYZ, paintThreedXYZ_super, paintThreedXYZ_impl, nextFrame, nextFrame_super, nextFrame_impl, sINGLETON)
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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameGameInputMappingFactory -- org.allbinary.game.gd.input.GDGameGameInputMappingFactory
import qualified AnimationInterface -- org.allbinary.animation.AnimationInterface
import qualified HelpPaintable -- org.allbinary.game.paint.help.HelpPaintable
import qualified InputMappingHelpPaintable -- org.allbinary.game.paint.help.InputMappingHelpPaintable
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory

default (Int, Int64, Double)

-- implements AnimationInterface
data GDGameInputMappingHelpPaintable = GDGameInputMappingHelpPaintable
    { header_ :: JavaHeader
    , base :: InputMappingHelpPaintable.InputMappingHelpPaintable
    }

instance JavaNull GDGameInputMappingHelpPaintable where
    javaNull = javaNullRecord "GDGameInputMappingHelpPaintable"

instance JavaEquals GDGameInputMappingHelpPaintable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameInputMappingHelpPaintable where
    (==) = jrecordEquals

instance JavaObjectClass GDGameInputMappingHelpPaintable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGameInputMappingHelpPaintable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (InputMappingHelpPaintable.InputMappingHelpPaintable) a => JavaFieldOf.JFieldOf n GDGameInputMappingHelpPaintable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

sINGLETON :: IORef (HelpPaintable.HelpPaintable)
{-# NOINLINE sINGLETON #-}
sINGLETON = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: HelpPaintable.HelpPaintable) (new_)) >>= newIORef)

newRecord_ :: IO GDGameInputMappingHelpPaintable
newRecord_ = do
    base <- InputMappingHelpPaintable.newRecord_
    let header_ = base.header_
    let this = GDGameInputMappingHelpPaintable header_ base
    jregisterLevel header_ this
    AnimationInterface.registerInterface_ header_
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    jregisterMethod header_ "paintThreedXYZ" (\() -> paintThreedXYZ_impl this)
    jregisterMethod header_ "nextFrame" (\() -> nextFrame_impl this)
    pure this

initFields_ :: GDGameInputMappingHelpPaintable -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (HelpPaintable.HelpPaintable)
getInstance = do
        jpure ((jget GDGameInputMappingHelpPaintable.sINGLETON))

new_ :: IO GDGameInputMappingHelpPaintable
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameInputMappingHelpPaintable -> IO ()
init_ this = do
        InputMappingHelpPaintable.init_3 this.base (jio (GDGameGameInputMappingFactory.get ((jio (GDGameGameInputMappingFactory.getInstance))))) (jget ((jio (BasicColorFactory.getInstance))).bLACK) (jget ((jio (BasicColorFactory.getInstance))).yELLOW)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: GDGameInputMappingHelpPaintable))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: GDGameInputMappingHelpPaintable)) a1 a2 a3

paintXY_impl :: GDGameInputMappingHelpPaintable -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics x y = do
        pure ()


paintThreedXYZ :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ object_ a1 a2 a3 a4 = jmethod object_ "paintThreedXYZ" (\() -> (paintThreedXYZ_impl (javaCast object_ :: GDGameInputMappingHelpPaintable))) () a1 a2 a3 a4

paintThreedXYZ_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_super object_ a1 a2 a3 a4 = (paintThreedXYZ_impl (javaCast object_ :: GDGameInputMappingHelpPaintable)) a1 a2 a3 a4

paintThreedXYZ_impl :: GDGameInputMappingHelpPaintable -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_impl this graphics x y z = do
        pure ()


-- throws Exception
nextFrame :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame object_ = jmethod object_ "nextFrame" (\() -> (nextFrame_impl (javaCast object_ :: GDGameInputMappingHelpPaintable))) ()

nextFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame_super object_ = (nextFrame_impl (javaCast object_ :: GDGameInputMappingHelpPaintable))

nextFrame_impl :: GDGameInputMappingHelpPaintable -> IO (())
nextFrame_impl this = do
        pure ()


