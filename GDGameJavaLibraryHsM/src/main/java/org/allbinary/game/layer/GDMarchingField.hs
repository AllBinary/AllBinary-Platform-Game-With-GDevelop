{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDMarchingField where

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
import qualified JavaForEach
import qualified GDWorldImage -- same package or java.lang
import qualified Arrays -- java.util.Arrays
import qualified Graphics -- javax.microedition.lcdui.Graphics

default (Int, Int64, Double)

data GDMarchingField = GDMarchingField
    { header_ :: JavaHeader
    , cellWidthField :: IORef (Double)
    , cellHeightField :: IORef (Double)
    , thresholdField :: IORef (Double)
    , outside :: IORef (Bool)
    , interpolated :: IORef (Bool)
    , territoryBorder :: IORef (Double)
    , values :: IORef (JavaArray (JavaArray (Double)))
    , widthField :: IORef (Int)
    , heightField :: IORef (Int)
    , runs :: IORef (JavaArray (Int))
    , bounds :: IORef (JavaArray (Int))
    , dirty :: IORef (Bool)
    , hitboxesDirty :: IORef (Bool)
    , pixels :: IORef (JavaArray (Int))
    , fill :: IORef (Int)
    , firstRow :: IORef (Int)
    , lastRow :: IORef (Int)
    , floodQueue :: IORef (JavaArray (Int))
    }

instance JavaNull GDMarchingField where
    javaNull = javaNullRecord "GDMarchingField"

instance JavaEquals GDMarchingField where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDMarchingField where
    (==) = jrecordEquals

instance JavaObjectClass GDMarchingField where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDMarchingField"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "cellWidthField" GDMarchingField a where
    jfieldOf object = object.cellWidthField

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "cellHeightField" GDMarchingField a where
    jfieldOf object = object.cellHeightField

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "thresholdField" GDMarchingField a where
    jfieldOf object = object.thresholdField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "outside" GDMarchingField a where
    jfieldOf object = object.outside

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "interpolated" GDMarchingField a where
    jfieldOf object = object.interpolated

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "territoryBorder" GDMarchingField a where
    jfieldOf object = object.territoryBorder

instance (a ~ (JavaArray (JavaArray (Double)))) => JavaFieldOf.JFieldOf "values" GDMarchingField a where
    jfieldOf object = object.values

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "widthField" GDMarchingField a where
    jfieldOf object = object.widthField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "heightField" GDMarchingField a where
    jfieldOf object = object.heightField

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "runs" GDMarchingField a where
    jfieldOf object = object.runs

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "bounds" GDMarchingField a where
    jfieldOf object = object.bounds

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "dirty" GDMarchingField a where
    jfieldOf object = object.dirty

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "hitboxesDirty" GDMarchingField a where
    jfieldOf object = object.hitboxesDirty

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDMarchingField a where
    jfieldOf object = object.pixels

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fill" GDMarchingField a where
    jfieldOf object = object.fill

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "firstRow" GDMarchingField a where
    jfieldOf object = object.firstRow

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastRow" GDMarchingField a where
    jfieldOf object = object.lastRow

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "floodQueue" GDMarchingField a where
    jfieldOf object = object.floodQueue

eMPTY :: GDMarchingField
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_4 0 0 1 1))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDMarchingField
newRecord_ = do
    header_ <- newJavaHeader
    cellWidthField <- newIORef 0.0
    cellHeightField <- newIORef 0.0
    thresholdField <- newIORef 0.0
    outside <- newIORef False
    interpolated <- newIORef False
    territoryBorder <- newIORef 0.0
    values <- newIORef javaNull
    widthField <- newIORef 0
    heightField <- newIORef 0
    runs <- newIORef javaNull
    bounds <- newIORef javaNull
    dirty <- newIORef False
    hitboxesDirty <- newIORef False
    pixels <- newIORef javaNull
    fill <- newIORef 0
    firstRow <- newIORef 0
    lastRow <- newIORef 0
    floodQueue <- newIORef javaNull
    let this = GDMarchingField header_ cellWidthField cellHeightField thresholdField outside interpolated territoryBorder values widthField heightField runs bounds dirty hitboxesDirty pixels fill firstRow lastRow floodQueue
    jregisterLevel header_ this
    jregisterMethod header_ "setFill" (\() -> setFill_impl this)
    jregisterMethod header_ "fillOpacity" (\() -> fillOpacity_impl this)
    jregisterMethod header_ "setFillColor" (\() -> setFillColor_impl this)
    jregisterMethod header_ "setFillOpacity" (\() -> setFillOpacity_impl this)
    jregisterMethod header_ "threshold" (\() -> threshold_impl this)
    jregisterMethod header_ "cellWidth" (\() -> cellWidth_impl this)
    jregisterMethod header_ "cellHeight" (\() -> cellHeight_impl this)
    jregisterMethod header_ "fillOutside" (\() -> fillOutside_impl this)
    jregisterMethod header_ "setInterpolated" (\() -> setInterpolated_impl this)
    jregisterMethod header_ "setThreshold" (\() -> setThreshold_impl this)
    jregisterMethod header_ "setFillOutside" (\() -> setFillOutside_impl this)
    jregisterMethod header_ "setCellSize" (\() -> setCellSize_impl this)
    jregisterMethod header_ "valueAt" (\() -> valueAt_impl this)
    jregisterMethod header_ "contains" (\() -> contains_impl this)
    jregisterMethod header_ "initializeTerritory" (\() -> initializeTerritory_impl this)
    jregisterMethod header_ "completion" (\() -> completion_impl this)
    jregisterMethod header_ "visit" (\() -> visit_impl this)
    jregisterMethod header_ "flood" (\() -> flood_impl this)
    jregisterMethod header_ "width" (\() -> width_impl this)
    jregisterMethod header_ "height" (\() -> height_impl this)
    jregisterMethod header_ "columns" (\() -> columns_impl this)
    jregisterMethod header_ "rows" (\() -> rows_impl this)
    jregisterMethod header_ "setGridValue" (\() -> setGridValue_impl this)
    jregisterMethod header_ "transform" (\() -> transform_impl this)
    jregisterMethod header_ "clamp" (\() -> clamp_impl this)
    jregisterMethod header_ "hill" (\() -> hill_impl this)
    jregisterMethod header_ "normal" (\() -> normal_impl this)
    jregisterMethod header_ "merge" (\() -> merge_impl this)
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    jregisterMethod header_ "stroke" (\() -> stroke_j7_impl this)
    jregisterMethod header_ "stroke_8" (\() -> stroke_j8_impl this)
    jregisterMethod header_ "spans" (\() -> spans_impl this)
    jregisterMethod header_ "draw" (\() -> draw_impl this)
    jregisterMethod header_ "updateHitboxes" (\() -> updateHitboxes_impl this)
    jregisterMethod header_ "hitboxes" (\() -> hitboxes_impl this)
    jregisterMethod header_ "paintFill" (\() -> paintFill_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDMarchingField -> IO ()
initFields_ this = do
    jset this.thresholdField ((1 :: Double))
    jset this.territoryBorder ((19 :: Double))
    jset this.runs ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.bounds ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.pixels ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.floodQueue ((jnewArray (0) 0 :: JavaArray (Int)))
    pure ()


setFill :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
setFill object_ a1 a2 a3 a4 = jmethod object_ "setFill" (\() -> (setFill_impl (javaCast object_ :: GDMarchingField))) () a1 a2 a3 a4

setFill_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
setFill_super object_ a1 a2 a3 a4 = (setFill_impl (javaCast object_ :: GDMarchingField)) a1 a2 a3 a4

setFill_impl :: GDMarchingField -> Int -> Int -> Int -> Int -> IO (())
setFill_impl this !red !green !blue !alpha = do
        jset (this).fill ((((((jishl alpha 24)) Data.Bits..|. ((jishl red 16))) Data.Bits..|. ((jishl green 8))) Data.Bits..|. blue))
        jset (this).pixels ((jnewArray ((jint ((jget (this).widthField) * (jget (this).heightField)))) 0 :: JavaArray (Int)))
        jset (this).dirty (True)
        pure ()


fillOpacity :: (JavaObjectClass this_) => this_ -> IO (Int)
fillOpacity object_ = jmethod object_ "fillOpacity" (\() -> (fillOpacity_impl (javaCast object_ :: GDMarchingField))) ()

fillOpacity_super :: (JavaObjectClass this_) => this_ -> IO (Int)
fillOpacity_super object_ = (fillOpacity_impl (javaCast object_ :: GDMarchingField))

fillOpacity_impl :: GDMarchingField -> IO (Int)
fillOpacity_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jiushr (jget (this).fill) 24)) :: Int32) :: Int))


