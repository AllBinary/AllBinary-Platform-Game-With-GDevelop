{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
module GDUtil where

import qualified Prelude
import Prelude hiding (mod, round, round, round)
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
import qualified Any -- same package or java.lang
import qualified GPoint -- same package or java.lang
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper

default (Int, Int64, Double)

data GDUtil = GDUtil
    { header_ :: JavaHeader
    , commonSeps :: IORef (CommonSeps.CommonSeps)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , randomFactory :: IORef (MyRandomFactory.MyRandomFactory)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , globalsGameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , fStringMaker :: IORef (StringMaker.StringMaker)
    }

instance JavaNull GDUtil where
    javaNull = javaNullRecord "GDUtil"

instance JavaEquals GDUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDUtil where
    (==) = jrecordEquals

instance JavaObjectClass GDUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDUtil"

instance (a ~ (CommonSeps.CommonSeps)) => JavaFieldOf.JFieldOf "commonSeps" GDUtil a where
    jfieldOf object = object.commonSeps

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) => JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GDUtil a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (MyRandomFactory.MyRandomFactory)) => JavaFieldOf.JFieldOf "randomFactory" GDUtil a where
    jfieldOf object = object.randomFactory

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) => JavaFieldOf.JFieldOf "gameGlobalsFactory" GDUtil a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) => JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GDUtil a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) => JavaFieldOf.JFieldOf "globalsGameTickTimeDelayHelper" GDUtil a where
    jfieldOf object = object.globalsGameTickTimeDelayHelper

instance (a ~ (StringMaker.StringMaker)) => JavaFieldOf.JFieldOf "fStringMaker" GDUtil a where
    jfieldOf object = object.fStringMaker

instance_ :: GDUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDUtil
newRecord_ = do
    header_ <- newJavaHeader
    commonSeps <- newIORef javaNull
    smallIntegerSingletonFactory <- newIORef javaNull
    randomFactory <- newIORef javaNull
    gameGlobalsFactory <- newIORef javaNull
    gameTickDisplayInfoSingleton <- newIORef javaNull
    globalsGameTickTimeDelayHelper <- newIORef javaNull
    fStringMaker <- newIORef javaNull
    let this = GDUtil header_ commonSeps smallIntegerSingletonFactory randomFactory gameGlobalsFactory gameTickDisplayInfoSingleton globalsGameTickTimeDelayHelper fStringMaker
    jregisterLevel header_ this
    jregisterMethod header_ "timeDelta" (\() -> timeDelta_impl this)
    jregisterMethod header_ "sceneWindowWidth" (\() -> sceneWindowWidth_impl this)
    jregisterMethod header_ "sceneWindowHeight" (\() -> sceneWindowHeight_impl this)
    jregisterMethod header_ "random_overload1" (\() -> random_overload1_impl this)
    jregisterMethod header_ "random_overload2" (\() -> random_overload2_impl this)
    jregisterMethod header_ "randomFloatInRange_overload1" (\() -> randomFloatInRange_overload1_impl this)
    jregisterMethod header_ "randomFloatInRange_overload2" (\() -> randomFloatInRange_overload2_impl this)
    jregisterMethod header_ "variable_overload1" (\() -> variable_overload1_impl this)
    jregisterMethod header_ "variable_overload2" (\() -> variable_overload2_impl this)
    jregisterMethod header_ "variable_overload3" (\() -> variable_overload3_impl this)
    jregisterMethod header_ "variable_overload4" (\() -> variable_overload4_impl this)
    jregisterMethod header_ "variableString_overload1" (\() -> variableString_overload1_impl this)
    jregisterMethod header_ "variableString_overload2" (\() -> variableString_overload2_impl this)
    jregisterMethod header_ "variableString_overload3" (\() -> variableString_overload3_impl this)
    jregisterMethod header_ "variableChildCount_overload1" (\() -> variableChildCount_overload1_impl this)
    jregisterMethod header_ "variableChildCount_overload2" (\() -> variableChildCount_overload2_impl this)
    jregisterMethod header_ "globalVariable_overload1" (\() -> globalVariable_overload1_impl this)
    jregisterMethod header_ "globalVariable_overload2" (\() -> globalVariable_overload2_impl this)
    jregisterMethod header_ "globalVariable_overload3" (\() -> globalVariable_overload3_impl this)
    jregisterMethod header_ "globalVariable_overload4" (\() -> globalVariable_overload4_impl this)
    jregisterMethod header_ "globalVariableString" (\() -> globalVariableString_impl this)
    jregisterMethod header_ "globalVariableChildCount_overload1" (\() -> globalVariableChildCount_overload1_impl this)
    jregisterMethod header_ "globalVariableChildCount_overload2" (\() -> globalVariableChildCount_overload2_impl this)
    jregisterMethod header_ "globalVariableChildCount_overload3" (\() -> globalVariableChildCount_overload3_impl this)
    jregisterMethod header_ "globalVarToJSON_overload1" (\() -> globalVarToJSON_overload1_impl this)
    jregisterMethod header_ "globalVarToJSON_overload2" (\() -> globalVarToJSON_overload2_impl this)
    jregisterMethod header_ "globalVarToJSON_overload3" (\() -> globalVarToJSON_overload3_impl this)
    jregisterMethod header_ "toJSONType" (\() -> toJSONType_impl this)
    jregisterMethod header_ "toJSON_overload1" (\() -> toJSON_overload1_impl this)
    jregisterMethod header_ "toJSON_overload2" (\() -> toJSON_overload2_impl this)
    jregisterMethod header_ "toJSON_overload3" (\() -> toJSON_overload3_impl this)
    jregisterMethod header_ "toJSON_overload4" (\() -> toJSON_overload4_impl this)
    jregisterMethod header_ "sceneInstancesCount" (\() -> sceneInstancesCount_impl this)
    jregisterMethod header_ "mouseX" (\() -> mouseX_j0_impl this)
    jregisterMethod header_ "mouseY" (\() -> mouseY_j0_impl this)
    jregisterMethod header_ "mouseX_2" (\() -> mouseX_j2_impl this)
    jregisterMethod header_ "mouseY_2" (\() -> mouseY_j2_impl this)
    jregisterMethod header_ "cameraX" (\() -> cameraX_impl this)
    jregisterMethod header_ "cameraY" (\() -> cameraY_impl this)
    jregisterMethod header_ "cameraWidth" (\() -> cameraWidth_impl this)
    jregisterMethod header_ "timerElapsedTime" (\() -> timerElapsedTime_impl this)
    jregisterMethod header_ "floor_overload1" (\() -> floor_overload1_impl this)
    jregisterMethod header_ "floor_overload2" (\() -> floor_overload2_impl this)
    jregisterMethod header_ "floor_overload3" (\() -> floor_overload3_impl this)
    jregisterMethod header_ "mod" (\() -> mod_impl this)
    jregisterMethod header_ "round_overload1" (\() -> round_overload1_impl this)
    jregisterMethod header_ "round_overload2" (\() -> round_overload2_impl this)
    jregisterMethod header_ "round_overload3" (\() -> round_overload3_impl this)
    jregisterMethod header_ "abs_overload1" (\() -> abs_overload1_impl this)
    jregisterMethod header_ "abs_overload2" (\() -> abs_overload2_impl this)
    jregisterMethod header_ "log2" (\() -> log2_impl this)
    jregisterMethod header_ "sin" (\() -> sin_impl this)
    jregisterMethod header_ "cos" (\() -> cos_impl this)
    jregisterMethod header_ "min" (\() -> min_impl this)
    jregisterMethod header_ "max" (\() -> max_impl this)
    jregisterMethod header_ "ceil" (\() -> ceil_impl this)
    jregisterMethod header_ "toRad" (\() -> toRad_impl this)
    jregisterMethod header_ "timeFromStart" (\() -> timeFromStart_impl this)
    jregisterMethod header_ "newLine" (\() -> newLine_impl this)
    jregisterMethod header_ "lastTouchId" (\() -> lastTouchId_impl this)
    jregisterMethod header_ "lastEndedTouchId" (\() -> lastEndedTouchId_impl this)
    jregisterMethod header_ "touchX" (\() -> touchX_impl this)
    jregisterMethod header_ "touchY" (\() -> touchY_impl this)
    jregisterMethod header_ "toNumber" (\() -> toNumber_impl this)
    jregisterMethod header_ "strLength" (\() -> strLength_impl this)
    jregisterMethod header_ "strFind" (\() -> strFind_impl this)
    jregisterMethod header_ "strReplaceAll" (\() -> strReplaceAll_impl this)
    jregisterMethod header_ "subStr" (\() -> subStr_impl this)
    jregisterMethod header_ "toString_overload1" (\() -> toString_overload1_impl this)
    jregisterMethod header_ "toString_overload2" (\() -> toString_overload2_impl this)
    jregisterMethod header_ "toString_overload3" (\() -> toString_overload3_impl this)
    jregisterMethod header_ "largeNumberToString_overload1" (\() -> largeNumberToString_overload1_impl this)
    jregisterMethod header_ "largeNumberToString_overload2" (\() -> largeNumberToString_overload2_impl this)
    jregisterMethod header_ "toString_overload4" (\() -> toString_overload4_impl this)
    jregisterMethod header_ "toNotString" (\() -> toNotString_impl this)
    pure this

