{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
module Span where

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

data Span = Span
    { header_ :: JavaHeader
    , begin :: IORef (Int)
    , end :: IORef (Int)
    , style :: IORef (Int)
    , size :: IORef (Int)
    , color :: IORef (Int)
    , outline :: IORef (Int)
    , shadow :: IORef (Int)
    , spacing :: IORef (Float)
    , family :: IORef (String)
    }

instance JavaNull Span where
    javaNull = javaNullRecord "Span"

instance JavaEquals Span where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Span where
    (==) = jrecordEquals

instance JavaObjectClass Span where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.Span"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "begin" Span a where
    jfieldOf object = object.begin

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "end" Span a where
    jfieldOf object = object.end

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "style" Span a where
    jfieldOf object = object.style

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "size" Span a where
    jfieldOf object = object.size

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "color" Span a where
    jfieldOf object = object.color

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outline" Span a where
    jfieldOf object = object.outline

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "shadow" Span a where
    jfieldOf object = object.shadow

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "spacing" Span a where
    jfieldOf object = object.spacing

instance (a ~ (String)) => JavaFieldOf.JFieldOf "family" Span a where
    jfieldOf object = object.family

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Span
newRecord_ = do
    header_ <- newJavaHeader
    begin <- newIORef 0
    end <- newIORef 0
    style <- newIORef 0
    size <- newIORef 0
    color <- newIORef 0
    outline <- newIORef 0
    shadow <- newIORef 0
    spacing <- newIORef 0.0
    family <- newIORef ""
    let this = Span header_ begin end style size color outline shadow spacing family
    jregisterLevel header_ this
    jregisterMethod header_ "apply" (\() -> apply_impl this)
    jregisterMethod header_ "attribute" (\() -> attribute_impl this)
    pure this

initFields_ :: Span -> IO ()
initFields_ this = do
    pure ()

-- Java overloaded constructors with 1 parameters: call the overload for the types of the arguments
new_1 :: (JavaObjectClass o1) => o1 -> IO Span
new_1 a1
    | joverloadMatches a1 (javaNull :: GDRichText.GDRichText) = new_1_overload1 (javaCast a1 :: GDRichText.GDRichText)
    | joverloadMatches a1 (javaNull :: Span) = new_1_overload2 (javaCast a1 :: Span)
    | otherwise = new_1_overload2 (javaCast a1 :: Span)

init_1 :: (JavaObjectClass o1) => Span -> o1 -> IO ()
init_1 this a1
    | joverloadMatches a1 (javaNull :: GDRichText.GDRichText) = init_1_overload1 this (javaCast a1 :: GDRichText.GDRichText)
    | joverloadMatches a1 (javaNull :: Span) = init_1_overload2 this (javaCast a1 :: Span)
    | otherwise = init_1_overload2 this (javaCast a1 :: Span)


new_1_overload1 :: GDRichText.GDRichText -> IO Span
new_1_overload1 base_ = do
    this <- newRecord_
    init_1_overload1 this base_
    pure this

init_1_overload1 :: Span -> GDRichText.GDRichText -> IO ()
init_1_overload1 this base_ = do
        initFields_ this
        jset (this).size ((jget (base_).size))
        jset (this).color ((jget (base_).color))
        jset (this).outline ((if ((jget (base_).outlineWidth) > 0) then (jget (base_).outline) else (Prelude.negate 1)))
        jset (this).shadow ((if (jget (base_).shadow) then (jget (base_).shadowColor) else (Prelude.negate 1)))
        jset (this).family (jforceString ((jget (base_).family)))
        pure ()

new_1_overload2 :: Span -> IO Span
new_1_overload2 source = do
    this <- newRecord_
    init_1_overload2 this source
    pure this

init_1_overload2 :: Span -> Span -> IO ()
init_1_overload2 this source = do
        initFields_ this
        jset (this).style ((jget (source).style))
        jset (this).size ((jget (source).size))
        jset (this).family (jforceString ((jget (source).family)))
        jset (this).color ((jget (source).color))
        jset (this).spacing ((jget (source).spacing))
        jset (this).outline ((jget (source).outline))
        jset (this).shadow ((jget (source).shadow))
        pure ()


color :: String -> IO (Int)
color !value = do
    javaCatchReturn $ do
        case (Prelude.map Data.Char.toLower value) of
            switchValue | switchValue == "red" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0xff0000) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "blue" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0x0000ff) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "green" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0x008000) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "yellow" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0xffff00) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "white" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0xffffff) :: Int32) :: Int) :: Int)
            switchValue | switchValue == "black" -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
            _ -> do
                javaReturn =<< (GDRichText.rgb value)


