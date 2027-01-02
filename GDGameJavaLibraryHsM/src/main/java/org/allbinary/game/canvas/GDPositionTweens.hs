{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPositionTweens where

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
import qualified Any -- same package or java.lang
import qualified Transition -- same package or java.lang
import qualified SceneTransition -- same package or java.lang
import qualified CameraTransition -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified VariableTransition -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashSet -- java.util.HashSet
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data GDPositionTweens = GDPositionTweens
    { header_ :: JavaHeader
    , lockObject :: IORef (Any.Any)
    , active :: IORef (ArrayList.ArrayList)
    , sceneTransitions :: IORef (ArrayList.ArrayList)
    , cameraTransitions :: IORef (ArrayList.ArrayList)
    , completed :: IORef (WeakHashMap.WeakHashMap)
    }

instance JavaNull GDPositionTweens where
    javaNull = javaNullRecord "GDPositionTweens"

instance JavaEquals GDPositionTweens where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPositionTweens where
    (==) = jrecordEquals

instance JavaObjectClass GDPositionTweens where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPositionTweens"

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "lockObject" GDPositionTweens a where
    jfieldOf object = object.lockObject

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "active" GDPositionTweens a where
    jfieldOf object = object.active

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "sceneTransitions" GDPositionTweens a where
    jfieldOf object = object.sceneTransitions

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "cameraTransitions" GDPositionTweens a where
    jfieldOf object = object.cameraTransitions

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "completed" GDPositionTweens a where
    jfieldOf object = object.completed

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPositionTweens
newRecord_ = do
    header_ <- newJavaHeader
    lockObject <- newIORef javaNull
    active <- newIORef javaNull
    sceneTransitions <- newIORef javaNull
    cameraTransitions <- newIORef javaNull
    completed <- newIORef javaNull
    let this = GDPositionTweens header_ lockObject active sceneTransitions cameraTransitions completed
    jregisterLevel header_ this
    jregisterMethod header_ "startCamera" (\() -> startCamera_impl this)
    jregisterMethod header_ "startSceneVariable" (\() -> startSceneVariable_impl this)
    jregisterMethod header_ "startVariable" (\() -> startVariable_impl this)
    jregisterMethod header_ "stop" (\() -> stop_impl this)
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    jregisterMethod header_ "finished" (\() -> finished_impl this)
    jregisterMethod header_ "complete" (\() -> complete_impl this)
    jregisterMethod header_ "progress" (\() -> progress_impl this)
    jregisterMethod header_ "playing" (\() -> playing_impl this)
    jregisterMethod header_ "start" (\() -> start_impl this)
    jregisterMethod header_ "startSize" (\() -> startSize_impl this)
    jregisterMethod header_ "startOpacity" (\() -> startOpacity_impl this)
    jregisterMethod header_ "startScale" (\() -> startScale_impl this)
    jregisterMethod header_ "startAngle" (\() -> startAngle_impl this)
    jregisterMethod header_ "startPosition" (\() -> startPosition_impl this)
    jregisterMethod header_ "schedule" (\() -> schedule_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: GDPositionTweens -> IO ()
initFields_ this = do
    jset this.lockObject =<< (Any.new_)
    jset this.active =<< (ArrayList.new_)
    jset this.sceneTransitions =<< (ArrayList.new_)
    jset this.cameraTransitions =<< (ArrayList.new_)
    jset this.completed =<< (WeakHashMap.new_)
    pure ()

new_ :: IO GDPositionTweens
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPositionTweens -> IO ()
init_ this = do
    initFields_ this


eased :: Double -> String -> IO (Double)
eased !t !easing = do
        progress <- newIORef =<< jpure (0.0 :: Double)
        if (("swingFrom" == easing) || ("easeInBack" == easing)) then do
            jset progress (((t * t) * (((2.70158 * t) - 1.70158))))
        else if (("swingTo" == easing) || ("easeOutBack" == easing)) then do
            u <- jpure ((t - ((1 :: Double))))
            jset progress ((((u * u) * (((2.70158 * u) + 1.70158))) + ((1 :: Double))))
        else if ("bouncePast" == easing) then do
            center <- jpure ((if (t < (((1 :: Double)) / 2.75)) then (0 :: Double) else (if (t < (((2 :: Double)) / 2.75)) then 1.5 else (if (t < (2.5 / 2.75)) then 2.25 else 2.625))))
            distance <- jpure (((2.75 * t) - center))
            jset progress ((if (center == ((0 :: Double))) then (distance * distance) else (((if (center == 1.5) then 1.25 else (if (center == 2.25) then 1.0625 else 1.015625))) - (distance * distance))))
        else if ("easeOutQuad" == easing) then do
            jset progress ((t * ((((2 :: Double)) - t))))
        else if ("easeInOutQuad" == easing) then do
            jset progress ((if (t < 0.5) then ((((2 :: Double)) * t) * t) else (((1 :: Double)) - ((((2 :: Double)) * ((((1 :: Double)) - t))) * ((((1 :: Double)) - t))))))
        else if ("easeInOutCubic" == easing) then do
            jset progress ((if (t < 0.5) then (((((4 :: Double)) * t) * t) * t) else (((1 :: Double)) - (((((4 :: Double)) * ((((1 :: Double)) - t))) * ((((1 :: Double)) - t))) * ((((1 :: Double)) - t))))))
        else if ("easeInOutSine" == easing) then do
            jset progress ((((((1 :: Double)) - (Prelude.cos (t * (Prelude.pi :: Double))))) / ((2 :: Double))))
        else if ("easeOutSine" == easing) then do
            jset progress ((Prelude.sin ((t * (Prelude.pi :: Double)) / ((2 :: Double)))))
        else if ("easeOutExpo" == easing) then do
            jset progress ((if (t >= ((1 :: Double))) then (1 :: Double) else (((1 :: Double)) - (((2 :: Double)) ** ((((Prelude.fromIntegral ((Prelude.negate 10) :: Int))) * t))))))
        else if ("easeOutCubic" == easing) then do
            inverse <- jpure ((((1 :: Double)) - t))
            jset progress ((((1 :: Double)) - ((inverse * inverse) * inverse)))
        else if ("easeInCirc" == easing) then do
            jset progress ((((1 :: Double)) - (Prelude.sqrt (jmax (0 :: Double) (((1 :: Double)) - (t * t))))))
        else if ("easeInCubic" == easing) then do
            jset progress (((t * t) * t))
        else do
            jset progress (t)
        jpure ((jget progress))


startCamera :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> String -> String -> Double -> Double -> String -> Int64 -> IO (())
startCamera object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "startCamera" (\() -> (startCamera_impl (javaCast object_ :: GDPositionTweens))) () a1 a2 a3 a4 a5 a6 a7

startCamera_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> String -> String -> Double -> Double -> String -> Int64 -> IO (())
startCamera_super object_ a1 a2 a3 a4 a5 a6 a7 = (startCamera_impl (javaCast object_ :: GDPositionTweens)) a1 a2 a3 a4 a5 a6 a7

startCamera_impl :: GDPositionTweens -> GDInstructionState.GDInstructionState -> String -> String -> Double -> Double -> String -> Int64 -> IO (())
startCamera_impl this state !name !layer !x !y !easing !duration = do
        jsynchronized ((jget (this).lockObject)) $ do -- synchronized
            forM_ [(jint ((jio (ArrayList.size ((jget (this).cameraTransitions)))) - 1)), (jint ((jio (ArrayList.size ((jget (this).cameraTransitions)))) - 1)) + (-1) .. 0] $ \i -> javaIteration (pure ()) $ do
                hoisted_N70066 <- (ArrayList.get ((jget (this).cameraTransitions)) i)
                prior <- jpure ((javaCast hoisted_N70066 :: CameraTransition.CameraTransition))
                when (((jget (prior).name) == name) || ((jget (prior).layer) == layer)) $ do
                    Control.Monad.void (ArrayList.remove ((jget (this).cameraTransitions)) i)
            camera <- (CameraTransition.new_7 state name layer x y easing duration)
            (CameraTransition.update camera (jget (camera).start)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (ArrayList.add ((jget (this).cameraTransitions)) camera)
        pure ()


-- throws Exception
startSceneVariable :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDInstructionVariables.GDInstructionVariables -> String -> String -> Double -> String -> Int64 -> Int64 -> IO (())
startSceneVariable object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "startSceneVariable" (\() -> (startSceneVariable_impl (javaCast object_ :: GDPositionTweens))) () a1 a2 a3 a4 a5 a6 a7 a8

startSceneVariable_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> GDInstructionVariables.GDInstructionVariables -> String -> String -> Double -> String -> Int64 -> Int64 -> IO (())
startSceneVariable_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (startSceneVariable_impl (javaCast object_ :: GDPositionTweens)) a1 a2 a3 a4 a5 a6 a7 a8

startSceneVariable_impl :: GDPositionTweens -> GDSceneGlobals.GDSceneGlobals -> GDInstructionVariables.GDInstructionVariables -> String -> String -> Double -> String -> Int64 -> Int64 -> IO (())
startSceneVariable_impl this scene variables !name !path !target !easing !start !duration = do
        jsynchronized ((jget (this).lockObject)) $ do -- synchronized
            forM_ [(jint ((jio (ArrayList.size ((jget (this).sceneTransitions)))) - 1)), (jint ((jio (ArrayList.size ((jget (this).sceneTransitions)))) - 1)) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
                when ((jget (((javaCast (jio (ArrayList.get ((jget (this).sceneTransitions)) index)) :: SceneTransition.SceneTransition))).name) == name) $ do
                    Control.Monad.void (ArrayList.remove ((jget (this).sceneTransitions)) index)
            transition <- (SceneTransition.new_8 scene variables name path target easing start duration)
            (SceneTransition.update transition start) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (ArrayList.add ((jget (this).sceneTransitions)) transition)
        pure ()


-- throws Exception
startVariable :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> GDInstructionVariables.GDInstructionVariables -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startVariable object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = jmethod object_ "startVariable" (\() -> (startVariable_impl (javaCast object_ :: GDPositionTweens))) () a1 a2 a3 a4 a5 a6 a7 a8 a9

startVariable_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> GDInstructionVariables.GDInstructionVariables -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startVariable_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = (startVariable_impl (javaCast object_ :: GDPositionTweens)) a1 a2 a3 a4 a5 a6 a7 a8 a9

startVariable_impl :: GDPositionTweens -> GDGameLayer.GDGameLayer -> String -> String -> GDInstructionVariables.GDInstructionVariables -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startVariable_impl this layer !name !path variables !target !easing !start !duration !destroy = do
        hoisted_N77398 <- (VariableTransition.new_9 layer name path variables target easing start duration destroy)
        Control.Monad.void (GDPositionTweens.schedule this (javaCast hoisted_N77398))
        pure ()


-- throws Exception
stop :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
stop object_ a1 a2 a3 = jmethod object_ "stop" (\() -> (stop_impl (javaCast object_ :: GDPositionTweens))) () a1 a2 a3

stop_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
stop_super object_ a1 a2 a3 = (stop_impl (javaCast object_ :: GDPositionTweens)) a1 a2 a3

stop_impl :: GDPositionTweens -> GDGameLayer.GDGameLayer -> String -> Bool -> IO (())
stop_impl this layer !name !finish = do
        jsynchronized ((jget (this).lockObject)) $ do -- synchronized
            forM_ [(jint ((jio (ArrayList.size ((jget (this).active)))) - 1)), (jint ((jio (ArrayList.size ((jget (this).active)))) - 1)) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
                hoisted_N77771 <- (ArrayList.get ((jget (this).active)) index)
                item <- jpure ((javaCast hoisted_N77771 :: Transition.Transition))
                when (((jget (item).layer) == layer) && ((jget (item).name) == name)) $ do
                    Control.Monad.void (ArrayList.remove ((jget (this).active)) index)
                    when (finish && (jio (Transition.update item ((jget (item).start) + (jget (item).duration))))) $ do
                        Control.Monad.void (GDPositionTweens.complete this item)
        pure ()


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: GDPositionTweens))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: GDPositionTweens))

clear_impl :: GDPositionTweens -> IO (())
clear_impl this = do
        jsynchronized ((jget (this).lockObject)) $ do -- synchronized
            Control.Monad.void (ArrayList.clear ((jget (this).active)))
            Control.Monad.void (ArrayList.clear ((jget (this).sceneTransitions)))
            Control.Monad.void (ArrayList.clear ((jget (this).cameraTransitions)))
            Control.Monad.void (WeakHashMap.clear ((jget (this).completed)))
        pure ()


finished :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
finished object_ a1 a2 = jmethod object_ "finished" (\() -> (finished_impl (javaCast object_ :: GDPositionTweens))) () a1 a2

finished_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
finished_super object_ a1 a2 = (finished_impl (javaCast object_ :: GDPositionTweens)) a1 a2

finished_impl :: GDPositionTweens -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
finished_impl this layer !name = do
    javaCatchReturn $ do
        jsynchronized ((jget (this).lockObject)) $ do -- synchronized
            hoisted_N78579 <- jpure ((jget (layer).gdObject))
            hoisted_N78553 <- (WeakHashMap.containsKey ((jget (this).completed)) (hoisted_N78579))
            javaReturn ((hoisted_N78553 && (jio (HashSet.contains (((javaCast (jio (WeakHashMap.get ((jget (this).completed)) (jget (layer).gdObject))) :: HashSet.HashSet))) name))) :: Bool)


-- throws Exception
complete :: (JavaObjectClass this_) => this_ -> Transition.Transition -> IO (())
complete object_ a1 = jmethod object_ "complete" (\() -> (complete_impl (javaCast object_ :: GDPositionTweens))) () a1

complete_super :: (JavaObjectClass this_) => this_ -> Transition.Transition -> IO (())
complete_super object_ a1 = (complete_impl (javaCast object_ :: GDPositionTweens)) a1

complete_impl :: GDPositionTweens -> Transition.Transition -> IO (())
complete_impl this transition = do
    javaCatchReturn $ do
        when (((jget ((jget (transition).layer)).gdObject) /= (jget (transition).owner)) || (jio (GDGameLayer.isDestroyed ((jget (transition).layer))))) $ do
            Control.Monad.void (WeakHashMap.remove ((jget (this).completed)) (jget (transition).owner))
            javaReturn (())
        (WeakHashMap.containsKey ((jget (this).completed)) (jget ((jget (transition).layer)).gdObject)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N79033 <- jpure ((jget ((jget (transition).layer)).gdObject))
            hoisted_N79064 <- (HashSet.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).completed)) (hoisted_N79033) (hoisted_N79064))
        hoisted_N79102 <- (WeakHashMap.get ((jget (this).completed)) (jget ((jget (transition).layer)).gdObject))
        Control.Monad.void (HashSet.add (((javaCast hoisted_N79102 :: HashSet.HashSet))) (jget (transition).name))
    pure ()