setFillColor :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setFillColor object_ a1 = jmethod object_ "setFillColor" (\() -> (setFillColor_impl (javaCast object_ :: GDMarchingField))) () a1

setFillColor_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setFillColor_super object_ a1 = (setFillColor_impl (javaCast object_ :: GDMarchingField)) a1

setFillColor_impl :: GDMarchingField -> Int -> IO (())
setFillColor_impl this !color = do
        next <- jpure (((((jget (this).fill) Data.Bits..&. (0xff000000 - 0x100000000))) Data.Bits..|. ((color Data.Bits..&. 0xffffff))))
        when (((jget (this).fill) /= next) && (this /= GDMarchingField.eMPTY)) $ do
            jset (this).fill (next)
            jset (this).dirty (True)
        pure ()


setFillOpacity :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setFillOpacity object_ a1 = jmethod object_ "setFillOpacity" (\() -> (setFillOpacity_impl (javaCast object_ :: GDMarchingField))) () a1

setFillOpacity_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setFillOpacity_super object_ a1 = (setFillOpacity_impl (javaCast object_ :: GDMarchingField)) a1

setFillOpacity_impl :: GDMarchingField -> Int -> IO (())
setFillOpacity_impl this !opacity = do
        hoisted_N67003 <- jpure ((jget (this).fill))
        next <- jpure ((((hoisted_N67003 Data.Bits..&. 0xffffff)) Data.Bits..|. ((jishl (jmax (0) (jmin (255) (opacity))) 24))))
        when (((jget (this).fill) /= next) && (this /= GDMarchingField.eMPTY)) $ do
            jset (this).fill (next)
            jset (this).dirty (True)
        pure ()


threshold :: (JavaObjectClass this_) => this_ -> IO (Double)
threshold object_ = jmethod object_ "threshold" (\() -> (threshold_impl (javaCast object_ :: GDMarchingField))) ()

threshold_super :: (JavaObjectClass this_) => this_ -> IO (Double)
threshold_super object_ = (threshold_impl (javaCast object_ :: GDMarchingField))

threshold_impl :: GDMarchingField -> IO (Double)
threshold_impl this = do
        jpure ((jget (this).thresholdField))


cellWidth :: (JavaObjectClass this_) => this_ -> IO (Double)
cellWidth object_ = jmethod object_ "cellWidth" (\() -> (cellWidth_impl (javaCast object_ :: GDMarchingField))) ()

cellWidth_super :: (JavaObjectClass this_) => this_ -> IO (Double)
cellWidth_super object_ = (cellWidth_impl (javaCast object_ :: GDMarchingField))

cellWidth_impl :: GDMarchingField -> IO (Double)
cellWidth_impl this = do
        jpure ((jget (this).cellWidthField))


cellHeight :: (JavaObjectClass this_) => this_ -> IO (Double)
cellHeight object_ = jmethod object_ "cellHeight" (\() -> (cellHeight_impl (javaCast object_ :: GDMarchingField))) ()

cellHeight_super :: (JavaObjectClass this_) => this_ -> IO (Double)
cellHeight_super object_ = (cellHeight_impl (javaCast object_ :: GDMarchingField))

cellHeight_impl :: GDMarchingField -> IO (Double)
cellHeight_impl this = do
        jpure ((jget (this).cellHeightField))


fillOutside :: (JavaObjectClass this_) => this_ -> IO (Bool)
fillOutside object_ = jmethod object_ "fillOutside" (\() -> (fillOutside_impl (javaCast object_ :: GDMarchingField))) ()

fillOutside_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
fillOutside_super object_ = (fillOutside_impl (javaCast object_ :: GDMarchingField))

fillOutside_impl :: GDMarchingField -> IO (Bool)
fillOutside_impl this = do
        jpure ((jget (this).outside))


setInterpolated :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setInterpolated object_ a1 = jmethod object_ "setInterpolated" (\() -> (setInterpolated_impl (javaCast object_ :: GDMarchingField))) () a1

setInterpolated_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setInterpolated_super object_ a1 = (setInterpolated_impl (javaCast object_ :: GDMarchingField)) a1

setInterpolated_impl :: GDMarchingField -> Bool -> IO (())
setInterpolated_impl this !value = do
        jset (this).interpolated (value)
        pure ()


setThreshold :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setThreshold object_ a1 = jmethod object_ "setThreshold" (\() -> (setThreshold_impl (javaCast object_ :: GDMarchingField))) () a1

setThreshold_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setThreshold_super object_ a1 = (setThreshold_impl (javaCast object_ :: GDMarchingField)) a1

setThreshold_impl :: GDMarchingField -> Double -> IO (())
setThreshold_impl this !threshold = do
        when ((this /= GDMarchingField.eMPTY) && ((jget (this).thresholdField) /= threshold)) $ do
            jset (this).thresholdField (threshold)
            jset (this).dirty (True)
            jset (this).hitboxesDirty (True)
        pure ()


setFillOutside :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFillOutside object_ a1 = jmethod object_ "setFillOutside" (\() -> (setFillOutside_impl (javaCast object_ :: GDMarchingField))) () a1

setFillOutside_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFillOutside_super object_ a1 = (setFillOutside_impl (javaCast object_ :: GDMarchingField)) a1

setFillOutside_impl :: GDMarchingField -> Bool -> IO (())
setFillOutside_impl this !value = do
        when ((this /= GDMarchingField.eMPTY) && ((jget (this).outside) /= value)) $ do
            jset (this).outside (value)
            jset (this).dirty (True)
        pure ()


setCellSize :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
setCellSize object_ a1 a2 = jmethod object_ "setCellSize" (\() -> (setCellSize_impl (javaCast object_ :: GDMarchingField))) () a1 a2

setCellSize_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
setCellSize_super object_ a1 a2 = (setCellSize_impl (javaCast object_ :: GDMarchingField)) a1 a2

setCellSize_impl :: GDMarchingField -> Double -> Double -> IO (())
setCellSize_impl this !width !height = do
    javaCatchReturn $ do
        when (((((this == GDMarchingField.eMPTY) || (width < ((1 :: Double)))) || (height < ((1 :: Double)))) || (Prelude.isNaN width)) || (Prelude.isNaN height)) $ do
            javaReturn (())
        when ((width /= (jget (this).cellWidthField)) || (height /= (jget (this).cellHeightField))) $ do
            jset (this).cellWidthField (width)
            jset (this).cellHeightField (height)
            readIORef (this).interpolated >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDMarchingField.clear this)
            jset (this).dirty (True)
            jset (this).hitboxesDirty (True)
    pure ()


