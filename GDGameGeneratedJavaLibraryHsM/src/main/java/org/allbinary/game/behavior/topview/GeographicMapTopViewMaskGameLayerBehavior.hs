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
-- package org.allbinary.game.behavior.topview
module GeographicMapTopViewMaskGameLayerBehavior (module GeographicMapTopViewMaskGameLayerBehavior, module GeographicMapTopViewLayerBehavior) where

import GeographicMapTopViewLayerBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, gravity, gravity_super, gravity_impl, get, get_super, get_impl, getLeftPosition, getLeftPosition_super, getLeftPosition_impl, getRightPosition, getRightPosition_super, getRightPosition_impl, getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_super, getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_impl, getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap, getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_super, getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_impl, moveAndLand, moveAndLand_super, moveAndLand_impl, move, move_super, move_impl, left, left_super, left_impl, right, right_super, right_impl, logUtil, gravityUtil, geographicMapBehavior, unsafeGeographicMapCellPositionList, unsafePossibleGeographicMapCellPositionList, autoStepBlocks)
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
import qualified TopViewCharacterInterface -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified BasicGeographicMapCellPositionFactory -- same package or java.lang
import qualified BasicDecimal -- same package or java.lang
import qualified TopViewGameLayerBehavior -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified MultiGeographicMapBehavior -- org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior
import qualified AllBinaryTiledLayer -- org.allbinary.game.layer.AllBinaryTiledLayer
import qualified GDCustomGameLayer -- org.allbinary.game.layer.GDCustomGameLayer
import qualified GravityUtil -- org.allbinary.game.physics.acceleration.GravityUtil
import qualified VelocityProperties -- org.allbinary.game.physics.velocity.VelocityProperties
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified GeographicMapCellType -- org.allbinary.media.graphics.geography.map.GeographicMapCellType
import qualified SimpleGeographicMapCellPositionFactory -- org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified ViewPositionBase -- org.allbinary.view.ViewPositionBase
import qualified GeographicMapTopViewLayerBehavior

default (Int, Int64, Double)

data GeographicMapTopViewMaskGameLayerBehavior = GeographicMapTopViewMaskGameLayerBehavior
    { header_ :: JavaHeader
    , base :: GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior
    , logUtil :: IORef (LogUtil.LogUtil)
    , gravityUtil :: IORef (GravityUtil.GravityUtil)
    , geographicMapBehavior :: IORef (MultiGeographicMapBehavior.MultiGeographicMapBehavior)
    , unsafeGeographicMapCellPositionList :: IORef (BasicArrayList.BasicArrayList)
    , unsafePossibleGeographicMapCellPositionList :: IORef (BasicArrayList.BasicArrayList)
    , autoStepBlocks :: IORef (Bool)
    }

instance JavaNull GeographicMapTopViewMaskGameLayerBehavior where
    javaNull = javaNullRecord "GeographicMapTopViewMaskGameLayerBehavior"

instance JavaEquals GeographicMapTopViewMaskGameLayerBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GeographicMapTopViewMaskGameLayerBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GeographicMapTopViewMaskGameLayerBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior) a => JavaFieldOf.JFieldOf n GeographicMapTopViewMaskGameLayerBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GeographicMapTopViewMaskGameLayerBehavior a where
    jfieldOf object = object.logUtil

instance (a ~ (GravityUtil.GravityUtil)) => JavaFieldOf.JFieldOf "gravityUtil" GeographicMapTopViewMaskGameLayerBehavior a where
    jfieldOf object = object.gravityUtil

instance (a ~ (MultiGeographicMapBehavior.MultiGeographicMapBehavior)) => JavaFieldOf.JFieldOf "geographicMapBehavior" GeographicMapTopViewMaskGameLayerBehavior a where
    jfieldOf object = object.geographicMapBehavior

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "unsafeGeographicMapCellPositionList" GeographicMapTopViewMaskGameLayerBehavior a where
    jfieldOf object = object.unsafeGeographicMapCellPositionList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "unsafePossibleGeographicMapCellPositionList" GeographicMapTopViewMaskGameLayerBehavior a where
    jfieldOf object = object.unsafePossibleGeographicMapCellPositionList

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "autoStepBlocks" GeographicMapTopViewMaskGameLayerBehavior a where
    jfieldOf object = object.autoStepBlocks

