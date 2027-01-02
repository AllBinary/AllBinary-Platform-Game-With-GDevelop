{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDScrollView where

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
import qualified GDWorldImage -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDScrollView = GDScrollView
    { header_ :: JavaHeader
    , width :: IORef (Int)
    , height :: IORef (Int)
    , track :: IORef (Int)
    , thumb :: IORef (Int)
    , stride :: IORef (Int)
    , limit :: IORef (Int)
    , pixels :: IORef (JavaArray (Int))
    , view :: IORef (JavaArray (Int))
    , pointer :: IORef (Int)
    , start :: IORef (Int)
    , initial :: IORef (Int)
    , thumbDrag :: IORef (Bool)
    , page :: IORef (Bool)
    , offset :: IORef (Int)
    }

instance JavaNull GDScrollView where
    javaNull = javaNullRecord "GDScrollView"

instance JavaEquals GDScrollView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDScrollView where
    (==) = jrecordEquals

instance JavaObjectClass GDScrollView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDScrollView"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDScrollView a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDScrollView a where
    jfieldOf object = object.height

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "track" GDScrollView a where
    jfieldOf object = object.track

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "thumb" GDScrollView a where
    jfieldOf object = object.thumb

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "stride" GDScrollView a where
    jfieldOf object = object.stride

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "limit" GDScrollView a where
    jfieldOf object = object.limit

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDScrollView a where
    jfieldOf object = object.pixels

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "view" GDScrollView a where
    jfieldOf object = object.view

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "pointer" GDScrollView a where
    jfieldOf object = object.pointer

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "start" GDScrollView a where
    jfieldOf object = object.start

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "initial" GDScrollView a where
    jfieldOf object = object.initial

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "thumbDrag" GDScrollView a where
    jfieldOf object = object.thumbDrag

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "page" GDScrollView a where
    jfieldOf object = object.page

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "offset" GDScrollView a where
    jfieldOf object = object.offset

eMPTY :: GDScrollView
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDScrollView
newRecord_ = do
    header_ <- newJavaHeader
    width <- newIORef 0
    height <- newIORef 0
    track <- newIORef 0
    thumb <- newIORef 0
    stride <- newIORef 0
    limit <- newIORef 0
    pixels <- newIORef javaNull
    view <- newIORef javaNull
    pointer <- newIORef 0
    start <- newIORef 0
    initial <- newIORef 0
    thumbDrag <- newIORef False
    page <- newIORef False
    offset <- newIORef 0
    let this = GDScrollView header_ width height track thumb stride limit pixels view pointer start initial thumbDrag page offset
    jregisterLevel header_ this
    jregisterMethod header_ "position" (\() -> position_impl this)
    jregisterMethod header_ "range" (\() -> range_impl this)
    jregisterMethod header_ "thumbY" (\() -> thumbY_impl this)
    jregisterMethod header_ "drag" (\() -> drag_impl this)
    jregisterMethod header_ "end" (\() -> end_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDScrollView -> IO ()
initFields_ this = do
    jset this.pixels ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.view ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.pointer ((Prelude.negate 1))
    pure ()

new_ :: IO GDScrollView
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDScrollView -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()

new_5 :: String -> Int -> Int -> Int -> Int -> IO GDScrollView
new_5 asset width height track thumb = do
    this <- newRecord_
    init_5 this asset width height track thumb
    pure this

init_5 :: GDScrollView -> String -> Int -> Int -> Int -> Int -> IO ()
init_5 this asset width height track thumb = do
        initFields_ this
        atlas <- (GDWorldImage.load asset)
        jset (this).width (width)
        jset (this).height (height)
        jset (this).track (track)
        jset (this).thumb (thumb)
        assignedValue <- (Image.getWidth atlas)
        jset (this).stride (assignedValue)
        hoisted_N66432 <- (Image.getHeight atlas)
        jset (this).limit ((jint (hoisted_N66432 - height)))
        when ((((jget (this).limit) < 0) || ((jget (this).stride) < (jint (width + track)))) || (thumb > height)) $ do
            javaThrow ((JavaException "IllegalArgumentException" asset))
        hoisted_N66656 <- jpure ((jget (this).stride))
        hoisted_N66671 <- (Image.getHeight atlas)
        jset (this).pixels ((jnewArray ((jint (hoisted_N66656 * hoisted_N66671))) 0 :: JavaArray (Int)))
        jset (this).view ((jnewArray ((jint (width * height))) 0 :: JavaArray (Int)))
        hoisted_N66786 <- jpure ((jget (this).pixels))
        hoisted_N66807 <- jpure ((jget (this).stride))
        hoisted_N66832 <- jpure ((jget (this).stride))
        hoisted_N66847 <- (Image.getHeight atlas)
        Control.Monad.void (Image.getRGB atlas hoisted_N66786 0 hoisted_N66807 0 0 hoisted_N66832 (hoisted_N66847))
        pure ()


position :: (JavaObjectClass this_) => this_ -> IO (Int)
position object_ = jmethod object_ "position" (\() -> (position_impl (javaCast object_ :: GDScrollView))) ()

position_super :: (JavaObjectClass this_) => this_ -> IO (Int)
position_super object_ = (position_impl (javaCast object_ :: GDScrollView))

position_impl :: GDScrollView -> IO (Int)
position_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).offset)) :: Int32) :: Int))


range :: (JavaObjectClass this_) => this_ -> IO (Int)
range object_ = jmethod object_ "range" (\() -> (range_impl (javaCast object_ :: GDScrollView))) ()