valueAt :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
valueAt object_ a1 a2 = jmethod object_ "valueAt" (\() -> (valueAt_impl (javaCast object_ :: GDMarchingField))) () a1 a2

valueAt_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
valueAt_super object_ a1 a2 = (valueAt_impl (javaCast object_ :: GDMarchingField)) a1 a2

valueAt_impl :: GDMarchingField -> Double -> Double -> IO (Double)
valueAt_impl this !x !y = do
    javaCatchReturn $ do
        column <- jpure ((jd2i (Prelude.fromIntegral (Prelude.floor (x / (jget (this).cellWidthField)) :: Integer) :: Double)))
        row <- jpure ((jd2i (Prelude.fromIntegral (Prelude.floor (y / (jget (this).cellHeightField)) :: Integer) :: Double)))
        when ((((row < 0) || (column < 0)) || (row >= (jlength (jget (this).values)))) || (column >= (jlength (jindex ((jget (this).values)) (0))))) $ do
            javaReturn ((0 :: Double) :: Double)
        readIORef (this).interpolated >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ((jindex ((jindex ((jget (this).values)) (row))) (column)) :: Double)
        when (((jint (row + 1)) >= (jio (GDMarchingField.rows this))) || ((jint (column + 1)) >= (jio (GDMarchingField.columns this)))) $ do
            javaReturn ((0 :: Double) :: Double)
        gridX <- jpure ((x / (jget (this).cellWidthField)))
        gridY <- jpure ((y / (jget (this).cellHeightField)))
        weighted <- newIORef =<< jpure ((0 :: Double) :: Double)
        total <- newIORef =<< jpure ((0 :: Double) :: Double)
        forM_ [row .. (jint (row + 1))] $ \v -> javaIteration (pure ()) $ do
            forM_ [column .. (jint (column + 1))] $ \u -> javaIteration (pure ()) $ do
                distance <- jpure ((jhypot (((Prelude.fromIntegral u)) - gridX) (((Prelude.fromIntegral v)) - gridY)))
                when (distance == ((0 :: Double))) $ do
                    javaReturn ((jindex ((jindex ((jget (this).values)) (v))) (u)) :: Double)
                jset weighted (((jget weighted) + ((jindex ((jindex ((jget (this).values)) (v))) (u)) / distance)))
                jset total (((jget total) + (((1 :: Double)) / distance)))
        jpure (((jget weighted) / (jget total)))


contains :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Bool)
contains object_ a1 a2 = jmethod object_ "contains" (\() -> (contains_impl (javaCast object_ :: GDMarchingField))) () a1 a2

contains_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Bool)
contains_super object_ a1 a2 = (contains_impl (javaCast object_ :: GDMarchingField)) a1 a2

contains_impl :: GDMarchingField -> Double -> Double -> IO (Bool)
contains_impl this !x !y = do
    javaCatchReturn $ do
        readIORef (this).interpolated >>= \javaGuardValue_ -> when (javaGuardValue_ && (jget (this).outside)) $ do
            hoisted_N69861 <- (GDMarchingField.valueAt this (x) (y))
            javaReturn ((hoisted_N69861 < (jget (this).thresholdField)) :: Bool)
        hoisted_N69934 <- (GDMarchingField.valueAt this (x) (y))
        jpure ((hoisted_N69934 > (jget (this).thresholdField)))


initializeTerritory :: (JavaObjectClass this_) => this_ -> Double -> IO (())
initializeTerritory object_ a1 = jmethod object_ "initializeTerritory" (\() -> (initializeTerritory_impl (javaCast object_ :: GDMarchingField))) () a1

initializeTerritory_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
initializeTerritory_super object_ a1 = (initializeTerritory_impl (javaCast object_ :: GDMarchingField)) a1

initializeTerritory_impl :: GDMarchingField -> Double -> IO (())
initializeTerritory_impl this !border = do
    javaCatchReturn $ do
        when (this == GDMarchingField.eMPTY) $ do
            javaReturn (())
        jset (this).territoryBorder (border)
        Control.Monad.void (GDMarchingField.clear this)
        Control.Monad.void (GDMarchingField.stroke_j7 this (0 :: Double) (0 :: Double) (Prelude.fromIntegral (jget (this).widthField)) (0 :: Double) (border) (1.5) False)
        Control.Monad.void (GDMarchingField.stroke_j7 this (Prelude.fromIntegral (jget (this).widthField)) (0 :: Double) (Prelude.fromIntegral (jget (this).widthField)) (Prelude.fromIntegral (jget (this).heightField)) (border) (1.5) False)
        Control.Monad.void (GDMarchingField.stroke_j7 this (Prelude.fromIntegral (jget (this).widthField)) (Prelude.fromIntegral (jget (this).heightField)) (0 :: Double) (Prelude.fromIntegral (jget (this).heightField)) (border) (1.5) False)
        Control.Monad.void (GDMarchingField.stroke_j7 this (0 :: Double) (Prelude.fromIntegral (jget (this).heightField)) (0 :: Double) (0 :: Double) (border) (1.5) False)
        Control.Monad.void (GDMarchingField.draw this)
        Control.Monad.void (GDMarchingField.updateHitboxes this)
    pure ()


completion :: (JavaObjectClass this_) => this_ -> IO (Int)
completion object_ = jmethod object_ "completion" (\() -> (completion_impl (javaCast object_ :: GDMarchingField))) ()

completion_super :: (JavaObjectClass this_) => this_ -> IO (Int)
completion_super object_ = (completion_impl (javaCast object_ :: GDMarchingField))

completion_impl :: GDMarchingField -> IO (Int)
completion_impl this = do
        start <- jpure (((jget (this).territoryBorder) * 1.5))
        strideX <- jpure ((((((Prelude.fromIntegral (jget (this).widthField))) - (((2 :: Double)) * start))) / ((9 :: Double))))
        strideY <- jpure ((((((Prelude.fromIntegral (jget (this).heightField))) - (((2 :: Double)) * start))) / ((9 :: Double))))
        count <- newIORef =<< jpure (0 :: Int)
        forM_ [0 .. 10 - 1] $ \y -> javaIteration (pure ()) $ do
            forM_ [0 .. 10 - 1] $ \x -> javaIteration (pure ()) $ do
                (GDMarchingField.valueAt this (start + (((Prelude.fromIntegral x)) * strideX)) (start + (((Prelude.fromIntegral y)) * strideY))) >>= \javaGuardValue_ -> when (javaGuardValue_ > ((1 :: Double))) $ do
                    jset count (jint ((jget count) + 1))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget count)) :: Int32) :: Int))


visit :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> Double -> Bool -> Int -> IO (Int)
visit object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "visit" (\() -> (visit_impl (javaCast object_ :: GDMarchingField))) () a1 a2 a3 a4 a5 a6

visit_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> Double -> Bool -> Int -> IO (Int)
visit_super object_ a1 a2 a3 a4 a5 a6 = (visit_impl (javaCast object_ :: GDMarchingField)) a1 a2 a3 a4 a5 a6