newRecord_ :: IO GeographicMapTopViewMaskGameLayerBehavior
newRecord_ = do
    base <- GeographicMapTopViewLayerBehavior.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    gravityUtil <- newIORef javaNull
    geographicMapBehavior <- newIORef javaNull
    unsafeGeographicMapCellPositionList <- newIORef javaNull
    unsafePossibleGeographicMapCellPositionList <- newIORef javaNull
    autoStepBlocks <- newIORef False
    let this = GeographicMapTopViewMaskGameLayerBehavior header_ base logUtil gravityUtil geographicMapBehavior unsafeGeographicMapCellPositionList unsafePossibleGeographicMapCellPositionList autoStepBlocks
    jregisterLevel header_ this
    jregisterMethod header_ "gravity_4" (\() -> gravity_impl this)
    jregisterMethod header_ "get" (\() -> get_impl this)
    jregisterMethod header_ "getLeftPosition" (\() -> getLeftPosition_impl this)
    jregisterMethod header_ "getRightPosition" (\() -> getRightPosition_impl this)
    jregisterMethod header_ "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation" (\() -> getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_impl this)
    jregisterMethod header_ "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap" (\() -> getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_impl this)
    jregisterMethod header_ "moveAndLand" (\() -> moveAndLand_impl this)
    jregisterMethod header_ "move" (\() -> move_impl this)
    jregisterMethod header_ "left" (\() -> left_impl this)
    jregisterMethod header_ "right" (\() -> right_impl this)
    pure this

initFields_ :: GeographicMapTopViewMaskGameLayerBehavior -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.gravityUtil =<< (GravityUtil.getInstance)
    jset this.geographicMapBehavior =<< (MultiGeographicMapBehavior.new_)
    jset this.unsafeGeographicMapCellPositionList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.unsafePossibleGeographicMapCellPositionList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_3 :: Int -> Bool -> Int -> IO GeographicMapTopViewMaskGameLayerBehavior
new_3 maxGravityActionIndex autoStepBlocks offsetY = do
    this <- newRecord_
    init_3 this maxGravityActionIndex autoStepBlocks offsetY
    pure this

init_3 :: GeographicMapTopViewMaskGameLayerBehavior -> Int -> Bool -> Int -> IO ()
init_3 this maxGravityActionIndex autoStepBlocks offsetY = do
        GeographicMapTopViewLayerBehavior.init_1 this.base (maxGravityActionIndex)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).autoStepBlocks (autoStepBlocks)
        pure ()


-- throws Exception
gravity :: (JavaObjectClass this_) => this_ -> VelocityProperties.VelocityProperties -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
gravity object_ a1 a2 a3 a4 = jmethod object_ "gravity_4" (\() -> (gravity_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior))) () a1 a2 a3 a4

gravity_super :: (JavaObjectClass this_) => this_ -> VelocityProperties.VelocityProperties -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
gravity_super object_ a1 a2 a3 a4 = (gravity_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior)) a1 a2 a3 a4

gravity_impl :: GeographicMapTopViewMaskGameLayerBehavior -> VelocityProperties.VelocityProperties -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
gravity_impl this velocityProperties geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition = do
        when (geographicMapCellPosition /= SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION) $ do
            Control.Monad.void (MultiGeographicMapBehavior.getCellTypeAt ((jget (this).geographicMapBehavior)) geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition)
            hasSolidBlock <- (GeographicMapTopViewLayerBehavior.hasSolidBlock this geographicMapInterfaceArray geographicMapCellTypeArray)
            if (Prelude.not hasSolidBlock) then do
                Control.Monad.void (GravityUtil.process ((jget (this).gravityUtil)) (javaCast velocityProperties) (jget ((jget (this).gravityUtil)).gAME_GRAVITY_VELOCITY))
                Control.Monad.void (VelocityProperties.limitXYToForwardAndReverseMaxVelocity velocityProperties)
                Control.Monad.void (TopViewGameLayerBehavior.gravity this)
            else do
                pure ()
        pure ()