initFields_ :: GDUtil -> IO ()
initFields_ this = do
    jset this.commonSeps =<< (CommonSeps.getInstance)
    jset this.smallIntegerSingletonFactory =<< (SmallIntegerSingletonFactory.getInstance)
    jset this.randomFactory =<< (MyRandomFactory.getInstance)
    jset this.gameGlobalsFactory =<< (GameGlobalsFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =<< (GameTickDisplayInfoSingleton.getInstance)
    jset this.globalsGameTickTimeDelayHelper =<< (GameTickTimeDelayHelper.new_1 (jio jcurrentTimeMillis))
    jset this.fStringMaker =<< (StringMaker.new_)
    pure ()

new_ :: IO GDUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDUtil -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDUtil)
getInstance = do
        jpure (GDUtil.instance_)


timeDelta :: (JavaObjectClass this_) => this_ -> IO (Double)
timeDelta object_ = jmethod object_ "timeDelta" (\() -> (timeDelta_impl (javaCast object_ :: GDUtil))) ()

timeDelta_super :: (JavaObjectClass this_) => this_ -> IO (Double)
timeDelta_super object_ = (timeDelta_impl (javaCast object_ :: GDUtil))

timeDelta_impl :: GDUtil -> IO (Double)
timeDelta_impl this = do
        jpure (((Prelude.fromIntegral (jget ((jget (this).globalsGameTickTimeDelayHelper)).timeDelta)) * 0.001))


sceneWindowWidth :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowWidth object_ = jmethod object_ "sceneWindowWidth" (\() -> (sceneWindowWidth_impl (javaCast object_ :: GDUtil))) ()

sceneWindowWidth_super :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowWidth_super object_ = (sceneWindowWidth_impl (javaCast object_ :: GDUtil))

sceneWindowWidth_impl :: GDUtil -> IO (Int)
sceneWindowWidth_impl this = do
        (GameTickDisplayInfoSingleton.getLastWidth ((jget (this).gameTickDisplayInfoSingleton)))


sceneWindowHeight :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowHeight object_ = jmethod object_ "sceneWindowHeight" (\() -> (sceneWindowHeight_impl (javaCast object_ :: GDUtil))) ()

sceneWindowHeight_super :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowHeight_super object_ = (sceneWindowHeight_impl (javaCast object_ :: GDUtil))

sceneWindowHeight_impl :: GDUtil -> IO (Int)
sceneWindowHeight_impl this = do
        (GameTickDisplayInfoSingleton.getLastHeight ((jget (this).gameTickDisplayInfoSingleton)))


-- Java overloads of Random: calls the overload for the types of the arguments
random :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
random this a1
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (random_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Double) = fmap jtoObject (random_overload2 this (javaCast a1 :: Double))
    | jisWidenedArgument a1 (javaNull :: Double) = fmap jtoObject (random_overload2 this (jwidenArgument a1 :: Double))
    | otherwise = fmap jtoObject (random_overload2 this (javaCast a1 :: Double))

random_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
random_overload1 object_ a1 = jmethod object_ "random_overload1" (\() -> (random_overload1_impl (javaCast object_ :: GDUtil))) () a1

random_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
random_overload1_super object_ a1 = (random_overload1_impl (javaCast object_ :: GDUtil)) a1

random_overload1_impl :: GDUtil -> Int -> IO (Int)
random_overload1_impl this range = do
        (MyRandomFactory.getAbsoluteNextInt ((jget (this).randomFactory)) (range + 1))


random_overload2 :: (JavaObjectClass this_) => this_ -> Double -> IO (Float)
random_overload2 object_ a1 = jmethod object_ "random_overload2" (\() -> (random_overload2_impl (javaCast object_ :: GDUtil))) () a1

random_overload2_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Float)
random_overload2_super object_ a1 = (random_overload2_impl (javaCast object_ :: GDUtil)) a1

random_overload2_impl :: GDUtil -> Double -> IO (Float)
random_overload2_impl this range = do
        jpure ((((Prelude.fromIntegral (jio (MyRandomFactory.getAbsoluteNextInt ((jget (this).randomFactory)) (Prelude.truncate ((range * 1000.0))))))) / 1000.0))


-- Java overloads of RandomFloatInRange: calls the overload for the types of the arguments
randomFloatInRange :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o2) => this_ -> o1 -> o2 -> IO (Float)
randomFloatInRange this a1 a2
    | joverloadMatches a1 (javaNull :: Double) && joverloadMatches a2 (javaNull :: Double) = randomFloatInRange_overload1 this (javaCast a1 :: Double) (javaCast a2 :: Double)
    | joverloadMatches a1 (javaNull :: Float) && joverloadMatches a2 (javaNull :: Float) = randomFloatInRange_overload2 this (javaCast a1 :: Float) (javaCast a2 :: Float)
    | jisWidenedArgument a1 (javaNull :: Double) && jisWidenedArgument a2 (javaNull :: Double) = randomFloatInRange_overload1 this (jwidenArgument a1 :: Double) (jwidenArgument a2 :: Double)
    | jisWidenedArgument a1 (javaNull :: Float) && jisWidenedArgument a2 (javaNull :: Float) = randomFloatInRange_overload2 this (jwidenArgument a1 :: Float) (jwidenArgument a2 :: Float)
    | otherwise = randomFloatInRange_overload2 this (javaCast a1 :: Float) (javaCast a2 :: Float)

randomFloatInRange_overload1 :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Float)
randomFloatInRange_overload1 object_ a1 a2 = jmethod object_ "randomFloatInRange_overload1" (\() -> (randomFloatInRange_overload1_impl (javaCast object_ :: GDUtil))) () a1 a2

randomFloatInRange_overload1_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Float)
randomFloatInRange_overload1_super object_ a1 a2 = (randomFloatInRange_overload1_impl (javaCast object_ :: GDUtil)) a1 a2

