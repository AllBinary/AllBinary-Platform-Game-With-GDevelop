{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDBitmapText where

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
import qualified GDWorldImage -- same package or java.lang
import qualified StringBuilder -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDBitmapText = GDBitmapText
    { header_ :: JavaHeader
    , glyphs :: IORef (HashMap.HashMap)
    , lineHeight :: IORef (Int)
    , wrap :: IORef (Int)
    , atlasWidth :: IORef (Int)
    , scale :: IORef (Double)
    , atlas :: IORef (JavaArray (Int))
    , pixels :: IORef (JavaArray (Int))
    , mask :: IORef (JavaArray (Int))
    , widthField :: IORef (Int)
    , heightField :: IORef (Int)
    , tintField :: IORef (Int)
    , textField :: IORef (String)
    , recolor :: IORef (Bool)
    , outlined :: IORef (String)
    , buttonThickness :: IORef (Int)
    , buttonColor :: IORef (Int)
    , buttonPixels :: IORef (JavaArray (Int))
    }

instance JavaNull GDBitmapText where
    javaNull = javaNullRecord "GDBitmapText"

instance JavaEquals GDBitmapText where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDBitmapText where
    (==) = jrecordEquals

instance JavaObjectClass GDBitmapText where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDBitmapText"

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "glyphs" GDBitmapText a where
    jfieldOf object = object.glyphs

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lineHeight" GDBitmapText a where
    jfieldOf object = object.lineHeight

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "wrap" GDBitmapText a where
    jfieldOf object = object.wrap

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "atlasWidth" GDBitmapText a where
    jfieldOf object = object.atlasWidth

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "scale" GDBitmapText a where
    jfieldOf object = object.scale

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "atlas" GDBitmapText a where
    jfieldOf object = object.atlas

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDBitmapText a where
    jfieldOf object = object.pixels

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "mask" GDBitmapText a where
    jfieldOf object = object.mask

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "widthField" GDBitmapText a where
    jfieldOf object = object.widthField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "heightField" GDBitmapText a where
    jfieldOf object = object.heightField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "tintField" GDBitmapText a where
    jfieldOf object = object.tintField

instance (a ~ (String)) => JavaFieldOf.JFieldOf "textField" GDBitmapText a where
    jfieldOf object = object.textField

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "recolor" GDBitmapText a where
    jfieldOf object = object.recolor

instance (a ~ (String)) => JavaFieldOf.JFieldOf "outlined" GDBitmapText a where
    jfieldOf object = object.outlined

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "buttonThickness" GDBitmapText a where
    jfieldOf object = object.buttonThickness

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "buttonColor" GDBitmapText a where
    jfieldOf object = object.buttonColor

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "buttonPixels" GDBitmapText a where
    jfieldOf object = object.buttonPixels

eMPTY :: GDBitmapText
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDBitmapText
newRecord_ = do
    header_ <- newJavaHeader
    glyphs <- newIORef javaNull
    lineHeight <- newIORef 0
    wrap <- newIORef 0
    atlasWidth <- newIORef 0
    scale <- newIORef 0.0
    atlas <- newIORef javaNull
    pixels <- newIORef javaNull
    mask <- newIORef javaNull
    widthField <- newIORef 0
    heightField <- newIORef 0
    tintField <- newIORef 0
    textField <- newIORef ""
    recolor <- newIORef False
    outlined <- newIORef ""
    buttonThickness <- newIORef 0
    buttonColor <- newIORef 0
    buttonPixels <- newIORef javaNull
    let this = GDBitmapText header_ glyphs lineHeight wrap atlasWidth scale atlas pixels mask widthField heightField tintField textField recolor outlined buttonThickness buttonColor buttonPixels
    jregisterLevel header_ this
    jregisterMethod header_ "buttonOutline" (\() -> buttonOutline_impl this)
    jregisterMethod header_ "text" (\() -> text_impl this)
    jregisterMethod header_ "tint" (\() -> tint_impl this)
    jregisterMethod header_ "width" (\() -> width_impl this)
    jregisterMethod header_ "height" (\() -> height_impl this)
    jregisterMethod header_ "setTint" (\() -> setTint_impl this)
    jregisterMethod header_ "wordWidth" (\() -> wordWidth_impl this)
    jregisterMethod header_ "colorGlyphs" (\() -> colorGlyphs_impl this)
    jregisterMethod header_ "setText" (\() -> setText_impl this)
    jregisterMethod header_ "drawGlyph" (\() -> drawGlyph_impl this)
    jregisterMethod header_ "outline" (\() -> outline_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDBitmapText -> IO ()
initFields_ this = do
    jset this.glyphs =<< (HashMap.new_)
    jset this.atlas ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.pixels ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.mask ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.textField ("")
    jset this.recolor (True)
    jset this.outlined ("")
    jset this.buttonPixels ((jnewArray (0) 0 :: JavaArray (Int)))
    pure ()


buttonOutline :: (JavaObjectClass this_) => this_ -> Int -> String -> IO (())
buttonOutline object_ a1 a2 = jmethod object_ "buttonOutline" (\() -> (buttonOutline_impl (javaCast object_ :: GDBitmapText))) () a1 a2

buttonOutline_super :: (JavaObjectClass this_) => this_ -> Int -> String -> IO (())
buttonOutline_super object_ a1 a2 = (buttonOutline_impl (javaCast object_ :: GDBitmapText)) a1 a2

buttonOutline_impl :: GDBitmapText -> Int -> String -> IO (())
buttonOutline_impl this !thickness !color = do
    javaCatchReturn $ do
        when (this == GDBitmapText.eMPTY) $ do
            javaReturn (())
        edge <- jpure ((if ((thickness > 0) && (Prelude.not (Prelude.null color))) then (jio (GDRichText.rgb color)) else 0))
        when (((jget (this).buttonThickness) == thickness) && ((jget (this).buttonColor) == edge)) $ do
            javaReturn (())
        jset (this).buttonThickness (thickness)
        jset (this).buttonColor (edge)
        jset (this).recolor (True)
    pure ()

new_ :: IO GDBitmapText
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDBitmapText -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()

new_6 :: String -> String -> Double -> Int -> Int -> String -> IO GDBitmapText
new_6 asset metrics scale wrap tint initial = do
    this <- newRecord_
    init_6 this asset metrics scale wrap tint initial
    pure this

init_6 :: GDBitmapText -> String -> String -> Double -> Int -> Int -> String -> IO ()
init_6 this asset metrics scale wrap tint initial = do
        initFields_ this
        image <- (GDWorldImage.load asset)
        assignedValue <- (Image.getWidth image)
        jset (this).atlasWidth (assignedValue)
        hoisted_N66935 <- jpure ((jget (this).atlasWidth))
        hoisted_N66950 <- (Image.getHeight image)
        jset (this).atlas ((jnewArray ((jint (hoisted_N66935 * hoisted_N66950))) 0 :: JavaArray (Int)))
        hoisted_N66997 <- jpure ((jget (this).atlas))
        hoisted_N67018 <- jpure ((jget (this).atlasWidth))
        hoisted_N67043 <- jpure ((jget (this).atlasWidth))
        hoisted_N67058 <- (Image.getHeight image)
        Control.Monad.void (Image.getRGB image hoisted_N66997 0 hoisted_N67018 0 0 hoisted_N67043 (hoisted_N67058))
        jset (this).scale (scale)
        jset (this).wrap (wrap)
        jset (this).tintField (tint)
        fields <- (pure (jstringSplit metrics ","))
        assignedValue <- (jparseInt (jindex fields (0)))
        jset (this).lineHeight (assignedValue)
        i <- newIORef =<< jpure (1 :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jint ((jget i) + 7)) < (jlength fields)) $ javaIteration (do { jset i ((jint ((jget i) + 8))); loop }) $ do
            glyph <- jpure ((jnewArray (7) 0 :: JavaArray (Int)))
            forM_ [0 .. 7 - 1] $ \k -> javaIteration (pure ()) $ do
                assignedValue <- (jparseInt (jindex fields ((jint ((jint ((jget i) + k)) + 1)))))
                jsetIndex glyph (k) (assignedValue)
            hoisted_N67604 <- (jparseInt (jindex fields ((jget i))))
            Control.Monad.void (HashMap.put ((jget (this).glyphs)) ((hoisted_N67604)) glyph)
        value <- (StringBuilder.new_)
        when (Prelude.not (Prelude.null initial)) $ do
            (pure (jstringSplit initial ",")) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \code -> javaIteration (pure ()) $ do
                hoisted_N67878 <- (jparseInt (jget code))
                Control.Monad.void (StringBuilder.append value (Prelude.toEnum (Prelude.fromIntegral hoisted_N67878) :: Char))
        hoisted_N67998 <- (StringBuilder.toString value)
        Control.Monad.void (GDBitmapText.setText this (hoisted_N67998))
        pure ()


text :: (JavaObjectClass this_) => this_ -> IO (String)
text object_ = jmethod object_ "text" (\() -> (text_impl (javaCast object_ :: GDBitmapText))) ()

text_super :: (JavaObjectClass this_) => this_ -> IO (String)
text_super object_ = (text_impl (javaCast object_ :: GDBitmapText))

text_impl :: GDBitmapText -> IO (String)
text_impl this = do
        jpure ((jget (this).textField))


tint :: (JavaObjectClass this_) => this_ -> IO (Int)
tint object_ = jmethod object_ "tint" (\() -> (tint_impl (javaCast object_ :: GDBitmapText))) ()

tint_super :: (JavaObjectClass this_) => this_ -> IO (Int)
tint_super object_ = (tint_impl (javaCast object_ :: GDBitmapText))

tint_impl :: GDBitmapText -> IO (Int)
tint_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).tintField)) :: Int32) :: Int))


