{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDHedgehogMotionProfile where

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
import qualified ArrayList -- java.util.ArrayList
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data GDHedgehogMotionProfile = GDHedgehogMotionProfile
    { header_ :: JavaHeader
    , edges :: IORef (ArrayList.ArrayList)
    }

instance JavaNull GDHedgehogMotionProfile where
    javaNull = javaNullRecord "GDHedgehogMotionProfile"

instance JavaEquals GDHedgehogMotionProfile where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDHedgehogMotionProfile where
    (==) = jrecordEquals

instance JavaObjectClass GDHedgehogMotionProfile where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDHedgehogMotionProfile"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "edges" GDHedgehogMotionProfile a where
    jfieldOf object = object.edges

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDHedgehogMotionProfile
newRecord_ = do
    header_ <- newJavaHeader
    edges <- newIORef javaNull
    let this = GDHedgehogMotionProfile header_ edges
    jregisterLevel header_ this
    jregisterMethod header_ "support" (\() -> support_impl this)
    pure this

initFields_ :: GDHedgehogMotionProfile -> IO ()
initFields_ this = do
    jset this.edges =<< (ArrayList.new_)
    pure ()

new_1 :: String -> IO GDHedgehogMotionProfile
new_1 encoded = do
    this <- newRecord_
    init_1 this encoded
    pure this

init_1 :: GDHedgehogMotionProfile -> String -> IO ()
init_1 this encoded = do
        initFields_ this
        index <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> readIORef index >>= \javaGuardValue_ -> when (javaGuardValue_ < (Prelude.length encoded)) $ javaIteration (loop) $ do
            edge <- jpure ((jnewArray (4) 0 :: JavaArray (Int)))
            forM_ [0 .. (jlength edge) - 1] $ \i -> javaIteration (pure ()) $ do
                end <- jpure ((jstringIndexOf encoded ',' (jget index)))
                assignedValue <- (jparseInt (Prelude.take ((end) - ((jget index))) (Prelude.drop ((jget index)) encoded)))
                jsetIndex edge (i) (assignedValue)
                jset index ((jint (end + 1)))
            Control.Monad.void (ArrayList.add ((jget (this).edges)) edge)
        pure ()


support :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> IO (Double)
support object_ a1 a2 a3 a4 = jmethod object_ "support" (\() -> (support_impl (javaCast object_ :: GDHedgehogMotionProfile))) () a1 a2 a3 a4

support_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> IO (Double)
support_super object_ a1 a2 a3 a4 = (support_impl (javaCast object_ :: GDHedgehogMotionProfile)) a1 a2 a3 a4

support_impl :: GDHedgehogMotionProfile -> Double -> Double -> Double -> Double -> IO (Double)
support_impl this !x !bottom !above !below = do
        nearest <- newIORef =<< jpure ((1 / 0 :: Double) :: Double)
        forM_ [0 .. (jio (ArrayList.size ((jget (this).edges)))) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N66329 <- (ArrayList.get ((jget (this).edges)) i)
            edge <- jpure ((javaCast hoisted_N66329 :: JavaArray (Int)))
            when ((x < ((Prelude.fromIntegral (jindex edge (0))))) || (x >= ((Prelude.fromIntegral (jindex edge (2)))))) $ do
                throwIO JavaContinue
            y <- jpure ((((Prelude.fromIntegral (jindex edge (1)))) + ((((x - ((Prelude.fromIntegral (jindex edge (0)))))) * ((Prelude.fromIntegral ((jint ((jindex edge (3)) - (jindex edge (1)))))))) / ((Prelude.fromIntegral ((jint ((jindex edge (2)) - (jindex edge (0))))))))))
            when (((bottom - above) <= y) && (y <= (bottom + below))) $ do
                jset nearest ((jmin (jget nearest) (y)))
        jpure ((jget nearest))


