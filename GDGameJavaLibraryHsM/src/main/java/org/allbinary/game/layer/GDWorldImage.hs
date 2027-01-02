{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDWorldImage where

import Prelude hiding (filter)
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
import qualified Source -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDWorldImage = GDWorldImage
    { header_ :: JavaHeader
    , source :: IORef (Image.Image)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , original :: IORef (JavaArray (Int))
    , suppliedFrame :: IORef (Bool)
    , rotated :: IORef (JavaArray (Int))
    , lastWidth :: IORef (Int)
    , lastHeight :: IORef (Int)
    , lastAngle :: IORef (Int)
    , panelPixels :: IORef (JavaArray (Int))
    , panelWidth :: IORef (Int)
    , panelHeight :: IORef (Int)
    , panelBorders :: IORef (JavaArray (Int))
    , tiledPanel :: IORef (Bool)
    , lastAlpha :: IORef (Int)
    , translucent :: IORef (JavaArray (Image.Image))
    , repeated :: IORef (JavaArray (Image.Image))
    , lastTint :: IORef (Int)
    }

instance JavaNull GDWorldImage where
    javaNull = javaNullRecord "GDWorldImage"

instance JavaEquals GDWorldImage where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDWorldImage where
    (==) = jrecordEquals

instance JavaObjectClass GDWorldImage where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDWorldImage"

instance (a ~ (Image.Image)) => JavaFieldOf.JFieldOf "source" GDWorldImage a where
    jfieldOf object = object.source

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDWorldImage a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDWorldImage a where
    jfieldOf object = object.height

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "original" GDWorldImage a where
    jfieldOf object = object.original

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "suppliedFrame" GDWorldImage a where
    jfieldOf object = object.suppliedFrame

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "rotated" GDWorldImage a where
    jfieldOf object = object.rotated

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastWidth" GDWorldImage a where
    jfieldOf object = object.lastWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastHeight" GDWorldImage a where
    jfieldOf object = object.lastHeight

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastAngle" GDWorldImage a where
    jfieldOf object = object.lastAngle

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "panelPixels" GDWorldImage a where
    jfieldOf object = object.panelPixels

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "panelWidth" GDWorldImage a where
    jfieldOf object = object.panelWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "panelHeight" GDWorldImage a where
    jfieldOf object = object.panelHeight

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "panelBorders" GDWorldImage a where
    jfieldOf object = object.panelBorders

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "tiledPanel" GDWorldImage a where
    jfieldOf object = object.tiledPanel

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastAlpha" GDWorldImage a where
    jfieldOf object = object.lastAlpha

instance (a ~ (JavaArray (Image.Image))) => JavaFieldOf.JFieldOf "translucent" GDWorldImage a where
    jfieldOf object = object.translucent

instance (a ~ (JavaArray (Image.Image))) => JavaFieldOf.JFieldOf "repeated" GDWorldImage a where
    jfieldOf object = object.repeated

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastTint" GDWorldImage a where
    jfieldOf object = object.lastTint

loader :: IORef (Source.Source)
{-# NOINLINE loader #-}
loader = unsafePerformIO ((Source.new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDWorldImage
newRecord_ = do
    header_ <- newJavaHeader
    source <- newIORef javaNull
    width <- newIORef 0
    height <- newIORef 0
    original <- newIORef javaNull
    suppliedFrame <- newIORef False
    rotated <- newIORef javaNull
    lastWidth <- newIORef 0
    lastHeight <- newIORef 0
    lastAngle <- newIORef 0
    panelPixels <- newIORef javaNull
    panelWidth <- newIORef 0
    panelHeight <- newIORef 0
    panelBorders <- newIORef javaNull
    tiledPanel <- newIORef False
    lastAlpha <- newIORef 0
    translucent <- newIORef javaNull
    repeated <- newIORef javaNull
    lastTint <- newIORef 0
    let this = GDWorldImage header_ source width height original suppliedFrame rotated lastWidth lastHeight lastAngle panelPixels panelWidth panelHeight panelBorders tiledPanel lastAlpha translucent repeated lastTint
    jregisterLevel header_ this
    jregisterMethod header_ "setFrame" (\() -> setFrame_impl this)
    jregisterMethod header_ "getSource" (\() -> getSource_impl this)
    jregisterMethod header_ "filter" (\() -> filter_impl this)
    jregisterMethod header_ "panel" (\() -> panel_impl this)
    jregisterMethod header_ "tileImage" (\() -> tileImage_impl this)
    jregisterMethod header_ "repeatedTile" (\() -> repeatedTile_impl this)
    jregisterMethod header_ "tile" (\() -> tile_impl this)
    jregisterMethod header_ "region" (\() -> region_impl this)
    jregisterMethod header_ "draw" (\() -> draw_j6_impl this)
    jregisterMethod header_ "draw_7" (\() -> draw_j7_impl this)
    pure this

initFields_ :: GDWorldImage -> IO ()
initFields_ this = do
    jset this.original ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.rotated ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.lastAngle ((Prelude.negate 1))
    jset this.panelPixels ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.panelBorders ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.lastAlpha (255)
    jset this.translucent ((jnewArray (0) javaNull))
    jset this.repeated ((jnewArray (0) javaNull))
    jset this.lastTint ((0xffffffff - 0x100000000))
    pure ()


setFrame :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (())
setFrame object_ a1 = jmethod object_ "setFrame" (\() -> (setFrame_impl (javaCast object_ :: GDWorldImage))) () a1

setFrame_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (())
setFrame_super object_ a1 = (setFrame_impl (javaCast object_ :: GDWorldImage)) a1

setFrame_impl :: GDWorldImage -> JavaArray (Int) -> IO (())
setFrame_impl this pixels = do
        when ((jlength pixels) /= (jint ((jget (this).width) * (jget (this).height)))) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Incorrect frame dimensions"))
        when ((jlength (jget (this).original)) /= (jlength pixels)) $ do
            jset (this).original ((jnewArray ((jlength pixels)) 0 :: JavaArray (Int)))
        Control.Monad.void (jarraycopy pixels 0 (jget (this).original) 0 (jlength pixels))
        jset (this).suppliedFrame (True)
        jset (this).lastAngle ((Prelude.negate 1))
        pure ()


install :: Source.Source -> IO (())
install loader = do
        jset GDWorldImage.loader (loader)
        pure ()


-- throws Exception
load :: String -> IO (Image.Image)
load !resource = do
        (Source.load ((jget GDWorldImage.loader)) resource)

-- Java overloaded constructors with 1 parameters: call the overload for the types of the arguments
new_1 :: (JavaObjectClass o1) => o1 -> IO GDWorldImage
new_1 a1
    | joverloadMatches a1 (javaNull :: String) = new_1_overload1 (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: Image.Image) = new_1_overload2 (javaCast a1 :: Image.Image)
    | otherwise = new_1_overload2 (javaCast a1 :: Image.Image)

init_1 :: (JavaObjectClass o1) => GDWorldImage -> o1 -> IO ()
init_1 this a1
    | joverloadMatches a1 (javaNull :: String) = init_1_overload1 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: Image.Image) = init_1_overload2 this (javaCast a1 :: Image.Image)
    | otherwise = init_1_overload2 this (javaCast a1 :: Image.Image)


new_1_overload1 :: String -> IO GDWorldImage
new_1_overload1 resource = do
    this <- newRecord_
    init_1_overload1 this resource
    pure this

init_1_overload1 :: GDWorldImage -> String -> IO ()
init_1_overload1 this resource = do
        initFields_ this
        assignedValue <- (GDWorldImage.load resource)
        jset (this).source (assignedValue)
        assignedValue <- (Image.getWidth ((jget (this).source)))
        jset (this).width (assignedValue)
        assignedValue <- (Image.getHeight ((jget (this).source)))
        jset (this).height (assignedValue)
        pure ()


getSource :: (JavaObjectClass this_) => this_ -> IO (Image.Image)
getSource object_ = jmethod object_ "getSource" (\() -> (getSource_impl (javaCast object_ :: GDWorldImage))) ()

getSource_super :: (JavaObjectClass this_) => this_ -> IO (Image.Image)
getSource_super object_ = (getSource_impl (javaCast object_ :: GDWorldImage))

getSource_impl :: GDWorldImage -> IO (Image.Image)
getSource_impl this = do
        jpure ((jget (this).source))

new_1_overload2 :: Image.Image -> IO GDWorldImage
new_1_overload2 image = do
    this <- newRecord_
    init_1_overload2 this image
    pure this

init_1_overload2 :: GDWorldImage -> Image.Image -> IO ()
init_1_overload2 this image = do
        initFields_ this
        jset (this).source (image)
        assignedValue <- (Image.getWidth image)
        jset (this).width (assignedValue)
        assignedValue <- (Image.getHeight image)
        jset (this).height (assignedValue)
        pure ()


filter :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (GDWorldImage)
filter object_ a1 a2 a3 = jmethod object_ "filter" (\() -> (filter_impl (javaCast object_ :: GDWorldImage))) () a1 a2 a3

filter_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (GDWorldImage)
filter_super object_ a1 a2 a3 = (filter_impl (javaCast object_ :: GDWorldImage)) a1 a2 a3

filter_impl :: GDWorldImage -> String -> Int -> Int -> IO (GDWorldImage)
filter_impl this !type_ !amount !color = do
        pixels <- jpure ((jnewArray ((jint ((jget (this).width) * (jget (this).height)))) 0 :: JavaArray (Int)))
        result <- jpure ((jnewArray ((jlength pixels)) 0 :: JavaArray (Int)))
        Control.Monad.void (Image.getRGB ((jget (this).source)) pixels 0 (jget (this).width) 0 0 (jget (this).width) (jget (this).height))
        size <- jpure ((jmax (1) (jmin (amount) (jmax (jget (this).width) (jget (this).height)))))
        pixelate <- jpure ((type_ == "Pixelate"))
        forM_ [0 .. (jget (this).height) - 1] $ \y -> javaIteration (pure ()) $ do
            forM_ [0 .. (jget (this).width) - 1] $ \x -> javaIteration (pure ()) $ do
                index <- jpure ((jint ((jint (y * (jget (this).width))) + x)))
                if pixelate then do
                    sx <- jpure ((jmin (jint ((jget (this).width) - 1)) (jint ((jint ((jidiv x size) * size)) + (jidiv size 2)))))
                    sy <- jpure ((jmin (jint ((jget (this).height) - 1)) (jint ((jint ((jidiv y size) * size)) + (jidiv size 2)))))
                    jsetIndex result (index) ((jindex pixels ((jint ((jint (sy * (jget (this).width))) + sx)))))
                else do
                    jsetIndex result (index) ((jindex pixels (index)))
                    when (((jiushr (jindex pixels (index)) 24)) > 0) $ do
                        throwIO JavaContinue
                    Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [(jmax (0) (jint (y - size))) .. (jmin (jint ((jget (this).height) - 1)) (jint (y + size)))] $ \row -> javaIteration (pure ()) $ do
                        Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [(jmax (0) (jint (x - size))) .. (jmin (jint ((jget (this).width) - 1)) (jint (x + size)))] $ \col -> javaIteration (pure ()) $ do
                            when (((jint ((jint (((jint (col - x))) * ((jint (col - x))))) + (jint (((jint (row - y))) * ((jint (row - y))))))) <= (jint (size * size))) && (((jiushr (jindex pixels ((jint ((jint (row * (jget (this).width))) + col)))) 24)) > 0)) $ do
                                jsetIndex result (index) (color)
                                throwIO JavaBreak
                        when ((jindex result (index)) == color) $ do
                            throwIO JavaBreak
        hoisted_N69210 <- (Image.createRGBImage result (jget (this).width) (jget (this).height) True)
        (new_1 (hoisted_N69210))


panelCoordinate :: Int -> Int -> Int -> Int -> Int -> Bool -> IO (Int)
panelCoordinate !position !span !sourceSpan !start !end !tiled = do
    javaCatchReturn $ do
        first <- jpure ((jmax (0) (jmin (start) (jmin (sourceSpan) (span)))))
        last <- jpure ((jmax (0) (jmin (end) (jint ((jmin (sourceSpan) (span)) - first)))))
        when (position < first) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (position) :: Int32) :: Int) :: Int)
        when (position >= (jint (span - last))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (sourceSpan - ((jint (span - position)))))) :: Int32) :: Int) :: Int)
        center <- jpure ((jint ((jint (sourceSpan - first)) - last)))
        when (center <= 0) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jmin (first) (jint (sourceSpan - 1)))) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (first + ((if tiled then (jirem ((jint (position - first))) center) else (jidiv (jint (((jint (position - first))) * center)) ((jint ((jint (span - first)) - last))))))))) :: Int32) :: Int))


