{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDAbilityBar where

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
import qualified GDAbilityBarSlot -- same package or java.lang
import qualified GDWorldImage -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data GDAbilityBar = GDAbilityBar
    { header_ :: JavaHeader
    , slots :: IORef (ArrayList.ArrayList)
    , icons :: IORef (ArrayList.ArrayList)
    , startX :: IORef (Int)
    , startY :: IORef (Int)
    , stepX :: IORef (Int)
    , stepY :: IORef (Int)
    , size :: IORef (Int)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , stride :: IORef (Int)
    , pixels :: IORef (JavaArray (Int))
    , useKeys :: IORef (Bool)
    , time :: IORef (Int64)
    }

instance JavaNull GDAbilityBar where
    javaNull = javaNullRecord "GDAbilityBar"

instance JavaEquals GDAbilityBar where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDAbilityBar where
    (==) = jrecordEquals

instance JavaObjectClass GDAbilityBar where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDAbilityBar"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "slots" GDAbilityBar a where
    jfieldOf object = object.slots

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "icons" GDAbilityBar a where
    jfieldOf object = object.icons

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "startX" GDAbilityBar a where
    jfieldOf object = object.startX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "startY" GDAbilityBar a where
    jfieldOf object = object.startY

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "stepX" GDAbilityBar a where
    jfieldOf object = object.stepX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "stepY" GDAbilityBar a where
    jfieldOf object = object.stepY

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "size" GDAbilityBar a where
    jfieldOf object = object.size

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDAbilityBar a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDAbilityBar a where
    jfieldOf object = object.height

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "stride" GDAbilityBar a where
    jfieldOf object = object.stride

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "pixels" GDAbilityBar a where
    jfieldOf object = object.pixels

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "useKeys" GDAbilityBar a where
    jfieldOf object = object.useKeys

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "time" GDAbilityBar a where
    jfieldOf object = object.time

eMPTY :: GDAbilityBar
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDAbilityBar
newRecord_ = do
    header_ <- newJavaHeader
    slots <- newIORef javaNull
    icons <- newIORef javaNull
    startX <- newIORef 0
    startY <- newIORef 0
    stepX <- newIORef 0
    stepY <- newIORef 0
    size <- newIORef 0
    width <- newIORef 0
    height <- newIORef 0
    stride <- newIORef 0
    pixels <- newIORef javaNull
    useKeys <- newIORef False
    time <- newIORef 0
    let this = GDAbilityBar header_ slots icons startX startY stepX stepY size width height stride pixels useKeys time
    jregisterLevel header_ this
    jregisterMethod header_ "slot" (\() -> slot_impl this)
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "lock" (\() -> lock_impl this)
    jregisterMethod header_ "highlight" (\() -> highlight_impl this)
    jregisterMethod header_ "triggered" (\() -> triggered_impl this)
    jregisterMethod header_ "locked" (\() -> locked_impl this)
    jregisterMethod header_ "charges" (\() -> charges_impl this)
    jregisterMethod header_ "count" (\() -> count_impl this)
    jregisterMethod header_ "key" (\() -> key_impl this)
    jregisterMethod header_ "keys" (\() -> keys_impl this)
    jregisterMethod header_ "remaining" (\() -> remaining_impl this)
    jregisterMethod header_ "begin" (\() -> begin_impl this)
    jregisterMethod header_ "input" (\() -> input_impl this)
    jregisterMethod header_ "at" (\() -> at_impl this)
    jregisterMethod header_ "click" (\() -> click_impl this)
    jregisterMethod header_ "draw" (\() -> draw_impl this)
    jregisterMethod header_ "label" (\() -> label_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDAbilityBar -> IO ()
initFields_ this = do
    jset this.slots =<< (ArrayList.new_)
    jset this.icons =<< (ArrayList.new_)
    jset this.pixels ((jnewArray (0) 0 :: JavaArray (Int)))
    pure ()

new_ :: IO GDAbilityBar
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDAbilityBar -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()

new_10 :: String -> String -> Int -> Int -> Int -> Int -> Int -> Int -> Bool -> Bool -> IO GDAbilityBar
new_10 atlas names width height x y size spacing vertical keys = do
    this <- newRecord_
    init_10 this atlas names width height x y size spacing vertical keys
    pure this

init_10 :: GDAbilityBar -> String -> String -> Int -> Int -> Int -> Int -> Int -> Int -> Bool -> Bool -> IO ()
init_10 this atlas names width height x y size spacing vertical keys = do
        initFields_ this
        jset (this).width (width)
        jset (this).height (height)
        jset (this).startX (x)
        jset (this).startY (y)
        jset (this).size (size)
        jset (this).stepX ((if vertical then 0 else (jint (size + spacing))))
        jset (this).stepY ((if vertical then (jint (size + spacing)) else 0))
        jset (this).useKeys (keys)
        (pure (jstringSplit names ",")) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \icon -> javaIteration (pure ()) $ do
            Control.Monad.void (ArrayList.add ((jget (this).icons)) (jget icon))
        image <- (GDWorldImage.load atlas)
        assignedValue <- (Image.getWidth image)
        jset (this).stride (assignedValue)
        hoisted_N67933 <- jpure ((jget (this).stride))
        hoisted_N67948 <- (Image.getHeight image)
        jset (this).pixels ((jnewArray ((jint (hoisted_N67933 * hoisted_N67948))) 0 :: JavaArray (Int)))
        hoisted_N67995 <- jpure ((jget (this).pixels))
        hoisted_N68016 <- jpure ((jget (this).stride))
        hoisted_N68041 <- jpure ((jget (this).stride))
        hoisted_N68056 <- (Image.getHeight image)
        Control.Monad.void (Image.getRGB image hoisted_N67995 0 hoisted_N68016 0 0 hoisted_N68041 (hoisted_N68056))
        pure ()


slot :: (JavaObjectClass this_) => this_ -> String -> IO (GDAbilityBarSlot.GDAbilityBarSlot)
slot object_ a1 = jmethod object_ "slot" (\() -> (slot_impl (javaCast object_ :: GDAbilityBar))) () a1

slot_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDAbilityBarSlot.GDAbilityBarSlot)
slot_super object_ a1 = (slot_impl (javaCast object_ :: GDAbilityBar)) a1

slot_impl :: GDAbilityBar -> String -> IO (GDAbilityBarSlot.GDAbilityBarSlot)
slot_impl this !id = do
    javaCatchReturn $ do
        jpure ((jget (this).slots)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDAbilityBarSlot.GDAbilityBarSlot) >>= \slot -> javaIteration (pure ()) $ do
            when ((jget ((jget slot)).id) == id) $ do
                javaReturn ((jget slot))
        javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Unknown ability "), (id)])))


add :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> Double -> Int -> IO (())
add object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: GDAbilityBar))) () a1 a2 a3 a4 a5 a6

