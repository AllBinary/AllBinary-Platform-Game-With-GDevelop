{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDLightMap where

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
import qualified Light -- same package or java.lang
import qualified GDLightMapObstacle -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified GDCameraProjection -- same package or java.lang
import qualified GDWorldImage -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Arrays -- java.util.Arrays
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDLightMap = GDLightMap
    { header_ :: JavaHeader
    , lights :: IORef (ArrayList.ArrayList)
    , obstacles :: IORef (ArrayList.ArrayList)
    , pixels :: IORef (JavaArray (Int))
    , colors :: IORef (JavaArray (Int))
    , width :: IORef (Int)
    , height :: IORef (Int)
    , ambient :: IORef (Int)
    , ready :: IORef (Bool)
    }

instance JavaNull GDLightMap where
    javaNull = javaNullRecord "GDLightMap"

instance JavaEquals GDLightMap where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDLightMap where
    (==) = jrecordEquals

instance JavaObjectClass GDLightMap where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDLightMap"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "lights" GDLightMap a where
    jfieldOf object = object.lights

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "obstacles" GDLightMap a where
    jfieldOf object = object.obstacles

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDLightMap a where
    jfieldOf object = object.pixels

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "colors" GDLightMap a where
    jfieldOf object = object.colors

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDLightMap a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDLightMap a where
    jfieldOf object = object.height

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "ambient" GDLightMap a where
    jfieldOf object = object.ambient

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "ready" GDLightMap a where
    jfieldOf object = object.ready

nONE :: GDLightMap
{-# NOINLINE nONE #-}
nONE = unsafePerformIO ((new_))

rAYS :: Int
rAYS = 1024

aNGLE :: Double
aNGLE = ((((2 :: Double)) * (Prelude.pi :: Double)) / ((Prelude.fromIntegral GDLightMap.rAYS)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDLightMap
newRecord_ = do
    header_ <- newJavaHeader
    lights <- newIORef javaNull
    obstacles <- newIORef javaNull
    pixels <- newIORef javaNull
    colors <- newIORef javaNull
    width <- newIORef 0
    height <- newIORef 0
    ambient <- newIORef 0
    ready <- newIORef False
    let this = GDLightMap header_ lights obstacles pixels colors width height ambient ready
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "initialized" (\() -> initialized_impl this)
    jregisterMethod header_ "begin" (\() -> begin_impl this)
    jregisterMethod header_ "addLight" (\() -> addLight_impl this)
    jregisterMethod header_ "addObstacle" (\() -> addObstacle_impl this)
    jregisterMethod header_ "finish" (\() -> finish_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDLightMap -> IO ()
initFields_ this = do
    jset this.lights =<< (ArrayList.new_)
    jset this.obstacles =<< (ArrayList.new_)
    jset this.pixels ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.colors ((jnewArray (0) 0 :: JavaArray (Int)))
    pure ()

new_ :: IO GDLightMap
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDLightMap -> IO ()
init_ this = do
    initFields_ this


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDLightMap))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDLightMap))

reset_impl :: GDLightMap -> IO (())
reset_impl this = do
        jset (this).ready (False)
        Control.Monad.void (ArrayList.clear ((jget (this).lights)))
        Control.Monad.void (ArrayList.clear ((jget (this).obstacles)))
        jset (this).width (0)
        pure ()


initialized :: (JavaObjectClass this_) => this_ -> IO (Bool)
initialized object_ = jmethod object_ "initialized" (\() -> (initialized_impl (javaCast object_ :: GDLightMap))) ()

initialized_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
initialized_super object_ = (initialized_impl (javaCast object_ :: GDLightMap))

initialized_impl :: GDLightMap -> IO (Bool)
initialized_impl this = do
        jpure (((jget (this).width) > 0))


begin :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> IO (())
begin object_ a1 a2 a3 a4 a5 = jmethod object_ "begin" (\() -> (begin_impl (javaCast object_ :: GDLightMap))) () a1 a2 a3 a4 a5

begin_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> IO (())
begin_super object_ a1 a2 a3 a4 a5 = (begin_impl (javaCast object_ :: GDLightMap)) a1 a2 a3 a4 a5

begin_impl :: GDLightMap -> Int -> Int -> Int -> Int -> Int -> IO (())
begin_impl this !width !height !red !green !blue = do
        jset (this).width (width)
        jset (this).height (height)
        jset (this).ambient (((((jishl red 16)) Data.Bits..|. ((jishl green 8))) Data.Bits..|. blue))
        jset (this).pixels ((jnewArray ((jint (width * height))) 0 :: JavaArray (Int)))
        jset (this).colors ((jnewArray ((jint (width * height))) 0 :: JavaArray (Int)))
        pure ()


-- throws Exception
addLight :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Int -> Int -> Int -> String -> IO (())
addLight object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "addLight" (\() -> (addLight_impl (javaCast object_ :: GDLightMap))) () a1 a2 a3 a4 a5 a6

addLight_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Int -> Int -> Int -> String -> IO (())
addLight_super object_ a1 a2 a3 a4 a5 a6 = (addLight_impl (javaCast object_ :: GDLightMap)) a1 a2 a3 a4 a5 a6

addLight_impl :: GDLightMap -> BasicArrayList.BasicArrayList -> Int -> Int -> Int -> Int -> String -> IO (())
addLight_impl this layers !radius !red !green !blue !texture = do
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N66903 <- (BasicArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N66903 :: GDGameLayer.GDGameLayer))
            (ArrayList.isEmpty ((jget (this).lights))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                jset (layer).lightMap ((javaCast this))
            hoisted_N67063 <- (Light.new_6 layer radius red green blue texture)
            Control.Monad.void (ArrayList.add ((jget (this).lights)) (hoisted_N67063))
        pure ()


addObstacle :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Double -> Double -> JavaArray (Double) -> IO (())
addObstacle object_ a1 a2 a3 a4 = jmethod object_ "addObstacle" (\() -> (addObstacle_impl (javaCast object_ :: GDLightMap))) () a1 a2 a3 a4

addObstacle_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Double -> Double -> JavaArray (Double) -> IO (())
addObstacle_super object_ a1 a2 a3 a4 = (addObstacle_impl (javaCast object_ :: GDLightMap)) a1 a2 a3 a4

addObstacle_impl :: GDLightMap -> BasicArrayList.BasicArrayList -> Double -> Double -> JavaArray (Double) -> IO (())
addObstacle_impl this layers !width !height points = do
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N67444 <- (BasicArrayList.get layers i)
            hoisted_N67425 <- (GDLightMapObstacle.new_4 (javaCast hoisted_N67444 :: GDGameLayer.GDGameLayer) width height points)
            Control.Monad.void (ArrayList.add ((jget (this).obstacles)) (hoisted_N67425))
        pure ()


finish :: (JavaObjectClass this_) => this_ -> IO (())
finish object_ = jmethod object_ "finish" (\() -> (finish_impl (javaCast object_ :: GDLightMap))) ()

finish_super :: (JavaObjectClass this_) => this_ -> IO (())
finish_super object_ = (finish_impl (javaCast object_ :: GDLightMap))

finish_impl :: GDLightMap -> IO (())
finish_impl this = do
        jset (this).ready (True)
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint object_ a1 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDLightMap))) () a1

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint_super object_ a1 = (paint_impl (javaCast object_ :: GDLightMap)) a1

