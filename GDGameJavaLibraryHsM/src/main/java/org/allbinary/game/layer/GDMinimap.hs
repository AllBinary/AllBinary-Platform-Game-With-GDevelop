{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDMinimap where

import Prelude hiding (round)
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
import qualified GDRichText -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Arrays -- java.util.Arrays
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDMinimap = GDMinimap
    { header_ :: JavaHeader
    , dots :: IORef (ArrayList.ArrayList)
    , pixels :: IORef (JavaArray (Int))
    , used :: IORef (Int)
    , count :: IORef (Int)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , shiftX :: IORef (Int)
    , shiftY :: IORef (Int)
    , follow :: IORef (Bool)
    , round :: IORef (Bool)
    , rotate :: IORef (Bool)
    , sweep :: IORef (Double)
    , speed :: IORef (Double)
    , focusX :: IORef (Double)
    , focusY :: IORef (Double)
    , angle :: IORef (Double)
    , radiusX :: IORef (Double)
    , radiusY :: IORef (Double)
    , scaleX :: IORef (Double)
    , scaleY :: IORef (Double)
    }

instance JavaNull GDMinimap where
    javaNull = javaNullRecord "GDMinimap"

instance JavaEquals GDMinimap where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDMinimap where
    (==) = jrecordEquals

instance JavaObjectClass GDMinimap where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDMinimap"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "dots" GDMinimap a where
    jfieldOf object = object.dots

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDMinimap a where
    jfieldOf object = object.pixels

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "used" GDMinimap a where
    jfieldOf object = object.used

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "count" GDMinimap a where
    jfieldOf object = object.count

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDMinimap a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDMinimap a where
    jfieldOf object = object.height

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "shiftX" GDMinimap a where
    jfieldOf object = object.shiftX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "shiftY" GDMinimap a where
    jfieldOf object = object.shiftY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "follow" GDMinimap a where
    jfieldOf object = object.follow

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "round" GDMinimap a where
    jfieldOf object = object.round

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "rotate" GDMinimap a where
    jfieldOf object = object.rotate

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "sweep" GDMinimap a where
    jfieldOf object = object.sweep

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speed" GDMinimap a where
    jfieldOf object = object.speed

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "focusX" GDMinimap a where
    jfieldOf object = object.focusX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "focusY" GDMinimap a where
    jfieldOf object = object.focusY

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "angle" GDMinimap a where
    jfieldOf object = object.angle

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "radiusX" GDMinimap a where
    jfieldOf object = object.radiusX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "radiusY" GDMinimap a where
    jfieldOf object = object.radiusY

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "scaleX" GDMinimap a where
    jfieldOf object = object.scaleX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "scaleY" GDMinimap a where
    jfieldOf object = object.scaleY

nONE :: GDMinimap
{-# NOINLINE nONE #-}
nONE = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDMinimap
newRecord_ = do
    header_ <- newJavaHeader
    dots <- newIORef javaNull
    pixels <- newIORef javaNull
    used <- newIORef 0
    count <- newIORef 0
    width <- newIORef 0
    height <- newIORef 0
    shiftX <- newIORef 0
    shiftY <- newIORef 0
    follow <- newIORef False
    round <- newIORef False
    rotate <- newIORef False
    sweep <- newIORef 0.0
    speed <- newIORef 0.0
    focusX <- newIORef 0.0
    focusY <- newIORef 0.0
    angle <- newIORef 0.0
    radiusX <- newIORef 0.0
    radiusY <- newIORef 0.0
    scaleX <- newIORef 0.0
    scaleY <- newIORef 0.0
    let this = GDMinimap header_ dots pixels used count width height shiftX shiftY follow round rotate sweep speed focusX focusY angle radiusX radiusY scaleX scaleY
    jregisterLevel header_ this
    jregisterMethod header_ "begin" (\() -> begin_impl this)
    jregisterMethod header_ "focus" (\() -> focus_impl this)
    jregisterMethod header_ "mark" (\() -> mark_impl this)
    jregisterMethod header_ "finish" (\() -> finish_impl this)
    jregisterMethod header_ "line" (\() -> line_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDMinimap -> IO ()
initFields_ this = do
    jset this.dots =<< (ArrayList.new_)
    jset this.pixels ((jnewArray (0) 0 :: JavaArray (Int)))
    pure ()

new_ :: IO GDMinimap
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDMinimap -> IO ()
init_ this = do
    initFields_ this


begin :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> Bool -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Int -> Int -> Int64 -> IO (())
begin object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 = jmethod object_ "begin" (\() -> (begin_impl (javaCast object_ :: GDMinimap))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14

begin_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> Bool -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Int -> Int -> Int64 -> IO (())
begin_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 = (begin_impl (javaCast object_ :: GDMinimap)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14

begin_impl :: GDMinimap -> GDGameLayer.GDGameLayer -> Bool -> Bool -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Int -> Int -> Int64 -> IO (())
begin_impl this map !follow !round !rotate !padding !range !speed !left !top !areaWidth !areaHeight !shiftX !shiftY !elapsed = do
        jset (this).used (0)
        jset (this).width ((jget ((jget (map).gdObject)).width))
        jset (this).height ((jget ((jget (map).gdObject)).height))
        jset (this).shiftX (shiftX)
        jset (this).shiftY (shiftY)
        jset (this).follow (follow)
        jset (this).round (round)
        jset (this).rotate (rotate)
        jset (this).speed (speed)
        jset (this).sweep (((let { remainderLeft_ = (((jget (this).sweep) + ((((Prelude.fromIntegral elapsed)) * speed) * 0.001))); remainderRight_ = ((360 :: Double)) } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))
        jset (this).focusX ((left + (areaWidth / ((2 :: Double)))))
        jset (this).focusY ((top + (areaHeight / ((2 :: Double)))))
        jset (this).angle ((0 :: Double))
        jset (this).radiusX ((jmax (1 :: Double) ((((Prelude.fromIntegral (jget (this).width))) / 2.0) - padding)))
        jset (this).radiusY ((jmax (1 :: Double) ((((Prelude.fromIntegral (jget (this).height))) / 2.0) - padding)))
        hoisted_N67197 <- jpure ((jget (this).radiusX))
        jset (this).scaleX ((hoisted_N67197 / (jmax (1 :: Double) (if follow then range else (areaWidth / ((2 :: Double)))))))
        hoisted_N67323 <- jpure ((jget (this).radiusY))
        jset (this).scaleY ((hoisted_N67323 / (jmax (1 :: Double) (if follow then range else (areaHeight / ((2 :: Double)))))))
        pure ()


focus :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
focus object_ a1 = jmethod object_ "focus" (\() -> (focus_impl (javaCast object_ :: GDMinimap))) () a1

focus_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
focus_super object_ a1 = (focus_impl (javaCast object_ :: GDMinimap)) a1

focus_impl :: GDMinimap -> BasicArrayList.BasicArrayList -> IO (())
focus_impl this candidates = do
    javaCatchReturn $ do
        when ((Prelude.not (jget (this).follow)) || ((jio (BasicArrayList.size candidates)) == 0)) $ do
            javaReturn (())
        hoisted_N67820 <- (BasicArrayList.get candidates 0)
        target <- jpure ((javaCast hoisted_N67820 :: GDGameLayer.GDGameLayer))
        hoisted_N67908 <- (GDObject.centerX ((jget (target).gdObject)))
        jset (this).focusX ((Prelude.fromIntegral (jint ((jint (hoisted_N67908 + (jget (this).shiftX))) - (jget (target).viewOriginX)))))
        hoisted_N68015 <- (GDObject.centerY ((jget (target).gdObject)))
        jset (this).focusY ((Prelude.fromIntegral (jint ((jint (hoisted_N68015 + (jget (this).shiftY))) - (jget (target).viewOriginY)))))
        readIORef (this).rotate >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N68140 <- (GDObject.angle_j0 ((jget (target).gdObject)))
            jset (this).angle ((Prelude.fromIntegral (Prelude.negate (Prelude.fromIntegral hoisted_N68140 :: Int))))
    pure ()


-- throws Exception
mark :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> String -> Double -> Bool -> Bool -> IO (())
mark object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "mark" (\() -> (mark_impl (javaCast object_ :: GDMinimap))) () a1 a2 a3 a4 a5 a6

mark_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> String -> Double -> Bool -> Bool -> IO (())
mark_super object_ a1 a2 a3 a4 a5 a6 = (mark_impl (javaCast object_ :: GDMinimap)) a1 a2 a3 a4 a5 a6

mark_impl :: GDMinimap -> BasicArrayList.BasicArrayList -> String -> String -> Double -> Bool -> Bool -> IO (())
mark_impl this layers !color !shape !size !edge !rotateMarker = do
        rgb <- (GDRichText.rgb color)
        cos <- jpure ((Prelude.cos ((jget (this).angle) * pi / 180)))
        sin <- jpure ((Prelude.sin ((jget (this).angle) * pi / 180)))
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N68492 <- (BasicArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N68492 :: GDGameLayer.GDGameLayer))
            (GDGameLayer.isDestroyed layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            hoisted_N68619 <- (GDObject.centerX ((jget (layer).gdObject)))
            dx <- jpure ((((Prelude.fromIntegral (jint ((jint (hoisted_N68619 + (jget (this).shiftX))) - (jget (layer).viewOriginX))))) - (jget (this).focusX)))
            hoisted_N68754 <- (GDObject.centerY ((jget (layer).gdObject)))
            dy <- jpure ((((Prelude.fromIntegral (jint ((jint (hoisted_N68754 + (jget (this).shiftY))) - (jget (layer).viewOriginY))))) - (jget (this).focusY)))
            x <- newIORef =<< jpure (((((dx * cos) - (dy * sin))) * (jget (this).scaleX)) :: Double)
            y <- newIORef =<< jpure (((((dy * cos) + (dx * sin))) * (jget (this).scaleY)) :: Double)
            hoisted_N69080 <- jpure ((jget (this).round))
            distance <- jpure ((if hoisted_N69080 then (jhypot ((jget x) / (jget (this).radiusX)) ((jget y) / (jget (this).radiusY))) else (jmax (Prelude.abs ((jget x) / (jget (this).radiusX))) (Prelude.abs ((jget y) / (jget (this).radiusY))))))
            when (distance > ((1 :: Double))) $ do
                when (Prelude.not edge) $ do
                    throwIO JavaContinue
                jset x (((jget x) / distance))
                jset y (((jget y) / distance))
            readIORef (this).used >>= \javaGuardValue_ -> when (javaGuardValue_ == (jio (ArrayList.size ((jget (this).dots))))) $ do
                Control.Monad.void (ArrayList.add ((jget (this).dots)) (jnewArray (6) 0 :: JavaArray (Int)))
            hoisted_N69590 <- jpure ((jpostIncrement (this).used (jint . (+ 1))))
            hoisted_N69563 <- (ArrayList.get ((jget (this).dots)) (hoisted_N69590))
            dot <- jpure ((javaCast hoisted_N69563 :: JavaArray (Int)))
            jsetIndex dot (0) ((jint (Prelude.fromIntegral (jroundd (jget x)))))
            jsetIndex dot (1) ((jint (Prelude.fromIntegral (jroundd (jget y)))))
            jsetIndex dot (2) (rgb)
            jsetIndex dot (3) ((jmax (1) (jint (Prelude.fromIntegral (jroundd (size / ((2 :: Double))))))))
            jsetIndex dot (4) ((if ("Square" == shape) then 4 else (if ("Triangle" == shape) then 3 else (if ("Star" == shape) then 10 else (if ("Diamond" == shape) then 8 else 0)))))
            hoisted_N70145 <- jpure ((jget (this).angle))
            jsetIndex dot (5) ((jint ((jd2i hoisted_N70145) + ((Prelude.fromIntegral (Prelude.fromIntegral ((if rotateMarker then (jio (GDObject.angle_j0 ((jget (layer).gdObject)))) else 0)) :: Int))))))
        pure ()


finish :: (JavaObjectClass this_) => this_ -> IO (())
finish object_ = jmethod object_ "finish" (\() -> (finish_impl (javaCast object_ :: GDMinimap))) ()

finish_super :: (JavaObjectClass this_) => this_ -> IO (())
finish_super object_ = (finish_impl (javaCast object_ :: GDMinimap))

finish_impl :: GDMinimap -> IO (())
finish_impl this = do
        jset (this).count ((jget (this).used))
        pure ()


line :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> IO (())
line object_ a1 a2 a3 a4 a5 = jmethod object_ "line" (\() -> (line_impl (javaCast object_ :: GDMinimap))) () a1 a2 a3 a4 a5

line_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> IO (())
line_super object_ a1 a2 a3 a4 a5 = (line_impl (javaCast object_ :: GDMinimap)) a1 a2 a3 a4 a5

line_impl :: GDMinimap -> Int -> Int -> Int -> Int -> Int -> IO (())
line_impl this !x1 !y1 !x2 !y2 !rgb = do
        length <- jpure ((jmax (1) (jmax (Prelude.abs (jint (x2 - x1))) (Prelude.abs (jint (y2 - y1))))))
        forM_ [0 .. length] $ \i -> javaIteration (pure ()) $ do
            x <- jpure ((jint (x1 + (jroundf ((((Prelude.fromIntegral ((jint (x2 - x1))))) * (Prelude.fromIntegral i)) / ((Prelude.fromIntegral length)))))))
            y <- jpure ((jint (y1 + (jroundf ((((Prelude.fromIntegral ((jint (y2 - y1))))) * (Prelude.fromIntegral i)) / ((Prelude.fromIntegral length)))))))
            when ((((x >= 0) && (x < (jget (this).width))) && (y >= 0)) && (y < (jget (this).height))) $ do
                jsetIndex ((jget (this).pixels)) ((jint ((jint (y * (jget (this).width))) + x))) (((0xff000000 - 0x100000000) Data.Bits..|. rgb))
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDMinimap))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDMinimap)) a1 a2 a3

paint_impl :: GDMinimap -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this graphics !left !top = do
    javaCatchReturn $ do
        when (((jget (this).width) <= 0) || ((jget (this).height) <= 0)) $ do
            javaReturn (())
        if ((jlength (jget (this).pixels)) /= (jint ((jget (this).width) * (jget (this).height)))) then do
            jset (this).pixels ((jnewArray ((jint ((jget (this).width) * (jget (this).height)))) 0 :: JavaArray (Int)))
        else do
            Control.Monad.void (Arrays.fill (jget (this).pixels) 0)
        cx <- jpure ((jidiv (jget (this).width) 2))
        cy <- jpure ((jidiv (jget (this).height) 2))
        readIORef (this).speed >>= \javaGuardValue_ -> when (javaGuardValue_ /= ((0 :: Double))) $ do
            hoisted_N71933 <- jpure ((jget (this).radiusX))
            hoisted_N71984 <- jpure ((jget (this).sweep))
            hoisted_N72038 <- jpure ((jget (this).radiusY))
            Control.Monad.void (GDMinimap.line this cx cy (jint (cx + (jd2i ((hoisted_N71933 * (Prelude.cos (hoisted_N71984 * pi / 180))))))) (jint (cy + (jd2i ((hoisted_N72038 * (Prelude.sin ((jget (this).sweep) * pi / 180))))))) 0x55bb99)
        forM_ [0 .. (jget (this).count) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N72155 <- (ArrayList.get ((jget (this).dots)) i)
            dot <- jpure ((javaCast hoisted_N72155 :: JavaArray (Int)))
            x <- jpure ((jint (cx + (jindex dot (0)))))
            y <- jpure ((jint (cy + (jindex dot (1)))))
            r <- jpure ((jindex dot (3)))
            if (((jindex dot (4)) == 0) || ((jindex dot (4)) == 4)) then do
                forM_ [(jint (Prelude.negate r)) .. r] $ \row -> javaIteration (pure ()) $ do
                    hoisted_N73414 <- jpure ((jindex dot (4)))
                    extent <- jpure ((if (hoisted_N73414 == 4) then r else (jd2i (Prelude.sqrt (Prelude.fromIntegral (jint ((jint (r * r)) - (jint (row * row)))))))))
                    Control.Monad.void (GDMinimap.line this (jint (x - extent)) (jint (y + row)) (jint (x + extent)) (jint (y + row)) (jindex dot (2)))
            else do
                sides <- jpure ((if ((jindex dot (4)) == 8) then 4 else (jindex dot (4))))
                previousX <- newIORef =<< jpure (x :: Int)
                previousY <- newIORef =<< jpure (y :: Int)
                forM_ [0 .. sides] $ \point -> javaIteration (pure ()) $ do
                    angle <- jpure (((((Prelude.fromIntegral (jindex dot (5)))) + ((((Prelude.fromIntegral point)) * 360.0) / ((Prelude.fromIntegral sides)))) * pi / 180))
                    radius <- jpure ((if ((sides == 10) && ((jirem point 2) == 1)) then (jidiv r 2) else r))
                    nextX <- jpure ((jint (x + (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral radius)) * (Prelude.cos angle))))))))
                    nextY <- jpure ((jint (y + (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral radius)) * (Prelude.sin angle))))))))
                    when (point > 0) $ do
                        Control.Monad.void (GDMinimap.line this (jget previousX) (jget previousY) nextX nextY (jindex dot (2)))
                    jset previousX (nextX)
                    jset previousY (nextY)
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) 0 (jget (this).width) left top (jget (this).width) (jget (this).height) True)
    pure ()


