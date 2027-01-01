{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDLevelSelector where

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
import qualified GDWorldImage -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDLevelSelector = GDLevelSelector
    { header_ :: JavaHeader
    , positions :: IORef (JavaArray (Int))
    , total :: IORef (Int)
    , slots :: IORef (Int)
    , atlas :: IORef (JavaArray (Image.Image))
    , showStars :: IORef (Bool)
    , stars :: IORef (JavaArray (Any.Any))
    , unlocked :: IORef (Int)
    , chosen :: IORef (Int)
    , page :: IORef (Int)
    }

instance JavaNull GDLevelSelector where
    javaNull = javaNullRecord "GDLevelSelector"

instance JavaEquals GDLevelSelector where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDLevelSelector where
    (==) = jrecordEquals

instance JavaObjectClass GDLevelSelector where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDLevelSelector"

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "positions" GDLevelSelector a where
    jfieldOf object = object.positions

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "total" GDLevelSelector a where
    jfieldOf object = object.total

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "slots" GDLevelSelector a where
    jfieldOf object = object.slots

instance (a ~ (JavaArray (Image.Image))) => JavaFieldOf.JFieldOf "atlas" GDLevelSelector a where
    jfieldOf object = object.atlas

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "showStars" GDLevelSelector a where
    jfieldOf object = object.showStars

instance (a ~ (JavaArray (Any.Any))) => JavaFieldOf.JFieldOf "stars" GDLevelSelector a where
    jfieldOf object = object.stars

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "unlocked" GDLevelSelector a where
    jfieldOf object = object.unlocked

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "chosen" GDLevelSelector a where
    jfieldOf object = object.chosen

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "page" GDLevelSelector a where
    jfieldOf object = object.page

nONE :: GDLevelSelector
{-# NOINLINE nONE #-}
nONE = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDLevelSelector
newRecord_ = do
    header_ <- newJavaHeader
    positions <- newIORef javaNull
    total <- newIORef 0
    slots <- newIORef 0
    atlas <- newIORef javaNull
    showStars <- newIORef False
    stars <- newIORef javaNull
    unlocked <- newIORef 0
    chosen <- newIORef 0
    page <- newIORef 0
    let this = GDLevelSelector header_ positions total slots atlas showStars stars unlocked chosen page
    jregisterLevel header_ this
    jregisterMethod header_ "setStars" (\() -> setStars_impl this)
    jregisterMethod header_ "goToLevel" (\() -> goToLevel_impl this)
    jregisterMethod header_ "click" (\() -> click_impl this)
    jregisterMethod header_ "region" (\() -> region_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDLevelSelector -> IO ()
initFields_ this = do
    jset this.stars ((jnewArray (0) javaNull))
    pure ()

new_ :: IO GDLevelSelector
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDLevelSelector -> IO ()
init_ this = do
        initFields_ this
        jset (this).positions ((jnewArray (0) 0 :: JavaArray (Int)))
        jset (this).total (0)
        jset (this).slots (0)
        jset (this).atlas ((jnewArray (0) javaNull))
        jset (this).showStars (False)
        pure ()

new_5 :: String -> Int -> Int -> Bool -> JavaArray (Int) -> IO GDLevelSelector
new_5 resource count available showStars positions = do
    this <- newRecord_
    init_5 this resource count available showStars positions
    pure this

init_5 :: GDLevelSelector -> String -> Int -> Int -> Bool -> JavaArray (Int) -> IO ()
init_5 this resource count available showStars positions = do
        initFields_ this
        jset (this).positions (positions)
        jset (this).total (count)
        jset (this).unlocked (available)
        jset (this).slots ((jint ((jidiv (jlength positions) 2) - 3)))
        jset (this).showStars (showStars)
        hoisted_N66367 <- (GDWorldImage.load resource)
        jset (this).atlas ((jarrayFromList [hoisted_N66367]))
        pure ()


setStars :: (JavaObjectClass this_) => this_ -> JavaArray (Any.Any) -> IO (())
setStars object_ a1 = jmethod object_ "setStars" (\() -> (setStars_impl (javaCast object_ :: GDLevelSelector))) () a1

setStars_super :: (JavaObjectClass this_) => this_ -> JavaArray (Any.Any) -> IO (())
setStars_super object_ a1 = (setStars_impl (javaCast object_ :: GDLevelSelector)) a1

setStars_impl :: GDLevelSelector -> JavaArray (Any.Any) -> IO (())
setStars_impl this values = do
        jset (this).stars (values)
        pure ()


goToLevel :: (JavaObjectClass this_) => this_ -> Int -> IO (())
goToLevel object_ a1 = jmethod object_ "goToLevel" (\() -> (goToLevel_impl (javaCast object_ :: GDLevelSelector))) () a1

goToLevel_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
goToLevel_super object_ a1 = (goToLevel_impl (javaCast object_ :: GDLevelSelector)) a1

goToLevel_impl :: GDLevelSelector -> Int -> IO (())
goToLevel_impl this !level = do
        readIORef (this).slots >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            jset (this).page ((jidiv (jmax (0) (jint ((jmin (level) (jget (this).total)) - 1))) (jget (this).slots)))
        pure ()


click :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
click object_ a1 a2 = jmethod object_ "click" (\() -> (click_impl (javaCast object_ :: GDLevelSelector))) () a1 a2

click_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
click_super object_ a1 a2 = (click_impl (javaCast object_ :: GDLevelSelector)) a1 a2

click_impl :: GDLevelSelector -> Int -> Int -> IO (())
click_impl this !x !y = do
    javaCatchReturn $ do
        forM_ [0 .. (jint ((jget (this).slots) + 2)) - 1] $ \i -> javaIteration (pure ()) $ do
            dx <- jpure ((jint (x - (jindex ((jget (this).positions)) ((jint (i * 2)))))))
            dy <- jpure ((jint (y - (jindex ((jget (this).positions)) ((jint ((jint (i * 2)) + 1)))))))
            size <- jpure ((if (i < (jget (this).slots)) then 96 else 64))
            when ((((dx < 0) || (dy < 0)) || (dx >= size)) || (dy >= size)) $ do
                throwIO JavaContinue
            if (i == (jget (this).slots)) then do
                jset (this).page ((jmax (0) (jint ((jget (this).page) - 1))))
            else if (i > (jget (this).slots)) then do
                when ((jint (((jint ((jget (this).page) + 1))) * (jget (this).slots))) < (jget (this).total)) $ do
                    jset (this).page (jint ((jget (this).page) + 1))
            else do
                level <- jpure ((jint ((jint ((jint ((jget (this).page) * (jget (this).slots))) + i)) + 1)))
                when ((level <= (jget (this).unlocked)) && (level <= (jget (this).total))) $ do
                    jset (this).chosen (level)
            javaReturn (())
    pure ()


region :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> IO (())
region object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "region" (\() -> (region_impl (javaCast object_ :: GDLevelSelector))) () a1 a2 a3 a4 a5 a6

region_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> IO (())
region_super object_ a1 a2 a3 a4 a5 a6 = (region_impl (javaCast object_ :: GDLevelSelector)) a1 a2 a3 a4 a5 a6

region_impl :: GDLevelSelector -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> IO (())
region_impl this graphics !index !width !height !x !y = do
        Control.Monad.void (Graphics.drawRegion graphics (jindex ((jget (this).atlas)) (0)) (jint ((jirem index 10) * 96)) (jint ((jidiv index 10) * 96)) width height 0 x y (Graphics.tOP Data.Bits..|. Graphics.lEFT))
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDLevelSelector))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDLevelSelector)) a1 a2 a3

