{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
--Copyright (c) 2006 All Binary 
--All Rights Reserved. 
--Don't Duplicate or Distributed. 
--Trade Secret Information 
--For Internal Use Only 
--Confidential 
--Unpublished 
-- 
--Created By: Travis Berthelot 
--Date: August 6, 2006 
-- 
-- 
--Modified By         When       ? 
--  
-- Generated Code Do Not Modify
-- package org.allbinary.game.map
module GDGeographicMap (module GDGeographicMap, module RaceTrackGeographicMap) where

import RaceTrackGeographicMap hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getMap, getMap_super, getMap_impl, createAnimationTiles, createAnimationTiles_super, createAnimationTiles_impl, setAnimations, setAnimations_super, setAnimations_impl, update, update_super, update_impl, reset, reset_super, reset_impl, getCellPositionAtXY, getCellPositionAtXY_super, getCellPositionAtXY_impl, getCellPositionAtXYNoThrow, getCellPositionAtXYNoThrow_super, getCellPositionAtXYNoThrow_impl, map, animationTileIndexArray, startTimeFrameArray, currentFrameArray, animationArray)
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
import qualified GameTickTimeDelayHelper -- same package or java.lang
import qualified BaseRaceTrackGeographicMap -- same package or java.lang
import qualified BasicGeographicMap -- same package or java.lang
import qualified SimpleGeographicMap -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Image -- javax.microedition.lcdui.Image
import qualified TiledLayer -- javax.microedition.lcdui.game.TiledLayer
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified AllBinaryJ2METiledLayer -- org.allbinary.game.layer.AllBinaryJ2METiledLayer
import qualified AllBinaryTiledLayer -- org.allbinary.game.layer.AllBinaryTiledLayer
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified GeographicMapCellPositionBaseFactory -- org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
import qualified GeographicMapCellTypeFactory -- org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
import qualified SimpleGeographicMapCellPositionFactory -- org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import qualified AllBinaryTiledLayerFactoryInterface -- org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
import qualified CustomMapGeneratorBaseFactory -- org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory
import qualified RaceTrackData -- org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
import qualified RaceTrackFrictionProperties -- org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties
import qualified RaceTrackGeographicMap -- org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
import qualified RaceTrackInfo -- org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified MapEditorAnimation -- org.mapeditor.core.MapEditorAnimation
import qualified Frame -- org.mapeditor.core.Frame
import qualified Tile -- org.mapeditor.core.Tile
import qualified TileLayer -- org.mapeditor.core.TileLayer
import qualified TileSet -- org.mapeditor.core.TileSet
import qualified TiledMap -- org.mapeditor.core.TiledMap

default (Int, Int64, Double)

data GDGeographicMap = GDGeographicMap
    { header_ :: JavaHeader
    , base :: RaceTrackGeographicMap.RaceTrackGeographicMap
    , map :: IORef (TiledMap.TiledMap)
    , animationTileIndexArray :: IORef (JavaArray (Int))
    , startTimeFrameArray :: IORef (JavaArray (Int64))
    , currentFrameArray :: IORef (JavaArray (Int))
    , animationArray :: IORef (JavaArray (MapEditorAnimation.MapEditorAnimation))
    }

instance JavaNull GDGeographicMap where
    javaNull = javaNullRecord "GDGeographicMap"

instance JavaEquals GDGeographicMap where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGeographicMap where
    (==) = jrecordEquals

instance JavaObjectClass GDGeographicMap where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.map.GDGeographicMap"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (RaceTrackGeographicMap.RaceTrackGeographicMap) a => JavaFieldOf.JFieldOf n GDGeographicMap a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (TiledMap.TiledMap)) => JavaFieldOf.JFieldOf "map" GDGeographicMap a where
    jfieldOf object = object.map

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "animationTileIndexArray" GDGeographicMap a where
    jfieldOf object = object.animationTileIndexArray

instance (a ~ (JavaArray (Int64))) => JavaFieldOf.JFieldOf "startTimeFrameArray" GDGeographicMap a where
    jfieldOf object = object.startTimeFrameArray

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "currentFrameArray" GDGeographicMap a where
    jfieldOf object = object.currentFrameArray

instance (a ~ (JavaArray (MapEditorAnimation.MapEditorAnimation))) => JavaFieldOf.JFieldOf "animationArray" GDGeographicMap a where
    jfieldOf object = object.animationArray

