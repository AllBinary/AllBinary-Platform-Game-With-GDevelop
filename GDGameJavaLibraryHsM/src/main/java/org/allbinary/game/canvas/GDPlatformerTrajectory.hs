{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPlatformerTrajectory where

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

default (Int, Int64, Double)

data GDPlatformerTrajectory = GDPlatformerTrajectory
    { header_ :: JavaHeader
    }

instance JavaNull GDPlatformerTrajectory where
    javaNull = javaNullRecord "GDPlatformerTrajectory"

instance JavaEquals GDPlatformerTrajectory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPlatformerTrajectory where
    (==) = jrecordEquals

instance JavaObjectClass GDPlatformerTrajectory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPlatformerTrajectory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPlatformerTrajectory
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDPlatformerTrajectory header_
    jregisterLevel header_ this
    pure this

initFields_ :: GDPlatformerTrajectory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDPlatformerTrajectory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPlatformerTrajectory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


jumpY :: Double -> Double -> Double -> Double -> Double -> IO (Double)
jumpY !time !sustain !speed !gravity !maxFall = do
    javaCatchReturn $ do
        when (gravity <= 0.0) $ do
            javaReturn (((Prelude.negate speed) * time) :: Double)
        fallTime <- jpure ((jmin (time) (maxFall / gravity)))
        falling <- jpure (((((gravity * fallTime) * fallTime) / 2.0) + (maxFall * ((time - fallTime)))))
        held <- jpure ((jmin (time) (sustain)))
        decay <- jpure ((jmin (time - held) (speed / gravity)))
        jpure (((falling - (speed * ((held + decay)))) + (((gravity * decay) * decay) / 2.0)))


peakTime :: Double -> Double -> Double -> Double -> IO (Double)
peakTime !sustain !speed !gravity !maxFall = do
    javaCatchReturn $ do
        when (gravity <= 0.0) $ do
            javaReturn (0.0 :: Double)
        when (speed <= (jmin (maxFall) (gravity * sustain))) $ do
            javaReturn ((speed / gravity) :: Double)
        peak <- jpure ((((sustain + (speed / gravity))) / 2.0))
        when (peak <= (maxFall / gravity)) $ do
            javaReturn (peak :: Double)
        jpure ((sustain + (((speed - maxFall)) / gravity)))


speedForHeight :: Double -> Double -> Double -> Double -> IO (Double)
speedForHeight !height !sustain !gravity !maxFall = do
    javaCatchReturn $ do
        when (gravity <= 0.0) $ do
            javaReturn (0.0 :: Double)
        energy <- jpure (((2.0 * (Prelude.abs height)) * gravity))
        heldSpeed <- jpure ((Prelude.sqrt energy))
        change <- jpure ((gravity * sustain))
        when (heldSpeed <= (jmin (change) (maxFall))) $ do
            javaReturn (heldSpeed :: Double)
        common <- jpure ((Prelude.sqrt (2.0 * (((change * change) + energy)))))
        when (common <= (2.0 * maxFall)) $ do
            javaReturn ((common - change) :: Double)
        jpure (((maxFall - change) + (Prelude.sqrt (jmax (0) (((change * change) + energy) - (maxFall * maxFall))))))


crossingTime :: Double -> Bool -> Double -> Double -> Double -> Double -> IO (Double)
crossingTime !y !descending !sustain !speed !gravity !maxFall = do
    javaCatchReturn $ do
        when ((gravity <= 0.0) || (maxFall <= 0.0)) $ do
            javaReturn (0.0 :: Double)
        peak <- (GDPlatformerTrajectory.peakTime (sustain) (speed) (gravity) (maxFall))
        when (y <= (jio (GDPlatformerTrajectory.jumpY (peak) (sustain) (speed) (gravity) (maxFall)))) $ do
            javaReturn (peak :: Double)
        when ((Prelude.not descending) && (y >= 0.0)) $ do
            javaReturn (0.0 :: Double)
        left <- newIORef =<< jpure ((if descending then peak else 0) :: Double)
        right <- newIORef =<< jpure ((if descending then (jmax (sustain + (speed / gravity)) (maxFall / gravity)) else peak) :: Double)
        when descending $ do
            terminalY <- (GDPlatformerTrajectory.jumpY (jget right) (sustain) (speed) (gravity) (maxFall))
            when (y >= terminalY) $ do
                javaReturn (((jget right) + (((y - terminalY)) / maxFall)) :: Double)
        forM_ [0 .. 48 - 1] $ \i -> javaIteration (pure ()) $ do
            middle <- jpure (((((jget left) + (jget right))) / 2.0))
            if ((((jio (GDPlatformerTrajectory.jumpY (middle) (sustain) (speed) (gravity) (maxFall))) < y)) == descending) then do
                jset left (middle)
            else do
                jset right (middle)
        jpure (((((jget left) + (jget right))) / 2.0))


