{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDParticleEmitter where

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
import qualified Particle -- same package or java.lang
import qualified GDWorldImage -- same package or java.lang
import qualified Arrays -- java.util.Arrays
import qualified Random -- java.util.Random
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDParticleEmitter = GDParticleEmitter
    { header_ :: JavaHeader
    , particles :: IORef (JavaArray (Particle.Particle))
    , random :: IORef (Random.Random)
    , count :: IORef (Int)
    , remaining :: IORef (Int)
    , credit :: IORef (Double)
    , flow :: IORef (Double)
    , autoDestroy :: IORef (Bool)
    , radius :: IORef (Double)
    , angle :: IORef (Double)
    , arc :: IORef (Double)
    , force :: IORef (Double)
    , forceRange :: IORef (Double)
    , lifetime :: IORef (Double)
    , lifeRange :: IORef (Double)
    , gravityX :: IORef (Double)
    , gravityY :: IORef (Double)
    , start :: IORef (JavaArray (Int))
    , end :: IORef (JavaArray (Int))
    , additive :: IORef (Bool)
    , line :: IORef (Bool)
    , width :: IORef (Double)
    , height :: IORef (Double)
    , initialSize :: IORef (Double)
    , sizeChange :: IORef (Double)
    , texture :: IORef (JavaArray (Int))
    , textureWidth :: IORef (Int)
    , textureHeight :: IORef (Int)
    , pixels :: IORef (JavaArray (Int))
    , disk :: IORef (Bool)
    , minSpin :: IORef (Double)
    , spinRange :: IORef (Double)
    }

instance JavaNull GDParticleEmitter where
    javaNull = javaNullRecord "GDParticleEmitter"

instance JavaEquals GDParticleEmitter where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDParticleEmitter where
    (==) = jrecordEquals

instance JavaObjectClass GDParticleEmitter where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDParticleEmitter"

instance (a ~ (JavaArray (Particle.Particle))) => JavaFieldOf.JFieldOf "particles" GDParticleEmitter a where
    jfieldOf object = object.particles

instance (a ~ (Random.Random)) => JavaFieldOf.JFieldOf "random" GDParticleEmitter a where
    jfieldOf object = object.random

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "count" GDParticleEmitter a where
    jfieldOf object = object.count

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "remaining" GDParticleEmitter a where
    jfieldOf object = object.remaining

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "credit" GDParticleEmitter a where
    jfieldOf object = object.credit

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "flow" GDParticleEmitter a where
    jfieldOf object = object.flow

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "autoDestroy" GDParticleEmitter a where
    jfieldOf object = object.autoDestroy

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "radius" GDParticleEmitter a where
    jfieldOf object = object.radius

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "angle" GDParticleEmitter a where
    jfieldOf object = object.angle

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "arc" GDParticleEmitter a where
    jfieldOf object = object.arc

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "force" GDParticleEmitter a where
    jfieldOf object = object.force

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "forceRange" GDParticleEmitter a where
    jfieldOf object = object.forceRange

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "lifetime" GDParticleEmitter a where
    jfieldOf object = object.lifetime

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "lifeRange" GDParticleEmitter a where
    jfieldOf object = object.lifeRange

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "gravityX" GDParticleEmitter a where
    jfieldOf object = object.gravityX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "gravityY" GDParticleEmitter a where
    jfieldOf object = object.gravityY

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "start" GDParticleEmitter a where
    jfieldOf object = object.start

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "end" GDParticleEmitter a where
    jfieldOf object = object.end

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "additive" GDParticleEmitter a where
    jfieldOf object = object.additive

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "line" GDParticleEmitter a where
    jfieldOf object = object.line

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "width" GDParticleEmitter a where
    jfieldOf object = object.width

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "height" GDParticleEmitter a where
    jfieldOf object = object.height

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "initialSize" GDParticleEmitter a where
    jfieldOf object = object.initialSize

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "sizeChange" GDParticleEmitter a where
    jfieldOf object = object.sizeChange

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "texture" GDParticleEmitter a where
    jfieldOf object = object.texture

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "textureWidth" GDParticleEmitter a where
    jfieldOf object = object.textureWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "textureHeight" GDParticleEmitter a where
    jfieldOf object = object.textureHeight

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDParticleEmitter a where
    jfieldOf object = object.pixels

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "disk" GDParticleEmitter a where
    jfieldOf object = object.disk

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "minSpin" GDParticleEmitter a where
    jfieldOf object = object.minSpin

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "spinRange" GDParticleEmitter a where
    jfieldOf object = object.spinRange

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDParticleEmitter
newRecord_ = do
    header_ <- newJavaHeader
    particles <- newIORef javaNull
    random <- newIORef javaNull
    count <- newIORef 0
    remaining <- newIORef 0
    credit <- newIORef 0.0
    flow <- newIORef 0.0
    autoDestroy <- newIORef False
    radius <- newIORef 0.0
    angle <- newIORef 0.0
    arc <- newIORef 0.0
    force <- newIORef 0.0
    forceRange <- newIORef 0.0
    lifetime <- newIORef 0.0
    lifeRange <- newIORef 0.0
    gravityX <- newIORef 0.0
    gravityY <- newIORef 0.0
    start <- newIORef javaNull
    end <- newIORef javaNull
    additive <- newIORef False
    line <- newIORef False
    width <- newIORef 0.0
    height <- newIORef 0.0
    initialSize <- newIORef 0.0
    sizeChange <- newIORef 0.0
    texture <- newIORef javaNull
    textureWidth <- newIORef 0
    textureHeight <- newIORef 0
    pixels <- newIORef javaNull
    disk <- newIORef False
    minSpin <- newIORef 0.0
    spinRange <- newIORef 0.0
    let this = GDParticleEmitter header_ particles random count remaining credit flow autoDestroy radius angle arc force forceRange lifetime lifeRange gravityX gravityY start end additive line width height initialSize sizeChange texture textureWidth textureHeight pixels disk minSpin spinRange
    jregisterLevel header_ this
    jregisterMethod header_ "configureRendering" (\() -> configureRendering_impl this)
    jregisterMethod header_ "size" (\() -> size_impl this)
    jregisterMethod header_ "emit" (\() -> emit_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    jregisterMethod header_ "channel" (\() -> channel_impl this)
    jregisterMethod header_ "blend" (\() -> blend_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDParticleEmitter -> IO ()
initFields_ this = do
    jset this.random =<< (Random.new_)
    jset this.texture ((jarrayFromList [(Prelude.negate 1)] :: JavaArray Int))
    jset this.textureWidth (1)
    jset this.textureHeight (1)
    jset this.pixels ((jnewArray (0) 0 :: JavaArray (Int)))
    pure ()

new_22 :: Int -> Int -> Double -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> JavaArray (Int) -> JavaArray (Int) -> Bool -> Bool -> Double -> Double -> Double -> Double -> String -> IO GDParticleEmitter
new_22 capacity tank flow autoDestroy radius fromAngle toAngle minForce maxForce minLife maxLife gravityX gravityY start end additive line width height initialSize finalSize resource = do
    this <- newRecord_
    init_22 this capacity tank flow autoDestroy radius fromAngle toAngle minForce maxForce minLife maxLife gravityX gravityY start end additive line width height initialSize finalSize resource
    pure this

init_22 :: GDParticleEmitter -> Int -> Int -> Double -> Bool -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> Double -> JavaArray (Int) -> JavaArray (Int) -> Bool -> Bool -> Double -> Double -> Double -> Double -> String -> IO ()
init_22 this capacity tank flow autoDestroy radius fromAngle toAngle minForce maxForce minLife maxLife gravityX gravityY start end additive line width height initialSize finalSize resource = do
        initFields_ this
        jset (this).particles ((jnewArray ((jmax (1) (capacity))) javaNull))
        jset (this).flow (flow)
        jset (this).autoDestroy (autoDestroy)
        jset (this).radius (radius)
        jset (this).angle (fromAngle)
        jset (this).arc ((toAngle - fromAngle))
        jset (this).force (minForce)
        jset (this).forceRange ((maxForce - minForce))
        jset (this).lifetime (minLife)
        jset (this).lifeRange ((maxLife - minLife))
        jset (this).gravityX (gravityX)
        jset (this).gravityY (gravityY)
        jset (this).start (start)
        jset (this).end (end)
        jset (this).additive (additive)
        jset (this).line (line)
        jset (this).width (width)
        jset (this).height (height)
        jset (this).initialSize ((initialSize * 0.01))
        jset (this).sizeChange ((((finalSize - initialSize)) * 0.01))
        when ((Prelude.not line) && (Prelude.not (Prelude.null resource))) $ do
            image <- (GDWorldImage.load resource)
            assignedValue <- (Image.getWidth image)
            jset (this).textureWidth (assignedValue)
            assignedValue <- (Image.getHeight image)
            jset (this).textureHeight (assignedValue)
            jset (this).texture ((jnewArray ((jint ((jget (this).textureWidth) * (jget (this).textureHeight)))) 0 :: JavaArray (Int)))
            Control.Monad.void (Image.getRGB image (jget (this).texture) 0 (jget (this).textureWidth) 0 0 (jget (this).textureWidth) (jget (this).textureHeight))
        jset (this).remaining (tank)
        pure ()


configureRendering :: (JavaObjectClass this_) => this_ -> Bool -> Double -> Double -> IO (())
configureRendering object_ a1 a2 a3 = jmethod object_ "configureRendering" (\() -> (configureRendering_impl (javaCast object_ :: GDParticleEmitter))) () a1 a2 a3

configureRendering_super :: (JavaObjectClass this_) => this_ -> Bool -> Double -> Double -> IO (())
configureRendering_super object_ a1 a2 a3 = (configureRendering_impl (javaCast object_ :: GDParticleEmitter)) a1 a2 a3

configureRendering_impl :: GDParticleEmitter -> Bool -> Double -> Double -> IO (())
configureRendering_impl this !disk !minSpin !maxSpin = do
        jset (this).disk (disk)
        jset (this).minSpin ((minSpin * pi / 180))
        jset (this).spinRange (((maxSpin - minSpin) * pi / 180))
        pure ()


size :: (JavaObjectClass this_) => this_ -> IO (Int)
size object_ = jmethod object_ "size" (\() -> (size_impl (javaCast object_ :: GDParticleEmitter))) ()

size_super :: (JavaObjectClass this_) => this_ -> IO (Int)
size_super object_ = (size_impl (javaCast object_ :: GDParticleEmitter))

size_impl :: GDParticleEmitter -> IO (Int)
size_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).count)) :: Int32) :: Int))