panel :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> JavaArray (Int) -> Bool -> IO (())
panel object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "panel" (\() -> (panel_impl (javaCast object_ :: GDWorldImage))) () a1 a2 a3 a4 a5 a6 a7

panel_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> JavaArray (Int) -> Bool -> IO (())
panel_super object_ a1 a2 a3 a4 a5 a6 a7 = (panel_impl (javaCast object_ :: GDWorldImage)) a1 a2 a3 a4 a5 a6 a7

panel_impl :: GDWorldImage -> Graphics.Graphics -> Int -> Int -> Int -> Int -> JavaArray (Int) -> Bool -> IO (())
panel_impl this graphics !x !y !w !h borders !tiled = do
    javaCatchReturn $ do
        when (((w <= 0) || (h <= 0)) || (((Prelude.fromIntegral w) * ((Prelude.fromIntegral h))) > 4194304)) $ do
            javaReturn (())
        when (((((jget (this).panelWidth) /= w) || ((jget (this).panelHeight) /= h)) || ((jget (this).panelBorders) /= borders)) || ((jget (this).tiledPanel) /= tiled)) $ do
            when ((jlength (jget (this).original)) == 0) $ do
                jset (this).original ((jnewArray ((jint ((jget (this).width) * (jget (this).height)))) 0 :: JavaArray (Int)))
                Control.Monad.void (Image.getRGB ((jget (this).source)) (jget (this).original) 0 (jget (this).width) 0 0 (jget (this).width) (jget (this).height))
            when ((jlength (jget (this).panelPixels)) /= (jint (w * h))) $ do
                jset (this).panelPixels ((jnewArray ((jint (w * h))) 0 :: JavaArray (Int)))
            forM_ [0 .. h - 1] $ \row -> javaIteration (pure ()) $ do
                sy <- (GDWorldImage.panelCoordinate row h (jget (this).height) (jindex borders (1)) (jindex borders (3)) tiled)
                forM_ [0 .. w - 1] $ \col -> javaIteration (pure ()) $ do
                    sx <- (GDWorldImage.panelCoordinate col w (jget (this).width) (jindex borders (0)) (jindex borders (2)) tiled)
                    jsetIndex ((jget (this).panelPixels)) ((jint ((jint (row * w)) + col))) ((jindex ((jget (this).original)) ((jint ((jint (sy * (jget (this).width))) + sx)))))
            jset (this).panelWidth (w)
            jset (this).panelHeight (h)
            jset (this).panelBorders (borders)
            jset (this).tiledPanel (tiled)
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).panelPixels) 0 w x y w h True)
    pure ()