visit_impl :: GDMarchingField -> Int -> Int -> Double -> Double -> Bool -> Int -> IO (Int)
visit_impl this !x !y !threshold !fillValue !erase !count = do
    javaCatchReturn $ do
        when ((((x < 0) || (x >= (jio (GDMarchingField.columns this)))) || (y < 0)) || (y >= (jio (GDMarchingField.rows this)))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (count) :: Int32) :: Int) :: Int)
        old <- jpure ((jindex ((jindex ((jget (this).values)) (y))) (x)))
        when ((old == fillValue) || ((if erase then (old <= threshold) else (old >= threshold)))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (count) :: Int32) :: Int) :: Int)
        jsetIndex ((jindex ((jget (this).values)) (y))) (x) (fillValue)
        hoisted_N71810 <- jpure ((jget (this).floodQueue))
        hoisted_N71846 <- (GDMarchingField.columns this)
        jsetIndex hoisted_N71810 (count) ((jint ((jint (y * hoisted_N71846)) + x)))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (count + 1))) :: Int32) :: Int))


flood :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (())
flood object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "flood" (\() -> (flood_impl (javaCast object_ :: GDMarchingField))) () a1 a2 a3 a4 a5 a6

flood_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (())
flood_super object_ a1 a2 a3 a4 a5 a6 = (flood_impl (javaCast object_ :: GDMarchingField)) a1 a2 a3 a4 a5 a6

flood_impl :: GDMarchingField -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (())
flood_impl this !originX !originY !limit !thickness !cappingRatio !erase = do
    javaCatchReturn $ do
        when (this == GDMarchingField.eMPTY) $ do
            javaReturn (())
        columns <- (GDMarchingField.columns this)
        rows <- (GDMarchingField.rows this)
        when ((jlength (jget (this).floodQueue)) < (jint (rows * columns))) $ do
            jset (this).floodQueue ((jnewArray ((jint (rows * columns))) 0 :: JavaArray (Int)))
        radius <- jpure ((thickness / (jget (this).cellWidthField)))
        fillValue <- jpure ((if erase then (0 :: Double) else (jmax (limit) (((radius * radius) * ((1024 :: Double))) * ((1024 :: Double))))))
        hoisted_N72576 <- jpure ((jget (this).cellWidthField))
        count <- newIORef =<< (GDMarchingField.visit this (jint (Prelude.fromIntegral (jroundd (originX / hoisted_N72576)))) (jint (Prelude.fromIntegral (jroundd (originY / (jget (this).cellHeightField))))) (limit) (fillValue) erase 0)
        readIORef count >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn (())
        forM_ [0 .. (jget count) - 1] $ \i -> javaIteration (pure ()) $ do
            x <- jpure ((jirem (jindex ((jget (this).floodQueue)) (i)) columns))
            y <- jpure ((jidiv (jindex ((jget (this).floodQueue)) (i)) columns))
            assignedValue <- (GDMarchingField.visit this (jint (x - 1)) y (limit) (fillValue) erase (jget count))
            jset count (assignedValue)
            assignedValue <- (GDMarchingField.visit this (jint (x + 1)) y (limit) (fillValue) erase (jget count))
            jset count (assignedValue)
            assignedValue <- (GDMarchingField.visit this x (jint (y - 1)) (limit) (fillValue) erase (jget count))
            jset count (assignedValue)
            assignedValue <- (GDMarchingField.visit this x (jint (y + 1)) (limit) (fillValue) erase (jget count))
            jset count (assignedValue)
        when ((cappingRatio > ((0 :: Double))) && (thickness > ((0 :: Double)))) $ do
            forM_ [0 .. (jget count) - 1] $ \i -> javaIteration (pure ()) $ do
                x <- jpure ((jirem (jindex ((jget (this).floodQueue)) (i)) columns))
                y <- jpure ((jidiv (jindex ((jget (this).floodQueue)) (i)) columns))
                when ((((((x > 0) && ((jindex ((jindex ((jget (this).values)) (y))) ((jint (x - 1)))) /= fillValue))) || ((((jint (x + 1)) < columns) && ((jindex ((jindex ((jget (this).values)) (y))) ((jint (x + 1)))) /= fillValue)))) || (((y > 0) && ((jindex ((jindex ((jget (this).values)) ((jint (y - 1))))) (x)) /= fillValue)))) || ((((jint (y + 1)) < rows) && ((jindex ((jindex ((jget (this).values)) ((jint (y + 1))))) (x)) /= fillValue)))) $ do
                    Control.Monad.void (GDMarchingField.stroke_j7 this (((Prelude.fromIntegral x)) * (jget (this).cellWidthField)) (((Prelude.fromIntegral y)) * (jget (this).cellHeightField)) (((Prelude.fromIntegral x)) * (jget (this).cellWidthField)) (((Prelude.fromIntegral y)) * (jget (this).cellHeightField)) (thickness) (cappingRatio) erase)
                    jsetIndex ((jindex ((jget (this).values)) (y))) (x) (fillValue)
        jset (this).dirty (True)
        jset (this).hitboxesDirty (True)
    pure ()


width :: (JavaObjectClass this_) => this_ -> IO (Int)
width object_ = jmethod object_ "width" (\() -> (width_impl (javaCast object_ :: GDMarchingField))) ()

width_super :: (JavaObjectClass this_) => this_ -> IO (Int)
width_super object_ = (width_impl (javaCast object_ :: GDMarchingField))

width_impl :: GDMarchingField -> IO (Int)
width_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).widthField)) :: Int32) :: Int))


height :: (JavaObjectClass this_) => this_ -> IO (Int)
height object_ = jmethod object_ "height" (\() -> (height_impl (javaCast object_ :: GDMarchingField))) ()

height_super :: (JavaObjectClass this_) => this_ -> IO (Int)
height_super object_ = (height_impl (javaCast object_ :: GDMarchingField))

height_impl :: GDMarchingField -> IO (Int)
height_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).heightField)) :: Int32) :: Int))


columns :: (JavaObjectClass this_) => this_ -> IO (Int)
columns object_ = jmethod object_ "columns" (\() -> (columns_impl (javaCast object_ :: GDMarchingField))) ()

columns_super :: (JavaObjectClass this_) => this_ -> IO (Int)
columns_super object_ = (columns_impl (javaCast object_ :: GDMarchingField))

columns_impl :: GDMarchingField -> IO (Int)
columns_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength (jindex ((jget (this).values)) (0)))) :: Int32) :: Int))


rows :: (JavaObjectClass this_) => this_ -> IO (Int)
rows object_ = jmethod object_ "rows" (\() -> (rows_impl (javaCast object_ :: GDMarchingField))) ()

rows_super :: (JavaObjectClass this_) => this_ -> IO (Int)
rows_super object_ = (rows_impl (javaCast object_ :: GDMarchingField))

rows_impl :: GDMarchingField -> IO (Int)
rows_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength (jget (this).values))) :: Int32) :: Int))


setGridValue :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> IO (())
setGridValue object_ a1 a2 a3 = jmethod object_ "setGridValue" (\() -> (setGridValue_impl (javaCast object_ :: GDMarchingField))) () a1 a2 a3

setGridValue_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> IO (())
setGridValue_super object_ a1 a2 a3 = (setGridValue_impl (javaCast object_ :: GDMarchingField)) a1 a2 a3

setGridValue_impl :: GDMarchingField -> Int -> Int -> Double -> IO (())
setGridValue_impl this !column !row !value = do
    javaCatchReturn $ do
        when (((((this == GDMarchingField.eMPTY) || (column < 0)) || (row < 0)) || (column >= (jio (GDMarchingField.columns this)))) || (row >= (jio (GDMarchingField.rows this)))) $ do
            javaReturn (())
        when ((jindex ((jindex ((jget (this).values)) (row))) (column)) /= value) $ do
            jsetIndex ((jindex ((jget (this).values)) (row))) (column) (value)
            jset (this).dirty (True)
            jset (this).hitboxesDirty (True)
    pure ()


