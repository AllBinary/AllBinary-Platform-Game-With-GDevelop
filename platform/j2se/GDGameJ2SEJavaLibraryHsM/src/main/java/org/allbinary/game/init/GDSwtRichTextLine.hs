{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
module GDSwtRichTextLine where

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

data GDSwtRichTextLine = GDSwtRichTextLine
    { header_ :: JavaHeader
    , layout :: IORef (AwtTextLayout.AwtTextLayout)
    , start :: IORef (Int)
    , baseline :: IORef (Int)
    }

instance JavaNull GDSwtRichTextLine where
    javaNull = javaNullRecord "GDSwtRichTextLine"

instance JavaEquals GDSwtRichTextLine where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSwtRichTextLine where
    (==) = jrecordEquals

instance JavaObjectClass GDSwtRichTextLine where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.GDSwtRichTextLine"

instance (a ~ (AwtTextLayout.AwtTextLayout)) => JavaFieldOf.JFieldOf "layout" GDSwtRichTextLine a where
    jfieldOf object = object.layout

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "start" GDSwtRichTextLine a where
    jfieldOf object = object.start

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "baseline" GDSwtRichTextLine a where
    jfieldOf object = object.baseline

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDSwtRichTextLine
newRecord_ = do
    header_ <- newJavaHeader
    layout <- newIORef javaNull
    start <- newIORef 0
    baseline <- newIORef 0
    let this = GDSwtRichTextLine header_ layout start baseline
    jregisterLevel header_ this
    pure this

initFields_ :: GDSwtRichTextLine -> IO ()
initFields_ this = do
    pure ()

new_3 :: AwtTextLayout.AwtTextLayout -> Int -> Int -> IO GDSwtRichTextLine
new_3 layout start baseline = do
    this <- newRecord_
    init_3 this layout start baseline
    pure this

init_3 :: GDSwtRichTextLine -> AwtTextLayout.AwtTextLayout -> Int -> Int -> IO ()
init_3 this layout start baseline = do
        initFields_ this
        jset (this).layout (layout)
        jset (this).start (start)
        jset (this).baseline (baseline)
        pure ()


