{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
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
-- package org.allbinary.game.layer.behavior
module DestroyOutsideBehavior (module DestroyOutsideBehavior, module GDBehavior) where

import GDBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, process_j3, process_j3_super, process_j3_impl, process, process_j4, process_j4_super, process_j4_impl, process, process_j6, process_j6_super, process_j6_impl, process, sceneWindowWidth, sceneWindowWidth_super, sceneWindowWidth_impl, sceneWindowHeight, sceneWindowHeight_super, sceneWindowHeight_impl, gdUtil)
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
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified GDBehavior

default (Int, Int64, Double)

data DestroyOutsideBehavior = DestroyOutsideBehavior
    { header_ :: JavaHeader
    , base :: GDBehavior.GDBehavior
    , gdUtil :: IORef (GDUtil.GDUtil)
    }

instance JavaNull DestroyOutsideBehavior where
    javaNull = javaNullRecord "DestroyOutsideBehavior"

instance JavaEquals DestroyOutsideBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DestroyOutsideBehavior where
    (==) = jrecordEquals

instance JavaObjectClass DestroyOutsideBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.behavior.DestroyOutsideBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDBehavior.GDBehavior) a => JavaFieldOf.JFieldOf n DestroyOutsideBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDUtil.GDUtil)) => JavaFieldOf.JFieldOf "gdUtil" DestroyOutsideBehavior a where
    jfieldOf object = object.gdUtil

newRecord_ :: IO DestroyOutsideBehavior
newRecord_ = do
    base <- GDBehavior.newRecord_
    let header_ = base.header_
    gdUtil <- newIORef javaNull
    let this = DestroyOutsideBehavior header_ base gdUtil
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_j3_impl this)
    jregisterMethod header_ "process_4" (\() -> process_j4_impl this)
    jregisterMethod header_ "process_6" (\() -> process_j6_impl this)
    jregisterMethod header_ "sceneWindowWidth" (\() -> sceneWindowWidth_impl this)
    jregisterMethod header_ "sceneWindowHeight" (\() -> sceneWindowHeight_impl this)
    pure this

initFields_ :: DestroyOutsideBehavior -> IO ()
initFields_ this = do
    jset this.gdUtil =<< (GDUtil.getInstance)
    pure ()

new_ :: IO DestroyOutsideBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: DestroyOutsideBehavior -> IO ()
init_ this = do
    GDBehavior.init_ this.base
    initFields_ this


process_j3 :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process_j3 object_ a1 a2 a3 = jmethod object_ "process" (\() -> (process_j3_impl (javaCast object_ :: DestroyOutsideBehavior))) () a1 a2 a3

process_j3_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process_j3_super object_ a1 a2 a3 = (process_j3_impl (javaCast object_ :: DestroyOutsideBehavior)) a1 a2 a3

process_j3_impl :: DestroyOutsideBehavior -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process_j3_impl this gameLayerList !index graphics = do
        (DestroyOutsideBehavior.process_j4 this gameLayerList index graphics (0 :: Double))


process_j4 :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> Double -> IO (Bool)
process_j4 object_ a1 a2 a3 a4 = jmethod object_ "process_4" (\() -> (process_j4_impl (javaCast object_ :: DestroyOutsideBehavior))) () a1 a2 a3 a4

process_j4_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> Double -> IO (Bool)
process_j4_super object_ a1 a2 a3 a4 = (process_j4_impl (javaCast object_ :: DestroyOutsideBehavior)) a1 a2 a3 a4

process_j4_impl :: DestroyOutsideBehavior -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> Double -> IO (Bool)
process_j4_impl this gameLayerList !index graphics !border = do
        hoisted_N66037 <- (DestroyOutsideBehavior.sceneWindowWidth this)
        hoisted_N66051 <- (DestroyOutsideBehavior.sceneWindowHeight this)
        (DestroyOutsideBehavior.process_j6 this gameLayerList index graphics (border) (hoisted_N66037) (hoisted_N66051))


process_j6 :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> Double -> Int -> Int -> IO (Bool)
process_j6 object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "process_6" (\() -> (process_j6_impl (javaCast object_ :: DestroyOutsideBehavior))) () a1 a2 a3 a4 a5 a6

