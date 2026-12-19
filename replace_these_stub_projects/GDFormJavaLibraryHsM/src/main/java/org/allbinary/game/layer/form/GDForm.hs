{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.form
module GDForm where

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
import qualified GDGameLayerItemStateListener -- same package or java.lang
import qualified DownKeyEventListenerInterface -- org.allbinary.game.input.event.DownKeyEventListenerInterface
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified RawKeyEventListener -- org.allbinary.game.input.event.RawKeyEventListener
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject

default (Int, Int64, Double)

-- implements RawKeyEventListener
-- implements DownKeyEventListenerInterface
data GDForm = GDForm
    { header_ :: JavaHeader
    }

instance JavaNull GDForm where
    javaNull = javaNullRecord "GDForm"

instance JavaEquals GDForm where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDForm where
    (==) = jrecordEquals

instance JavaObjectClass GDForm where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.form.GDForm"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDForm
newRecord_ = do
    header_ <- newJavaHeader
    let this = GDForm header_
    jregisterLevel header_ this
    RawKeyEventListener.registerInterface_ header_
    DownKeyEventListenerInterface.registerInterface_ header_
    jregisterMethod header_ "onEventRaw" (\() -> onEventRaw_impl this)
    jregisterMethod header_ "submit" (\() -> submit_impl this)
    jregisterMethod header_ "open" (\() -> open_impl this)
    jregisterMethod header_ "close" (\() -> close_impl this)
    jregisterMethod header_ "onMotionGestureEvent" (\() -> onMotionGestureEvent_impl this)
    jregisterMethod header_ "onPressGameKeyEvent" (\() -> onPressGameKeyEvent_impl this)
    jregisterMethod header_ "onDownGameKeyEvent" (\() -> onDownGameKeyEvent_impl this)
    jregisterMethod header_ "onDownKeyEvent" (\() -> onDownKeyEvent_impl this)
    jregisterMethod header_ "onDownKey" (\() -> onDownKey_impl this)
    jregisterMethod header_ "onUpGameKeyEvent" (\() -> onUpGameKeyEvent_impl this)
    jregisterMethod header_ "onEvent" (\() -> onEvent_impl this)
    jregisterMethod header_ "append" (\() -> append_impl this)
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    jregisterMethod header_ "deleteAll" (\() -> deleteAll_impl this)
    jregisterMethod header_ "get" (\() -> get_impl this)
    jregisterMethod header_ "getHeight" (\() -> getHeight_impl this)
    jregisterMethod header_ "getWidth" (\() -> getWidth_impl this)
    jregisterMethod header_ "insert" (\() -> insert_impl this)
    jregisterMethod header_ "set" (\() -> set_impl this)
    jregisterMethod header_ "setItemStateListener" (\() -> setItemStateListener_impl this)
    jregisterMethod header_ "size" (\() -> size_impl this)
    jregisterMethod header_ "fireItemStateListener" (\() -> fireItemStateListener_j1_impl this)
    jregisterMethod header_ "fireItemStateListener_0" (\() -> fireItemStateListener_j0_impl this)
    jregisterMethod header_ "hideNotify" (\() -> hideNotify_impl this)
    jregisterMethod header_ "keyPressed" (\() -> keyPressed_impl this)
    jregisterMethod header_ "keyReleased" (\() -> keyReleased_impl this)
    jregisterMethod header_ "keyRepeated" (\() -> keyRepeated_impl this)
    jregisterMethod header_ "keyPressedByDevice" (\() -> keyPressedByDevice_impl this)
    jregisterMethod header_ "keyReleasedByDevice" (\() -> keyReleasedByDevice_impl this)
    jregisterMethod header_ "showNotify" (\() -> showNotify_impl this)
    jregisterMethod header_ "traverse" (\() -> traverse_impl this)
    jregisterMethod header_ "getTopVisibleIndex" (\() -> getTopVisibleIndex_impl this)
    jregisterMethod header_ "getBottomVisibleIndex" (\() -> getBottomVisibleIndex_impl this)
    jregisterMethod header_ "getHeightToItem" (\() -> getHeightToItem_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    pure this

initFields_ :: GDForm -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDForm
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDForm -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


onEventRaw :: (JavaObjectClass this_) => this_ -> Int -> Int -> Bool -> IO (())
onEventRaw object_ a1 a2 a3 = jmethod object_ "onEventRaw" (\() -> (onEventRaw_impl (javaCast object_ :: GDForm))) () a1 a2 a3

onEventRaw_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Bool -> IO (())
onEventRaw_super object_ a1 a2 a3 = (onEventRaw_impl (javaCast object_ :: GDForm)) a1 a2 a3

onEventRaw_impl :: GDForm -> Int -> Int -> Bool -> IO (())
onEventRaw_impl this keyCode deviceId repeated = do
        pure ()


submit :: (JavaObjectClass this_) => this_ -> IO (())
submit object_ = jmethod object_ "submit" (\() -> (submit_impl (javaCast object_ :: GDForm))) ()

submit_super :: (JavaObjectClass this_) => this_ -> IO (())
submit_super object_ = (submit_impl (javaCast object_ :: GDForm))

submit_impl :: GDForm -> IO (())
submit_impl this = do
        pure ()


open :: (JavaObjectClass this_) => this_ -> IO (())
open object_ = jmethod object_ "open" (\() -> (open_impl (javaCast object_ :: GDForm))) ()

open_super :: (JavaObjectClass this_) => this_ -> IO (())
open_super object_ = (open_impl (javaCast object_ :: GDForm))

open_impl :: GDForm -> IO (())
open_impl this = do
        pure ()


-- throws Exception
close :: (JavaObjectClass this_) => this_ -> IO (())
close object_ = jmethod object_ "close" (\() -> (close_impl (javaCast object_ :: GDForm))) ()

close_super :: (JavaObjectClass this_) => this_ -> IO (())
close_super object_ = (close_impl (javaCast object_ :: GDForm))

close_impl :: GDForm -> IO (())
close_impl this = do
        pure ()


onMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent object_ a1 = jmethod object_ "onMotionGestureEvent" (\() -> (onMotionGestureEvent_impl (javaCast object_ :: GDForm))) () a1

onMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_super object_ a1 = (onMotionGestureEvent_impl (javaCast object_ :: GDForm)) a1

onMotionGestureEvent_impl :: GDForm -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_impl this motionGestureEvent = do
        pure ()


onPressGameKeyEvent :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onPressGameKeyEvent object_ a1 = jmethod object_ "onPressGameKeyEvent" (\() -> (onPressGameKeyEvent_impl (javaCast object_ :: GDForm))) () a1

onPressGameKeyEvent_super :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onPressGameKeyEvent_super object_ a1 = (onPressGameKeyEvent_impl (javaCast object_ :: GDForm)) a1

onPressGameKeyEvent_impl :: GDForm -> GameKeyEvent.GameKeyEvent -> IO (())
onPressGameKeyEvent_impl this gameKeyEvent = do
        pure ()


onDownGameKeyEvent :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onDownGameKeyEvent object_ a1 = jmethod object_ "onDownGameKeyEvent" (\() -> (onDownGameKeyEvent_impl (javaCast object_ :: GDForm))) () a1

onDownGameKeyEvent_super :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onDownGameKeyEvent_super object_ a1 = (onDownGameKeyEvent_impl (javaCast object_ :: GDForm)) a1

onDownGameKeyEvent_impl :: GDForm -> GameKeyEvent.GameKeyEvent -> IO (())
onDownGameKeyEvent_impl this gameKeyEvent = do
        pure ()


-- throws Exception
onDownKeyEvent :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onDownKeyEvent object_ a1 = jmethod object_ "onDownKeyEvent" (\() -> (onDownKeyEvent_impl (javaCast object_ :: GDForm))) () a1

onDownKeyEvent_super :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onDownKeyEvent_super object_ a1 = (onDownKeyEvent_impl (javaCast object_ :: GDForm)) a1

onDownKeyEvent_impl :: GDForm -> GameKeyEvent.GameKeyEvent -> IO (())
onDownKeyEvent_impl this keyInteger = do
        pure ()


-- throws Exception
onDownKey :: (JavaObjectClass this_) => this_ -> Int -> IO (())
onDownKey object_ a1 = jmethod object_ "onDownKey" (\() -> (onDownKey_impl (javaCast object_ :: GDForm))) () a1

onDownKey_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
onDownKey_super object_ a1 = (onDownKey_impl (javaCast object_ :: GDForm)) a1

onDownKey_impl :: GDForm -> Int -> IO (())
onDownKey_impl this keyInteger = do
        pure ()


onUpGameKeyEvent :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onUpGameKeyEvent object_ a1 = jmethod object_ "onUpGameKeyEvent" (\() -> (onUpGameKeyEvent_impl (javaCast object_ :: GDForm))) () a1

onUpGameKeyEvent_super :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (())
onUpGameKeyEvent_super object_ a1 = (onUpGameKeyEvent_impl (javaCast object_ :: GDForm)) a1

onUpGameKeyEvent_impl :: GDForm -> GameKeyEvent.GameKeyEvent -> IO (())
onUpGameKeyEvent_impl this gameKeyEvent = do
        pure ()


onEvent :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent object_ a1 = jmethod object_ "onEvent" (\() -> (onEvent_impl (javaCast object_ :: GDForm))) () a1

onEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_super object_ a1 = (onEvent_impl (javaCast object_ :: GDForm)) a1

onEvent_impl :: GDForm -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_impl this eventObject = do
        pure ()


append :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int)
append object_ a1 = jmethod object_ "append" (\() -> (append_impl (javaCast object_ :: GDForm))) () a1

append_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int)
append_super object_ a1 = (append_impl (javaCast object_ :: GDForm)) a1

