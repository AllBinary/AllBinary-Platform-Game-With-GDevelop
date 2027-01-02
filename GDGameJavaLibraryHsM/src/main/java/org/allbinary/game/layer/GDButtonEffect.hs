{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDButtonEffect where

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
import qualified GDRichText -- same package or java.lang
import qualified GDWorldImage -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDButtonEffect = GDButtonEffect
    { header_ :: JavaHeader
    , mode :: IORef (String)
    , state :: IORef (String)
    , targetField :: IORef (String)
    , easing :: IORef (String)
    , start :: IORef (Int64)
    , duration :: IORef (Int64)
    , from :: IORef (Double)
    , to :: IORef (Double)
    , valueField :: IORef (Double)
    , colorField :: IORef (Int)
    , fromColor :: IORef (Int)
    , toColor :: IORef (Int)
    , source :: IORef (JavaArray (Int))
    , output :: IORef (JavaArray (Int))
    , width :: IORef (Int)
    , height :: IORef (Int)
    , drawWidth :: IORef (Int)
    , drawHeight :: IORef (Int)
    , thickness :: IORef (Int)
    , edge :: IORef (Int)
    , outlined :: IORef (Bool)
    , outline :: IORef (JavaArray (Int))
    }

instance JavaNull GDButtonEffect where
    javaNull = javaNullRecord "GDButtonEffect"

instance JavaEquals GDButtonEffect where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDButtonEffect where
    (==) = jrecordEquals

instance JavaObjectClass GDButtonEffect where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDButtonEffect"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mode" GDButtonEffect a where
    jfieldOf object = object.mode

instance (a ~ (String)) => JavaFieldOf.JFieldOf "state" GDButtonEffect a where
    jfieldOf object = object.state

instance (a ~ (String)) => JavaFieldOf.JFieldOf "targetField" GDButtonEffect a where
    jfieldOf object = object.targetField

instance (a ~ (String)) => JavaFieldOf.JFieldOf "easing" GDButtonEffect a where
    jfieldOf object = object.easing

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "start" GDButtonEffect a where
    jfieldOf object = object.start

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "duration" GDButtonEffect a where
    jfieldOf object = object.duration

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "from" GDButtonEffect a where
    jfieldOf object = object.from

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "to" GDButtonEffect a where
    jfieldOf object = object.to

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "valueField" GDButtonEffect a where
    jfieldOf object = object.valueField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "colorField" GDButtonEffect a where
    jfieldOf object = object.colorField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "fromColor" GDButtonEffect a where
    jfieldOf object = object.fromColor

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "toColor" GDButtonEffect a where
    jfieldOf object = object.toColor

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "source" GDButtonEffect a where
    jfieldOf object = object.source

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "output" GDButtonEffect a where
    jfieldOf object = object.output

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDButtonEffect a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDButtonEffect a where
    jfieldOf object = object.height

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "drawWidth" GDButtonEffect a where
    jfieldOf object = object.drawWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "drawHeight" GDButtonEffect a where
    jfieldOf object = object.drawHeight

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "thickness" GDButtonEffect a where
    jfieldOf object = object.thickness

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "edge" GDButtonEffect a where
    jfieldOf object = object.edge

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "outlined" GDButtonEffect a where
    jfieldOf object = object.outlined

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "outline" GDButtonEffect a where
    jfieldOf object = object.outline

eMPTY :: GDButtonEffect
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDButtonEffect
newRecord_ = do
    header_ <- newJavaHeader
    mode <- newIORef ""
    state <- newIORef ""
    targetField <- newIORef ""
    easing <- newIORef ""
    start <- newIORef 0
    duration <- newIORef 0
    from <- newIORef 0.0
    to <- newIORef 0.0
    valueField <- newIORef 0.0
    colorField <- newIORef 0
    fromColor <- newIORef 0
    toColor <- newIORef 0
    source <- newIORef javaNull
    output <- newIORef javaNull
    width <- newIORef 0
    height <- newIORef 0
    drawWidth <- newIORef 0
    drawHeight <- newIORef 0
    thickness <- newIORef 0
    edge <- newIORef 0
    outlined <- newIORef False
    outline <- newIORef javaNull
    let this = GDButtonEffect header_ mode state targetField easing start duration from to valueField colorField fromColor toColor source output width height drawWidth drawHeight thickness edge outlined outline
    jregisterLevel header_ this
    jregisterMethod header_ "target" (\() -> target_impl this)
    jregisterMethod header_ "value" (\() -> value_impl this)
    jregisterMethod header_ "color" (\() -> color_impl this)
    jregisterMethod header_ "ease" (\() -> ease_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "rasterize" (\() -> rasterize_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDButtonEffect -> IO ()
initFields_ this = do
    jset this.mode ("")
    jset this.state ("")
    jset this.targetField ("")
    jset this.easing ("")
    jset this.colorField (0xffffff)
    jset this.source ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.output ((jnewArray (0) 0 :: JavaArray (Int)))
    jset this.outline ((jnewArray (0) 0 :: JavaArray (Int)))
    pure ()

new_ :: IO GDButtonEffect
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDButtonEffect -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()

new_4 :: String -> String -> Int -> String -> IO GDButtonEffect
new_4 mode asset thickness outline = do
    this <- newRecord_
    init_4 this mode asset thickness outline
    pure this

init_4 :: GDButtonEffect -> String -> String -> Int -> String -> IO ()
init_4 this mode asset thickness outline = do
    initFields_ this
    javaCatchReturn $ do
        jset (this).mode (jforceString (mode))
        jset (this).thickness (thickness)
        when (Prelude.not (Prelude.null outline)) $ do
            assignedValue <- (GDRichText.rgb outline)
            jset (this).edge (assignedValue)
        when ((Data.List.isSuffixOf "ButtonAnimationName" mode) || (Data.List.isSuffixOf "ButtonAngleTween" mode)) $ do
            javaReturn (())
        image <- (GDWorldImage.load asset)
        assignedValue <- (Image.getWidth image)
        jset (this).width (assignedValue)
        assignedValue <- (Image.getHeight image)
        jset (this).height (assignedValue)
        jset (this).source ((jnewArray ((jint ((jget (this).width) * (jget (this).height)))) 0 :: JavaArray (Int)))
        Control.Monad.void (Image.getRGB image (jget (this).source) 0 (jget (this).width) 0 0 (jget (this).width) (jget (this).height))
    pure ()


target :: (JavaObjectClass this_) => this_ -> IO (String)
target object_ = jmethod object_ "target" (\() -> (target_impl (javaCast object_ :: GDButtonEffect))) ()

target_super :: (JavaObjectClass this_) => this_ -> IO (String)
target_super object_ = (target_impl (javaCast object_ :: GDButtonEffect))

target_impl :: GDButtonEffect -> IO (String)
target_impl this = do
        jpure ((jget (this).targetField))


value :: (JavaObjectClass this_) => this_ -> IO (Double)
value object_ = jmethod object_ "value" (\() -> (value_impl (javaCast object_ :: GDButtonEffect))) ()

value_super :: (JavaObjectClass this_) => this_ -> IO (Double)
value_super object_ = (value_impl (javaCast object_ :: GDButtonEffect))

value_impl :: GDButtonEffect -> IO (Double)
value_impl this = do
        jpure ((jget (this).valueField))


color :: (JavaObjectClass this_) => this_ -> IO (Int)
color object_ = jmethod object_ "color" (\() -> (color_impl (javaCast object_ :: GDButtonEffect))) ()

color_super :: (JavaObjectClass this_) => this_ -> IO (Int)
color_super object_ = (color_impl (javaCast object_ :: GDButtonEffect))

color_impl :: GDButtonEffect -> IO (Int)
color_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).colorField)) :: Int32) :: Int))


