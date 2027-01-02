{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPanelControls where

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
import qualified Range -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDPanelControls = GDPanelControls
    { header_ :: JavaHeader
    , values :: IORef (WeakHashMap.WeakHashMap)
    , pending :: IORef (WeakHashMap.WeakHashMap)
    }

instance JavaNull GDPanelControls where
    javaNull = javaNullRecord "GDPanelControls"

instance JavaEquals GDPanelControls where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPanelControls where
    (==) = jrecordEquals

instance JavaObjectClass GDPanelControls where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPanelControls"

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "values" GDPanelControls a where
    jfieldOf object = object.values

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "pending" GDPanelControls a where
    jfieldOf object = object.pending

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPanelControls
newRecord_ = do
    header_ <- newJavaHeader
    values <- newIORef javaNull
    pending <- newIORef javaNull
    let this = GDPanelControls header_ values pending
    jregisterLevel header_ this
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "set" (\() -> set_impl this)
    jregisterMethod header_ "get" (\() -> get_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    pure this

initFields_ :: GDPanelControls -> IO ()
initFields_ this = do
    jset this.values =<< (WeakHashMap.new_)
    jset this.pending =<< (WeakHashMap.new_)
    pure ()

new_ :: IO GDPanelControls
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPanelControls -> IO ()
init_ this = do
    initFields_ this


update :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> BasicArrayList.BasicArrayList -> Double -> Double -> Double -> Double -> IO (())
update object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: GDPanelControls))) () a1 a2 a3 a4 a5 a6

update_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> BasicArrayList.BasicArrayList -> Double -> Double -> Double -> Double -> IO (())
update_super object_ a1 a2 a3 a4 a5 a6 = (update_impl (javaCast object_ :: GDPanelControls)) a1 a2 a3 a4 a5 a6

update_impl :: GDPanelControls -> GDInstructionState.GDInstructionState -> BasicArrayList.BasicArrayList -> Double -> Double -> Double -> Double -> IO (())
update_impl this state sliders !min !max !step !initial = do
        forM_ [0 .. (jio (BasicArrayList.size sliders)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N66763 <- (BasicArrayList.get sliders i)
            slider <- jpure ((javaCast hoisted_N66763 :: GDGameLayer.GDGameLayer))
            (WeakHashMap.containsKey ((jget (this).values)) slider) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                range <- (Range.new_3 min max step)
                Control.Monad.void (WeakHashMap.put ((jget (this).values)) slider range)
                hoisted_N67036 <- (WeakHashMap.containsKey ((jget (this).pending)) slider)
                Control.Monad.void (Range.assign range slider (if hoisted_N67036 then ((javaCast (jio (WeakHashMap.remove ((jget (this).pending)) slider)) :: Double)) else initial))
            hoisted_N67164 <- (WeakHashMap.get ((jget (this).values)) slider)
            range <- jpure ((javaCast hoisted_N67164 :: Range.Range))
            (GDInstructionState.enabled state slider "PanelSpriteSlider") >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                (GDGameLayer.value slider) >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget (range).percent)) $ do
                    Control.Monad.void (GDGameLayer.setValue slider (jget (range).percent))
                throwIO JavaContinue
            (GDInstructionState.pressing state slider) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                x <- (GDInstructionState.pressingX state slider)
                hoisted_N67714 <- (GDGameLayer.getX2 slider)
                hoisted_N67733 <- (GDGameLayer.getXP slider)
                width <- jpure ((jmax (1) (jint (hoisted_N67714 - hoisted_N67733))))
                hoisted_N67873 <- (GDGameLayer.getXP slider)
                Control.Monad.void (Range.assign range slider (min + ((((max - min)) * ((Prelude.fromIntegral ((jint (x - hoisted_N67873)))))) / ((Prelude.fromIntegral width)))))
            else (GDGameLayer.value slider) >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget (range).percent)) $ do
                hoisted_N67565 <- (GDGameLayer.value slider)
                Control.Monad.void (Range.assign range slider (min + ((((max - min)) * ((Prelude.fromIntegral hoisted_N67565))) / 100.0)))
        pure ()


set :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
set object_ a1 a2 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: GDPanelControls))) () a1 a2

set_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
set_super object_ a1 a2 = (set_impl (javaCast object_ :: GDPanelControls)) a1 a2

set_impl :: GDPanelControls -> GDGameLayer.GDGameLayer -> Double -> IO (())
set_impl this layer !value = do
        (WeakHashMap.containsKey ((jget (this).values)) layer) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            hoisted_N68291 <- (WeakHashMap.get ((jget (this).values)) layer)
            Control.Monad.void (Range.assign (((javaCast hoisted_N68291 :: Range.Range))) layer value)
        else do
            Control.Monad.void (WeakHashMap.put ((jget (this).pending)) layer (Prelude.realToFrac value :: Double))
        pure ()


get :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
get object_ a1 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: GDPanelControls))) () a1

get_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
get_super object_ a1 = (get_impl (javaCast object_ :: GDPanelControls)) a1

get_impl :: GDPanelControls -> GDGameLayer.GDGameLayer -> IO (Double)
get_impl this layer = do
        hoisted_N68438 <- (WeakHashMap.containsKey ((jget (this).values)) layer)
        jpure ((if hoisted_N68438 then (jget (((javaCast (jio (WeakHashMap.get ((jget (this).values)) layer)) :: Range.Range))).value) else (Prelude.fromIntegral (jio (GDGameLayer.value layer)))))


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDPanelControls))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDPanelControls))

reset_impl :: GDPanelControls -> IO (())
reset_impl this = do
        Control.Monad.void (WeakHashMap.clear ((jget (this).values)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).pending)))
        pure ()

-- Java nested class Range: move it to its own module Range