width :: (JavaObjectClass this_) => this_ -> IO (Int)
width object_ = jmethod object_ "width" (\() -> (width_impl (javaCast object_ :: GDBitmapText))) ()

width_super :: (JavaObjectClass this_) => this_ -> IO (Int)
width_super object_ = (width_impl (javaCast object_ :: GDBitmapText))

width_impl :: GDBitmapText -> IO (Int)
width_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).widthField)) :: Int32) :: Int))


height :: (JavaObjectClass this_) => this_ -> IO (Int)
height object_ = jmethod object_ "height" (\() -> (height_impl (javaCast object_ :: GDBitmapText))) ()

height_super :: (JavaObjectClass this_) => this_ -> IO (Int)
height_super object_ = (height_impl (javaCast object_ :: GDBitmapText))

height_impl :: GDBitmapText -> IO (Int)
height_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).heightField)) :: Int32) :: Int))


setTint :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setTint object_ a1 = jmethod object_ "setTint" (\() -> (setTint_impl (javaCast object_ :: GDBitmapText))) () a1

setTint_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setTint_super object_ a1 = (setTint_impl (javaCast object_ :: GDBitmapText)) a1

setTint_impl :: GDBitmapText -> Int -> IO (())
setTint_impl this !color = do
        when ((this /= GDBitmapText.eMPTY) && ((jget (this).tintField) /= color)) $ do
            jset (this).tintField (color)
            jset (this).recolor (True)
        pure ()


