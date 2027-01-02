{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module SceneTransition where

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
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified GDPositionTweens -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashSet -- java.util.HashSet
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data SceneTransition = SceneTransition
    { header_ :: JavaHeader
    , scene :: IORef (GDSceneGlobals.GDSceneGlobals)
    , variables :: IORef (GDInstructionVariables.GDInstructionVariables)
    , name :: IORef (String)
    , path :: IORef (String)
    , easing :: IORef (String)
    , initial :: IORef (Double)
    , target :: IORef (Double)
    , start :: IORef (Int64)
    , duration :: IORef (Int64)
    }

instance JavaNull SceneTransition where
    javaNull = javaNullRecord "SceneTransition"

instance JavaEquals SceneTransition where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SceneTransition where
    (==) = jrecordEquals

instance JavaObjectClass SceneTransition where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.SceneTransition"

instance (a ~ (GDSceneGlobals.GDSceneGlobals)) => JavaFieldOf.JFieldOf "scene" SceneTransition a where
    jfieldOf object = object.scene

instance (a ~ (GDInstructionVariables.GDInstructionVariables)) => JavaFieldOf.JFieldOf "variables" SceneTransition a where
    jfieldOf object = object.variables

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" SceneTransition a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "path" SceneTransition a where
    jfieldOf object = object.path

instance (a ~ (String)) => JavaFieldOf.JFieldOf "easing" SceneTransition a where
    jfieldOf object = object.easing

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "initial" SceneTransition a where
    jfieldOf object = object.initial

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "target" SceneTransition a where
    jfieldOf object = object.target

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "start" SceneTransition a where
    jfieldOf object = object.start

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "duration" SceneTransition a where
    jfieldOf object = object.duration

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO SceneTransition
newRecord_ = do
    header_ <- newJavaHeader
    scene <- newIORef javaNull
    variables <- newIORef javaNull
    name <- newIORef ""
    path <- newIORef ""
    easing <- newIORef ""
    initial <- newIORef 0.0
    target <- newIORef 0.0
    start <- newIORef 0
    duration <- newIORef 0
    let this = SceneTransition header_ scene variables name path easing initial target start duration
    jregisterLevel header_ this
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: SceneTransition -> IO ()
initFields_ this = do
    pure ()

new_8 :: GDSceneGlobals.GDSceneGlobals -> GDInstructionVariables.GDInstructionVariables -> String -> String -> Double -> String -> Int64 -> Int64 -> IO SceneTransition
new_8 scene variables name path target easing start duration = do
    this <- newRecord_
    init_8 this scene variables name path target easing start duration
    pure this

init_8 :: SceneTransition -> GDSceneGlobals.GDSceneGlobals -> GDInstructionVariables.GDInstructionVariables -> String -> String -> Double -> String -> Int64 -> Int64 -> IO ()
init_8 this scene variables name path target easing start duration = do
        initFields_ this
        jset (this).scene (scene)
        jset (this).variables (variables)
        jset (this).name (jforceString (name))
        jset (this).path (jforceString (path))
        jset (this).target (target)
        jset (this).easing (jforceString (easing))
        jset (this).start (start)
        jset (this).duration (duration)
        value <- (GDInstructionVariables.get variables scene path)
        jset (this).initial ((if (javaInstanceOf value "Number") then (jio (Number.doubleValue (((javaCast value :: Number.Number))))) else (0 :: Double)))
        pure ()


-- throws Exception
update :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
update object_ a1 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: SceneTransition))) () a1

update_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
update_super object_ a1 = (update_impl (javaCast object_ :: SceneTransition)) a1

update_impl :: SceneTransition -> Int64 -> IO (Bool)
update_impl this !now = do
        hoisted_N66699 <- jpure ((jget (this).duration))
        t <- jpure ((if (hoisted_N66699 <= ((0 :: Int64))) then (1 :: Double) else (jmin (1 :: Double) (jmax (0 :: Double) (((Prelude.fromIntegral ((now - (jget (this).start))))) / (Prelude.fromIntegral (jget (this).duration)))))))
        value <- jpure ((if (t >= ((1 :: Double))) then (jget (this).target) else ((jget (this).initial) + ((((jget (this).target) - (jget (this).initial))) * (jio (GDPositionTweens.eased (t) (jget (this).easing)))))))
        hoisted_N67096 <- jpure ((jget (this).scene))
        hoisted_N67111 <- jpure ((jget (this).path))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) hoisted_N67096 hoisted_N67111 (Prelude.realToFrac value :: Double))
        jpure ((t >= ((1 :: Double))))