transform :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
transform object_ a1 a2 = jmethod object_ "transform" (\() -> (transform_impl (javaCast object_ :: GDMarchingField))) () a1 a2

transform_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
transform_super object_ a1 a2 = (transform_impl (javaCast object_ :: GDMarchingField)) a1 a2

transform_impl :: GDMarchingField -> Double -> Double -> IO (())
transform_impl this !coefficient !offset = do
    javaCatchReturn $ do
        when (this == GDMarchingField.eMPTY) $ do
            javaReturn (())
        jpure ((jget (this).values)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \row -> javaIteration (pure ()) $ do
            forM_ [0 .. (jlength (jget row)) - 1] $ \x -> javaIteration (pure ()) $ do
                jsetIndex ((jget row)) (x) ((if (coefficient == ((0 :: Double))) then offset else ((coefficient * (jindex ((jget row)) (x))) + offset)))
        jset (this).dirty (True)
        jset (this).hitboxesDirty (True)
    pure ()


clamp :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
clamp object_ a1 a2 = jmethod object_ "clamp" (\() -> (clamp_impl (javaCast object_ :: GDMarchingField))) () a1 a2

clamp_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
clamp_super object_ a1 a2 = (clamp_impl (javaCast object_ :: GDMarchingField)) a1 a2

clamp_impl :: GDMarchingField -> Double -> Double -> IO (())
clamp_impl this !minimum !maximum = do
    javaCatchReturn $ do
        when (this == GDMarchingField.eMPTY) $ do
            javaReturn (())
        jpure ((jget (this).values)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \row -> javaIteration (pure ()) $ do
            forM_ [0 .. (jlength (jget row)) - 1] $ \x -> javaIteration (pure ()) $ do
                jsetIndex ((jget row)) (x) ((jmax (minimum) (jmin (maximum) (jindex ((jget row)) (x)))))
        jset (this).dirty (True)
        jset (this).hitboxesDirty (True)
    pure ()


combine :: Double -> Double -> String -> IO (Double)
combine !old !value !operation = do
    javaCatchReturn $ do
        case operation of
            switchValue | switchValue == "Addition" -> do
                javaReturn ((old + value) :: Double)
            switchValue | switchValue == "Subtraction" -> do
                javaReturn ((old - value) :: Double)
            switchValue | switchValue == "Multiplication" -> do
                javaReturn ((old * value) :: Double)
            switchValue | switchValue == "Minimum" -> do
                javaReturn ((jmin (old) (value)) :: Double)
            _ -> do
                javaReturn ((jmax (old) (value)) :: Double)


hill :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> String -> IO (())
hill object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "hill" (\() -> (hill_impl (javaCast object_ :: GDMarchingField))) () a1 a2 a3 a4 a5 a6 a7

hill_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> String -> IO (())
hill_super object_ a1 a2 a3 a4 a5 a6 a7 = (hill_impl (javaCast object_ :: GDMarchingField)) a1 a2 a3 a4 a5 a6 a7

hill_impl :: GDMarchingField -> Double -> Double -> Double -> Double -> Double -> Double -> String -> IO (())
hill_impl this !centerX !centerY !height !radius !opacity !cappingRatio !operation = do
    javaCatchReturn $ do
        when ((this == GDMarchingField.eMPTY) || (radius <= ((0 :: Double)))) $ do
            javaReturn (())
        peak <- jpure ((jmax (1 :: Double) (height)))
        scale <- jpure (((((Prelude.log peak) * (jget (this).cellWidthField)) * (jget (this).cellWidthField)) / ((radius * radius))))
        reach <- jpure ((radius * cappingRatio))
        firstX <- jpure ((jmax (0) (jd2i (Prelude.fromIntegral (Prelude.floor (((centerX - reach)) / (jget (this).cellWidthField)) :: Integer) :: Double))))
        hoisted_N77106 <- (GDMarchingField.columns this)
        lastX <- jpure ((jmin (jint (hoisted_N77106 - 1)) (jd2i (Prelude.fromIntegral (Prelude.ceiling (((centerX + reach)) / (jget (this).cellWidthField)) :: Integer) :: Double))))
        firstY <- jpure ((jmax (0) (jd2i (Prelude.fromIntegral (Prelude.floor (((centerY - reach)) / (jget (this).cellHeightField)) :: Integer) :: Double))))
        hoisted_N77394 <- (GDMarchingField.rows this)
        lastY <- jpure ((jmin (jint (hoisted_N77394 - 1)) (jd2i (Prelude.fromIntegral (Prelude.ceiling (((centerY + reach)) / (jget (this).cellHeightField)) :: Integer) :: Double))))
        forM_ [firstY .. lastY] $ \y -> javaIteration (pure ()) $ do
            dy <- jpure ((((Prelude.fromIntegral y)) - (centerY / (jget (this).cellHeightField))))
            forM_ [firstX .. lastX] $ \x -> javaIteration (pure ()) $ do
                dx <- jpure ((((Prelude.fromIntegral x)) - (centerX / (jget (this).cellWidthField))))
                distanceSquared <- jpure ((jmax (1.0 / ((Prelude.fromIntegral ((jint (1024 * 1024)))))) ((dx * dx) + (dy * dy))))
                strength <- jpure (((opacity * peak) * (Prelude.exp ((Prelude.negate distanceSquared) * scale))))
                hoisted_N77977 <- (GDMarchingField.combine (jindex ((jindex ((jget (this).values)) (y))) (x)) (strength) operation)
                Control.Monad.void (GDMarchingField.setGridValue this x y (hoisted_N77977))
    pure ()


normal :: (JavaObjectClass this_) => this_ -> Double -> Double -> Int -> IO (Double)
normal object_ a1 a2 a3 = jmethod object_ "normal" (\() -> (normal_impl (javaCast object_ :: GDMarchingField))) () a1 a2 a3

normal_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Int -> IO (Double)
normal_super object_ a1 a2 a3 = (normal_impl (javaCast object_ :: GDMarchingField)) a1 a2 a3

normal_impl :: GDMarchingField -> Double -> Double -> Int -> IO (Double)
normal_impl this !pointX !pointY !component = do
    javaCatchReturn $ do
        when ((((pointX < ((0 :: Double))) || (pointY < ((0 :: Double)))) || (pointX > ((Prelude.fromIntegral (jget (this).widthField))))) || (pointY > ((Prelude.fromIntegral (jget (this).heightField))))) $ do
            javaReturn ((0 :: Double) :: Double)
        when (((jio (GDMarchingField.rows this)) < 3) || ((jio (GDMarchingField.columns this)) < 3)) $ do
            javaReturn ((Prelude.fromIntegral (if (component == 2) then 1 else 0)) :: Double)
        hoisted_N78758 <- (GDMarchingField.columns this)
        gridX <- jpure ((jmax (1 :: Double) (jmin (Prelude.fromIntegral (jint (hoisted_N78758 - 2))) (pointX / (jget (this).cellWidthField)))))
        hoisted_N78898 <- (GDMarchingField.rows this)
        gridY <- jpure ((jmax (1 :: Double) (jmin (Prelude.fromIntegral (jint (hoisted_N78898 - 2))) (pointY / (jget (this).cellHeightField)))))
        column <- jpure ((jd2i gridX))
        row <- jpure ((jd2i gridY))
        nx <- newIORef =<< jpure ((0 :: Double) :: Double)
        ny <- newIORef =<< jpure ((0 :: Double) :: Double)
        nz <- newIORef =<< jpure ((0 :: Double) :: Double)
        y <- newIORef =<< jpure (row :: Int)
        fix $ \loop -> pure () >>= \() -> when (((Prelude.fromIntegral (jget y))) <= (Prelude.fromIntegral (Prelude.ceiling gridY :: Integer) :: Double)) $ javaIteration (do { jset y (jint ((jget y) + 1)); loop }) $ do
            x <- newIORef =<< jpure (column :: Int)
            fix $ \loop -> pure () >>= \() -> when (((Prelude.fromIntegral (jget x))) <= (Prelude.fromIntegral (Prelude.ceiling gridX :: Integer) :: Double)) $ javaIteration (do { jset x (jint ((jget x) + 1)); loop }) $ do
                z <- jpure ((jindex ((jindex ((jget (this).values)) ((jget y)))) ((jget x))))
                left <- jpure (((jindex ((jindex ((jget (this).values)) ((jget y)))) ((jint ((jget x) - 1)))) - z))
                right <- jpure (((jindex ((jindex ((jget (this).values)) ((jget y)))) ((jint ((jget x) + 1)))) - z))
                top <- jpure (((jindex ((jindex ((jget (this).values)) ((jint ((jget y) - 1))))) ((jget x))) - z))
                bottom <- jpure (((jindex ((jindex ((jget (this).values)) ((jint ((jget y) + 1))))) ((jget x))) - z))
                l <- jpure ((((1 :: Double)) / (jhypot (1 :: Double) left)))
                r <- jpure ((((1 :: Double)) / (jhypot (1 :: Double) right)))
                t <- jpure ((((1 :: Double)) / (jhypot (1 :: Double) top)))
                b <- jpure ((((1 :: Double)) / (jhypot (1 :: Double) bottom)))
                distance <- jpure ((jhypot (gridX - ((Prelude.fromIntegral (jget x)))) (gridY - ((Prelude.fromIntegral (jget y))))))
                weight <- jpure ((if (distance == ((0 :: Double))) then (1 :: Double) else (((1 :: Double)) / distance)))
                jset nx (((jget nx) + (((((left * l) - (right * r))) * ((t + b))) * weight)))
                jset ny (((jget ny) + (((((top * t) - (bottom * b))) * ((l + r))) * weight)))
                jset nz (((jget nz) + ((((l + r)) * ((t + b))) * weight)))
        length <- jpure ((Prelude.sqrt ((((jget nx) * (jget nx)) + ((jget ny) * (jget ny))) + ((jget nz) * (jget nz)))))
        when (length == ((0 :: Double))) $ do
            javaReturn ((Prelude.fromIntegral (if (component == 2) then 1 else 0)) :: Double)
        jpure ((((if (component == 0) then (jget nx) else (if (component == 1) then (jget ny) else (jget nz)))) / length))


merge :: (JavaObjectClass this_) => this_ -> GDMarchingField -> String -> IO (())
merge object_ a1 a2 = jmethod object_ "merge" (\() -> (merge_impl (javaCast object_ :: GDMarchingField))) () a1 a2

merge_super :: (JavaObjectClass this_) => this_ -> GDMarchingField -> String -> IO (())
merge_super object_ a1 a2 = (merge_impl (javaCast object_ :: GDMarchingField)) a1 a2

merge_impl :: GDMarchingField -> GDMarchingField -> String -> IO (())
merge_impl this source !operation = do
    javaCatchReturn $ do
        when ((this == GDMarchingField.eMPTY) || (source == GDMarchingField.eMPTY)) $ do
            javaReturn (())
        rows <- jpure ((jmin (jlength (jget (this).values)) (jlength (jget (source).values))))
        columns <- jpure ((jmin (jlength (jindex ((jget (this).values)) (0))) (jlength (jindex ((jget (source).values)) (0)))))
        forM_ [0 .. rows - 1] $ \row -> javaIteration (pure ()) $ do
            output <- jpure ((jindex ((jget (this).values)) (row)))
            input <- jpure ((jindex ((jget (source).values)) (row)))
            forM_ [0 .. columns - 1] $ \column -> javaIteration (pure ()) $ do
                old <- jpure ((jindex output (column)))
                value <- jpure ((jindex input (column)))
                assignedValue <- (GDMarchingField.combine (old) (value) operation)
                jsetIndex output (column) (assignedValue)
                when ((jindex output (column)) /= old) $ do
                    jset (this).dirty (True)
                    jset (this).hitboxesDirty (True)
    pure ()


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: GDMarchingField))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: GDMarchingField))