wordWidth :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
wordWidth object_ a1 = jmethod object_ "wordWidth" (\() -> (wordWidth_impl (javaCast object_ :: GDBitmapText))) () a1

wordWidth_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
wordWidth_super object_ a1 = (wordWidth_impl (javaCast object_ :: GDBitmapText)) a1

wordWidth_impl :: GDBitmapText -> Int -> IO (Int)
wordWidth_impl this !start = do
        length <- newIORef =<< jpure (0 :: Int)
        i <- newIORef =<< jpure (start :: Int)
        fix $ \loop -> pure () >>= \() -> when (((jget i) < (Prelude.length (jget (this).textField))) && (Prelude.not (Data.Char.isSpace ((jget (this).textField) Prelude.!! (jget i))))) $ javaIteration (do { jset i (jint ((jget i) + 1)); loop }) $ do
            hoisted_N68618 <- (HashMap.get ((jget (this).glyphs)) ((Prelude.fromIntegral (Prelude.fromEnum ((jget (this).textField) Prelude.!! (jget i))))))
            glyph <- jpure ((javaCast hoisted_N68618 :: JavaArray (Int)))
            when (glyph /= javaNull) $ do
                jset length ((jint ((jget length) + (jindex glyph (6)))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget length)) :: Int32) :: Int))


colorGlyphs :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (())
colorGlyphs object_ a1 a2 = jmethod object_ "colorGlyphs" (\() -> (colorGlyphs_impl (javaCast object_ :: GDBitmapText))) () a1 a2

colorGlyphs_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (())
colorGlyphs_super object_ a1 a2 = (colorGlyphs_impl (javaCast object_ :: GDBitmapText)) a1 a2

