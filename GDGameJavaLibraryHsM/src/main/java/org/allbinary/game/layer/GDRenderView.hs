{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDRenderView where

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
import qualified AllBinaryGameLayerManager -- same package or java.lang
import qualified GDCameraProjection -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDProjectEditor -- org.allbinary.game.canvas.GDProjectEditor

default (Int, Int64, Double)

data GDRenderView = GDRenderView
    { header_ :: JavaHeader
    , layers :: IORef (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
    , left :: IORef (Int)
    , top :: IORef (Int)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , excluded :: IORef (String)
    , projectPart :: IORef (String)
    }

instance JavaNull GDRenderView where
    javaNull = javaNullRecord "GDRenderView"

instance JavaEquals GDRenderView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDRenderView where
    (==) = jrecordEquals

instance JavaObjectClass GDRenderView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDRenderView"

instance (a ~ (AllBinaryGameLayerManager.AllBinaryGameLayerManager)) => JavaFieldOf.JFieldOf "layers" GDRenderView a where
    jfieldOf object = object.layers

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "left" GDRenderView a where
    jfieldOf object = object.left

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "top" GDRenderView a where
    jfieldOf object = object.top

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDRenderView a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDRenderView a where
    jfieldOf object = object.height

instance (a ~ (String)) => JavaFieldOf.JFieldOf "excluded" GDRenderView a where
    jfieldOf object = object.excluded

instance (a ~ (String)) => JavaFieldOf.JFieldOf "projectPart" GDRenderView a where
    jfieldOf object = object.projectPart

eMPTY :: GDRenderView
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDRenderView
newRecord_ = do
    header_ <- newJavaHeader
    layers <- newIORef javaNull
    left <- newIORef 0
    top <- newIORef 0
    width <- newIORef 0
    height <- newIORef 0
    excluded <- newIORef ""
    projectPart <- newIORef ""
    let this = GDRenderView header_ layers left top width height excluded projectPart
    jregisterLevel header_ this
    jregisterMethod header_ "showProject" (\() -> showProject_impl this)
    jregisterMethod header_ "capture" (\() -> capture_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDRenderView -> IO ()
initFields_ this = do
    jset this.layers =<< (AllBinaryGameLayerManager.getNullInstance)
    jset this.excluded ("")
    jset this.projectPart ("")
    pure ()

new_ :: IO GDRenderView
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDRenderView -> IO ()
init_ this = do
    initFields_ this


showProject :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (())
showProject object_ a1 a2 a3 = jmethod object_ "showProject" (\() -> (showProject_impl (javaCast object_ :: GDRenderView))) () a1 a2 a3

showProject_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (())
showProject_super object_ a1 a2 a3 = (showProject_impl (javaCast object_ :: GDRenderView)) a1 a2 a3

showProject_impl :: GDRenderView -> String -> Int -> Int -> IO (())
showProject_impl this !part !width !height = do
        jset (this).width (width)
        jset (this).height (height)
        jset (this).projectPart (jforceString (part))
        pure ()


capture :: (JavaObjectClass this_) => this_ -> AllBinaryGameLayerManager.AllBinaryGameLayerManager -> Int -> Int -> Int -> Int -> String -> IO (())
capture object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "capture" (\() -> (capture_impl (javaCast object_ :: GDRenderView))) () a1 a2 a3 a4 a5 a6

capture_super :: (JavaObjectClass this_) => this_ -> AllBinaryGameLayerManager.AllBinaryGameLayerManager -> Int -> Int -> Int -> Int -> String -> IO (())
capture_super object_ a1 a2 a3 a4 a5 a6 = (capture_impl (javaCast object_ :: GDRenderView)) a1 a2 a3 a4 a5 a6

capture_impl :: GDRenderView -> AllBinaryGameLayerManager.AllBinaryGameLayerManager -> Int -> Int -> Int -> Int -> String -> IO (())
capture_impl this layers !left !top !width !height !excluded = do
        jset (this).layers (layers)
        jset (this).left (left)
        jset (this).top (top)
        jset (this).width (width)
        jset (this).height (height)
        jset (this).excluded (jforceString (excluded))
        pure ()


-- throws Exception
paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (Bool)
paint object_ a1 a2 a3 a4 a5 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDRenderView))) () a1 a2 a3 a4 a5

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (Bool)
paint_super object_ a1 a2 a3 a4 a5 = (paint_impl (javaCast object_ :: GDRenderView)) a1 a2 a3 a4 a5

paint_impl :: GDRenderView -> Graphics.Graphics -> Int -> Int -> Int -> Int -> IO (Bool)
paint_impl this graphics !x !y !width !height = do
    javaCatchReturn $ do
        when ((Prelude.length (jget (this).projectPart)) > 0) $ do
            color <- (Graphics.getColor graphics)
            Control.Monad.void (GDProjectEditor.paintPart ((jio (GDProjectEditor.getInstance))) graphics (jget (this).projectPart) x y (jget (this).width) (jget (this).height))
            Control.Monad.void (Graphics.setColor_j1 graphics color)
            javaReturn (True :: Bool)
        when (((((jget (this).width) <= 0) || ((jget (this).height) <= 0)) || (width <= 0)) || (height <= 0)) $ do
            javaReturn (False :: Bool)
        clipX <- (Graphics.getClipX graphics)
        clipY <- (Graphics.getClipY graphics)
        clipW <- (Graphics.getClipWidth graphics)
        clipH <- (Graphics.getClipHeight graphics)
        when ((((x >= (jint (clipX + clipW))) || (y >= (jint (clipY + clipH)))) || ((jint (x + width)) <= clipX)) || ((jint (y + height)) <= clipY)) $ do
            javaReturn (True :: Bool)
        projection <- (GDCameraProjection.getInstance)
        saved <- (GDCameraProjection.clipViewport projection graphics x y width height)
        mapped <- newIORef =<< jpure (False :: Bool)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            readIORef mapped >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDCameraProjection.transform projection graphics (1.0))
            Control.Monad.void (GDCameraProjection.restoreViewport projection graphics saved clipX clipY clipW clipH)
            ) $ do
            assignedValue <- (GDCameraProjection.viewport projection graphics x y ((Prelude.fromIntegral width) / ((Prelude.fromIntegral (jget (this).width)))) ((Prelude.fromIntegral height) / ((Prelude.fromIntegral (jget (this).height)))))
            jset mapped (assignedValue)
            readIORef mapped >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                javaReturn (False :: Bool)
            forM_ [(jint ((jio (AllBinaryGameLayerManager.getSize ((jget (this).layers)))) - 1)), (jint ((jio (AllBinaryGameLayerManager.getSize ((jget (this).layers)))) - 1)) + (-1) .. 0] $ \i -> javaIteration (pure ()) $ do
                when (Prelude.not ((javaInstanceOf (jio (AllBinaryGameLayerManager.getLayerAt ((jget (this).layers)) i)) "GDGameLayer"))) $ do
                    throwIO JavaContinue
                hoisted_N67914 <- (AllBinaryGameLayerManager.getLayerAt ((jget (this).layers)) i)
                item <- jpure ((javaCast hoisted_N67914 :: GDGameLayer.GDGameLayer))
                when ((((Prelude.not (jio (GDGameLayer.isVisible item))) || (jio (GDGameLayer.isDestroyed item))) || ((jget (item).renderView) /= GDRenderView.eMPTY)) || ((jget (this).excluded) == (jget ((jget (item).gdObject)).name))) $ do
                    throwIO JavaContinue
                Control.Monad.void (GDGameLayer.paintView item graphics (jget (this).left) (jget (this).top) True)
        jpure (True)


