{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDFieldPath where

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
import qualified Arrays -- java.util.Arrays
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDMarchingField -- org.allbinary.game.layer.GDMarchingField
import qualified GDPrimitiveDrawing -- org.allbinary.game.layer.GDPrimitiveDrawing

default (Int, Int64, Double)

data GDFieldPath = GDFieldPath
    { header_ :: JavaHeader
    , width :: IORef (Double)
    , height :: IORef (Double)
    , minimumLength :: IORef (Double)
    , x :: IORef (JavaArray (Double))
    , y :: IORef (JavaArray (Double))
    , count :: IORef (Int)
    , frame :: IORef (Int64)
    , length :: IORef (Double)
    , start :: IORef (Bool)
    , vertex :: IORef (Bool)
    , done :: IORef (Bool)
    , drawing :: IORef (Bool)
    , hitX :: IORef (Double)
    , hitY :: IORef (Double)
    }

instance JavaNull GDFieldPath where
    javaNull = javaNullRecord "GDFieldPath"

instance JavaEquals GDFieldPath where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDFieldPath where
    (==) = jrecordEquals

instance JavaObjectClass GDFieldPath where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDFieldPath"

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "width" GDFieldPath a where
    jfieldOf object = object.width

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "height" GDFieldPath a where
    jfieldOf object = object.height

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "minimumLength" GDFieldPath a where
    jfieldOf object = object.minimumLength

instance (a ~ (JavaArray (Double))) => JavaFieldOf.JFieldOf "x" GDFieldPath a where
    jfieldOf object = object.x

instance (a ~ (JavaArray (Double))) => JavaFieldOf.JFieldOf "y" GDFieldPath a where
    jfieldOf object = object.y

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "count" GDFieldPath a where
    jfieldOf object = object.count

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "frame" GDFieldPath a where
    jfieldOf object = object.frame

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "length" GDFieldPath a where
    jfieldOf object = object.length

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "start" GDFieldPath a where
    jfieldOf object = object.start

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "vertex" GDFieldPath a where
    jfieldOf object = object.vertex

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "done" GDFieldPath a where
    jfieldOf object = object.done

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "drawing" GDFieldPath a where
    jfieldOf object = object.drawing

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "hitX" GDFieldPath a where
    jfieldOf object = object.hitX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "hitY" GDFieldPath a where
    jfieldOf object = object.hitY

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDFieldPath
newRecord_ = do
    header_ <- newJavaHeader
    width <- newIORef 0.0
    height <- newIORef 0.0
    minimumLength <- newIORef 0.0
    x <- newIORef javaNull
    y <- newIORef javaNull
    count <- newIORef 0
    frame <- newIORef 0
    length <- newIORef 0.0
    start <- newIORef False
    vertex <- newIORef False
    done <- newIORef False
    drawing <- newIORef False
    hitX <- newIORef 0.0
    hitY <- newIORef 0.0
    let this = GDFieldPath header_ width height minimumLength x y count frame length start vertex done drawing hitX hitY
    jregisterLevel header_ this
    jregisterMethod header_ "append" (\() -> append_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    jregisterMethod header_ "condition" (\() -> condition_impl this)
    jregisterMethod header_ "crossed" (\() -> crossed_impl this)
    jregisterMethod header_ "intersects" (\() -> intersects_impl this)
    jregisterMethod header_ "deposit" (\() -> deposit_impl this)
    jregisterMethod header_ "display" (\() -> display_impl this)
    pure this

initFields_ :: GDFieldPath -> IO ()
initFields_ this = do
    jset this.x ((jnewArray (32) 0.0 :: JavaArray (Double)))
    jset this.y ((jnewArray (32) 0.0 :: JavaArray (Double)))
    jset this.frame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    pure ()

new_3 :: Double -> Double -> Double -> IO GDFieldPath
new_3 width height minimumLength = do
    this <- newRecord_
    init_3 this width height minimumLength
    pure this

init_3 :: GDFieldPath -> Double -> Double -> Double -> IO ()
init_3 this width height minimumLength = do
        initFields_ this
        jset (this).width ((jmax (1 :: Double) (width)))
        jset (this).height ((jmax (1 :: Double) (height)))
        jset (this).minimumLength (minimumLength)
        pure ()


append :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
append object_ a1 a2 = jmethod object_ "append" (\() -> (append_impl (javaCast object_ :: GDFieldPath))) () a1 a2

append_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
append_super object_ a1 a2 = (append_impl (javaCast object_ :: GDFieldPath)) a1 a2

append_impl :: GDFieldPath -> Double -> Double -> IO (())
append_impl this !x !y = do
        readIORef (this).count >>= \javaGuardValue_ -> when (javaGuardValue_ == (jlength (jget (this).x))) $ do
            assignedValue <- (Arrays.copyOf (jget (this).x) (jint ((jget (this).count) * 2)))
            jset (this).x (assignedValue)
            assignedValue <- (Arrays.copyOf (jget (this).y) (jint ((jget (this).count) * 2)))
            jset (this).y (assignedValue)
        readIORef (this).count >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            jset (this).length (((jget (this).length) + (jhypot ((jindex ((jget (this).x)) ((jint ((jget (this).count) - 1)))) - x) ((jindex ((jget (this).y)) ((jint ((jget (this).count) - 1)))) - y))))
        jsetIndex ((jget (this).x)) ((jget (this).count)) (x)
        jsetIndex ((jget (this).y)) ((jget (this).count)) (y)
        jset (this).count (jint ((jget (this).count) + 1))
        pure ()


reset :: (JavaObjectClass this_) => this_ -> Bool -> Double -> Double -> IO (())
reset object_ a1 a2 a3 = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDFieldPath))) () a1 a2 a3

