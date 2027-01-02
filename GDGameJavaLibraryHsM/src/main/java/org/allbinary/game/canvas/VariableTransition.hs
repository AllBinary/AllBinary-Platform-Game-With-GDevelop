{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module VariableTransition (module VariableTransition, module Transition) where

import Transition hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, apply, apply_super, apply_impl, variables, path, initial, target)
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
import qualified GDInstructionVariables -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashSet -- java.util.HashSet
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified Transition

default (Int, Int64, Double)

data VariableTransition = VariableTransition
    { header_ :: JavaHeader
    , base :: Transition.Transition
    , variables :: IORef (GDInstructionVariables.GDInstructionVariables)
    , path :: IORef (String)
    , initial :: IORef (Double)
    , target :: IORef (Double)
    }

instance JavaNull VariableTransition where
    javaNull = javaNullRecord "VariableTransition"

instance JavaEquals VariableTransition where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq VariableTransition where
    (==) = jrecordEquals

instance JavaObjectClass VariableTransition where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.VariableTransition"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Transition.Transition) a => JavaFieldOf.JFieldOf n VariableTransition a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDInstructionVariables.GDInstructionVariables)) => JavaFieldOf.JFieldOf "variables" VariableTransition a where
    jfieldOf object = object.variables

instance (a ~ (String)) => JavaFieldOf.JFieldOf "path" VariableTransition a where
    jfieldOf object = object.path

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "initial" VariableTransition a where
    jfieldOf object = object.initial

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "target" VariableTransition a where
    jfieldOf object = object.target

newRecord_ :: IO VariableTransition
newRecord_ = do
    base <- Transition.newRecord_
    let header_ = base.header_
    variables <- newIORef javaNull
    path <- newIORef ""
    initial <- newIORef 0.0
    target <- newIORef 0.0
    let this = VariableTransition header_ base variables path initial target
    jregisterLevel header_ this
    jregisterMethod header_ "apply" (\() -> apply_impl this)
    pure this

initFields_ :: VariableTransition -> IO ()
initFields_ this = do
    pure ()

new_9 :: GDGameLayer.GDGameLayer -> String -> String -> GDInstructionVariables.GDInstructionVariables -> Double -> String -> Int64 -> Int64 -> Bool -> IO VariableTransition
new_9 layer name path variables target easing start duration destroy = do
    this <- newRecord_
    init_9 this layer name path variables target easing start duration destroy
    pure this

init_9 :: VariableTransition -> GDGameLayer.GDGameLayer -> String -> String -> GDInstructionVariables.GDInstructionVariables -> Double -> String -> Int64 -> Int64 -> Bool -> IO ()
init_9 this layer name path variables target easing start duration destroy = do
        Transition.init_8 this.base (layer) (name) (True) (Prelude.fromIntegral (jio (GDGameLayer.getXP layer))) (easing) (start) (duration) (destroy)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).variables (variables)
        jset (this).path (jforceString (path))
        jset (this).target (target)
        value <- (GDInstructionVariables.get variables (jget (this).base.owner) path)
        jset (this).initial ((if (javaInstanceOf value "Number") then (jio (Number.doubleValue (((javaCast value :: Number.Number))))) else 0.0))
        pure ()


-- throws Exception
apply :: (JavaObjectClass this_) => this_ -> Double -> IO (())
apply object_ a1 = jmethod object_ "apply" (\() -> (apply_impl (javaCast object_ :: VariableTransition))) () a1

apply_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
apply_super object_ a1 = (apply_impl (javaCast object_ :: VariableTransition)) a1

apply_impl :: VariableTransition -> Double -> IO (())
apply_impl this !progress = do
        hoisted_N66483 <- jpure ((jget (this).base.owner))
        hoisted_N66498 <- jpure ((jget (this).path))
        Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) hoisted_N66483 hoisted_N66498 (Prelude.realToFrac (if (progress == 1.0) then (jget (this).target) else ((jget (this).initial) + ((((jget (this).target) - (jget (this).initial))) * progress))) :: Double))
        pure ()


