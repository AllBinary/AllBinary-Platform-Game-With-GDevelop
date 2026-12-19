{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package org.allbinary.game.layout
module GDNodeUtil where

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
import qualified GDNode -- same package or java.lang
import qualified GDNodes -- same package or java.lang
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data GDNodeUtil = GDNodeUtil
    { header_ :: JavaHeader
    , nULL_GDNODE :: IORef (GDNode.GDNode)
    , gdNodesList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDNodeUtil where
    javaNull = javaNullRecord "GDNodeUtil"

instance JavaEquals GDNodeUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDNodeUtil where
    (==) = jrecordEquals

instance JavaObjectClass GDNodeUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDNodeUtil"

instance (a ~ (GDNode.GDNode)) => JavaFieldOf.JFieldOf "nULL_GDNODE" GDNodeUtil a where
    jfieldOf object = object.nULL_GDNODE

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "gdNodesList" GDNodeUtil a where
    jfieldOf object = object.gdNodesList

instance_ :: GDNodeUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDNodeUtil
newRecord_ = do
    header_ <- newJavaHeader
    nULL_GDNODE <- newIORef javaNull
    gdNodesList <- newIORef javaNull
    let this = GDNodeUtil header_ nULL_GDNODE gdNodesList
    jregisterLevel header_ this
    jregisterMethod header_ "getOrCreateInstance" (\() -> getOrCreateInstance_impl this)
    pure this

initFields_ :: GDNodeUtil -> IO ()
initFields_ this = do
    jset this.nULL_GDNODE =<< (GDNode.new_1 ((-2147483648) :: Int))
    jset this.gdNodesList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_ :: IO GDNodeUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDNodeUtil -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDNodeUtil)
getInstance = do
        jpure (GDNodeUtil.instance_)


getOrCreateInstance :: (JavaObjectClass this_) => this_ -> Int -> IO (GDNodes.GDNodes)
getOrCreateInstance object_ a1 = jmethod object_ "getOrCreateInstance" (\() -> (getOrCreateInstance_impl (javaCast object_ :: GDNodeUtil))) () a1

getOrCreateInstance_super :: (JavaObjectClass this_) => this_ -> Int -> IO (GDNodes.GDNodes)
getOrCreateInstance_super object_ a1 = (getOrCreateInstance_impl (javaCast object_ :: GDNodeUtil)) a1

getOrCreateInstance_impl :: GDNodeUtil -> Int -> IO (GDNodes.GDNodes)
getOrCreateInstance_impl this index = do
        fix $ \loop -> pure () >>= \() -> when (index > ((jio (BasicArrayList.size ((jget (this).gdNodesList)))) - 1)) $ javaIteration (loop) $ do
            Control.Monad.void (BasicArrayList.add ((jget (this).gdNodesList)) (jio (GDNodes.new_)))
        jpure ((javaCast (jio (BasicArrayList.get ((jget (this).gdNodesList)) index)) :: GDNodes.GDNodes))


