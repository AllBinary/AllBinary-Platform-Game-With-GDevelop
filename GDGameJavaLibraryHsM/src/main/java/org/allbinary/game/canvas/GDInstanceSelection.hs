{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDInstanceSelection where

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
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified Random -- java.util.Random
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data GDInstanceSelection = GDInstanceSelection
    { header_ :: JavaHeader
    , members :: IORef (IdentityHashMap.IdentityHashMap)
    }

instance JavaNull GDInstanceSelection where
    javaNull = javaNullRecord "GDInstanceSelection"

instance JavaEquals GDInstanceSelection where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDInstanceSelection where
    (==) = jrecordEquals

instance JavaObjectClass GDInstanceSelection where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDInstanceSelection"

instance (a ~ (IdentityHashMap.IdentityHashMap)) => JavaFieldOf.JFieldOf "members" GDInstanceSelection a where
    jfieldOf object = object.members

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDInstanceSelection
newRecord_ = do
    header_ <- newJavaHeader
    members <- newIORef javaNull
    let this = GDInstanceSelection header_ members
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "include" (\() -> include_impl this)
    jregisterMethod header_ "includes" (\() -> includes_impl this)
    jregisterMethod header_ "consider" (\() -> consider_impl this)
    jregisterMethod header_ "restrict" (\() -> restrict_impl this)
    jregisterMethod header_ "choose" (\() -> choose_impl this)
    jregisterMethod header_ "facing" (\() -> facing_impl this)
    pure this

initFields_ :: GDInstanceSelection -> IO ()
initFields_ this = do
    jset this.members =<< (IdentityHashMap.new_)
    pure ()

new_ :: IO GDInstanceSelection
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDInstanceSelection -> IO ()
init_ this = do
    initFields_ this


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDInstanceSelection))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDInstanceSelection))

reset_impl :: GDInstanceSelection -> IO (())
reset_impl this = do
        Control.Monad.void (IdentityHashMap.clear ((jget (this).members)))
        pure ()


include :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
include object_ a1 = jmethod object_ "include" (\() -> (include_impl (javaCast object_ :: GDInstanceSelection))) () a1

include_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
include_super object_ a1 = (include_impl (javaCast object_ :: GDInstanceSelection)) a1

include_impl :: GDInstanceSelection -> GDGameLayer.GDGameLayer -> IO (())
include_impl this layer = do
        Control.Monad.void (IdentityHashMap.put ((jget (this).members)) layer (True))
        pure ()


includes :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
includes object_ a1 = jmethod object_ "includes" (\() -> (includes_impl (javaCast object_ :: GDInstanceSelection))) () a1

includes_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
includes_super object_ a1 = (includes_impl (javaCast object_ :: GDInstanceSelection)) a1

includes_impl :: GDInstanceSelection -> GDGameLayer.GDGameLayer -> IO (Bool)
includes_impl this layer = do
        hoisted_N65967 <- (IdentityHashMap.get ((jget (this).members)) layer)
        jpure ((True == (javaCast hoisted_N65967 :: Bool)))


consider :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
consider object_ a1 = jmethod object_ "consider" (\() -> (consider_impl (javaCast object_ :: GDInstanceSelection))) () a1

consider_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
consider_super object_ a1 = (consider_impl (javaCast object_ :: GDInstanceSelection)) a1

