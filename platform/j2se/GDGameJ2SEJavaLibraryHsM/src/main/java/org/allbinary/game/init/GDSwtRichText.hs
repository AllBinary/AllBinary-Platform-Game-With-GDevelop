{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
module GDSwtRichText (module GDSwtRichText, module GDRichTextRenderer) where

import GDRichTextRenderer hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, parse, parse_super, parse_impl, paint, paint_super, paint_impl, cONTEXT, cache)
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
import qualified GDSwtRichTextFrame -- same package or java.lang
import qualified Span -- same package or java.lang
import qualified StringBuilder -- same package or java.lang
import qualified GDSwtRichTextLine -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified WritableRaster -- same package or java.lang
import qualified Layer -- same package or java.lang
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
import qualified GDRichTextRenderer

default (Int, Int64, Double)

data GDSwtRichText = GDSwtRichText
    { header_ :: JavaHeader
    , base :: GDRichTextRenderer.GDRichTextRenderer
    , cache :: IORef (WeakHashMap.WeakHashMap)
    }

instance JavaNull GDSwtRichText where
    javaNull = javaNullRecord "GDSwtRichText"

instance JavaEquals GDSwtRichText where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSwtRichText where
    (==) = jrecordEquals

instance JavaObjectClass GDSwtRichText where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.GDSwtRichText"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDRichTextRenderer.GDRichTextRenderer) a => JavaFieldOf.JFieldOf n GDSwtRichText a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "cache" GDSwtRichText a where
    jfieldOf object = object.cache

cONTEXT :: FontRenderContext.FontRenderContext
{-# NOINLINE cONTEXT #-}
cONTEXT = unsafePerformIO ((FontRenderContext.new_3 (jio (AffineTransform.new_)) True True))

newRecord_ :: IO GDSwtRichText
newRecord_ = do
    base <- GDRichTextRenderer.newRecord_
    let header_ = base.header_
    cache <- newIORef javaNull
    let this = GDSwtRichText header_ base cache
    jregisterLevel header_ this
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDSwtRichText -> IO ()
initFields_ this = do
    jset this.cache =<< (WeakHashMap.new_)
    pure ()

new_ :: IO GDSwtRichText
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDSwtRichText -> IO ()
init_ this = do
    GDRichTextRenderer.init_ this.base
    initFields_ this


parse :: String -> GDRichText.GDRichText -> ArrayList.ArrayList -> IO (String)
parse !source base_ spans = do
        stack <- (ArrayList.new_)
        plain <- (StringBuilder.new_)
        current <- newIORef =<< (Span.new_1 base_)
        i <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jget i) < (Prelude.length source)) $ javaIteration (do { jset i (jint ((jget i) + 1)); loop }) $ do
            ch <- jpure ((source Prelude.!! (jget i)))
            readIORef (base_).markup >>= \javaGuardValue_ -> when (javaGuardValue_ && (((Prelude.fromIntegral (Prelude.fromEnum ch))) == (Prelude.fromIntegral (Prelude.fromEnum ('[' :: Char))))) $ do
                end <- jpure ((jstringIndexOf source ']' (jint ((jget i) + 1))))
                when (end > (jget i)) $ do
                    tag <- jpure ((Prelude.take ((end) - ((jint ((jget i) + 1)))) (Prelude.drop ((jint ((jget i) + 1))) source)))
                    close <- jpure (((Data.List.isPrefixOf "/" tag) && (Prelude.not (jio (ArrayList.isEmpty stack)))))
                    next <- jpure ((if close then (jio (Span.new_1 (javaCast (jio (ArrayList.get stack (jint ((jio (ArrayList.size stack)) - 1)))) :: Span.Span))) else (jio (Span.new_1 (jget current)))))
                    when (close || (jio (Span.apply next tag))) $ do
                        assignedValue <- (StringBuilder.length plain)
                        jset ((jget current)).end (assignedValue)
                        readIORef ((jget current)).end >>= \javaGuardValue_ -> when (javaGuardValue_ > (jget ((jget current)).begin)) $ do
                            Control.Monad.void (ArrayList.add spans (jget current))
                        if close then do
                            hoisted_N70663 <- (ArrayList.size stack)
                            Control.Monad.void (ArrayList.remove stack (jint (hoisted_N70663 - 1)))
                        else do
                            Control.Monad.void (ArrayList.add stack (jget current))
                        jset current (next)
                        assignedValue <- (StringBuilder.length plain)
                        jset ((jget current)).begin (assignedValue)
                        jset i (end)
                        throwIO JavaContinue
            when (((Prelude.fromIntegral (Prelude.fromEnum ch))) /= (Prelude.fromIntegral (Prelude.fromEnum ('\r' :: Char)))) $ do
                Control.Monad.void (StringBuilder.append plain ch)
        assignedValue <- (StringBuilder.length plain)
        jset ((jget current)).end (assignedValue)
        readIORef ((jget current)).end >>= \javaGuardValue_ -> when (javaGuardValue_ > (jget ((jget current)).begin)) $ do
            Control.Monad.void (ArrayList.add spans (jget current))
        (StringBuilder.toString plain)


