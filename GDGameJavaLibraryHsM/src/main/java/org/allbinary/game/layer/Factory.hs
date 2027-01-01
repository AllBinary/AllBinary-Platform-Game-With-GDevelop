{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module Factory where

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
import qualified GDSkeletalSprite -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data Factory = Factory
    { header_ :: JavaHeader
    }

instance JavaNull Factory where
    javaNull = javaNullRecord "Factory"

instance JavaEquals Factory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Factory where
    (==) = jrecordEquals

instance JavaObjectClass Factory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.Factory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Factory
newRecord_ = do
    header_ <- newJavaHeader
    let this = Factory header_
    jregisterLevel header_ this
    jregisterMethod header_ "create" (\() -> create_impl this)
    pure this

initFields_ :: Factory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO Factory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Factory -> IO ()
init_ this = do
    initFields_ this


-- throws Exception
create :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GDSkeletalSprite.GDSkeletalSprite)
create object_ a1 a2 = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: Factory))) () a1 a2

create_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (GDSkeletalSprite.GDSkeletalSprite)
create_super object_ a1 a2 = (create_impl (javaCast object_ :: Factory)) a1 a2

create_impl :: Factory -> Int -> Int -> IO (GDSkeletalSprite.GDSkeletalSprite)
create_impl this !width !height = do
        jpure (GDSkeletalSprite.eMPTY)