colorGlyphs_impl :: GDBitmapText -> String -> Int -> IO (())
colorGlyphs_impl this !symbols !rgb = do
        jset (this).outlined (jforceString ((if (((rgb Data.Bits..&. 0xffffff)) == 0xffffff) then symbols else "")))
        forM_ [0 .. (Prelude.length symbols) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N69135 <- (HashMap.get ((jget (this).glyphs)) ((Prelude.fromIntegral (Prelude.fromEnum (symbols Prelude.!! i)))))
            glyph <- jpure ((javaCast hoisted_N69135 :: JavaArray (Int)))
            when (glyph == javaNull) $ do
                throwIO JavaContinue
            forM_ [0 .. (jindex glyph (3)) - 1] $ \y -> javaIteration (pure ()) $ do
                start <- jpure ((jint ((jint (((jint ((jindex glyph (1)) + y))) * (jget (this).atlasWidth))) + (jindex glyph (0)))))
                forM_ [0 .. (jindex glyph (2)) - 1] $ \x -> javaIteration (pure ()) $ do
                    jsetIndex ((jget (this).atlas)) ((jint (start + x))) (((((jindex ((jget (this).atlas)) ((jint (start + x)))) Data.Bits..&. (0xff000000 - 0x100000000))) Data.Bits..|. ((rgb Data.Bits..&. 0xffffff))))
        pure ()


setText :: (JavaObjectClass this_) => this_ -> String -> IO (())
setText object_ a1 = jmethod object_ "setText" (\() -> (setText_impl (javaCast object_ :: GDBitmapText))) () a1

setText_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setText_super object_ a1 = (setText_impl (javaCast object_ :: GDBitmapText)) a1

setText_impl :: GDBitmapText -> String -> IO (())
setText_impl this !value = do
    javaCatchReturn $ do
        when ((this == GDBitmapText.eMPTY) || ((jget (this).textField) == value)) $ do
            javaReturn (())
        jset (this).textField (jforceString (value))
        maxWidth <- newIORef =<< jpure (0 :: Int)
        forM_ [0 .. 2 - 1] $ \pass -> javaIteration (pure ()) $ do
            x <- newIORef =<< jpure (0 :: Int)
            y <- newIORef =<< jpure (0 :: Int)
            forM_ [0 .. (Prelude.length value) - 1] $ \i -> javaIteration (pure ()) $ do
                letter <- jpure ((value Prelude.!! i))
                when (((Prelude.fromIntegral (Prelude.fromEnum letter))) == (Prelude.fromIntegral (Prelude.fromEnum ('\n' :: Char)))) $ do
                    jset x (0)
                    jset y ((jint ((jget y) + (jget (this).lineHeight))))
                    throwIO JavaContinue
                hoisted_N70278 <- (HashMap.get ((jget (this).glyphs)) ((Prelude.fromIntegral (Prelude.fromEnum letter))))
                glyph <- jpure ((javaCast hoisted_N70278 :: JavaArray (Int)))
                when (glyph == javaNull) $ do
                    throwIO JavaContinue
                when ((((((jget (this).wrap) > 0) && ((jget x) > 0)) && (i > 0)) && (Data.Char.isSpace (value Prelude.!! (jint (i - 1))))) && ((((Prelude.fromIntegral ((jint ((jget x) + (jio (GDBitmapText.wordWidth this i))))))) * (jget (this).scale)) > ((Prelude.fromIntegral (jget (this).wrap))))) $ do
                    jset x (0)
                    jset y ((jint ((jget y) + (jget (this).lineHeight))))
                when (pass == 1) $ do
                    when ((jstringIndexOf (jget (this).outlined) (Data.Char.chr ((Prelude.fromIntegral (Prelude.fromEnum letter)))) 0) >= 0) $ do
                        Control.Monad.void (GDBitmapText.outline this glyph (jint ((jget x) + (jindex glyph (4)))) (jint ((jget y) + (jindex glyph (5)))))
                    Control.Monad.void (GDBitmapText.drawGlyph this glyph (jint ((jget x) + (jindex glyph (4)))) (jint ((jget y) + (jindex glyph (5)))))
                jset maxWidth ((jmax (jget maxWidth) (jint ((jint ((jget x) + (jindex glyph (4)))) + (jindex glyph (2))))))
                jset x ((jint ((jget x) + (jindex glyph (6)))))
            when (pass == 0) $ do
                jset (this).widthField ((jmax (1) (jd2i (Prelude.fromIntegral (Prelude.ceiling (((Prelude.fromIntegral (jget maxWidth))) * (jget (this).scale)) :: Integer) :: Double))))
                jset (this).heightField ((jmax (1) (jd2i (Prelude.fromIntegral (Prelude.ceiling (((Prelude.fromIntegral ((jint ((jget y) + (jget (this).lineHeight)))))) * (jget (this).scale)) :: Integer) :: Double))))
                jset (this).mask ((jnewArray ((jint ((jget (this).widthField) * (jget (this).heightField)))) 0 :: JavaArray (Int)))
                jset (this).pixels ((jnewArray ((jlength (jget (this).mask))) 0 :: JavaArray (Int)))
        jset (this).recolor (True)
    pure ()


drawGlyph :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> Int -> Int -> IO (())
drawGlyph object_ a1 a2 a3 = jmethod object_ "drawGlyph" (\() -> (drawGlyph_impl (javaCast object_ :: GDBitmapText))) () a1 a2 a3

drawGlyph_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> Int -> Int -> IO (())
drawGlyph_super object_ a1 a2 a3 = (drawGlyph_impl (javaCast object_ :: GDBitmapText)) a1 a2 a3

drawGlyph_impl :: GDBitmapText -> JavaArray (Int) -> Int -> Int -> IO (())
drawGlyph_impl this glyph !dx !dy = do
        left <- jpure ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral dx)) * (jget (this).scale))))))
        top <- jpure ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral dy)) * (jget (this).scale))))))
        y <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> when ((((Prelude.fromIntegral (jget y))) < (((Prelude.fromIntegral (jindex glyph (3)))) * (jget (this).scale))) && ((jint (top + (jget y))) < (jget (this).heightField))) $ javaIteration (do { jset y (jint ((jget y) + 1)); loop }) $ do
            when ((jint (top + (jget y))) < 0) $ do
                throwIO JavaContinue
            x <- newIORef =<< jpure (0 :: Int)
            fix $ \loop -> pure () >>= \() -> when ((((Prelude.fromIntegral (jget x))) < (((Prelude.fromIntegral (jindex glyph (2)))) * (jget (this).scale))) && ((jint (left + (jget x))) < (jget (this).widthField))) $ javaIteration (do { jset x (jint ((jget x) + 1)); loop }) $ do
                when ((jint (left + (jget x))) < 0) $ do
                    throwIO JavaContinue
                pixel <- jpure ((jindex ((jget (this).atlas)) ((jint ((jint ((jint (((jint ((jindex glyph (1)) + (jd2i ((((Prelude.fromIntegral (jget y))) / (jget (this).scale))))))) * (jget (this).atlasWidth))) + (jindex glyph (0)))) + (jd2i ((((Prelude.fromIntegral (jget x))) / (jget (this).scale)))))))))
                when (((jiushr pixel 24)) /= 0) $ do
                    jsetIndex ((jget (this).mask)) ((jint ((jint ((jint (((jint (top + (jget y)))) * (jget (this).widthField))) + left)) + (jget x)))) (pixel)
        pure ()