paint_impl :: GDLevelSelector -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this graphics !x !y = do
        Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [0 .. (jget (this).slots) - 1] $ \i -> javaIteration (pure ()) $ do
            level <- jpure ((jint ((jint ((jint ((jget (this).page) * (jget (this).slots))) + i)) + 1)))
            when (level > (jget (this).total)) $ do
                throwIO JavaBreak
            left <- jpure ((jint (x + (jindex ((jget (this).positions)) ((jint (2 * i)))))))
            top <- jpure ((jint (y + (jindex ((jget (this).positions)) ((jint ((jint (2 * i)) + 1)))))))
            Control.Monad.void (GDLevelSelector.region this graphics (if (level <= (jget (this).unlocked)) then level else 0) 96 96 left top)
            readIORef (this).showStars >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                hoisted_N68454 <- jpure ((jlength (jget (this).stars)))
                score <- jpure ((if ((level <= hoisted_N68454) && (javaInstanceOf (jindex ((jget (this).stars)) ((jint (level - 1)))) "Number")) then (jio (Number.intValue (((javaCast (jindex ((jget (this).stars)) ((jint (level - 1)))) :: Number.Number))))) else 0))
                hoisted_N68623 <- jpure ((jget (this).total))
                Control.Monad.void (GDLevelSelector.region this graphics (jint ((jint (hoisted_N68623 + 1)) + (jmax (0) (jmin (3) (score))))) 91 35 (jint (left + 2)) (jint (top + 98)))
        readIORef (this).total >>= \javaGuardValue_ -> when (javaGuardValue_ > (jget (this).slots)) $ do
            Control.Monad.void (GDLevelSelector.region this graphics (jint ((jint ((jget (this).total) + 7)) + (jget (this).page))) 96 40 (jint (x + (jindex ((jget (this).positions)) ((jint ((jlength (jget (this).positions)) - 2)))))) (jint (y + (jindex ((jget (this).positions)) ((jint ((jlength (jget (this).positions)) - 1)))))))
            forM_ [0 .. 2 - 1] $ \i -> javaIteration (pure ()) $ do
                offset <- jpure ((jint (2 * ((jint ((jget (this).slots) + i))))))
                Control.Monad.void (GDLevelSelector.region this graphics (jint ((jint ((jget (this).total) + 5)) + i)) 64 64 (jint (x + (jindex ((jget (this).positions)) (offset)))) (jint (y + (jindex ((jget (this).positions)) ((jint (offset + 1)))))))
        pure ()