randomFloatInRange_overload1_impl :: GDUtil -> Double -> Double -> IO (Float)
randomFloatInRange_overload1_impl this min max = do
        next <- jpure (((max - min)))
        nextF <- jpure (((Prelude.realToFrac next) * 1000.0))
        nextI <- jpure ((Prelude.round nextF))
        random <- (MyRandomFactory.getAbsoluteNextInt ((jget (this).randomFactory)) nextI)
        randomF <- jpure ((Prelude.fromIntegral random))
        result <- jpure (((Prelude.realToFrac min) + ((randomF / 1000.0))))
        jpure (result)


randomFloatInRange_overload2 :: (JavaObjectClass this_) => this_ -> Float -> Float -> IO (Float)
randomFloatInRange_overload2 object_ a1 a2 = jmethod object_ "randomFloatInRange_overload2" (\() -> (randomFloatInRange_overload2_impl (javaCast object_ :: GDUtil))) () a1 a2

randomFloatInRange_overload2_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> IO (Float)
randomFloatInRange_overload2_super object_ a1 a2 = (randomFloatInRange_overload2_impl (javaCast object_ :: GDUtil)) a1 a2

randomFloatInRange_overload2_impl :: GDUtil -> Float -> Float -> IO (Float)
randomFloatInRange_overload2_impl this min max = do
        nextF <- jpure ((((max - min)) * 1000.0))
        nextI <- jpure ((Prelude.round nextF))
        random <- (MyRandomFactory.getAbsoluteNextInt ((jget (this).randomFactory)) nextI)
        randomF <- jpure ((Prelude.fromIntegral random))
        result <- jpure ((min + ((randomF / 1000.0))))
        jpure (result)


-- Java overloads of Variable: calls the overload for the types of the arguments
variable :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
variable this a1
    | joverloadExact a1 (javaNull :: String) = fmap jtoObject (variable_overload4 this (javaCast a1 :: String))
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (variable_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (variable_overload2 this (javaCast a1 :: Float))
    | joverloadMatches a1 (javaNull :: Double) = fmap jtoObject (variable_overload3 this (javaCast a1 :: Double))
    | joverloadMatches a1 (javaNull :: String) = fmap jtoObject (variable_overload4 this (javaCast a1 :: String))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (variable_overload2 this (jwidenArgument a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Double) = fmap jtoObject (variable_overload3 this (jwidenArgument a1 :: Double))
    | otherwise = fmap jtoObject (variable_overload4 this (javaCast a1 :: String))

variable_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
variable_overload1 object_ a1 = jmethod object_ "variable_overload1" (\() -> (variable_overload1_impl (javaCast object_ :: GDUtil))) () a1

variable_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
variable_overload1_super object_ a1 = (variable_overload1_impl (javaCast object_ :: GDUtil)) a1

variable_overload1_impl :: GDUtil -> Int -> IO (Int)
variable_overload1_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


variable_overload2 :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
variable_overload2 object_ a1 = jmethod object_ "variable_overload2" (\() -> (variable_overload2_impl (javaCast object_ :: GDUtil))) () a1

variable_overload2_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
variable_overload2_super object_ a1 = (variable_overload2_impl (javaCast object_ :: GDUtil)) a1

variable_overload2_impl :: GDUtil -> Float -> IO (Float)
variable_overload2_impl this value = do
        jpure (value)


variable_overload3 :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
variable_overload3 object_ a1 = jmethod object_ "variable_overload3" (\() -> (variable_overload3_impl (javaCast object_ :: GDUtil))) () a1

variable_overload3_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
variable_overload3_super object_ a1 = (variable_overload3_impl (javaCast object_ :: GDUtil)) a1

variable_overload3_impl :: GDUtil -> Double -> IO (Double)
variable_overload3_impl this value = do
        jpure (value)


variable_overload4 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
variable_overload4 object_ a1 = jmethod object_ "variable_overload4" (\() -> (variable_overload4_impl (javaCast object_ :: GDUtil))) () a1

variable_overload4_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
variable_overload4_super object_ a1 = (variable_overload4_impl (javaCast object_ :: GDUtil)) a1

variable_overload4_impl :: GDUtil -> String -> IO (String)
variable_overload4_impl this value = do
        jpure (value)


-- Java overloads of VariableString: calls the overload for the types of the arguments
variableString :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
variableString this a1
    | joverloadExact a1 (javaNull :: String) = fmap jtoObject (variableString_overload1 this (javaCast a1 :: String))
    | joverloadMatches a1 (javaNull :: String) = fmap jtoObject (variableString_overload1 this (javaCast a1 :: String))
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (variableString_overload3 this (javaCast a1 :: Int))
    | otherwise = fmap jtoObject (variableString_overload2 this a1)

variableString_overload1 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
variableString_overload1 object_ a1 = jmethod object_ "variableString_overload1" (\() -> (variableString_overload1_impl (javaCast object_ :: GDUtil))) () a1

variableString_overload1_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
variableString_overload1_super object_ a1 = (variableString_overload1_impl (javaCast object_ :: GDUtil)) a1

variableString_overload1_impl :: GDUtil -> String -> IO (String)
variableString_overload1_impl this string = do
        jpure (string)


variableString_overload2 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
variableString_overload2 object_ a1 = jmethod object_ "variableString_overload2" (\() -> (variableString_overload2_impl (javaCast object_ :: GDUtil))) () (jtoObject a1)

variableString_overload2_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
variableString_overload2_super object_ a1 = (variableString_overload2_impl (javaCast object_ :: GDUtil)) (jtoObject a1)

variableString_overload2_impl :: GDUtil -> JavaObject -> IO (String)
variableString_overload2_impl this anyTypeObject_ = do
        let anyType = jtoObject anyTypeObject_
        (Any.toString anyType)


variableString_overload3 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
variableString_overload3 object_ a1 = jmethod object_ "variableString_overload3" (\() -> (variableString_overload3_impl (javaCast object_ :: GDUtil))) () a1

variableString_overload3_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
variableString_overload3_super object_ a1 = (variableString_overload3_impl (javaCast object_ :: GDUtil)) a1

variableString_overload3_impl :: GDUtil -> Int -> IO (Int)
variableString_overload3_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


-- Java overloads of VariableChildCount: calls the overload for the types of the arguments
variableChildCount :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Int)
variableChildCount this a1
    | joverloadMatches a1 (javaNull :: JavaArray (String)) = variableChildCount_overload1 this (javaCast a1 :: JavaArray (String))
    | joverloadMatches a1 (javaNull :: JavaArray (Int)) = variableChildCount_overload2 this (javaCast a1 :: JavaArray (Int))
    | otherwise = variableChildCount_overload2 this (javaCast a1 :: JavaArray (Int))

variableChildCount_overload1 :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Int)
variableChildCount_overload1 object_ a1 = jmethod object_ "variableChildCount_overload1" (\() -> (variableChildCount_overload1_impl (javaCast object_ :: GDUtil))) () a1

variableChildCount_overload1_super :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Int)
variableChildCount_overload1_super object_ a1 = (variableChildCount_overload1_impl (javaCast object_ :: GDUtil)) a1

variableChildCount_overload1_impl :: GDUtil -> JavaArray (String) -> IO (Int)
variableChildCount_overload1_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


variableChildCount_overload2 :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (Int)
variableChildCount_overload2 object_ a1 = jmethod object_ "variableChildCount_overload2" (\() -> (variableChildCount_overload2_impl (javaCast object_ :: GDUtil))) () a1

