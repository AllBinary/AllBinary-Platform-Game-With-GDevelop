{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDRectanglePath where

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
import qualified GDGameLayer -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang

default (Int, Int64, Double)

data GDRectanglePath = GDRectanglePath
    { header_ :: JavaHeader
    , left :: IORef (Double)
    , right :: IORef (Double)
    , top :: IORef (Double)
    , bottom :: IORef (Double)
    , horizontal :: IORef (Double)
    , vertical :: IORef (Double)
    , progress :: IORef (Double)
    , easing :: IORef (String)
    , previousX :: IORef (Int)
    , previousY :: IORef (Int)
    , clockwise :: IORef (Bool)
    }

instance JavaNull GDRectanglePath where
    javaNull = javaNullRecord "GDRectanglePath"

instance JavaEquals GDRectanglePath where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDRectanglePath where
    (==) = jrecordEquals

instance JavaObjectClass GDRectanglePath where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDRectanglePath"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "left" GDRectanglePath a where
    jfieldOf object = object.left

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "right" GDRectanglePath a where
    jfieldOf object = object.right

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "top" GDRectanglePath a where
    jfieldOf object = object.top

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "bottom" GDRectanglePath a where
    jfieldOf object = object.bottom

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "horizontal" GDRectanglePath a where
    jfieldOf object = object.horizontal

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "vertical" GDRectanglePath a where
    jfieldOf object = object.vertical

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "progress" GDRectanglePath a where
    jfieldOf object = object.progress

instance (a ~ (String)) => JavaFieldOf.JFieldOf "easing" GDRectanglePath a where
    jfieldOf object = object.easing

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "previousX" GDRectanglePath a where
    jfieldOf object = object.previousX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "previousY" GDRectanglePath a where
    jfieldOf object = object.previousY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "clockwise" GDRectanglePath a where
    jfieldOf object = object.clockwise

eMPTY :: GDRectanglePath
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDRectanglePath
newRecord_ = do
    header_ <- newJavaHeader
    left <- newIORef 0.0
    right <- newIORef 0.0
    top <- newIORef 0.0
    bottom <- newIORef 0.0
    horizontal <- newIORef 0.0
    vertical <- newIORef 0.0
    progress <- newIORef 0.0
    easing <- newIORef ""
    previousX <- newIORef 0
    previousY <- newIORef 0
    clockwise <- newIORef False
    let this = GDRectanglePath header_ left right top bottom horizontal vertical progress easing previousX previousY clockwise
    jregisterLevel header_ this
    jregisterMethod header_ "duration" (\() -> duration_impl this)
    jregisterMethod header_ "nearestCorner" (\() -> nearestCorner_impl this)
    jregisterMethod header_ "corner" (\() -> corner_impl this)
    jregisterMethod header_ "edge" (\() -> edge_impl this)
    jregisterMethod header_ "matches" (\() -> matches_impl this)
    jregisterMethod header_ "value" (\() -> value_impl this)
    jregisterMethod header_ "toggle" (\() -> toggle_impl this)
    jregisterMethod header_ "set" (\() -> set_impl this)
    jregisterMethod header_ "ease" (\() -> ease_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    pure this

initFields_ :: GDRectanglePath -> IO ()
initFields_ this = do
    jset this.easing ("")
    pure ()

new_ :: IO GDRectanglePath
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDRectanglePath -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()

new_8 :: GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Bool -> String -> String -> IO GDRectanglePath
new_8 layer width height horizontal vertical clockwise corner easing = do
    this <- newRecord_
    init_8 this layer width height horizontal vertical clockwise corner easing
    pure this

init_8 :: GDRectanglePath -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Bool -> String -> String -> IO ()
init_8 this layer width height horizontal vertical clockwise corner easing = do
        initFields_ this
        assignedValue <- (GDGameLayer.getXP layer)
        jset (this).previousX (assignedValue)
        assignedValue <- (GDGameLayer.getYP layer)
        jset (this).previousY (assignedValue)
        hoisted_N66086 <- jpure ((jget (this).previousX))
        jset (this).left ((((Prelude.fromIntegral hoisted_N66086)) - ((if (Data.List.isInfixOf "right" corner) then width else (0 :: Double)))))
        hoisted_N66196 <- jpure ((jget (this).previousY))
        jset (this).top ((((Prelude.fromIntegral hoisted_N66196)) - ((if (Data.List.isPrefixOf "Bottom" corner) then height else (0 :: Double)))))
        jset (this).right (((jget (this).left) + width))
        jset (this).bottom (((jget (this).top) + height))
        jset (this).horizontal ((jmax (0.001) (horizontal)))
        jset (this).vertical ((jmax (0.001) (vertical)))
        jset (this).clockwise (clockwise)
        jset (this).easing (jforceString (easing))
        Control.Monad.void (GDRectanglePath.corner this corner)
        pure ()


duration :: (JavaObjectClass this_) => this_ -> IO (Double)
duration object_ = jmethod object_ "duration" (\() -> (duration_impl (javaCast object_ :: GDRectanglePath))) ()

duration_super :: (JavaObjectClass this_) => this_ -> IO (Double)
duration_super object_ = (duration_impl (javaCast object_ :: GDRectanglePath))

duration_impl :: GDRectanglePath -> IO (Double)
duration_impl this = do
        jpure ((((2 :: Double)) * (((jget (this).horizontal) + (jget (this).vertical)))))


nearestCorner :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
nearestCorner object_ a1 a2 = jmethod object_ "nearestCorner" (\() -> (nearestCorner_impl (javaCast object_ :: GDRectanglePath))) () a1 a2

nearestCorner_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
nearestCorner_super object_ a1 a2 = (nearestCorner_impl (javaCast object_ :: GDRectanglePath)) a1 a2

nearestCorner_impl :: GDRectanglePath -> Double -> Double -> IO (())
nearestCorner_impl this !x !y = do
        hoisted_N66935 <- jpure ((jget (this).right))
        rightSide <- jpure (((Prelude.abs (hoisted_N66935 - x)) < (Prelude.abs ((jget (this).left) - x))))
        hoisted_N67071 <- jpure ((jget (this).bottom))
        bottomSide <- jpure (((Prelude.abs (hoisted_N67071 - y)) < (Prelude.abs ((jget (this).top) - y))))
        if bottomSide then do
            Control.Monad.void (GDRectanglePath.corner this (if rightSide then "Bottom-right corner" else "Bottom-left corner"))
        else do
            Control.Monad.void (GDRectanglePath.corner this (if rightSide then "Top-right corner" else "Top-left corner"))
        pure ()


corner :: (JavaObjectClass this_) => this_ -> String -> IO (())
corner object_ a1 = jmethod object_ "corner" (\() -> (corner_impl (javaCast object_ :: GDRectanglePath))) () a1

corner_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
corner_super object_ a1 = (corner_impl (javaCast object_ :: GDRectanglePath)) a1

corner_impl :: GDRectanglePath -> String -> IO (())
corner_impl this !corner = do
        case corner of
            switchValue | switchValue == "Top-right corner" -> do
                hoisted_N67409 <- jpure ((jget (this).horizontal))
                hoisted_N67424 <- (GDRectanglePath.duration this)
                jset (this).progress ((hoisted_N67409 / hoisted_N67424))
                pure ()
            switchValue | switchValue == "Bottom-right corner" -> do
                jset (this).progress (0.5)
                pure ()
            switchValue | switchValue == "Bottom-left corner" -> do
                hoisted_N67551 <- jpure ((jget (this).horizontal))
                hoisted_N67566 <- (GDRectanglePath.duration this)
                jset (this).progress ((0.5 + (hoisted_N67551 / hoisted_N67566)))
                pure ()
            _ -> do
                jset (this).progress ((0 :: Double))
        pure ()


edge :: (JavaObjectClass this_) => this_ -> IO (Int)
edge object_ = jmethod object_ "edge" (\() -> (edge_impl (javaCast object_ :: GDRectanglePath))) ()

edge_super :: (JavaObjectClass this_) => this_ -> IO (Int)
edge_super object_ = (edge_impl (javaCast object_ :: GDRectanglePath))

edge_impl :: GDRectanglePath -> IO (Int)
edge_impl this = do
    javaCatchReturn $ do
        hoisted_N67710 <- jpure ((jget (this).progress))
        hoisted_N67725 <- (GDRectanglePath.duration this)
        t <- jpure ((hoisted_N67710 * hoisted_N67725))
        when (t < (jget (this).horizontal)) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        when (t < ((jget (this).horizontal) + (jget (this).vertical))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (1) :: Int32) :: Int) :: Int)
        when (t < ((((2 :: Double)) * (jget (this).horizontal)) + (jget (this).vertical))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (2) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (3) :: Int32) :: Int))