reset_super :: (JavaObjectClass this_) => this_ -> Bool -> Double -> Double -> IO (())
reset_super object_ a1 a2 a3 = (reset_impl (javaCast object_ :: GDFieldPath)) a1 a2 a3

reset_impl :: GDFieldPath -> Bool -> Double -> Double -> IO (())
reset_impl this !down !x !y = do
        jset (this).start (False)
        jset (this).vertex (False)
        jset (this).done (False)
        jset (this).drawing (down)
        jset (this).count (0)
        jset (this).length ((0 :: Double))
        when down $ do
            Control.Monad.void (GDFieldPath.append this (x) (y))
        pure ()


step :: (JavaObjectClass this_) => this_ -> Int64 -> Bool -> Double -> Double -> IO (Bool)
step object_ a1 a2 a3 a4 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDFieldPath))) () a1 a2 a3 a4

step_super :: (JavaObjectClass this_) => this_ -> Int64 -> Bool -> Double -> Double -> IO (Bool)
step_super object_ a1 a2 a3 a4 = (step_impl (javaCast object_ :: GDFieldPath)) a1 a2 a3 a4

step_impl :: GDFieldPath -> Int64 -> Bool -> Double -> Double -> IO (Bool)
step_impl this !frame !down !x !y = do
    javaCatchReturn $ do
        readIORef (this).frame >>= \javaGuardValue_ -> when (javaGuardValue_ == frame) $ do
            javaReturn (False :: Bool)
        jset (this).frame (frame)
        jset (this).start (False)
        jset (this).vertex (False)
        jset (this).done (False)
        if ((Prelude.not (jget (this).drawing)) && down) then do
            Control.Monad.void (GDFieldPath.reset this True (x) (y))
            jset (this).start (True)
        else readIORef (this).drawing >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            last <- jpure ((jint ((jget (this).count) - 1)))
            when (((Prelude.fromIntegral (Prelude.floor (x / (jget (this).width)) :: Integer) :: Double) /= (Prelude.fromIntegral (Prelude.floor ((jindex ((jget (this).x)) (last)) / (jget (this).width)) :: Integer) :: Double)) || ((Prelude.fromIntegral (Prelude.floor (y / (jget (this).height)) :: Integer) :: Double) /= (Prelude.fromIntegral (Prelude.floor ((jindex ((jget (this).y)) (last)) / (jget (this).height)) :: Integer) :: Double))) $ do
                Control.Monad.void (GDFieldPath.append this (x) (y))
                jset (this).vertex (True)
            when (Prelude.not down) $ do
                jset (this).drawing (False)
                jset (this).done (((jget (this).length) >= (jget (this).minimumLength)))
                jset (this).vertex (False)
        jpure (True)