tileImage :: (JavaObjectClass this_) => this_ -> Int -> IO (Image.Image)
tileImage object_ a1 = jmethod object_ "tileImage" (\() -> (tileImage_impl (javaCast object_ :: GDWorldImage))) () a1

tileImage_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Image.Image)
tileImage_super object_ a1 = (tileImage_impl (javaCast object_ :: GDWorldImage)) a1

tileImage_impl :: GDWorldImage -> Int -> IO (Image.Image)
tileImage_impl this !opacity = do
    javaCatchReturn $ do
        when (opacity >= 255) $ do
            javaReturn ((jget (this).source))
        readIORef (this).lastAlpha >>= \javaGuardValue_ -> when (javaGuardValue_ /= opacity) $ do
            tinted <- jpure ((jnewArray ((jint ((jget (this).width) * (jget (this).height)))) 0 :: JavaArray (Int)))
            Control.Monad.void (Image.getRGB ((jget (this).source)) tinted 0 (jget (this).width) 0 0 (jget (this).width) (jget (this).height))
            forM_ [0 .. (jlength tinted) - 1] $ \i -> javaIteration (pure ()) $ do
                alpha <- jpure ((jidiv (jint (((jiushr (jindex tinted (i)) 24)) * opacity)) 255))
                jsetIndex tinted (i) (((((jindex tinted (i)) Data.Bits..&. 0xffffff)) Data.Bits..|. ((jishl alpha 24))))
            hoisted_N72768 <- (Image.createRGBImage tinted (jget (this).width) (jget (this).height) True)
            jset (this).translucent ((jarrayFromList [hoisted_N72768]))
            jset (this).lastAlpha (opacity)
        jpure ((jindex ((jget (this).translucent)) (0)))