-- throws Exception
get :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> BasicArrayList.BasicArrayList -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (BasicArrayList.BasicArrayList)
get object_ a1 a2 a3 a4 a5 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior))) () a1 a2 a3 a4 a5

get_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> BasicArrayList.BasicArrayList -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (BasicArrayList.BasicArrayList)
get_super object_ a1 a2 a3 a4 a5 = (get_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior)) a1 a2 a3 a4 a5

get_impl :: GeographicMapTopViewMaskGameLayerBehavior -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> BasicArrayList.BasicArrayList -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (BasicArrayList.BasicArrayList)
get_impl this geographicMapInterfaceArray geographicMapCellPositionList layer x y = do
        customGameLayer <- jpure ((javaCast layer :: GDCustomGameLayer.GDCustomGameLayer))
        frame <- (IndexedAnimation.getFrame ((jio (GDCustomGameLayer.getIndexedAnimationInterface customGameLayer))))
        maskRectangle <- jpure ((jindex ((jindex ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).rectangleArrayOfArrays)) ((jget ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).gdObject)).animation)))) (frame)))
        maskPoint <- (Rectangle.getPoint maskRectangle)
        viewPosition <- (GDCustomGameLayer.getViewPosition customGameLayer)
        viewX <- (ViewPositionBase.getX viewPosition)
        viewY <- (ViewPositionBase.getY viewPosition)
        xCellPosition <- jpure (((viewX + (jio (GPoint.getX maskPoint))) + (Prelude.negate x)))
        yCellPosition <- jpure (((viewY + (jio (GPoint.getY maskPoint))) + (Prelude.negate y)))
        x2CellPosition <- jpure ((((viewX + (jio (GPoint.getX maskPoint))) + (Prelude.negate x)) + (jio (Rectangle.getWidth maskRectangle))))
        y2CellPosition <- jpure ((((viewY + (jio (GPoint.getY maskPoint))) + (Prelude.negate y)) + (jio (Rectangle.getHeight maskRectangle))))
        (BasicGeographicMap.getCellPositionAtNoThrow ((jindex geographicMapInterfaceArray (0))) xCellPosition yCellPosition x2CellPosition y2CellPosition geographicMapCellPositionList)


-- throws Exception
getLeftPosition :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> AllBinaryLayer.AllBinaryLayer -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getLeftPosition object_ a1 a2 = jmethod object_ "getLeftPosition" (\() -> (getLeftPosition_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior))) () a1 a2

getLeftPosition_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> AllBinaryLayer.AllBinaryLayer -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getLeftPosition_super object_ a1 a2 = (getLeftPosition_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior)) a1 a2

getLeftPosition_impl :: GeographicMapTopViewMaskGameLayerBehavior -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> AllBinaryLayer.AllBinaryLayer -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getLeftPosition_impl this geographicMapInterfaceArray layer = do
        customGameLayer <- jpure ((javaCast layer :: GDCustomGameLayer.GDCustomGameLayer))
        frame <- (IndexedAnimation.getFrame ((jio (GDCustomGameLayer.getIndexedAnimationInterface customGameLayer))))
        maskRectangle <- jpure ((jindex ((jindex ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).rectangleArrayOfArrays)) ((jget ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).gdObject)).animation)))) (frame)))
        maskPoint <- (Rectangle.getPoint maskRectangle)
        viewPosition <- (GDCustomGameLayer.getViewPosition customGameLayer)
        viewX <- (ViewPositionBase.getX viewPosition)
        viewY <- (ViewPositionBase.getY viewPosition)
        xCellPosition <- jpure ((viewX + (jio (GPoint.getX maskPoint))))
        yCellPosition <- jpure (((viewY + (jio (GPoint.getY maskPoint))) + (jio (Rectangle.getHeight maskRectangle))))
        (BasicGeographicMap.getCellPositionAtXYNoThrow ((jindex geographicMapInterfaceArray (0))) xCellPosition yCellPosition)