add_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> Double -> Int -> IO (())
add_super object_ a1 a2 a3 a4 a5 a6 = (add_impl (javaCast object_ :: GDAbilityBar)) a1 a2 a3 a4 a5 a6

add_impl :: GDAbilityBar -> String -> String -> String -> String -> Double -> Int -> IO (())
add_impl this !id !name !icon !key !seconds !maximum = do
        when (this == GDAbilityBar.eMPTY) $ do
            javaThrow ((JavaException "IllegalStateException" "Uninitialized ability bar"))
        found <- newIORef =<< jpure (False :: Bool)
        Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).slots)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDAbilityBarSlot.GDAbilityBarSlot) >>= \existing -> javaIteration (pure ()) $ do
            when ((jget ((jget existing)).id) == id) $ do
                jset found (True)
                throwIO JavaBreak
        slot <- jpure ((if (jget found) then (jio (GDAbilityBar.slot this id)) else (jio (GDAbilityBarSlot.new_))))
        jset (slot).id (jforceString (id))
        jset (slot).name (jforceString (name))
        jset (slot).key (jforceString (key))
        assignedValue <- (ArrayList.indexOf ((jget (this).icons)) icon)
        jset (slot).icon (assignedValue)
        readIORef (slot).icon >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Missing ability icon "), (icon)])))
        jset (slot).interval ((jmax (0) (jroundd (seconds * ((1000 :: Double))))))
        jset (slot).maximum ((jmax (0) (maximum)))
        Control.Monad.void (GDAbilityBarSlot.reset slot)
        readIORef found >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (ArrayList.add ((jget (this).slots)) slot)
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDAbilityBar))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDAbilityBar))

reset_impl :: GDAbilityBar -> IO (())
reset_impl this = do
        jpure ((jget (this).slots)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDAbilityBarSlot.GDAbilityBarSlot) >>= \item -> javaIteration (pure ()) $ do
            Control.Monad.void (GDAbilityBarSlot.reset ((jget item)))
        pure ()


lock :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
lock object_ a1 a2 = jmethod object_ "lock" (\() -> (lock_impl (javaCast object_ :: GDAbilityBar))) () a1 a2

lock_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
lock_super object_ a1 a2 = (lock_impl (javaCast object_ :: GDAbilityBar)) a1 a2