repeatedTile :: (JavaObjectClass this_) => this_ -> IO (Image.Image)
repeatedTile object_ = jmethod object_ "repeatedTile" (\() -> (repeatedTile_impl (javaCast object_ :: GDWorldImage))) ()

repeatedTile_super :: (JavaObjectClass this_) => this_ -> IO (Image.Image)
repeatedTile_super object_ = (repeatedTile_impl (javaCast object_ :: GDWorldImage))

repeatedTile_impl :: GDWorldImage -> IO (Image.Image)
repeatedTile_impl this = do
        when ((jlength (jget (this).repeated)) == 0) $ do
            width <- jpure ((jint ((jidiv 256 (jget (this).width)) * (jget (this).width))))
            height <- jpure ((jint ((jidiv 256 (jget (this).height)) * (jget (this).height))))
            sourcePixels <- jpure ((jnewArray ((jint ((jget (this).width) * (jget (this).height)))) 0 :: JavaArray (Int)))
            Control.Monad.void (Image.getRGB ((jget (this).source)) sourcePixels 0 (jget (this).width) 0 0 (jget (this).width) (jget (this).height))
            pixels <- jpure ((jnewArray ((jint (width * height))) 0 :: JavaArray (Int)))
            forM_ [0 .. height - 1] $ \y -> javaIteration (pure ()) $ do
                forM_ [0, 0 + ((jget (this).width)) .. width - 1] $ \x -> javaIteration (pure ()) $ do
                    Control.Monad.void (jarraycopy sourcePixels (jint (((jirem y (jget (this).height))) * (jget (this).width))) pixels (jint ((jint (y * width)) + x)) (jget (this).width))
            hoisted_N73868 <- (Image.createRGBImage pixels width height True)
            jset (this).repeated ((jarrayFromList [hoisted_N73868]))
        jpure ((jindex ((jget (this).repeated)) (0)))