outline :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> Int -> Int -> IO (())
outline object_ a1 a2 a3 = jmethod object_ "outline" (\() -> (outline_impl (javaCast object_ :: GDBitmapText))) () a1 a2 a3

outline_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> Int -> Int -> IO (())
outline_super object_ a1 a2 a3 = (outline_impl (javaCast object_ :: GDBitmapText)) a1 a2 a3

outline_impl :: GDBitmapText -> JavaArray (Int) -> Int -> Int -> IO (())
outline_impl this glyph !dx !dy = do
        left <- jpure ((jd2i ((((Prelude.fromIntegral dx)) * (jget (this).scale)))))
        top <- jpure ((jd2i ((((Prelude.fromIntegral dy)) * (jget (this).scale)))))
        y <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> when (((Prelude.fromIntegral (jget y))) < (((Prelude.fromIntegral (jindex glyph (3)))) * (jget (this).scale))) $ javaIteration (do { jset y (jint ((jget y) + 1)); loop }) $ do
            x <- newIORef =<< jpure (0 :: Int)
            fix $ \loop -> pure () >>= \() -> when (((Prelude.fromIntegral (jget x))) < (((Prelude.fromIntegral (jindex glyph (2)))) * (jget (this).scale))) $ javaIteration (do { jset x (jint ((jget x) + 1)); loop }) $ do
                pixel <- jpure ((jindex ((jget (this).atlas)) ((jint ((jint ((jint (((jint ((jindex glyph (1)) + (jd2i ((((Prelude.fromIntegral (jget y))) / (jget (this).scale))))))) * (jget (this).atlasWidth))) + (jindex glyph (0)))) + (jd2i ((((Prelude.fromIntegral (jget x))) / (jget (this).scale)))))))))
                when (((jiushr pixel 24)) < 128) $ do
                    throwIO JavaContinue
                forM_ [(jmax (0) (jint ((jint (top + (jget y))) - 1))) .. (jmin (jint ((jget (this).heightField) - 1)) (jint ((jint (top + (jget y))) + 1)))] $ \row -> javaIteration (pure ()) $ do
                    forM_ [(jmax (0) (jint ((jint (left + (jget x))) - 1))) .. (jmin (jint ((jget (this).widthField) - 1)) (jint ((jint (left + (jget x))) + 1)))] $ \col -> javaIteration (pure ()) $ do
                        index <- jpure ((jint ((jint (row * (jget (this).widthField))) + col)))
                        when ((jindex ((jget (this).mask)) (index)) == 0) $ do
                            jsetIndex ((jget (this).mask)) (index) ((0xff202020 - 0x100000000))
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDBitmapText))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDBitmapText)) a1 a2 a3

