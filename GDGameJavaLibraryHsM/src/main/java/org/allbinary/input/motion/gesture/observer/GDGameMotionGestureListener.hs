{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.gesture.observer
module GDGameMotionGestureListener where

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
import qualified MotionGestureEvent -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified ABToGBUtil -- org.allbinary.game.canvas.ABToGBUtil
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified CollidableDestroyableDamageableLayer -- org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified ForcedLogUtil -- org.allbinary.logic.communication.log.ForcedLogUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified MotionGestureEventListener

default (Int, Int64, Double)

-- implements MotionGestureEventListener
data GDGameMotionGestureListener = GDGameMotionGestureListener
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)
    , gameLayerDraggedList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDGameMotionGestureListener where
    javaNull = javaNullRecord "GDGameMotionGestureListener"

instance JavaEquals GDGameMotionGestureListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameMotionGestureListener where
    (==) = jrecordEquals

instance JavaObjectClass GDGameMotionGestureListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDGameMotionGestureListener a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" GDGameMotionGestureListener a where
    jfieldOf object = object.commonStrings

instance (a ~ (RectangleCollisionUtil.RectangleCollisionUtil)) => JavaFieldOf.JFieldOf "rectangleCollisionUtil" GDGameMotionGestureListener a where
    jfieldOf object = object.rectangleCollisionUtil

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "gameLayerDraggedList" GDGameMotionGestureListener a where
    jfieldOf object = object.gameLayerDraggedList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGameMotionGestureListener
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    rectangleCollisionUtil <- newIORef javaNull
    gameLayerDraggedList <- newIORef javaNull
    let this = GDGameMotionGestureListener header_ logUtil commonStrings rectangleCollisionUtil gameLayerDraggedList
    jregisterLevel header_ this
    MotionGestureEventListener.registerInterface_ header_
    jregisterMethod header_ "onEvent" (\() -> onEvent_impl this)
    jregisterMethod header_ "onUpMotionGestureEvent" (\() -> onUpMotionGestureEvent_impl this)
    jregisterMethod header_ "onDownMotionGestureEvent" (\() -> onDownMotionGestureEvent_impl this)
    jregisterMethod header_ "onLeftMotionGestureEvent" (\() -> onLeftMotionGestureEvent_impl this)
    jregisterMethod header_ "onRightMotionGestureEvent" (\() -> onRightMotionGestureEvent_impl this)
    jregisterMethod header_ "onDiagonalDownRightMotionGestureEvent" (\() -> onDiagonalDownRightMotionGestureEvent_impl this)
    jregisterMethod header_ "onDiagonalDownLeftMotionGestureEvent" (\() -> onDiagonalDownLeftMotionGestureEvent_impl this)
    jregisterMethod header_ "onDiagonalUpRightMotionGestureEvent" (\() -> onDiagonalUpRightMotionGestureEvent_impl this)
    jregisterMethod header_ "onDiagonalUpLeftMotionGestureEvent" (\() -> onDiagonalUpLeftMotionGestureEvent_impl this)
    jregisterMethod header_ "onScrolledMotionGestureEvent" (\() -> onScrolledMotionGestureEvent_impl this)
    jregisterMethod header_ "onPressedMotionGestureEvent" (\() -> onPressedMotionGestureEvent_impl this)
    jregisterMethod header_ "released" (\() -> released_impl this)
    jregisterMethod header_ "onMotionGestureEvent" (\() -> onMotionGestureEvent_impl this)
    pure this

initFields_ :: GDGameMotionGestureListener -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.rectangleCollisionUtil =<< (RectangleCollisionUtil.getInstance)
    jset this.gameLayerDraggedList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_ :: IO GDGameMotionGestureListener
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameMotionGestureListener -> IO ()
init_ this = do
        initFields_ this
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
        pure ()


