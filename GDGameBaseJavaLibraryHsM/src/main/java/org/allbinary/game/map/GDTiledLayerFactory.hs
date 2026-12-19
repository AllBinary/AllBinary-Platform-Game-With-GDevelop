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
-- package org.allbinary.game.map
module GDTiledLayerFactory where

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
import qualified AllBinaryJ2METiledLayer -- same package or java.lang
import qualified Image -- javax.microedition.lcdui.Image
import qualified TiledLayer -- javax.microedition.lcdui.game.TiledLayer
import qualified AllBinaryTiledLayer -- org.allbinary.game.layer.AllBinaryTiledLayer
import qualified PlacementAllBinaryJ2METiledLayer -- org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified AllBinaryTiledLayerFactoryInterface -- org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
import qualified RaceTrackData -- org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
import qualified RaceTrackInfo -- org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
import qualified TileLayer -- org.mapeditor.core.TileLayer
import qualified TiledMap -- org.mapeditor.core.TiledMap

default (Int, Int64, Double)

-- implements AllBinaryTiledLayerFactoryInterface
data GDTiledLayerFactory = GDTiledLayerFactory
    { header_ :: JavaHeader
    , tileLayer :: IORef (TileLayer.TileLayer)
    , map :: IORef (TiledMap.TiledMap)
    , tileSetImage :: IORef (Image.Image)
    , debugColor :: IORef (BasicColor.BasicColor)
    , useAsMiniAllBinaryTiledLayerLateInit :: IORef (AllBinaryTiledLayer.AllBinaryTiledLayer)
    }

instance JavaNull GDTiledLayerFactory where
    javaNull = javaNullRecord "GDTiledLayerFactory"

instance JavaEquals GDTiledLayerFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDTiledLayerFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDTiledLayerFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.map.GDTiledLayerFactory"

instance (a ~ (TileLayer.TileLayer)) => JavaFieldOf.JFieldOf "tileLayer" GDTiledLayerFactory a where
    jfieldOf object = object.tileLayer

instance (a ~ (TiledMap.TiledMap)) => JavaFieldOf.JFieldOf "map" GDTiledLayerFactory a where
    jfieldOf object = object.map

instance (a ~ (Image.Image)) => JavaFieldOf.JFieldOf "tileSetImage" GDTiledLayerFactory a where
    jfieldOf object = object.tileSetImage

instance (a ~ (BasicColor.BasicColor)) => JavaFieldOf.JFieldOf "debugColor" GDTiledLayerFactory a where
    jfieldOf object = object.debugColor

instance (a ~ (AllBinaryTiledLayer.AllBinaryTiledLayer)) => JavaFieldOf.JFieldOf "useAsMiniAllBinaryTiledLayerLateInit" GDTiledLayerFactory a where
    jfieldOf object = object.useAsMiniAllBinaryTiledLayerLateInit

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDTiledLayerFactory
newRecord_ = do
    header_ <- newJavaHeader
    tileLayer <- newIORef javaNull
    map <- newIORef javaNull
    tileSetImage <- newIORef javaNull
    debugColor <- newIORef javaNull
    useAsMiniAllBinaryTiledLayerLateInit <- newIORef javaNull
    let this = GDTiledLayerFactory header_ tileLayer map tileSetImage debugColor useAsMiniAllBinaryTiledLayerLateInit
    jregisterLevel header_ this
    AllBinaryTiledLayerFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getInstance" (\() -> getInstance_impl this)
    jregisterMethod header_ "getMiniInstance" (\() -> getMiniInstance_impl this)
    pure this

initFields_ :: GDTiledLayerFactory -> IO ()
initFields_ this = do
    pure ()