progress :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Int64 -> IO (Double)
progress object_ a1 a2 a3 = jmethod object_ "progress" (\() -> (progress_impl (javaCast object_ :: GDPositionTweens))) () a1 a2 a3

progress_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Int64 -> IO (Double)
progress_super object_ a1 a2 a3 = (progress_impl (javaCast object_ :: GDPositionTweens)) a1 a2 a3

progress_impl :: GDPositionTweens -> GDGameLayer.GDGameLayer -> String -> Int64 -> IO (Double)
progress_impl this layer !name !now = do
    javaCatchReturn $ do
        jsynchronized ((jget (this).lockObject)) $ do -- synchronized
            jpure ((jget (this).active)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Transition.Transition) >>= \item -> javaIteration (pure ()) $ do
                when ((((jget ((jget item)).layer) == layer) && ((jget ((jget item)).owner) == (jget (layer).gdObject))) && ((jget ((jget item)).name) == name)) $ do
                    javaReturn =<< (Transition.progress ((jget item)) now)
            hoisted_N79509 <- (GDPositionTweens.finished this layer name)
            javaReturn ((if hoisted_N79509 then 1.0 else 0.0) :: Double)


playing :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
playing object_ a1 a2 = jmethod object_ "playing" (\() -> (playing_impl (javaCast object_ :: GDPositionTweens))) () a1 a2

