{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Motion where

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
import qualified GDLinkedGridNode -- same package or java.lang
import qualified GDLinkedGrid -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data Motion = Motion
    { header_ :: JavaHeader
    , path :: IORef (ArrayList.ArrayList)
    , next :: IORef (Int)
    , x :: IORef (Double)
    , y :: IORef (Double)
    , speed :: IORef (Double)
    , atNode :: IORef (Bool)
    }

instance JavaNull Motion where
    javaNull = javaNullRecord "Motion"

instance JavaEquals Motion where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Motion where
    (==) = jrecordEquals

instance JavaObjectClass Motion where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Motion"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "path" Motion a where
    jfieldOf object = object.path

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "next" Motion a where
    jfieldOf object = object.next

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x" Motion a where
    jfieldOf object = object.x

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y" Motion a where
    jfieldOf object = object.y

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speed" Motion a where
    jfieldOf object = object.speed

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "atNode" Motion a where
    jfieldOf object = object.atNode

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Motion
newRecord_ = do
    header_ <- newJavaHeader
    path <- newIORef javaNull
    next <- newIORef 0
    x <- newIORef 0.0
    y <- newIORef 0.0
    speed <- newIORef 0.0
    atNode <- newIORef False
    let this = Motion header_ path next x y speed atNode
    jregisterLevel header_ this
    jregisterMethod header_ "moving" (\() -> moving_impl this)
    jregisterMethod header_ "arrived" (\() -> arrived_impl this)
    jregisterMethod header_ "route" (\() -> route_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    pure this

initFields_ :: Motion -> IO ()
initFields_ this = do
    jset this.path =<< (ArrayList.new_)
    pure ()

new_ :: IO Motion
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Motion -> IO ()
init_ this = do
    initFields_ this


moving :: (JavaObjectClass this_) => this_ -> IO (Bool)
moving object_ = jmethod object_ "moving" (\() -> (moving_impl (javaCast object_ :: Motion))) ()

moving_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
moving_super object_ = (moving_impl (javaCast object_ :: Motion))

moving_impl :: Motion -> IO (Bool)
moving_impl this = do
        hoisted_N65885 <- jpure ((jget (this).next))
        hoisted_N65899 <- (ArrayList.size ((jget (this).path)))
        jpure ((hoisted_N65885 < hoisted_N65899))


arrived :: (JavaObjectClass this_) => this_ -> IO (Bool)
arrived object_ = jmethod object_ "arrived" (\() -> (arrived_impl (javaCast object_ :: Motion))) ()

arrived_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
arrived_super object_ = (arrived_impl (javaCast object_ :: Motion))

arrived_impl :: Motion -> IO (Bool)
arrived_impl this = do
        hoisted_N65952 <- jpure ((jget (this).atNode))
        jpure ((hoisted_N65952 && (Prelude.not (jio (Motion.moving this)))))


-- throws Exception
route :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> ArrayList.ArrayList -> ArrayList.ArrayList -> String -> IO (Bool)
route object_ a1 a2 a3 a4 a5 = jmethod object_ "route" (\() -> (route_impl (javaCast object_ :: Motion))) () a1 a2 a3 a4 a5

route_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> ArrayList.ArrayList -> ArrayList.ArrayList -> String -> IO (Bool)
route_super object_ a1 a2 a3 a4 a5 = (route_impl (javaCast object_ :: Motion)) a1 a2 a3 a4 a5

route_impl :: Motion -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> ArrayList.ArrayList -> ArrayList.ArrayList -> String -> IO (Bool)
route_impl this data_ actor terrain destinations !costClass = do
        Control.Monad.void (ArrayList.clear ((jget (this).path)))
        jset (this).next (0)
        jset (this).atNode (False)
        jset (this).speed ((0 :: Double))
        hoisted_N66149 <- (GDObject.x ((jget (actor).gdObject)))
        jset (this).x ((Prelude.fromIntegral hoisted_N66149))
        hoisted_N66208 <- (GDObject.y ((jget (actor).gdObject)))
        jset (this).y ((Prelude.fromIntegral hoisted_N66208))
        toward <- (IdentityHashMap.new_)
        available <- (IdentityHashMap.new_)
        jpure (terrain) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \cell -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget cell))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (IdentityHashMap.put available (jget cell) (True))
        open <- (ArrayList.new_)
        jpure (destinations) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \destination -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget destination))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N66650 <- (GDLinkedGridNode.new_3 (jget destination) (0 :: Double) 0)
                Control.Monad.void (ArrayList.add open (hoisted_N66650))
                Control.Monad.void (IdentityHashMap.remove available (jget destination))
        field <- jpure ((jconcatStrings [("linktools_Cost."), (costClass)]))
        fix $ \loop -> pure () >>= \() -> when ((Prelude.not (jio (ArrayList.isEmpty open))) && (Prelude.not (jio (IdentityHashMap.containsKey toward actor)))) $ javaIteration (loop) $ do
            hoisted_N66888 <- (ArrayList.size open)
            hoisted_N66863 <- (ArrayList.remove open (jint (hoisted_N66888 - 1)))
            current <- jpure ((javaCast hoisted_N66863 :: GDLinkedGridNode.GDLinkedGridNode))
            linked <- jpure ((jget ((jget (current).layer)).linkedGDGameLayerList))
            Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [0 .. (jio (BasicArrayList.size linked)) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N67037 <- (BasicArrayList.get linked i)
                adjacent <- jpure ((javaCast hoisted_N67037 :: GDGameLayer.GDGameLayer))
                when (adjacent == actor) $ do
                    Control.Monad.void (IdentityHashMap.put toward actor (jget (current).layer))
                    throwIO JavaBreak
                when (((javaCast (jio (IdentityHashMap.remove available adjacent)) :: Bool)) == javaNull) $ do
                    throwIO JavaContinue
                when ((Prelude.not (Prelude.null costClass)) && (Prelude.not (jio (GDInstructionVariables.has ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).variables)) (jget (adjacent).gdObject) field)))) $ do
                    throwIO JavaContinue
                weight <- jpure ((if (Prelude.null costClass) then (1 :: Double) else (jio (GDInstruction.numericVariable data_ (jget (adjacent).gdObject) field))))
                Control.Monad.void (IdentityHashMap.put toward adjacent (jget (current).layer))
                hoisted_N67577 <- (GDLinkedGridNode.new_3 adjacent ((jget (current).cost) + weight) (jint ((jget (current).depth) + 1)))
                Control.Monad.void (GDLinkedGrid.enqueue open (javaCast hoisted_N67577))
        step <- newIORef =<< jpure (actor)
        fix $ \loop -> pure () >>= \() -> (IdentityHashMap.containsKey toward (jget step)) >>= \javaGuardValue_ -> when javaGuardValue_ $ javaIteration (loop) $ do
            hoisted_N67889 <- (IdentityHashMap.get toward (jget step))
            destination <- newIORef =<< jpure ((javaCast hoisted_N67889 :: GDGameLayer.GDGameLayer))
            when (((jio (GDObject.x ((jget ((jget destination)).gdObject)))) /= (jio (GDObject.x ((jget ((jget step)).gdObject))))) || ((jio (GDObject.y ((jget ((jget destination)).gdObject)))) /= (jio (GDObject.y ((jget ((jget step)).gdObject)))))) $ do
                hoisted_N68134 <- (GDObject.x ((jget ((jget destination)).gdObject)))
                hoisted_N68164 <- (GDObject.y ((jget ((jget destination)).gdObject)))
                Control.Monad.void (ArrayList.add ((jget (this).path)) (jarrayFromList [hoisted_N68134, hoisted_N68164] :: JavaArray Int))
            jset step ((jget destination))
        (Motion.moving this)