tile :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
tile object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "tile" (\() -> (tile_impl (javaCast object_ :: GDWorldImage))) () a1 a2 a3 a4 a5 a6 a7 a8

tile_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
tile_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (tile_impl (javaCast object_ :: GDWorldImage)) a1 a2 a3 a4 a5 a6 a7 a8

tile_impl :: GDWorldImage -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
tile_impl this graphics !x !y !w !h !offsetX !offsetY !opacity = do
    javaCatchReturn $ do
        when (opacity <= 0) $ do
            javaReturn (())
        repeat <- jpure ((((((((Prelude.not (jget (this).suppliedFrame)) && (opacity >= 255)) && ((jget (this).width) > 0)) && ((jget (this).height) > 0)) && ((jget (this).width) <= 128)) && ((jget (this).height) <= 128)) && (((Prelude.fromIntegral w) * ((Prelude.fromIntegral h))) > (256 * ((256 :: Int64))))))
        hoisted_N74334 <- jpure ((jget (this).suppliedFrame))
        tile <- jpure ((if hoisted_N74334 then (jget (this).source) else (if repeat then (jio (GDWorldImage.repeatedTile this)) else (jio (GDWorldImage.tileImage this opacity)))))
        tileWidth <- (Image.getWidth tile)
        tileHeight <- (Image.getHeight tile)
        hoisted_N74582 <- (Graphics.getClipX graphics)
        left <- jpure ((jmax (x) (hoisted_N74582)))
        hoisted_N74660 <- (Graphics.getClipY graphics)
        top <- jpure ((jmax (y) (hoisted_N74660)))
        hoisted_N74758 <- (Graphics.getClipX graphics)
        hoisted_N74777 <- (Graphics.getClipWidth graphics)
        right <- jpure ((jmin (jint (x + w)) (jint (hoisted_N74758 + hoisted_N74777))))
        hoisted_N74876 <- (Graphics.getClipY graphics)
        hoisted_N74895 <- (Graphics.getClipHeight graphics)
        bottom <- jpure ((jmin (jint (y + h)) (jint (hoisted_N74876 + hoisted_N74895))))
        row <- newIORef =<< jpure (top :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jget row) < bottom) $ javaIteration (do { loop }) $ do
            sy <- jpure ((jfloorMod (jint ((jint ((jget row) - y)) + offsetY)) tileHeight))
            rows <- jpure ((jmin (jint (tileHeight - sy)) (jint (bottom - (jget row)))))
            col <- newIORef =<< jpure (left :: Int)
            fix $ \loop -> pure () >>= \() -> when ((jget col) < right) $ javaIteration (do { loop }) $ do
                sx <- jpure ((jfloorMod (jint ((jint ((jget col) - x)) + offsetX)) tileWidth))
                columns <- jpure ((jmin (jint (tileWidth - sx)) (jint (right - (jget col)))))
                readIORef (this).suppliedFrame >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    Control.Monad.void (Graphics.drawRGB graphics (jget (this).original) (jint ((jint (sy * tileWidth)) + sx)) tileWidth (jget col) (jget row) columns rows True)
                else do
                    Control.Monad.void (Graphics.drawRegion graphics tile sx sy columns rows 0 (jget col) (jget row) (Graphics.lEFT Data.Bits..|. Graphics.tOP))
                jset col ((jint ((jget col) + columns)))
            jset row ((jint ((jget row) + rows)))
    pure ()


