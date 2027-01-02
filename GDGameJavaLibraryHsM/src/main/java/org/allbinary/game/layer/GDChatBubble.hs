{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDChatBubble where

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
import qualified GDRichText -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics

default (Int, Int64, Double)

data GDChatBubble = GDChatBubble
    { header_ :: JavaHeader
    , background :: IORef (Int)
    , tag :: IORef (Int)
    , message :: IORef (String)
    , title :: IORef (String)
    , lines :: IORef (JavaArray (String))
    , x :: IORef (Int)
    , y :: IORef (Int)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , style :: IORef (GDRichText.GDRichText)
    , nameStyle :: IORef (GDRichText.GDRichText)
    , nameLayers :: IORef (JavaArray (GDGameLayer.GDGameLayer))
    , pixels :: IORef (JavaArray (Int))
    , heading :: IORef (JavaArray (Int))
    }

instance JavaNull GDChatBubble where
    javaNull = javaNullRecord "GDChatBubble"

instance JavaEquals GDChatBubble where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDChatBubble where
    (==) = jrecordEquals

instance JavaObjectClass GDChatBubble where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDChatBubble"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "background" GDChatBubble a where
    jfieldOf object = object.background

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "tag" GDChatBubble a where
    jfieldOf object = object.tag

instance (a ~ (String)) => JavaFieldOf.JFieldOf "message" GDChatBubble a where
    jfieldOf object = object.message

instance (a ~ (String)) => JavaFieldOf.JFieldOf "title" GDChatBubble a where
    jfieldOf object = object.title

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "lines" GDChatBubble a where
    jfieldOf object = object.lines

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "x" GDChatBubble a where
    jfieldOf object = object.x

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "y" GDChatBubble a where
    jfieldOf object = object.y

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDChatBubble a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDChatBubble a where
    jfieldOf object = object.height

instance (a ~ (GDRichText.GDRichText)) => JavaFieldOf.JFieldOf "style" GDChatBubble a where
    jfieldOf object = object.style

instance (a ~ (GDRichText.GDRichText)) => JavaFieldOf.JFieldOf "nameStyle" GDChatBubble a where
    jfieldOf object = object.nameStyle

instance (a ~ (JavaArray (GDGameLayer.GDGameLayer))) => JavaFieldOf.JFieldOf "nameLayers" GDChatBubble a where
    jfieldOf object = object.nameLayers

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDChatBubble a where
    jfieldOf object = object.pixels

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "heading" GDChatBubble a where
    jfieldOf object = object.heading

nONE :: GDChatBubble
{-# NOINLINE nONE #-}
nONE = unsafePerformIO ((new_2 "255;255;255" ""))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDChatBubble
newRecord_ = do
    header_ <- newJavaHeader
    background <- newIORef 0
    tag <- newIORef 0
    message <- newIORef ""
    title <- newIORef ""
    lines <- newIORef javaNull
    x <- newIORef 0
    y <- newIORef 0
    width <- newIORef 0
    height <- newIORef 0
    style <- newIORef javaNull
    nameStyle <- newIORef javaNull
    nameLayers <- newIORef javaNull
    pixels <- newIORef javaNull
    heading <- newIORef javaNull
    let this = GDChatBubble header_ background tag message title lines x y width height style nameStyle nameLayers pixels heading
    jregisterLevel header_ this
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "nameLayer" (\() -> nameLayer_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    jregisterMethod header_ "fallback" (\() -> fallback_impl this)
    pure this

initFields_ :: GDChatBubble -> IO ()
initFields_ this = do
    jset this.message ("")
    jset this.title ("")
    jset this.lines ((jnewArray (0) javaNull))
    jset this.style =<< (GDRichText.new_)
    jset this.nameStyle =<< (GDRichText.new_)
    jset this.nameLayers ((jnewArray (0) javaNull))
    jset this.pixels ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.heading ((jnewArray (0) 0 :: JavaArray (Int)))
    pure ()

new_2 :: String -> String -> IO GDChatBubble
new_2 background tag = do
    this <- newRecord_
    init_2 this background tag
    pure this

init_2 :: GDChatBubble -> String -> String -> IO ()
init_2 this background tag = do
        initFields_ this
        assignedValue <- (GDRichText.rgb background)
        jset (this).background (assignedValue)
        jset (this).tag ((if (Prelude.null tag) then (jget (this).background) else (jio (GDRichText.rgb tag))))
        pure ()


update :: (JavaObjectClass this_) => this_ -> Int -> Int -> String -> String -> IO (())
update object_ a1 a2 a3 a4 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: GDChatBubble))) () a1 a2 a3 a4