playing_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
playing_super object_ a1 a2 = (playing_impl (javaCast object_ :: GDPositionTweens)) a1 a2

playing_impl :: GDPositionTweens -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
playing_impl this layer !name = do
    javaCatchReturn $ do
        jsynchronized ((jget (this).lockObject)) $ do -- synchronized
            jpure ((jget (this).active)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Transition.Transition) >>= \item -> javaIteration (pure ()) $ do
                when ((((jget ((jget item)).layer) == layer) && ((jget ((jget item)).owner) == (jget (layer).gdObject))) && ((jget ((jget item)).name) == name)) $ do
                    javaReturn (True :: Bool)
            javaReturn (False :: Bool)


-- throws Exception
start :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
start object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "start" (\() -> (start_impl (javaCast object_ :: GDPositionTweens))) () a1 a2 a3 a4 a5 a6 a7 a8

start_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
start_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (start_impl (javaCast object_ :: GDPositionTweens)) a1 a2 a3 a4 a5 a6 a7 a8

start_impl :: GDPositionTweens -> GDGameLayer.GDGameLayer -> String -> Bool -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
start_impl this layer !name !horizontal !target !easing !now !duration !destroy = do
        hoisted_N79994 <- (Transition.new_8 layer name horizontal target easing now duration destroy)
        Control.Monad.void (GDPositionTweens.schedule this (hoisted_N79994))
        pure ()