ease :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
ease object_ a1 = jmethod object_ "ease" (\() -> (ease_impl (javaCast object_ :: GDButtonEffect))) () a1

ease_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
ease_super object_ a1 = (ease_impl (javaCast object_ :: GDButtonEffect)) a1

ease_impl :: GDButtonEffect -> Double -> IO (Double)
ease_impl this !t = do
    javaCatchReturn $ do
        when ("easeOutQuad" == (jget (this).easing)) $ do
            javaReturn ((t * ((((2 :: Double)) - t))) :: Double)
        when ("easeInOutQuad" == (jget (this).easing)) $ do
            javaReturn ((if (t < 0.5) then ((((2 :: Double)) * t) * t) else (((1 :: Double)) - ((((2 :: Double)) * ((((1 :: Double)) - t))) * ((((1 :: Double)) - t))))) :: Double)
        when ("easeOutBounce" == (jget (this).easing)) $ do
            when (t < (((1 :: Double)) / 2.75)) $ do
                javaReturn (((7.5625 * t) * t) :: Double)
            shift <- jpure ((if (t < (((2 :: Double)) / 2.75)) then 1.5 else (if (t < (2.5 / 2.75)) then 2.25 else 2.625)))
            bump <- jpure ((t - (shift / 2.75)))
            javaReturn ((((7.5625 * bump) * bump) + ((if (shift == 1.5) then 0.75 else (if (shift == 2.25) then 0.9375 else 0.984375)))) :: Double)
        jpure (t)


-- throws Exception
update :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> Int64 -> String -> Int64 -> IO (())
update object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: GDButtonEffect))) () a1 a2 a3 a4 a5 a6