range_super :: (JavaObjectClass this_) => this_ -> IO (Int)
range_super object_ = (range_impl (javaCast object_ :: GDScrollView))

range_impl :: GDScrollView -> IO (Int)
range_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).limit)) :: Int32) :: Int))


thumbY :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
thumbY object_ a1 = jmethod object_ "thumbY" (\() -> (thumbY_impl (javaCast object_ :: GDScrollView))) () a1

thumbY_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
thumbY_super object_ a1 = (thumbY_impl (javaCast object_ :: GDScrollView)) a1

thumbY_impl :: GDScrollView -> Int -> IO (Int)
thumbY_impl this !position = do
        hoisted_N67111 <- jpure ((jget (this).limit))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if (hoisted_N67111 == 0) then 0 else (jroundf (((Prelude.fromIntegral position) * ((Prelude.fromIntegral ((jint ((jget (this).height) - (jget (this).thumb))))))) / ((Prelude.fromIntegral (jget (this).limit))))))) :: Int32) :: Int))


drag :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Bool -> IO (())
drag object_ a1 a2 a3 a4 a5 = jmethod object_ "drag" (\() -> (drag_impl (javaCast object_ :: GDScrollView))) () a1 a2 a3 a4 a5

drag_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Bool -> IO (())
drag_super object_ a1 a2 a3 a4 a5 = (drag_impl (javaCast object_ :: GDScrollView)) a1 a2 a3 a4 a5

drag_impl :: GDScrollView -> Int -> Int -> Int -> Int -> Bool -> IO (())
drag_impl this !id !x !y !currentY !released = do
    javaCatchReturn $ do
        when ((((((jget (this).limit) == 0) || (x < 0)) || (y < 0)) || (x >= (jget (this).width))) || (y >= (jget (this).height))) $ do
            javaReturn (())
        readIORef (this).pointer >>= \javaGuardValue_ -> when (javaGuardValue_ == (Prelude.negate 1)) $ do
            jset (this).pointer (id)
            jset (this).initial ((jget (this).offset))
            jset (this).start (y)
            jset (this).thumbDrag ((((jget (this).track) > 0) && (x >= (jint ((jget (this).width) - (jget (this).track))))))
            top <- (GDScrollView.thumbY this (jget (this).offset))
            jset (this).page (((jget (this).thumbDrag) && (((y < top) || (y >= (jint (top + (jget (this).thumb))))))))
        readIORef (this).pointer >>= \javaGuardValue_ -> when (javaGuardValue_ /= id) $ do
            javaReturn (())
        readIORef (this).page >>= \javaGuardValue_ -> if javaGuardValue_ then do
            when released $ do
                hoisted_N68431 <- (GDScrollView.thumbY this (jget (this).initial))
                jset (this).offset ((if (currentY < hoisted_N68431) then 0 else (jget (this).limit)))
        else do
            delta <- jpure ((jint (currentY - (jget (this).start))))
            hoisted_N68068 <- jpure ((jget (this).thumbDrag))
            change <- jpure ((if hoisted_N68068 then (jroundf (((Prelude.fromIntegral delta) * ((Prelude.fromIntegral (jget (this).limit)))) / ((Prelude.fromIntegral (jmax (1) (jint ((jget (this).height) - (jget (this).thumb)))))))) else (jint (Prelude.negate delta))))
            jset (this).offset ((jmax (0) (jmin (jget (this).limit) (jint ((jget (this).initial) + change)))))
        when released $ do
            jset (this).pointer ((Prelude.negate 1))
    pure ()


end :: (JavaObjectClass this_) => this_ -> IO (())
end object_ = jmethod object_ "end" (\() -> (end_impl (javaCast object_ :: GDScrollView))) ()

end_super :: (JavaObjectClass this_) => this_ -> IO (())
end_super object_ = (end_impl (javaCast object_ :: GDScrollView))

end_impl :: GDScrollView -> IO (())
end_impl this = do
        jset (this).pointer ((Prelude.negate 1))
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDScrollView))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDScrollView)) a1 a2 a3

paint_impl :: GDScrollView -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this graphics !x !y = do
        position <- jpure ((jget (this).offset))
        top <- (GDScrollView.thumbY this position)
        textWidth <- jpure ((jint ((jget (this).width) - (jget (this).track))))
        forM_ [0 .. (jget (this).height) - 1] $ \row -> javaIteration (pure ()) $ do
            dest <- jpure ((jint (row * (jget (this).width))))
            Control.Monad.void (jarraycopy (jget (this).pixels) (jint (((jint (position + row))) * (jget (this).stride))) (jget (this).view) dest textWidth)
            readIORef (this).track >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
                throwIO JavaContinue
            Control.Monad.void (jarraycopy (jget (this).pixels) (jint ((jint (row * (jget (this).stride))) + textWidth)) (jget (this).view) (jint (dest + textWidth)) (jget (this).track))
            when ((row >= top) && (row < (jint (top + (jget (this).thumb))))) $ do
                start <- jpure ((jint ((jint (((jint (row - top))) * (jget (this).stride))) + (jget (this).width))))
                forM_ [0 .. (jget (this).track) - 1] $ \col -> javaIteration (pure ()) $ do
                    color <- jpure ((jindex ((jget (this).pixels)) ((jint (start + col)))))
                    when (((jiushr color 24)) > 127) $ do
                        jsetIndex ((jget (this).view)) ((jint ((jint (dest + textWidth)) + col))) (color)
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).view) 0 (jget (this).width) x y (jget (this).width) (jget (this).height) True)
        pure ()