emit :: (JavaObjectClass this_) => this_ -> IO (())
emit object_ = jmethod object_ "emit" (\() -> (emit_impl (javaCast object_ :: GDParticleEmitter))) ()

emit_super :: (JavaObjectClass this_) => this_ -> IO (())
emit_super object_ = (emit_impl (javaCast object_ :: GDParticleEmitter))

emit_impl :: GDParticleEmitter -> IO (())
emit_impl this = do
        when ((jindex ((jget (this).particles)) ((jget (this).count))) == javaNull) $ do
            hoisted_N69010 <- jpure ((jget (this).particles))
            hoisted_N68995 <- jpure ((jget (this).count))
            assignedValue <- (Particle.new_)
            jsetIndex hoisted_N69010 (hoisted_N68995) (assignedValue)
        hoisted_N69088 <- jpure ((jget (this).particles))
        hoisted_N69067 <- jpure ((jpostIncrement (this).count (jint . (+ 1))))
        particle <- jpure ((jindex hoisted_N69088 (hoisted_N69067)))
        hoisted_N69162 <- jpure ((jget (this).angle))
        hoisted_N69182 <- jpure ((jget (this).arc))
        hoisted_N69197 <- (Random.nextDouble ((jget (this).random)))
        direction <- jpure (((hoisted_N69162 + (hoisted_N69182 * hoisted_N69197)) * pi / 180))
        hoisted_N69261 <- jpure ((jget (this).force))
        hoisted_N69281 <- jpure ((jget (this).forceRange))
        hoisted_N69296 <- (Random.nextDouble ((jget (this).random)))
        speed <- jpure ((hoisted_N69261 + (hoisted_N69281 * hoisted_N69296)))
        hoisted_N69358 <- jpure ((jget (this).radius))
        hoisted_N69391 <- (Random.nextDouble ((jget (this).random)))
        distance <- jpure ((hoisted_N69358 * (Prelude.sqrt (hoisted_N69391))))
        hoisted_N69459 <- (Random.nextDouble ((jget (this).random)))
        bearing <- jpure (((hoisted_N69459 * ((2 :: Double))) * (Prelude.pi :: Double)))
        jset (particle).x ((distance * (Prelude.cos bearing)))
        jset (particle).y ((distance * (Prelude.sin bearing)))
        jset (particle).vx ((speed * (Prelude.cos direction)))
        jset (particle).vy ((speed * (Prelude.sin direction)))
        jset (particle).age ((0 :: Double))
        hoisted_N69890 <- jpure ((jget (this).minSpin))
        hoisted_N69910 <- jpure ((jget (this).spinRange))
        hoisted_N69925 <- (Random.nextDouble ((jget (this).random)))
        jset (particle).spin ((hoisted_N69890 + (hoisted_N69910 * hoisted_N69925)))
        jset (particle).bearing (direction)
        hoisted_N70047 <- jpure ((jget (this).lifetime))
        hoisted_N70067 <- jpure ((jget (this).lifeRange))
        hoisted_N70082 <- (Random.nextDouble ((jget (this).random)))
        jset (particle).life ((jmax (0.001) (hoisted_N70047 + (hoisted_N70067 * hoisted_N70082))))
        readIORef (this).remaining >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            jset (this).remaining (jint ((jget (this).remaining) - 1))
        pure ()


