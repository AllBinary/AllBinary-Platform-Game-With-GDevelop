{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDHedgehogMotionBody where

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
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject

default (Int, Int64, Double)

data GDHedgehogMotionBody = GDHedgehogMotionBody
    { header_ :: JavaHeader
    , x :: IORef (Double)
    , y :: IORef (Double)
    , vx :: IORef (Double)
    , vy :: IORef (Double)
    , grounded :: IORef (Bool)
    , placed :: IORef (Bool)
    , left :: IORef (Bool)
    , right :: IORef (Bool)
    , jump :: IORef (Bool)
    , previousJump :: IORef (Bool)
    }

instance JavaNull GDHedgehogMotionBody where
    javaNull = javaNullRecord "GDHedgehogMotionBody"

instance JavaEquals GDHedgehogMotionBody where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDHedgehogMotionBody where
    (==) = jrecordEquals

instance JavaObjectClass GDHedgehogMotionBody where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDHedgehogMotionBody"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x" GDHedgehogMotionBody a where
    jfieldOf object = object.x

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y" GDHedgehogMotionBody a where
    jfieldOf object = object.y

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vx" GDHedgehogMotionBody a where
    jfieldOf object = object.vx

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vy" GDHedgehogMotionBody a where
    jfieldOf object = object.vy

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "grounded" GDHedgehogMotionBody a where
    jfieldOf object = object.grounded

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "placed" GDHedgehogMotionBody a where
    jfieldOf object = object.placed

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "left" GDHedgehogMotionBody a where
    jfieldOf object = object.left

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "right" GDHedgehogMotionBody a where
    jfieldOf object = object.right

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "jump" GDHedgehogMotionBody a where
    jfieldOf object = object.jump

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "previousJump" GDHedgehogMotionBody a where
    jfieldOf object = object.previousJump

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDHedgehogMotionBody
newRecord_ = do
    header_ <- newJavaHeader
    x <- newIORef 0.0
    y <- newIORef 0.0
    vx <- newIORef 0.0
    vy <- newIORef 0.0
    grounded <- newIORef False
    placed <- newIORef False
    left <- newIORef False
    right <- newIORef False
    jump <- newIORef False
    previousJump <- newIORef False
    let this = GDHedgehogMotionBody header_ x y vx vy grounded placed left right jump previousJump
    jregisterLevel header_ this
    pure this

initFields_ :: GDHedgehogMotionBody -> IO ()
initFields_ this = do
    pure ()

new_1 :: GDGameLayer.GDGameLayer -> IO GDHedgehogMotionBody
new_1 layer = do
    this <- newRecord_
    init_1 this layer
    pure this

init_1 :: GDHedgehogMotionBody -> GDGameLayer.GDGameLayer -> IO ()
init_1 this layer = do
        initFields_ this
        hoisted_N65911 <- (GDGameLayer.getXP layer)
        jset (this).x ((Prelude.fromIntegral hoisted_N65911))
        hoisted_N65959 <- (GDGameLayer.getYP layer)
        jset (this).y ((Prelude.fromIntegral hoisted_N65959))
        pure ()