update_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> String -> String -> IO (())
update_super object_ a1 a2 a3 a4 = (update_impl (javaCast object_ :: GDChatBubble)) a1 a2 a3 a4

update_impl :: GDChatBubble -> Int -> Int -> String -> String -> IO (())
update_impl this !x !y !message !title = do
        jset (this).x (x)
        jset (this).y (y)
        jset (this).title (jforceString (title))
        when (Prelude.not ((jget (this).message) == message)) $ do
            jset (this).message (jforceString (message))
            assignedValue <- (pure (jstringSplitLimit message ("\n") ((Prelude.negate 1))))
            jset (this).lines (assignedValue)
        pure ()


nameLayer :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
nameLayer object_ a1 = jmethod object_ "nameLayer" (\() -> (nameLayer_impl (javaCast object_ :: GDChatBubble))) () a1

nameLayer_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
nameLayer_super object_ a1 = (nameLayer_impl (javaCast object_ :: GDChatBubble)) a1

nameLayer_impl :: GDChatBubble -> GDGameLayer.GDGameLayer -> IO (())
nameLayer_impl this layer = do
        when (((jlength (jget (this).nameLayers)) == 0) || ((jindex ((jget (this).nameLayers)) (0)) /= layer)) $ do
            jset (this).nameLayers ((jarrayFromList [layer]))
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> IO (())
paint object_ a1 a2 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDChatBubble))) () a1 a2

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> IO (())
paint_super object_ a1 a2 = (paint_impl (javaCast object_ :: GDChatBubble)) a1 a2

