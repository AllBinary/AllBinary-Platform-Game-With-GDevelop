{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Transition where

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
import qualified GDPositionTweens -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashSet -- java.util.HashSet
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data Transition = Transition
    { header_ :: JavaHeader
    , layer :: IORef (GDGameLayer.GDGameLayer)
    , owner :: IORef (GDObject.GDObject)
    , name :: IORef (String)
    , horizontal :: IORef (Bool)
    , distance :: IORef (Double)
    , angular :: IORef (Bool)
    , resizing :: IORef (Bool)
    , scaling :: IORef (Bool)
    , initialScaleX :: IORef (Float)
    , initialScaleY :: IORef (Float)
    , initialSize :: IORef (Int)
    , alpha :: IORef (Bool)
    , initialOpacity :: IORef (Float)
    , initialAngle :: IORef (Int)
    , easing :: IORef (String)
    , start :: IORef (Int64)
    , duration :: IORef (Int64)
    , destroy :: IORef (Bool)
    , advanced :: IORef (Int)
    , otherDistance :: IORef (Double)
    , otherAdvanced :: IORef (Int)
    }

instance JavaNull Transition where
    javaNull = javaNullRecord "Transition"

instance JavaEquals Transition where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Transition where
    (==) = jrecordEquals

instance JavaObjectClass Transition where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Transition"

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "layer" Transition a where
    jfieldOf object = object.layer

instance (a ~ (GDObject.GDObject)) => JavaFieldOf.JFieldOf "owner" Transition a where
    jfieldOf object = object.owner

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" Transition a where
    jfieldOf object = object.name

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "horizontal" Transition a where
    jfieldOf object = object.horizontal

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "distance" Transition a where
    jfieldOf object = object.distance

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "angular" Transition a where
    jfieldOf object = object.angular

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "resizing" Transition a where
    jfieldOf object = object.resizing

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "scaling" Transition a where
    jfieldOf object = object.scaling

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "initialScaleX" Transition a where
    jfieldOf object = object.initialScaleX

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "initialScaleY" Transition a where
    jfieldOf object = object.initialScaleY

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "initialSize" Transition a where
    jfieldOf object = object.initialSize

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "alpha" Transition a where
    jfieldOf object = object.alpha

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "initialOpacity" Transition a where
    jfieldOf object = object.initialOpacity

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "initialAngle" Transition a where
    jfieldOf object = object.initialAngle

instance (a ~ (String)) => JavaFieldOf.JFieldOf "easing" Transition a where
    jfieldOf object = object.easing

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "start" Transition a where
    jfieldOf object = object.start

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "duration" Transition a where
    jfieldOf object = object.duration

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "destroy" Transition a where
    jfieldOf object = object.destroy

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "advanced" Transition a where
    jfieldOf object = object.advanced

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "otherDistance" Transition a where
    jfieldOf object = object.otherDistance

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "otherAdvanced" Transition a where
    jfieldOf object = object.otherAdvanced

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Transition
newRecord_ = do
    header_ <- newJavaHeader
    layer <- newIORef javaNull
    owner <- newIORef javaNull
    name <- newIORef ""
    horizontal <- newIORef False
    distance <- newIORef 0.0
    angular <- newIORef False
    resizing <- newIORef False
    scaling <- newIORef False
    initialScaleX <- newIORef 0.0
    initialScaleY <- newIORef 0.0
    initialSize <- newIORef 0
    alpha <- newIORef False
    initialOpacity <- newIORef 0.0
    initialAngle <- newIORef 0
    easing <- newIORef ""
    start <- newIORef 0
    duration <- newIORef 0
    destroy <- newIORef False
    advanced <- newIORef 0
    otherDistance <- newIORef 0.0
    otherAdvanced <- newIORef 0
    let this = Transition header_ layer owner name horizontal distance angular resizing scaling initialScaleX initialScaleY initialSize alpha initialOpacity initialAngle easing start duration destroy advanced otherDistance otherAdvanced
    jregisterLevel header_ this
    jregisterMethod header_ "progress" (\() -> progress_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "apply" (\() -> apply_impl this)
    pure this

initFields_ :: Transition -> IO ()
initFields_ this = do
    pure ()

new_8 :: GDGameLayer.GDGameLayer -> String -> Bool -> Double -> String -> Int64 -> Int64 -> Bool -> IO Transition
new_8 layer name horizontal target easing start duration destroy = do
    this <- newRecord_
    init_8 this layer name horizontal target easing start duration destroy
    pure this

init_8 :: Transition -> GDGameLayer.GDGameLayer -> String -> Bool -> Double -> String -> Int64 -> Int64 -> Bool -> IO ()
init_8 this layer name horizontal target easing start duration destroy = do
        initFields_ this
        jset (this).layer (layer)
        jset (this).owner ((jget (layer).gdObject))
        jset (this).name (jforceString (name))
        jset (this).horizontal (horizontal)
        jset (this).distance ((target - ((Prelude.fromIntegral ((if horizontal then (jio (GDGameLayer.getXP layer)) else (jio (GDGameLayer.getYP layer))))))))
        jset (this).easing (jforceString (easing))
        jset (this).start (start)
        jset (this).duration (duration)
        jset (this).destroy (destroy)
        pure ()


progress :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Double)
progress object_ a1 = jmethod object_ "progress" (\() -> (progress_impl (javaCast object_ :: Transition))) () a1

progress_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Double)
progress_super object_ a1 = (progress_impl (javaCast object_ :: Transition)) a1