new_5 :: TileLayer.TileLayer -> JavaArray (Int) -> TiledMap.TiledMap -> Image.Image -> BasicColor.BasicColor -> IO GDTiledLayerFactory
new_5 tileLayer cellTypeIdToGeographicMapCellType map tileSetImage debugColor = do
    this <- newRecord_
    init_5 this tileLayer cellTypeIdToGeographicMapCellType map tileSetImage debugColor
    pure this

init_5 :: GDTiledLayerFactory -> TileLayer.TileLayer -> JavaArray (Int) -> TiledMap.TiledMap -> Image.Image -> BasicColor.BasicColor -> IO ()
init_5 this tileLayer cellTypeIdToGeographicMapCellType map tileSetImage debugColor = do
        initFields_ this
        jset (this).tileLayer (tileLayer)
        jset (this).map (map)
        jset (this).tileSetImage (tileSetImage)
        jset (this).debugColor (debugColor)
        pure ()


-- throws Exception
getInstance :: (JavaObjectClass this_) => this_ -> RaceTrackInfo.RaceTrackInfo -> RaceTrackData.RaceTrackData -> IO (AllBinaryTiledLayer.AllBinaryTiledLayer)
getInstance object_ a1 a2 = jmethod object_ "getInstance" (\() -> (getInstance_impl (javaCast object_ :: GDTiledLayerFactory))) () a1 a2

getInstance_super :: (JavaObjectClass this_) => this_ -> RaceTrackInfo.RaceTrackInfo -> RaceTrackData.RaceTrackData -> IO (AllBinaryTiledLayer.AllBinaryTiledLayer)
getInstance_super object_ a1 a2 = (getInstance_impl (javaCast object_ :: GDTiledLayerFactory)) a1 a2

getInstance_impl :: GDTiledLayerFactory -> RaceTrackInfo.RaceTrackInfo -> RaceTrackData.RaceTrackData -> IO (AllBinaryTiledLayer.AllBinaryTiledLayer)
getInstance_impl this raceTrackInfo raceTrackData = do
        assignedValue <- (fmap (\value_ -> javaCast value_ :: AllBinaryTiledLayer.AllBinaryTiledLayer) (PlacementAllBinaryJ2METiledLayer.new_4 (jio (SmallIntegerSingletonFactory.getAt ((jio (SmallIntegerSingletonFactory.getInstance))) (Prelude.negate 1))) (jio (TiledLayer.new_5 (jio (TiledMap.getWidth ((jget (this).map)))) (jio (TiledMap.getHeight ((jget (this).map)))) (jget (this).tileSetImage) ((jio (TiledMap.getTileWidth ((jget (this).map))))) ((jio (TiledMap.getTileHeight ((jget (this).map))))))) (jio (TileLayer.getMapArray ((jget (this).tileLayer)))) (jio (BasicColor.intValue ((jget (this).debugColor))))))
        jset (this).useAsMiniAllBinaryTiledLayerLateInit (assignedValue)
        jpure ((jget (this).useAsMiniAllBinaryTiledLayerLateInit))


-- throws Exception
getMiniInstance :: (JavaObjectClass this_) => this_ -> RaceTrackData.RaceTrackData -> IO (AllBinaryTiledLayer.AllBinaryTiledLayer)
getMiniInstance object_ a1 = jmethod object_ "getMiniInstance" (\() -> (getMiniInstance_impl (javaCast object_ :: GDTiledLayerFactory))) () a1

getMiniInstance_super :: (JavaObjectClass this_) => this_ -> RaceTrackData.RaceTrackData -> IO (AllBinaryTiledLayer.AllBinaryTiledLayer)
getMiniInstance_super object_ a1 = (getMiniInstance_impl (javaCast object_ :: GDTiledLayerFactory)) a1

getMiniInstance_impl :: GDTiledLayerFactory -> RaceTrackData.RaceTrackData -> IO (AllBinaryTiledLayer.AllBinaryTiledLayer)
getMiniInstance_impl this raceTrackData = do
        jpure ((jget (this).useAsMiniAllBinaryTiledLayerLateInit))