step :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
step object_ a1 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDParticleEmitter))) () a1

step_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
step_super object_ a1 = (step_impl (javaCast object_ :: GDParticleEmitter)) a1

step_impl :: GDParticleEmitter -> Int64 -> IO (Bool)
step_impl this !elapsed = do
        seconds <- jpure ((((Prelude.fromIntegral elapsed)) * 0.001))
        forM_ [(jint ((jget (this).count) - 1)), (jint ((jget (this).count) - 1)) + (-1) .. 0] $ \i -> javaIteration (pure ()) $ do
            particle <- jpure ((jindex ((jget (this).particles)) (i)))
            jset (particle).age (((jget (particle).age) + seconds))
            readIORef (particle).age >>= \javaGuardValue_ -> when (javaGuardValue_ >= (jget (particle).life)) $ do
                hoisted_N70440 <- jpure ((jget (this).particles))
                hoisted_N70431 <- jpure (i)
                hoisted_N70482 <- jpure ((jget (this).particles))
                hoisted_N70461 <- jpure ((jpreIncrement (this).count (jint . Prelude.subtract 1)))
                jsetIndex hoisted_N70440 (hoisted_N70431) ((jindex hoisted_N70482 (hoisted_N70461)))
                jsetIndex ((jget (this).particles)) ((jget (this).count)) (particle)
                throwIO JavaContinue
            jset (particle).x (((jget (particle).x) + ((((jget (particle).vx) + (((jget (this).gravityX) * seconds) * 0.5))) * seconds)))
            jset (particle).y (((jget (particle).y) + ((((jget (particle).vy) + (((jget (this).gravityY) * seconds) * 0.5))) * seconds)))
            jset (particle).vx (((jget (particle).vx) + ((jget (this).gravityX) * seconds)))
            jset (particle).vy (((jget (particle).vy) + ((jget (this).gravityY) * seconds)))
        jset (this).credit (((jget (this).credit) + (if ((jget (this).flow) < ((0 :: Double))) then (Prelude.fromIntegral (jlength (jget (this).particles))) else ((jget (this).flow) * seconds))))
        requested <- jpure ((jd2i (jget (this).credit)))
        jset (this).credit (((jget (this).credit) - (Prelude.fromIntegral requested)))
        i <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> when ((((jget i) < requested) && ((jget (this).remaining) /= 0)) && ((jget (this).count) < (jlength (jget (this).particles)))) $ javaIteration (do { jset i (jint ((jget i) + 1)); loop }) $ do
            Control.Monad.void (GDParticleEmitter.emit this)
        jpure ((((jget (this).autoDestroy) && ((jget (this).remaining) == 0)) && ((jget (this).count) == 0)))


