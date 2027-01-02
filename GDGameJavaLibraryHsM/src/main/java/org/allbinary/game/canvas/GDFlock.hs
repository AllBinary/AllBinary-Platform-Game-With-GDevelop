{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDFlock where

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
import qualified Bird -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDFlock = GDFlock
    { header_ :: JavaHeader
    , flock :: IORef (WeakHashMap.WeakHashMap)
    , stepped :: IORef (IdentityHashMap.IdentityHashMap)
    , birds :: IORef (JavaArray (Bird.Bird))
    }

instance JavaNull GDFlock where
    javaNull = javaNullRecord "GDFlock"

instance JavaEquals GDFlock where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDFlock where
    (==) = jrecordEquals

instance JavaObjectClass GDFlock where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDFlock"

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "flock" GDFlock a where
    jfieldOf object = object.flock

instance (a ~ (IdentityHashMap.IdentityHashMap)) => JavaFieldOf.JFieldOf "stepped" GDFlock a where
    jfieldOf object = object.stepped

instance (a ~ (JavaArray (Bird.Bird))) => JavaFieldOf.JFieldOf "birds" GDFlock a where
    jfieldOf object = object.birds

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDFlock
newRecord_ = do
    header_ <- newJavaHeader
    flock <- newIORef javaNull
    stepped <- newIORef javaNull
    birds <- newIORef javaNull
    let this = GDFlock header_ flock stepped birds
    jregisterLevel header_ this
    jregisterMethod header_ "bird" (\() -> bird_impl this)
    jregisterMethod header_ "set" (\() -> set_impl this)
    jregisterMethod header_ "needsConfiguration" (\() -> needsConfiguration_impl this)
    jregisterMethod header_ "initial" (\() -> initial_impl this)
    jregisterMethod header_ "seek" (\() -> seek_j3_impl this)
    jregisterMethod header_ "seek_4" (\() -> seek_j4_impl this)
    jregisterMethod header_ "avoid" (\() -> avoid_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    jregisterMethod header_ "remove" (\() -> remove_impl this)
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    pure this

initFields_ :: GDFlock -> IO ()
initFields_ this = do
    jset this.flock =<< (WeakHashMap.new_)
    jset this.stepped =<< (IdentityHashMap.new_)
    jset this.birds ((jnewArray (0) javaNull))
    pure ()

new_ :: IO GDFlock
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDFlock -> IO ()
init_ this = do
    initFields_ this


bird :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bird.Bird)
bird object_ a1 = jmethod object_ "bird" (\() -> (bird_impl (javaCast object_ :: GDFlock))) () a1

bird_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bird.Bird)
bird_super object_ a1 = (bird_impl (javaCast object_ :: GDFlock)) a1

bird_impl :: GDFlock -> GDGameLayer.GDGameLayer -> IO (Bird.Bird)
bird_impl this layer = do
        (WeakHashMap.containsKey ((jget (this).flock)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            bird <- (Bird.new_)
            hoisted_N70065 <- (GDGameLayer.getXP layer)
            jset (bird).x ((Prelude.fromIntegral hoisted_N70065))
            hoisted_N70118 <- (GDGameLayer.getYP layer)
            jset (bird).y ((Prelude.fromIntegral hoisted_N70118))
            Control.Monad.void (WeakHashMap.put ((jget (this).flock)) layer bird)
        hoisted_N70202 <- (WeakHashMap.get ((jget (this).flock)) layer)
        jpure ((javaCast hoisted_N70202 :: Bird.Bird))


set :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
set object_ a1 a2 a3 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: GDFlock))) () a1 a2 a3

set_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
set_super object_ a1 a2 a3 = (set_impl (javaCast object_ :: GDFlock)) a1 a2 a3

set_impl :: GDFlock -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
set_impl this layer !key !value = do
        bird <- (GDFlock.bird this layer)
        assignedValue <- (GDFlock.settingMask key)
        jset (bird).changed (((jget (bird).changed) Data.Bits..|. assignedValue))
        Control.Monad.void (GDFlock.apply bird key (value))
        pure ()


settingMask :: String -> IO (Int)
settingMask !key = do
    javaCatchReturn $ do
        case key of
            switchValue | switchValue == "MaxSpeed" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (1) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "MaxAcceleration" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (2) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "AlignmentWeight" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (4) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "SeparationWeight" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (8) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "CohesionWeight" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (16) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "AlignmentRadius" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (32) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "SeparationRadius" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (64) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "CohesionRadius" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (128) :: Int32) :: Int) :: Int)
            _ -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)


needsConfiguration :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
needsConfiguration object_ a1 = jmethod object_ "needsConfiguration" (\() -> (needsConfiguration_impl (javaCast object_ :: GDFlock))) () a1

needsConfiguration_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
needsConfiguration_super object_ a1 = (needsConfiguration_impl (javaCast object_ :: GDFlock)) a1

