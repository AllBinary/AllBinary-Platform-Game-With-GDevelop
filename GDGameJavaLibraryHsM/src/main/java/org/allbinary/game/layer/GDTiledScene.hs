{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDTiledScene where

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
import qualified GDTiledSceneMapData -- same package or java.lang
import qualified GDWorldImage -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified Arrays -- java.util.Arrays
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDTiledScene = GDTiledScene
    { header_ :: JavaHeader
    , maps :: IORef (HashMap.HashMap)
    , atlas :: IORef (JavaArray (Int))
    , frame :: IORef (JavaArray (Int))
    , stride :: IORef (Int)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , fps :: IORef (Double)
    , elapsed :: IORef (Double)
    , lastIndex :: IORef (Int)
    , lastMode :: IORef (String)
    , lastFile :: IORef (String)
    , lastFrame :: IORef (Int)
    , tick :: IORef (Int)
    , file :: IORef (String)
    , mode :: IORef (String)
    , index :: IORef (Int)
    , speed :: IORef (Double)
    }

instance JavaNull GDTiledScene where
    javaNull = javaNullRecord "GDTiledScene"

instance JavaEquals GDTiledScene where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDTiledScene where
    (==) = jrecordEquals

instance JavaObjectClass GDTiledScene where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDTiledScene"

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "maps" GDTiledScene a where
    jfieldOf object = object.maps

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "atlas" GDTiledScene a where
    jfieldOf object = object.atlas

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "frame" GDTiledScene a where
    jfieldOf object = object.frame

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "stride" GDTiledScene a where
    jfieldOf object = object.stride

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDTiledScene a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDTiledScene a where
    jfieldOf object = object.height

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "fps" GDTiledScene a where
    jfieldOf object = object.fps

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "elapsed" GDTiledScene a where
    jfieldOf object = object.elapsed

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastIndex" GDTiledScene a where
    jfieldOf object = object.lastIndex

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lastMode" GDTiledScene a where
    jfieldOf object = object.lastMode

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lastFile" GDTiledScene a where
    jfieldOf object = object.lastFile

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastFrame" GDTiledScene a where
    jfieldOf object = object.lastFrame

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "tick" GDTiledScene a where
    jfieldOf object = object.tick

instance (a ~ (String)) => JavaFieldOf.JFieldOf "file" GDTiledScene a where
    jfieldOf object = object.file

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mode" GDTiledScene a where
    jfieldOf object = object.mode

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "index" GDTiledScene a where
    jfieldOf object = object.index

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speed" GDTiledScene a where
    jfieldOf object = object.speed

eMPTY :: GDTiledScene
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDTiledScene
newRecord_ = do
    header_ <- newJavaHeader
    maps <- newIORef javaNull
    atlas <- newIORef javaNull
    frame <- newIORef javaNull
    stride <- newIORef 0
    width <- newIORef 0
    height <- newIORef 0
    fps <- newIORef 0.0
    elapsed <- newIORef 0.0
    lastIndex <- newIORef 0
    lastMode <- newIORef ""
    lastFile <- newIORef ""
    lastFrame <- newIORef 0
    tick <- newIORef 0
    file <- newIORef ""
    mode <- newIORef ""
    index <- newIORef 0
    speed <- newIORef 0.0
    let this = GDTiledScene header_ maps atlas frame stride width height fps elapsed lastIndex lastMode lastFile lastFrame tick file mode index speed
    jregisterLevel header_ this
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: GDTiledScene -> IO ()
initFields_ this = do
    jset this.maps =<< (HashMap.new_)
    jset this.atlas ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.frame ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.lastIndex ((Prelude.negate 1))
    jset this.lastMode ("")
    jset this.lastFile ("")
    jset this.lastFrame ((Prelude.negate 1))
    jset this.file ("")
    jset this.mode ("")
    pure ()

new_ :: IO GDTiledScene
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDTiledScene -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()

new_5 :: String -> String -> Int -> Double -> Double -> IO GDTiledScene
new_5 file mode index fps speed = do
    this <- newRecord_
    init_5 this file mode index fps speed
    pure this

init_5 :: GDTiledScene -> String -> String -> Int -> Double -> Double -> IO ()
init_5 this file mode index fps speed = do
        initFields_ this
        jset (this).file (jforceString (file))
        jset (this).mode (jforceString (mode))
        jset (this).index (index)
        jset (this).fps (fps)
        jset (this).speed (speed)
        pure ()


-- throws Exception
add :: (JavaObjectClass this_) => this_ -> String -> String -> Int -> Int -> Int -> Bool -> JavaArray (String) -> IO (())
add object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: GDTiledScene))) () a1 a2 a3 a4 a5 a6 a7