condition :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
condition object_ a1 = jmethod object_ "condition" (\() -> (condition_impl (javaCast object_ :: GDFieldPath))) () a1

condition_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
condition_super object_ a1 = (condition_impl (javaCast object_ :: GDFieldPath)) a1

condition_impl :: GDFieldPath -> String -> IO (Bool)
condition_impl this !type_ = do
    javaCatchReturn $ do
        when (Data.List.isSuffixOf "::PathIsStarted" type_) $ do
            javaReturn ((jget (this).start) :: Bool)
        when (Data.List.isSuffixOf "::VertexIsAdded" type_) $ do
            javaReturn ((jget (this).vertex) :: Bool)
        when (Data.List.isSuffixOf "::PathIsDone" type_) $ do
            javaReturn ((jget (this).done) :: Bool)
        when (Data.List.isSuffixOf "::IsDrawingPath" type_) $ do
            javaReturn ((jget (this).drawing) :: Bool)
        when (Data.List.isSuffixOf "::PathIsLongEnough" type_) $ do
            javaReturn (((jget (this).length) >= (jget (this).minimumLength)) :: Bool)
        when (Data.List.isSuffixOf "::HasIntersection" type_) $ do
            javaReturn =<< (GDFieldPath.crossed this)
        jpure (False)


crossed :: (JavaObjectClass this_) => this_ -> IO (Bool)
crossed object_ = jmethod object_ "crossed" (\() -> (crossed_impl (javaCast object_ :: GDFieldPath))) ()

crossed_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
crossed_super object_ = (crossed_impl (javaCast object_ :: GDFieldPath))

crossed_impl :: GDFieldPath -> IO (Bool)
crossed_impl this = do
    javaCatchReturn $ do
        last <- jpure ((jint ((jget (this).count) - 1)))
        when (last < 3) $ do
            javaReturn (False :: Bool)
        ax <- jpure ((jindex ((jget (this).x)) ((jint (last - 1)))))
        ay <- jpure ((jindex ((jget (this).y)) ((jint (last - 1)))))
        dx <- jpure (((jindex ((jget (this).x)) (last)) - ax))
        dy <- jpure (((jindex ((jget (this).y)) (last)) - ay))
        forM_ [1 .. (jint (last - 1)) - 1] $ \i -> javaIteration (pure ()) $ do
            ex <- jpure (((jindex ((jget (this).x)) (i)) - (jindex ((jget (this).x)) ((jint (i - 1))))))
            ey <- jpure (((jindex ((jget (this).y)) (i)) - (jindex ((jget (this).y)) ((jint (i - 1))))))
            divisor <- jpure (((dx * ey) - (dy * ex)))
            when (divisor == ((0 :: Double))) $ do
                throwIO JavaContinue
            ux <- jpure (((jindex ((jget (this).x)) ((jint (i - 1)))) - ax))
            uy <- jpure (((jindex ((jget (this).y)) ((jint (i - 1)))) - ay))
            t <- jpure (((((ux * ey) - (uy * ex))) / divisor))
            u <- jpure (((((ux * dy) - (uy * dx))) / divisor))
            when ((((t >= ((0 :: Double))) && (t <= ((1 :: Double)))) && (u >= ((0 :: Double)))) && (u <= ((1 :: Double)))) $ do
                jset (this).hitX ((ax + (t * dx)))
                jset (this).hitY ((ay + (t * dy)))
                javaReturn (True :: Bool)
        jpure (False)


intersects :: (JavaObjectClass this_) => this_ -> GDMarchingField.GDMarchingField -> Double -> Double -> IO (Bool)
intersects object_ a1 a2 a3 = jmethod object_ "intersects" (\() -> (intersects_impl (javaCast object_ :: GDFieldPath))) () a1 a2 a3

