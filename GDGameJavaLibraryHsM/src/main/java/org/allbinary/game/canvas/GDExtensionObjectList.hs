{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDExtensionObjectList where

import Prelude hiding (sequence)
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
import qualified GDInstructionState -- same package or java.lang
import qualified AllBinaryGameLayerManager -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDExtensionObjectList = GDExtensionObjectList
    { header_ :: JavaHeader
    , layout :: IORef (Int)
    , name :: IORef (String)
    , objects :: IORef (GDObjectFactory.GDObjectFactory)
    , layers :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , scale :: IORef (Float)
    , instances :: IORef (BasicArrayList.BasicArrayList)
    , sequence :: IORef (Int)
    }

instance JavaNull GDExtensionObjectList where
    javaNull = javaNullRecord "GDExtensionObjectList"

instance JavaEquals GDExtensionObjectList where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDExtensionObjectList where
    (==) = jrecordEquals

instance JavaObjectClass GDExtensionObjectList where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDExtensionObjectList"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "layout" GDExtensionObjectList a where
    jfieldOf object = object.layout

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDExtensionObjectList a where
    jfieldOf object = object.name

instance (a ~ (GDObjectFactory.GDObjectFactory)) => JavaFieldOf.JFieldOf "objects" GDExtensionObjectList a where
    jfieldOf object = object.objects

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) => JavaFieldOf.JFieldOf "layers" GDExtensionObjectList a where
    jfieldOf object = object.layers

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDExtensionObjectList a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDExtensionObjectList a where
    jfieldOf object = object.height

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "scale" GDExtensionObjectList a where
    jfieldOf object = object.scale

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "instances" GDExtensionObjectList a where
    jfieldOf object = object.instances

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sequence" GDExtensionObjectList a where
    jfieldOf object = object.sequence

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDExtensionObjectList
newRecord_ = do
    header_ <- newJavaHeader
    layout <- newIORef 0
    name <- newIORef ""
    objects <- newIORef javaNull
    layers <- newIORef javaNull
    width <- newIORef 0
    height <- newIORef 0
    scale <- newIORef 0.0
    instances <- newIORef javaNull
    sequence <- newIORef 0
    let this = GDExtensionObjectList header_ layout name objects layers width height scale instances sequence
    jregisterLevel header_ this
    jregisterMethod header_ "createGrid" (\() -> createGrid_impl this)
    jregisterMethod header_ "fill" (\() -> fill_impl this)
    jregisterMethod header_ "create" (\() -> create_impl this)
    jregisterMethod header_ "createSized" (\() -> createSized_impl this)
    pure this

initFields_ :: GDExtensionObjectList -> IO ()
initFields_ this = do
    pure ()

new_8 :: Int -> String -> GDObjectFactory.GDObjectFactory -> GDGameLayerFactory.GDGameLayerFactory -> BasicArrayList.BasicArrayList -> Int -> Int -> Float -> IO GDExtensionObjectList
new_8 layout name objects layers instances width height scale = do
    this <- newRecord_
    init_8 this layout name objects layers instances width height scale
    pure this

init_8 :: GDExtensionObjectList -> Int -> String -> GDObjectFactory.GDObjectFactory -> GDGameLayerFactory.GDGameLayerFactory -> BasicArrayList.BasicArrayList -> Int -> Int -> Float -> IO ()
init_8 this layout name objects layers instances width height scale = do
        initFields_ this
        jset (this).layout (layout)
        jset (this).name (jforceString (name))
        jset (this).objects (objects)
        jset (this).layers (layers)
        jset (this).instances (instances)
        jset (this).width (width)
        jset (this).height (height)
        jset (this).scale (scale)
        assignedValue <- (BasicArrayList.size instances)
        jset (this).sequence (assignedValue)
        pure ()