lock_impl :: GDAbilityBar -> String -> Bool -> IO (())
lock_impl this !id !locked = do
        hoisted_N69678 <- (GDAbilityBar.slot this id)
        jset (hoisted_N69678).locked (locked)
        pure ()


highlight :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
highlight object_ a1 a2 = jmethod object_ "highlight" (\() -> (highlight_impl (javaCast object_ :: GDAbilityBar))) () a1 a2

highlight_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (())
highlight_super object_ a1 a2 = (highlight_impl (javaCast object_ :: GDAbilityBar)) a1 a2

highlight_impl :: GDAbilityBar -> String -> Bool -> IO (())
highlight_impl this !id !active = do
        hoisted_N69806 <- (GDAbilityBar.slot this id)
        jset (hoisted_N69806).highlighted (active)
        pure ()


triggered :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
triggered object_ a1 = jmethod object_ "triggered" (\() -> (triggered_impl (javaCast object_ :: GDAbilityBar))) () a1

triggered_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
triggered_super object_ a1 = (triggered_impl (javaCast object_ :: GDAbilityBar)) a1

triggered_impl :: GDAbilityBar -> String -> IO (Bool)
triggered_impl this !id = do
        hoisted_N69929 <- (GDAbilityBar.slot this id)
        jpure ((jget (hoisted_N69929).triggered))


locked :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
locked object_ a1 = jmethod object_ "locked" (\() -> (locked_impl (javaCast object_ :: GDAbilityBar))) () a1

locked_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
locked_super object_ a1 = (locked_impl (javaCast object_ :: GDAbilityBar)) a1

locked_impl :: GDAbilityBar -> String -> IO (Bool)
locked_impl this !id = do
        hoisted_N70023 <- (GDAbilityBar.slot this id)
        jpure ((jget (hoisted_N70023).locked))


charges :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
charges object_ a1 = jmethod object_ "charges" (\() -> (charges_impl (javaCast object_ :: GDAbilityBar))) () a1

charges_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
charges_super object_ a1 = (charges_impl (javaCast object_ :: GDAbilityBar)) a1

charges_impl :: GDAbilityBar -> String -> IO (Int)
charges_impl this !id = do
        hoisted_N70117 <- (GDAbilityBar.slot this id)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (hoisted_N70117).charges)) :: Int32) :: Int))


count :: (JavaObjectClass this_) => this_ -> IO (Int)
count object_ = jmethod object_ "count" (\() -> (count_impl (javaCast object_ :: GDAbilityBar))) ()

count_super :: (JavaObjectClass this_) => this_ -> IO (Int)
count_super object_ = (count_impl (javaCast object_ :: GDAbilityBar))

count_impl :: GDAbilityBar -> IO (Int)
count_impl this = do
        (ArrayList.size ((jget (this).slots)))


key :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
key object_ a1 = jmethod object_ "key" (\() -> (key_impl (javaCast object_ :: GDAbilityBar))) () a1

key_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
key_super object_ a1 = (key_impl (javaCast object_ :: GDAbilityBar)) a1

key_impl :: GDAbilityBar -> Int -> IO (String)
key_impl this !index = do
        hoisted_N70271 <- (ArrayList.get ((jget (this).slots)) index)
        jpure ((jget (((javaCast hoisted_N70271 :: GDAbilityBarSlot.GDAbilityBarSlot))).key))


keys :: (JavaObjectClass this_) => this_ -> IO (Bool)
keys object_ = jmethod object_ "keys" (\() -> (keys_impl (javaCast object_ :: GDAbilityBar))) ()

keys_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
keys_super object_ = (keys_impl (javaCast object_ :: GDAbilityBar))

keys_impl :: GDAbilityBar -> IO (Bool)
keys_impl this = do
        jpure ((jget (this).useKeys))


remaining :: (JavaObjectClass this_) => this_ -> String -> IO (Int64)
remaining object_ a1 = jmethod object_ "remaining" (\() -> (remaining_impl (javaCast object_ :: GDAbilityBar))) () a1

remaining_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int64)
remaining_super object_ a1 = (remaining_impl (javaCast object_ :: GDAbilityBar)) a1

remaining_impl :: GDAbilityBar -> String -> IO (Int64)
remaining_impl this !id = do
        hoisted_N70463 <- (GDAbilityBar.slot this id)
        jpure ((jmax (0 :: Int64) ((jget (hoisted_N70463).deadline) - (jget (this).time))))