append_impl :: GDForm -> GDGameLayer.GDGameLayer -> IO (Int)
append_impl this gameLayerAsItem = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


delete :: (JavaObjectClass this_) => this_ -> Int -> IO (())
delete object_ a1 = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: GDForm))) () a1

delete_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
delete_super object_ a1 = (delete_impl (javaCast object_ :: GDForm)) a1

delete_impl :: GDForm -> Int -> IO (())
delete_impl this itemNum = do
        pure ()


deleteAll :: (JavaObjectClass this_) => this_ -> IO (())
deleteAll object_ = jmethod object_ "deleteAll" (\() -> (deleteAll_impl (javaCast object_ :: GDForm))) ()

deleteAll_super :: (JavaObjectClass this_) => this_ -> IO (())
deleteAll_super object_ = (deleteAll_impl (javaCast object_ :: GDForm))

deleteAll_impl :: GDForm -> IO (())
deleteAll_impl this = do
        pure ()


get :: (JavaObjectClass this_) => this_ -> Int -> IO (GDGameLayer.GDGameLayer)
get object_ a1 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: GDForm))) () a1

get_super :: (JavaObjectClass this_) => this_ -> Int -> IO (GDGameLayer.GDGameLayer)
get_super object_ a1 = (get_impl (javaCast object_ :: GDForm)) a1