-- throws Exception
createGrid :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Int -> Int -> Double -> Double -> Double -> Double -> String -> String -> Int -> IO (())
createGrid object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 = jmethod object_ "createGrid" (\() -> (createGrid_impl (javaCast object_ :: GDExtensionObjectList))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10

createGrid_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Int -> Int -> Double -> Double -> Double -> Double -> String -> String -> Int -> IO (())
createGrid_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 = (createGrid_impl (javaCast object_ :: GDExtensionObjectList)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10

createGrid_impl :: GDExtensionObjectList -> GDInstructionState.GDInstructionState -> Int -> Int -> Double -> Double -> Double -> Double -> String -> String -> Int -> IO (())
createGrid_impl this state !rows !columns !x !y !rowSpacing !columnSpacing !batch !layer !depth = do
        stepX <- jpure ((((Prelude.fromIntegral (jget (this).width))) + columnSpacing))
        stepY <- jpure ((((Prelude.fromIntegral (jget (this).height))) + rowSpacing))
        creation <- newIORef =<< jpure (0 :: Int)
        forM_ [0 .. rows - 1] $ \row -> javaIteration (pure ()) $ do
            forM_ [0 .. columns - 1] $ \column -> javaIteration (pure ()) $ do
                item <- (GDExtensionObjectList.create this state (jd2i ((x + (((Prelude.fromIntegral column)) * stepX)))) (jd2i ((y + (((Prelude.fromIntegral row)) * stepY)))) layer)
                hoisted_N67020 <- jpure ((jget (item).gdObject))
                Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) (hoisted_N67020) "RowID" ((jint (row + 1))))
                hoisted_N67114 <- jpure ((jget (item).gdObject))
                Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) (hoisted_N67114) "ColumnID" ((jint (column + 1))))
                hoisted_N67195 <- jpure (state)
                hoisted_N67208 <- jpure ((jget (item).gdObject))
                hoisted_N67246 <- jpure ((jpreIncrement creation (jint . (+ 1))))
                Control.Monad.void (GDInstructionVariables.set ((jget (hoisted_N67195).variables)) (hoisted_N67208) "CreationID" ((hoisted_N67246)))
                Control.Monad.void (GDInstructionVariables.set ((jget (state).variables)) (jget (item).gdObject) "BatchID" batch)
                when (depth /= 0) $ do
                    jset ((jget (item).gdObject)).zOrder ((jint ((jget ((jget (item).gdObject)).placementDepthBase) + depth)))
                    hoisted_N67489 <- jpure ((jget ((jget (item).gdObject)).zOrder))
                    hoisted_N67520 <- (GDGameLayer.getZP item)
                    Control.Monad.void (GDGameLayer.moveDXYZ item 0 0 (jint (hoisted_N67489 - hoisted_N67520)))
                    Control.Monad.void (GDInstructionState.updateDepth state item)
        pure ()


-- throws Exception
fill :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDObject.GDObject -> Double -> Double -> String -> Int -> IO (())
fill object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "fill" (\() -> (fill_impl (javaCast object_ :: GDExtensionObjectList))) () a1 a2 a3 a4 a5 a6

fill_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDObject.GDObject -> Double -> Double -> String -> Int -> IO (())
fill_super object_ a1 a2 a3 a4 a5 a6 = (fill_impl (javaCast object_ :: GDExtensionObjectList)) a1 a2 a3 a4 a5 a6

fill_impl :: GDExtensionObjectList -> GDInstructionState.GDInstructionState -> GDObject.GDObject -> Double -> Double -> String -> Int -> IO (())
fill_impl this state target !rowSpacing !columnSpacing !layer !depth = do
    javaCatchReturn $ do
        stepX <- jpure ((((Prelude.fromIntegral (jget (this).width))) + columnSpacing))
        stepY <- jpure ((((Prelude.fromIntegral (jget (this).height))) + rowSpacing))
        when ((stepX <= ((0 :: Double))) || (stepY <= ((0 :: Double)))) $ do
            javaReturn (())
        columns <- jpure ((jd2i (Prelude.fromIntegral (Prelude.floor (((Prelude.fromIntegral (jget (target).width))) / stepX) :: Integer) :: Double)))
        rows <- jpure ((jd2i (Prelude.fromIntegral (Prelude.floor (((Prelude.fromIntegral (jget (target).height))) / stepY) :: Integer) :: Double)))
        forM_ [0 .. rows - 1] $ \row -> javaIteration (pure ()) $ do
            forM_ [0 .. columns - 1] $ \column -> javaIteration (pure ()) $ do
                hoisted_N68448 <- (GDObject.x target)
                hoisted_N68518 <- (GDObject.y target)
                item <- (GDExtensionObjectList.create this state (jint (hoisted_N68448 + (jd2i ((((Prelude.fromIntegral column)) * stepX))))) (jint (hoisted_N68518 + (jd2i ((((Prelude.fromIntegral row)) * stepY))))) layer)
                jset ((jget (item).gdObject)).zOrder ((jint ((jget ((jget (item).gdObject)).placementDepthBase) + depth)))
                hoisted_N68735 <- jpure ((jget ((jget (item).gdObject)).zOrder))
                hoisted_N68766 <- (GDGameLayer.getZP item)
                Control.Monad.void (GDGameLayer.moveDXYZ item 0 0 (jint (hoisted_N68735 - hoisted_N68766)))
                Control.Monad.void (GDInstructionState.updateDepth state item)
    pure ()