variableChildCount_overload2_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (Int)
variableChildCount_overload2_super object_ a1 = (variableChildCount_overload2_impl (javaCast object_ :: GDUtil)) a1

variableChildCount_overload2_impl :: GDUtil -> JavaArray (Int) -> IO (Int)
variableChildCount_overload2_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


-- Java overloads of GlobalVariable: calls the overload for the types of the arguments
globalVariable :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
globalVariable this a1
    | joverloadExact a1 (javaNull :: String) = fmap jtoObject (globalVariable_overload1 this (javaCast a1 :: String))
    | joverloadMatches a1 (javaNull :: String) = fmap jtoObject (globalVariable_overload1 this (javaCast a1 :: String))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (globalVariable_overload2 this (javaCast a1 :: Float))
    | joverloadMatches a1 (javaNull :: Int64) = fmap jtoObject (globalVariable_overload3 this (javaCast a1 :: Int64))
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (globalVariable_overload4 this (javaCast a1 :: Int))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (globalVariable_overload2 this (jwidenArgument a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Int64) = fmap jtoObject (globalVariable_overload3 this (jwidenArgument a1 :: Int64))
    | otherwise = fmap jtoObject (globalVariable_overload4 this (javaCast a1 :: Int))

globalVariable_overload1 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVariable_overload1 object_ a1 = jmethod object_ "globalVariable_overload1" (\() -> (globalVariable_overload1_impl (javaCast object_ :: GDUtil))) () a1

globalVariable_overload1_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVariable_overload1_super object_ a1 = (globalVariable_overload1_impl (javaCast object_ :: GDUtil)) a1

globalVariable_overload1_impl :: GDUtil -> String -> IO (String)
globalVariable_overload1_impl this value = do
        jpure (value)


globalVariable_overload2 :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
globalVariable_overload2 object_ a1 = jmethod object_ "globalVariable_overload2" (\() -> (globalVariable_overload2_impl (javaCast object_ :: GDUtil))) () a1

globalVariable_overload2_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
globalVariable_overload2_super object_ a1 = (globalVariable_overload2_impl (javaCast object_ :: GDUtil)) a1

globalVariable_overload2_impl :: GDUtil -> Float -> IO (Float)
globalVariable_overload2_impl this value = do
        jpure (value)


globalVariable_overload3 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
globalVariable_overload3 object_ a1 = jmethod object_ "globalVariable_overload3" (\() -> (globalVariable_overload3_impl (javaCast object_ :: GDUtil))) () a1

globalVariable_overload3_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
globalVariable_overload3_super object_ a1 = (globalVariable_overload3_impl (javaCast object_ :: GDUtil)) a1

globalVariable_overload3_impl :: GDUtil -> Int64 -> IO (Int64)
globalVariable_overload3_impl this value = do
        jpure (value)


globalVariable_overload4 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
globalVariable_overload4 object_ a1 = jmethod object_ "globalVariable_overload4" (\() -> (globalVariable_overload4_impl (javaCast object_ :: GDUtil))) () a1

globalVariable_overload4_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
globalVariable_overload4_super object_ a1 = (globalVariable_overload4_impl (javaCast object_ :: GDUtil)) a1

globalVariable_overload4_impl :: GDUtil -> Int -> IO (Int)
globalVariable_overload4_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


globalVariableString :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVariableString object_ a1 = jmethod object_ "globalVariableString" (\() -> (globalVariableString_impl (javaCast object_ :: GDUtil))) () a1

globalVariableString_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVariableString_super object_ a1 = (globalVariableString_impl (javaCast object_ :: GDUtil)) a1

globalVariableString_impl :: GDUtil -> String -> IO (String)
globalVariableString_impl this value = do
        jpure (value)


-- Java overloads of GlobalVariableChildCount: calls the overload for the types of the arguments
globalVariableChildCount :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Int)
globalVariableChildCount this a1
    | joverloadMatches a1 (javaNull :: JavaArray (String)) = globalVariableChildCount_overload1 this (javaCast a1 :: JavaArray (String))
    | joverloadMatches a1 (javaNull :: JavaArray (Int)) = globalVariableChildCount_overload2 this (javaCast a1 :: JavaArray (Int))
    | joverloadMatches a1 (javaNull :: JavaArray (Int64)) = globalVariableChildCount_overload3 this (javaCast a1 :: JavaArray (Int64))
    | otherwise = globalVariableChildCount_overload3 this (javaCast a1 :: JavaArray (Int64))

globalVariableChildCount_overload1 :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Int)
globalVariableChildCount_overload1 object_ a1 = jmethod object_ "globalVariableChildCount_overload1" (\() -> (globalVariableChildCount_overload1_impl (javaCast object_ :: GDUtil))) () a1

globalVariableChildCount_overload1_super :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Int)
globalVariableChildCount_overload1_super object_ a1 = (globalVariableChildCount_overload1_impl (javaCast object_ :: GDUtil)) a1

globalVariableChildCount_overload1_impl :: GDUtil -> JavaArray (String) -> IO (Int)
globalVariableChildCount_overload1_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


globalVariableChildCount_overload2 :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (Int)
globalVariableChildCount_overload2 object_ a1 = jmethod object_ "globalVariableChildCount_overload2" (\() -> (globalVariableChildCount_overload2_impl (javaCast object_ :: GDUtil))) () a1

globalVariableChildCount_overload2_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (Int)
globalVariableChildCount_overload2_super object_ a1 = (globalVariableChildCount_overload2_impl (javaCast object_ :: GDUtil)) a1

globalVariableChildCount_overload2_impl :: GDUtil -> JavaArray (Int) -> IO (Int)
globalVariableChildCount_overload2_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


globalVariableChildCount_overload3 :: (JavaObjectClass this_) => this_ -> JavaArray (Int64) -> IO (Int)
globalVariableChildCount_overload3 object_ a1 = jmethod object_ "globalVariableChildCount_overload3" (\() -> (globalVariableChildCount_overload3_impl (javaCast object_ :: GDUtil))) () a1

globalVariableChildCount_overload3_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int64) -> IO (Int)
globalVariableChildCount_overload3_super object_ a1 = (globalVariableChildCount_overload3_impl (javaCast object_ :: GDUtil)) a1

globalVariableChildCount_overload3_impl :: GDUtil -> JavaArray (Int64) -> IO (Int)
globalVariableChildCount_overload3_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


-- Java overloads of GlobalVarToJSON: calls the overload for the types of the arguments
globalVarToJSON :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
globalVarToJSON this a1
    | joverloadExact a1 (javaNull :: String) = globalVarToJSON_overload1 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: String) = globalVarToJSON_overload1 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: Int) = globalVarToJSON_overload2 this (javaCast a1 :: Int)
    | joverloadMatches a1 (javaNull :: Int64) = globalVarToJSON_overload3 this (javaCast a1 :: Int64)
    | jisWidenedArgument a1 (javaNull :: Int64) = globalVarToJSON_overload3 this (jwidenArgument a1 :: Int64)
    | otherwise = globalVarToJSON_overload3 this (javaCast a1 :: Int64)

globalVarToJSON_overload1 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVarToJSON_overload1 object_ a1 = jmethod object_ "globalVarToJSON_overload1" (\() -> (globalVarToJSON_overload1_impl (javaCast object_ :: GDUtil))) () a1

globalVarToJSON_overload1_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVarToJSON_overload1_super object_ a1 = (globalVarToJSON_overload1_impl (javaCast object_ :: GDUtil)) a1

globalVarToJSON_overload1_impl :: GDUtil -> String -> IO (String)
globalVarToJSON_overload1_impl this value = do
        jpure (value)