matches :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
matches object_ a1 = jmethod object_ "matches" (\() -> (matches_impl (javaCast object_ :: GDRectanglePath))) () a1

matches_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
matches_super object_ a1 = (matches_impl (javaCast object_ :: GDRectanglePath)) a1

matches_impl :: GDRectanglePath -> String -> IO (Bool)
matches_impl this !condition = do
    javaCatchReturn $ do
        edge <- (GDRectanglePath.edge this)
        moving <- jpure ((jirem ((jint (edge + ((if (jget (this).clockwise) then 0 else 2))))) 4))
        case condition of
            switchValue | switchValue == "IsMovingClockwise" -> do
                javaReturn ((jget (this).clockwise) :: Bool)
            switchValue | switchValue == "IsMovingRight" -> do
                javaReturn ((moving == 0) :: Bool)
            switchValue | switchValue == "IsMovingDown" -> do
                javaReturn ((moving == 1) :: Bool)
            switchValue | switchValue == "IsMovingLeft" -> do
                javaReturn ((moving == 2) :: Bool)
            switchValue | switchValue == "IsMovingUp" -> do
                javaReturn ((moving == 3) :: Bool)
            switchValue | switchValue == "IsOnTop" -> do
                javaReturn ((edge == 0) :: Bool)
            switchValue | switchValue == "IsOnRight" -> do
                javaReturn ((edge == 1) :: Bool)
            switchValue | switchValue == "IsOnBottom" -> do
                javaReturn ((edge == 2) :: Bool)
            switchValue | switchValue == "IsOnLeft" -> do
                javaReturn ((edge == 3) :: Bool)
            _ -> do
                javaThrow ((JavaException "IllegalArgumentException" condition))