get_impl :: GDForm -> Int -> IO (GDGameLayer.GDGameLayer)
get_impl this itemNum = do
        javaThrow ((JavaException "RuntimeException" ""))


getHeight :: (JavaObjectClass this_) => this_ -> IO (Int)
getHeight object_ = jmethod object_ "getHeight" (\() -> (getHeight_impl (javaCast object_ :: GDForm))) ()

getHeight_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getHeight_super object_ = (getHeight_impl (javaCast object_ :: GDForm))

getHeight_impl :: GDForm -> IO (Int)
getHeight_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


getWidth :: (JavaObjectClass this_) => this_ -> IO (Int)
getWidth object_ = jmethod object_ "getWidth" (\() -> (getWidth_impl (javaCast object_ :: GDForm))) ()

getWidth_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getWidth_super object_ = (getWidth_impl (javaCast object_ :: GDForm))

getWidth_impl :: GDForm -> IO (Int)
getWidth_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


insert :: (JavaObjectClass this_) => this_ -> Int -> GDGameLayer.GDGameLayer -> IO (())
insert object_ a1 a2 = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: GDForm))) () a1 a2

insert_super :: (JavaObjectClass this_) => this_ -> Int -> GDGameLayer.GDGameLayer -> IO (())
insert_super object_ a1 a2 = (insert_impl (javaCast object_ :: GDForm)) a1 a2

insert_impl :: GDForm -> Int -> GDGameLayer.GDGameLayer -> IO (())
insert_impl this itemNum gameLayerAsItem = do
        pure ()


set :: (JavaObjectClass this_) => this_ -> Int -> GDGameLayer.GDGameLayer -> IO (())
set object_ a1 a2 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: GDForm))) () a1 a2