update_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> Int64 -> String -> Int64 -> IO (())
update_super object_ a1 a2 a3 a4 a5 a6 = (update_impl (javaCast object_ :: GDButtonEffect)) a1 a2 a3 a4 a5 a6

update_impl :: GDButtonEffect -> GDGameLayer.GDGameLayer -> String -> String -> Int64 -> String -> Int64 -> IO (())
update_impl this layer !next !requested !now !easing !millis = do
    javaCatchReturn $ do
        changed <- jpure ((Prelude.not (next == (jget (this).state))))
        if changed then do
            jset (this).duration ((if (Prelude.null (jget (this).state)) then (0 :: Int64) else millis))
            jset (this).state (jforceString (next))
            jset (this).start (now)
            jset (this).easing (jforceString (easing))
            jset (this).targetField (jforceString (requested))
            when (Data.List.isSuffixOf "ButtonAnimationName" (jget (this).mode)) $ do
                when ((Prelude.not (Prelude.null requested)) && (jio (GDObject.setAnimation ((jget (layer).gdObject)) (jio (GDObject.getAnimation ((jget (layer).gdObject)) requested))))) $ do
                    Control.Monad.void (GDGameLayer.resetAnimation layer)
                javaReturn (())
            if (Data.List.isSuffixOf "ButtonColorTintTween" (jget (this).mode)) then do
                jset (this).fromColor ((jget (this).colorField))
                assignedValue <- (GDRichText.rgb requested)
                jset (this).toColor (assignedValue)
            else when (Prelude.not (Data.List.isSuffixOf "ButtonObjectEffects" (jget (this).mode))) $ do
                jset (this).from ((jget (this).valueField))
                assignedValue <- (jparseDouble requested)
                jset (this).to (assignedValue)
        else readIORef (this).duration >>= \javaGuardValue_ -> when (javaGuardValue_ == ((0 :: Int64))) $ do
            javaReturn (())
        elapsed <- jpure ((jmax (0 :: Int64) (now - (jget (this).start))))
        when (elapsed >= (jget (this).duration)) $ do
            jset (this).duration ((0 :: Int64))
        hoisted_N69117 <- jpure ((jget (this).duration))
        progress <- jpure ((if (hoisted_N69117 == ((0 :: Int64))) then (1 :: Double) else (jio (GDButtonEffect.ease this ((Prelude.fromIntegral elapsed) / ((Prelude.fromIntegral (jget (this).duration))))))))
        jset (this).valueField (((jget (this).from) + ((((jget (this).to) - (jget (this).from))) * progress)))
        when (Data.List.isSuffixOf "ButtonAngleTween" (jget (this).mode)) $ do
            Control.Monad.void (GDObject.setAngle_j2 ((jget (layer).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral (jroundd (jget (this).valueField)) :: Int16)) layer)
            javaReturn (())
        when (Data.List.isSuffixOf "ButtonScaleTween" (jget (this).mode)) $ do
            jset ((jget (layer).gdObject)).scaleX ((jd2f (jget (this).valueField)))
            jset ((jget (layer).gdObject)).scaleY ((jd2f (jget (this).valueField)))
        when (Data.List.isSuffixOf "ButtonColorTintTween" (jget (this).mode)) $ do
            jset (this).colorField (0)
            forM_ [0, 0 + (8) .. 16] $ \shift -> javaIteration (pure ()) $ do
                a <- jpure ((((jiushr (jget (this).fromColor) shift)) Data.Bits..&. 255))
                b <- jpure ((((jiushr (jget (this).toColor) shift)) Data.Bits..&. 255))
                jset (this).colorField (((jget (this).colorField) Data.Bits..|. (jishl (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral a)) + (((Prelude.fromIntegral ((jint (b - a))))) * progress))))) shift)))
        Control.Monad.void (GDButtonEffect.rasterize this layer)
    pure ()


rasterize :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
rasterize object_ a1 = jmethod object_ "rasterize" (\() -> (rasterize_impl (javaCast object_ :: GDButtonEffect))) () a1

rasterize_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
rasterize_super object_ a1 = (rasterize_impl (javaCast object_ :: GDButtonEffect)) a1

