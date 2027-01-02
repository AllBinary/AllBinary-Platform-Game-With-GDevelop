{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDRtsSelection where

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
import qualified GDInstructionState -- same package or java.lang
import qualified GDViewControl -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashSet -- java.util.HashSet
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data GDRtsSelection = GDRtsSelection
    { header_ :: JavaHeader
    , selected :: IORef (HashSet.HashSet)
    , preview :: IORef (HashSet.HashSet)
    , startX :: IORef (Int)
    , startY :: IORef (Int)
    , dragging :: IORef (Bool)
    , additive :: IORef (Bool)
    , subtractive :: IORef (Bool)
    }

instance JavaNull GDRtsSelection where
    javaNull = javaNullRecord "GDRtsSelection"

instance JavaEquals GDRtsSelection where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDRtsSelection where
    (==) = jrecordEquals

instance JavaObjectClass GDRtsSelection where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDRtsSelection"

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "selected" GDRtsSelection a where
    jfieldOf object = object.selected

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "preview" GDRtsSelection a where
    jfieldOf object = object.preview

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "startX" GDRtsSelection a where
    jfieldOf object = object.startX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "startY" GDRtsSelection a where
    jfieldOf object = object.startY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "dragging" GDRtsSelection a where
    jfieldOf object = object.dragging

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "additive" GDRtsSelection a where
    jfieldOf object = object.additive

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "subtractive" GDRtsSelection a where
    jfieldOf object = object.subtractive

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDRtsSelection
newRecord_ = do
    header_ <- newJavaHeader
    selected <- newIORef javaNull
    preview <- newIORef javaNull
    startX <- newIORef 0
    startY <- newIORef 0
    dragging <- newIORef False
    additive <- newIORef False
    subtractive <- newIORef False
    let this = GDRtsSelection header_ selected preview startX startY dragging additive subtractive
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "contains" (\() -> contains_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: GDRtsSelection -> IO ()
initFields_ this = do
    jset this.selected =<< (HashSet.new_)
    jset this.preview =<< (HashSet.new_)
    pure ()

new_ :: IO GDRtsSelection
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDRtsSelection -> IO ()
init_ this = do
    initFields_ this


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDRtsSelection))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDRtsSelection))

reset_impl :: GDRtsSelection -> IO (())
reset_impl this = do
        Control.Monad.void (HashSet.clear ((jget (this).selected)))
        Control.Monad.void (HashSet.clear ((jget (this).preview)))
        jset (this).dragging (False)
        pure ()


contains :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Bool)
contains object_ a1 a2 = jmethod object_ "contains" (\() -> (contains_impl (javaCast object_ :: GDRtsSelection))) () a1 a2

contains_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (Bool)
contains_super object_ a1 a2 = (contains_impl (javaCast object_ :: GDRtsSelection)) a1 a2

contains_impl :: GDRtsSelection -> GDGameLayer.GDGameLayer -> Bool -> IO (Bool)
contains_impl this unit !pending = do
        (HashSet.contains (((if pending then (jget (this).preview) else (jget (this).selected)))) unit)


-- throws Exception
update :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> ArrayList.ArrayList -> GDGameLayer.GDGameLayer -> Int -> Int -> String -> String -> String -> Int -> IO (())
update object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: GDRtsSelection))) () a1 a2 a3 a4 a5 a6 a7 a8 a9

update_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> ArrayList.ArrayList -> GDGameLayer.GDGameLayer -> Int -> Int -> String -> String -> String -> Int -> IO (())
update_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = (update_impl (javaCast object_ :: GDRtsSelection)) a1 a2 a3 a4 a5 a6 a7 a8 a9

update_impl :: GDRtsSelection -> GDInstructionState.GDInstructionState -> ArrayList.ArrayList -> GDGameLayer.GDGameLayer -> Int -> Int -> String -> String -> String -> Int -> IO (())
update_impl this state units painter !x !y !button !add !subtract !color = do
    javaCatchReturn $ do
        Control.Monad.void (GDViewControl.beginFrame ((jio (GDGameLayer.control painter))))
        pressed <- (GDInstructionState.pointerDown_j1 state button)
        when (pressed && (Prelude.not (jget (this).dragging))) $ do
            jset (this).dragging (True)
            jset (this).startX (x)
            jset (this).startY (y)
            assignedValue <- (GDInstructionState.held state add)
            jset (this).additive (assignedValue)
            assignedValue <- (GDInstructionState.held state subtract)
            jset (this).subtractive (assignedValue)
            when ((Prelude.not (jget (this).additive)) && (Prelude.not (jget (this).subtractive))) $ do
                Control.Monad.void (HashSet.clear ((jget (this).selected)))
        readIORef (this).dragging >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        left <- jpure ((jmin (jget (this).startX) (x)))
        right <- jpure ((jmax (jget (this).startX) (x)))
        top <- jpure ((jmin (jget (this).startY) (y)))
        bottom <- jpure ((jmax (jget (this).startY) (y)))
        box <- jpure (((left /= right) && (top /= bottom)))
        when (pressed && box) $ do
            Control.Monad.void (GDViewControl.rectangle ((jio (GDGameLayer.control painter))) left top right bottom color)
        Control.Monad.void (HashSet.clear ((jget (this).preview)))
        jpure (units) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \unit -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget unit))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (HashSet.remove ((jget (this).selected)) (jget unit))
                throwIO JavaContinue
            anyType <- jpure ((jget ((jget unit)).gdObject))
            hoisted_N67359 <- (GDObject.centerX anyType)
            hoisted_N67378 <- (GDGameLayer.spriteOriginX ((jget unit)))
            centerX <- jpure ((jint (hoisted_N67359 - hoisted_N67378)))
            hoisted_N67433 <- (GDObject.centerY anyType)
            hoisted_N67452 <- (GDGameLayer.spriteOriginY ((jget unit)))
            centerY <- jpure ((jint (hoisted_N67433 - hoisted_N67452)))
            contains <- jpure ((if box then ((((centerX >= left) && (centerX <= right)) && (centerY >= top)) && (centerY <= bottom)) else (jio (GDGameLayer.pathContains ((jget unit)) x y))))
            when contains $ do
                Control.Monad.void (HashSet.add ((jget (this).preview)) (jget unit))
        when (Prelude.not pressed) $ do
            readIORef (this).subtractive >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (HashSet.removeAll ((jget (this).selected)) (jget (this).preview))
            else do
                Control.Monad.void (HashSet.addAll ((jget (this).selected)) (jget (this).preview))
            Control.Monad.void (HashSet.clear ((jget (this).preview)))
            jset (this).dragging (False)
    pure ()


