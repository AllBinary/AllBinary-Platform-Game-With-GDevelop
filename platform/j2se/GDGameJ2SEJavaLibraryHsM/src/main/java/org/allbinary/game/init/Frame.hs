{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
module Frame where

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
import qualified Span -- same package or java.lang
import qualified GDSwtRichText -- same package or java.lang
import qualified Line -- same package or java.lang
import qualified BasicStroke -- java.awt.BasicStroke
import qualified Color -- java.awt.Color
import qualified Font -- java.awt.Font
import qualified Graphics2D -- java.awt.Graphics2D
import qualified RenderingHints -- java.awt.RenderingHints
import qualified Shape -- java.awt.Shape
import qualified FontRenderContext -- java.awt.font.FontRenderContext
import qualified LineBreakMeasurer -- java.awt.font.LineBreakMeasurer
import qualified TextAttribute -- java.awt.font.TextAttribute
import qualified TextLayout -- java.awt.font.TextLayout
import qualified AffineTransform -- java.awt.geom.AffineTransform
import qualified BufferedImage -- java.awt.image.BufferedImage
import qualified DataBufferInt -- java.awt.image.DataBufferInt
import qualified AttributedString -- java.text.AttributedString
import qualified ArrayList -- java.util.ArrayList
import qualified Locale -- java.util.Locale
import qualified Objects -- java.util.Objects
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDRichText -- org.allbinary.game.layer.GDRichText

default (Int, Int64, Double)

data Frame = Frame
    { header_ :: JavaHeader
    , source :: IORef (String)
    , signature :: IORef (Int)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , pixels :: IORef (JavaArray (Int))
    }

instance JavaNull Frame where
    javaNull = javaNullRecord "Frame"

instance JavaEquals Frame where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Frame where
    (==) = jrecordEquals

instance JavaObjectClass Frame where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.Frame"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "source" Frame a where
    jfieldOf object = object.source

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "signature" Frame a where
    jfieldOf object = object.signature

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" Frame a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" Frame a where
    jfieldOf object = object.height

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" Frame a where
    jfieldOf object = object.pixels

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Frame
newRecord_ = do
    header_ <- newJavaHeader
    source <- newIORef ""
    signature <- newIORef 0
    width <- newIORef 0
    height <- newIORef 0
    pixels <- newIORef javaNull
    let this = Frame header_ source signature width height pixels
    jregisterLevel header_ this
    pure this

initFields_ :: Frame -> IO ()
initFields_ this = do
    pure ()

new_3 :: GDRichText.GDRichText -> String -> Int -> IO Frame
new_3 style source signature = do
    this <- newRecord_
    init_3 this style source signature
    pure this

init_3 :: Frame -> GDRichText.GDRichText -> String -> Int -> IO ()
init_3 this style source signature = do
        initFields_ this
        jset (this).source (jforceString (source))
        jset (this).signature (signature)
        spans <- (ArrayList.new_)
        plain <- (GDSwtRichText.parse source style spans)
        assignedValue <- (ArrayList.size spans)
        jset (style).drawnStyles (assignedValue)
        text <- (AttributedString.new_1 (if (Prelude.null plain) then " " else plain))
        jpure (spans) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Span.Span) >>= \span -> javaIteration (pure ()) $ do
            Control.Monad.void (Span.attribute ((jget span)) text)
        when (Prelude.null plain) $ do
            hoisted_N66680 <- (Font.new_3 (jget (style).family) (Font.pLAIN) (jget (style).size))
            Control.Monad.void (AttributedString.addAttribute text (TextAttribute.fONT) (hoisted_N66680))
        lines <- (ArrayList.new_)
        hoisted_N66839 <- (AttributedString.getIterator text)
        measure <- (LineBreakMeasurer.new_2 (hoisted_N66839) (GDSwtRichText.cONTEXT))
        top <- newIORef =<< jpure (2 :: Int)
        widest <- newIORef =<< jpure (1 :: Int)
        hoisted_N66968 <- jpure ((jget (style).wrap))
        widthLimit <- jpure ((if (hoisted_N66968 > 0) then (jmin (jget (style).wrap) (4096)) else 4096))
        fix $ \loop -> pure () >>= \() -> when (((jio (LineBreakMeasurer.getPosition measure)) < (Prelude.length plain)) && ((jget top) < 4096)) $ javaIteration (loop) $ do
            first <- (LineBreakMeasurer.getPosition measure)
            when ((plain Prelude.!! first) == '\n') $ do
                Control.Monad.void (LineBreakMeasurer.setPosition measure (jint (first + 1)))
                jset top ((jint ((jget top) + (jget (style).size))))
                throwIO JavaContinue
            next <- jpure ((jstringIndexOf plain '\n' first))
            layout <- (LineBreakMeasurer.nextLayout measure widthLimit (if (next < 0) then (Prelude.length plain) else next) False)
            hoisted_N67428 <- (TextLayout.getAscent layout)
            jset top ((jint ((jget top) + (jd2i (Prelude.fromIntegral (Prelude.ceiling (hoisted_N67428) :: Integer) :: Double)))))
            hoisted_N67473 <- (Line.new_3 layout first (jget top))
            Control.Monad.void (ArrayList.add lines (hoisted_N67473))
            hoisted_N67575 <- (TextLayout.getAdvance layout)
            jset widest ((jmax (jget widest) (jd2i (Prelude.fromIntegral (Prelude.ceiling (hoisted_N67575) :: Integer) :: Double))))
            hoisted_N67641 <- (TextLayout.getDescent layout)
            hoisted_N67657 <- (TextLayout.getLeading layout)
            jset top ((jint ((jget top) + (jd2i (Prelude.fromIntegral (Prelude.ceiling (hoisted_N67641 + hoisted_N67657) :: Integer) :: Double)))))
            when (next == (jio (LineBreakMeasurer.getPosition measure))) $ do
                Control.Monad.void (LineBreakMeasurer.setPosition measure (jint (next + 1)))
        assignedValue <- (ArrayList.size lines)
        jset (style).drawnLines (assignedValue)
        jset (this).width ((jmin (4104) (jint (((if ((jget (style).wrap) > 0) then widthLimit else (jget widest))) + 8))))
        jset (this).height ((jmin (4104) (jint ((jget top) + 6))))
        image <- (BufferedImage.new_3 (jget (this).width) (jget (this).height) (BufferedImage.tYPE_INT_ARGB))
        g <- (BufferedImage.createGraphics image)
        flip Control.Exception.finally (do
            Control.Monad.void (Graphics2D.dispose g)
            ) $ do
            Control.Monad.void (Graphics2D.setRenderingHint g (RenderingHints.kEY_ANTIALIASING) (RenderingHints.vALUE_ANTIALIAS_ON))
            Control.Monad.void (Graphics2D.setRenderingHint g (RenderingHints.kEY_TEXT_ANTIALIASING) (RenderingHints.vALUE_TEXT_ANTIALIAS_ON))
            jpure (lines) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Line.Line) >>= \line -> javaIteration (pure ()) $ do
                layout <- jpure ((jget ((jget line)).layout))
                hoisted_N68393 <- jpure ((jget (this).width))
                hoisted_N68409 <- (TextLayout.getAdvance layout)
                spare <- jpure ((Prelude.fromIntegral ((jint (hoisted_N68393 - 8)) - hoisted_N68409)))
                hoisted_N68483 <- jpure ((jget (style).align))
                x <- jpure ((2 + ((if ("center" == (hoisted_N68483)) then (spare / 2.0) else (if ("right" == (jget (style).align)) then spare else 0)))))
                position <- (AffineTransform.getTranslateInstance x (jget ((jget line)).baseline))
                jpure (spans) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Span.Span) >>= \span -> javaIteration (pure ()) $ do
                    when (((jget ((jget span)).shadow) < 0) && ((jget ((jget span)).outline) < 0)) $ do
                        throwIO JavaContinue
                    start <- jpure ((jmax (0) (jint ((jget ((jget span)).begin) - (jget ((jget line)).start)))))
                    hoisted_N68859 <- (TextLayout.getCharacterCount layout)
                    end <- jpure ((jmin (hoisted_N68859) (jint ((jget ((jget span)).end) - (jget ((jget line)).start)))))
                    when (start >= end) $ do
                        throwIO JavaContinue
                    glyphs <- (TextLayout.getOutline layout position)
                    hoisted_N69057 <- (TextLayout.getLogicalHighlightShape layout start end)
                    selection <- (AffineTransform.createTransformedShape position (hoisted_N69057))
                    Control.Monad.void (Graphics2D.setClip g selection)
                    readIORef ((jget span)).shadow >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                        distance <- jpure ((if (jget (style).markup) then 2 else (jget (style).distance)))
                        hoisted_N69265 <- jpure ((jget (style).markup))
                        angle <- jpure ((if hoisted_N69265 then ((Prelude.pi :: Double) / 4.0) else ((jget (style).direction) * pi / 180)))
                        shadow <- (AffineTransform.getTranslateInstance ((Prelude.fromIntegral distance) * (Prelude.cos angle)) ((Prelude.fromIntegral distance) * (Prelude.sin angle)))
                        hoisted_N69507 <- (Color.new_1 (jget ((jget span)).shadow))
                        Control.Monad.void (Graphics2D.setColor g (hoisted_N69507))
                        hoisted_N69561 <- (AffineTransform.createTransformedShape shadow glyphs)
                        Control.Monad.void (Graphics2D.fill g (hoisted_N69561))
                    readIORef ((jget span)).outline >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                        hoisted_N69647 <- (Color.new_1 (jget ((jget span)).outline))
                        Control.Monad.void (Graphics2D.setColor g (hoisted_N69647))
                        hoisted_N69701 <- (BasicStroke.new_1 ((jmax (1) (jget (style).outlineWidth)) * 2.0))
                        Control.Monad.void (Graphics2D.setStroke g (hoisted_N69701))
                        Control.Monad.void (Graphics2D.draw g glyphs)
                    Control.Monad.void (Graphics2D.setClip g javaNull)
                Control.Monad.void (TextLayout.draw layout g x (jget ((jget line)).baseline))
        hoisted_N69998 <- (BufferedImage.getDataBuffer ((jio (BufferedImage.getRaster image))))
        assignedValue <- (DataBufferInt.getData (((javaCast hoisted_N69998 :: DataBufferInt.DataBufferInt))))
        jset (this).pixels (assignedValue)
        pure ()


