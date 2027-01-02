{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package org.allbinary.game.canvas
module GDVariableNameUtil where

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
import qualified Number -- same package or java.lang
import qualified Class -- same package or java.lang
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GDVariableNameUtil = GDVariableNameUtil
    { header_ :: JavaHeader
    , nOT_FOUND :: IORef (Any.Any)
    }

instance JavaNull GDVariableNameUtil where
    javaNull = javaNullRecord "GDVariableNameUtil"

instance JavaEquals GDVariableNameUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDVariableNameUtil where
    (==) = jrecordEquals

instance JavaObjectClass GDVariableNameUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDVariableNameUtil"

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "nOT_FOUND" GDVariableNameUtil a where
    jfieldOf object = object.nOT_FOUND

instance_ :: GDVariableNameUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDVariableNameUtil
newRecord_ = do
    header_ <- newJavaHeader
    nOT_FOUND <- newIORef javaNull
    let this = GDVariableNameUtil header_ nOT_FOUND
    jregisterLevel header_ this
    jregisterMethod header_ "convert_overload1" (\() -> convert_overload1_impl this)
    jregisterMethod header_ "convert_overload2" (\() -> convert_overload2_impl this)
    jregisterMethod header_ "convert_overload3" (\() -> convert_overload3_impl this)
    jregisterMethod header_ "convert_overload4" (\() -> convert_overload4_impl this)
    jregisterMethod header_ "convert_overload5" (\() -> convert_overload5_impl this)
    jregisterMethod header_ "arrayValue" (\() -> arrayValue_impl this)
    jregisterMethod header_ "convert_overload6" (\() -> convert_overload6_impl this)
    pure this

initFields_ :: GDVariableNameUtil -> IO ()
initFields_ this = do
    jset this.nOT_FOUND ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT))
    pure ()


getInstance :: IO (GDVariableNameUtil)
getInstance = do
        jpure (GDVariableNameUtil.instance_)

new_ :: IO GDVariableNameUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDVariableNameUtil -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- Java overloads of convert: calls the overload for the types of the arguments
convert :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o2) => this_ -> o1 -> o2 -> IO (JavaObject)
convert this a1 a2
    | joverloadExact a1 (javaNull :: String) = fmap jtoObject (convert_overload6 this (javaCast a1 :: String) a2)
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (convert_overload1 this (javaCast a1 :: Int) a2)
    | joverloadMatches a1 (javaNull :: Int64) = fmap jtoObject (convert_overload2 this (javaCast a1 :: Int64) a2)
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (convert_overload3 this (javaCast a1 :: Float) a2)
    | joverloadMatches a1 (javaNull :: Double) = fmap jtoObject (convert_overload4 this (javaCast a1 :: Double) a2)
    | joverloadMatches a1 (javaNull :: Bool) = fmap jtoObject (convert_overload5 this (javaCast a1 :: Bool) a2)
    | joverloadMatches a1 (javaNull :: String) = fmap jtoObject (convert_overload6 this (javaCast a1 :: String) a2)
    | jisWidenedArgument a1 (javaNull :: Int64) = fmap jtoObject (convert_overload2 this (jwidenArgument a1 :: Int64) a2)
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (convert_overload3 this (jwidenArgument a1 :: Float) a2)
    | jisWidenedArgument a1 (javaNull :: Double) = fmap jtoObject (convert_overload4 this (jwidenArgument a1 :: Double) a2)
    | otherwise = fmap jtoObject (convert_overload6 this (javaCast a1 :: String) a2)

convert_overload1 :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> Int -> o2 -> IO (Int)
convert_overload1 object_ a1 a2 = jmethod object_ "convert_overload1" (\() -> (convert_overload1_impl (javaCast object_ :: GDVariableNameUtil))) () a1 (jtoObject a2)

convert_overload1_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> Int -> o2 -> IO (Int)
convert_overload1_super object_ a1 a2 = (convert_overload1_impl (javaCast object_ :: GDVariableNameUtil)) a1 (jtoObject a2)

convert_overload1_impl :: GDVariableNameUtil -> Int -> JavaObject -> IO (Int)
convert_overload1_impl this !old valueObject_ = do
        let value = jtoObject valueObject_
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if (javaInstanceOf value "Number") then (jio (Number.intValue (((javaCast value :: Number.Number))))) else old)) :: Int32) :: Int))


convert_overload2 :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> Int64 -> o2 -> IO (Int64)
convert_overload2 object_ a1 a2 = jmethod object_ "convert_overload2" (\() -> (convert_overload2_impl (javaCast object_ :: GDVariableNameUtil))) () a1 (jtoObject a2)