channel :: (JavaObjectClass this_) => this_ -> Int -> Double -> IO (Int)
channel object_ a1 a2 = jmethod object_ "channel" (\() -> (channel_impl (javaCast object_ :: GDParticleEmitter))) () a1 a2

channel_super :: (JavaObjectClass this_) => this_ -> Int -> Double -> IO (Int)
channel_super object_ a1 a2 = (channel_impl (javaCast object_ :: GDParticleEmitter)) a1 a2

channel_impl :: GDParticleEmitter -> Int -> Double -> IO (Int)
channel_impl this !index !t = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmax (0) (jmin (255) (jd2i ((((Prelude.fromIntegral (jindex ((jget (this).start)) (index)))) + (((Prelude.fromIntegral ((jint ((jindex ((jget (this).end)) (index)) - (jindex ((jget (this).start)) (index))))))) * t))))))) :: Int32) :: Int))


blend :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> IO (())
blend object_ a1 a2 a3 a4 a5 = jmethod object_ "blend" (\() -> (blend_impl (javaCast object_ :: GDParticleEmitter))) () a1 a2 a3 a4 a5

blend_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> IO (())
blend_super object_ a1 a2 a3 a4 a5 = (blend_impl (javaCast object_ :: GDParticleEmitter)) a1 a2 a3 a4 a5