process_j6_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> Double -> Int -> Int -> IO (Bool)
process_j6_super object_ a1 a2 a3 a4 a5 a6 = (process_j6_impl (javaCast object_ :: DestroyOutsideBehavior)) a1 a2 a3 a4 a5 a6

process_j6_impl :: DestroyOutsideBehavior -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> Double -> Int -> Int -> IO (Bool)
process_j6_impl this gameLayerList !index graphics !border !sceneWidth !sceneHeight = do
    javaCatchReturn $ do
        hoisted_N66208 <- (BasicArrayList.get gameLayerList index)
        gameLayer <- jpure ((javaCast hoisted_N66208 :: GDGameLayer.GDGameLayer))
        gdObject <- jpure ((jget (gameLayer).gdObject))
        when (gdObject == javaNull) $ do
            javaReturn (False :: Bool)
        when (((Prelude.fromIntegral (jget (gdObject).xP))) > (((Prelude.fromIntegral (jint (sceneWidth + (jio (GDObject.width_Method gdObject graphics)))))) + border)) $ do
            javaReturn (True :: Bool)
        when (((Prelude.fromIntegral (jget (gdObject).yP))) > (((Prelude.fromIntegral (jint (sceneHeight + (jio (GDObject.height_Method gdObject graphics)))))) + border)) $ do
            javaReturn (True :: Bool)
        when (((Prelude.fromIntegral (jint ((jget (gdObject).yP) + (jio (GDObject.height_Method gdObject graphics)))))) < (Prelude.negate border)) $ do
            javaReturn (True :: Bool)
        when (((Prelude.fromIntegral (jint ((jget (gdObject).xP) + (jio (GDObject.width_Method gdObject graphics)))))) < (Prelude.negate border)) $ do
            javaReturn (True :: Bool)
        jpure (False)

-- The Java overloads of process by their parameter count
class JArity_DestroyOutsideBehavior_process f_ where
    process :: f_
instance (JavaObjectClass this_, a1 ~ (BasicArrayList.BasicArrayList), a2 ~ (Int), a3 ~ (Graphics.Graphics), r_ ~ (Bool)) => JArity_DestroyOutsideBehavior_process (this_ -> a1 -> a2 -> a3 -> IO r_) where
    process = process_j3
instance (JavaObjectClass this_, a1 ~ (BasicArrayList.BasicArrayList), a2 ~ (Int), a3 ~ (Graphics.Graphics), a4 ~ (Double), r_ ~ (Bool)) => JArity_DestroyOutsideBehavior_process (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    process = process_j4
instance (JavaObjectClass this_, a1 ~ (BasicArrayList.BasicArrayList), a2 ~ (Int), a3 ~ (Graphics.Graphics), a4 ~ (Double), a5 ~ (Int), a6 ~ (Int), r_ ~ (Bool)) => JArity_DestroyOutsideBehavior_process (this_ -> a1 -> a2 -> a3 -> a4 -> a5 -> a6 -> IO r_) where
    process = process_j6


sceneWindowWidth :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowWidth object_ = jmethod object_ "sceneWindowWidth" (\() -> (sceneWindowWidth_impl (javaCast object_ :: DestroyOutsideBehavior))) ()

sceneWindowWidth_super :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowWidth_super object_ = (sceneWindowWidth_impl (javaCast object_ :: DestroyOutsideBehavior))

sceneWindowWidth_impl :: DestroyOutsideBehavior -> IO (Int)
sceneWindowWidth_impl this = do
        (GDUtil.sceneWindowWidth ((jget (this).gdUtil)))


sceneWindowHeight :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowHeight object_ = jmethod object_ "sceneWindowHeight" (\() -> (sceneWindowHeight_impl (javaCast object_ :: DestroyOutsideBehavior))) ()

sceneWindowHeight_super :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowHeight_super object_ = (sceneWindowHeight_impl (javaCast object_ :: DestroyOutsideBehavior))

sceneWindowHeight_impl :: DestroyOutsideBehavior -> IO (Int)
sceneWindowHeight_impl this = do
        (GDUtil.sceneWindowHeight ((jget (this).gdUtil)))