newRecord_ :: IO GDGeographicMap
newRecord_ = do
    base <- RaceTrackGeographicMap.newRecord_
    let header_ = base.header_
    map <- newIORef javaNull
    animationTileIndexArray <- newIORef javaNull
    startTimeFrameArray <- newIORef javaNull
    currentFrameArray <- newIORef javaNull
    animationArray <- newIORef javaNull
    let this = GDGeographicMap header_ base map animationTileIndexArray startTimeFrameArray currentFrameArray animationArray
    jregisterLevel header_ this
    jregisterMethod header_ "getMap" (\() -> getMap_impl this)
    jregisterMethod header_ "createAnimationTiles" (\() -> createAnimationTiles_impl this)
    jregisterMethod header_ "setAnimations" (\() -> setAnimations_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "getCellPositionAtXY" (\() -> getCellPositionAtXY_impl this)
    jregisterMethod header_ "getCellPositionAtXYNoThrow" (\() -> getCellPositionAtXYNoThrow_impl this)
    pure this

initFields_ :: GDGeographicMap -> IO ()
initFields_ this = do
    pure ()

new_10 :: AllBinaryTiledLayerFactoryInterface.AllBinaryTiledLayerFactoryInterface -> TileLayer.TileLayer -> JavaArray (Int) -> TiledMap.TiledMap -> Image.Image -> GeographicMapCellTypeFactory.GeographicMapCellTypeFactory -> BasicColor.BasicColor -> BasicColor.BasicColor -> BasicColor.BasicColor -> CustomMapGeneratorBaseFactory.CustomMapGeneratorBaseFactory -> IO GDGeographicMap
new_10 tiledLayerFactoryInterface tileLayer cellTypeIdToGeographicMapCellType map tileSetImage geographicMapCellTypeFactory foregroundColor backgroundColor debugColor customMapGeneratorBaseFactory = do
    this <- newRecord_
    init_10 this tiledLayerFactoryInterface tileLayer cellTypeIdToGeographicMapCellType map tileSetImage geographicMapCellTypeFactory foregroundColor backgroundColor debugColor customMapGeneratorBaseFactory
    pure this

init_10 :: GDGeographicMap -> AllBinaryTiledLayerFactoryInterface.AllBinaryTiledLayerFactoryInterface -> TileLayer.TileLayer -> JavaArray (Int) -> TiledMap.TiledMap -> Image.Image -> GeographicMapCellTypeFactory.GeographicMapCellTypeFactory -> BasicColor.BasicColor -> BasicColor.BasicColor -> BasicColor.BasicColor -> CustomMapGeneratorBaseFactory.CustomMapGeneratorBaseFactory -> IO ()
init_10 this tiledLayerFactoryInterface tileLayer cellTypeIdToGeographicMapCellType map tileSetImage geographicMapCellTypeFactory foregroundColor backgroundColor debugColor customMapGeneratorBaseFactory = do
        RaceTrackGeographicMap.init_7 this.base (jio (RaceTrackInfo.new_8 (jio (SmallIntegerSingletonFactory.getAt ((jio (SmallIntegerSingletonFactory.getInstance))) (jio (TileLayer.getId tileLayer)))) (javaToString (jio (SmallIntegerSingletonFactory.getAt ((jio (SmallIntegerSingletonFactory.getInstance))) (jio (TileLayer.getId tileLayer))))) (jio (RaceTrackFrictionProperties.new_2 0 0)) foregroundColor backgroundColor 0 0 0)) (jio (RaceTrackData.new_7 (jio (SmallIntegerSingletonFactory.getAt ((jio (SmallIntegerSingletonFactory.getInstance))) 0)) (jio (TiledMap.getTileWidth map)) (jio (TiledMap.getTileHeight map)) ((jio (TiledMap.getTileWidth map)) `quot` 4) ((jio (TiledMap.getTileHeight map)) `quot` 4) cellTypeIdToGeographicMapCellType (jio (TileLayer.getMapArray tileLayer)))) (tiledLayerFactoryInterface) (javaCast (jio (SimpleGeographicMapCellPositionFactory.new_))) (jio (GeographicMapCellPositionBaseFactory.new_)) (geographicMapCellTypeFactory) (customMapGeneratorBaseFactory)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).map (map)
        tileList <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        Control.Monad.void (GDGeographicMap.createAnimationTiles this tileList)
        size <- (BasicArrayList.size tileList)
        jset (this).animationTileIndexArray ((jnewArray (size) 0 :: JavaArray (Int)))
        jset (this).startTimeFrameArray ((jnewArray (size) 0 :: JavaArray (Int64)))
        jset (this).currentFrameArray ((jnewArray (size) 0 :: JavaArray (Int)))
        jset (this).animationArray ((jnewArray (size) javaNull))
        Control.Monad.void (GDGeographicMap.setAnimations this tileList)
        pure ()


getMap :: (JavaObjectClass this_) => this_ -> IO (TiledMap.TiledMap)
getMap object_ = jmethod object_ "getMap" (\() -> (getMap_impl (javaCast object_ :: GDGeographicMap))) ()