rasterize_impl :: GDButtonEffect -> GDGameLayer.GDGameLayer -> IO (())
rasterize_impl this layer = do
    javaCatchReturn $ do
        when ((jlength (jget (this).source)) == 0) $ do
            javaReturn (())
        scale <- jpure ((Data.List.isSuffixOf "ButtonScaleTween" (jget (this).mode)))
        jset (this).drawWidth ((jmax (1) (if scale then (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral (jget (this).width))) * (jget (this).valueField))))) else (jget ((jget (layer).gdObject)).width))))
        jset (this).drawHeight ((jmax (1) (if scale then (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral (jget (this).height))) * (jget (this).valueField))))) else (jget ((jget (layer).gdObject)).height))))
        count <- jpure ((jint ((jget (this).drawWidth) * (jget (this).drawHeight))))
        when ((jlength (jget (this).output)) < count) $ do
            jset (this).output ((jnewArray (count) 0 :: JavaArray (Int)))
        grey <- jpure (("BlackAndWhite" == (jget (this).targetField)))
        brightness <- jpure ((if (Data.List.isSuffixOf "ButtonObjectEffectTween" (jget (this).mode)) then (jget (this).valueField) else (1 :: Double)))
        red <- jpure (((((Prelude.fromIntegral (((jishr (jget (this).colorField) 16) Data.Bits..&. 255)))) * brightness) / ((255 :: Double))))
        green <- jpure (((((Prelude.fromIntegral (((jishr (jget (this).colorField) 8) Data.Bits..&. 255)))) * brightness) / ((255 :: Double))))
        blue <- jpure (((((Prelude.fromIntegral (((jget (this).colorField) Data.Bits..&. 255)))) * brightness) / ((255 :: Double))))
        forM_ [0 .. (jget (this).drawHeight) - 1] $ \y -> javaIteration (pure ()) $ do
            row <- jpure ((jint (((jidiv (jint (y * (jget (this).height))) (jget (this).drawHeight))) * (jget (this).width))))
            forM_ [0 .. (jget (this).drawWidth) - 1] $ \x -> javaIteration (pure ()) $ do
                px <- jpure ((jindex ((jget (this).source)) ((jint (row + (jidiv (jint (x * (jget (this).width))) (jget (this).drawWidth)))))))
                r <- jpure ((jmin (255) (jd2i ((((Prelude.fromIntegral (((jishr px 16) Data.Bits..&. 255)))) * red)))))
                g <- jpure ((jmin (255) (jd2i ((((Prelude.fromIntegral (((jishr px 8) Data.Bits..&. 255)))) * green)))))
                b <- jpure ((jmin (255) (jd2i ((((Prelude.fromIntegral ((px Data.Bits..&. 255)))) * blue)))))
                rgb <- jpure ((if grey then (jint (((jidiv ((jint ((jint ((jint (r * 299)) + (jint (g * 587)))) + (jint (b * 114))))) 1000)) * 0x010101)) else (((jishl r 16) Data.Bits..|. (jishl g 8)) Data.Bits..|. b)))
                jsetIndex ((jget (this).output)) ((jint ((jint (y * (jget (this).drawWidth))) + x))) ((((px Data.Bits..&. (0xff000000 - 0x100000000))) Data.Bits..|. rgb))
        jset (this).outlined (("Outline" == (jget (this).targetField)))
        readIORef (this).outlined >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            when ((jlength (jget (this).outline)) /= count) $ do
                jset (this).outline ((jnewArray (count) 0 :: JavaArray (Int)))
            forM_ [0 .. count - 1] $ \i -> javaIteration (pure ()) $ do
                jsetIndex ((jget (this).outline)) (i) (((((jindex ((jget (this).output)) (i)) Data.Bits..&. (0xff000000 - 0x100000000))) Data.Bits..|. (jget (this).edge)))
    pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (Bool)
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDButtonEffect))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (Bool)
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDButtonEffect)) a1 a2 a3

paint_impl :: GDButtonEffect -> Graphics.Graphics -> Int -> Int -> IO (Bool)
paint_impl this graphics !x !y = do
    javaCatchReturn $ do
        when ((jlength (jget (this).output)) == 0) $ do
            javaReturn (False :: Bool)
        readIORef (this).outlined >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            forM_ [0 .. 16 - 1] $ \step -> javaIteration (pure ()) $ do
                hoisted_N73062 <- jpure ((jget (this).thickness))
                dx <- jpure ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral hoisted_N73062)) * (Prelude.cos ((((Prelude.fromIntegral step)) * (Prelude.pi :: Double)) / ((8 :: Double)))))))))
                hoisted_N73226 <- jpure ((jget (this).thickness))
                dy <- jpure ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral hoisted_N73226)) * (Prelude.sin ((((Prelude.fromIntegral step)) * (Prelude.pi :: Double)) / ((8 :: Double)))))))))
                Control.Monad.void (Graphics.drawRGB graphics (jget (this).outline) 0 (jget (this).drawWidth) (jint (x + dx)) (jint (y + dy)) (jget (this).drawWidth) (jget (this).drawHeight) True)
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).output) 0 (jget (this).drawWidth) x y (jget (this).drawWidth) (jget (this).drawHeight) True)
        jpure (True)


