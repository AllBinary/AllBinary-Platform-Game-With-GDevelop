{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Response where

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
import qualified ByteArrayOutputStream -- java.io.ByteArrayOutputStream
import qualified InputStream -- java.io.InputStream
import qualified OutputStream -- java.io.OutputStream
import qualified HttpURLConnection -- java.net.HttpURLConnection
import qualified URL -- java.net.URL
import qualified ArrayList -- java.util.ArrayList
import qualified ArrayDeque -- java.util.ArrayDeque
import qualified HashMap -- java.util.HashMap
import qualified Iterator -- java.util.Iterator
import qualified HashSet -- java.util.HashSet
import qualified Random -- java.util.Random
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified ConcurrentLinkedQueue -- java.util.concurrent.ConcurrentLinkedQueue
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDStrokeSurface -- org.allbinary.game.layer.GDStrokeSurface
import qualified GDLightMap -- org.allbinary.game.layer.GDLightMap
import qualified GDRichText -- org.allbinary.game.layer.GDRichText
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified GDViewControl -- org.allbinary.game.layer.GDViewControl
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage
import qualified GDButtonEffect -- org.allbinary.game.layer.GDButtonEffect
import qualified GDBitmapText -- org.allbinary.game.layer.GDBitmapText
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDPointer -- org.allbinary.game.layout.GDPointer
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener

default (Int, Int64, Double)

data Response = Response
    { header_ :: JavaHeader
    , generation :: IORef (Int)
    , destination :: IORef (String)
    , body :: IORef (String)
    , continuation :: IORef (JavaArray (GDNode.GDNode))
    }

instance JavaNull Response where
    javaNull = javaNullRecord "Response"

instance JavaEquals Response where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Response where
    (==) = jrecordEquals

instance JavaObjectClass Response where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Response"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "generation" Response a where
    jfieldOf object = object.generation

instance (a ~ (String)) => JavaFieldOf.JFieldOf "destination" Response a where
    jfieldOf object = object.destination

instance (a ~ (String)) => JavaFieldOf.JFieldOf "body" Response a where
    jfieldOf object = object.body

instance (a ~ (JavaArray (GDNode.GDNode))) => JavaFieldOf.JFieldOf "continuation" Response a where
    jfieldOf object = object.continuation

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Response
newRecord_ = do
    header_ <- newJavaHeader
    generation <- newIORef 0
    destination <- newIORef ""
    body <- newIORef ""
    continuation <- newIORef javaNull
    let this = Response header_ generation destination body continuation
    jregisterLevel header_ this
    pure this

initFields_ :: Response -> IO ()
initFields_ this = do
    pure ()

new_4 :: Int -> String -> String -> JavaArray (GDNode.GDNode) -> IO Response
new_4 generation destination body continuation = do
    this <- newRecord_
    init_4 this generation destination body continuation
    pure this

init_4 :: Response -> Int -> String -> String -> JavaArray (GDNode.GDNode) -> IO ()
init_4 this generation destination body continuation = do
        initFields_ this
        jset (this).continuation (continuation)
        jset (this).generation (generation)
        jset (this).destination (jforceString (destination))
        jset (this).body (jforceString (body))
        pure ()