getMap_super :: (JavaObjectClass this_) => this_ -> IO (TiledMap.TiledMap)
getMap_super object_ = (getMap_impl (javaCast object_ :: GDGeographicMap))

getMap_impl :: GDGeographicMap -> IO (TiledMap.TiledMap)
getMap_impl this = do
        jpure ((jget (this).map))


createAnimationTiles :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
createAnimationTiles object_ a1 = jmethod object_ "createAnimationTiles" (\() -> (createAnimationTiles_impl (javaCast object_ :: GDGeographicMap))) () a1

createAnimationTiles_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
createAnimationTiles_super object_ a1 = (createAnimationTiles_impl (javaCast object_ :: GDGeographicMap)) a1

createAnimationTiles_impl :: GDGeographicMap -> BasicArrayList.BasicArrayList -> IO (())
createAnimationTiles_impl this tileList = do
        tileSetList <- (TiledMap.getTileSets ((jget (this).map)))
        size <- (BasicArrayList.size tileSetList)
        when (size > 0) $ do
            tileSet <- newIORef =<< jpure (javaNull)
            tile <- newIORef =<< jpure (javaNull)
            animation <- newIORef =<< jpure (javaNull)
            tileCount <- newIORef =<< jpure (0 :: Int)
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                jset tileSet ((javaCast (jio (BasicArrayList.get tileSetList index)) :: TileSet.TileSet))
                assignedValue <- (TileSet.getTilecount ((jget tileSet)))
                jset tileCount (assignedValue)
                forM_ [0 .. (jget tileCount) - 1] $ \index2 -> javaIteration (pure ()) $ do
                    assignedValue <- (TileSet.getTile ((jget tileSet)) index2)
                    jset tile (assignedValue)
                    assignedValue <- (Tile.getAnimation ((jget tile)))
                    jset animation (assignedValue)
                    readIORef animation >>= \javaGuardValue_ -> when (javaGuardValue_ /= MapEditorAnimation.nULL_ANIMATION) $ do
                        Control.Monad.void (BasicArrayList.add tileList (jget tile))
        pure ()


setAnimations :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setAnimations object_ a1 = jmethod object_ "setAnimations" (\() -> (setAnimations_impl (javaCast object_ :: GDGeographicMap))) () a1

setAnimations_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setAnimations_super object_ a1 = (setAnimations_impl (javaCast object_ :: GDGeographicMap)) a1

setAnimations_impl :: GDGeographicMap -> BasicArrayList.BasicArrayList -> IO (())
setAnimations_impl this tileList = do
    javaCatchReturn $ do
        features <- (Features.getInstance)
        openGLFeatureFactory <- (OpenGLFeatureFactory.getInstance)
        (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_2D_AND_3D))) >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_3D))))) $ do
            javaReturn (())
        size <- (BasicArrayList.size tileList)
        animationTileIndex <- newIORef =<< jpure (0 :: Int)
        cREATING_ANIMATION_TILE <- jpure ("Creating AnimationTile: ")
        tile <- newIORef =<< jpure (javaNull)
        animation <- newIORef =<< jpure (javaNull)
        allBinaryJ2METiledLayer <- jpure ((javaCast (jio (RaceTrackGeographicMap.getAllBinaryTiledLayer this)) :: AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer))
        tiledLayer <- (AllBinaryJ2METiledLayer.getTiledLayer allBinaryJ2METiledLayer)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset tile ((javaCast (jio (BasicArrayList.get tileList index)) :: Tile.Tile))
            assignedValue <- (TiledLayer.createAnimatedTile tiledLayer (jio (Tile.getId ((jget tile)))))
            jset animationTileIndex (assignedValue)
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (cREATING_ANIMATION_TILE ++ javaToString (jget animationTileIndex)) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS))
            assignedValue <- (Tile.getAnimation ((jget tile)))
            jset animation (assignedValue)
            jsetIndex ((jget (this).animationArray)) (index) ((jget animation))
            jsetIndex ((jget (this).animationTileIndexArray)) (index) ((jget animationTileIndex))
            Control.Monad.void (AllBinaryJ2METiledLayer.updateCells allBinaryJ2METiledLayer (jio (TileLayer.getMapArray (((javaCast (jio (TiledMap.getLayer ((jget (this).map)) 0)) :: TileLayer.TileLayer))))) (jio (Frame.getTileid (((javaCast (jio (BasicArrayList.get ((jio (MapEditorAnimation.getFrame ((jget animation))))) 0)) :: Frame.Frame))))) (jget animationTileIndex))
    pure ()


update :: (JavaObjectClass this_) => this_ -> IO (())
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: GDGeographicMap))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (())
update_super object_ = (update_impl (javaCast object_ :: GDGeographicMap))

