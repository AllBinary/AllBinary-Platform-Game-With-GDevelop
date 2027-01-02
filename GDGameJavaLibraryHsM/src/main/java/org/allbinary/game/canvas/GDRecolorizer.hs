{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDRecolorizer where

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
import qualified Rule -- same package or java.lang
import qualified Hsl -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified Image -- javax.microedition.lcdui.Image
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage

default (Int, Int64, Double)

data GDRecolorizer = GDRecolorizer
    { header_ :: JavaHeader
    , rules :: IORef (JavaArray (Rule.Rule))
    , sources :: IORef (JavaArray (JavaArray (GDWorldImage.GDWorldImage)))
    , rendered :: IORef (HashMap.HashMap)
    }

instance JavaNull GDRecolorizer where
    javaNull = javaNullRecord "GDRecolorizer"

instance JavaEquals GDRecolorizer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDRecolorizer where
    (==) = jrecordEquals

instance JavaObjectClass GDRecolorizer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDRecolorizer"

instance (a ~ (JavaArray (Rule.Rule))) => JavaFieldOf.JFieldOf "rules" GDRecolorizer a where
    jfieldOf object = object.rules

instance (a ~ (JavaArray (JavaArray (GDWorldImage.GDWorldImage)))) => JavaFieldOf.JFieldOf "sources" GDRecolorizer a where
    jfieldOf object = object.sources

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "rendered" GDRecolorizer a where
    jfieldOf object = object.rendered

eMPTY :: GDRecolorizer
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDRecolorizer
newRecord_ = do
    header_ <- newJavaHeader
    rules <- newIORef javaNull
    sources <- newIORef javaNull
    rendered <- newIORef javaNull
    let this = GDRecolorizer header_ rules sources rendered
    jregisterLevel header_ this
    jregisterMethod header_ "frame" (\() -> frame_impl this)
    pure this

initFields_ :: GDRecolorizer -> IO ()
initFields_ this = do
    jset this.rendered =<< (HashMap.new_)
    pure ()

new_ :: IO GDRecolorizer
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDRecolorizer -> IO ()
init_ this = do
        initFields_ this
        jset (this).rules ((jnewArray (0) javaNull))
        jset (this).sources ((jnewArray2 (0) (0) javaNull))
        pure ()

new_3 :: GDRecolorizer -> JavaArray (JavaArray (GDWorldImage.GDWorldImage)) -> Rule.Rule -> IO GDRecolorizer
new_3 previous sources rule = do
    this <- newRecord_
    init_3 this previous sources rule
    pure this

init_3 :: GDRecolorizer -> GDRecolorizer -> JavaArray (JavaArray (GDWorldImage.GDWorldImage)) -> Rule.Rule -> IO ()
init_3 this previous sources rule = do
        initFields_ this
        jset (this).sources (sources)
        jset (this).rules ((jnewArray ((jint ((jlength (jget (previous).rules)) + 1))) javaNull))
        Control.Monad.void (jarraycopy (jget (previous).rules) 0 (jget (this).rules) 0 (jlength (jget (previous).rules)))
        jsetIndex ((jget (this).rules)) ((jlength (jget (previous).rules))) (rule)
        pure ()


apply :: JavaArray (Int) -> JavaArray (Rule.Rule) -> IO (())
apply pixels rules = do
        pixel <- (Hsl.new_1 0)
        forM_ [0 .. (jlength pixels) - 1] $ \i -> javaIteration (pure ()) $ do
            color <- jpure ((jindex pixels (i)))
            when (((jiushr color 24)) == 0) $ do
                throwIO JavaContinue
            Control.Monad.void (Hsl.set pixel color)
            Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [(jint ((jlength rules) - 1)), (jint ((jlength rules) - 1)) + (-1) .. 0] $ \j -> javaIteration (pure ()) $ do
                (Rule.matches ((jindex rules (j))) pixel) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N70274 <- (Rule.rgb ((jindex rules (j))) pixel)
                    jsetIndex pixels (i) ((((color Data.Bits..&. (0xff000000 - 0x100000000))) Data.Bits..|. hoisted_N70274))
                    throwIO JavaBreak
        pure ()


frame :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GDWorldImage.GDWorldImage)
frame object_ a1 a2 = jmethod object_ "frame" (\() -> (frame_impl (javaCast object_ :: GDRecolorizer))) () a1 a2

frame_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GDWorldImage.GDWorldImage)
frame_super object_ a1 a2 = (frame_impl (javaCast object_ :: GDRecolorizer)) a1 a2

frame_impl :: GDRecolorizer -> Int -> Int -> IO (GDWorldImage.GDWorldImage)
frame_impl this !animation !frame = do
        hoisted_N70698 <- jpure ((jget (this).sources))
        frames <- jpure ((jindex hoisted_N70698 ((jmax (0) (jmin (animation) (jint ((jlength (jget (this).sources)) - 1)))))))
        source <- jpure ((jindex frames ((jfloorMod frame (jlength frames)))))
        (HashMap.containsKey ((jget (this).rendered)) source) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            image <- (GDWorldImage.getSource source)
            width <- (Image.getWidth image)
            height <- (Image.getHeight image)
            pixels <- jpure ((jnewArray ((jint (width * height))) 0 :: JavaArray (Int)))
            Control.Monad.void (Image.getRGB image pixels 0 width 0 0 width height)
            Control.Monad.void (GDRecolorizer.apply pixels (jget (this).rules))
            mapped <- (GDWorldImage.new_1 image)
            Control.Monad.void (GDWorldImage.setFrame mapped pixels)
            Control.Monad.void (HashMap.put ((jget (this).rendered)) source mapped)
        hoisted_N71398 <- (HashMap.get ((jget (this).rendered)) source)
        jpure ((javaCast hoisted_N71398 :: GDWorldImage.GDWorldImage))

-- Java nested class Hsl: move it to its own module Hsl
-- Java nested class Rule: move it to its own module Rule

