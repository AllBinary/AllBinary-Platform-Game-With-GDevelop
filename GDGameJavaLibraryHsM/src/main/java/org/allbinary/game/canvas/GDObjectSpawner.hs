{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDObjectSpawner where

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
import qualified GDExtensionObjectList -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDObjectSpawner = GDObjectSpawner
    { header_ :: JavaHeader
    , children :: IORef (ArrayList.ArrayList)
    , maximum :: IORef (Int)
    , offsetX :: IORef (Int)
    , offsetY :: IORef (Int)
    , last :: IORef (Int64)
    , full :: IORef (Bool)
    , unlimited :: IORef (Bool)
    , capacity :: IORef (Int)
    , period :: IORef (Double)
    , spawned :: IORef (Bool)
    }

instance JavaNull GDObjectSpawner where
    javaNull = javaNullRecord "GDObjectSpawner"

instance JavaEquals GDObjectSpawner where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDObjectSpawner where
    (==) = jrecordEquals

instance JavaObjectClass GDObjectSpawner where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDObjectSpawner"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "children" GDObjectSpawner a where
    jfieldOf object = object.children

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "maximum" GDObjectSpawner a where
    jfieldOf object = object.maximum

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "offsetX" GDObjectSpawner a where
    jfieldOf object = object.offsetX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "offsetY" GDObjectSpawner a where
    jfieldOf object = object.offsetY

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "last" GDObjectSpawner a where
    jfieldOf object = object.last

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "full" GDObjectSpawner a where
    jfieldOf object = object.full

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "unlimited" GDObjectSpawner a where
    jfieldOf object = object.unlimited

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "capacity" GDObjectSpawner a where
    jfieldOf object = object.capacity

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "period" GDObjectSpawner a where
    jfieldOf object = object.period

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "spawned" GDObjectSpawner a where
    jfieldOf object = object.spawned

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDObjectSpawner
newRecord_ = do
    header_ <- newJavaHeader
    children <- newIORef javaNull
    maximum <- newIORef 0
    offsetX <- newIORef 0
    offsetY <- newIORef 0
    last <- newIORef 0
    full <- newIORef False
    unlimited <- newIORef False
    capacity <- newIORef 0
    period <- newIORef 0.0
    spawned <- newIORef False
    let this = GDObjectSpawner header_ children maximum offsetX offsetY last full unlimited capacity period spawned
    jregisterLevel header_ this
    jregisterMethod header_ "configure" (\() -> configure_impl this)
    jregisterMethod header_ "capacity" (\() -> capacity_Method_impl this)
    jregisterMethod header_ "period" (\() -> period_Method_impl this)
    jregisterMethod header_ "active" (\() -> active_impl this)
    jregisterMethod header_ "spawn" (\() -> spawn_impl this)
    pure this

initFields_ :: GDObjectSpawner -> IO ()
initFields_ this = do
    jset this.children =<< (ArrayList.new_)
    pure ()

new_ :: IO GDObjectSpawner
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDObjectSpawner -> IO ()
init_ this = do
    initFields_ this


configure :: (JavaObjectClass this_) => this_ -> Double -> Int -> Int -> Int -> Int -> Bool -> IO (())
configure object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "configure" (\() -> (configure_impl (javaCast object_ :: GDObjectSpawner))) () a1 a2 a3 a4 a5 a6

configure_super :: (JavaObjectClass this_) => this_ -> Double -> Int -> Int -> Int -> Int -> Bool -> IO (())
configure_super object_ a1 a2 a3 a4 a5 a6 = (configure_impl (javaCast object_ :: GDObjectSpawner)) a1 a2 a3 a4 a5 a6

configure_impl :: GDObjectSpawner -> Double -> Int -> Int -> Int -> Int -> Bool -> IO (())
configure_impl this !period !capacity !maximum !offsetX !offsetY !unlimited = do
        jset (this).period (period)
        jset (this).capacity (capacity)
        jset (this).maximum (maximum)
        jset (this).offsetX (offsetX)
        jset (this).offsetY (offsetY)
        jset (this).unlimited (unlimited)
        pure ()


capacity_Method :: (JavaObjectClass this_) => this_ -> IO (Int)
capacity_Method object_ = jmethod object_ "capacity" (\() -> (capacity_Method_impl (javaCast object_ :: GDObjectSpawner))) ()

capacity_Method_super :: (JavaObjectClass this_) => this_ -> IO (Int)
capacity_Method_super object_ = (capacity_Method_impl (javaCast object_ :: GDObjectSpawner))

capacity_Method_impl :: GDObjectSpawner -> IO (Int)
capacity_Method_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).capacity)) :: Int32) :: Int))