blend_impl :: GDParticleEmitter -> Int -> Int -> Int -> Int -> Int -> IO (())
blend_impl this !index !alpha !red !green !blue = do
    javaCatchReturn $ do
        when (alpha == 0) $ do
            javaReturn (())
        previous <- jpure ((jindex ((jget (this).pixels)) (index)))
        weight <- jpure ((if (jget (this).additive) then 255 else (jint (255 - alpha))))
        a <- jpure ((jmin (255) (jint (alpha + (jidiv (jint (((jiushr previous 24)) * weight)) 255)))))
        r <- jpure ((jmin (255) (jidiv ((jint ((jint (red * alpha)) + (jint (((((jiushr previous 16)) Data.Bits..&. 255)) * weight))))) 255)))
        g <- jpure ((jmin (255) (jidiv ((jint ((jint (green * alpha)) + (jint (((((jiushr previous 8)) Data.Bits..&. 255)) * weight))))) 255)))
        b <- jpure ((jmin (255) (jidiv ((jint ((jint (blue * alpha)) + (jint (((previous Data.Bits..&. 255)) * weight))))) 255)))
        jsetIndex ((jget (this).pixels)) (index) ((((((jishl a 24)) Data.Bits..|. ((jishl r 16))) Data.Bits..|. ((jishl g 8))) Data.Bits..|. b))
    pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDParticleEmitter))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDParticleEmitter)) a1 a2 a3

