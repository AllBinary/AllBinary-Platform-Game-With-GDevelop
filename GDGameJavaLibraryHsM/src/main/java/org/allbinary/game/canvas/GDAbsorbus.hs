{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDAbsorbus where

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
import qualified GDPhysicsWorld -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data GDAbsorbus = GDAbsorbus
    { header_ :: JavaHeader
    }

instance JavaNull GDAbsorbus where
    javaNull = javaNullRecord "GDAbsorbus"

instance JavaEquals GDAbsorbus where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDAbsorbus where
    (==) = jrecordEquals

instance JavaObjectClass GDAbsorbus where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDAbsorbus"

rEFERENCE_DIAMETER :: Float
rEFERENCE_DIAMETER = 124.0

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDAbsorbus
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDAbsorbus header_
    jregisterLevel header_ this
    pure this

initFields_ :: GDAbsorbus -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDAbsorbus
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDAbsorbus -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


selected :: ArrayList.ArrayList -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> Bool -> IO (GDGameLayer.GDGameLayer)
selected candidates picked !slot !newest = do
    javaCatchReturn $ do
        when (((slot >= 0) && (slot < (jlength picked))) && (jio (ArrayList.contains candidates (jindex picked (slot))))) $ do
            javaReturn ((jindex picked (slot)))
        jpure (picked) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \candidate -> javaIteration (pure ()) $ do
            when (((jget candidate) /= javaNull) && (jio (ArrayList.contains candidates (jget candidate)))) $ do
                javaReturn ((jget candidate))
        hoisted_N66024 <- (ArrayList.get candidates (if newest then (jint ((jio (ArrayList.size candidates)) - 1)) else 0))
        jpure ((javaCast hoisted_N66024 :: GDGameLayer.GDGameLayer))


-- throws Exception
execute :: GDInstruction.GDInstruction -> String -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> Int -> IO (Bool)
execute data_ !action picked !sourceSlot !targetSlot = do
    javaCatchReturn $ do
        place <- jpure ((action == "Absorbus::PlaceImage"))
        remove <- jpure ((action == "Absorbus::RemoveWithImage"))
        sources <- (ArrayList.new_)
        targets <- (ArrayList.new_)
        hoisted_N66503 <- (GDInstruction.p data_ 1)
        Control.Monad.void (GDInstruction.collect data_ (hoisted_N66503) sources)
        hoisted_N66566 <- (GDInstruction.p data_ (if (place || remove) then 2 else 3))
        Control.Monad.void (GDInstruction.collect data_ (hoisted_N66566) targets)
        (ArrayList.isEmpty sources) >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (ArrayList.isEmpty targets))) $ do
            javaReturn (False :: Bool)
        first <- (GDAbsorbus.selected sources picked sourceSlot place)
        (GDGameLayer.isDestroyed first) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (False :: Bool)
        when remove $ do
            attached <- newIORef =<< jpure (False :: Bool)
            jpure (targets) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \image -> javaIteration (pure ()) $ do
                when ((Prelude.not (jio (GDGameLayer.isDestroyed ((jget image))))) && (jio (GDInstructionState.attached ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)) (jget image) first))) $ do
                    Control.Monad.void (GDGameLayer.setDestroyed ((jget image)) True)
                    jset attached (True)
            readIORef attached >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDGameLayer.setDestroyed first True)
            javaReturn ((jget attached) :: Bool)
        second <- (GDAbsorbus.selected targets picked targetSlot place)
        when ((second == first) || (jio (GDGameLayer.isDestroyed second))) $ do
            javaReturn (False :: Bool)
        when place $ do
            scale <- jpure ((((Prelude.fromIntegral (jget ((jget (first).gdObject)).width))) / GDAbsorbus.rEFERENCE_DIAMETER))
            jset ((jget (second).gdObject)).scaleX (scale)
            jset ((jget (second).gdObject)).scaleY (scale)
            Control.Monad.void (GDGameLayer.setScalable second)
            hoisted_N67572 <- (GDObject.centerX ((jget (first).gdObject)))
            hoisted_N67602 <- (GDObject.centerY ((jget (first).gdObject)))
            Control.Monad.void (GDAbsorbus.center second (hoisted_N67572) (hoisted_N67602))
            javaReturn (True :: Bool)
        physics <- (GDInstructionState.physics ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)))
        (GDPhysicsWorld.ready physics) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        hoisted_N67782 <- (GDObject.centerX ((jget (second).gdObject)))
        hoisted_N67812 <- (GDObject.centerX ((jget (first).gdObject)))
        dx <- jpure ((Prelude.fromIntegral (jint (hoisted_N67782 - hoisted_N67812))))
        hoisted_N67883 <- (GDObject.centerY ((jget (second).gdObject)))
        hoisted_N67913 <- (GDObject.centerY ((jget (first).gdObject)))
        dy <- jpure ((Prelude.fromIntegral (jint (hoisted_N67883 - hoisted_N67913))))
        vx <- (GDPhysicsWorld.velocity_j2 physics first True)
        vy <- (GDPhysicsWorld.velocity_j2 physics first False)
        otherX <- (GDPhysicsWorld.velocity_j2 physics second True)
        otherY <- (GDPhysicsWorld.velocity_j2 physics second False)
        when (action == "Absorbus::AreGoingNearer") $ do
            javaReturn ((((dx * ((vx - otherX))) + (dy * ((vy - otherY)))) > ((0 :: Double))) :: Bool)
        diameter <- jpure ((Prelude.fromIntegral (jget ((jget (first).gdObject)).width)))
        other <- jpure ((Prelude.fromIntegral (jget ((jget (second).gdObject)).width)))
        reduced <- jpure ((jmax (0 :: Double) ((((2 :: Double)) * (jhypot dx dy)) - diameter)))
        when ((reduced >= other) || (diameter <= ((0 :: Double)))) $ do
            javaReturn (False :: Bool)
        original <- jpure ((diameter * diameter))
        transferred <- jpure (((other * other) - (reduced * reduced)))
        total <- jpure ((original + transferred))
        Control.Monad.void (GDAbsorbus.resize physics first (jint (Prelude.fromIntegral (jroundd (Prelude.sqrt total)))))
        Control.Monad.void (GDAbsorbus.resize physics second (jint (Prelude.fromIntegral (jroundd reduced))))
        Control.Monad.void (GDPhysicsWorld.velocity_j3 physics first ((((vx * original) + (otherX * transferred))) / total) ((((vy * original) + (otherY * transferred))) / total))
        jpure (True)