globalVarToJSON_overload2 :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
globalVarToJSON_overload2 object_ a1 = jmethod object_ "globalVarToJSON_overload2" (\() -> (globalVarToJSON_overload2_impl (javaCast object_ :: GDUtil))) () a1

globalVarToJSON_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
globalVarToJSON_overload2_super object_ a1 = (globalVarToJSON_overload2_impl (javaCast object_ :: GDUtil)) a1

globalVarToJSON_overload2_impl :: GDUtil -> Int -> IO (String)
globalVarToJSON_overload2_impl this value = do
        jpure ((javaToString value))


globalVarToJSON_overload3 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
globalVarToJSON_overload3 object_ a1 = jmethod object_ "globalVarToJSON_overload3" (\() -> (globalVarToJSON_overload3_impl (javaCast object_ :: GDUtil))) () a1

globalVarToJSON_overload3_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
globalVarToJSON_overload3_super object_ a1 = (globalVarToJSON_overload3_impl (javaCast object_ :: GDUtil)) a1

globalVarToJSON_overload3_impl :: GDUtil -> Int64 -> IO (String)
globalVarToJSON_overload3_impl this value = do
        jpure ((javaToString value))


toJSONType :: (JavaObjectClass this_) => this_ -> GDStructure.GDStructure -> IO (Int)
toJSONType object_ a1 = jmethod object_ "toJSONType" (\() -> (toJSONType_impl (javaCast object_ :: GDUtil))) () a1

toJSONType_super :: (JavaObjectClass this_) => this_ -> GDStructure.GDStructure -> IO (Int)
toJSONType_super object_ a1 = (toJSONType_impl (javaCast object_ :: GDUtil)) a1

toJSONType_impl :: GDUtil -> GDStructure.GDStructure -> IO (Int)
toJSONType_impl this value = do
        (GDStructure.getJSONType value)


-- Java overloads of ToJSON: calls the overload for the types of the arguments
toJSON :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
toJSON this a1
    | joverloadExact a1 (javaNull :: GDStructure.GDStructure) = toJSON_overload1 this (javaCast a1 :: GDStructure.GDStructure)
    | joverloadExact a1 (javaNull :: String) = toJSON_overload2 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: GDStructure.GDStructure) = toJSON_overload1 this (javaCast a1 :: GDStructure.GDStructure)
    | joverloadMatches a1 (javaNull :: String) = toJSON_overload2 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: Int) = toJSON_overload3 this (javaCast a1 :: Int)
    | joverloadMatches a1 (javaNull :: Int64) = toJSON_overload4 this (javaCast a1 :: Int64)
    | jisWidenedArgument a1 (javaNull :: Int64) = toJSON_overload4 this (jwidenArgument a1 :: Int64)
    | otherwise = toJSON_overload4 this (javaCast a1 :: Int64)

toJSON_overload1 :: (JavaObjectClass this_) => this_ -> GDStructure.GDStructure -> IO (String)
toJSON_overload1 object_ a1 = jmethod object_ "toJSON_overload1" (\() -> (toJSON_overload1_impl (javaCast object_ :: GDUtil))) () a1

toJSON_overload1_super :: (JavaObjectClass this_) => this_ -> GDStructure.GDStructure -> IO (String)
toJSON_overload1_super object_ a1 = (toJSON_overload1_impl (javaCast object_ :: GDUtil)) a1

toJSON_overload1_impl :: GDUtil -> GDStructure.GDStructure -> IO (String)
toJSON_overload1_impl this value = do
        (GDStructure.toJSONAsString value)


toJSON_overload2 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
toJSON_overload2 object_ a1 = jmethod object_ "toJSON_overload2" (\() -> (toJSON_overload2_impl (javaCast object_ :: GDUtil))) () a1

toJSON_overload2_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
toJSON_overload2_super object_ a1 = (toJSON_overload2_impl (javaCast object_ :: GDUtil)) a1

toJSON_overload2_impl :: GDUtil -> String -> IO (String)
toJSON_overload2_impl this value = do
        jpure (value)


toJSON_overload3 :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
toJSON_overload3 object_ a1 = jmethod object_ "toJSON_overload3" (\() -> (toJSON_overload3_impl (javaCast object_ :: GDUtil))) () a1

toJSON_overload3_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
toJSON_overload3_super object_ a1 = (toJSON_overload3_impl (javaCast object_ :: GDUtil)) a1

toJSON_overload3_impl :: GDUtil -> Int -> IO (String)
toJSON_overload3_impl this value = do
        jpure ((javaToString value))


toJSON_overload4 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
toJSON_overload4 object_ a1 = jmethod object_ "toJSON_overload4" (\() -> (toJSON_overload4_impl (javaCast object_ :: GDUtil))) () a1

toJSON_overload4_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
toJSON_overload4_super object_ a1 = (toJSON_overload4_impl (javaCast object_ :: GDUtil)) a1

toJSON_overload4_impl :: GDUtil -> Int64 -> IO (String)
toJSON_overload4_impl this value = do
        jpure ((javaToString value))


sceneInstancesCount :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
sceneInstancesCount object_ a1 = jmethod object_ "sceneInstancesCount" (\() -> (sceneInstancesCount_impl (javaCast object_ :: GDUtil))) () a1

sceneInstancesCount_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
sceneInstancesCount_super object_ a1 = (sceneInstancesCount_impl (javaCast object_ :: GDUtil)) a1

sceneInstancesCount_impl :: GDUtil -> Int -> IO (Int)
sceneInstancesCount_impl this size = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (size) :: Int32) :: Int))


mouseX_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
mouseX_j0 object_ = jmethod object_ "mouseX" (\() -> (mouseX_j0_impl (javaCast object_ :: GDUtil))) ()

mouseX_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
mouseX_j0_super object_ = (mouseX_j0_impl (javaCast object_ :: GDUtil))

mouseX_j0_impl :: GDUtil -> IO (Int)
mouseX_j0_impl this = do
        (GPoint.getX ((jget ((jget (this).gameGlobalsFactory)).point)))


mouseY_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
mouseY_j0 object_ = jmethod object_ "mouseY" (\() -> (mouseY_j0_impl (javaCast object_ :: GDUtil))) ()

mouseY_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
mouseY_j0_super object_ = (mouseY_j0_impl (javaCast object_ :: GDUtil))

mouseY_j0_impl :: GDUtil -> IO (Int)
mouseY_j0_impl this = do
        (GPoint.getY ((jget ((jget (this).gameGlobalsFactory)).point)))


