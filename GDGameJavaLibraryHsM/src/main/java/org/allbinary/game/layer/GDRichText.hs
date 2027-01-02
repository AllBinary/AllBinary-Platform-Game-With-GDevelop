{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDRichText where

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
import qualified GDGameLayer -- same package or java.lang
import qualified GDRichTextRenderer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics

default (Int, Int64, Double)

data GDRichText = GDRichText
    { header_ :: JavaHeader
    , markup :: IORef (Bool)
    , family :: IORef (String)
    , align :: IORef (String)
    , size :: IORef (Int)
    , fontScale :: IORef (Double)
    , fontPixels :: IORef (Double)
    , naturalWrap :: IORef (Double)
    , wrap :: IORef (Int)
    , color :: IORef (Int)
    , outline :: IORef (Int)
    , outlineWidth :: IORef (Int)
    , shadow :: IORef (Bool)
    , shadowColor :: IORef (Int)
    , distance :: IORef (Int)
    , direction :: IORef (Double)
    , drawnLines :: IORef (Int)
    , drawnStyles :: IORef (Int)
    }

instance JavaNull GDRichText where
    javaNull = javaNullRecord "GDRichText"

instance JavaEquals GDRichText where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDRichText where
    (==) = jrecordEquals

instance JavaObjectClass GDRichText where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDRichText"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "markup" GDRichText a where
    jfieldOf object = object.markup

instance (a ~ (String)) => JavaFieldOf.JFieldOf "family" GDRichText a where
    jfieldOf object = object.family

instance (a ~ (String)) => JavaFieldOf.JFieldOf "align" GDRichText a where
    jfieldOf object = object.align

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "size" GDRichText a where
    jfieldOf object = object.size

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "fontScale" GDRichText a where
    jfieldOf object = object.fontScale

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "fontPixels" GDRichText a where
    jfieldOf object = object.fontPixels

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "naturalWrap" GDRichText a where
    jfieldOf object = object.naturalWrap

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "wrap" GDRichText a where
    jfieldOf object = object.wrap

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "color" GDRichText a where
    jfieldOf object = object.color

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outline" GDRichText a where
    jfieldOf object = object.outline

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outlineWidth" GDRichText a where
    jfieldOf object = object.outlineWidth

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "shadow" GDRichText a where
    jfieldOf object = object.shadow

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "shadowColor" GDRichText a where
    jfieldOf object = object.shadowColor

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "distance" GDRichText a where
    jfieldOf object = object.distance

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "direction" GDRichText a where
    jfieldOf object = object.direction

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "drawnLines" GDRichText a where
    jfieldOf object = object.drawnLines

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "drawnStyles" GDRichText a where
    jfieldOf object = object.drawnStyles

nONE :: GDRichText
{-# NOINLINE nONE #-}
nONE = unsafePerformIO ((new_))

renderer :: IORef (GDRichTextRenderer.GDRichTextRenderer)
{-# NOINLINE renderer #-}
renderer = unsafePerformIO ((GDRichTextRenderer.new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDRichText
newRecord_ = do
    header_ <- newJavaHeader
    markup <- newIORef False
    family <- newIORef ""
    align <- newIORef ""
    size <- newIORef 0
    fontScale <- newIORef 0.0
    fontPixels <- newIORef 0.0
    naturalWrap <- newIORef 0.0
    wrap <- newIORef 0
    color <- newIORef 0
    outline <- newIORef 0
    outlineWidth <- newIORef 0
    shadow <- newIORef False
    shadowColor <- newIORef 0
    distance <- newIORef 0
    direction <- newIORef 0.0
    drawnLines <- newIORef 0
    drawnStyles <- newIORef 0
    let this = GDRichText header_ markup family align size fontScale fontPixels naturalWrap wrap color outline outlineWidth shadow shadowColor distance direction drawnLines drawnStyles
    jregisterLevel header_ this
    jregisterMethod header_ "refreshDimensions" (\() -> refreshDimensions_impl this)
    jregisterMethod header_ "configure" (\() -> configure_impl this)
    jregisterMethod header_ "configureOutlined" (\() -> configureOutlined_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDRichText -> IO ()
initFields_ this = do
    jset this.family ("Arial")
    jset this.align ("left")
    jset this.size (24)
    jset this.fontScale ((1 :: Double))
    jset this.fontPixels ((24 :: Double))
    jset this.color (0xffffff)
    pure ()

new_ :: IO GDRichText
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDRichText -> IO ()
init_ this = do
    initFields_ this


install :: GDRichTextRenderer.GDRichTextRenderer -> IO (())
install renderer = do
        jset GDRichText.renderer (renderer)
        pure ()


refreshDimensions :: (JavaObjectClass this_) => this_ -> IO (())
refreshDimensions object_ = jmethod object_ "refreshDimensions" (\() -> (refreshDimensions_impl (javaCast object_ :: GDRichText))) ()

refreshDimensions_super :: (JavaObjectClass this_) => this_ -> IO (())
refreshDimensions_super object_ = (refreshDimensions_impl (javaCast object_ :: GDRichText))

refreshDimensions_impl :: GDRichText -> IO (())
refreshDimensions_impl this = do
        jset (this).size ((jmax (1) (jint (Prelude.fromIntegral (jroundd ((jget (this).fontPixels) * (jget (this).fontScale)))))))
        jset (this).wrap ((jmax (0) (jint (Prelude.fromIntegral (jroundd ((jget (this).naturalWrap) * (jget (this).fontScale)))))))
        pure ()


configure :: (JavaObjectClass this_) => this_ -> String -> String -> Int -> Int -> Int -> IO (())
configure object_ a1 a2 a3 a4 a5 = jmethod object_ "configure" (\() -> (configure_impl (javaCast object_ :: GDRichText))) () a1 a2 a3 a4 a5

configure_super :: (JavaObjectClass this_) => this_ -> String -> String -> Int -> Int -> Int -> IO (())
configure_super object_ a1 a2 a3 a4 a5 = (configure_impl (javaCast object_ :: GDRichText)) a1 a2 a3 a4 a5

configure_impl :: GDRichText -> String -> String -> Int -> Int -> Int -> IO (())
configure_impl this !font !alignment !fontSize !color !width = do
        jset (this).markup (True)
        jset (this).family (jforceString (font))
        jset (this).align (jforceString (alignment))
        jset (this).size (fontSize)
        jset (this).fontPixels ((Prelude.fromIntegral fontSize))
        jset (this).naturalWrap ((Prelude.fromIntegral width))
        jset (this).color (color)
        jset (this).wrap (width)
        pure ()


configureOutlined :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Int -> String -> Int -> IO (())
configureOutlined object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "configureOutlined" (\() -> (configureOutlined_impl (javaCast object_ :: GDRichText))) () a1 a2 a3 a4 a5 a6

configureOutlined_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Int -> String -> Int -> IO (())
configureOutlined_super object_ a1 a2 a3 a4 a5 a6 = (configureOutlined_impl (javaCast object_ :: GDRichText)) a1 a2 a3 a4 a5 a6

configureOutlined_impl :: GDRichText -> String -> Int -> Int -> Int -> String -> Int -> IO (())
configureOutlined_impl this !alignment !fontSize !color !width !strokeColor !strokeWidth = do
        Control.Monad.void (GDRichText.configure this (jget (this).family) alignment fontSize color width)
        jset (this).markup (False)
        assignedValue <- (GDRichText.rgb strokeColor)
        jset (this).outline (assignedValue)
        jset (this).outlineWidth (strokeWidth)
        pure ()


rgb :: String -> IO (Int)
rgb !value = do
    javaCatchReturn $ do
        when (Data.List.isPrefixOf "#" value) $ do
            javaReturn =<< (pure (Prelude.foldl (\accumulator_ digit_ -> accumulator_ * (16) + Data.Char.digitToInt digit_) 0 ((Prelude.drop 1 value)) :: Int))
        first <- jpure ((jstringIndexOf value ';' 0))
        last <- jpure ((jstringLastIndexOf value ';'))
        when ((first <= 0) || (first == last)) $ do
            javaThrow ((JavaException "IllegalArgumentException" value))
        hoisted_N67838 <- (jparseInt (Prelude.take ((first) - (0)) (Prelude.drop (0) value)))
        hoisted_N67911 <- (jparseInt (Prelude.take ((last) - ((jint (first + 1)))) (Prelude.drop ((jint (first + 1))) value)))
        hoisted_N67991 <- (jparseInt (Prelude.drop (jint (last + 1)) value))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((((jishl hoisted_N67838 16)) Data.Bits..|. ((jishl hoisted_N67911 8))) Data.Bits..|. hoisted_N67991)) :: Int32) :: Int))


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
paint object_ a1 a2 a3 a4 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDRichText))) () a1 a2 a3 a4

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
paint_super object_ a1 a2 a3 a4 = (paint_impl (javaCast object_ :: GDRichText)) a1 a2 a3 a4

paint_impl :: GDRichText -> Graphics.Graphics -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
paint_impl this graphics layer !x !y = do
        (GDRichTextRenderer.paint ((jget GDRichText.renderer)) this graphics layer x y)

-- Java nested class GDRichTextRenderer: move it to its own module GDRichTextRenderer