progress_impl :: Transition -> Int64 -> IO (Double)
progress_impl this !now = do
        hoisted_N66791 <- jpure ((jget (this).duration))
        jpure ((if (hoisted_N66791 <= ((0 :: Int64))) then 1.0 else (jmax (0 :: Double) (jmin (1 :: Double) (((Prelude.fromIntegral ((now - (jget (this).start))))) / (Prelude.fromIntegral (jget (this).duration)))))))


-- throws Exception
update :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
update object_ a1 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: Transition))) () a1

update_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
update_super object_ a1 = (update_impl (javaCast object_ :: Transition)) a1

update_impl :: Transition -> Int64 -> IO (Bool)
update_impl this !now = do
    javaCatchReturn $ do
        when (((jget ((jget (this).layer)).gdObject) /= (jget (this).owner)) || (jio (GDGameLayer.isDestroyed ((jget (this).layer))))) $ do
            javaReturn (True :: Bool)
        t <- (Transition.progress this now)
        hoisted_N67165 <- (GDPositionTweens.eased (t) (jget (this).easing))
        Control.Monad.void (Transition.apply this (hoisted_N67165))
        when ((t >= ((1 :: Double))) && (jget (this).destroy)) $ do
            Control.Monad.void (GDGameLayer.setDestroyed ((jget (this).layer)) True)
        jpure ((t >= ((1 :: Double))))


-- throws Exception
apply :: (JavaObjectClass this_) => this_ -> Double -> IO (())
apply object_ a1 = jmethod object_ "apply" (\() -> (apply_impl (javaCast object_ :: Transition))) () a1

apply_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
apply_super object_ a1 = (apply_impl (javaCast object_ :: Transition)) a1

apply_impl :: Transition -> Double -> IO (())
apply_impl this !progress = do
        amount <- jpure ((jint (Prelude.fromIntegral (jroundd ((jget (this).distance) * progress)))))
        delta <- jpure ((jint (amount - (jget (this).advanced))))
        jset (this).advanced (amount)
        otherAmount <- jpure ((jint (Prelude.fromIntegral (jroundd ((jget (this).otherDistance) * progress)))))
        otherDelta <- jpure ((jint (otherAmount - (jget (this).otherAdvanced))))
        jset (this).otherAdvanced (otherAmount)
        readIORef (this).scaling >>= \javaGuardValue_ -> if javaGuardValue_ then do
            jset ((jget (this).owner)).scaleX ((jd2f ((((jf2d (jget (this).initialScaleX))) + ((jget (this).distance) * progress)))))
            jset ((jget (this).owner)).scaleY ((jd2f ((((jf2d (jget (this).initialScaleY))) + ((jget (this).otherDistance) * progress)))))
            Control.Monad.void (GDGameLayer.updateGDObject ((jget (this).layer)) (0 :: Int64))
        else readIORef (this).resizing >>= \javaGuardValue_ -> if javaGuardValue_ then do
            dimension <- jpure ((jmax (0) (jint ((jget (this).initialSize) + amount))))
            Control.Monad.void (GDObject.updateSize ((jget ((jget (this).layer)).gdObject)) (if (jget (this).horizontal) then dimension else (jget ((jget ((jget (this).layer)).gdObject)).width)) (if (jget (this).horizontal) then (jget ((jget ((jget (this).layer)).gdObject)).height) else dimension))
            Control.Monad.void (GDGameLayer.updateSize ((jget (this).layer)))
        else readIORef (this).alpha >>= \javaGuardValue_ -> if javaGuardValue_ then do
            jset ((jget ((jget (this).layer)).gdObject)).opacity ((jd2f ((((jf2d (jget (this).initialOpacity))) + ((jget (this).distance) * progress)))))
            Control.Monad.void (GDGameLayer.updateGDObject ((jget (this).layer)) (0 :: Int64))
        else readIORef (this).angular >>= \javaGuardValue_ -> if javaGuardValue_ then do
            when (delta /= 0) $ do
                Control.Monad.void (GDObject.setAngle_j2 ((jget ((jget (this).layer)).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral ((jint ((jget (this).initialAngle) + amount))) :: Int16)) (jget (this).layer))
        else when ((delta /= 0) || (otherDelta /= 0)) $ do
            hoisted_N67908 <- (GDGameLayer.getXP ((jget (this).layer)))
            hoisted_N67940 <- jpure ((jget (this).horizontal))
            hoisted_N67980 <- (GDGameLayer.getYP ((jget (this).layer)))
            hoisted_N68012 <- jpure ((jget (this).horizontal))
            hoisted_N68047 <- (GDGameLayer.getZP ((jget (this).layer)))
            Control.Monad.void (GDGameLayer.setPosition ((jget (this).layer)) (jint (hoisted_N67908 + ((if hoisted_N67940 then delta else otherDelta)))) (jint (hoisted_N67980 + ((if hoisted_N68012 then otherDelta else delta)))) (hoisted_N68047))
            Control.Monad.void (GDGameLayer.updateGDObject ((jget (this).layer)) (0 :: Int64))
        pure ()


