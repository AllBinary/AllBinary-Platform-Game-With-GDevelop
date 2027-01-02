{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDShadowClones where

import Prelude hiding (head)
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
import qualified Pose -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDExtensionObjectList -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data GDShadowClones = GDShadowClones
    { header_ :: JavaHeader
    , owner :: IORef (GDGameLayer.GDGameLayer)
    , clones :: IORef (ArrayList.ArrayList)
    , history :: IORef (ArrayList.ArrayList)
    , head :: IORef (Int)
    }

instance JavaNull GDShadowClones where
    javaNull = javaNullRecord "GDShadowClones"

instance JavaEquals GDShadowClones where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDShadowClones where
    (==) = jrecordEquals

instance JavaObjectClass GDShadowClones where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDShadowClones"

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "owner" GDShadowClones a where
    jfieldOf object = object.owner

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "clones" GDShadowClones a where
    jfieldOf object = object.clones

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "history" GDShadowClones a where
    jfieldOf object = object.history

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "head" GDShadowClones a where
    jfieldOf object = object.head

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDShadowClones
newRecord_ = do
    header_ <- newJavaHeader
    owner <- newIORef javaNull
    clones <- newIORef javaNull
    history <- newIORef javaNull
    head <- newIORef 0
    let this = GDShadowClones header_ owner clones history head
    jregisterLevel header_ this
    jregisterMethod header_ "trim" (\() -> trim_impl this)
    jregisterMethod header_ "expired" (\() -> expired_impl this)
    jregisterMethod header_ "animate" (\() -> animate_impl this)
    pure this

initFields_ :: GDShadowClones -> IO ()
initFields_ this = do
    jset this.clones =<< (ArrayList.new_)
    jset this.history =<< (ArrayList.new_)
    pure ()

new_1 :: GDGameLayer.GDGameLayer -> IO GDShadowClones
new_1 owner = do
    this <- newRecord_
    init_1 this owner
    pure this

init_1 :: GDShadowClones -> GDGameLayer.GDGameLayer -> IO ()
init_1 this owner = do
        initFields_ this
        jset (this).owner (owner)
        pure ()


-- throws Exception
trim :: (JavaObjectClass this_) => this_ -> Int -> IO (())
trim object_ a1 = jmethod object_ "trim" (\() -> (trim_impl (javaCast object_ :: GDShadowClones))) () a1

trim_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
trim_super object_ a1 = (trim_impl (javaCast object_ :: GDShadowClones)) a1

trim_impl :: GDShadowClones -> Int -> IO (())
trim_impl this !count = do
        fix $ \loop -> pure () >>= \() -> (ArrayList.size ((jget (this).clones))) >>= \javaGuardValue_ -> when (javaGuardValue_ > count) $ javaIteration (loop) $ do
            hoisted_N66635 <- (ArrayList.size ((jget (this).clones)))
            hoisted_N66603 <- (ArrayList.remove ((jget (this).clones)) (jint (hoisted_N66635 - 1)))
            clone <- jpure ((javaCast hoisted_N66603 :: GDGameLayer.GDGameLayer))
            Control.Monad.void (BasicArrayList.remove ((jget ((jget (this).owner)).linkedGDGameLayerList)) clone)
            Control.Monad.void (BasicArrayList.remove ((jget (clone).linkedGDGameLayerList)) (jget (this).owner))
            (GDGameLayer.isDestroyed clone) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (GDGameLayer.setDestroyed clone True)
        pure ()


-- throws Exception
expired :: (JavaObjectClass this_) => this_ -> IO (Bool)
expired object_ = jmethod object_ "expired" (\() -> (expired_impl (javaCast object_ :: GDShadowClones))) ()

expired_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
expired_super object_ = (expired_impl (javaCast object_ :: GDShadowClones))

expired_impl :: GDShadowClones -> IO (Bool)
expired_impl this = do
    javaCatchReturn $ do
        (GDGameLayer.isDestroyed ((jget (this).owner))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        Control.Monad.void (GDShadowClones.trim this 0)
        jpure (True)


scale :: Float -> Double -> Double -> Bool -> Bool -> IO (Float)
scale !value !end !ratio !copyScale !copyFlip = do
        magnitude <- jpure ((if (end /= ((1 :: Double))) then ((((jf2d (Prelude.abs value))) * ((((1 :: Double)) - ratio))) + (end * ratio)) else (jf2d (if copyScale then (Prelude.abs value) else (1 :: Float)))))
        jpure ((jd2f ((if (copyFlip && (value < ((0 :: Float)))) then (Prelude.negate magnitude) else magnitude))))


-- throws Exception
animate :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDExtensionObjectList.GDExtensionObjectList -> Int -> Int -> Double -> Double -> Double -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> IO (())
animate object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 = jmethod object_ "animate" (\() -> (animate_impl (javaCast object_ :: GDShadowClones))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14

animate_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDExtensionObjectList.GDExtensionObjectList -> Int -> Int -> Double -> Double -> Double -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> IO (())
animate_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 = (animate_impl (javaCast object_ :: GDShadowClones)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14

animate_impl :: GDShadowClones -> GDInstructionState.GDInstructionState -> GDExtensionObjectList.GDExtensionObjectList -> Int -> Int -> Double -> Double -> Double -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> Bool -> IO (())
animate_impl this state factory !count !gap !start !end !targetScale !scaleX !scaleY !angle !animation !frame !horizontal !vertical = do
        when (((count < 0) || (gap < 0)) || (((Prelude.fromIntegral count) * ((Prelude.fromIntegral (jmax (gap) (1))))) >= ((Prelude.fromIntegral (2147483647 :: Int))))) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Invalid shadow history size"))
        source <- jpure ((jget ((jget (this).owner)).gdObject))
        size <- jpure ((jint ((jint (count * gap)) + 1)))
        (ArrayList.size ((jget (this).history))) >>= \javaGuardValue_ -> when (javaGuardValue_ /= size) $ do
            Control.Monad.void (ArrayList.clear ((jget (this).history)))
            jset (this).head (0)
            forM_ [0 .. size - 1] $ \i -> javaIteration (pure ()) $ do
                initial <- (Pose.new_)
                Control.Monad.void (Pose.read initial (jget (this).owner))
                Control.Monad.void (ArrayList.add ((jget (this).history)) initial)
        hoisted_N68169 <- (ArrayList.get ((jget (this).history)) (jget (this).head))
        Control.Monad.void (Pose.read (((javaCast hoisted_N68169 :: Pose.Pose))) (jget (this).owner))
        Control.Monad.void (GDShadowClones.trim this count)
        lastOpacity <- jpure ((jmax (end) (((start - end)) / ((Prelude.fromIntegral ((jint (count + 1))))))))
        lastScale <- jpure ((jmax (targetScale) (1.0 / ((Prelude.fromIntegral ((jint (count + 1))))))))
        forM_ [0 .. count - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N68528 <- (ArrayList.get ((jget (this).history)) (jirem ((jint ((jint ((jget (this).head) + size)) - (jint (((jint (i + 1))) * gap))))) size))
            pose <- jpure ((javaCast hoisted_N68528 :: Pose.Pose))
            when (((jio (ArrayList.size ((jget (this).clones)))) == i) || (jio (GDGameLayer.isDestroyed (((javaCast (jio (ArrayList.get ((jget (this).clones)) i)) :: GDGameLayer.GDGameLayer)))))) $ do
                next <- (GDExtensionObjectList.create factory state (jget (pose).x) (jget (pose).y) (jget (source).gdLayerName))
                (ArrayList.size ((jget (this).clones))) >>= \javaGuardValue_ -> if (javaGuardValue_ == i) then do
                    Control.Monad.void (ArrayList.add ((jget (this).clones)) next)
                else do
                    hoisted_N68994 <- jpure ((jget (this).owner))
                    hoisted_N69015 <- (ArrayList.set ((jget (this).clones)) i next)
                    Control.Monad.void (BasicArrayList.remove ((jget (hoisted_N68994).linkedGDGameLayerList)) (javaCast hoisted_N69015 :: GDGameLayer.GDGameLayer))
                Control.Monad.void (BasicArrayList.add ((jget ((jget (this).owner)).linkedGDGameLayerList)) next)
                Control.Monad.void (BasicArrayList.add ((jget (next).linkedGDGameLayerList)) (jget (this).owner))
                jset ((jget (next).gdObject)).zOrder ((jint ((jget (source).zOrder) - 1)))
                hoisted_N69341 <- jpure ((jget ((jget (next).gdObject)).zOrder))
                hoisted_N69372 <- (GDGameLayer.getZP next)
                Control.Monad.void (GDGameLayer.moveDXYZ next 0 0 (jint (hoisted_N69341 - hoisted_N69372)))
                Control.Monad.void (GDInstructionState.updateDepth state next)
            hoisted_N69453 <- (ArrayList.get ((jget (this).clones)) i)
            clone <- jpure ((javaCast hoisted_N69453 :: GDGameLayer.GDGameLayer))
            anyType <- jpure ((jget (clone).gdObject))
            ratio <- jpure ((((((Prelude.fromIntegral i)) + 1.0)) / ((Prelude.fromIntegral count))))
            Control.Monad.void (GDGameLayer.setPosition clone (jget (pose).x) (jget (pose).y) (jget (anyType).zOrder))
            jset (anyType).opacity ((jd2f ((((jf2d (jget (source).opacity))) * (((start * ((((1 :: Double)) - ratio))) + (lastOpacity * ratio)))))))
            assignedValue <- (GDShadowClones.scale (jget (pose).scaleX) (lastScale) (ratio) scaleX horizontal)
            jset (anyType).scaleX (assignedValue)
            assignedValue <- (GDShadowClones.scale (jget (pose).scaleY) (lastScale) (ratio) scaleY vertical)
            jset (anyType).scaleY (assignedValue)
            when angle $ do
                Control.Monad.void (GDObject.setAngle_j2 anyType (jget (pose).angle) clone)
            when (animation && (jio (GDObject.setAnimationByIndex anyType (jget (pose).animation)))) $ do
                Control.Monad.void (GDGameLayer.resetAnimation clone)
            when frame $ do
                Control.Monad.void (GDGameLayer.pauseAnimation clone)
                Control.Monad.void (GDGameLayer.changeFrame clone (jget (pose).frame))
            Control.Monad.void (GDGameLayer.updateGDObject clone (0 :: Int64))
        jset (this).head ((jirem ((jint ((jget (this).head) + 1))) size))
        pure ()

-- Java nested class Pose: move it to its own module Pose