-- throws Exception
center :: GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
center layer !x !y = do
        hoisted_N69487 <- (GDGameLayer.getXP layer)
        hoisted_N69516 <- (GDObject.centerX ((jget (layer).gdObject)))
        hoisted_N69557 <- (GDGameLayer.getYP layer)
        hoisted_N69586 <- (GDObject.centerY ((jget (layer).gdObject)))
        hoisted_N69617 <- (GDGameLayer.getZP layer)
        Control.Monad.void (GDGameLayer.setPosition layer (jint ((jint (hoisted_N69487 + x)) - hoisted_N69516)) (jint ((jint (hoisted_N69557 + y)) - hoisted_N69586)) (hoisted_N69617))
        Control.Monad.void (GDGameLayer.updateGDObject layer (0 :: Int64))
        pure ()


-- throws Exception
resize :: GDPhysicsWorld.GDPhysicsWorld -> GDGameLayer.GDGameLayer -> Int -> IO (())
resize physics layer !size = do
        anyType <- jpure ((jget (layer).gdObject))
        x <- (GDObject.centerX anyType)
        y <- (GDObject.centerY anyType)
        jset (anyType).scaleX (((jget (anyType).scaleX) * ((Prelude.fromIntegral size) / ((Prelude.fromIntegral (jmax (1) (jget (anyType).width)))))))
        jset (anyType).scaleY (((jget (anyType).scaleY) * ((Prelude.fromIntegral size) / ((Prelude.fromIntegral (jmax (1) (jget (anyType).height)))))))
        Control.Monad.void (GDObject.updateSize anyType size size)
        Control.Monad.void (GDGameLayer.updateSize layer)
        Control.Monad.void (GDGameLayer.setScalable layer)
        Control.Monad.void (GDAbsorbus.center layer x y)
        Control.Monad.void (GDPhysicsWorld.resizeCircle physics layer size)
        pure ()