needsConfiguration_impl :: GDFlock -> GDGameLayer.GDGameLayer -> IO (Bool)
needsConfiguration_impl this layer = do
        hoisted_N70898 <- (GDFlock.bird this layer)
        jpure ((Prelude.not (jget (hoisted_N70898).configured)))


initial :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
initial object_ a1 a2 a3 = jmethod object_ "initial" (\() -> (initial_impl (javaCast object_ :: GDFlock))) () a1 a2 a3

initial_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
initial_super object_ a1 a2 a3 = (initial_impl (javaCast object_ :: GDFlock)) a1 a2 a3

initial_impl :: GDFlock -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
initial_impl this layer !key !value = do
        bird <- (GDFlock.bird this layer)
        when ((((jget (bird).changed) Data.Bits..&. (jio (GDFlock.settingMask key)))) == 0) $ do
            Control.Monad.void (GDFlock.apply bird key (value))
        pure ()


apply :: Bird.Bird -> String -> Double -> IO (())
apply bird !key !value = do
        case key of
            switchValue | switchValue == "MaxSpeed" -> do
                jset (bird).speed ((jmax (0 :: Double) (value)))
                pure ()
            switchValue | switchValue == "MaxAcceleration" -> do
                jset (bird).acceleration ((jmax (0 :: Double) (value)))
                pure ()
            switchValue | switchValue == "AlignmentWeight" -> do
                jset (bird).alignment (value)
                pure ()
            switchValue | switchValue == "SeparationWeight" -> do
                jset (bird).separation (value)
                pure ()
            switchValue | switchValue == "CohesionWeight" -> do
                jset (bird).cohesion (value)
                pure ()
            switchValue | switchValue == "AlignmentRadius" -> do
                jset (bird).alignmentRadius ((jmax (0 :: Double) (value)))
                pure ()
            switchValue | switchValue == "SeparationRadius" -> do
                jset (bird).separationRadius ((jmax (0 :: Double) (value)))
                pure ()
            switchValue | switchValue == "CohesionRadius" -> do
                jset (bird).cohesionRadius ((jmax (0 :: Double) (value)))
                pure ()
            _ -> pure ()
        pure ()


seek_j3 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Double -> IO (())
seek_j3 object_ a1 a2 a3 = jmethod object_ "seek" (\() -> (seek_j3_impl (javaCast object_ :: GDFlock))) () a1 a2 a3

seek_j3_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Double -> IO (())
seek_j3_super object_ a1 a2 a3 = (seek_j3_impl (javaCast object_ :: GDFlock)) a1 a2 a3

seek_j3_impl :: GDFlock -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Double -> IO (())
seek_j3_impl this layer target !weight = do
        hoisted_N72044 <- (GDObject.centerX ((jget (target).gdObject)))
        hoisted_N72079 <- (GDObject.centerY ((jget (target).gdObject)))
        Control.Monad.void (GDFlock.seek_j4 this layer (Prelude.fromIntegral hoisted_N72044) (Prelude.fromIntegral hoisted_N72079) (weight))
        pure ()


seek_j4 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> IO (())
seek_j4 object_ a1 a2 a3 a4 = jmethod object_ "seek_4" (\() -> (seek_j4_impl (javaCast object_ :: GDFlock))) () a1 a2 a3 a4

seek_j4_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> IO (())
seek_j4_super object_ a1 a2 a3 a4 = (seek_j4_impl (javaCast object_ :: GDFlock)) a1 a2 a3 a4

seek_j4_impl :: GDFlock -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> IO (())
seek_j4_impl this layer !x !y !weight = do
        hoisted_N72228 <- (GDFlock.bird this layer)
        hoisted_N72275 <- (GDObject.centerX ((jget (layer).gdObject)))
        hoisted_N72327 <- (GDObject.centerY ((jget (layer).gdObject)))
        Control.Monad.void (Bird.point hoisted_N72228 (x - ((Prelude.fromIntegral hoisted_N72275))) (y - ((Prelude.fromIntegral hoisted_N72327))) weight)
        pure ()