apply :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
apply object_ a1 = jmethod object_ "apply" (\() -> (apply_impl (javaCast object_ :: Span))) () a1

apply_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
apply_super object_ a1 = (apply_impl (javaCast object_ :: Span)) a1

apply_impl :: Span -> String -> IO (Bool)
apply_impl this !tag = do
    javaCatchReturn $ do
        equal <- jpure ((jstringIndexOf tag '=' 0))
        token <- jpure ((if (equal < 0) then tag else (Prelude.take ((equal) - (0)) (Prelude.drop (0) tag))))
        value <- jpure ((Prelude.drop (jint (equal + 1)) tag))
        Control.Exception.handle (\(javaCaught_ :: JavaException) -> if jexceptionIs javaCaught_ "IllegalArgumentException" then (let invalid = javaCaught_ in do
            javaReturn (False :: Bool)
            ) else throwIO javaCaught_) $ do
            case token of
                switchValue | switchValue == "b" -> do
                    jset (this).style (((jget (this).style) Data.Bits..|. AwtFont.bOLD))
                    pure ()
                switchValue | switchValue == "i" -> do
                    jset (this).style (((jget (this).style) Data.Bits..|. AwtFont.iTALIC))
                    pure ()
                switchValue | switchValue == "color" -> do
                    assignedValue <- (Span.color value)
                    jset (this).color (assignedValue)
                    pure ()
                switchValue | switchValue == "outline" -> do
                    assignedValue <- (Span.color value)
                    jset (this).outline (assignedValue)
                    pure ()
                switchValue | switchValue == "shadow" -> do
                    assignedValue <- (Span.color value)
                    jset (this).shadow (assignedValue)
                    pure ()
                switchValue | switchValue == "font" -> do
                    jset (this).family (jforceString ((if (Prelude.map Data.Char.toLower "times" == Prelude.map Data.Char.toLower value) then "Serif" else value)))
                    pure ()
                switchValue | switchValue == "size" -> do
                    hoisted_N68049 <- (jparseInt value)
                    jset (this).size ((jmin (512) (jmax (1) (hoisted_N68049))))
                    pure ()
                switchValue | switchValue == "spacing" -> do
                    hoisted_N68133 <- (jparseFloat value)
                    jset (this).spacing ((hoisted_N68133 / ((Prelude.fromIntegral (jmax (1) (jget (this).size))))))
                    pure ()
                _ -> do
                    javaReturn (False :: Bool)
            javaReturn (True :: Bool)


attribute :: (JavaObjectClass this_) => this_ -> AttributedString.AttributedString -> IO (())
attribute object_ a1 = jmethod object_ "attribute" (\() -> (attribute_impl (javaCast object_ :: Span))) () a1

attribute_super :: (JavaObjectClass this_) => this_ -> AttributedString.AttributedString -> IO (())
attribute_super object_ a1 = (attribute_impl (javaCast object_ :: Span)) a1

attribute_impl :: Span -> AttributedString.AttributedString -> IO (())
attribute_impl this text = do
        font <- (AwtFont.new_3 (jget (this).family) (jget (this).style) (jget (this).size))
        hoisted_N68476 <- (AwtFont.getFamily font)
        Control.Monad.void (AttributedString.addAttribute text (TextAttribute.fAMILY) (hoisted_N68476) (jget (this).begin) (jget (this).end))
        Control.Monad.void (AttributedString.addAttribute text (TextAttribute.sIZE) (Prelude.realToFrac (Prelude.fromIntegral (jget (this).size)) :: Float) (jget (this).begin) (jget (this).end))
        hoisted_N68672 <- (Color.new_1 (jget (this).color))
        Control.Monad.void (AttributedString.addAttribute text (TextAttribute.fOREGROUND) (hoisted_N68672) (jget (this).begin) (jget (this).end))
        (AwtFont.isBold font) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (AttributedString.addAttribute text (TextAttribute.wEIGHT) (TextAttribute.wEIGHT_BOLD) (jget (this).begin) (jget (this).end))
        (AwtFont.isItalic font) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (AttributedString.addAttribute text (TextAttribute.pOSTURE) (TextAttribute.pOSTURE_OBLIQUE) (jget (this).begin) (jget (this).end))
        readIORef (this).spacing >>= \javaGuardValue_ -> when (javaGuardValue_ /= ((0 :: Float))) $ do
            Control.Monad.void (AttributedString.addAttribute text (TextAttribute.tRACKING) (Prelude.realToFrac (jget (this).spacing) :: Float) (jget (this).begin) (jget (this).end))
        pure ()