-- throws Exception
startSize :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startSize object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "startSize" (\() -> (startSize_impl (javaCast object_ :: GDPositionTweens))) () a1 a2 a3 a4 a5 a6 a7 a8

startSize_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Bool -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startSize_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (startSize_impl (javaCast object_ :: GDPositionTweens)) a1 a2 a3 a4 a5 a6 a7 a8

startSize_impl :: GDPositionTweens -> GDGameLayer.GDGameLayer -> String -> Bool -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startSize_impl this layer !name !width !target !easing !now !duration !destroy = do
        item <- (Transition.new_8 layer name width target easing now duration destroy)
        jset (item).resizing (True)
        jset (item).initialSize ((if width then (jget ((jget (layer).gdObject)).width) else (jget ((jget (layer).gdObject)).height)))
        jset (item).distance ((target - ((Prelude.fromIntegral (jget (item).initialSize)))))
        Control.Monad.void (GDPositionTweens.schedule this item)
        pure ()


-- throws Exception
startOpacity :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startOpacity object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "startOpacity" (\() -> (startOpacity_impl (javaCast object_ :: GDPositionTweens))) () a1 a2 a3 a4 a5 a6 a7

startOpacity_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startOpacity_super object_ a1 a2 a3 a4 a5 a6 a7 = (startOpacity_impl (javaCast object_ :: GDPositionTweens)) a1 a2 a3 a4 a5 a6 a7