clear_impl :: GDMarchingField -> IO (())
clear_impl this = do
        columns <- jpure ((jint (1 + (jd2i (Prelude.fromIntegral (Prelude.ceiling (((Prelude.fromIntegral (jget (this).widthField))) / (jget (this).cellWidthField)) :: Integer) :: Double)))))
        rows <- jpure ((jint (1 + (jd2i (Prelude.fromIntegral (Prelude.ceiling (((Prelude.fromIntegral (jget (this).heightField))) / (jget (this).cellHeightField)) :: Integer) :: Double)))))
        if (((jlength (jget (this).values)) /= rows) || ((jlength (jindex ((jget (this).values)) (0))) /= columns)) then do
            jset (this).values ((jnewArray2 (rows) (columns) 0.0))
        else do
            jpure ((jget (this).values)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \row -> javaIteration (pure ()) $ do
                Control.Monad.void (Arrays.fill (jget row) (0.0))
        jset (this).dirty (True)
        jset (this).hitboxesDirty (True)
        pure ()

new_4 :: Int -> Int -> Int -> Int -> IO GDMarchingField
new_4 width height cellWidth cellHeight = do
    this <- newRecord_
    init_4 this width height cellWidth cellHeight
    pure this

init_4 :: GDMarchingField -> Int -> Int -> Int -> Int -> IO ()
init_4 this width height cellWidth cellHeight = do
        initFields_ this
        jset (this).widthField (width)
        jset (this).heightField (height)
        jset (this).cellWidthField ((Prelude.fromIntegral (jmax (1) (cellWidth))))
        jset (this).cellHeightField ((Prelude.fromIntegral (jmax (1) (cellHeight))))
        hoisted_N83060 <- jpure ((jget (this).cellHeightField))
        jset (this).values ((jnewArray2 ((jint (1 + (jd2i (Prelude.fromIntegral (Prelude.ceiling (((Prelude.fromIntegral height)) / hoisted_N83060) :: Integer) :: Double))))) ((jint (1 + (jd2i (Prelude.fromIntegral (Prelude.ceiling (((Prelude.fromIntegral width)) / (jget (this).cellWidthField)) :: Integer) :: Double))))) 0.0))
        pure ()


stroke_j7 :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (())
stroke_j7 object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "stroke" (\() -> (stroke_j7_impl (javaCast object_ :: GDMarchingField))) () a1 a2 a3 a4 a5 a6 a7

stroke_j7_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (())
stroke_j7_super object_ a1 a2 a3 a4 a5 a6 a7 = (stroke_j7_impl (javaCast object_ :: GDMarchingField)) a1 a2 a3 a4 a5 a6 a7

stroke_j7_impl :: GDMarchingField -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (())
stroke_j7_impl this !startX !startY !endX !endY !radius !cap !erase = do
        Control.Monad.void (GDMarchingField.stroke_j8 this (startX) (startY) (endX) (endY) (radius) (cap) erase False)
        pure ()


stroke_j8 :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> Bool -> IO (())
stroke_j8 object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "stroke_8" (\() -> (stroke_j8_impl (javaCast object_ :: GDMarchingField))) () a1 a2 a3 a4 a5 a6 a7 a8

stroke_j8_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> Bool -> IO (())
stroke_j8_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (stroke_j8_impl (javaCast object_ :: GDMarchingField)) a1 a2 a3 a4 a5 a6 a7 a8

stroke_j8_impl :: GDMarchingField -> Double -> Double -> Double -> Double -> Double -> Double -> Bool -> Bool -> IO (())
stroke_j8_impl this !startX !startY !endX !endY !radius !cap !erase !additive = do
    javaCatchReturn $ do
        when ((radius <= ((0 :: Double))) || (this == GDMarchingField.eMPTY)) $ do
            javaReturn (())
        dx <- jpure ((endX - startX))
        dy <- jpure ((endY - startY))
        length2 <- jpure (((dx * dx) + (dy * dy)))
        r2 <- jpure ((radius * radius))
        reach <- jpure ((if (cap <= ((0 :: Double))) then (1 / 0 :: Double) else (cap * radius)))
        firstX <- jpure ((jmax (0) (jd2i (Prelude.fromIntegral (Prelude.ceiling ((((jmin (startX) (endX)) - reach)) / (jget (this).cellWidthField)) :: Integer) :: Double))))
        hoisted_N84208 <- jpure ((jget (this).values))
        hoisted_N84190 <- jpure ((jlength (jindex hoisted_N84208 (0))))
        lastX <- jpure ((jmin (jint (hoisted_N84190 - 1)) (jd2i (Prelude.fromIntegral (Prelude.floor ((((jmax (startX) (endX)) + reach)) / (jget (this).cellWidthField)) :: Integer) :: Double))))
        firstY <- jpure ((jmax (0) (jd2i (Prelude.fromIntegral (Prelude.ceiling ((((jmin (startY) (endY)) - reach)) / (jget (this).cellHeightField)) :: Integer) :: Double))))
        hoisted_N84558 <- jpure ((jlength (jget (this).values)))
        lastY <- jpure ((jmin (jint (hoisted_N84558 - 1)) (jd2i (Prelude.fromIntegral (Prelude.floor ((((jmax (startY) (endY)) + reach)) / (jget (this).cellHeightField)) :: Integer) :: Double))))
        forM_ [firstY .. lastY] $ \row -> javaIteration (pure ()) $ do
            y <- jpure (((((Prelude.fromIntegral row)) * (jget (this).cellHeightField)) - startY))
            forM_ [firstX .. lastX] $ \col -> javaIteration (pure ()) $ do
                x <- jpure (((((Prelude.fromIntegral col)) * (jget (this).cellWidthField)) - startX))
                t <- jpure ((if (length2 == ((0 :: Double))) then (0 :: Double) else (jmax (0 :: Double) (jmin (1 :: Double) ((((x * dx) + (y * dy))) / length2)))))
                a <- jpure ((x - (t * dx)))
                b <- jpure ((y - (t * dy)))
                d2 <- jpure (((a * a) + (b * b)))
                when ((cap > ((0 :: Double))) && (d2 > ((cap * cap) * r2))) $ do
                    throwIO JavaContinue
                old <- jpure ((jindex ((jindex ((jget (this).values)) (row))) (col)))
                strength <- jpure ((r2 / (jmax (d2) (0.000001))))
                value <- jpure ((if erase then (jmin (old) (d2 / r2)) else (if additive then (old + strength) else (jmax (old) (strength)))))
                when (old /= value) $ do
                    jsetIndex ((jindex ((jget (this).values)) (row))) (col) (value)
                    jset (this).dirty (True)
                    jset (this).hitboxesDirty (True)
    pure ()

-- The Java overloads of stroke by their parameter count
class JArity_GDMarchingField_stroke f_ where
    stroke :: f_
instance (JavaObjectClass this_, a1 ~ (Double), a2 ~ (Double), a3 ~ (Double), a4 ~ (Double), a5 ~ (Double), a6 ~ (Double), a7 ~ (Bool), r_ ~ (())) => JArity_GDMarchingField_stroke (this_ -> a1 -> a2 -> a3 -> a4 -> a5 -> a6 -> a7 -> IO r_) where
    stroke = stroke_j7
instance (JavaObjectClass this_, a1 ~ (Double), a2 ~ (Double), a3 ~ (Double), a4 ~ (Double), a5 ~ (Double), a6 ~ (Double), a7 ~ (Bool), a8 ~ (Bool), r_ ~ (())) => JArity_GDMarchingField_stroke (this_ -> a1 -> a2 -> a3 -> a4 -> a5 -> a6 -> a7 -> a8 -> IO r_) where
    stroke = stroke_j8


spans :: (JavaObjectClass this_) => this_ -> Bool -> IO (JavaArray (Int))
spans object_ a1 = jmethod object_ "spans" (\() -> (spans_impl (javaCast object_ :: GDMarchingField))) () a1

spans_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (JavaArray (Int))
spans_super object_ a1 = (spans_impl (javaCast object_ :: GDMarchingField)) a1

spans_impl :: GDMarchingField -> Bool -> IO (JavaArray (Int))
spans_impl this !vertical = do
        across <- jpure ((if vertical then (jget (this).heightField) else (jget (this).widthField)))
        along <- jpure ((if vertical then (jget (this).widthField) else (jget (this).heightField)))
        step <- jpure ((if vertical then (jget (this).cellHeightField) else (jget (this).cellWidthField)))
        stride <- jpure ((if vertical then (jget (this).cellWidthField) else (jget (this).cellHeightField)))
        axis <- jpure ((if vertical then 1 else 0))
        cells <- jpure ((jint (((if vertical then (jlength (jget (this).values)) else (jlength (jindex ((jget (this).values)) (0))))) - 1)))
        strips <- jpure ((jint (((if vertical then (jlength (jindex ((jget (this).values)) (0))) else (jlength (jget (this).values)))) - 1)))
        inverse <- jpure (((Prelude.not vertical) && (jget (this).outside)))
        result <- newIORef =<< jpure ((jnewArray (128) 0 :: JavaArray (Int)))
        size <- newIORef =<< jpure (0 :: Int)
        Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [0, 0 + (2) .. along - 1] $ \offset -> javaIteration (pure ()) $ do
            index <- jpure ((jd2i ((((Prelude.fromIntegral offset)) / stride))))
            when (index >= strips) $ do
                throwIO JavaBreak
            fraction <- jpure ((jmin (1 :: Double) (((((let { remainderLeft_ = ((Prelude.fromIntegral offset)); remainderRight_ = stride } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)) + 0.5)) / stride)))
            start <- newIORef =<< jpure ((Prelude.negate 1) :: Int)
            previous <- newIORef =<< jpure ((0 :: Double) :: Double)
            wasInside <- newIORef =<< jpure (False :: Bool)
            forM_ [0 .. cells] $ \i -> javaIteration (pure ()) $ do
                lo <- jpure ((if vertical then (jindex ((jindex ((jget (this).values)) (i))) (index)) else (jindex ((jindex ((jget (this).values)) (index))) (i))))
                hi <- jpure ((if vertical then (jindex ((jindex ((jget (this).values)) (i))) ((jint (index + 1)))) else (jindex ((jindex ((jget (this).values)) ((jint (index + 1))))) (i))))
                value <- jpure ((lo + (((hi - lo)) * fraction)))
                inside <- jpure ((inverse /= ((value >= (jget (this).thresholdField)))))
                when ((inside /= (jget wasInside)) || ((inside && (i == cells)))) $ do
                    edge <- newIORef =<< jpure (0 :: Int)
                    if (inside && (jget wasInside)) then do
                        jset edge (across)
                    else if (i == 0) then do
                        jset edge (0)
                    else do
                        jset edge ((jmin (across) (jint (Prelude.fromIntegral (jroundd (((((Prelude.fromIntegral (jint (i - 1)))) + ((((jget (this).thresholdField) - (jget previous))) / ((value - (jget previous)))))) * step))))))
                    when (inside && (Prelude.not (jget wasInside))) $ do
                        jset start ((jget edge))
                    jset wasInside (inside)
                    when ((Prelude.not inside) || (i == cells)) $ do
                        when ((jint ((jget size) + 4)) > (jlength (jget result))) $ do
                            assignedValue <- (Arrays.copyOf (jget result) (jint ((jlength (jget result)) * 2)))
                            jset result (assignedValue)
                        end <- jpure ((if inside then across else (jget edge)))
                        thickness <- jpure ((jmin (2) (jint (along - offset))))
                        when (end == (jget start)) $ do
                            jset previous (value)
                            throwIO JavaContinue
                        when (((((jget size) >= 4) && ((jindex ((jget result)) ((jint ((jint ((jget size) - 4)) + axis)))) == (jget start))) && ((jindex ((jget result)) ((jint ((jint ((jget size) - 2)) + axis)))) == (jint (end - (jget start))))) && ((jint ((jindex ((jget result)) ((jint ((jint ((jget size) - 3)) - axis)))) + (jindex ((jget result)) ((jint ((jint ((jget size) - 1)) - axis)))))) == offset)) $ do
                            jsetIndex ((jget result)) ((jint ((jint ((jget size) - 1)) - axis))) ((jint ((jindex ((jget result)) ((jint ((jint ((jget size) - 1)) - axis)))) + thickness)))
                            jset previous (value)
                            throwIO JavaContinue
                        hoisted_N89165 <- jpure ((jget result))
                        hoisted_N89150 <- jpure ((jpostIncrement size (jint . (+ 1))))
                        jsetIndex hoisted_N89165 (hoisted_N89150) ((if vertical then offset else (jget start)))
                        hoisted_N89237 <- jpure ((jget result))
                        hoisted_N89222 <- jpure ((jpostIncrement size (jint . (+ 1))))
                        jsetIndex hoisted_N89237 (hoisted_N89222) ((if vertical then (jget start) else offset))
                        hoisted_N89309 <- jpure ((jget result))
                        hoisted_N89294 <- jpure ((jpostIncrement size (jint . (+ 1))))
                        jsetIndex hoisted_N89309 (hoisted_N89294) ((if vertical then thickness else (jint (end - (jget start)))))
                        hoisted_N89396 <- jpure ((jget result))
                        hoisted_N89381 <- jpure ((jpostIncrement size (jint . (+ 1))))
                        jsetIndex hoisted_N89396 (hoisted_N89381) ((if vertical then (jint (end - (jget start))) else thickness))
                jset previous (value)
        (Arrays.copyOf (jget result) (jget size))


draw :: (JavaObjectClass this_) => this_ -> IO (())
draw object_ = jmethod object_ "draw" (\() -> (draw_impl (javaCast object_ :: GDMarchingField))) ()

draw_super :: (JavaObjectClass this_) => this_ -> IO (())
draw_super object_ = (draw_impl (javaCast object_ :: GDMarchingField))

draw_impl :: GDMarchingField -> IO (())
draw_impl this = do
        readIORef (this).dirty >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            assignedValue <- (GDMarchingField.spans this False)
            jset (this).runs (assignedValue)
            when ((jlength (jget (this).pixels)) > 0) $ do
                Control.Monad.void (Arrays.fill (jget (this).pixels) 0)
                jset (this).firstRow ((jget (this).heightField))
                jset (this).lastRow (0)
                forM_ [0, 0 + (4) .. (jlength (jget (this).runs)) - 1] $ \i -> javaIteration (pure ()) $ do
                    top <- jpure ((jindex ((jget (this).runs)) ((jint (i + 1)))))
                    bottom <- jpure ((jint (top + (jindex ((jget (this).runs)) ((jint (i + 3)))))))
                    jset (this).firstRow ((jmin (jget (this).firstRow) (top)))
                    jset (this).lastRow ((jmax (jget (this).lastRow) (bottom)))
                    forM_ [top .. bottom - 1] $ \y -> javaIteration (pure ()) $ do
                        start <- jpure ((jint ((jint ((jget (this).widthField) * y)) + (jindex ((jget (this).runs)) (i)))))
                        Control.Monad.void (Arrays.fill (jget (this).pixels) start (jint (start + (jindex ((jget (this).runs)) ((jint (i + 2)))))) (jget (this).fill))
            jset (this).dirty (False)
        pure ()


updateHitboxes :: (JavaObjectClass this_) => this_ -> IO (())
updateHitboxes object_ = jmethod object_ "updateHitboxes" (\() -> (updateHitboxes_impl (javaCast object_ :: GDMarchingField))) ()

updateHitboxes_super :: (JavaObjectClass this_) => this_ -> IO (())
updateHitboxes_super object_ = (updateHitboxes_impl (javaCast object_ :: GDMarchingField))

updateHitboxes_impl :: GDMarchingField -> IO (())
updateHitboxes_impl this = do
        readIORef (this).hitboxesDirty >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            assignedValue <- (GDMarchingField.spans this True)
            jset (this).bounds (assignedValue)
            jset (this).hitboxesDirty (False)
        pure ()


hitboxes :: (JavaObjectClass this_) => this_ -> IO (JavaArray (Int))
hitboxes object_ = jmethod object_ "hitboxes" (\() -> (hitboxes_impl (javaCast object_ :: GDMarchingField))) ()

hitboxes_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (Int))
hitboxes_super object_ = (hitboxes_impl (javaCast object_ :: GDMarchingField))

