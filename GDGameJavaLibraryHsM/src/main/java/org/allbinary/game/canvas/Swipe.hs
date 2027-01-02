{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Swipe where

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
import qualified ByteArrayOutputStream -- java.io.ByteArrayOutputStream
import qualified InputStream -- java.io.InputStream
import qualified OutputStream -- java.io.OutputStream
import qualified HttpURLConnection -- java.net.HttpURLConnection
import qualified URL -- java.net.URL
import qualified ArrayList -- java.util.ArrayList
import qualified ArrayDeque -- java.util.ArrayDeque
import qualified HashMap -- java.util.HashMap
import qualified Iterator -- java.util.Iterator
import qualified HashSet -- java.util.HashSet
import qualified Random -- java.util.Random
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified ConcurrentLinkedQueue -- java.util.concurrent.ConcurrentLinkedQueue
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDStrokeSurface -- org.allbinary.game.layer.GDStrokeSurface
import qualified GDLightMap -- org.allbinary.game.layer.GDLightMap
import qualified GDRichText -- org.allbinary.game.layer.GDRichText
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified GDViewControl -- org.allbinary.game.layer.GDViewControl
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage
import qualified GDButtonEffect -- org.allbinary.game.layer.GDButtonEffect
import qualified GDBitmapText -- org.allbinary.game.layer.GDBitmapText
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDPointer -- org.allbinary.game.layout.GDPointer
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener

default (Int, Int64, Double)

data Swipe = Swipe
    { header_ :: JavaHeader
    , enabled :: IORef (Bool)
    , active :: IORef (Bool)
    , pointer :: IORef (Int)
    , start :: IORef (Int64)
    , end :: IORef (Int64)
    , endFrame :: IORef (Int64)
    , x :: IORef (Int)
    , y :: IORef (Int)
    , lastX :: IORef (Int)
    , lastY :: IORef (Int)
    , layer :: IORef (String)
    }

instance JavaNull Swipe where
    javaNull = javaNullRecord "Swipe"

instance JavaEquals Swipe where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Swipe where
    (==) = jrecordEquals

instance JavaObjectClass Swipe where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Swipe"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "enabled" Swipe a where
    jfieldOf object = object.enabled

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "active" Swipe a where
    jfieldOf object = object.active

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "pointer" Swipe a where
    jfieldOf object = object.pointer

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "start" Swipe a where
    jfieldOf object = object.start

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "end" Swipe a where
    jfieldOf object = object.end

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "endFrame" Swipe a where
    jfieldOf object = object.endFrame

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "x" Swipe a where
    jfieldOf object = object.x

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "y" Swipe a where
    jfieldOf object = object.y

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastX" Swipe a where
    jfieldOf object = object.lastX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastY" Swipe a where
    jfieldOf object = object.lastY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "layer" Swipe a where
    jfieldOf object = object.layer

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Swipe
newRecord_ = do
    header_ <- newJavaHeader
    enabled <- newIORef False
    active <- newIORef False
    pointer <- newIORef 0
    start <- newIORef 0
    end <- newIORef 0
    endFrame <- newIORef 0
    x <- newIORef 0
    y <- newIORef 0
    lastX <- newIORef 0
    lastY <- newIORef 0
    layer <- newIORef ""
    let this = Swipe header_ enabled active pointer start end endFrame x y lastX lastY layer
    jregisterLevel header_ this
    jregisterMethod header_ "begin" (\() -> begin_impl this)
    jregisterMethod header_ "move" (\() -> move_impl this)
    jregisterMethod header_ "measure" (\() -> measure_impl this)
    jregisterMethod header_ "average" (\() -> average_impl this)
    jregisterMethod header_ "value" (\() -> value_impl this)
    jregisterMethod header_ "direction" (\() -> direction_impl this)
    pure this

initFields_ :: Swipe -> IO ()
initFields_ this = do
    jset this.endFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.layer ("")
    pure ()

new_ :: IO Swipe
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Swipe -> IO ()
init_ this = do
    initFields_ this


begin :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> Int64 -> IO (())
begin object_ a1 a2 a3 = jmethod object_ "begin" (\() -> (begin_impl (javaCast object_ :: Swipe))) () a1 a2 a3

begin_super :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> Int64 -> IO (())
begin_super object_ a1 a2 a3 = (begin_impl (javaCast object_ :: Swipe)) a1 a2 a3

begin_impl :: Swipe -> Int -> GPoint.GPoint -> Int64 -> IO (())
begin_impl this !pointer point !now = do
    javaCatchReturn $ do
        when ((Prelude.not (jget (this).enabled)) || (jget (this).active)) $ do
            javaReturn (())
        jset (this).active (True)
        jset (this).pointer (pointer)
        jset (this).start (now)
        assignedValue <- (GPoint.getX point)
        jset (this).x (assignedValue)
        assignedValue <- (GPoint.getY point)
        jset (this).y (assignedValue)
        jset (this).lastX ((jget (this).x))
        jset (this).lastY ((jget (this).y))
    pure ()


move :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> Bool -> Int64 -> Int64 -> IO (())
move object_ a1 a2 a3 a4 a5 = jmethod object_ "move" (\() -> (move_impl (javaCast object_ :: Swipe))) () a1 a2 a3 a4 a5

move_super :: (JavaObjectClass this_) => this_ -> Int -> GPoint.GPoint -> Bool -> Int64 -> Int64 -> IO (())
move_super object_ a1 a2 a3 a4 a5 = (move_impl (javaCast object_ :: Swipe)) a1 a2 a3 a4 a5

move_impl :: Swipe -> Int -> GPoint.GPoint -> Bool -> Int64 -> Int64 -> IO (())
move_impl this !pointer point !ended !now !frame = do
    javaCatchReturn $ do
        when ((Prelude.not (jget (this).active)) || (pointer /= (jget (this).pointer))) $ do
            javaReturn (())
        assignedValue <- (GPoint.getX point)
        jset (this).lastX (assignedValue)
        assignedValue <- (GPoint.getY point)
        jset (this).lastY (assignedValue)
        when ended $ do
            jset (this).active (False)
            jset (this).end (now)
            jset (this).endFrame (frame)
    pure ()


measure :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
measure object_ a1 = jmethod object_ "measure" (\() -> (measure_impl (javaCast object_ :: Swipe))) () a1

measure_super :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
measure_super object_ a1 = (measure_impl (javaCast object_ :: Swipe)) a1

measure_impl :: Swipe -> String -> IO (Double)
measure_impl this !expression = do
    javaCatchReturn $ do
        dx <- jpure ((jint ((jget (this).lastX) - (jget (this).x))))
        dy <- jpure ((jint ((jget (this).lastY) - (jget (this).y))))
        length <- jpure ((Prelude.fromIntegral (Prelude.ceiling (jhypot (Prelude.fromIntegral dx) (Prelude.fromIntegral dy)) :: Integer) :: Double))
        case (jstringReplace (jstringReplace (Prelude.drop (jint ((jstringLastIndexOf expression ':') + 1)) expression) "this.gdUtil." "") "()" "") of
            switchValue | switchValue == "StartPointX" -> do
                javaReturn ((Prelude.fromIntegral (jget (this).x)) :: Double)
            switchValue | switchValue == "StartPointY" -> do
                javaReturn ((Prelude.fromIntegral (jget (this).y)) :: Double)
            switchValue | switchValue == "EndPointX" -> do
                javaReturn ((Prelude.fromIntegral (jget (this).lastX)) :: Double)
            switchValue | switchValue == "EndPointY" -> do
                javaReturn ((Prelude.fromIntegral (jget (this).lastY)) :: Double)
            switchValue | switchValue == "DirectionX" -> do
                javaReturn ((Prelude.fromIntegral dx) :: Double)
            switchValue | switchValue == "DirectionY" -> do
                javaReturn ((Prelude.fromIntegral dy) :: Double)
            switchValue | switchValue == "DirectionNormX" -> do
                javaReturn ((if (length == ((0 :: Double))) then (0 :: Double) else (((Prelude.fromIntegral dx)) / length)) :: Double)
            switchValue | switchValue == "DirectionNormY" -> do
                javaReturn ((if (length == ((0 :: Double))) then (0 :: Double) else (((Prelude.fromIntegral dy)) / length)) :: Double)
            switchValue | switchValue == "Length" -> do
                javaReturn (length :: Double)
            switchValue | switchValue == "Angle" -> do
                javaReturn (((Prelude.atan2 ((Prelude.fromIntegral dy)) ((Prelude.fromIntegral dx))) * 180 / pi) :: Double)
            _ -> do
                javaThrow ((JavaException "IllegalArgumentException" expression))


average :: (JavaObjectClass this_) => this_ -> Bool -> IO (String)
average object_ a1 = jmethod object_ "average" (\() -> (average_impl (javaCast object_ :: Swipe))) () a1

average_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (String)
average_super object_ a1 = (average_impl (javaCast object_ :: Swipe)) a1

average_impl :: Swipe -> Bool -> IO (String)
average_impl this !diagonal = do
        hoisted_N68608 <- (Swipe.measure this "Angle")
        index <- jpure ((jfloorMod (jd2i (Prelude.fromIntegral (Prelude.floor ((hoisted_N68608 / ((Prelude.fromIntegral ((if diagonal then 45 else 90))))) + 0.5) :: Integer) :: Double)) (if diagonal then 8 else 4)))
        jpure ((if diagonal then (jindex ((jarrayFromList ["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"])) (index)) else (jindex ((jarrayFromList ["RIGHT", "DOWN", "LEFT", "UP"])) (index))))


value :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (Double)
value object_ a1 a2 = jmethod object_ "value" (\() -> (value_impl (javaCast object_ :: Swipe))) () a1 a2

value_super :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (Double)
value_super object_ a1 a2 = (value_impl (javaCast object_ :: Swipe)) a1 a2

value_impl :: Swipe -> String -> Int64 -> IO (Double)
value_impl this !function !now = do
    javaCatchReturn $ do
        dx <- jpure ((jint ((jget (this).lastX) - (jget (this).x))))
        dy <- jpure ((jint ((jget (this).lastY) - (jget (this).y))))
        case (jstringReplace (Prelude.drop (jint ((jstringLastIndexOf function ':') + 1)) function) "this.gdUtil." "") of
            switchValue | switchValue == "StartX" -> do
                javaReturn ((Prelude.fromIntegral (jget (this).x)) :: Double)
            switchValue | switchValue == "StartY" -> do
                javaReturn ((Prelude.fromIntegral (jget (this).y)) :: Double)
            switchValue | switchValue == "EndX" -> do
                javaReturn ((Prelude.fromIntegral (if (jget (this).active) then 0 else (jget (this).lastX))) :: Double)
            switchValue | switchValue == "EndY" -> do
                javaReturn ((Prelude.fromIntegral (if (jget (this).active) then 0 else (jget (this).lastY))) :: Double)
            switchValue | switchValue == "DistanceX" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.abs dx)) :: Double)
            switchValue | switchValue == "DistanceY" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.abs dy)) :: Double)
            switchValue | switchValue == "Distance" -> do
                javaReturn ((Prelude.sqrt (((Prelude.fromIntegral dx) * ((Prelude.fromIntegral dx))) + ((Prelude.fromIntegral dy) * ((Prelude.fromIntegral dy))))) :: Double)
            switchValue | switchValue == "Angle" -> do
                javaReturn (((Prelude.atan2 ((Prelude.fromIntegral dy)) ((Prelude.fromIntegral dx))) * 180 / pi) :: Double)
            switchValue | switchValue == "Duration" -> do
                javaReturn ((((Prelude.fromIntegral ((((if (jget (this).active) then now else (jget (this).end))) - (jget (this).start))))) * 0.001) :: Double)
            _ -> do
                javaThrow ((JavaException "IllegalArgumentException" function))


direction :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
direction object_ a1 = jmethod object_ "direction" (\() -> (direction_impl (javaCast object_ :: Swipe))) () a1

direction_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
direction_super object_ a1 = (direction_impl (javaCast object_ :: Swipe)) a1

direction_impl :: Swipe -> String -> IO (Bool)
direction_impl this !expected = do
        dx <- jpure ((jint ((jget (this).lastX) - (jget (this).x))))
        dy <- jpure ((jint ((jget (this).lastY) - (jget (this).y))))
        jpure ((expected == (if ((Prelude.abs dx) > (Prelude.abs dy)) then ((if (dx < 0) then "Left" else "Right")) else ((if (dy < 0) then "Up" else "Down")))))