paint_impl :: GDLightMap -> Graphics.Graphics -> IO (())
paint_impl this graphics = do
    javaCatchReturn $ do
        when (((Prelude.not (jget (this).ready)) || ((jget (this).width) == 0)) || (Prelude.not (jio (GDCameraProjection.readFrame ((jio (GDCameraProjection.getInstance))) graphics (jget (this).pixels) (jget (this).width) (jget (this).height))))) $ do
            javaReturn (())
        Control.Monad.void (Arrays.fill (jget (this).colors) (jget (this).ambient))
        jpure ((jget (this).obstacles)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDLightMapObstacle.GDLightMapObstacle) >>= \obstacle -> javaIteration (pure ()) $ do
            Control.Monad.void (GDLightMapObstacle.update ((jget obstacle)))
        jpure ((jget (this).lights)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Light.Light) >>= \light -> javaIteration (pure ()) $ do
            when ((Prelude.not (jio (GDGameLayer.isVisible ((jget ((jget light)).layer))))) || (Prelude.not (jget ((jget ((jget light)).layer)).sceneLayerVisible))) $ do
                throwIO JavaContinue
            radius <- jpure ((jget ((jget light)).radius))
            Control.Monad.void (Arrays.fill (jget ((jget light)).reach) (Prelude.fromIntegral (jint (radius * radius))))
            jpure ((jget (this).obstacles)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDLightMapObstacle.GDLightMapObstacle) >>= \obstacle -> javaIteration (pure ()) $ do
                (GDGameLayer.isVisible ((jget ((jget obstacle)).layer))) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jget ((jget ((jget obstacle)).layer)).sceneLayerVisible)) $ do
                    Control.Monad.void (Light.shadow ((jget light)) (jget ((jget obstacle)).world))
            cx <- (GDGameLayer.getXP ((jget ((jget light)).layer)))
            cy <- (GDGameLayer.getYP ((jget ((jget light)).layer)))
            hoisted_N68608 <- jpure ((jget ((jget light)).textured))
            angle <- jpure ((Prelude.fromIntegral (Prelude.fromIntegral (if hoisted_N68608 then (jio (GDObject.angle_j0 ((jget ((jget ((jget light)).layer)).gdObject)))) else 0) :: Int)))
            cos <- jpure ((Prelude.cos ((Prelude.fromIntegral angle) * pi / 180)))
            sin <- jpure ((Prelude.sin ((Prelude.fromIntegral angle) * pi / 180)))
            right <- jpure ((jmin (jint (cx + radius)) (jget (this).width)))
            bottom <- jpure ((jmin (jint (cy + radius)) (jget (this).height)))
            left <- jpure ((jmax (0) (jint (cx - radius))))
            forM_ [(jmax (0) (jint (cy - radius))) .. bottom - 1] $ \y -> javaIteration (pure ()) $ do
                dy <- jpure ((jint (y - cy)))
                index <- newIORef =<< jpure ((jint ((jint (y * (jget (this).width))) + left)) :: Int)
                sample <- newIORef =<< jpure ((jint ((jint ((jint ((jint ((jint (((jint (dy + radius))) * radius)) * 2)) + left)) - cx)) + radius)) :: Int)
                x <- newIORef =<< jpure (left :: Int)
                fix $ \loop -> pure () >>= \() -> when ((jget x) < right) $ javaIteration (do { jset x (jint ((jget x) + 1)); jset index (jint ((jget index) + 1)); jset sample (jint ((jget sample) + 1)); loop }) $ do
                    dx <- jpure ((jint ((jget x) - cx)))
                    rgb <- newIORef =<< jpure (0 :: Int)
                    if (angle == 0) then do
                        jset rgb ((jindex ((jget ((jget light)).tint)) ((jget sample))))
                    else do
                        u <- jpure ((jint (radius + (jint (Prelude.fromIntegral (jroundd ((((Prelude.fromIntegral dx)) * cos) + (((Prelude.fromIntegral dy)) * sin))))))))
                        v <- jpure ((jint (radius + (jint (Prelude.fromIntegral (jroundd ((((Prelude.fromIntegral dy)) * cos) - (((Prelude.fromIntegral dx)) * sin))))))))
                        when ((((u < 0) || (v < 0)) || (u >= (jint (radius * 2)))) || (v >= (jint (radius * 2)))) $ do
                            throwIO JavaContinue
                        jset rgb ((jindex ((jget ((jget light)).tint)) ((jint ((jint ((jint (v * radius)) * 2)) + u)))))
                    when (((jget rgb) == 0) || (((Prelude.fromIntegral (jint ((jint (dx * dx)) + (jint (dy * dy)))))) > (jindex ((jget ((jget light)).reach)) (Prelude.fromIntegral ((jindex ((jget ((jget light)).ray)) ((jget sample)))) :: Int)))) $ do
                        throwIO JavaContinue
                    old <- jpure ((jindex ((jget (this).colors)) ((jget index))))
                    hoisted_N70320 <- jpure ((jget (this).colors))
                    jsetIndex hoisted_N70320 ((jget index)) (((((jishl (jmin (255) (jint (((jishr old 16)) + ((jishr (jget rgb) 16))))) 16)) Data.Bits..|. ((jishl (jmin (255) (jint (((((jishr old 8)) Data.Bits..&. 255)) + ((((jishr (jget rgb) 8)) Data.Bits..&. 255))))) 8))) Data.Bits..|. (jmin (255) (jint (((old Data.Bits..&. 255)) + (((jget rgb) Data.Bits..&. 255)))))))
        forM_ [0 .. (jlength (jget (this).pixels)) - 1] $ \index -> javaIteration (pure ()) $ do
            pixel <- jpure ((jindex ((jget (this).pixels)) (index)))
            color <- jpure ((jindex ((jget (this).colors)) (index)))
            jsetIndex ((jget (this).pixels)) (index) (((((0xff000000 - 0x100000000) Data.Bits..|. ((jishl ((jidiv (jint ((((jishr pixel 16) Data.Bits..&. 255)) * ((jishr color 16)))) 255)) 16))) Data.Bits..|. ((jishl ((jidiv (jint ((((jishr pixel 8) Data.Bits..&. 255)) * (((jishr color 8) Data.Bits..&. 255)))) 255)) 8))) Data.Bits..|. (jidiv (jint (((pixel Data.Bits..&. 255)) * ((color Data.Bits..&. 255)))) 255)))
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) 0 (jget (this).width) 0 0 (jget (this).width) (jget (this).height) False)
    pure ()

-- Java nested class Light: move it to its own module Light
-- Java nested class GDLightMapObstacle: move it to its own module GDLightMapObstacle

