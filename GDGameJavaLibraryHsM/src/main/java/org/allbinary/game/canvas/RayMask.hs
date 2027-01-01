{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module RayMask where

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
import qualified Array -- java.lang.reflect.Array
import qualified Field -- java.lang.reflect.Field
import qualified Modifier -- java.lang.reflect.Modifier
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified HashMap -- java.util.HashMap
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified Map -- java.util.Map
import qualified ArrayList -- java.util.ArrayList
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDMarchingField -- org.allbinary.game.layer.GDMarchingField
import qualified GDRectanglePath -- org.allbinary.game.layer.GDRectanglePath
import qualified GDStrokeSurface -- org.allbinary.game.layer.GDStrokeSurface
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage
import qualified Image -- javax.microedition.lcdui.Image
import qualified GDRenderView -- org.allbinary.game.layer.GDRenderView
import qualified GDChatBubble -- org.allbinary.game.layer.GDChatBubble
import qualified GDRichText -- org.allbinary.game.layer.GDRichText
import qualified GDPrimitiveDrawing -- org.allbinary.game.layer.GDPrimitiveDrawing
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDScreenshot -- org.allbinary.game.layout.GDScreenshot
import qualified GDPointer -- org.allbinary.game.layout.GDPointer
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified TouchScreenFactory -- org.allbinary.input.motion.button.TouchScreenFactory
import qualified TouchScreenTypesFactory -- org.allbinary.input.motion.button.TouchScreenTypesFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject

default (Int, Int64, Double)

data RayMask = RayMask
    { header_ :: JavaHeader
    , name :: IORef (String)
    , animation :: IORef (Int)
    , polygons :: IORef (JavaArray (JavaArray (Double)))
    }

instance JavaNull RayMask where
    javaNull = javaNullRecord "RayMask"

instance JavaEquals RayMask where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq RayMask where
    (==) = jrecordEquals

instance JavaObjectClass RayMask where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.RayMask"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" RayMask a where
    jfieldOf object = object.name

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "animation" RayMask a where
    jfieldOf object = object.animation

instance (a ~ (JavaArray (JavaArray (Double)))) => JavaFieldOf.JFieldOf "polygons" RayMask a where
    jfieldOf object = object.polygons

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO RayMask
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    animation <- newIORef 0
    polygons <- newIORef javaNull
    let this = RayMask header_ name animation polygons
    jregisterLevel header_ this
    pure this

initFields_ :: RayMask -> IO ()
initFields_ this = do
    pure ()

new_3 :: String -> Int -> JavaArray (JavaArray (Double)) -> IO RayMask
new_3 name animation polygons = do
    this <- newRecord_
    init_3 this name animation polygons
    pure this

init_3 :: RayMask -> String -> Int -> JavaArray (JavaArray (Double)) -> IO ()
init_3 this name animation polygons = do
        initFields_ this
        jset (this).name (jforceString (name))
        jset (this).animation (animation)
        jset (this).polygons (polygons)
        pure ()