mouseX_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
mouseX_j2 object_ a1 a2 = jmethod object_ "mouseX_2" (\() -> (mouseX_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

mouseX_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
mouseX_j2_super object_ a1 a2 = (mouseX_j2_impl (javaCast object_ :: GDUtil)) a1 a2

mouseX_j2_impl :: GDUtil -> String -> Int -> IO (Int)
mouseX_j2_impl this string value = do
        (GPoint.getX ((jget ((jget (this).gameGlobalsFactory)).point)))

-- The Java overloads of MouseX by their parameter count
class JArity_GDUtil_mouseX f_ where
    mouseX :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_mouseX (this_ -> IO r_) where
    mouseX = mouseX_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_mouseX (this_ -> a1 -> a2 -> IO r_) where
    mouseX = mouseX_j2


mouseY_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
mouseY_j2 object_ a1 a2 = jmethod object_ "mouseY_2" (\() -> (mouseY_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

mouseY_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
mouseY_j2_super object_ a1 a2 = (mouseY_j2_impl (javaCast object_ :: GDUtil)) a1 a2

mouseY_j2_impl :: GDUtil -> String -> Int -> IO (Int)
mouseY_j2_impl this string value = do
        (GPoint.getY ((jget ((jget (this).gameGlobalsFactory)).point)))

-- The Java overloads of MouseY by their parameter count
class JArity_GDUtil_mouseY f_ where
    mouseY :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_mouseY (this_ -> IO r_) where
    mouseY = mouseY_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_mouseY (this_ -> a1 -> a2 -> IO r_) where
    mouseY = mouseY_j2


cameraX :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraX object_ a1 a2 = jmethod object_ "cameraX" (\() -> (cameraX_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraX_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraX_super object_ a1 a2 = (cameraX_impl (javaCast object_ :: GDUtil)) a1 a2

cameraX_impl :: GDUtil -> String -> Int -> IO (Int)
cameraX_impl this string value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


cameraY :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraY object_ a1 a2 = jmethod object_ "cameraY" (\() -> (cameraY_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraY_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraY_super object_ a1 a2 = (cameraY_impl (javaCast object_ :: GDUtil)) a1 a2

cameraY_impl :: GDUtil -> String -> Int -> IO (Int)
cameraY_impl this string value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


cameraWidth :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraWidth object_ a1 a2 = jmethod object_ "cameraWidth" (\() -> (cameraWidth_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraWidth_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraWidth_super object_ a1 a2 = (cameraWidth_impl (javaCast object_ :: GDUtil)) a1 a2

cameraWidth_impl :: GDUtil -> String -> Int -> IO (Int)
cameraWidth_impl this string value = do
        (GameTickDisplayInfoSingleton.getLastWidth ((jget (this).gameTickDisplayInfoSingleton)))


timerElapsedTime :: (JavaObjectClass this_) => this_ -> TimeDelayHelper.TimeDelayHelper -> IO (Int64)
timerElapsedTime object_ a1 = jmethod object_ "timerElapsedTime" (\() -> (timerElapsedTime_impl (javaCast object_ :: GDUtil))) () a1

timerElapsedTime_super :: (JavaObjectClass this_) => this_ -> TimeDelayHelper.TimeDelayHelper -> IO (Int64)
timerElapsedTime_super object_ a1 = (timerElapsedTime_impl (javaCast object_ :: GDUtil)) a1

timerElapsedTime_impl :: GDUtil -> TimeDelayHelper.TimeDelayHelper -> IO (Int64)
timerElapsedTime_impl this timeDelayHelper = do
        jpure (((jio (TimeDelayHelper.getElapsed timeDelayHelper (jget ((jget (this).globalsGameTickTimeDelayHelper)).lastStartTime))) `quot` 1000))


-- Java overloads of floor: calls the overload for the types of the arguments
floor :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
floor this a1
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (floor_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Int64) = fmap jtoObject (floor_overload2 this (javaCast a1 :: Int64))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (floor_overload3 this (javaCast a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Int64) = fmap jtoObject (floor_overload2 this (jwidenArgument a1 :: Int64))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (floor_overload3 this (jwidenArgument a1 :: Float))
    | otherwise = fmap jtoObject (floor_overload3 this (javaCast a1 :: Float))

floor_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
floor_overload1 object_ a1 = jmethod object_ "floor_overload1" (\() -> (floor_overload1_impl (javaCast object_ :: GDUtil))) () a1

floor_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
floor_overload1_super object_ a1 = (floor_overload1_impl (javaCast object_ :: GDUtil)) a1

floor_overload1_impl :: GDUtil -> Int -> IO (Int)
floor_overload1_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


floor_overload2 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Float)
floor_overload2 object_ a1 = jmethod object_ "floor_overload2" (\() -> (floor_overload2_impl (javaCast object_ :: GDUtil))) () a1

floor_overload2_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Float)
floor_overload2_super object_ a1 = (floor_overload2_impl (javaCast object_ :: GDUtil)) a1

floor_overload2_impl :: GDUtil -> Int64 -> IO (Float)
floor_overload2_impl this value = do
        jpure ((Prelude.fromIntegral value))


floor_overload3 :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
floor_overload3 object_ a1 = jmethod object_ "floor_overload3" (\() -> (floor_overload3_impl (javaCast object_ :: GDUtil))) () a1

floor_overload3_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
floor_overload3_super object_ a1 = (floor_overload3_impl (javaCast object_ :: GDUtil)) a1

floor_overload3_impl :: GDUtil -> Float -> IO (Float)
floor_overload3_impl this value = do
        jpure ((Prelude.realToFrac (jnumericDouble (Prelude.fromIntegral (Prelude.floor (Prelude.realToFrac value) :: Integer) :: Double))))


mod :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
mod object_ a1 a2 = jmethod object_ "mod" (\() -> (mod_impl (javaCast object_ :: GDUtil))) () a1 a2

mod_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
mod_super object_ a1 a2 = (mod_impl (javaCast object_ :: GDUtil)) a1 a2

mod_impl :: GDUtil -> Int -> Int -> IO (Int)
mod_impl this value mod = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((value `rem` mod)) :: Int32) :: Int))


-- Java overloads of round: calls the overload for the types of the arguments
round :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
round this a1
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (round_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Int64) = fmap jtoObject (round_overload2 this (javaCast a1 :: Int64))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (round_overload3 this (javaCast a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Int64) = fmap jtoObject (round_overload2 this (jwidenArgument a1 :: Int64))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (round_overload3 this (jwidenArgument a1 :: Float))
    | otherwise = fmap jtoObject (round_overload3 this (javaCast a1 :: Float))

round_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
round_overload1 object_ a1 = jmethod object_ "round_overload1" (\() -> (round_overload1_impl (javaCast object_ :: GDUtil))) () a1

round_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
round_overload1_super object_ a1 = (round_overload1_impl (javaCast object_ :: GDUtil)) a1

round_overload1_impl :: GDUtil -> Int -> IO (Int)
round_overload1_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


round_overload2 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
round_overload2 object_ a1 = jmethod object_ "round_overload2" (\() -> (round_overload2_impl (javaCast object_ :: GDUtil))) () a1

round_overload2_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
round_overload2_super object_ a1 = (round_overload2_impl (javaCast object_ :: GDUtil)) a1

round_overload2_impl :: GDUtil -> Int64 -> IO (Int64)
round_overload2_impl this value = do
        jpure (value)


round_overload3 :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
round_overload3 object_ a1 = jmethod object_ "round_overload3" (\() -> (round_overload3_impl (javaCast object_ :: GDUtil))) () a1

round_overload3_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
round_overload3_super object_ a1 = (round_overload3_impl (javaCast object_ :: GDUtil)) a1

round_overload3_impl :: GDUtil -> Float -> IO (Float)
round_overload3_impl this value = do
        jpure ((Prelude.realToFrac (jnumericDouble (Prelude.round value))))


-- Java overloads of abs: calls the overload for the types of the arguments
abs :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
abs this a1
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (abs_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (abs_overload2 this (javaCast a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (abs_overload2 this (jwidenArgument a1 :: Float))
    | otherwise = fmap jtoObject (abs_overload2 this (javaCast a1 :: Float))

abs_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
abs_overload1 object_ a1 = jmethod object_ "abs_overload1" (\() -> (abs_overload1_impl (javaCast object_ :: GDUtil))) () a1

abs_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
abs_overload1_super object_ a1 = (abs_overload1_impl (javaCast object_ :: GDUtil)) a1

abs_overload1_impl :: GDUtil -> Int -> IO (Int)
abs_overload1_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.abs value)) :: Int32) :: Int))


abs_overload2 :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
abs_overload2 object_ a1 = jmethod object_ "abs_overload2" (\() -> (abs_overload2_impl (javaCast object_ :: GDUtil))) () a1

abs_overload2_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
abs_overload2_super object_ a1 = (abs_overload2_impl (javaCast object_ :: GDUtil)) a1

abs_overload2_impl :: GDUtil -> Float -> IO (Float)
abs_overload2_impl this value = do
        jpure ((Prelude.abs value))


log2 :: (JavaObjectClass this_) => this_ -> Int -> IO (Double)
log2 object_ a1 = jmethod object_ "log2" (\() -> (log2_impl (javaCast object_ :: GDUtil))) () a1

log2_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Double)
log2_super object_ a1 = (log2_impl (javaCast object_ :: GDUtil)) a1

log2_impl :: GDUtil -> Int -> IO (Double)
log2_impl this value = do
        jpure ((Prelude.log (Prelude.fromIntegral value)))


sin :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
sin object_ a1 = jmethod object_ "sin" (\() -> (sin_impl (javaCast object_ :: GDUtil))) () a1

sin_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
sin_super object_ a1 = (sin_impl (javaCast object_ :: GDUtil)) a1

sin_impl :: GDUtil -> Double -> IO (Double)
sin_impl this angle = do
        jpure ((Prelude.sin angle))


cos :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
cos object_ a1 = jmethod object_ "cos" (\() -> (cos_impl (javaCast object_ :: GDUtil))) () a1

cos_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
cos_super object_ a1 = (cos_impl (javaCast object_ :: GDUtil)) a1

cos_impl :: GDUtil -> Double -> IO (Double)
cos_impl this angle = do
        jpure ((Prelude.cos angle))


min :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
min object_ a1 a2 = jmethod object_ "min" (\() -> (min_impl (javaCast object_ :: GDUtil))) () a1 a2

min_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
min_super object_ a1 a2 = (min_impl (javaCast object_ :: GDUtil)) a1 a2

min_impl :: GDUtil -> Int -> Int -> IO (Int)
min_impl this min max = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.min (min) (max))) :: Int32) :: Int))