convert_overload2_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> Int64 -> o2 -> IO (Int64)
convert_overload2_super object_ a1 a2 = (convert_overload2_impl (javaCast object_ :: GDVariableNameUtil)) a1 (jtoObject a2)

convert_overload2_impl :: GDVariableNameUtil -> Int64 -> JavaObject -> IO (Int64)
convert_overload2_impl this !old valueObject_ = do
        let value = jtoObject valueObject_
        jpure ((if (javaInstanceOf value "Number") then (jio (Number.longValue (((javaCast value :: Number.Number))))) else old))


convert_overload3 :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> Float -> o2 -> IO (Float)
convert_overload3 object_ a1 a2 = jmethod object_ "convert_overload3" (\() -> (convert_overload3_impl (javaCast object_ :: GDVariableNameUtil))) () a1 (jtoObject a2)

convert_overload3_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> Float -> o2 -> IO (Float)
convert_overload3_super object_ a1 a2 = (convert_overload3_impl (javaCast object_ :: GDVariableNameUtil)) a1 (jtoObject a2)

convert_overload3_impl :: GDVariableNameUtil -> Float -> JavaObject -> IO (Float)
convert_overload3_impl this !old valueObject_ = do
        let value = jtoObject valueObject_
        jpure ((if (javaInstanceOf value "Number") then (jio (Number.floatValue (((javaCast value :: Number.Number))))) else old))


convert_overload4 :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> Double -> o2 -> IO (Double)
convert_overload4 object_ a1 a2 = jmethod object_ "convert_overload4" (\() -> (convert_overload4_impl (javaCast object_ :: GDVariableNameUtil))) () a1 (jtoObject a2)

convert_overload4_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> Double -> o2 -> IO (Double)
convert_overload4_super object_ a1 a2 = (convert_overload4_impl (javaCast object_ :: GDVariableNameUtil)) a1 (jtoObject a2)

convert_overload4_impl :: GDVariableNameUtil -> Double -> JavaObject -> IO (Double)
convert_overload4_impl this !old valueObject_ = do
        let value = jtoObject valueObject_
        jpure ((if (javaInstanceOf value "Number") then (jio (Number.doubleValue (((javaCast value :: Number.Number))))) else old))


convert_overload5 :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> Bool -> o2 -> IO (Bool)
convert_overload5 object_ a1 a2 = jmethod object_ "convert_overload5" (\() -> (convert_overload5_impl (javaCast object_ :: GDVariableNameUtil))) () a1 (jtoObject a2)

convert_overload5_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> Bool -> o2 -> IO (Bool)
convert_overload5_super object_ a1 a2 = (convert_overload5_impl (javaCast object_ :: GDVariableNameUtil)) a1 (jtoObject a2)

convert_overload5_impl :: GDVariableNameUtil -> Bool -> JavaObject -> IO (Bool)
convert_overload5_impl this !old valueObject_ = do
        let value = jtoObject valueObject_
        jpure ((if (javaInstanceOf value "Boolean") then ((javaCast value :: Bool)) else old))


arrayValue :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o2) => this_ -> o1 -> o2 -> IO (JavaObject)
arrayValue object_ a1 a2 = jmethod object_ "arrayValue" (\() -> (arrayValue_impl (javaCast object_ :: GDVariableNameUtil))) () (jtoObject a1) (jtoObject a2)

arrayValue_super :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o2) => this_ -> o1 -> o2 -> IO (JavaObject)
arrayValue_super object_ a1 a2 = (arrayValue_impl (javaCast object_ :: GDVariableNameUtil)) (jtoObject a1) (jtoObject a2)

arrayValue_impl :: GDVariableNameUtil -> JavaObject -> JavaObject -> IO (JavaObject)
arrayValue_impl this currentObject_ valueObject_ = do
    let current = jtoObject currentObject_
    let value = jtoObject valueObject_
    javaCatchReturn $ do
        when ((value /= javaNull) && ((jio (jobjectGetClass current)) == (jio (jobjectGetClass value)))) $ do
            javaReturn ((jtoObject (javaCast value :: JavaObject)))
        jpure ((jtoObject current))


convert_overload6 :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> String -> o2 -> IO (String)
convert_overload6 object_ a1 a2 = jmethod object_ "convert_overload6" (\() -> (convert_overload6_impl (javaCast object_ :: GDVariableNameUtil))) () a1 (jtoObject a2)

convert_overload6_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> String -> o2 -> IO (String)
convert_overload6_super object_ a1 a2 = (convert_overload6_impl (javaCast object_ :: GDVariableNameUtil)) a1 (jtoObject a2)

convert_overload6_impl :: GDVariableNameUtil -> String -> JavaObject -> IO (String)
convert_overload6_impl this !old valueObject_ = do
        let value = jtoObject valueObject_
        (Any.toString value)