update_impl :: GDGeographicMap -> IO (())
update_impl this = do
    javaCatchReturn $ do
        features <- (Features.getInstance)
        openGLFeatureFactory <- (OpenGLFeatureFactory.getInstance)
        (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_2D_AND_3D))) >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_3D))))) $ do
            javaReturn (())
        startTime <- jpure ((jget ((jio (GameTickTimeDelayHelperFactory.getInstance))).startTime))
        size <- jpure ((jlength (jget (this).animationArray)))
        animation <- newIORef =<< jpure (javaNull)
        frame <- newIORef =<< jpure (javaNull)
        tiledLayer <- (AllBinaryJ2METiledLayer.getTiledLayer (((javaCast (jio (RaceTrackGeographicMap.getAllBinaryTiledLayer this)) :: AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer))))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset animation ((javaCast (jindex ((jget (this).animationArray)) (index)) :: MapEditorAnimation.MapEditorAnimation))
            jset frame ((javaCast (jio (BasicArrayList.get ((jio (MapEditorAnimation.getFrame ((jget animation))))) (jindex ((jget (this).currentFrameArray)) (index)))) :: Frame.Frame))
            when ((startTime - (jindex ((jget (this).startTimeFrameArray)) (index))) > (Prelude.fromIntegral (jio (Frame.getDuration ((jget frame)))))) $ do
                jsetIndex ((jget (this).startTimeFrameArray)) (index) (startTime)
                Control.Monad.void (TiledLayer.setAnimatedTile tiledLayer (jindex ((jget (this).animationTileIndexArray)) (index)) (jio (Frame.getTileid ((jget frame)))))
                if (((jindex ((jget (this).currentFrameArray)) (index)) + 1) < (jio (BasicArrayList.size ((jio (MapEditorAnimation.getFrame ((jget animation)))))))) then do
                    jsetIndex ((jget (this).currentFrameArray)) (index) ((jindex ((jget (this).currentFrameArray)) (index)) + 1)
                else do
                    jsetIndex ((jget (this).currentFrameArray)) (index) (0)
    pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDGeographicMap))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDGeographicMap))

reset_impl :: GDGeographicMap -> IO (())
reset_impl this = do
        allBinaryTiledLayer <- (RaceTrackGeographicMap.getAllBinaryTiledLayer this)
        lastHeight <- (GameTickDisplayInfoSingleton.getLastHeight ((jio (GameTickDisplayInfoSingleton.getInstance))))
        y <- jpure (((Prelude.negate lastHeight) + (jio (AllBinaryTiledLayer.getHeight allBinaryTiledLayer))))
        Control.Monad.void (AllBinaryTiledLayer.setPosition allBinaryTiledLayer 0 (Prelude.negate y) (jio (AllBinaryTiledLayer.getZP allBinaryTiledLayer)))
        pure ()


-- throws Exception
getCellPositionAtXY :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getCellPositionAtXY object_ a1 a2 = jmethod object_ "getCellPositionAtXY" (\() -> (getCellPositionAtXY_impl (javaCast object_ :: GDGeographicMap))) () a1 a2

getCellPositionAtXY_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getCellPositionAtXY_super object_ a1 a2 = (getCellPositionAtXY_impl (javaCast object_ :: GDGeographicMap)) a1 a2

getCellPositionAtXY_impl :: GDGeographicMap -> Int -> Int -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getCellPositionAtXY_impl this x y = do
        allBinaryTiledLayer <- (RaceTrackGeographicMap.getAllBinaryTiledLayer this)
        (RaceTrackGeographicMap.getCellPositionAtXY_super this.base (x + (jio (AllBinaryTiledLayer.getXP allBinaryTiledLayer))) (y + (jio (AllBinaryTiledLayer.getYP allBinaryTiledLayer))))


getCellPositionAtXYNoThrow :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getCellPositionAtXYNoThrow object_ a1 a2 = jmethod object_ "getCellPositionAtXYNoThrow" (\() -> (getCellPositionAtXYNoThrow_impl (javaCast object_ :: GDGeographicMap))) () a1 a2

getCellPositionAtXYNoThrow_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getCellPositionAtXYNoThrow_super object_ a1 a2 = (getCellPositionAtXYNoThrow_impl (javaCast object_ :: GDGeographicMap)) a1 a2

getCellPositionAtXYNoThrow_impl :: GDGeographicMap -> Int -> Int -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getCellPositionAtXYNoThrow_impl this x y = do
        allBinaryTiledLayer <- (RaceTrackGeographicMap.getAllBinaryTiledLayer this)
        (RaceTrackGeographicMap.getCellPositionAtXYNoThrow_super this.base (x + (jio (AllBinaryTiledLayer.getXP allBinaryTiledLayer))) (y + (jio (AllBinaryTiledLayer.getYP allBinaryTiledLayer))))