paint_impl :: GDBitmapText -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this graphics !x !y = do
    javaCatchReturn $ do
        when ((jlength (jget (this).pixels)) == 0) $ do
            javaReturn (())
        readIORef (this).recolor >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            when (((jget (this).buttonThickness) > 0) && ((jlength (jget (this).buttonPixels)) /= (jlength (jget (this).mask)))) $ do
                jset (this).buttonPixels ((jnewArray ((jlength (jget (this).mask))) 0 :: JavaArray (Int)))
            forM_ [0 .. (jlength (jget (this).mask)) - 1] $ \i -> javaIteration (pure ()) $ do
                pixel <- jpure ((jindex ((jget (this).mask)) (i)))
                readIORef (this).buttonThickness >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
                    jsetIndex ((jget (this).buttonPixels)) (i) ((((pixel Data.Bits..&. (0xff000000 - 0x100000000))) Data.Bits..|. (((jget (this).buttonColor) Data.Bits..&. 0xffffff))))
                red <- jpure ((jidiv (jint (((((jiushr pixel 16)) Data.Bits..&. 255)) * ((((jiushr (jget (this).tintField) 16)) Data.Bits..&. 255)))) 255))
                green <- jpure ((jidiv (jint (((((jiushr pixel 8)) Data.Bits..&. 255)) * ((((jiushr (jget (this).tintField) 8)) Data.Bits..&. 255)))) 255))
                blue <- jpure ((jidiv (jint (((pixel Data.Bits..&. 255)) * (((jget (this).tintField) Data.Bits..&. 255)))) 255))
                jsetIndex ((jget (this).pixels)) (i) ((((((pixel Data.Bits..&. (0xff000000 - 0x100000000))) Data.Bits..|. ((jishl red 16))) Data.Bits..|. ((jishl green 8))) Data.Bits..|. blue))
            jset (this).recolor (False)
        readIORef (this).buttonThickness >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            forM_ [0 .. 16 - 1] $ \step -> javaIteration (pure ()) $ do
                hoisted_N75523 <- jpure ((jget (this).buttonThickness))
                dx <- jpure ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral hoisted_N75523)) * (Prelude.cos ((((Prelude.fromIntegral step)) * (Prelude.pi :: Double)) / ((8 :: Double)))))))))
                hoisted_N75687 <- jpure ((jget (this).buttonThickness))
                dy <- jpure ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral hoisted_N75687)) * (Prelude.sin ((((Prelude.fromIntegral step)) * (Prelude.pi :: Double)) / ((8 :: Double)))))))))
                Control.Monad.void (Graphics.drawRGB graphics (jget (this).buttonPixels) 0 (jget (this).widthField) (jint (x + dx)) (jint (y + dy)) (jget (this).widthField) (jget (this).heightField) True)
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) 0 (jget (this).widthField) x y (jget (this).widthField) (jget (this).heightField) True)
    pure ()