set_super :: (JavaObjectClass this_) => this_ -> Int -> GDGameLayer.GDGameLayer -> IO (())
set_super object_ a1 a2 = (set_impl (javaCast object_ :: GDForm)) a1 a2

set_impl :: GDForm -> Int -> GDGameLayer.GDGameLayer -> IO (())
set_impl this itemNum gameLayerAsItem = do
        pure ()


setItemStateListener :: (JavaObjectClass this_) => this_ -> GDGameLayerItemStateListener.GDGameLayerItemStateListener -> IO (())
setItemStateListener object_ a1 = jmethod object_ "setItemStateListener" (\() -> (setItemStateListener_impl (javaCast object_ :: GDForm))) () a1

setItemStateListener_super :: (JavaObjectClass this_) => this_ -> GDGameLayerItemStateListener.GDGameLayerItemStateListener -> IO (())
setItemStateListener_super object_ a1 = (setItemStateListener_impl (javaCast object_ :: GDForm)) a1

setItemStateListener_impl :: GDForm -> GDGameLayerItemStateListener.GDGameLayerItemStateListener -> IO (())
setItemStateListener_impl this iListener = do
        pure ()


size :: (JavaObjectClass this_) => this_ -> IO (Int)
size object_ = jmethod object_ "size" (\() -> (size_impl (javaCast object_ :: GDForm))) ()

size_super :: (JavaObjectClass this_) => this_ -> IO (Int)
size_super object_ = (size_impl (javaCast object_ :: GDForm))

size_impl :: GDForm -> IO (Int)
size_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


fireItemStateListener_j1 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
fireItemStateListener_j1 object_ a1 = jmethod object_ "fireItemStateListener" (\() -> (fireItemStateListener_j1_impl (javaCast object_ :: GDForm))) () a1

fireItemStateListener_j1_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
fireItemStateListener_j1_super object_ a1 = (fireItemStateListener_j1_impl (javaCast object_ :: GDForm)) a1

fireItemStateListener_j1_impl :: GDForm -> GDGameLayer.GDGameLayer -> IO (())
fireItemStateListener_j1_impl this gameLayerAsItem = do
        pure ()


fireItemStateListener_j0 :: (JavaObjectClass this_) => this_ -> IO (())
fireItemStateListener_j0 object_ = jmethod object_ "fireItemStateListener_0" (\() -> (fireItemStateListener_j0_impl (javaCast object_ :: GDForm))) ()

fireItemStateListener_j0_super :: (JavaObjectClass this_) => this_ -> IO (())
fireItemStateListener_j0_super object_ = (fireItemStateListener_j0_impl (javaCast object_ :: GDForm))

fireItemStateListener_j0_impl :: GDForm -> IO (())
fireItemStateListener_j0_impl this = do
        pure ()

-- The Java overloads of fireItemStateListener by their parameter count
class JArity_GDForm_fireItemStateListener f_ where
    fireItemStateListener :: f_
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), r_ ~ (())) => JArity_GDForm_fireItemStateListener (this_ -> a1 -> IO r_) where
    fireItemStateListener = fireItemStateListener_j1
instance (JavaObjectClass this_, r_ ~ (())) => JArity_GDForm_fireItemStateListener (this_ -> IO r_) where
    fireItemStateListener = fireItemStateListener_j0


hideNotify :: (JavaObjectClass this_) => this_ -> IO (())
hideNotify object_ = jmethod object_ "hideNotify" (\() -> (hideNotify_impl (javaCast object_ :: GDForm))) ()

hideNotify_super :: (JavaObjectClass this_) => this_ -> IO (())
hideNotify_super object_ = (hideNotify_impl (javaCast object_ :: GDForm))

hideNotify_impl :: GDForm -> IO (())
hideNotify_impl this = do
        pure ()


keyPressed :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyPressed object_ a1 = jmethod object_ "keyPressed" (\() -> (keyPressed_impl (javaCast object_ :: GDForm))) () a1

keyPressed_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyPressed_super object_ a1 = (keyPressed_impl (javaCast object_ :: GDForm)) a1

keyPressed_impl :: GDForm -> Int -> IO (())
keyPressed_impl this keyCode = do
        pure ()


keyReleased :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyReleased object_ a1 = jmethod object_ "keyReleased" (\() -> (keyReleased_impl (javaCast object_ :: GDForm))) () a1