begin :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
begin object_ a1 = jmethod object_ "begin" (\() -> (begin_impl (javaCast object_ :: GDAbilityBar))) () a1

begin_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
begin_super object_ a1 = (begin_impl (javaCast object_ :: GDAbilityBar)) a1

begin_impl :: GDAbilityBar -> Int64 -> IO (())
begin_impl this !now = do
        jset (this).time (now)
        jpure ((jget (this).slots)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDAbilityBarSlot.GDAbilityBarSlot) >>= \item -> javaIteration (pure ()) $ do
            Control.Monad.void (GDAbilityBarSlot.advance ((jget item)) now)
        pure ()


input :: (JavaObjectClass this_) => this_ -> Int -> Bool -> Bool -> IO (())
input object_ a1 a2 a3 = jmethod object_ "input" (\() -> (input_impl (javaCast object_ :: GDAbilityBar))) () a1 a2 a3

input_super :: (JavaObjectClass this_) => this_ -> Int -> Bool -> Bool -> IO (())
input_super object_ a1 a2 a3 = (input_impl (javaCast object_ :: GDAbilityBar)) a1 a2 a3

input_impl :: GDAbilityBar -> Int -> Bool -> Bool -> IO (())
input_impl this !index !held !pressed = do
        hoisted_N70755 <- (ArrayList.get ((jget (this).slots)) index)
        slot <- jpure ((javaCast hoisted_N70755 :: GDAbilityBarSlot.GDAbilityBarSlot))
        when (pressed || ((held && (Prelude.not (jget (slot).held))))) $ do
            Control.Monad.void (GDAbilityBarSlot.trigger slot (jget (this).time))
        jset (slot).held (held)
        pure ()


at :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
at object_ a1 a2 = jmethod object_ "at" (\() -> (at_impl (javaCast object_ :: GDAbilityBar))) () a1 a2

at_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
at_super object_ a1 a2 = (at_impl (javaCast object_ :: GDAbilityBar)) a1 a2

at_impl :: GDAbilityBar -> Int -> Int -> IO (Int)
at_impl this !x !y = do
    javaCatchReturn $ do
        forM_ [0 .. (jio (ArrayList.size ((jget (this).slots)))) - 1] $ \index -> javaIteration (pure ()) $ do
            dx <- jpure ((jint ((jint (x - (jget (this).startX))) - (jint (index * (jget (this).stepX))))))
            dy <- jpure ((jint ((jint (y - (jget (this).startY))) - (jint (index * (jget (this).stepY))))))
            when ((((dx >= 0) && (dx < (jget (this).size))) && (dy >= 0)) && (dy < (jget (this).size))) $ do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (index) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


click :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
click object_ a1 a2 a3 a4 = jmethod object_ "click" (\() -> (click_impl (javaCast object_ :: GDAbilityBar))) () a1 a2 a3 a4

click_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
click_super object_ a1 a2 a3 a4 = (click_impl (javaCast object_ :: GDAbilityBar)) a1 a2 a3 a4

click_impl :: GDAbilityBar -> Int -> Int -> Int -> Int -> IO (())
click_impl this !x1 !y1 !x2 !y2 = do
        index <- (GDAbilityBar.at this x1 y1)
        when ((index >= 0) && (index == (jio (GDAbilityBar.at this x2 y2)))) $ do
            hoisted_N71731 <- (ArrayList.get ((jget (this).slots)) index)
            Control.Monad.void (GDAbilityBarSlot.trigger (((javaCast hoisted_N71731 :: GDAbilityBarSlot.GDAbilityBarSlot))) (jget (this).time))
        pure ()


draw :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
draw object_ a1 a2 a3 a4 a5 = jmethod object_ "draw" (\() -> (draw_impl (javaCast object_ :: GDAbilityBar))) () a1 a2 a3 a4 a5

draw_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
draw_super object_ a1 a2 a3 a4 a5 = (draw_impl (javaCast object_ :: GDAbilityBar)) a1 a2 a3 a4 a5

draw_impl :: GDAbilityBar -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (())
draw_impl this graphics !index !x !y !rows = do
        start <- jpure ((jint ((jget (this).size) - rows)))
        when (rows > 0) $ do
            offset <- jpure ((jint ((jint (((jint ((jint ((jget (this).height) + (jint ((jidiv index 4) * (jget (this).size))))) + start))) * (jget (this).stride))) + (jint ((jirem index 4) * (jget (this).size))))))
            Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) offset (jget (this).stride) x (jint (y + start)) (jget (this).size) rows True)
        pure ()


