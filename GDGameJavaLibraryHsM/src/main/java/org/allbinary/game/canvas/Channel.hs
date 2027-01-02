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
module Channel where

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
import qualified GDGlobals -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified HashSet -- java.util.HashSet
import qualified Control -- javax.microedition.media.Control
import qualified RateControl -- javax.microedition.media.control.RateControl
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified Player -- javax.microedition.media.Player
import qualified CompositeSound -- org.allbinary.media.audio.CompositeSound
import qualified NoPlayer -- org.allbinary.media.audio.NoPlayer
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified PlayerComposite -- org.allbinary.media.audio.PlayerComposite
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil

default (Int, Int64, Double)

data Channel = Channel
    { header_ :: JavaHeader
    , jouter :: IORef (GDGlobals.GDGlobals)
    , player :: IORef (PlayerComposite.PlayerComposite)
    , volume :: IORef (Int)
    , volumeFraction :: IORef (Double)
    , paused :: IORef (Bool)
    , spatial :: IORef (Bool)
    , x :: IORef (Double)
    , y :: IORef (Double)
    , z :: IORef (Double)
    }

instance JavaNull Channel where
    javaNull = javaNullRecord "Channel"

instance JavaEquals Channel where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Channel where
    (==) = jrecordEquals

instance JavaObjectClass Channel where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Channel"

instance (a ~ (GDGlobals.GDGlobals)) => JavaFieldOf.JFieldOf "jouter" Channel a where
    jfieldOf object = object.jouter

instance (a ~ (PlayerComposite.PlayerComposite)) => JavaFieldOf.JFieldOf "player" Channel a where
    jfieldOf object = object.player

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "volume" Channel a where
    jfieldOf object = object.volume

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "volumeFraction" Channel a where
    jfieldOf object = object.volumeFraction

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "paused" Channel a where
    jfieldOf object = object.paused

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "spatial" Channel a where
    jfieldOf object = object.spatial

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "x" Channel a where
    jfieldOf object = object.x

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "y" Channel a where
    jfieldOf object = object.y

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "z" Channel a where
    jfieldOf object = object.z

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Channel
newRecord_ = do
    header_ <- newJavaHeader
    jouter <- newIORef javaNull
    player <- newIORef javaNull
    volume <- newIORef 0
    volumeFraction <- newIORef 0.0
    paused <- newIORef False
    spatial <- newIORef False
    x <- newIORef 0.0
    y <- newIORef 0.0
    z <- newIORef 0.0
    let this = Channel header_ jouter player volume volumeFraction paused spatial x y z
    jregisterLevel header_ this
    jregisterMethod header_ "setVolume" (\() -> setVolume_impl this)
    pure this

initFields_ :: Channel -> IO ()
initFields_ this = do
    pure ()


setVolume :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setVolume object_ a1 = jmethod object_ "setVolume" (\() -> (setVolume_impl (javaCast object_ :: Channel))) () a1

setVolume_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setVolume_super object_ a1 = (setVolume_impl (javaCast object_ :: Channel)) a1

setVolume_impl :: Channel -> Int -> IO (())
setVolume_impl this !volume = do
    javaCatchReturn $ do
        jset (this).volume (volume)
        readIORef (this).spatial >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (GDGlobals.setPlaybackVolume ((jget (this).jouter)) (jget (this).player) volume)
            javaReturn (())
        dx <- jpure (((jget (this).x) - (jget ((jget (this).jouter)).listenerX)))
        dy <- jpure (((jget (this).y) - (jget ((jget (this).jouter)).listenerY)))
        dz <- jpure (((jget (this).z) - (jget ((jget (this).jouter)).listenerZ)))
        distance <- jpure ((Prelude.sqrt (((dx * dx) + (dy * dy)) + (dz * dz))))
        horizontal <- jpure ((jhypot dx dz))
        pan <- jpure ((if (horizontal == ((0 :: Double))) then (0 :: Double) else (dx / horizontal)))
        hoisted_N66869 <- jpure ((jget ((jget (this).jouter)).masterVolumeField))
        hoisted_N66892 <- jpure ((jget ((jget (this).jouter)).soundShare))
        level <- jpure ((((((Prelude.fromIntegral volume)) * hoisted_N66869) * ((Prelude.fromIntegral hoisted_N66892))) / ((((10000 :: Double)) * (jmax (1 :: Double) (distance))))))
        angle <- jpure (((((pan + ((1 :: Double)))) * (Prelude.pi :: Double)) / ((4 :: Double))))
        Control.Monad.void (PlayerComposite.setVolume ((jget (this).player)) (jint (Prelude.fromIntegral (jroundd (level * (Prelude.cos angle))))) (jint (Prelude.fromIntegral (jroundd (level * (Prelude.sin angle))))))
    pure ()

new_3 :: GDGlobals.GDGlobals -> PlayerComposite.PlayerComposite -> Int -> IO Channel
new_3 jouter player volume = do
    this <- newRecord_
    init_3 this jouter player volume
    pure this

init_3 :: Channel -> GDGlobals.GDGlobals -> PlayerComposite.PlayerComposite -> Int -> IO ()
init_3 this jouter player volume = do
        initFields_ this
        jset (this).jouter (jouter)
        jset (this).player (player)
        jset (this).volume (volume)
        pure ()