intersects_super :: (JavaObjectClass this_) => this_ -> GDMarchingField.GDMarchingField -> Double -> Double -> IO (Bool)
intersects_super object_ a1 a2 a3 = (intersects_impl (javaCast object_ :: GDFieldPath)) a1 a2 a3

intersects_impl :: GDFieldPath -> GDMarchingField.GDMarchingField -> Double -> Double -> IO (Bool)
intersects_impl this field !x !y = do
    javaCatchReturn $ do
        forM_ [0 .. (jget (this).count)] $ \i -> javaIteration (pure ()) $ do
            px <- jpure ((if (i == (jget (this).count)) then x else (jindex ((jget (this).x)) (i))))
            py <- jpure ((if (i == (jget (this).count)) then y else (jindex ((jget (this).y)) (i))))
            (GDMarchingField.contains field (px) (py)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                jset (this).hitX (px)
                jset (this).hitY (py)
                javaReturn (True :: Bool)
        jpure (False)


deposit :: (JavaObjectClass this_) => this_ -> GDMarchingField.GDMarchingField -> IO (())
deposit object_ a1 = jmethod object_ "deposit" (\() -> (deposit_impl (javaCast object_ :: GDFieldPath))) () a1

deposit_super :: (JavaObjectClass this_) => this_ -> GDMarchingField.GDMarchingField -> IO (())
deposit_super object_ a1 = (deposit_impl (javaCast object_ :: GDFieldPath)) a1

deposit_impl :: GDFieldPath -> GDMarchingField.GDMarchingField -> IO (())
deposit_impl this field = do
        forM_ [1 .. (jget (this).count) - 1] $ \i -> javaIteration (pure ()) $ do
            Control.Monad.void (GDMarchingField.stroke_j7 field (jindex ((jget (this).x)) ((jint (i - 1)))) (jindex ((jget (this).y)) ((jint (i - 1)))) (jindex ((jget (this).x)) (i)) (jindex ((jget (this).y)) (i)) (10 :: Double) (1.5) False)
        pure ()


display :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
display object_ a1 a2 a3 = jmethod object_ "display" (\() -> (display_impl (javaCast object_ :: GDFieldPath))) () a1 a2 a3

display_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
display_super object_ a1 a2 a3 = (display_impl (javaCast object_ :: GDFieldPath)) a1 a2 a3

display_impl :: GDFieldPath -> GDGameLayer.GDGameLayer -> Double -> Double -> IO (())
display_impl this layer !x !y = do
    javaCatchReturn $ do
        when (Prelude.not ((javaInstanceOf (jget (layer).primitiveDrawing) "GDPrimitiveDrawing"))) $ do
            javaReturn (())
        painter <- jpure ((javaCast (jget (layer).primitiveDrawing) :: GDPrimitiveDrawing.GDPrimitiveDrawing))
        Control.Monad.void (GDPrimitiveDrawing.clearShapes painter)
        readIORef (this).drawing >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        forM_ [1 .. (jget (this).count)] $ \i -> javaIteration (pure ()) $ do
            px <- jpure ((if (i == (jget (this).count)) then x else (jindex ((jget (this).x)) (i))))
            py <- jpure ((if (i == (jget (this).count)) then y else (jindex ((jget (this).y)) (i))))
            hoisted_N71601 <- jpure ((jindex ((jget (this).x)) ((jint (i - 1)))))
            hoisted_N71647 <- (GDGameLayer.getXP layer)
            hoisted_N71676 <- jpure ((jindex ((jget (this).y)) ((jint (i - 1)))))
            hoisted_N71722 <- (GDGameLayer.getYP layer)
            hoisted_N71765 <- (GDGameLayer.getXP layer)
            hoisted_N71808 <- (GDGameLayer.getYP layer)
            Control.Monad.void (GDPrimitiveDrawing.draw painter False (jint ((jd2i hoisted_N71601) - hoisted_N71647)) (jint ((jd2i hoisted_N71676) - hoisted_N71722)) (jint ((jd2i px) - hoisted_N71765)) (jint ((jd2i py) - hoisted_N71808)) 4)
    pure ()