onEvent :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent object_ a1 = jmethod object_ "onEvent" (\() -> (onEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_super object_ a1 = (onEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onEvent_impl :: GDGameMotionGestureListener -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_impl this eventObject = do
        Control.Monad.void (ForcedLogUtil.log (jget ((jget (this).commonStrings)).nOT_IMPLEMENTED) this)
        pure ()


onUpMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onUpMotionGestureEvent object_ a1 = jmethod object_ "onUpMotionGestureEvent" (\() -> (onUpMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onUpMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onUpMotionGestureEvent_super object_ a1 = (onUpMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onUpMotionGestureEvent_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onUpMotionGestureEvent_impl this ev = do
        Control.Monad.void (GDGameMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onDownMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDownMotionGestureEvent object_ a1 = jmethod object_ "onDownMotionGestureEvent" (\() -> (onDownMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onDownMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDownMotionGestureEvent_super object_ a1 = (onDownMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onDownMotionGestureEvent_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDownMotionGestureEvent_impl this ev = do
        Control.Monad.void (GDGameMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onLeftMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onLeftMotionGestureEvent object_ a1 = jmethod object_ "onLeftMotionGestureEvent" (\() -> (onLeftMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onLeftMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onLeftMotionGestureEvent_super object_ a1 = (onLeftMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onLeftMotionGestureEvent_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onLeftMotionGestureEvent_impl this ev = do
        Control.Monad.void (GDGameMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onRightMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onRightMotionGestureEvent object_ a1 = jmethod object_ "onRightMotionGestureEvent" (\() -> (onRightMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onRightMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onRightMotionGestureEvent_super object_ a1 = (onRightMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onRightMotionGestureEvent_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onRightMotionGestureEvent_impl this ev = do
        Control.Monad.void (GDGameMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onDiagonalDownRightMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownRightMotionGestureEvent object_ a1 = jmethod object_ "onDiagonalDownRightMotionGestureEvent" (\() -> (onDiagonalDownRightMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onDiagonalDownRightMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownRightMotionGestureEvent_super object_ a1 = (onDiagonalDownRightMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onDiagonalDownRightMotionGestureEvent_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownRightMotionGestureEvent_impl this ev = do
        Control.Monad.void (GDGameMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onDiagonalDownLeftMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownLeftMotionGestureEvent object_ a1 = jmethod object_ "onDiagonalDownLeftMotionGestureEvent" (\() -> (onDiagonalDownLeftMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onDiagonalDownLeftMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownLeftMotionGestureEvent_super object_ a1 = (onDiagonalDownLeftMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onDiagonalDownLeftMotionGestureEvent_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownLeftMotionGestureEvent_impl this ev = do
        Control.Monad.void (GDGameMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onDiagonalUpRightMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpRightMotionGestureEvent object_ a1 = jmethod object_ "onDiagonalUpRightMotionGestureEvent" (\() -> (onDiagonalUpRightMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onDiagonalUpRightMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpRightMotionGestureEvent_super object_ a1 = (onDiagonalUpRightMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onDiagonalUpRightMotionGestureEvent_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpRightMotionGestureEvent_impl this ev = do
        Control.Monad.void (GDGameMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onDiagonalUpLeftMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpLeftMotionGestureEvent object_ a1 = jmethod object_ "onDiagonalUpLeftMotionGestureEvent" (\() -> (onDiagonalUpLeftMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onDiagonalUpLeftMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpLeftMotionGestureEvent_super object_ a1 = (onDiagonalUpLeftMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onDiagonalUpLeftMotionGestureEvent_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpLeftMotionGestureEvent_impl this ev = do
        Control.Monad.void (GDGameMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onScrolledMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent object_ a1 = jmethod object_ "onScrolledMotionGestureEvent" (\() -> (onScrolledMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onScrolledMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent_super object_ a1 = (onScrolledMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onScrolledMotionGestureEvent_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent_impl this motionGestureEvent = do
        pure ()


onPressedMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onPressedMotionGestureEvent object_ a1 = jmethod object_ "onPressedMotionGestureEvent" (\() -> (onPressedMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onPressedMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onPressedMotionGestureEvent_super object_ a1 = (onPressedMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onPressedMotionGestureEvent_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onPressedMotionGestureEvent_impl this ev = do
        abToGBUtil <- (ABToGBUtil.getInstance)
        allBinaryGameLayerManager <- jpure ((jget (abToGBUtil).allBinaryGameLayerManager))
        point <- (MotionGestureEvent.getCurrentPoint ev)
        size <- (AllBinaryGameLayerManager.getSize allBinaryGameLayerManager)
        draggableGameLayer <- newIORef =<< jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            when (Prelude.not ((javaInstanceOf (jio (AllBinaryGameLayerManager.getLayerAt allBinaryGameLayerManager index)) "CollidableDestroyableDamageableLayer"))) $ do
                throwIO JavaContinue
            hoisted_N67476 <- (AllBinaryGameLayerManager.getLayerAt allBinaryGameLayerManager index)
            jset draggableGameLayer ((javaCast hoisted_N67476 :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer))
            (BasicArrayList.size ((jget (this).gameLayerDraggedList))) >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
                readIORef ((jget draggableGameLayer)).isDraggable >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    (RectangleCollisionUtil.isInside ((jget (this).rectangleCollisionUtil)) (jio (CollidableDestroyableDamageableLayer.getXP ((jget draggableGameLayer)))) (jio (CollidableDestroyableDamageableLayer.getYP ((jget draggableGameLayer)))) (jio (CollidableDestroyableDamageableLayer.getX2 ((jget draggableGameLayer)))) (jio (CollidableDestroyableDamageableLayer.getY2 ((jget draggableGameLayer)))) (jio (GPoint.getX point)) (jio (GPoint.getY point))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        jset ((jget draggableGameLayer)).isDropped (False)
                        jset ((jget draggableGameLayer)).isDragged (True)
                        Control.Monad.void (BasicArrayList.add ((jget (this).gameLayerDraggedList)) (jget draggableGameLayer))
        pure ()


released :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
released object_ a1 = jmethod object_ "released" (\() -> (released_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

released_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
released_super object_ a1 = (released_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

released_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
released_impl this ev = do
        Control.Exception.handle (\(e :: JavaException) -> do
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).commonStrings)).eXCEPTION_LABEL))
            hoisted_N68360 <- (StringUtil.getInstance)
            hoisted_N68378 <- (MotionGestureEvent.getMotionGesture ev)
            hoisted_N68353 <- (StringUtil.toString hoisted_N68360 (hoisted_N68378))
            Control.Monad.void (StringMaker.append stringBuffer (hoisted_N68353))
            hoisted_N68422 <- (StringMaker.toString stringBuffer)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (hoisted_N68422) this "release" e)
            ) $ do
            size <- (BasicArrayList.size ((jget (this).gameLayerDraggedList)))
            draggableGameLayer <- newIORef =<< jpure (javaNull)
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                hoisted_N68045 <- (BasicArrayList.get ((jget (this).gameLayerDraggedList)) index)
                jset draggableGameLayer ((javaCast hoisted_N68045 :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer))
                jset ((jget draggableGameLayer)).isDragged (False)
                jset ((jget draggableGameLayer)).isDropped (True)
            Control.Monad.void (BasicArrayList.clear ((jget (this).gameLayerDraggedList)))
        pure ()


onMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent object_ a1 = jmethod object_ "onMotionGestureEvent" (\() -> (onMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener))) () a1

onMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_super object_ a1 = (onMotionGestureEvent_impl (javaCast object_ :: GDGameMotionGestureListener)) a1

onMotionGestureEvent_impl :: GDGameMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_impl this ev = do
        Control.Exception.handle (\(e :: JavaException) -> do
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).commonStrings)).eXCEPTION_LABEL))
            hoisted_N68867 <- (StringUtil.getInstance)
            hoisted_N68885 <- (MotionGestureEvent.getMotionGesture ev)
            hoisted_N68860 <- (StringUtil.toString hoisted_N68867 (hoisted_N68885))
            Control.Monad.void (StringMaker.append stringBuffer (hoisted_N68860))
            hoisted_N68929 <- (StringMaker.toString stringBuffer)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (hoisted_N68929) this "onMotionGestureEvent" e)
            ) $ do
            motionGestureInput <- (MotionGestureEvent.getMotionGesture ev)
            if (motionGestureInput == (jget ((jio (TouchMotionGestureFactory.getInstance))).pRESSED)) then do
                Control.Monad.void (GDGameMotionGestureListener.onPressedMotionGestureEvent this ev)
            else when (motionGestureInput == (jget ((jio (TouchMotionGestureFactory.getInstance))).rELEASED)) $ do
                Control.Monad.void (GDGameMotionGestureListener.released this ev)
        pure ()