add_super :: (JavaObjectClass this_) => this_ -> String -> String -> Int -> Int -> Int -> Bool -> JavaArray (String) -> IO (())
add_super object_ a1 a2 a3 a4 a5 a6 a7 = (add_impl (javaCast object_ :: GDTiledScene)) a1 a2 a3 a4 a5 a6 a7

add_impl :: GDTiledScene -> String -> String -> Int -> Int -> Int -> Bool -> JavaArray (String) -> IO (())
add_impl this !file !texture !w !h !tileSize !animated layers = do
        when ((jlength (jget (this).atlas)) == 0) $ do
            source <- (GDWorldImage.load texture)
            assignedValue <- (Image.getWidth source)
            jset (this).stride (assignedValue)
            hoisted_N67626 <- jpure ((jget (this).stride))
            hoisted_N67641 <- (Image.getHeight source)
            jset (this).atlas ((jnewArray ((jint (hoisted_N67626 * hoisted_N67641))) 0 :: JavaArray (Int)))
            hoisted_N67688 <- jpure ((jget (this).atlas))
            hoisted_N67709 <- jpure ((jget (this).stride))
            hoisted_N67734 <- jpure ((jget (this).stride))
            hoisted_N67749 <- (Image.getHeight source)
            Control.Monad.void (Image.getRGB source hoisted_N67688 0 hoisted_N67709 0 0 hoisted_N67734 (hoisted_N67749))
            jset (this).width (w)
            jset (this).height (h)
            jset (this).frame ((jnewArray ((jint (w * h))) 0 :: JavaArray (Int)))
        when (((jget (this).width) /= w) || ((jget (this).height) /= h)) $ do
            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Inconsistent map size "), (file)])))
        hoisted_N68071 <- (GDTiledSceneMapData.new_3 tileSize animated layers)
        Control.Monad.void (HashMap.put ((jget (this).maps)) file (hoisted_N68071))
        pure ()


update :: (JavaObjectClass this_) => this_ -> GDWorldImage.GDWorldImage -> Int64 -> IO (())
update object_ a1 a2 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: GDTiledScene))) () a1 a2

update_super :: (JavaObjectClass this_) => this_ -> GDWorldImage.GDWorldImage -> Int64 -> IO (())
update_super object_ a1 a2 = (update_impl (javaCast object_ :: GDTiledScene)) a1 a2