value :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
value object_ a1 = jmethod object_ "value" (\() -> (value_impl (javaCast object_ :: GDRectanglePath))) () a1

value_super :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
value_super object_ a1 = (value_impl (javaCast object_ :: GDRectanglePath)) a1

value_impl :: GDRectanglePath -> String -> IO (Double)
value_impl this !property = do
    javaCatchReturn $ do
        case property of
            switchValue | switchValue == "HorizontalEdgeDuration" -> do
                javaReturn ((jget (this).horizontal) :: Double)
            switchValue | switchValue == "VerticalEdgeDuration" -> do
                javaReturn ((jget (this).vertical) :: Double)
            switchValue | switchValue == "Left" -> do
                javaReturn ((jget (this).left) :: Double)
            switchValue | switchValue == "Right" -> do
                javaReturn ((jget (this).right) :: Double)
            switchValue | switchValue == "Top" -> do
                javaReturn ((jget (this).top) :: Double)
            switchValue | switchValue == "Bottom" -> do
                javaReturn ((jget (this).bottom) :: Double)
            switchValue | switchValue == "Width" -> do
                javaReturn (((jget (this).right) - (jget (this).left)) :: Double)
            switchValue | switchValue == "Height" -> do
                javaReturn (((jget (this).bottom) - (jget (this).top)) :: Double)
            switchValue | switchValue == "LoopDuration" -> do
                javaReturn =<< (GDRectanglePath.duration this)
            switchValue | switchValue == "CurrentTime" -> do
                hoisted_N69033 <- jpure ((jget (this).progress))
                hoisted_N69048 <- (GDRectanglePath.duration this)
                javaReturn ((hoisted_N69033 * hoisted_N69048) :: Double)
            _ -> do
                javaThrow ((JavaException "IllegalArgumentException" property))


