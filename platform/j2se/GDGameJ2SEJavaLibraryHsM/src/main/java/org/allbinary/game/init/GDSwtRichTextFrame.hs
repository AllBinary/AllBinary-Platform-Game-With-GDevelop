{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
module GDSwtRichTextFrame where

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
import qualified GDSwtRichTextLine -- same package or java.lang
import qualified WritableRaster -- same package or java.lang
import qualified BasicStroke -- java.awt.BasicStroke
import qualified Color -- java.awt.Color
import qualified AwtFont -- java.awt.AwtFont
import qualified Graphics2D -- java.awt.Graphics2D
import qualified RenderingHints -- java.awt.RenderingHints
import qualified AwtShape -- java.awt.AwtShape
import qualified FontRenderContext -- java.awt.font.FontRenderContext
import qualified LineBreakMeasurer -- java.awt.font.LineBreakMeasurer
import qualified TextAttribute -- java.awt.font.TextAttribute
import qualified AwtTextLayout -- java.awt.font.AwtTextLayout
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

data GDSwtRichTextFrame = GDSwtRichTextFrame
    { header_ :: JavaHeader
    , source :: IORef (String)
    , signature :: IORef (Int)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , pixels :: IORef (JavaArray (Int))
    }

instance JavaNull GDSwtRichTextFrame where
    javaNull = javaNullRecord "GDSwtRichTextFrame"

instance JavaEquals GDSwtRichTextFrame where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSwtRichTextFrame where
    (==) = jrecordEquals

instance JavaObjectClass GDSwtRichTextFrame where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.GDSwtRichTextFrame"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "source" GDSwtRichTextFrame a where
    jfieldOf object = object.source

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "signature" GDSwtRichTextFrame a where
    jfieldOf object = object.signature

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDSwtRichTextFrame a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDSwtRichTextFrame a where
    jfieldOf object = object.height

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDSwtRichTextFrame a where
    jfieldOf object = object.pixels

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDSwtRichTextFrame
newRecord_ = do
    header_ <- newJavaHeader
    source <- newIORef ""
    signature <- newIORef 0
    width <- newIORef 0
    height <- newIORef 0
    pixels <- newIORef javaNull
    let this = GDSwtRichTextFrame header_ source signature width height pixels
    jregisterLevel header_ this
    pure this

initFields_ :: GDSwtRichTextFrame -> IO ()
initFields_ this = do
    pure ()

new_3 :: GDRichText.GDRichText -> String -> Int -> IO GDSwtRichTextFrame
new_3 style source signature = do
    this <- newRecord_
    init_3 this style source signature
    pure this

init_3 :: GDSwtRichTextFrame -> GDRichText.GDRichText -> String -> Int -> IO ()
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
            hoisted_N66739 <- (AwtFont.new_3 (jget (style).family) (AwtFont.pLAIN) (jget (style).size))
            Control.Monad.void (AttributedString.addAttribute text (TextAttribute.fONT) (hoisted_N66739))
        lines <- (ArrayList.new_)
        hoisted_N66914 <- (AttributedString.getIterator text)
        measure <- (LineBreakMeasurer.new_2 (hoisted_N66914) (GDSwtRichText.cONTEXT))
        top <- newIORef =<< jpure (2 :: Int)
        widest <- newIORef =<< jpure (1 :: Int)
        hoisted_N67053 <- jpure ((jget (style).wrap))
        widthLimit <- jpure ((if (hoisted_N67053 > 0) then (jmin (jget (style).wrap) (4096)) else 4096))
        fix $ \loop -> pure () >>= \() -> when (((jio (LineBreakMeasurer.getPosition measure)) < (Prelude.length plain)) && ((jget top) < 4096)) $ javaIteration (loop) $ do
            first <- (LineBreakMeasurer.getPosition measure)
            when (((Prelude.fromIntegral (Prelude.fromEnum (plain Prelude.!! first)))) == (Prelude.fromIntegral (Prelude.fromEnum ('\n' :: Char)))) $ do
                Control.Monad.void (LineBreakMeasurer.setPosition measure (jint (first + 1)))
                jset top ((jint ((jget top) + (jget (style).size))))
                throwIO JavaContinue
            next <- jpure ((jstringIndexOf plain '\n' first))
            layout <- (LineBreakMeasurer.nextLayout measure (Prelude.fromIntegral widthLimit) (if (next < 0) then (Prelude.length plain) else next) False)
            hoisted_N67582 <- (AwtTextLayout.getAscent layout)
            jset top ((jint ((jget top) + (jd2i (Prelude.fromIntegral (Prelude.ceiling (jf2d hoisted_N67582) :: Integer) :: Double)))))
            hoisted_N67637 <- (GDSwtRichTextLine.new_3 layout first (jget top))
            Control.Monad.void (ArrayList.add lines (hoisted_N67637))
            hoisted_N67752 <- (AwtTextLayout.getAdvance layout)
            jset widest ((jmax (jget widest) (jd2i (Prelude.fromIntegral (Prelude.ceiling (jf2d hoisted_N67752) :: Integer) :: Double))))
            hoisted_N67831 <- (AwtTextLayout.getDescent layout)
            hoisted_N67850 <- (AwtTextLayout.getLeading layout)
            jset top ((jint ((jget top) + (jd2i (Prelude.fromIntegral (Prelude.ceiling (jf2d (hoisted_N67831 + hoisted_N67850)) :: Integer) :: Double)))))
            when (next == (jio (LineBreakMeasurer.getPosition measure))) $ do
                Control.Monad.void (LineBreakMeasurer.setPosition measure (jint (next + 1)))
        assignedValue <- (ArrayList.size lines)
        jset (style).drawnLines (assignedValue)
        jset (this).width ((jmin (4104) (jint (((if ((jget (style).wrap) > 0) then widthLimit else (jget widest))) + 8))))
        jset (this).height ((jmin (4104) (jint ((jget top) + 6))))
        image <- (BufferedImage.new_3 (jget (this).width) (jget (this).height) (BufferedImage.tYPE_INT_ARGB))
        g <- (BufferedImage.createGraphics image)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (Graphics2D.dispose g)
            ) $ do
            Control.Monad.void (Graphics2D.setRenderingHint g (RenderingHints.kEY_ANTIALIASING) (RenderingHints.vALUE_ANTIALIAS_ON))
            Control.Monad.void (Graphics2D.setRenderingHint g (RenderingHints.kEY_TEXT_ANTIALIASING) (RenderingHints.vALUE_TEXT_ANTIALIAS_ON))
            jpure (lines) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDSwtRichTextLine.GDSwtRichTextLine) >>= \line -> javaIteration (pure ()) $ do
                layout <- jpure ((jget ((jget line)).layout))
                hoisted_N68683 <- jpure ((jget (this).width))
                hoisted_N68706 <- (AwtTextLayout.getAdvance layout)
                spare <- jpure ((((Prelude.fromIntegral (jint (hoisted_N68683 - 8)))) - hoisted_N68706))
                hoisted_N68797 <- jpure ((jget (style).align))
                x <- jpure ((((2 :: Float)) + ((if ("center" == (hoisted_N68797)) then (spare / ((2 :: Float))) else (if ("right" == (jget (style).align)) then spare else (0 :: Float))))))
                position <- (AffineTransform.getTranslateInstance (jf2d x) (Prelude.fromIntegral (jget ((jget line)).baseline)))
                jpure (spans) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Span.Span) >>= \span -> javaIteration (pure ()) $ do
                    when (((jget ((jget span)).shadow) < 0) && ((jget ((jget span)).outline) < 0)) $ do
                        throwIO JavaContinue
                    start <- jpure ((jmax (0) (jint ((jget ((jget span)).begin) - (jget ((jget line)).start)))))
                    hoisted_N69241 <- (AwtTextLayout.getCharacterCount layout)
                    end <- jpure ((jmin (hoisted_N69241) (jint ((jget ((jget span)).end) - (jget ((jget line)).start)))))
                    when (start >= end) $ do
                        throwIO JavaContinue
                    glyphs <- (AwtTextLayout.getOutline layout position)
                    hoisted_N69462 <- (AwtTextLayout.getLogicalHighlightShape layout start end)
                    selection <- (AffineTransform.createTransformedShape position (hoisted_N69462))
                    Control.Monad.void (Graphics2D.setClip g selection)
                    readIORef ((jget span)).shadow >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                        distance <- jpure ((if (jget (style).markup) then 2 else (jget (style).distance)))
                        hoisted_N69696 <- jpure ((jget (style).markup))
                        angle <- jpure ((if hoisted_N69696 then ((Prelude.pi :: Double) / ((4 :: Double))) else ((jget (style).direction) * pi / 180)))
                        shadow <- (AffineTransform.getTranslateInstance (((Prelude.fromIntegral distance)) * (Prelude.cos angle)) (((Prelude.fromIntegral distance)) * (Prelude.sin angle)))
                        hoisted_N69983 <- (Color.new_1 (jget ((jget span)).shadow))
                        Control.Monad.void (Graphics2D.setColor g (hoisted_N69983))
                        hoisted_N70044 <- (AffineTransform.createTransformedShape shadow glyphs)
                        Control.Monad.void (Graphics2D.fill g (hoisted_N70044))
                    readIORef ((jget span)).outline >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                        hoisted_N70143 <- (Color.new_1 (jget ((jget span)).outline))
                        Control.Monad.void (Graphics2D.setColor g (hoisted_N70143))
                        hoisted_N70204 <- (BasicStroke.new_1 (((Prelude.fromIntegral (jmax (1) (jget (style).outlineWidth)))) * 2.0))
                        Control.Monad.void (Graphics2D.setStroke g (hoisted_N70204))
                        Control.Monad.void (Graphics2D.draw g glyphs)
                    Control.Monad.void (Graphics2D.setClip g javaNull)
                Control.Monad.void (AwtTextLayout.draw layout g x (Prelude.fromIntegral (jget ((jget line)).baseline)))
        hoisted_N70553 <- (WritableRaster.getDataBuffer ((jio (BufferedImage.getRaster image))))
        assignedValue <- (DataBufferInt.getData (((javaCast hoisted_N70553 :: DataBufferInt.DataBufferInt))))
        jset (this).pixels (assignedValue)
        pure ()