startOpacity_impl :: GDPositionTweens -> GDGameLayer.GDGameLayer -> String -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startOpacity_impl this layer !name !target !easing !now !duration !destroy = do
        hoisted_N80918 <- (GDGameLayer.getXP layer)
        transition <- (Transition.new_8 layer name True (Prelude.fromIntegral hoisted_N80918) easing now duration destroy)
        jset (transition).alpha (True)
        jset (transition).initialOpacity ((jget ((jget (layer).gdObject)).opacity))
        jset (transition).distance (((jmax (0 :: Double) (jmin (255 :: Double) (target))) - ((jf2d (jget (transition).initialOpacity)))))
        Control.Monad.void (GDPositionTweens.schedule this transition)
        pure ()


-- throws Exception
startScale :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startScale object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "startScale" (\() -> (startScale_impl (javaCast object_ :: GDPositionTweens))) () a1 a2 a3 a4 a5 a6 a7 a8

startScale_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startScale_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (startScale_impl (javaCast object_ :: GDPositionTweens)) a1 a2 a3 a4 a5 a6 a7 a8

startScale_impl :: GDPositionTweens -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startScale_impl this layer !name !x !y !easing !now !duration !destroy = do
        hoisted_N81491 <- (GDGameLayer.getXP layer)
        transition <- (Transition.new_8 layer name True (Prelude.fromIntegral hoisted_N81491) easing now duration destroy)
        jset (transition).scaling (True)
        jset (transition).initialScaleX ((jget ((jget (layer).gdObject)).scaleX))
        jset (transition).initialScaleY ((jget ((jget (layer).gdObject)).scaleY))
        jset (transition).distance ((x - ((jf2d (jget (transition).initialScaleX)))))
        jset (transition).otherDistance ((y - ((jf2d (jget (transition).initialScaleY)))))
        Control.Monad.void (GDGameLayer.setScalable layer)
        Control.Monad.void (GDPositionTweens.schedule this transition)
        pure ()