update_impl :: GDTiledScene -> GDWorldImage.GDWorldImage -> Int64 -> IO (())
update_impl this image !milliseconds = do
    javaCatchReturn $ do
        hoisted_N68334 <- (HashMap.get ((jget (this).maps)) (jget (this).file))
        map <- jpure ((javaCast hoisted_N68334 :: GDTiledSceneMapData.GDTiledSceneMapData))
        when (map == javaNull) $ do
            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Unknown Tiled map "), ((jget (this).file))])))
        when (((jget (map).animated) && ((jget (this).speed) > ((0 :: Double)))) && ((jget (this).fps) > ((0 :: Double)))) $ do
            jset (this).elapsed (((jget (this).elapsed) + (((((Prelude.fromIntegral milliseconds)) * 0.001) * (jget (this).fps)) * (jget (this).speed))))
            frames <- jpure ((jd2i (jget (this).elapsed)))
            jset (this).tick ((jint ((jget (this).tick) + frames)))
            jset (this).elapsed (((jget (this).elapsed) - (Prelude.fromIntegral frames)))
        when (((((jget (this).tick) == (jget (this).lastFrame)) && ((jget (this).index) == (jget (this).lastIndex))) && ((jget (this).mode) == (jget (this).lastMode))) && ((jget (this).file) == (jget (this).lastFile))) $ do
            javaReturn (())
        Control.Monad.void (Arrays.fill (jget (this).frame) 0)
        forM_ [0 .. (jlength (jget (map).layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            layer <- jpure ((jindex ((jget (map).layers)) (i)))
            when (if ("index" == (jget (this).mode)) then (i /= (jget (this).index)) else (("visible" == (jget (this).mode)) && ((jindex layer (0)) == 0))) $ do
                throwIO JavaContinue
            size <- jpure ((jget (map).tileSize))
            offset <- newIORef =<< jpure (1 :: Int)
            fix $ \loop -> pure () >>= \() -> readIORef offset >>= \javaGuardValue_ -> when (javaGuardValue_ < (jlength layer)) $ javaIteration (loop) $ do
                hoisted_N69397 <- jpure (layer)
                hoisted_N69382 <- jpure ((jpostIncrement offset (jint . (+ 1))))
                x <- jpure ((jindex hoisted_N69397 (hoisted_N69382)))
                hoisted_N69457 <- jpure (layer)
                hoisted_N69442 <- jpure ((jpostIncrement offset (jint . (+ 1))))
                y <- jpure ((jindex hoisted_N69457 (hoisted_N69442)))
                hoisted_N69517 <- jpure (layer)
                hoisted_N69502 <- jpure ((jpostIncrement offset (jint . (+ 1))))
                flags <- jpure ((jindex hoisted_N69517 (hoisted_N69502)))
                hoisted_N69577 <- jpure (layer)
                hoisted_N69562 <- jpure ((jpostIncrement offset (jint . (+ 1))))
                count <- jpure ((jindex hoisted_N69577 (hoisted_N69562)))
                sample <- jpure ((jint ((jget offset) + (jint ((jfloorMod (jget (this).tick) count) * 2)))))
                u <- jpure ((jindex layer (sample)))
                v <- jpure ((jindex layer ((jint (sample + 1)))))
                jset offset ((jint ((jget offset) + (jint (count * 2)))))
                forM_ [0 .. size - 1] $ \dy -> javaIteration (pure ()) $ do
                    when (((jint (y + dy)) < 0) || ((jint (y + dy)) >= (jget (this).height))) $ do
                        throwIO JavaContinue
                    iy <- jpure ((if (((flags Data.Bits..&. 2)) == 0) then dy else (jint ((jint (size - 1)) - dy))))
                    forM_ [0 .. size - 1] $ \dx -> javaIteration (pure ()) $ do
                        when (((jint (x + dx)) < 0) || ((jint (x + dx)) >= (jget (this).width))) $ do
                            throwIO JavaContinue
                        ix <- jpure ((if (((flags Data.Bits..&. 4)) == 0) then dx else (jint ((jint (size - 1)) - dx))))
                        pixel <- jpure ((if (((flags Data.Bits..&. 1)) == 0) then (jindex ((jget (this).atlas)) ((jint ((jint ((jint (((jint (v + iy))) * (jget (this).stride))) + u)) + ix)))) else (jindex ((jget (this).atlas)) ((jint ((jint ((jint (((jint (v + ix))) * (jget (this).stride))) + u)) + iy))))))
                        when ((jiushr pixel 24) /= 0) $ do
                            jsetIndex ((jget (this).frame)) ((jint ((jint ((jint (((jint (y + dy))) * (jget (this).width))) + x)) + dx))) (pixel)
        jset (this).lastFrame ((jget (this).tick))
        jset (this).lastIndex ((jget (this).index))
        jset (this).lastMode (jforceString ((jget (this).mode)))
        jset (this).lastFile (jforceString ((jget (this).file)))
        Control.Monad.void (GDWorldImage.setFrame image (jget (this).frame))
    pure ()

-- Java nested class GDTiledSceneMapData: move it to its own module GDTiledSceneMapData