toggle :: (JavaObjectClass this_) => this_ -> IO (())
toggle object_ = jmethod object_ "toggle" (\() -> (toggle_impl (javaCast object_ :: GDRectanglePath))) ()

toggle_super :: (JavaObjectClass this_) => this_ -> IO (())
toggle_super object_ = (toggle_impl (javaCast object_ :: GDRectanglePath))

toggle_impl :: GDRectanglePath -> IO (())
toggle_impl this = do
        jset (this).clockwise ((Prelude.not (jget (this).clockwise)))
        pure ()


set :: (JavaObjectClass this_) => this_ -> String -> Double -> IO (())
set object_ a1 a2 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: GDRectanglePath))) () a1 a2

set_super :: (JavaObjectClass this_) => this_ -> String -> Double -> IO (())
set_super object_ a1 a2 = (set_impl (javaCast object_ :: GDRectanglePath)) a1 a2

set_impl :: GDRectanglePath -> String -> Double -> IO (())
set_impl this !property !value = do
        case property of
            switchValue | switchValue == "SetLeft" -> do
                jset (this).left (value)
                pure ()
            switchValue | switchValue == "SetRight" -> do
                jset (this).right (value)
                pure ()
            switchValue | switchValue == "SetTop" -> do
                jset (this).top (value)
                pure ()
            switchValue | switchValue == "SetBottom" -> do
                jset (this).bottom (value)
                pure ()
            switchValue | switchValue == "SetHorizontalEdgeDuration" -> do
                jset (this).horizontal ((jmax (0.001) (value)))
                pure ()
            switchValue | switchValue == "SetVerticalEdgeDuration" -> do
                jset (this).vertical ((jmax (0.001) (value)))
                pure ()
            _ -> do
                javaThrow ((JavaException "IllegalArgumentException" property))
        pure ()


ease :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
ease object_ a1 = jmethod object_ "ease" (\() -> (ease_impl (javaCast object_ :: GDRectanglePath))) () a1

ease_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
ease_super object_ a1 = (ease_impl (javaCast object_ :: GDRectanglePath)) a1

ease_impl :: GDRectanglePath -> Double -> IO (Double)
ease_impl this !t = do
    javaCatchReturn $ do
        when ("easeInOutSine" == (jget (this).easing)) $ do
            javaReturn ((((((1 :: Double)) - (Prelude.cos ((Prelude.pi :: Double) * t)))) * 0.5) :: Double)
        when ("easeInOutBack" == (jget (this).easing)) $ do
            s <- jpure ((1.70158 * 1.525))
            x <- jpure ((if (t < 0.5) then (((2 :: Double)) * t) else ((((2 :: Double)) * t) - ((2 :: Double)))))
            javaReturn ((if (t < 0.5) then (((x * x) * (((((s + ((1 :: Double)))) * x) - s))) / ((2 :: Double))) else (((((x * x) * (((((s + ((1 :: Double)))) * x) + s))) + ((2 :: Double)))) / ((2 :: Double)))) :: Double)
        when ("easeInOutQuad" == (jget (this).easing)) $ do
            javaReturn ((if (t < 0.5) then ((((2 :: Double)) * t) * t) else (((1 :: Double)) - ((((2 :: Double)) * ((((1 :: Double)) - t))) * ((((1 :: Double)) - t))))) :: Double)
        jpure (t)


-- throws Exception
step :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
step object_ a1 a2 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDRectanglePath))) () a1 a2