paint_impl :: GDChatBubble -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> IO (())
paint_impl this graphics layer = do
        jset ((jget (this).style)).size ((if ((jlength (jget (this).lines)) > 4) then 16 else 20))
        jset ((jget (this).style)).color (0)
        w <- jpure ((jmax (100) (jint ((jget ((jget (layer).gdObject)).width) + 48))))
        h <- jpure ((jmax (60) (jint ((jget ((jget (layer).gdObject)).height) + 36))))
        px <- jpure ((jint ((jget (this).x) - 32)))
        py <- jpure ((jint ((jint ((jget (this).y) - 24)) - h)))
        when ((w /= (jget (this).width)) || (h /= (jget (this).height))) $ do
            jset (this).width (w)
            jset (this).height (h)
            jset (this).pixels ((jnewArray ((jint (w * ((jint (h + 24)))))) 0 :: JavaArray (Int)))
            forM_ [0 .. (jint (h + 24)) - 1] $ \row -> javaIteration (pure ()) $ do
                radius <- jpure ((jmax (0) (jint (10 - (jmin (row) (jint ((jint (h - 1)) - row)))))))
                inset <- jpure ((if (row < h) then (jint (10 - (jd2i (Prelude.sqrt (Prelude.fromIntegral (jint (100 - (jint (radius * radius))))))))) else 0))
                start <- jpure ((if (row < h) then inset else 32))
                end <- jpure ((if (row < h) then (jint (w - inset)) else (jint ((jint ((jint (32 + h)) + 24)) - row))))
                forM_ [start .. end - 1] $ \col -> javaIteration (pure ()) $ do
                    jsetIndex ((jget (this).pixels)) ((jint ((jint (row * w)) + col))) (((0xff000000 - 0x100000000) Data.Bits..|. (jget (this).background)))
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) 0 w px py w (jint (h + 24)) True)
        when (Prelude.not (Prelude.null (jget (this).title))) $ do
            labelWidth <- jpure ((jint (15 + (jint ((Prelude.length (jget (this).title)) * 10)))))
            when ((jlength (jget (this).heading)) /= (jint (labelWidth * 24))) $ do
                jset (this).heading ((jnewArray ((jint (labelWidth * 24))) 0 :: JavaArray (Int)))
                forM_ [0 .. (jlength (jget (this).heading)) - 1] $ \i -> javaIteration (pure ()) $ do
                    jsetIndex ((jget (this).heading)) (i) (((0xff000000 - 0x100000000) Data.Bits..|. (jget (this).tag)))
            Control.Monad.void (Graphics.drawRGB graphics (jget (this).heading) 0 labelWidth (jint (px - 3)) (jint (py - 15)) labelWidth 24 True)
            when ((jlength (jget (this).nameLayers)) /= 0) $ do
                jset ((jget (this).nameStyle)).size (15)
                jset ((jget (this).nameStyle)).color (0xffffff)
                Control.Monad.void (GDRichText.paint ((jget (this).nameStyle)) graphics (jindex ((jget (this).nameLayers)) (0)) (jint (px + 4)) (jint (py - 12)))
        (GDRichText.paint ((jget (this).style)) graphics layer (jint (px + 24)) (jint (py + 18))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (GDChatBubble.fallback this graphics)
        pure ()


fallback :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
fallback object_ a1 = jmethod object_ "fallback" (\() -> (fallback_impl (javaCast object_ :: GDChatBubble))) () a1

fallback_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
fallback_super object_ a1 = (fallback_impl (javaCast object_ :: GDChatBubble)) a1

fallback_impl :: GDChatBubble -> Graphics.Graphics -> IO (())
fallback_impl this graphics = do
        font <- (Graphics.getFont graphics)
        row <- (Font.getHeight font)
        longest <- newIORef =<< (Font.stringWidth font (jget (this).title))
        jpure ((jget (this).lines)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \line -> javaIteration (pure ()) $ do
            hoisted_N69811 <- (Font.stringWidth font (jget line))
            jset longest ((jmax (jget longest) (hoisted_N69811)))
        left <- jpure ((jint ((jget (this).x) - 32)))
        top <- jpure ((jint ((jint ((jget (this).y) - 24)) - (jget (this).height))))
        previous <- (Graphics.getColor graphics)
        Control.Monad.void (Graphics.setColor_j1 graphics (jget (this).background))
        Control.Monad.void (Graphics.fillRoundRect graphics left top (jint ((jget longest) + 48)) (jint ((jint (row * (jlength (jget (this).lines)))) + 36)) 20 20)
        forM_ [0 .. 25 - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (Graphics.drawLine graphics (jget (this).x) (jint ((jget (this).y) - index)) (jint ((jget (this).x) + index)) (jint ((jget (this).y) - index)))
        Control.Monad.void (Graphics.setColor_j1 graphics 0)
        forM_ [0 .. (jlength (jget (this).lines)) - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (Graphics.drawString graphics (jindex ((jget (this).lines)) (index)) (jint (left + 24)) (jint ((jint (top + 18)) + (jint (index * row)))) (Graphics.lEFT Data.Bits..|. Graphics.tOP))
        when (Prelude.not (Prelude.null (jget (this).title))) $ do
            Control.Monad.void (Graphics.setColor_j1 graphics (jget (this).tag))
            hoisted_N70901 <- (Font.stringWidth font (jget (this).title))
            Control.Monad.void (Graphics.fillRoundRect graphics (jint (left - 3)) (jint (top - (jidiv row 2))) (jint (hoisted_N70901 + 16)) (jint (row + 6)) 10 10)
            Control.Monad.void (Graphics.setColor_j1 graphics 0xffffff)
            Control.Monad.void (Graphics.drawString graphics (jget (this).title) (jint (left + 4)) (jint ((jint (top - (jidiv row 2))) + 3)) (Graphics.lEFT Data.Bits..|. Graphics.tOP))
        Control.Monad.void (Graphics.setColor_j1 graphics previous)
        pure ()