-- The Java overloads of seek by their parameter count
class JArity_GDFlock_seek f_ where
    seek :: f_
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (GDGameLayer.GDGameLayer), a3 ~ (Double), r_ ~ (())) => JArity_GDFlock_seek (this_ -> a1 -> a2 -> a3 -> IO r_) where
    seek = seek_j3
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (Double), a3 ~ (Double), a4 ~ (Double), r_ ~ (())) => JArity_GDFlock_seek (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    seek = seek_j4


avoid :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> IO (())
avoid object_ a1 a2 a3 a4 a5 = jmethod object_ "avoid" (\() -> (avoid_impl (javaCast object_ :: GDFlock))) () a1 a2 a3 a4 a5

avoid_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> IO (())
avoid_super object_ a1 a2 a3 a4 a5 = (avoid_impl (javaCast object_ :: GDFlock)) a1 a2 a3 a4 a5

avoid_impl :: GDFlock -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> IO (())
avoid_impl this layer !x !y !radius !weight = do
    javaCatchReturn $ do
        bird <- (GDFlock.bird this layer)
        speed <- jpure ((jhypot (jget (bird).vx) (jget (bird).vy)))
        when ((speed == ((0 :: Double))) || (radius <= ((0 :: Double)))) $ do
            javaReturn (())
        hoisted_N72737 <- (GDObject.centerX ((jget (layer).gdObject)))
        dx <- jpure ((x - ((Prelude.fromIntegral hoisted_N72737))))
        hoisted_N72819 <- (GDObject.centerY ((jget (layer).gdObject)))
        dy <- jpure ((y - ((Prelude.fromIntegral hoisted_N72819))))
        distance <- jpure ((((((jget (bird).vy) * dx) - ((jget (bird).vx) * dy))) / speed))
        if ((distance > ((0 :: Double))) && (distance < radius)) then do
            Control.Monad.void (Bird.point bird (Prelude.negate dy) dx weight)
        else when ((distance < ((0 :: Double))) && (distance > (Prelude.negate radius))) $ do
            Control.Monad.void (Bird.point bird dy (Prelude.negate dx) weight)
    pure ()


-- throws Exception
step :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int64 -> Int64 -> Bool -> IO (())
step object_ a1 a2 a3 a4 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDFlock))) () a1 a2 a3 a4

step_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int64 -> Int64 -> Bool -> IO (())
step_super object_ a1 a2 a3 a4 = (step_impl (javaCast object_ :: GDFlock)) a1 a2 a3 a4

step_impl :: GDFlock -> BasicArrayList.BasicArrayList -> Int64 -> Int64 -> Bool -> IO (())
step_impl this layers !frame !elapsed !rotate = do
    javaCatchReturn $ do
        (IdentityHashMap.containsKey ((jget (this).stepped)) layers) >>= \javaGuardValue_ -> when (javaGuardValue_ && (((javaCast (jio (IdentityHashMap.get ((jget (this).stepped)) layers)) :: Int64)) == frame)) $ do
            javaReturn (())
        Control.Monad.void (IdentityHashMap.put ((jget (this).stepped)) layers (Prelude.fromIntegral frame :: Int64))
        size <- (BasicArrayList.size layers)
        when ((jlength (jget (this).birds)) < size) $ do
            jset (this).birds ((jnewArray (size) javaNull))
        forM_ [0 .. size - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N73749 <- (BasicArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N73749 :: GDGameLayer.GDGameLayer))
            bird <- (GDFlock.bird this layer)
            when (((Prelude.fromIntegral (jio (GDGameLayer.getXP layer)))) /= (jroundd (jget (bird).x))) $ do
                hoisted_N73975 <- (GDGameLayer.getXP layer)
                jset (bird).x ((Prelude.fromIntegral hoisted_N73975))
            when (((Prelude.fromIntegral (jio (GDGameLayer.getYP layer)))) /= (jroundd (jget (bird).y))) $ do
                hoisted_N74110 <- (GDGameLayer.getYP layer)
                jset (bird).y ((Prelude.fromIntegral hoisted_N74110))
            jset (bird).rotate (rotate)
            jset (bird).configured (True)
            jsetIndex ((jget (this).birds)) (i) (bird)
        forM_ [0 .. size - 1] $ \i -> javaIteration (pure ()) $ do
            Control.Monad.void (Bird.steer ((jindex ((jget (this).birds)) (i))) (jget (this).birds) size)
        seconds <- jpure ((((Prelude.fromIntegral (jmax (0 :: Int64) (elapsed)))) * 0.001))
        forM_ [0 .. size - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N74598 <- jpure ((jget (this).birds))
            hoisted_N74622 <- (BasicArrayList.get layers i)
            Control.Monad.void (Bird.move ((jindex hoisted_N74598 (i))) (javaCast hoisted_N74622 :: GDGameLayer.GDGameLayer) seconds)
    pure ()


remove :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
remove object_ a1 = jmethod object_ "remove" (\() -> (remove_impl (javaCast object_ :: GDFlock))) () a1

remove_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
remove_super object_ a1 = (remove_impl (javaCast object_ :: GDFlock)) a1

remove_impl :: GDFlock -> GDGameLayer.GDGameLayer -> IO (())
remove_impl this layer = do
        Control.Monad.void (WeakHashMap.remove ((jget (this).flock)) layer)
        pure ()


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: GDFlock))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: GDFlock))

clear_impl :: GDFlock -> IO (())
clear_impl this = do
        Control.Monad.void (WeakHashMap.clear ((jget (this).flock)))
        Control.Monad.void (IdentityHashMap.clear ((jget (this).stepped)))
        jset (this).birds ((jnewArray (0) javaNull))
        pure ()

-- Java nested class Bird: move it to its own module Bird