period_Method :: (JavaObjectClass this_) => this_ -> IO (Double)
period_Method object_ = jmethod object_ "period" (\() -> (period_Method_impl (javaCast object_ :: GDObjectSpawner))) ()

period_Method_super :: (JavaObjectClass this_) => this_ -> IO (Double)
period_Method_super object_ = (period_Method_impl (javaCast object_ :: GDObjectSpawner))

period_Method_impl :: GDObjectSpawner -> IO (Double)
period_Method_impl this = do
        jpure ((jget (this).period))


active :: (JavaObjectClass this_) => this_ -> IO (Int)
active object_ = jmethod object_ "active" (\() -> (active_impl (javaCast object_ :: GDObjectSpawner))) ()

active_super :: (JavaObjectClass this_) => this_ -> IO (Int)
active_super object_ = (active_impl (javaCast object_ :: GDObjectSpawner))

active_impl :: GDObjectSpawner -> IO (Int)
active_impl this = do
        (ArrayList.size ((jget (this).children)))


-- throws Exception
spawn :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> GDExtensionObjectList.GDExtensionObjectList -> IO (())
spawn object_ a1 a2 a3 = jmethod object_ "spawn" (\() -> (spawn_impl (javaCast object_ :: GDObjectSpawner))) () a1 a2 a3

spawn_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> GDExtensionObjectList.GDExtensionObjectList -> IO (())
spawn_super object_ a1 a2 a3 = (spawn_impl (javaCast object_ :: GDObjectSpawner)) a1 a2 a3

spawn_impl :: GDObjectSpawner -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> GDExtensionObjectList.GDExtensionObjectList -> IO (())
spawn_impl this state owner target = do
    javaCatchReturn $ do
        jset (this).spawned (False)
        now <- (GDInstructionState.sceneTime state)
        forM_ [(jint ((jio (ArrayList.size ((jget (this).children)))) - 1)), (jint ((jio (ArrayList.size ((jget (this).children)))) - 1)) + (-1) .. 0] $ \i -> javaIteration (pure ()) $ do
            hoisted_N66529 <- (ArrayList.get ((jget (this).children)) i)
            child <- jpure ((javaCast hoisted_N66529 :: GDGameLayer.GDGameLayer))
            (GDGameLayer.isDestroyed child) >>= \javaGuardValue_ -> when (javaGuardValue_ || (Prelude.not (jio (BasicArrayList.contains ((jget (target).instances)) child)))) $ do
                Control.Monad.void (ArrayList.remove ((jget (this).children)) i)
        when (((jget (this).maximum) > 0) && ((jio (ArrayList.size ((jget (this).children)))) >= (jget (this).maximum))) $ do
            jset (this).full (True)
            javaReturn (())
        readIORef (this).full >>= \javaGuardValue_ -> when (javaGuardValue_ || (now < (jget (this).last))) $ do
            jset (this).last (now)
            jset (this).full (False)
        when ((((Prelude.not (jget (this).unlimited)) && ((jget (this).capacity) <= 0))) || (((Prelude.fromIntegral (now - (jget (this).last)))) <= (((1000 :: Double)) * (jget (this).period)))) $ do
            javaReturn (())
        hoisted_N67271 <- (GDObject.boundingBoxCenterX ((jget (owner).gdObject)))
        hoisted_N67301 <- jpure ((jget (this).offsetX))
        hoisted_N67322 <- (GDObject.boundingBoxCenterY ((jget (owner).gdObject)))
        child <- (GDExtensionObjectList.create target state (jint (hoisted_N67271 + hoisted_N67301)) (jint (hoisted_N67322 + (jget (this).offsetY))) (jget ((jget (owner).gdObject)).gdLayerName))
        Control.Monad.void (BasicArrayList.add ((jget (child).linkedGDGameLayerList)) owner)
        Control.Monad.void (BasicArrayList.add ((jget (owner).linkedGDGameLayerList)) child)
        Control.Monad.void (ArrayList.add ((jget (this).children)) child)
        readIORef (this).unlimited >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (this).capacity (jint ((jget (this).capacity) - 1))
        jset (this).last (now)
        jset (this).spawned (True)
    pure ()