-- throws Exception
startAngle :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startAngle object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "startAngle" (\() -> (startAngle_impl (javaCast object_ :: GDPositionTweens))) () a1 a2 a3 a4 a5 a6 a7

startAngle_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startAngle_super object_ a1 a2 a3 a4 a5 a6 a7 = (startAngle_impl (javaCast object_ :: GDPositionTweens)) a1 a2 a3 a4 a5 a6 a7

startAngle_impl :: GDPositionTweens -> GDGameLayer.GDGameLayer -> String -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startAngle_impl this layer !name !target !easing !now !duration !destroy = do
        hoisted_N82176 <- (GDGameLayer.getXP layer)
        transition <- (Transition.new_8 layer name True (Prelude.fromIntegral hoisted_N82176) easing now duration destroy)
        jset (transition).angular (True)
        hoisted_N82316 <- (GDObject.angle_j0 ((jget (layer).gdObject)))
        jset (transition).initialAngle ((Prelude.fromIntegral (Prelude.fromIntegral hoisted_N82316 :: Int)))
        jset (transition).distance ((target - ((Prelude.fromIntegral (jget (transition).initialAngle)))))
        Control.Monad.void (GDPositionTweens.schedule this transition)
        pure ()


-- throws Exception
startPosition :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startPosition object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "startPosition" (\() -> (startPosition_impl (javaCast object_ :: GDPositionTweens))) () a1 a2 a3 a4 a5 a6 a7 a8

startPosition_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startPosition_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (startPosition_impl (javaCast object_ :: GDPositionTweens)) a1 a2 a3 a4 a5 a6 a7 a8

startPosition_impl :: GDPositionTweens -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> String -> Int64 -> Int64 -> Bool -> IO (())
startPosition_impl this layer !name !x !y !easing !now !duration !destroy = do
        transition <- (Transition.new_8 layer name True x easing now duration destroy)
        hoisted_N82800 <- (GDGameLayer.getYP layer)
        jset (transition).otherDistance ((y - ((Prelude.fromIntegral hoisted_N82800))))
        Control.Monad.void (GDPositionTweens.schedule this transition)
        pure ()