step_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
step_super object_ a1 a2 = (step_impl (javaCast object_ :: GDRectanglePath)) a1 a2

step_impl :: GDRectanglePath -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
step_impl this layer !millis = do
    javaCatchReturn $ do
        when (this == GDRectanglePath.eMPTY) $ do
            javaReturn (())
        hoisted_N70726 <- (GDGameLayer.getXP layer)
        dx <- jpure ((jint (hoisted_N70726 - (jget (this).previousX))))
        hoisted_N70796 <- (GDGameLayer.getYP layer)
        dy <- jpure ((jint (hoisted_N70796 - (jget (this).previousY))))
        jset (this).left (((jget (this).left) + (Prelude.fromIntegral dx)))
        jset (this).right (((jget (this).right) + (Prelude.fromIntegral dx)))
        jset (this).top (((jget (this).top) + (Prelude.fromIntegral dy)))
        jset (this).bottom (((jget (this).bottom) + (Prelude.fromIntegral dy)))
        hoisted_N71002 <- (GDRectanglePath.duration this)
        time <- jpure ((hoisted_N71002 * (jget (this).progress)))
        edge <- (GDRectanglePath.edge this)
        x <- newIORef =<< jpure ((jget (this).left) :: Double)
        y <- newIORef =<< jpure ((jget (this).top) :: Double)
        width <- jpure (((jget (this).right) - (jget (this).left)))
        height <- jpure (((jget (this).bottom) - (jget (this).top)))
        case edge of
            switchValue | switchValue == 0 -> do
                hoisted_N71356 <- (GDRectanglePath.ease this (time / (jget (this).horizontal)))
                jset x (((jget x) + (width * hoisted_N71356)))
                pure ()
            switchValue | switchValue == 1 -> do
                jset x ((jget (this).right))
                hoisted_N71496 <- (GDRectanglePath.ease this (((time - (jget (this).horizontal))) / (jget (this).vertical)))
                jset y (((jget y) + (height * hoisted_N71496)))
                pure ()
            switchValue | switchValue == 2 -> do
                jset y ((jget (this).bottom))
                hoisted_N71653 <- jpure ((jget (this).right))
                hoisted_N71682 <- (GDRectanglePath.ease this ((((time - (jget (this).horizontal)) - (jget (this).vertical))) / (jget (this).horizontal)))
                jset x ((hoisted_N71653 - (width * hoisted_N71682)))
                pure ()
            switchValue | switchValue == 3 -> do
                hoisted_N71827 <- jpure ((jget (this).bottom))
                hoisted_N71856 <- (GDRectanglePath.ease this ((((time - (((2 :: Double)) * (jget (this).horizontal))) - (jget (this).vertical))) / (jget (this).vertical)))
                jset y ((hoisted_N71827 - (height * hoisted_N71856)))
                pure ()
            _ -> do
                javaThrow ((JavaException "IllegalStateException" ""))
        jset (this).previousX ((jint (Prelude.fromIntegral (jroundd (jget x)))))
        jset (this).previousY ((jint (Prelude.fromIntegral (jroundd (jget y)))))
        Control.Monad.void (GDObject.setX ((jget (layer).gdObject)) (jget (this).previousX))
        Control.Monad.void (GDObject.setY ((jget (layer).gdObject)) (jget (this).previousY))
        Control.Monad.void (GDGameLayer.updatePosition layer)
        hoisted_N72310 <- jpure ((jget (this).clockwise))
        hoisted_N72380 <- (GDRectanglePath.duration this)
        jset (this).progress (((jget (this).progress) + (((Prelude.fromIntegral (((Prelude.fromIntegral ((if hoisted_N72310 then 1 else (Prelude.negate 1))))) * millis))) / ((((1000 :: Double)) * hoisted_N72380)))))
        jset (this).progress (((jget (this).progress) - (Prelude.fromIntegral (Prelude.floor (jget (this).progress) :: Integer) :: Double)))
    pure ()


