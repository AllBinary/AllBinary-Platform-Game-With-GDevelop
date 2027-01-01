{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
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
-- package org.allbinary.game.layer.behavior
module GDBehaviorUtil where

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
import qualified DraggableBehavior -- same package or java.lang
import qualified PathFindingBehavior -- same package or java.lang
import qualified GDBehavior -- same package or java.lang

default (Int, Int64, Double)

data GDBehaviorUtil = GDBehaviorUtil
    { header_ :: JavaHeader
    , pATHFINDING_BEHAVIOR_INDEX :: IORef (Int)
    , dRAGGABLE_BEHAVIOR_INDEX :: IORef (Int)
    , pHYSICS2_BEHAVIOR_INDEX :: IORef (Int)
    , tOPDOWNMOVEMENT_BEHAVIOR_INDEX :: IORef (Int)
    , sPRITEPROJECTION_BEHAVIOR_INDEX :: IORef (Int)
    , mAX :: IORef (Int)
    }

instance JavaNull GDBehaviorUtil where
    javaNull = javaNullRecord "GDBehaviorUtil"

instance JavaEquals GDBehaviorUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDBehaviorUtil where
    (==) = jrecordEquals

instance JavaObjectClass GDBehaviorUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.behavior.GDBehaviorUtil"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "pATHFINDING_BEHAVIOR_INDEX" GDBehaviorUtil a where
    jfieldOf object = object.pATHFINDING_BEHAVIOR_INDEX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dRAGGABLE_BEHAVIOR_INDEX" GDBehaviorUtil a where
    jfieldOf object = object.dRAGGABLE_BEHAVIOR_INDEX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "pHYSICS2_BEHAVIOR_INDEX" GDBehaviorUtil a where
    jfieldOf object = object.pHYSICS2_BEHAVIOR_INDEX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "tOPDOWNMOVEMENT_BEHAVIOR_INDEX" GDBehaviorUtil a where
    jfieldOf object = object.tOPDOWNMOVEMENT_BEHAVIOR_INDEX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sPRITEPROJECTION_BEHAVIOR_INDEX" GDBehaviorUtil a where
    jfieldOf object = object.sPRITEPROJECTION_BEHAVIOR_INDEX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "mAX" GDBehaviorUtil a where
    jfieldOf object = object.mAX

instance_ :: GDBehaviorUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDBehaviorUtil
newRecord_ = do
    header_ <- newJavaHeader
    pATHFINDING_BEHAVIOR_INDEX <- newIORef 0
    dRAGGABLE_BEHAVIOR_INDEX <- newIORef 0
    pHYSICS2_BEHAVIOR_INDEX <- newIORef 0
    tOPDOWNMOVEMENT_BEHAVIOR_INDEX <- newIORef 0
    sPRITEPROJECTION_BEHAVIOR_INDEX <- newIORef 0
    mAX <- newIORef 0
    let this = GDBehaviorUtil header_ pATHFINDING_BEHAVIOR_INDEX dRAGGABLE_BEHAVIOR_INDEX pHYSICS2_BEHAVIOR_INDEX tOPDOWNMOVEMENT_BEHAVIOR_INDEX sPRITEPROJECTION_BEHAVIOR_INDEX mAX
    jregisterLevel header_ this
    jregisterMethod header_ "getInstance_1" (\() -> getInstance_j1_impl this)
    pure this

initFields_ :: GDBehaviorUtil -> IO ()
initFields_ this = do
    jset this.pATHFINDING_BEHAVIOR_INDEX (0)
    jset this.dRAGGABLE_BEHAVIOR_INDEX (1)
    jset this.pHYSICS2_BEHAVIOR_INDEX (2)
    jset this.tOPDOWNMOVEMENT_BEHAVIOR_INDEX ((jint ((jget (this).pHYSICS2_BEHAVIOR_INDEX) + 1)))
    jset this.sPRITEPROJECTION_BEHAVIOR_INDEX ((jint ((jget (this).tOPDOWNMOVEMENT_BEHAVIOR_INDEX) + 1)))
    jset this.mAX ((jint ((jget (this).sPRITEPROJECTION_BEHAVIOR_INDEX) + 1)))
    pure ()

new_ :: IO GDBehaviorUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDBehaviorUtil -> IO ()
init_ this = do
    initFields_ this


getInstance_j0 :: IO (GDBehaviorUtil)
getInstance_j0 = do
        jpure (GDBehaviorUtil.instance_)


getInstance_j1 :: (JavaObjectClass this_) => this_ -> Int -> IO (GDBehavior.GDBehavior)
getInstance_j1 object_ a1 = jmethod object_ "getInstance_1" (\() -> (getInstance_j1_impl (javaCast object_ :: GDBehaviorUtil))) () a1

getInstance_j1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (GDBehavior.GDBehavior)
getInstance_j1_super object_ a1 = (getInstance_j1_impl (javaCast object_ :: GDBehaviorUtil)) a1

getInstance_j1_impl :: GDBehaviorUtil -> Int -> IO (GDBehavior.GDBehavior)
getInstance_j1_impl this !index = do
    javaCatchReturn $ do
        if (index == (jget (this).pATHFINDING_BEHAVIOR_INDEX)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDBehavior.GDBehavior) (PathFindingBehavior.getInstance))
        else if (index == (jget (this).dRAGGABLE_BEHAVIOR_INDEX)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDBehavior.GDBehavior) (DraggableBehavior.getInstance))
        else do
            javaThrow ((JavaException "RuntimeException" ""))

-- The Java overloads of getInstance by their parameter count
class JArity_GDBehaviorUtil_getInstance f_ where
    getInstance :: f_
instance (r_ ~ (GDBehaviorUtil)) => JArity_GDBehaviorUtil_getInstance (IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, a1 ~ (Int), r_ ~ (GDBehavior.GDBehavior)) => JArity_GDBehaviorUtil_getInstance (this_ -> a1 -> IO r_) where
    getInstance = getInstance_j1