-- throws Exception
step :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> Double -> Double -> Bool -> Double -> Double -> IO (())
step object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: Motion))) () a1 a2 a3 a4 a5 a6 a7

step_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> Double -> Double -> Bool -> Double -> Double -> IO (())
step_super object_ a1 a2 a3 a4 a5 a6 a7 = (step_impl (javaCast object_ :: Motion)) a1 a2 a3 a4 a5 a6 a7

step_impl :: Motion -> GDGameLayer.GDGameLayer -> Int64 -> Double -> Double -> Bool -> Double -> Double -> IO (())
step_impl this actor !millis !acceleration !maximum !rotate !rotationSpeed !offset = do
    javaCatchReturn $ do
        (Motion.moving this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        dt <- jpure ((((Prelude.fromIntegral millis)) / 1000.0))
        jset (this).speed ((jmin (maximum) ((jget (this).speed) + (acceleration * dt))))
        hoisted_N68674 <- (ArrayList.get ((jget (this).path)) (jget (this).next))
        target <- jpure ((javaCast hoisted_N68674 :: JavaArray (Int)))
        dx <- jpure ((((Prelude.fromIntegral (jindex target (0)))) - (jget (this).x)))
        dy <- jpure ((((Prelude.fromIntegral (jindex target (1)))) - (jget (this).y)))
        remaining <- jpure ((jhypot dx dy))
        travel <- jpure (((jget (this).speed) * dt))
        jset (this).atNode ((remaining <= travel))
        readIORef (this).atNode >>= \javaGuardValue_ -> if javaGuardValue_ then do
            jset (this).x ((Prelude.fromIntegral (jindex target (0))))
            jset (this).y ((Prelude.fromIntegral (jindex target (1))))
            jset (this).next (jint ((jget (this).next) + 1))
            (Motion.moving this) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                jset (this).speed ((0 :: Double))
        else do
            jset (this).x (((jget (this).x) + ((dx * travel) / remaining)))
            jset (this).y (((jget (this).y) + ((dy * travel) / remaining)))
        when rotate $ do
            heading <- jpure ((((Prelude.atan2 (dy) (dx)) * 180 / pi) + offset))
            hoisted_N69551 <- (GDObject.angle_j0 ((jget (actor).gdObject)))
            angle <- jpure ((Prelude.fromIntegral hoisted_N69551))
            turn <- jpure ((jieeeRemainder (heading - angle) (360 :: Double)))
            maxTurn <- jpure ((rotationSpeed * dt))
            Control.Monad.void (GDObject.setAngle_j2 ((jget (actor).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral (jroundd (angle + (jmax (Prelude.negate maxTurn) (jmin (maxTurn) (turn))))) :: Int16)) actor)
        hoisted_N69944 <- jpure ((jget (this).x))
        hoisted_N69987 <- jpure ((jget (this).y))
        hoisted_N70008 <- (GDGameLayer.getZP actor)
        Control.Monad.void (GDGameLayer.setPosition actor (jint (Prelude.fromIntegral (jroundd hoisted_N69944))) (jint (Prelude.fromIntegral (jroundd hoisted_N69987))) (hoisted_N70008))
        Control.Monad.void (GDGameLayer.updateGDObject actor (0 :: Int64))
    pure ()