hitboxes_impl :: GDMarchingField -> IO (JavaArray (Int))
hitboxes_impl this = do
        jpure ((jget (this).bounds))


paintFill :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintFill object_ a1 = jmethod object_ "paintFill" (\() -> (paintFill_impl (javaCast object_ :: GDMarchingField))) () a1

paintFill_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintFill_super object_ a1 = (paintFill_impl (javaCast object_ :: GDMarchingField)) a1

paintFill_impl :: GDMarchingField -> Graphics.Graphics -> IO (())
paintFill_impl this graphics = do
        readIORef (this).lastRow >>= \javaGuardValue_ -> when (javaGuardValue_ > (jget (this).firstRow)) $ do
            Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) (jint ((jget (this).firstRow) * (jget (this).widthField))) (jget (this).widthField) 0 (jget (this).firstRow) (jget (this).widthField) (jint ((jget (this).lastRow) - (jget (this).firstRow))) True)
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDWorldImage.GDWorldImage -> Int -> Int -> IO (())
paint object_ a1 a2 a3 a4 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDMarchingField))) () a1 a2 a3 a4

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDWorldImage.GDWorldImage -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 a4 = (paint_impl (javaCast object_ :: GDMarchingField)) a1 a2 a3 a4

paint_impl :: GDMarchingField -> Graphics.Graphics -> GDWorldImage.GDWorldImage -> Int -> Int -> IO (())
paint_impl this graphics image !x !y = do
        spans <- jpure ((jget (this).runs))
        forM_ [0, 0 + (4) .. (jlength spans) - 1] $ \i -> javaIteration (pure ()) $ do
            Control.Monad.void (GDWorldImage.region image graphics x y (jindex spans (i)) (jindex spans ((jint (i + 1)))) (jindex spans ((jint (i + 2)))) (jindex spans ((jint (i + 3)))))
        pure ()