region :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
region object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "region" (\() -> (region_impl (javaCast object_ :: GDWorldImage))) () a1 a2 a3 a4 a5 a6 a7

region_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
region_super object_ a1 a2 a3 a4 a5 a6 a7 = (region_impl (javaCast object_ :: GDWorldImage)) a1 a2 a3 a4 a5 a6 a7

region_impl :: GDWorldImage -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
region_impl this graphics !x !y !maskX !maskY !maskWidth !maskHeight = do
        left <- jpure ((jmax (x) (maskX)))
        top <- jpure ((jmax (y) (maskY)))
        right <- jpure ((jmin (jint (x + (jget (this).width))) (jint (maskX + maskWidth))))
        bottom <- jpure ((jmin (jint (y + (jget (this).height))) (jint (maskY + maskHeight))))
        when ((left < right) && (top < bottom)) $ do
            Control.Monad.void (Graphics.drawRegion graphics (jget (this).source) (jint (left - x)) (jint (top - y)) (jint (right - left)) (jint (bottom - top)) 0 left top (Graphics.lEFT Data.Bits..|. Graphics.tOP))
        pure ()


tint :: Int -> Int -> IO (Int)
tint !pixel !tint = do
    javaCatchReturn $ do
        when (tint == (0xffffffff - 0x100000000)) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (pixel) :: Int32) :: Int) :: Int)
        alpha <- jpure ((jidiv (jint (((jiushr pixel 24)) * ((jiushr tint 24)))) 255))
        red <- jpure ((jidiv (jint ((((jishr pixel 16) Data.Bits..&. 255)) * (((jishr tint 16) Data.Bits..&. 255)))) 255))
        green <- jpure ((jidiv (jint ((((jishr pixel 8) Data.Bits..&. 255)) * (((jishr tint 8) Data.Bits..&. 255)))) 255))
        blue <- jpure ((jidiv (jint (((pixel Data.Bits..&. 255)) * ((tint Data.Bits..&. 255)))) 255))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((((jishl alpha 24) Data.Bits..|. (jishl red 16)) Data.Bits..|. (jishl green 8)) Data.Bits..|. blue)) :: Int32) :: Int))