label :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> String -> Int -> Int -> Int -> IO (())
label object_ a1 a2 a3 a4 a5 = jmethod object_ "label" (\() -> (label_impl (javaCast object_ :: GDAbilityBar))) () a1 a2 a3 a4 a5

label_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> String -> Int -> Int -> Int -> IO (())
label_super object_ a1 a2 a3 a4 a5 = (label_impl (javaCast object_ :: GDAbilityBar)) a1 a2 a3 a4 a5

label_impl :: GDAbilityBar -> Graphics.Graphics -> String -> Int -> Int -> Int -> IO (())
label_impl this graphics !value !kind !x !y = do
        hoisted_N72462 <- jpure ((jget (this).height))
        hoisted_N72482 <- jpure ((jget (this).size))
        hoisted_N72515 <- (ArrayList.size ((jget (this).icons)))
        first <- jpure ((jint (hoisted_N72462 + (jint (hoisted_N72482 * ((jidiv ((jint (hoisted_N72515 + 6))) 4)))))))
        forM_ [0 .. (Prelude.length value) - 1] $ \i -> javaIteration (pure ()) $ do
            glyph <- jpure ((jstringIndexOf "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ" (Data.Char.chr ((Prelude.fromIntegral (Prelude.fromEnum (Data.Char.toUpper (value Prelude.!! i)))))) 0))
            when (glyph < 0) $ do
                throwIO JavaContinue
            offset <- jpure ((jint ((jint (((jint (first + (jint (((jint (kind + (jidiv glyph 10)))) * 30))))) * (jget (this).stride))) + (jint ((jirem glyph 10) * 28)))))
            Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) offset (jget (this).stride) (jint (x + (jint (i * 16)))) y 28 30 True)
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDAbilityBar))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDAbilityBar)) a1 a2 a3

paint_impl :: GDAbilityBar -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this graphics !x !y = do
        Control.Monad.void (Graphics.drawRGB graphics (jget (this).pixels) 0 (jget (this).stride) x y (jget (this).width) (jget (this).height) True)
        forM_ [0 .. (jio (ArrayList.size ((jget (this).slots)))) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N73357 <- (ArrayList.get ((jget (this).slots)) index)
            slot <- jpure ((javaCast hoisted_N73357 :: GDAbilityBarSlot.GDAbilityBarSlot))
            left <- jpure ((jint ((jint (x + (jget (this).startX))) + (jint (index * (jget (this).stepX))))))
            top <- jpure ((jint ((jint (y + (jget (this).startY))) + (jint (index * (jget (this).stepY))))))
            Control.Monad.void (GDAbilityBar.draw this graphics (jget (slot).icon) left top (jget (this).size))
            readIORef (slot).highlighted >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                hoisted_N73758 <- (ArrayList.size ((jget (this).icons)))
                Control.Monad.void (GDAbilityBar.draw this graphics (jint (hoisted_N73758 + 1)) left top (jget (this).size))
            readIORef (slot).locked >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                hoisted_N73882 <- (ArrayList.size ((jget (this).icons)))
                Control.Monad.void (GDAbilityBar.draw this graphics (hoisted_N73882) left top (jget (this).size))
            remaining <- jpure ((jmax (0 :: Int64) ((jget (slot).deadline) - (jget (this).time))))
            when ((remaining > ((0 :: Int64))) && ((jget (slot).interval) > ((0 :: Int64)))) $ do
                hoisted_N74156 <- (ArrayList.size ((jget (this).icons)))
                Control.Monad.void (GDAbilityBar.draw this graphics (jint (hoisted_N74156 + 2)) left top (jint (Prelude.fromIntegral (jmin (Prelude.fromIntegral (jget (this).size)) (jldiv (remaining * ((Prelude.fromIntegral (jget (this).size)))) (jget (slot).interval))))))
                Control.Monad.void (GDAbilityBar.label this graphics (javaToString (jldiv ((remaining + ((999 :: Int64)))) ((1000 :: Int64)))) 5 (jint ((jint (left + (jidiv (jget (this).size) 2))) - 14)) (jint ((jint (top + (jidiv (jget (this).size) 2))) - 12)))
            readIORef (this).useKeys >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDAbilityBar.label this graphics (jget (slot).key) 0 left (jint (top - 3)))
            readIORef (slot).maximum >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
                Control.Monad.void (GDAbilityBar.label this graphics (javaToString (jget (slot).charges)) 4 (jint ((jint (left + (jget (this).size))) - 29)) (jint ((jint (top + (jget (this).size))) - 31)))
        pure ()

-- Java nested class GDAbilityBarSlot: move it to its own module GDAbilityBarSlot