max :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
max object_ a1 a2 = jmethod object_ "max" (\() -> (max_impl (javaCast object_ :: GDUtil))) () a1 a2

max_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
max_super object_ a1 a2 = (max_impl (javaCast object_ :: GDUtil)) a1 a2

max_impl :: GDUtil -> Int -> Int -> IO (Int)
max_impl this min max = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.max (min) (max))) :: Int32) :: Int))


ceil :: (JavaObjectClass this_) => this_ -> Double -> IO (Int)
ceil object_ a1 = jmethod object_ "ceil" (\() -> (ceil_impl (javaCast object_ :: GDUtil))) () a1

ceil_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Int)
ceil_super object_ a1 = (ceil_impl (javaCast object_ :: GDUtil)) a1

ceil_impl :: GDUtil -> Double -> IO (Int)
ceil_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.truncate (Prelude.fromIntegral (Prelude.ceiling value :: Integer) :: Double))) :: Int32) :: Int))


toRad :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
toRad object_ a1 = jmethod object_ "toRad" (\() -> (toRad_impl (javaCast object_ :: GDUtil))) () a1

toRad_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
toRad_super object_ a1 = (toRad_impl (javaCast object_ :: GDUtil)) a1

toRad_impl :: GDUtil -> Double -> IO (Double)
toRad_impl this angdeg = do
        jpure (angdeg)


timeFromStart :: (JavaObjectClass this_) => this_ -> IO (Int64)
timeFromStart object_ = jmethod object_ "timeFromStart" (\() -> (timeFromStart_impl (javaCast object_ :: GDUtil))) ()

timeFromStart_super :: (JavaObjectClass this_) => this_ -> IO (Int64)
timeFromStart_super object_ = (timeFromStart_impl (javaCast object_ :: GDUtil))

timeFromStart_impl :: GDUtil -> IO (Int64)
timeFromStart_impl this = do
        jpure (((jio (GameTickTimeDelayHelper.getTimeFromStart ((jget (this).globalsGameTickTimeDelayHelper)))) `quot` 100))


newLine :: (JavaObjectClass this_) => this_ -> IO (String)
newLine object_ = jmethod object_ "newLine" (\() -> (newLine_impl (javaCast object_ :: GDUtil))) ()

newLine_super :: (JavaObjectClass this_) => this_ -> IO (String)
newLine_super object_ = (newLine_impl (javaCast object_ :: GDUtil))

newLine_impl :: GDUtil -> IO (String)
newLine_impl this = do
        jpure ((jget ((jget (this).commonSeps)).nEW_LINE))


lastTouchId :: (JavaObjectClass this_) => this_ -> IO (Int)
lastTouchId object_ = jmethod object_ "lastTouchId" (\() -> (lastTouchId_impl (javaCast object_ :: GDUtil))) ()

lastTouchId_super :: (JavaObjectClass this_) => this_ -> IO (Int)
lastTouchId_super object_ = (lastTouchId_impl (javaCast object_ :: GDUtil))

lastTouchId_impl :: GDUtil -> IO (Int)
lastTouchId_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


lastEndedTouchId :: (JavaObjectClass this_) => this_ -> IO (Int)
lastEndedTouchId object_ = jmethod object_ "lastEndedTouchId" (\() -> (lastEndedTouchId_impl (javaCast object_ :: GDUtil))) ()

lastEndedTouchId_super :: (JavaObjectClass this_) => this_ -> IO (Int)
lastEndedTouchId_super object_ = (lastEndedTouchId_impl (javaCast object_ :: GDUtil))

lastEndedTouchId_impl :: GDUtil -> IO (Int)
lastEndedTouchId_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


touchX :: (JavaObjectClass this_) => this_ -> Int -> String -> Int -> IO (Int)
touchX object_ a1 a2 a3 = jmethod object_ "touchX" (\() -> (touchX_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

touchX_super :: (JavaObjectClass this_) => this_ -> Int -> String -> Int -> IO (Int)
touchX_super object_ a1 a2 a3 = (touchX_impl (javaCast object_ :: GDUtil)) a1 a2 a3

touchX_impl :: GDUtil -> Int -> String -> Int -> IO (Int)
touchX_impl this touchId name unknown = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


touchY :: (JavaObjectClass this_) => this_ -> Int -> String -> Int -> IO (Int)
touchY object_ a1 a2 a3 = jmethod object_ "touchY" (\() -> (touchY_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

touchY_super :: (JavaObjectClass this_) => this_ -> Int -> String -> Int -> IO (Int)
touchY_super object_ a1 a2 a3 = (touchY_impl (javaCast object_ :: GDUtil)) a1 a2 a3

touchY_impl :: GDUtil -> Int -> String -> Int -> IO (Int)
touchY_impl this touchId name unknown = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


toNumber :: (JavaObjectClass this_) => this_ -> String -> IO (Float)
toNumber object_ a1 = jmethod object_ "toNumber" (\() -> (toNumber_impl (javaCast object_ :: GDUtil))) () a1

toNumber_super :: (JavaObjectClass this_) => this_ -> String -> IO (Float)
toNumber_super object_ a1 = (toNumber_impl (javaCast object_ :: GDUtil)) a1

toNumber_impl :: GDUtil -> String -> IO (Float)
toNumber_impl this string = do
        (jparseFloat string)


strLength :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
strLength object_ a1 = jmethod object_ "strLength" (\() -> (strLength_impl (javaCast object_ :: GDUtil))) () a1

strLength_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
strLength_super object_ a1 = (strLength_impl (javaCast object_ :: GDUtil)) a1

strLength_impl :: GDUtil -> String -> IO (Int)
strLength_impl this string = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.length string)) :: Int32) :: Int))