-- throws Exception
getRightPosition :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> AllBinaryLayer.AllBinaryLayer -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getRightPosition object_ a1 a2 = jmethod object_ "getRightPosition" (\() -> (getRightPosition_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior))) () a1 a2

getRightPosition_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> AllBinaryLayer.AllBinaryLayer -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getRightPosition_super object_ a1 a2 = (getRightPosition_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior)) a1 a2

getRightPosition_impl :: GeographicMapTopViewMaskGameLayerBehavior -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> AllBinaryLayer.AllBinaryLayer -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getRightPosition_impl this geographicMapInterfaceArray layer = do
        customGameLayer <- jpure ((javaCast layer :: GDCustomGameLayer.GDCustomGameLayer))
        frame <- (IndexedAnimation.getFrame ((jio (GDCustomGameLayer.getIndexedAnimationInterface customGameLayer))))
        maskRectangle <- jpure ((jindex ((jindex ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).rectangleArrayOfArrays)) ((jget ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).gdObject)).animation)))) (frame)))
        maskPoint <- (Rectangle.getPoint maskRectangle)
        viewPosition <- (GDCustomGameLayer.getViewPosition customGameLayer)
        viewX <- (ViewPositionBase.getX viewPosition)
        viewY <- (ViewPositionBase.getY viewPosition)
        xCellPosition <- jpure (((viewX + (jio (GPoint.getX maskPoint))) + (jio (Rectangle.getWidth maskRectangle))))
        yCellPosition <- jpure (((viewY + (jio (GPoint.getY maskPoint))) + (jio (Rectangle.getHeight maskRectangle))))
        (BasicGeographicMap.getCellPositionAtXYNoThrow ((jindex geographicMapInterfaceArray (0))) xCellPosition yCellPosition)


-- throws Exception
getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation" (\() -> (getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior))) () a1 a2 a3 a4 a5 a6

getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_super object_ a1 a2 a3 a4 a5 a6 = (getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior)) a1 a2 a3 a4 a5 a6

getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_impl :: GeographicMapTopViewMaskGameLayerBehavior -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_impl this geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y = do
    javaCatchReturn $ do
        geographicMapCellPositionList <- jpure ((jget (this).unsafeGeographicMapCellPositionList))
        Control.Monad.void (GeographicMapTopViewMaskGameLayerBehavior.get this geographicMapInterfaceArray geographicMapCellPositionList layer x y)
        geographicMapCellPosition <- (GeographicMapTopViewMaskGameLayerBehavior.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap this geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPositionList velocityProperties layer)
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION) then do
            javaReturn (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION)
        else do
            pure ()
        jpure (geographicMapCellPosition)


-- throws Exception
getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> BasicArrayList.BasicArrayList -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap object_ a1 a2 a3 a4 a5 = jmethod object_ "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap" (\() -> (getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior))) () a1 a2 a3 a4 a5

getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> BasicArrayList.BasicArrayList -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_super object_ a1 a2 a3 a4 a5 = (getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior)) a1 a2 a3 a4 a5

getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_impl :: GeographicMapTopViewMaskGameLayerBehavior -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> BasicArrayList.BasicArrayList -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_impl this geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPositionList velocityProperties layer = do
    javaCatchReturn $ do
        Control.Monad.void (BasicArrayList.clear ((jget (this).unsafePossibleGeographicMapCellPositionList)))
        (BasicArrayList.size geographicMapCellPositionList) >>= \javaGuardValue_ -> if (javaGuardValue_ > 0) then do
            size <- (BasicArrayList.size geographicMapCellPositionList)
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                possibleStepGeographicMapCellPosition <- jpure ((javaCast (jio (BasicArrayList.get geographicMapCellPositionList index)) :: GeographicMapCellPosition.GeographicMapCellPosition))
                tiledLayer <- (BasicGeographicMap.getAllBinaryTiledLayer ((jindex geographicMapInterfaceArray (0))))
                when (((((jio (GeographicMapCellPosition.getColumn possibleStepGeographicMapCellPosition)) > 0) && ((jio (GeographicMapCellPosition.getRow possibleStepGeographicMapCellPosition)) > 0)) && ((jio (GeographicMapCellPosition.getColumn possibleStepGeographicMapCellPosition)) < (jio (AllBinaryTiledLayer.getColumns tiledLayer)))) && ((jio (GeographicMapCellPosition.getRow possibleStepGeographicMapCellPosition)) < (jio (AllBinaryTiledLayer.getRows tiledLayer)))) $ do
                    Control.Monad.void (MultiGeographicMapBehavior.getCellTypeAt ((jget (this).geographicMapBehavior)) geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
                    hasSolidBlock <- (GeographicMapTopViewLayerBehavior.hasSolidBlock this geographicMapInterfaceArray geographicMapCellTypeArray)
                    hasOffMap <- (GeographicMapTopViewLayerBehavior.isOffMap this geographicMapInterfaceArray geographicMapCellTypeArray)
                    if (hasSolidBlock || hasOffMap) then do
                        javaReturn (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION)
                    else do
                        Control.Monad.void (BasicArrayList.add ((jget (this).unsafePossibleGeographicMapCellPositionList)) possibleStepGeographicMapCellPosition)
            (BasicArrayList.size ((jget (this).unsafePossibleGeographicMapCellPositionList))) >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
                javaReturn ((javaCast (jio (BasicArrayList.get ((jget (this).unsafePossibleGeographicMapCellPositionList)) 0)) :: GeographicMapCellPosition.GeographicMapCellPosition))
        else do
            pure ()
        jpure (SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION)


-- throws Exception
moveAndLand :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> GeographicMapCellPosition.GeographicMapCellPosition -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (())
moveAndLand object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "moveAndLand" (\() -> (moveAndLand_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior))) () a1 a2 a3 a4 a5 a6 a7

moveAndLand_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> GeographicMapCellPosition.GeographicMapCellPosition -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (())
moveAndLand_super object_ a1 a2 a3 a4 a5 a6 a7 = (moveAndLand_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior)) a1 a2 a3 a4 a5 a6 a7

moveAndLand_impl :: GeographicMapTopViewMaskGameLayerBehavior -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> GeographicMapCellPosition.GeographicMapCellPosition -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (())
moveAndLand_impl this geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer x y = do
        if (geographicMapCellPosition /= SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION) then do
            topViewCharacterInterface <- jpure (((javaCast layer :: TopViewCharacterInterface.TopViewCharacterInterface)))
            Control.Monad.void (TopViewCharacterInterface.terrainMove topViewCharacterInterface geographicMapInterfaceArray geographicMapCellTypeArray x y)
        else do
            pure ()
        pure ()


-- throws Exception
move :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (Bool)
move object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "move" (\() -> (move_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior))) () a1 a2 a3 a4 a5 a6

move_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (Bool)
move_super object_ a1 a2 a3 a4 a5 a6 = (move_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior)) a1 a2 a3 a4 a5 a6

move_impl :: GeographicMapTopViewMaskGameLayerBehavior -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> Int -> Int -> IO (Bool)
move_impl this geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y = do
    javaCatchReturn $ do
        geographicMapCellPosition <- (GeographicMapTopViewMaskGameLayerBehavior.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation this geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y)
        Control.Monad.void (GeographicMapTopViewMaskGameLayerBehavior.moveAndLand this geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer x y)
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION) then do
            javaReturn (False :: Bool)
        else do
            javaReturn (True :: Bool)


-- throws Exception
left :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> IO (())
left object_ a1 a2 a3 a4 = jmethod object_ "left" (\() -> (left_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior))) () a1 a2 a3 a4