consider_impl :: GDInstanceSelection -> GDGameLayer.GDGameLayer -> IO (())
consider_impl this layer = do
        (IdentityHashMap.containsKey ((jget (this).members)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (IdentityHashMap.put ((jget (this).members)) layer (False))
        pure ()


restrict :: (JavaObjectClass this_) => this_ -> ArrayList.ArrayList -> IO (())
restrict object_ a1 = jmethod object_ "restrict" (\() -> (restrict_impl (javaCast object_ :: GDInstanceSelection))) () a1

restrict_super :: (JavaObjectClass this_) => this_ -> ArrayList.ArrayList -> IO (())
restrict_super object_ a1 = (restrict_impl (javaCast object_ :: GDInstanceSelection)) a1

restrict_impl :: GDInstanceSelection -> ArrayList.ArrayList -> IO (())
restrict_impl this layers = do
        forM_ [(jint ((jio (ArrayList.size layers)) - 1)), (jint ((jio (ArrayList.size layers)) - 1)) + (-1) .. 0] $ \i -> javaIteration (pure ()) $ do
            hoisted_N66250 <- (ArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N66250 :: GDGameLayer.GDGameLayer))
            when (False == (javaCast (jio (IdentityHashMap.get ((jget (this).members)) layer)) :: Bool)) $ do
                Control.Monad.void (ArrayList.remove layers i)
        pure ()


-- throws Exception
choose :: (JavaObjectClass this_) => this_ -> ArrayList.ArrayList -> Random.Random -> IO (Bool)
choose object_ a1 a2 = jmethod object_ "choose" (\() -> (choose_impl (javaCast object_ :: GDInstanceSelection))) () a1 a2

choose_super :: (JavaObjectClass this_) => this_ -> ArrayList.ArrayList -> Random.Random -> IO (Bool)
choose_super object_ a1 a2 = (choose_impl (javaCast object_ :: GDInstanceSelection)) a1 a2

choose_impl :: GDInstanceSelection -> ArrayList.ArrayList -> Random.Random -> IO (Bool)
choose_impl this layers random = do
    javaCatchReturn $ do
        live <- newIORef =<< jpure (0 :: Int)
        jpure (layers) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            Control.Monad.void (GDInstanceSelection.consider this (jget layer))
            (GDGameLayer.isDestroyed ((jget layer))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                jset live (jint ((jget live) + 1))
        readIORef live >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn (False :: Bool)
        index <- newIORef =<< (Random.nextInt random (jget live))
        jpure (layers) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            when ((Prelude.not (jio (GDGameLayer.isDestroyed ((jget layer))))) && ((jpostIncrement index (jint . Prelude.subtract 1)) == 0)) $ do
                Control.Monad.void (GDInstanceSelection.include this (jget layer))
                javaReturn (True :: Bool)
        jpure (False)


-- throws Exception
facing :: (JavaObjectClass this_) => this_ -> ArrayList.ArrayList -> ArrayList.ArrayList -> Double -> Bool -> IO (Bool)
facing object_ a1 a2 a3 a4 = jmethod object_ "facing" (\() -> (facing_impl (javaCast object_ :: GDInstanceSelection))) () a1 a2 a3 a4

facing_super :: (JavaObjectClass this_) => this_ -> ArrayList.ArrayList -> ArrayList.ArrayList -> Double -> Bool -> IO (Bool)
facing_super object_ a1 a2 a3 a4 = (facing_impl (javaCast object_ :: GDInstanceSelection)) a1 a2 a3 a4

facing_impl :: GDInstanceSelection -> ArrayList.ArrayList -> ArrayList.ArrayList -> Double -> Bool -> IO (Bool)
facing_impl this subjects targets !tolerance !inverted = do
        matched <- newIORef =<< jpure (False :: Bool)
        when (Prelude.not inverted) $ do
            jpure (targets) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
                Control.Monad.void (GDInstanceSelection.consider this (jget layer))
        jpure (subjects) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \first -> javaIteration (pure ()) $ do
            Control.Monad.void (GDInstanceSelection.consider this (jget first))
            (GDGameLayer.isDestroyed ((jget first))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            subject <- jpure ((jget ((jget first)).gdObject))
            hoisted_N67381 <- (GDObject.x subject)
            x <- jpure ((((Prelude.fromIntegral hoisted_N67381)) + (((Prelude.fromIntegral (jget (subject).width))) * 0.5)))
            hoisted_N67481 <- (GDObject.y subject)
            y <- jpure ((((Prelude.fromIntegral hoisted_N67481)) + (((Prelude.fromIntegral (jget (subject).height))) * 0.5)))
            any <- newIORef =<< jpure (False :: Bool)
            jpure (targets) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \second -> javaIteration (pure ()) $ do
                when (((jget first) == (jget second)) || (jio (GDGameLayer.isDestroyed ((jget second))))) $ do
                    throwIO JavaContinue
                target <- jpure ((jget ((jget second)).gdObject))
                hoisted_N67742 <- (GDObject.x target)
                dx <- jpure (((((Prelude.fromIntegral hoisted_N67742)) + (((Prelude.fromIntegral (jget (target).width))) * 0.5)) - x))
                hoisted_N67857 <- (GDObject.y target)
                dy <- jpure (((((Prelude.fromIntegral hoisted_N67857)) + (((Prelude.fromIntegral (jget (target).height))) * 0.5)) - y))
                angle <- jpure (((Prelude.atan2 (dy) (dx)) * 180 / pi))
                hoisted_N68073 <- (GDObject.angle_j0 subject)
                delta <- jpure ((jieeeRemainder (((Prelude.fromIntegral hoisted_N68073)) - angle) (360.0)))
                when ((Prelude.abs delta) <= (tolerance * 0.5)) $ do
                    jset any (True)
                    when (Prelude.not inverted) $ do
                        Control.Monad.void (GDInstanceSelection.include this (jget second))
            readIORef any >>= \javaGuardValue_ -> when (javaGuardValue_ /= inverted) $ do
                Control.Monad.void (GDInstanceSelection.include this (jget first))
                jset matched (True)
        jpure ((jget matched))