keyReleased_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyReleased_super object_ a1 = (keyReleased_impl (javaCast object_ :: GDForm)) a1

keyReleased_impl :: GDForm -> Int -> IO (())
keyReleased_impl this keyCode = do
        pure ()


keyRepeated :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyRepeated object_ a1 = jmethod object_ "keyRepeated" (\() -> (keyRepeated_impl (javaCast object_ :: GDForm))) () a1

keyRepeated_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyRepeated_super object_ a1 = (keyRepeated_impl (javaCast object_ :: GDForm)) a1

keyRepeated_impl :: GDForm -> Int -> IO (())
keyRepeated_impl this keyCode = do
        pure ()


keyPressedByDevice :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyPressedByDevice object_ a1 a2 = jmethod object_ "keyPressedByDevice" (\() -> (keyPressedByDevice_impl (javaCast object_ :: GDForm))) () a1 a2

keyPressedByDevice_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyPressedByDevice_super object_ a1 a2 = (keyPressedByDevice_impl (javaCast object_ :: GDForm)) a1 a2

keyPressedByDevice_impl :: GDForm -> Int -> Int -> IO (())
keyPressedByDevice_impl this keyCode deviceId = do
        pure ()


keyReleasedByDevice :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyReleasedByDevice object_ a1 a2 = jmethod object_ "keyReleasedByDevice" (\() -> (keyReleasedByDevice_impl (javaCast object_ :: GDForm))) () a1 a2

keyReleasedByDevice_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyReleasedByDevice_super object_ a1 a2 = (keyReleasedByDevice_impl (javaCast object_ :: GDForm)) a1 a2

keyReleasedByDevice_impl :: GDForm -> Int -> Int -> IO (())
keyReleasedByDevice_impl this keyCode deviceId = do
        pure ()


showNotify :: (JavaObjectClass this_) => this_ -> IO (())
showNotify object_ = jmethod object_ "showNotify" (\() -> (showNotify_impl (javaCast object_ :: GDForm))) ()

showNotify_super :: (JavaObjectClass this_) => this_ -> IO (())
showNotify_super object_ = (showNotify_impl (javaCast object_ :: GDForm))

showNotify_impl :: GDForm -> IO (())
showNotify_impl this = do
        pure ()


traverse :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (Int)
traverse object_ a1 a2 a3 = jmethod object_ "traverse" (\() -> (traverse_impl (javaCast object_ :: GDForm))) () a1 a2 a3

traverse_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (Int)
traverse_super object_ a1 a2 a3 = (traverse_impl (javaCast object_ :: GDForm)) a1 a2 a3

traverse_impl :: GDForm -> Int -> Int -> Int -> IO (Int)
traverse_impl this keyCode top bottom = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


getTopVisibleIndex :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getTopVisibleIndex object_ a1 = jmethod object_ "getTopVisibleIndex" (\() -> (getTopVisibleIndex_impl (javaCast object_ :: GDForm))) () a1

getTopVisibleIndex_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getTopVisibleIndex_super object_ a1 = (getTopVisibleIndex_impl (javaCast object_ :: GDForm)) a1

getTopVisibleIndex_impl :: GDForm -> Int -> IO (Int)
getTopVisibleIndex_impl this top = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


getBottomVisibleIndex :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getBottomVisibleIndex object_ a1 = jmethod object_ "getBottomVisibleIndex" (\() -> (getBottomVisibleIndex_impl (javaCast object_ :: GDForm))) () a1

getBottomVisibleIndex_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getBottomVisibleIndex_super object_ a1 = (getBottomVisibleIndex_impl (javaCast object_ :: GDForm)) a1

getBottomVisibleIndex_impl :: GDForm -> Int -> IO (Int)
getBottomVisibleIndex_impl this bottom = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


getHeightToItem :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getHeightToItem object_ a1 = jmethod object_ "getHeightToItem" (\() -> (getHeightToItem_impl (javaCast object_ :: GDForm))) () a1

getHeightToItem_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getHeightToItem_super object_ a1 = (getHeightToItem_impl (javaCast object_ :: GDForm)) a1

getHeightToItem_impl :: GDForm -> Int -> IO (Int)
getHeightToItem_impl this itemIndex = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDForm))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDForm))

reset_impl :: GDForm -> IO (())
reset_impl this = do
        pure ()