draw_j6 :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> IO (())
draw_j6 object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "draw" (\() -> (draw_j6_impl (javaCast object_ :: GDWorldImage))) () a1 a2 a3 a4 a5 a6

draw_j6_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> IO (())
draw_j6_super object_ a1 a2 a3 a4 a5 a6 = (draw_j6_impl (javaCast object_ :: GDWorldImage)) a1 a2 a3 a4 a5 a6

draw_j6_impl :: GDWorldImage -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> IO (())
draw_j6_impl this graphics !x !y !angle !w !h = do
        Control.Monad.void (GDWorldImage.draw_j7 this graphics x y angle w h (0xffffffff - 0x100000000))
        pure ()


draw_j7 :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
draw_j7 object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "draw_7" (\() -> (draw_j7_impl (javaCast object_ :: GDWorldImage))) () a1 a2 a3 a4 a5 a6 a7

draw_j7_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
draw_j7_super object_ a1 a2 a3 a4 a5 a6 a7 = (draw_j7_impl (javaCast object_ :: GDWorldImage)) a1 a2 a3 a4 a5 a6 a7

draw_j7_impl :: GDWorldImage -> Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
draw_j7_impl this graphics !x !y !angle !w !h !tint = do
    javaCatchReturn $ do
        when ((w <= 0) || (h <= 0)) $ do
            javaReturn (())
        heading <- jpure ((jfloorMod angle 360))
        when (((((jget (this).suppliedFrame) && (heading == 0)) && (w == (jget (this).width))) && (h == (jget (this).height))) && (tint == (0xffffffff - 0x100000000))) $ do
            Control.Monad.void (Graphics.drawRGB graphics (jget (this).original) 0 w x y w h True)
            javaReturn (())
        when ((Prelude.not (jget (this).suppliedFrame)) && (((((((tint == (0xffffffff - 0x100000000)) && (heading == 0)) && (w == (jget (this).width))) && (h == (jget (this).height)))) || (((Prelude.fromIntegral w) * ((Prelude.fromIntegral h))) > ((1048576 :: Int64)))))) $ do
            hoisted_N78328 <- (Graphics.getClipX graphics)
            left <- jpure ((jmax (x) (hoisted_N78328)))
            hoisted_N78406 <- (Graphics.getClipY graphics)
            top <- jpure ((jmax (y) (hoisted_N78406)))
            hoisted_N78489 <- jpure ((jget (this).width))
            hoisted_N78510 <- (Graphics.getClipX graphics)
            hoisted_N78529 <- (Graphics.getClipWidth graphics)
            right <- jpure ((jmin (jint (x + hoisted_N78489)) (jint (hoisted_N78510 + hoisted_N78529))))
            hoisted_N78613 <- jpure ((jget (this).height))
            hoisted_N78634 <- (Graphics.getClipY graphics)
            hoisted_N78653 <- (Graphics.getClipHeight graphics)
            bottom <- jpure ((jmin (jint (y + hoisted_N78613)) (jint (hoisted_N78634 + hoisted_N78653))))
            when ((left < right) && (top < bottom)) $ do
                Control.Monad.void (Graphics.drawRegion graphics (jget (this).source) (jint (left - x)) (jint (top - y)) (jint (right - left)) (jint (bottom - top)) 0 left top (Graphics.lEFT Data.Bits..|. Graphics.tOP))
            javaReturn (())
        columns <- jpure ((if (heading == 0) then w else (jd2i (Prelude.fromIntegral (Prelude.ceiling (jhypot (Prelude.fromIntegral w) (Prelude.fromIntegral h)) :: Integer) :: Double))))
        rows <- jpure ((if (heading == 0) then h else columns))
        drawX <- jpure ((jint (x + (jidiv ((jint (w - columns))) 2))))
        drawY <- jpure ((jint (y + (jidiv ((jint (h - rows))) 2))))
        when (((((jint (drawX + columns)) <= (jio (Graphics.getClipX graphics))) || ((jint (drawY + rows)) <= (jio (Graphics.getClipY graphics)))) || (drawX >= (jint ((jio (Graphics.getClipX graphics)) + (jio (Graphics.getClipWidth graphics)))))) || (drawY >= (jint ((jio (Graphics.getClipY graphics)) + (jio (Graphics.getClipHeight graphics)))))) $ do
            javaReturn (())
        when ((jlength (jget (this).original)) == 0) $ do
            jset (this).original ((jnewArray ((jint ((jget (this).width) * (jget (this).height)))) 0 :: JavaArray (Int)))
            Control.Monad.void (Image.getRGB ((jget (this).source)) (jget (this).original) 0 (jget (this).width) 0 0 (jget (this).width) (jget (this).height))
        when ((jlength (jget (this).rotated)) /= (jint (columns * rows))) $ do
            jset (this).rotated ((jnewArray ((jint (columns * rows))) 0 :: JavaArray (Int)))
        when (((((jget (this).lastAngle) /= heading) || ((jget (this).lastWidth) /= w)) || ((jget (this).lastHeight) /= h)) || ((jget (this).lastTint) /= tint)) $ do
            cos <- jpure ((Prelude.cos ((Prelude.fromIntegral heading) * pi / 180)))
            sin <- jpure ((Prelude.sin ((Prelude.fromIntegral heading) * pi / 180)))
            forM_ [0 .. rows - 1] $ \row -> javaIteration (pure ()) $ do
                dy <- jpure (((((Prelude.fromIntegral row)) + 0.5) - (((Prelude.fromIntegral rows)) * 0.5)))
                forM_ [0 .. columns - 1] $ \col -> javaIteration (pure ()) $ do
                    dx <- jpure (((((Prelude.fromIntegral col)) + 0.5) - (((Prelude.fromIntegral columns)) * 0.5)))
                    sx <- jpure ((jd2i (Prelude.fromIntegral (Prelude.floor ((((Prelude.fromIntegral (jget (this).width))) * 0.5) + (((((cos * dx) + (sin * dy))) * ((Prelude.fromIntegral (jget (this).width)))) / ((Prelude.fromIntegral w)))) :: Integer) :: Double)))
                    sy <- jpure ((jd2i (Prelude.fromIntegral (Prelude.floor ((((Prelude.fromIntegral (jget (this).height))) * 0.5) + ((((((Prelude.negate sin) * dx) + (cos * dy))) * ((Prelude.fromIntegral (jget (this).height)))) / ((Prelude.fromIntegral h)))) :: Integer) :: Double)))
                    hoisted_N80939 <- jpure ((jget (this).rotated))
                    jsetIndex hoisted_N80939 ((jint ((jint (row * columns)) + col))) ((if ((((sx < 0) || (sy < 0)) || (sx >= (jget (this).width))) || (sy >= (jget (this).height))) then 0 else (jio (GDWorldImage.tint (jindex ((jget (this).original)) ((jint ((jint (sy * (jget (this).width))) + sx)))) tint))))
            jset (this).lastWidth (w)
            jset (this).lastHeight (h)
            jset (this).lastAngle (heading)
            jset (this).lastTint (tint)
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).rotated) 0 columns drawX drawY columns rows True)
    pure ()

-- The Java overloads of draw by their parameter count
class JArity_GDWorldImage_draw f_ where
    draw :: f_
instance (JavaObjectClass this_, a1 ~ (Graphics.Graphics), a2 ~ (Int), a3 ~ (Int), a4 ~ (Int), a5 ~ (Int), a6 ~ (Int), r_ ~ (())) => JArity_GDWorldImage_draw (this_ -> a1 -> a2 -> a3 -> a4 -> a5 -> a6 -> IO r_) where
    draw = draw_j6
instance (JavaObjectClass this_, a1 ~ (Graphics.Graphics), a2 ~ (Int), a3 ~ (Int), a4 ~ (Int), a5 ~ (Int), a6 ~ (Int), a7 ~ (Int), r_ ~ (())) => JArity_GDWorldImage_draw (this_ -> a1 -> a2 -> a3 -> a4 -> a5 -> a6 -> a7 -> IO r_) where
    draw = draw_j7

-- Java nested class Source: move it to its own module Source