paint :: (JavaObjectClass this_) => this_ -> GDRichText.GDRichText -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
paint object_ a1 a2 a3 a4 a5 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDSwtRichText))) () a1 a2 a3 a4 a5

paint_super :: (JavaObjectClass this_) => this_ -> GDRichText.GDRichText -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
paint_super object_ a1 a2 a3 a4 a5 = (paint_impl (javaCast object_ :: GDSwtRichText)) a1 a2 a3 a4 a5

paint_impl :: GDSwtRichText -> GDRichText.GDRichText -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
paint_impl this style graphics layer !x !y = do
        content <- (GDGameLayer.text layer)
        hoisted_N75982 <- jpure ((jget (style).family))
        hoisted_N76003 <- jpure ((jget (style).align))
        hoisted_N76035 <- jpure ((jget (style).size))
        hoisted_N76066 <- jpure ((jget (style).color))
        hoisted_N76097 <- jpure ((jget (style).wrap))
        hoisted_N76128 <- jpure ((jget (style).shadow))
        hoisted_N76159 <- jpure ((jget (style).shadowColor))
        hoisted_N76190 <- jpure ((jget (style).outline))
        hoisted_N76221 <- jpure ((jget (style).outlineWidth))
        hoisted_N76252 <- jpure ((jget (style).distance))
        signature <- (Objects.hash (hoisted_N75982) (hoisted_N76003) ((hoisted_N76035)) ((hoisted_N76066)) ((hoisted_N76097)) ((hoisted_N76128)) ((hoisted_N76159)) ((hoisted_N76190)) ((hoisted_N76221)) ((hoisted_N76252)) (Prelude.realToFrac (jget (style).direction) :: Double))
        hoisted_N76330 <- (WeakHashMap.get ((jget (this).cache)) style)
        frame <- newIORef =<< jpure ((javaCast hoisted_N76330 :: GDSwtRichTextFrame.GDSwtRichTextFrame))
        when ((((jget frame) == javaNull) || ((jget ((jget frame)).signature) /= signature)) || (Prelude.not ((jget ((jget frame)).source) == content))) $ do
            assignedValue <- (GDSwtRichTextFrame.new_3 style content signature)
            jset frame (assignedValue)
            Control.Monad.void (WeakHashMap.put ((jget (this).cache)) style (jget frame))
            Control.Monad.void (GDGameLayer.setTextGeometry layer (jget ((jget frame)).width) (jget ((jget frame)).height))
        alpha <- jpure ((jmin (255) (jmax (0) (jd2i (jget ((jget (layer).gdObject)).opacity)))))
        when (alpha > 0) $ do
            pixels <- newIORef =<< jpure (javaNull)
            if (alpha == 255) then do
                jset pixels ((jget ((jget frame)).pixels))
            else do
                jset pixels ((jnewArray ((jlength (jget ((jget frame)).pixels))) 0 :: JavaArray (Int)))
                forM_ [0 .. (jlength (jget pixels)) - 1] $ \i -> javaIteration (pure ()) $ do
                    rgba <- jpure ((jindex ((jget ((jget frame)).pixels)) (i)))
                    jsetIndex ((jget pixels)) (i) ((((jishl ((jidiv ((jint (((jiushr rgba 24)) * alpha))) 255)) 24)) Data.Bits..|. ((rgba Data.Bits..&. 0xffffff))))
            Control.Monad.void (Graphics.drawRGB graphics (jget pixels) 0 (jget ((jget frame)).width) x y (jget ((jget frame)).width) (jget ((jget frame)).height) True)
        jpure (True)

-- Java nested class Span: move it to its own module Span
-- Java nested class GDSwtRichTextLine: move it to its own module GDSwtRichTextLine
-- Java nested class GDSwtRichTextFrame: move it to its own module GDSwtRichTextFrame

