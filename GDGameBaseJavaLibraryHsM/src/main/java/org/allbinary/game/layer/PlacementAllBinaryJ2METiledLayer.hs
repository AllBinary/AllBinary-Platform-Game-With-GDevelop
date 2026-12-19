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
-- package org.allbinary.game.layer
module PlacementAllBinaryJ2METiledLayer (module PlacementAllBinaryJ2METiledLayer, module AllBinaryJ2METiledLayer) where

import AllBinaryJ2METiledLayer hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, setPosition, setPosition_super, setPosition_impl, paint, paint_super, paint_impl, paintPlacementDebug, paintPlacementDebug_super, paintPlacementDebug_impl, colorArray)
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
import qualified BasicColor -- same package or java.lang
import qualified AllBinaryTiledLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified TiledLayer -- javax.microedition.lcdui.game.TiledLayer
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified AllBinaryJ2METiledLayer

default (Int, Int64, Double)

data PlacementAllBinaryJ2METiledLayer = PlacementAllBinaryJ2METiledLayer
    { header_ :: JavaHeader
    , base :: AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer
    , colorArray :: IORef (JavaArray (Int))
    }

instance JavaNull PlacementAllBinaryJ2METiledLayer where
    javaNull = javaNullRecord "PlacementAllBinaryJ2METiledLayer"

instance JavaEquals PlacementAllBinaryJ2METiledLayer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PlacementAllBinaryJ2METiledLayer where
    (==) = jrecordEquals

instance JavaObjectClass PlacementAllBinaryJ2METiledLayer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer) a => JavaFieldOf.JFieldOf n PlacementAllBinaryJ2METiledLayer a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "colorArray" PlacementAllBinaryJ2METiledLayer a where
    jfieldOf object = object.colorArray

newRecord_ :: IO PlacementAllBinaryJ2METiledLayer
newRecord_ = do
    base <- AllBinaryJ2METiledLayer.newRecord_
    let header_ = base.header_
    colorArray <- newIORef javaNull
    let this = PlacementAllBinaryJ2METiledLayer header_ base colorArray
    jregisterLevel header_ this
    jregisterMethod header_ "setPosition" (\() -> setPosition_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    jregisterMethod header_ "paintPlacementDebug" (\() -> paintPlacementDebug_impl this)
    pure this

initFields_ :: PlacementAllBinaryJ2METiledLayer -> IO ()
initFields_ this = do
    jset this.colorArray ((jarrayFromList [(jio (BasicColor.intValue ((jget ((jio (BasicColorFactory.getInstance))).rED)))), (jio (BasicColor.intValue ((jget ((jio (BasicColorFactory.getInstance))).gREEN)))), (jio (BasicColor.intValue ((jget ((jio (BasicColorFactory.getInstance))).yELLOW)))), (jio (BasicColor.intValue ((jget ((jio (BasicColorFactory.getInstance))).bLUE))))] :: JavaArray Int))
    pure ()

new_4 :: Int -> TiledLayer.TiledLayer -> JavaArray (JavaArray (Int)) -> Int -> IO PlacementAllBinaryJ2METiledLayer
new_4 dataId tiledLayer i_Map2DArray debugColor = do
    this <- newRecord_
    init_4 this dataId tiledLayer i_Map2DArray debugColor
    pure this

init_4 :: PlacementAllBinaryJ2METiledLayer -> Int -> TiledLayer.TiledLayer -> JavaArray (JavaArray (Int)) -> Int -> IO ()
init_4 this dataId tiledLayer i_Map2DArray debugColor = do
        AllBinaryJ2METiledLayer.init_4 this.base (dataId) (tiledLayer) (i_Map2DArray) (debugColor)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


setPosition :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
setPosition object_ a1 a2 a3 = jmethod object_ "setPosition" (\() -> (setPosition_impl (javaCast object_ :: PlacementAllBinaryJ2METiledLayer))) () a1 a2 a3

setPosition_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
setPosition_super object_ a1 a2 a3 = (setPosition_impl (javaCast object_ :: PlacementAllBinaryJ2METiledLayer)) a1 a2 a3

setPosition_impl :: PlacementAllBinaryJ2METiledLayer -> Int -> Int -> Int -> IO (())
setPosition_impl this x y z = do
        Control.Monad.void (AllBinaryJ2METiledLayer.setPosition_super this.base x y z)
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint object_ a1 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: PlacementAllBinaryJ2METiledLayer))) () a1

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint_super object_ a1 = (paint_impl (javaCast object_ :: PlacementAllBinaryJ2METiledLayer)) a1

paint_impl :: PlacementAllBinaryJ2METiledLayer -> Graphics.Graphics -> IO (())
paint_impl this graphics = do
        Control.Monad.void (AllBinaryJ2METiledLayer.paint_super this.base graphics)
        pure ()


paintPlacementDebug :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintPlacementDebug object_ a1 = jmethod object_ "paintPlacementDebug" (\() -> (paintPlacementDebug_impl (javaCast object_ :: PlacementAllBinaryJ2METiledLayer))) () a1

paintPlacementDebug_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintPlacementDebug_super object_ a1 = (paintPlacementDebug_impl (javaCast object_ :: PlacementAllBinaryJ2METiledLayer)) a1

paintPlacementDebug_impl :: PlacementAllBinaryJ2METiledLayer -> Graphics.Graphics -> IO (())
paintPlacementDebug_impl this graphics = do
        pure ()