strFind :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Int)
strFind object_ a1 a2 = jmethod object_ "strFind" (\() -> (strFind_impl (javaCast object_ :: GDUtil))) () a1 a2

strFind_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Int)
strFind_super object_ a1 a2 = (strFind_impl (javaCast object_ :: GDUtil)) a1 a2

strFind_impl :: GDUtil -> String -> String -> IO (Int)
strFind_impl this string key = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jstringIndexOf string key 0)) :: Int32) :: Int))


strReplaceAll :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (String)
strReplaceAll object_ a1 a2 a3 = jmethod object_ "strReplaceAll" (\() -> (strReplaceAll_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

strReplaceAll_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (String)
strReplaceAll_super object_ a1 a2 a3 = (strReplaceAll_impl (javaCast object_ :: GDUtil)) a1 a2 a3

strReplaceAll_impl :: GDUtil -> String -> String -> String -> IO (String)
strReplaceAll_impl this string find replace = do
        jpure ((jstringReplace string find replace))


subStr :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (String)
subStr object_ a1 a2 a3 = jmethod object_ "subStr" (\() -> (subStr_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

subStr_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (String)
subStr_super object_ a1 a2 a3 = (subStr_impl (javaCast object_ :: GDUtil)) a1 a2 a3

subStr_impl :: GDUtil -> String -> Int -> Int -> IO (String)
subStr_impl this string startIndex endIndex = do
        jpure ((Prelude.take ((endIndex) - (startIndex)) (Prelude.drop (startIndex) string)))


-- Java overloads of ToString: calls the overload for the types of the arguments
toString_j1 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
toString_j1 this a1
    | joverloadExact a1 (javaNull :: String) = toString_overload1 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: String) = toString_overload1 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: Int) = toString_overload2 this (javaCast a1 :: Int)
    | joverloadMatches a1 (javaNull :: Int64) = toString_overload3 this (javaCast a1 :: Int64)
    | joverloadMatches a1 (javaNull :: Float) = toString_overload4 this (javaCast a1 :: Float)
    | jisWidenedArgument a1 (javaNull :: Int64) = toString_overload3 this (jwidenArgument a1 :: Int64)
    | jisWidenedArgument a1 (javaNull :: Float) = toString_overload4 this (jwidenArgument a1 :: Float)
    | otherwise = toString_overload4 this (javaCast a1 :: Float)

toString_overload1 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
toString_overload1 object_ a1 = jmethod object_ "toString_overload1" (\() -> (toString_overload1_impl (javaCast object_ :: GDUtil))) () a1

toString_overload1_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
toString_overload1_super object_ a1 = (toString_overload1_impl (javaCast object_ :: GDUtil)) a1

toString_overload1_impl :: GDUtil -> String -> IO (String)
toString_overload1_impl this value = do
        jpure (value)


toString_overload2 :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
toString_overload2 object_ a1 = jmethod object_ "toString_overload2" (\() -> (toString_overload2_impl (javaCast object_ :: GDUtil))) () a1

toString_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
toString_overload2_super object_ a1 = (toString_overload2_impl (javaCast object_ :: GDUtil)) a1

toString_overload2_impl :: GDUtil -> Int -> IO (String)
toString_overload2_impl this value = do
    javaCatchReturn $ do
        (GDUtil.abs_overload1 this value) >>= \javaGuardValue_ -> if (javaGuardValue_ > 499) then do
            javaReturn ((javaToString value))
        else do
            javaReturn =<< (SmallIntegerSingletonFactory.getString ((jget (this).smallIntegerSingletonFactory)) value)


toString_overload3 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
toString_overload3 object_ a1 = jmethod object_ "toString_overload3" (\() -> (toString_overload3_impl (javaCast object_ :: GDUtil))) () a1

toString_overload3_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
toString_overload3_super object_ a1 = (toString_overload3_impl (javaCast object_ :: GDUtil)) a1

toString_overload3_impl :: GDUtil -> Int64 -> IO (String)
toString_overload3_impl this value = do
        jpure ((javaToString value))


-- Java overloads of LargeNumberToString: calls the overload for the types of the arguments
largeNumberToString :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
largeNumberToString this a1
    | joverloadMatches a1 (javaNull :: Int64) = largeNumberToString_overload1 this (javaCast a1 :: Int64)
    | joverloadMatches a1 (javaNull :: Float) = largeNumberToString_overload2 this (javaCast a1 :: Float)
    | jisWidenedArgument a1 (javaNull :: Int64) = largeNumberToString_overload1 this (jwidenArgument a1 :: Int64)
    | jisWidenedArgument a1 (javaNull :: Float) = largeNumberToString_overload2 this (jwidenArgument a1 :: Float)
    | otherwise = largeNumberToString_overload2 this (javaCast a1 :: Float)

largeNumberToString_overload1 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
largeNumberToString_overload1 object_ a1 = jmethod object_ "largeNumberToString_overload1" (\() -> (largeNumberToString_overload1_impl (javaCast object_ :: GDUtil))) () a1

largeNumberToString_overload1_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
largeNumberToString_overload1_super object_ a1 = (largeNumberToString_overload1_impl (javaCast object_ :: GDUtil)) a1

largeNumberToString_overload1_impl :: GDUtil -> Int64 -> IO (String)
largeNumberToString_overload1_impl this value = do
        jpure ((javaToString value))


largeNumberToString_overload2 :: (JavaObjectClass this_) => this_ -> Float -> IO (String)
largeNumberToString_overload2 object_ a1 = jmethod object_ "largeNumberToString_overload2" (\() -> (largeNumberToString_overload2_impl (javaCast object_ :: GDUtil))) () a1

largeNumberToString_overload2_super :: (JavaObjectClass this_) => this_ -> Float -> IO (String)
largeNumberToString_overload2_super object_ a1 = (largeNumberToString_overload2_impl (javaCast object_ :: GDUtil)) a1

largeNumberToString_overload2_impl :: GDUtil -> Float -> IO (String)
largeNumberToString_overload2_impl this value = do
        jpure ((javaToString (Prelude.truncate value)))


toString_overload4 :: (JavaObjectClass this_) => this_ -> Float -> IO (String)
toString_overload4 object_ a1 = jmethod object_ "toString_overload4" (\() -> (toString_overload4_impl (javaCast object_ :: GDUtil))) () a1

toString_overload4_super :: (JavaObjectClass this_) => this_ -> Float -> IO (String)
toString_overload4_super object_ a1 = (toString_overload4_impl (javaCast object_ :: GDUtil)) a1

toString_overload4_impl :: GDUtil -> Float -> IO (String)
toString_overload4_impl this value = do
        Control.Monad.void (StringMaker.delete ((jget (this).fStringMaker)) 0 (jio (StringMaker.length ((jget (this).fStringMaker)))))
        (StringMaker.toString ((jio (StringMaker.appendfloat ((jget (this).fStringMaker)) (value)))))


toNotString :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
toNotString object_ a1 = jmethod object_ "toNotString" (\() -> (toNotString_impl (javaCast object_ :: GDUtil))) () a1

toNotString_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
toNotString_super object_ a1 = (toNotString_impl (javaCast object_ :: GDUtil)) a1

toNotString_impl :: GDUtil -> Int -> IO (Int)
toNotString_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


