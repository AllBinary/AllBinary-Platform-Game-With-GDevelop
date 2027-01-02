{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDSettingsDialogItem where

import Prelude hiding (id)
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
import qualified GDSettingsDialog -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified JSONObject -- org.json.me.JSONObject

default (Int, Int64, Double)

data GDSettingsDialogItem = GDSettingsDialogItem
    { header_ :: JavaHeader
    , kind :: IORef (Int)
    , id :: IORef (String)
    , low :: IORef (Double)
    , high :: IORef (Double)
    , step :: IORef (Double)
    , initial :: IORef (Double)
    , choices :: IORef (JavaArray (String))
    , suffix :: IORef (String)
    , value :: IORef (Double)
    }

instance JavaNull GDSettingsDialogItem where
    javaNull = javaNullRecord "GDSettingsDialogItem"

instance JavaEquals GDSettingsDialogItem where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSettingsDialogItem where
    (==) = jrecordEquals

instance JavaObjectClass GDSettingsDialogItem where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDSettingsDialogItem"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "kind" GDSettingsDialogItem a where
    jfieldOf object = object.kind

instance (a ~ (String)) => JavaFieldOf.JFieldOf "id" GDSettingsDialogItem a where
    jfieldOf object = object.id

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "low" GDSettingsDialogItem a where
    jfieldOf object = object.low

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "high" GDSettingsDialogItem a where
    jfieldOf object = object.high

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "step" GDSettingsDialogItem a where
    jfieldOf object = object.step

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "initial" GDSettingsDialogItem a where
    jfieldOf object = object.initial

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "choices" GDSettingsDialogItem a where
    jfieldOf object = object.choices

instance (a ~ (String)) => JavaFieldOf.JFieldOf "suffix" GDSettingsDialogItem a where
    jfieldOf object = object.suffix

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "value" GDSettingsDialogItem a where
    jfieldOf object = object.value

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDSettingsDialogItem
newRecord_ = do
    header_ <- newJavaHeader
    kind <- newIORef 0
    id <- newIORef ""
    low <- newIORef 0.0
    high <- newIORef 0.0
    step <- newIORef 0.0
    initial <- newIORef 0.0
    choices <- newIORef javaNull
    suffix <- newIORef ""
    value <- newIORef 0.0
    let this = GDSettingsDialogItem header_ kind id low high step initial choices suffix value
    jregisterLevel header_ this
    jregisterMethod header_ "assign" (\() -> assign_impl this)
    jregisterMethod header_ "label" (\() -> label_impl this)
    pure this

initFields_ :: GDSettingsDialogItem -> IO ()
initFields_ this = do
    pure ()

new_8 :: Int -> String -> Double -> Double -> Double -> Double -> JavaArray (String) -> String -> IO GDSettingsDialogItem
new_8 kind id low high step initial choices suffix = do
    this <- newRecord_
    init_8 this kind id low high step initial choices suffix
    pure this

init_8 :: GDSettingsDialogItem -> Int -> String -> Double -> Double -> Double -> Double -> JavaArray (String) -> String -> IO ()
init_8 this kind id low high step initial choices suffix = do
        initFields_ this
        jset (this).kind (kind)
        jset (this).id (jforceString (id))
        jset (this).low (low)
        jset (this).high ((jmax (low) (high)))
        jset (this).step ((if (step > ((0 :: Double))) then step else (1 :: Double)))
        jset (this).initial (initial)
        jset (this).choices (choices)
        jset (this).suffix (jforceString (suffix))
        Control.Monad.void (GDSettingsDialogItem.assign this initial)
        pure ()


assign :: (JavaObjectClass this_) => this_ -> Double -> IO (())
assign object_ a1 = jmethod object_ "assign" (\() -> (assign_impl (javaCast object_ :: GDSettingsDialogItem))) () a1

assign_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
assign_super object_ a1 = (assign_impl (javaCast object_ :: GDSettingsDialogItem)) a1

assign_impl :: GDSettingsDialogItem -> Double -> IO (())
assign_impl this !requested = do
        hoisted_N66615 <- jpure ((jget (this).low))
        snapped <- jpure ((hoisted_N66615 + (((Prelude.fromIntegral (jroundd (((requested - (jget (this).low))) / (jget (this).step))))) * (jget (this).step))))
        hoisted_N66783 <- jpure ((jget (this).low))
        hoisted_N66815 <- jpure ((jget (this).high))
        jset (this).value ((jmax (hoisted_N66783) (jmin (hoisted_N66815) (((Prelude.fromIntegral (jroundd (snapped * 1000000.0)))) / 1000000.0))))
        pure ()


label :: (JavaObjectClass this_) => this_ -> IO (String)
label object_ = jmethod object_ "label" (\() -> (label_impl (javaCast object_ :: GDSettingsDialogItem))) ()

label_super :: (JavaObjectClass this_) => this_ -> IO (String)
label_super object_ = (label_impl (javaCast object_ :: GDSettingsDialogItem))

label_impl :: GDSettingsDialogItem -> IO (String)
label_impl this = do
    javaCatchReturn $ do
        readIORef (this).kind >>= \javaGuardValue_ -> when (javaGuardValue_ == GDSettingsDialog.tOGGLE) $ do
            javaReturn ((if ((jget (this).value) >= 0.5) then "On" else "Off"))
        when (((jget (this).kind) == GDSettingsDialog.cHOICE) && ((jlength (jget (this).choices)) > 0)) $ do
            javaReturn ((jstringTrim (jindex ((jget (this).choices)) ((jd2i (jget (this).value))))))
        hoisted_N67200 <- jpure ((jget (this).value))
        hoisted_N67222 <- jpure ((jget (this).value))
        jpure ((jconcatStrings [(((if (hoisted_N67200 == ((Prelude.fromIntegral (jd2l hoisted_N67222)))) then (javaToString (jd2l (jget (this).value))) else (javaToString (jget (this).value))))), ((jget (this).suffix))]))