-- throws Exception
schedule :: (JavaObjectClass this_) => this_ -> Transition.Transition -> IO (())
schedule object_ a1 = jmethod object_ "schedule" (\() -> (schedule_impl (javaCast object_ :: GDPositionTweens))) () a1

schedule_super :: (JavaObjectClass this_) => this_ -> Transition.Transition -> IO (())
schedule_super object_ a1 = (schedule_impl (javaCast object_ :: GDPositionTweens)) a1

schedule_impl :: GDPositionTweens -> Transition.Transition -> IO (())
schedule_impl this next = do
        jsynchronized ((jget (this).lockObject)) $ do -- synchronized
            forM_ [(jint ((jio (ArrayList.size ((jget (this).active)))) - 1)), (jint ((jio (ArrayList.size ((jget (this).active)))) - 1)) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
                hoisted_N83094 <- (ArrayList.get ((jget (this).active)) index)
                item <- jpure ((javaCast hoisted_N83094 :: Transition.Transition))
                when (((jget (item).layer) == (jget (next).layer)) && ((jget (item).name) == (jget (next).name))) $ do
                    Control.Monad.void (ArrayList.remove ((jget (this).active)) index)
            (WeakHashMap.containsKey ((jget (this).completed)) (jget ((jget (next).layer)).gdObject)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                hoisted_N83496 <- (WeakHashMap.get ((jget (this).completed)) (jget ((jget (next).layer)).gdObject))
                Control.Monad.void (HashSet.remove (((javaCast hoisted_N83496 :: HashSet.HashSet))) (jget (next).name))
            (Transition.update next (jget (next).start)) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (GDPositionTweens.complete this next)
            else do
                Control.Monad.void (ArrayList.add ((jget (this).active)) next)
        pure ()


-- throws Exception
update :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
update object_ a1 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: GDPositionTweens))) () a1

update_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
update_super object_ a1 = (update_impl (javaCast object_ :: GDPositionTweens)) a1

update_impl :: GDPositionTweens -> Int64 -> IO (())
update_impl this !now = do
        jsynchronized ((jget (this).lockObject)) $ do -- synchronized
            forM_ [(jint ((jio (ArrayList.size ((jget (this).cameraTransitions)))) - 1)), (jint ((jio (ArrayList.size ((jget (this).cameraTransitions)))) - 1)) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
                (CameraTransition.update (((javaCast (jio (ArrayList.get ((jget (this).cameraTransitions)) index)) :: CameraTransition.CameraTransition))) now) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (ArrayList.remove ((jget (this).cameraTransitions)) index)
            forM_ [(jint ((jio (ArrayList.size ((jget (this).sceneTransitions)))) - 1)), (jint ((jio (ArrayList.size ((jget (this).sceneTransitions)))) - 1)) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
                (SceneTransition.update (((javaCast (jio (ArrayList.get ((jget (this).sceneTransitions)) index)) :: SceneTransition.SceneTransition))) now) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (ArrayList.remove ((jget (this).sceneTransitions)) index)
            forM_ [(jint ((jio (ArrayList.size ((jget (this).active)))) - 1)), (jint ((jio (ArrayList.size ((jget (this).active)))) - 1)) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
                hoisted_N84295 <- (ArrayList.get ((jget (this).active)) index)
                transition <- jpure ((javaCast hoisted_N84295 :: Transition.Transition))
                (Transition.update transition now) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (ArrayList.remove ((jget (this).active)) index)
                    Control.Monad.void (GDPositionTweens.complete this transition)
        pure ()

-- Java nested class CameraTransition: move it to its own module CameraTransition
-- Java nested class SceneTransition: move it to its own module SceneTransition
-- Java nested class Transition: move it to its own module Transition
-- Java nested class VariableTransition: move it to its own module VariableTransition