paint_impl :: GDParticleEmitter -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this graphics !x !y = do
    javaCatchReturn $ do
        readIORef (this).count >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn (())
        left <- newIORef =<< jpure ((2147483647 :: Int) :: Int)
        top <- newIORef =<< jpure ((2147483647 :: Int) :: Int)
        right <- newIORef =<< jpure (((-2147483648) :: Int) :: Int)
        bottom <- newIORef =<< jpure (((-2147483648) :: Int) :: Int)
        hoisted_N73075 <- jpure ((jget (this).width))
        hoisted_N73090 <- jpure ((jget (this).height))
        pad <- jpure ((jint (2 + (jd2i (Prelude.fromIntegral (Prelude.ceiling (((hoisted_N73075 + hoisted_N73090)) * (jmax (jget (this).initialSize) ((jget (this).initialSize) + (jget (this).sizeChange)))) :: Integer) :: Double)))))
        forM_ [0 .. (jget (this).count) - 1] $ \i -> javaIteration (pure ()) $ do
            p <- jpure ((jindex ((jget (this).particles)) (i)))
            jset left ((jmin (jget left) (jint ((jd2i (jget (p).x)) - pad))))
            jset right ((jmax (jget right) (jint ((jd2i (jget (p).x)) + pad))))
            jset top ((jmin (jget top) (jint ((jd2i (jget (p).y)) - pad))))
            jset bottom ((jmax (jget bottom) (jint ((jd2i (jget (p).y)) + pad))))
        hoisted_N73762 <- (Graphics.getClipX graphics)
        jset left ((jmax (jget left) (jint (hoisted_N73762 - x))))
        hoisted_N73844 <- (Graphics.getClipY graphics)
        jset top ((jmax (jget top) (jint (hoisted_N73844 - y))))
        hoisted_N73931 <- (Graphics.getClipX graphics)
        hoisted_N73950 <- (Graphics.getClipWidth graphics)
        jset right ((jmin (jget right) (jint ((jint (hoisted_N73931 + hoisted_N73950)) - x))))
        hoisted_N74038 <- (Graphics.getClipY graphics)
        hoisted_N74057 <- (Graphics.getClipHeight graphics)
        jset bottom ((jmin (jget bottom) (jint ((jint (hoisted_N74038 + hoisted_N74057)) - y))))
        stride <- jpure ((jint ((jget right) - (jget left))))
        rows <- jpure ((jint ((jget bottom) - (jget top))))
        when ((stride <= 0) || (rows <= 0)) $ do
            javaReturn (())
        length <- jpure ((jint (stride * rows)))
        when ((jlength (jget (this).pixels)) < length) $ do
            jset (this).pixels ((jnewArray ((jint (length + (jidiv length 4)))) 0 :: JavaArray (Int)))
        Control.Monad.void (Arrays.fill (jget (this).pixels) 0 length 0)
        forM_ [0 .. (jget (this).count) - 1] $ \i -> javaIteration (pure ()) $ do
            p <- jpure ((jindex ((jget (this).particles)) (i)))
            t <- jpure (((jget (p).age) / (jget (p).life)))
            alpha <- (GDParticleEmitter.channel this 3 (t))
            red <- (GDParticleEmitter.channel this 0 (t))
            green <- (GDParticleEmitter.channel this 1 (t))
            blue <- (GDParticleEmitter.channel this 2 (t))
            scale <- jpure (((jget (this).initialSize) + (t * (jget (this).sizeChange))))
            w <- jpure ((jmax (1) (jint (Prelude.fromIntegral (jroundd ((jget (this).width) * scale))))))
            h <- jpure ((jmax (1) (jint (Prelude.fromIntegral (jroundd ((jget (this).height) * scale))))))
            cx <- jpure ((jint ((jint (Prelude.fromIntegral (jroundd (jget (p).x)))) - (jget left))))
            cy <- jpure ((jint ((jint (Prelude.fromIntegral (jroundd (jget (p).y)))) - (jget top))))
            readIORef (this).disk >>= \javaGuardValue_ -> if javaGuardValue_ then do
                forM_ [(jmax (jint (Prelude.negate w)) (jint (Prelude.negate cy))) .. (jmin (w) (jint ((jint (rows - 1)) - cy)))] $ \dy -> javaIteration (pure ()) $ do
                    extent <- jpure ((jd2i (Prelude.sqrt (((Prelude.fromIntegral w) * ((Prelude.fromIntegral w))) - ((Prelude.fromIntegral dy) * ((Prelude.fromIntegral dy)))))))
                    forM_ [(jmax (jint (Prelude.negate extent)) (jint (Prelude.negate cx))) .. (jmin (extent) (jint ((jint (stride - 1)) - cx)))] $ \dx -> javaIteration (pure ()) $ do
                        Control.Monad.void (GDParticleEmitter.blend this (jint ((jint ((jint (((jint (cy + dy))) * stride)) + cx)) + dx)) alpha red green blue)
            else readIORef (this).line >>= \javaGuardValue_ -> if javaGuardValue_ then do
                hoisted_N78196 <- jpure ((jget (p).spin))
                direction <- jpure ((if ((hoisted_N78196 == ((0 :: Double))) && ((((jget (p).vx) /= ((0 :: Double))) || ((jget (p).vy) /= ((0 :: Double)))))) then (Prelude.atan2 ((jget (p).vy)) ((jget (p).vx))) else ((jget (p).bearing) + ((jget (p).age) * (jget (p).spin)))))
                cos <- jpure ((Prelude.cos direction))
                sin <- jpure ((Prelude.sin direction))
                forM_ [(jidiv (jint (Prelude.negate w)) 2) .. (jint (w - (jidiv w 2))) - 1] $ \j -> javaIteration (pure ()) $ do
                    forM_ [(jidiv (jint (Prelude.negate h)) 2) .. (jint (h - (jidiv h 2))) - 1] $ \k -> javaIteration (pure ()) $ do
                        px <- newIORef =<< jpure ((jint (cx + (jint (Prelude.fromIntegral (jroundd ((cos * ((Prelude.fromIntegral j))) - (sin * ((Prelude.fromIntegral k))))))))) :: Int)
                        py <- newIORef =<< jpure ((jint (cy + (jint (Prelude.fromIntegral (jroundd ((sin * ((Prelude.fromIntegral j))) + (cos * ((Prelude.fromIntegral k))))))))) :: Int)
                        when (((((jget px) >= 0) && ((jget py) >= 0)) && ((jget px) < stride)) && ((jget py) < rows)) $ do
                            Control.Monad.void (GDParticleEmitter.blend this (jint ((jint ((jget py) * stride)) + (jget px))) alpha red green blue)
            else readIORef (p).spin >>= \javaGuardValue_ -> if (javaGuardValue_ /= ((0 :: Double))) then do
                cos <- jpure ((Prelude.cos ((jget (p).age) * (jget (p).spin))))
                sin <- jpure ((Prelude.sin ((jget (p).age) * (jget (p).spin))))
                radius <- jpure ((jd2i (Prelude.fromIntegral (Prelude.ceiling ((jhypot (Prelude.fromIntegral w) (Prelude.fromIntegral h)) / ((2 :: Double))) :: Integer) :: Double)))
                forM_ [(jmax (0) (jint (cy - radius))) .. (jmin (rows) (jint (cy + radius))) - 1] $ \py -> javaIteration (pure ()) $ do
                    forM_ [(jmax (0) (jint (cx - radius))) .. (jmin (stride) (jint (cx + radius))) - 1] $ \px -> javaIteration (pure ()) $ do
                        dx <- newIORef =<< jpure ((((Prelude.fromIntegral (jint (px - cx)))) + 0.5) :: Double)
                        dy <- newIORef =<< jpure ((((Prelude.fromIntegral (jint (py - cy)))) + 0.5) :: Double)
                        sx <- jpure ((jd2i (Prelude.fromIntegral (Prelude.floor (((0.5 + (((((jget dx) * cos) + ((jget dy) * sin))) / ((Prelude.fromIntegral w))))) * ((Prelude.fromIntegral (jget (this).textureWidth)))) :: Integer) :: Double)))
                        sy <- jpure ((jd2i (Prelude.fromIntegral (Prelude.floor (((0.5 + (((((jget dy) * cos) - ((jget dx) * sin))) / ((Prelude.fromIntegral h))))) * ((Prelude.fromIntegral (jget (this).textureHeight)))) :: Integer) :: Double)))
                        when ((((sx < 0) || (sy < 0)) || (sx >= (jget (this).textureWidth))) || (sy >= (jget (this).textureHeight))) $ do
                            throwIO JavaContinue
                        sample <- jpure ((jindex ((jget (this).texture)) ((jint ((jint (sy * (jget (this).textureWidth))) + sx)))))
                        Control.Monad.void (GDParticleEmitter.blend this (jint ((jint (py * stride)) + px)) (jidiv (jint (alpha * ((jiushr sample 24)))) 255) (jidiv (jint (red * ((((jiushr sample 16)) Data.Bits..&. 255)))) 255) (jidiv (jint (green * ((((jiushr sample 8)) Data.Bits..&. 255)))) 255) (jidiv (jint (blue * ((sample Data.Bits..&. 255)))) 255))
            else do
                ox <- jpure ((jint (cx - (jidiv w 2))))
                oy <- jpure ((jint (cy - (jidiv h 2))))
                forM_ [(jmax (0) (oy)) .. (jmin (rows) (jint (oy + h))) - 1] $ \py -> javaIteration (pure ()) $ do
                    sy <- jpure ((jidiv (jint (((jint (py - oy))) * (jget (this).textureHeight))) h))
                    forM_ [(jmax (0) (ox)) .. (jmin (stride) (jint (ox + w))) - 1] $ \px -> javaIteration (pure ()) $ do
                        sample <- jpure ((jindex ((jget (this).texture)) ((jint ((jint (sy * (jget (this).textureWidth))) + (jidiv (jint (((jint (px - ox))) * (jget (this).textureWidth))) w))))))
                        Control.Monad.void (GDParticleEmitter.blend this (jint ((jint (py * stride)) + px)) (jidiv (jint (alpha * ((jiushr sample 24)))) 255) (jidiv (jint (red * ((((jiushr sample 16)) Data.Bits..&. 255)))) 255) (jidiv (jint (green * ((((jiushr sample 8)) Data.Bits..&. 255)))) 255) (jidiv (jint (blue * ((sample Data.Bits..&. 255)))) 255))
        forM_ [0 .. length - 1] $ \i -> javaIteration (pure ()) $ do
            pixel <- jpure ((jindex ((jget (this).pixels)) (i)))
            alpha <- jpure ((jiushr pixel 24))
            when ((alpha > 0) && (alpha < 255)) $ do
                jsetIndex ((jget (this).pixels)) (i) ((((((jishl alpha 24)) Data.Bits..|. ((jishl ((jidiv (jint (((((jiushr pixel 16)) Data.Bits..&. 255)) * 255)) alpha)) 16))) Data.Bits..|. ((jishl ((jidiv (jint (((((jiushr pixel 8)) Data.Bits..&. 255)) * 255)) alpha)) 8))) Data.Bits..|. ((jidiv (jint (((pixel Data.Bits..&. 255)) * 255)) alpha))))
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) 0 stride (jint (x + (jget left))) (jint (y + (jget top))) stride rows True)
    pure ()

-- Java nested class Particle: move it to its own module Particle