-- throws Exception
create :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Int -> Int -> String -> IO (GDGameLayer.GDGameLayer)
create object_ a1 a2 a3 a4 = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: GDExtensionObjectList))) () a1 a2 a3 a4

create_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Int -> Int -> String -> IO (GDGameLayer.GDGameLayer)
create_super object_ a1 a2 a3 a4 = (create_impl (javaCast object_ :: GDExtensionObjectList)) a1 a2 a3 a4

create_impl :: GDExtensionObjectList -> GDInstructionState.GDInstructionState -> Int -> Int -> String -> IO (GDGameLayer.GDGameLayer)
create_impl this state !x !y !layer = do
        (GDExtensionObjectList.createSized this state x y layer (jget (this).width) (jget (this).height) (GDObject.nO_SHARED_FRAME))


-- throws Exception
createSized :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Int -> Int -> String -> Int -> Int -> JavaArray (GDWorldImage.GDWorldImage) -> IO (GDGameLayer.GDGameLayer)
createSized object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "createSized" (\() -> (createSized_impl (javaCast object_ :: GDExtensionObjectList))) () a1 a2 a3 a4 a5 a6 a7

createSized_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Int -> Int -> String -> Int -> Int -> JavaArray (GDWorldImage.GDWorldImage) -> IO (GDGameLayer.GDGameLayer)
createSized_super object_ a1 a2 a3 a4 a5 a6 a7 = (createSized_impl (javaCast object_ :: GDExtensionObjectList)) a1 a2 a3 a4 a5 a6 a7

createSized_impl :: GDExtensionObjectList -> GDInstructionState.GDInstructionState -> Int -> Int -> String -> Int -> Int -> JavaArray (GDWorldImage.GDWorldImage) -> IO (GDGameLayer.GDGameLayer)
createSized_impl this state !x !y !layer !width !height frame = do
        anyType <- (fmap (\value_ -> javaCast value_ :: GDObject.GDObject) (GDObjectFactory.get ((jget (this).objects)) width height (jget (this).name)))
        jset (anyType).sharedFrame (frame)
        hoisted_N69557 <- (GDInstructionState.creationDepth state layer)
        Control.Monad.void (GDObject.set anyType "" x y (hoisted_N69557))
        jset (anyType).gdLayerName (jforceString (layer))
        assignedValue <- (GDInstructionState.layerDepthOffset state layer)
        jset (anyType).placementDepthBase (assignedValue)
        hoisted_N69741 <- jpure ((jget (this).layout))
        hoisted_N69768 <- jpure ((jget (this).name))
        hoisted_N69791 <- jpure ((jpostIncrement (this).sequence (jint . (+ 1))))
        instance_ <- (GDGameLayerFactory.create ((jget (this).layers)) hoisted_N69741 (jconcatStrings [(hoisted_N69768), ("_extension_"), (javaToString hoisted_N69791)]) anyType (jget (this).scale) (jget (this).scale) (GDConditionWithGroupActions.nULL_GD_CONDITION_WITH_GROUP_ACTIONS))
        Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager instance_ (jget (state).layerManager))
        Control.Monad.void (GDGameLayer.updateGDObject instance_ (0 :: Int64))
        Control.Monad.void (BasicArrayList.add ((jget (this).instances)) instance_)
        Control.Monad.void (AllBinaryGameLayerManager.insert ((jget (state).layerManager)) (javaCast instance_))
        jpure (instance_)