left_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> IO (())
left_super object_ a1 a2 a3 a4 = (left_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior)) a1 a2 a3 a4

left_impl :: GeographicMapTopViewMaskGameLayerBehavior -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> IO (())
left_impl this geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer = do
        geographicMapCellPosition <- (GeographicMapTopViewMaskGameLayerBehavior.getLeftPosition this geographicMapInterfaceArray layer)
        when (geographicMapCellPosition /= SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION) $ do
            possibleStepGeographicMapCellPosition <- (BasicGeographicMapCellPositionFactory.getAt ((jio (BasicGeographicMap.getGeographicMapCellPositionFactory ((jindex geographicMapInterfaceArray (0)))))) (jio (GeographicMapCellPosition.getColumn geographicMapCellPosition)) ((jio (GeographicMapCellPosition.getRow geographicMapCellPosition)) - 1))
            Control.Monad.void (MultiGeographicMapBehavior.getCellTypeAt ((jget (this).geographicMapBehavior)) geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
            hasSolidBlock <- (GeographicMapTopViewLayerBehavior.hasSolidBlock this geographicMapInterfaceArray geographicMapCellTypeArray)
            topViewCharacterInterface <- jpure (((javaCast layer :: TopViewCharacterInterface.TopViewCharacterInterface)))
            if hasSolidBlock then do
                readIORef (this).autoStepBlocks >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    Control.Monad.void (TopViewCharacterInterface.leftp topViewCharacterInterface)
                else do
                    Control.Monad.void (BasicDecimal.setint ((jio (VelocityProperties.getVelocityXBasicDecimalP velocityProperties))) 0)
            else do
                Control.Monad.void (TopViewCharacterInterface.leftp topViewCharacterInterface)
        pure ()


-- throws Exception
right :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> IO (())
right object_ a1 a2 a3 a4 = jmethod object_ "right" (\() -> (right_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior))) () a1 a2 a3 a4

right_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> IO (())
right_super object_ a1 a2 a3 a4 = (right_impl (javaCast object_ :: GeographicMapTopViewMaskGameLayerBehavior)) a1 a2 a3 a4

right_impl :: GeographicMapTopViewMaskGameLayerBehavior -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> JavaArray (GeographicMapCellType.GeographicMapCellType) -> VelocityProperties.VelocityProperties -> AllBinaryLayer.AllBinaryLayer -> IO (())
right_impl this geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer = do
        geographicMapCellPosition <- (GeographicMapTopViewMaskGameLayerBehavior.getRightPosition this geographicMapInterfaceArray layer)
        when (geographicMapCellPosition /= SimpleGeographicMapCellPositionFactory.nULL_GEOGRAPHIC_MAP_CELL_POSITION) $ do
            possibleStepGeographicMapCellPosition <- (BasicGeographicMapCellPositionFactory.getAt ((jio (BasicGeographicMap.getGeographicMapCellPositionFactory ((jindex geographicMapInterfaceArray (0)))))) (jio (GeographicMapCellPosition.getColumn geographicMapCellPosition)) ((jio (GeographicMapCellPosition.getRow geographicMapCellPosition)) - 1))
            Control.Monad.void (MultiGeographicMapBehavior.getCellTypeAt ((jget (this).geographicMapBehavior)) geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
            hasSolidBlock <- (GeographicMapTopViewLayerBehavior.hasSolidBlock this geographicMapInterfaceArray geographicMapCellTypeArray)
            topViewCharacterInterface <- jpure (((javaCast layer :: TopViewCharacterInterface.TopViewCharacterInterface)))
            if hasSolidBlock then do
                readIORef (this).autoStepBlocks >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    Control.Monad.void (TopViewCharacterInterface.rightp topViewCharacterInterface)
                else do
                    Control.Monad.void (BasicDecimal.setint ((jio (VelocityProperties.getVelocityXBasicDecimalP velocityProperties))) 0)
            else do
                Control.Monad.void (TopViewCharacterInterface.rightp topViewCharacterInterface)
        pure ()


