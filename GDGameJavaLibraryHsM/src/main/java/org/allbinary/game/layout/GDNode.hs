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
-- package org.allbinary.game.layout
module GDNode where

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
import qualified GDNodeStatsFactory -- same package or java.lang
import qualified BaseGDNodeStats -- same package or java.lang
import qualified Runnable -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified NullRunnable -- org.allbinary.thread.NullRunnable

default (Int, Int64, Double)

data GDNode = GDNode
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , nodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)
    , currentRunnable :: IORef (Runnable.Runnable)
    , matchedForElse :: IORef (Bool)
    , name :: IORef (Int)
    }

instance JavaNull GDNode where
    javaNull = javaNullRecord "GDNode"

instance JavaEquals GDNode where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDNode where
    (==) = jrecordEquals

instance JavaObjectClass GDNode where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDNode"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDNode a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" GDNode a where
    jfieldOf object = object.commonStrings

instance (a ~ (BaseGDNodeStats.BaseGDNodeStats)) => JavaFieldOf.JFieldOf "nodeStatsFactory" GDNode a where
    jfieldOf object = object.nodeStatsFactory

instance (a ~ (Runnable.Runnable)) => JavaFieldOf.JFieldOf "currentRunnable" GDNode a where
    jfieldOf object = object.currentRunnable

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "matchedForElse" GDNode a where
    jfieldOf object = object.matchedForElse

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "name" GDNode a where
    jfieldOf object = object.name

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDNode
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    nodeStatsFactory <- newIORef javaNull
    currentRunnable <- newIORef javaNull
    matchedForElse <- newIORef False
    name <- newIORef 0
    let this = GDNode header_ logUtil commonStrings nodeStatsFactory currentRunnable matchedForElse name
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "processExtensionParams" (\() -> processExtensionParams_impl this)
    jregisterMethod header_ "processStats" (\() -> processStats_impl this)
    jregisterMethod header_ "processStatsE" (\() -> processStatsE_impl this)
    jregisterMethod header_ "processReleased" (\() -> processReleased_j0_impl this)
    jregisterMethod header_ "processReleasedStats" (\() -> processReleasedStats_j0_impl this)
    jregisterMethod header_ "processGameKey" (\() -> processGameKey_impl this)
    jregisterMethod header_ "processReleased_1_overload1" (\() -> processReleased_j1_overload1_impl this)
    jregisterMethod header_ "processKeyAsInteger" (\() -> processKeyAsInteger_impl this)
    jregisterMethod header_ "processReleased_1_overload2" (\() -> processReleased_j1_overload2_impl this)
    jregisterMethod header_ "processMotion" (\() -> processMotion_impl this)
    jregisterMethod header_ "processScrolling" (\() -> processScrolling_impl this)
    jregisterMethod header_ "processMotionStats" (\() -> processMotionStats_impl this)
    jregisterMethod header_ "processIndex" (\() -> processIndex_impl this)
    jregisterMethod header_ "processIndexStats" (\() -> processIndexStats_impl this)
    jregisterMethod header_ "processEnd" (\() -> processEnd_impl this)
    jregisterMethod header_ "processIndexEnd" (\() -> processIndexEnd_impl this)
    jregisterMethod header_ "processEndStats" (\() -> processEndStats_impl this)
    jregisterMethod header_ "processCreate" (\() -> processCreate_impl this)
    jregisterMethod header_ "processCreateWithGDObject" (\() -> processCreateWithGDObject_impl this)
    jregisterMethod header_ "processCreateByName" (\() -> processCreateByName_impl this)
    jregisterMethod header_ "processCreateGD" (\() -> processCreateGD_impl this)
    jregisterMethod header_ "processCreateStats" (\() -> processCreateStats_impl this)
    jregisterMethod header_ "processReleasedStats_1" (\() -> processReleasedStats_j1_impl this)
    jregisterMethod header_ "processGD" (\() -> processGD_impl this)
    jregisterMethod header_ "processGDStats" (\() -> processGDStats_impl this)
    jregisterMethod header_ "processGDGameLayer" (\() -> processGDGameLayer_impl this)
    jregisterMethod header_ "processGDObject" (\() -> processGDObject_impl this)
    jregisterMethod header_ "processSub" (\() -> processSub_impl this)
    jregisterMethod header_ "processMotionSub" (\() -> processMotionSub_impl this)
    jregisterMethod header_ "processArraySub" (\() -> processArraySub_impl this)
    jregisterMethod header_ "processC" (\() -> processC_impl this)
    jregisterMethod header_ "getReturnValue" (\() -> getReturnValue_impl this)
    jregisterMethod header_ "getName" (\() -> getName_impl this)
    pure this

initFields_ :: GDNode -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.nodeStatsFactory =<< (GDNodeStatsFactory.getInstance)
    jset this.currentRunnable =<< (fmap (\value_ -> javaCast value_ :: Runnable.Runnable) (NullRunnable.getInstance))
    pure ()

new_1 :: Int -> IO GDNode
new_1 name = do
    this <- newRecord_
    init_1 this name
    pure this

init_1 :: GDNode -> Int -> IO ()
init_1 this name = do
        initFields_ this
        jset (this).name (name)
        Control.Monad.void (GDNode.init this)
        pure ()


init :: (JavaObjectClass this_) => this_ -> IO (())
init object_ = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: GDNode))) ()

init_super :: (JavaObjectClass this_) => this_ -> IO (())
init_super object_ = (init_impl (javaCast object_ :: GDNode))

init_impl :: GDNode -> IO (())
init_impl this = do
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDNode))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDNode))

reset_impl :: GDNode -> IO (())
reset_impl this = do
        assignedValue <- (fmap (\value_ -> javaCast value_ :: Runnable.Runnable) (NullRunnable.getInstance))
        jset (this).currentRunnable (assignedValue)
        pure ()


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> IO (Bool)
process object_ = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: GDNode))) ()

process_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
process_super object_ = (process_impl (javaCast object_ :: GDNode))

process_impl :: GDNode -> IO (Bool)
process_impl this = do
        jpure (True)


processExtensionParams :: (JavaObjectClass this_) => this_ -> JavaArray (Any.Any) -> JavaArray (Int) -> JavaArray (Int64) -> JavaArray (Float) -> IO (Bool)
processExtensionParams object_ a1 a2 a3 a4 = jmethod object_ "processExtensionParams" (\() -> (processExtensionParams_impl (javaCast object_ :: GDNode))) () a1 a2 a3 a4

processExtensionParams_super :: (JavaObjectClass this_) => this_ -> JavaArray (Any.Any) -> JavaArray (Int) -> JavaArray (Int64) -> JavaArray (Float) -> IO (Bool)
processExtensionParams_super object_ a1 a2 a3 a4 = (processExtensionParams_impl (javaCast object_ :: GDNode)) a1 a2 a3 a4

processExtensionParams_impl :: GDNode -> JavaArray (Any.Any) -> JavaArray (Int) -> JavaArray (Int64) -> JavaArray (Float) -> IO (Bool)
processExtensionParams_impl this objecArray intArray longArray floatArray = do
        jpure (True)


processStats :: (JavaObjectClass this_) => this_ -> IO (())
processStats object_ = jmethod object_ "processStats" (\() -> (processStats_impl (javaCast object_ :: GDNode))) ()

processStats_super :: (JavaObjectClass this_) => this_ -> IO (())
processStats_super object_ = (processStats_impl (javaCast object_ :: GDNode))

processStats_impl :: GDNode -> IO (())
processStats_impl this = do
        Control.Monad.void (BaseGDNodeStats.push ((jget (this).nodeStatsFactory)) 2 (jget (this).name))
        pure ()


processStatsE :: (JavaObjectClass this_) => this_ -> IO (())
processStatsE object_ = jmethod object_ "processStatsE" (\() -> (processStatsE_impl (javaCast object_ :: GDNode))) ()

processStatsE_super :: (JavaObjectClass this_) => this_ -> IO (())
processStatsE_super object_ = (processStatsE_impl (javaCast object_ :: GDNode))

processStatsE_impl :: GDNode -> IO (())
processStatsE_impl this = do
        Control.Monad.void (BaseGDNodeStats.push ((jget (this).nodeStatsFactory)) 3 (jget (this).name))
        pure ()


-- throws Exception
processReleased_j0 :: (JavaObjectClass this_) => this_ -> IO (Bool)
processReleased_j0 object_ = jmethod object_ "processReleased" (\() -> (processReleased_j0_impl (javaCast object_ :: GDNode))) ()

processReleased_j0_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
processReleased_j0_super object_ = (processReleased_j0_impl (javaCast object_ :: GDNode))

processReleased_j0_impl :: GDNode -> IO (Bool)
processReleased_j0_impl this = do
        Control.Monad.void (GDNode.processReleasedStats_j0 this)
        jpure (True)


processReleasedStats_j0 :: (JavaObjectClass this_) => this_ -> IO (())
processReleasedStats_j0 object_ = jmethod object_ "processReleasedStats" (\() -> (processReleasedStats_j0_impl (javaCast object_ :: GDNode))) ()

processReleasedStats_j0_super :: (JavaObjectClass this_) => this_ -> IO (())
processReleasedStats_j0_super object_ = (processReleasedStats_j0_impl (javaCast object_ :: GDNode))

processReleasedStats_j0_impl :: GDNode -> IO (())
processReleasedStats_j0_impl this = do
        Control.Monad.void (BaseGDNodeStats.push ((jget (this).nodeStatsFactory)) 4 (jget (this).name))
        pure ()


-- throws Exception
processGameKey :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (Bool)
processGameKey object_ a1 = jmethod object_ "processGameKey" (\() -> (processGameKey_impl (javaCast object_ :: GDNode))) () a1

processGameKey_super :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (Bool)
processGameKey_super object_ a1 = (processGameKey_impl (javaCast object_ :: GDNode)) a1

processGameKey_impl :: GDNode -> GameKeyEvent.GameKeyEvent -> IO (Bool)
processGameKey_impl this gameKeyEvent = do
        jpure (False)


-- Java overloads of processReleased: calls the overload for the types of the arguments
processReleased_j1 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Bool)
processReleased_j1 this a1
    | joverloadExact a1 (javaNull :: GameKeyEvent.GameKeyEvent) = processReleased_j1_overload1 this (javaCast a1 :: GameKeyEvent.GameKeyEvent)
    | joverloadExact a1 (javaNull :: Int) = processReleased_j1_overload2 this (javaCast a1 :: Int)
    | joverloadMatches a1 (javaNull :: GameKeyEvent.GameKeyEvent) = processReleased_j1_overload1 this (javaCast a1 :: GameKeyEvent.GameKeyEvent)
    | joverloadMatches a1 (javaNull :: Int) = processReleased_j1_overload2 this (javaCast a1 :: Int)
    | otherwise = processReleased_j1_overload2 this (javaCast a1 :: Int)

-- throws Exception
processReleased_j1_overload1 :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (Bool)
processReleased_j1_overload1 object_ a1 = jmethod object_ "processReleased_1_overload1" (\() -> (processReleased_j1_overload1_impl (javaCast object_ :: GDNode))) () a1

processReleased_j1_overload1_super :: (JavaObjectClass this_) => this_ -> GameKeyEvent.GameKeyEvent -> IO (Bool)
processReleased_j1_overload1_super object_ a1 = (processReleased_j1_overload1_impl (javaCast object_ :: GDNode)) a1

processReleased_j1_overload1_impl :: GDNode -> GameKeyEvent.GameKeyEvent -> IO (Bool)
processReleased_j1_overload1_impl this gameKeyEvent = do
        jpure (False)


-- throws Exception
processKeyAsInteger :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
processKeyAsInteger object_ a1 = jmethod object_ "processKeyAsInteger" (\() -> (processKeyAsInteger_impl (javaCast object_ :: GDNode))) () a1

processKeyAsInteger_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
processKeyAsInteger_super object_ a1 = (processKeyAsInteger_impl (javaCast object_ :: GDNode)) a1

processKeyAsInteger_impl :: GDNode -> Int -> IO (Bool)
processKeyAsInteger_impl this keyAsInteger = do
        jpure (False)


-- throws Exception
processReleased_j1_overload2 :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
processReleased_j1_overload2 object_ a1 = jmethod object_ "processReleased_1_overload2" (\() -> (processReleased_j1_overload2_impl (javaCast object_ :: GDNode))) () a1

processReleased_j1_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
processReleased_j1_overload2_super object_ a1 = (processReleased_j1_overload2_impl (javaCast object_ :: GDNode)) a1

processReleased_j1_overload2_impl :: GDNode -> Int -> IO (Bool)
processReleased_j1_overload2_impl this keyAsInteger = do
        jpure (False)

-- The Java overloads of processReleased by their parameter count
class JArity_GDNode_processReleased f_ where
    processReleased :: f_
instance (JavaObjectClass this_, r_ ~ (Bool)) => JArity_GDNode_processReleased (this_ -> IO r_) where
    processReleased = processReleased_j0
instance (JavaObjectClass this_, JavaObjectClass o1, r_ ~ (Bool)) => JArity_GDNode_processReleased (this_ -> o1 -> IO r_) where
    processReleased = processReleased_j1


-- throws Exception
processMotion :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> MotionGestureInput.MotionGestureInput -> IO (Bool)
processMotion object_ a1 a2 = jmethod object_ "processMotion" (\() -> (processMotion_impl (javaCast object_ :: GDNode))) () a1 a2

processMotion_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> MotionGestureInput.MotionGestureInput -> IO (Bool)
processMotion_super object_ a1 a2 = (processMotion_impl (javaCast object_ :: GDNode)) a1 a2

processMotion_impl :: GDNode -> MotionGestureEvent.MotionGestureEvent -> MotionGestureInput.MotionGestureInput -> IO (Bool)
processMotion_impl this motionGestureEvent lastMotionGestureInput = do
        jpure (False)


-- throws Exception
processScrolling :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> MotionGestureInput.MotionGestureInput -> IO (Bool)
processScrolling object_ a1 a2 = jmethod object_ "processScrolling" (\() -> (processScrolling_impl (javaCast object_ :: GDNode))) () a1 a2

processScrolling_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> MotionGestureInput.MotionGestureInput -> IO (Bool)
processScrolling_super object_ a1 a2 = (processScrolling_impl (javaCast object_ :: GDNode)) a1 a2

processScrolling_impl :: GDNode -> MotionGestureEvent.MotionGestureEvent -> MotionGestureInput.MotionGestureInput -> IO (Bool)
processScrolling_impl this motionGestureEvent lastMotionGestureInput = do
        jpure (False)


processMotionStats :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
processMotionStats object_ a1 = jmethod object_ "processMotionStats" (\() -> (processMotionStats_impl (javaCast object_ :: GDNode))) () a1

processMotionStats_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
processMotionStats_super object_ a1 = (processMotionStats_impl (javaCast object_ :: GDNode)) a1

processMotionStats_impl :: GDNode -> MotionGestureEvent.MotionGestureEvent -> IO (())
processMotionStats_impl this motionGestureEvent = do
        Control.Monad.void (BaseGDNodeStats.push ((jget (this).nodeStatsFactory)) 5 (jget (this).name))
        pure ()


-- throws Exception
processIndex :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
processIndex object_ a1 = jmethod object_ "processIndex" (\() -> (processIndex_impl (javaCast object_ :: GDNode))) () a1

processIndex_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
processIndex_super object_ a1 = (processIndex_impl (javaCast object_ :: GDNode)) a1

processIndex_impl :: GDNode -> Int -> IO (Bool)
processIndex_impl this !index = do
        jpure (False)


-- throws Exception
processIndexStats :: (JavaObjectClass this_) => this_ -> Int -> IO (())
processIndexStats object_ a1 = jmethod object_ "processIndexStats" (\() -> (processIndexStats_impl (javaCast object_ :: GDNode))) () a1

processIndexStats_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
processIndexStats_super object_ a1 = (processIndexStats_impl (javaCast object_ :: GDNode)) a1

processIndexStats_impl :: GDNode -> Int -> IO (())
processIndexStats_impl this !index = do
        Control.Monad.void (BaseGDNodeStats.push ((jget (this).nodeStatsFactory)) 6 (jget (this).name))
        pure ()


-- throws Exception
processEnd :: (JavaObjectClass this_) => this_ -> IO (())
processEnd object_ = jmethod object_ "processEnd" (\() -> (processEnd_impl (javaCast object_ :: GDNode))) ()

processEnd_super :: (JavaObjectClass this_) => this_ -> IO (())
processEnd_super object_ = (processEnd_impl (javaCast object_ :: GDNode))

processEnd_impl :: GDNode -> IO (())
processEnd_impl this = do
        pure ()


-- throws Exception
processIndexEnd :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
processIndexEnd object_ a1 a2 = jmethod object_ "processIndexEnd" (\() -> (processIndexEnd_impl (javaCast object_ :: GDNode))) () a1 a2

processIndexEnd_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
processIndexEnd_super object_ a1 a2 = (processIndexEnd_impl (javaCast object_ :: GDNode)) a1 a2

processIndexEnd_impl :: GDNode -> Int -> Int -> IO (())
processIndexEnd_impl this !index !createIndex = do
        pure ()


-- throws Exception
processEndStats :: (JavaObjectClass this_) => this_ -> IO (())
processEndStats object_ = jmethod object_ "processEndStats" (\() -> (processEndStats_impl (javaCast object_ :: GDNode))) ()

processEndStats_super :: (JavaObjectClass this_) => this_ -> IO (())
processEndStats_super object_ = (processEndStats_impl (javaCast object_ :: GDNode))

processEndStats_impl :: GDNode -> IO (())
processEndStats_impl this = do
        Control.Monad.void (BaseGDNodeStats.push ((jget (this).nodeStatsFactory)) 7 (jget (this).name))
        pure ()


-- throws Exception
processCreate :: (JavaObjectClass this_) => this_ -> IO (Bool)
processCreate object_ = jmethod object_ "processCreate" (\() -> (processCreate_impl (javaCast object_ :: GDNode))) ()

processCreate_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
processCreate_super object_ = (processCreate_impl (javaCast object_ :: GDNode))

processCreate_impl :: GDNode -> IO (Bool)
processCreate_impl this = do
        when True $ do
            javaThrow ((JavaException "RuntimeException" ""))
        jpure (True)


-- throws Exception
processCreateWithGDObject :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (Bool)
processCreateWithGDObject object_ a1 = jmethod object_ "processCreateWithGDObject" (\() -> (processCreateWithGDObject_impl (javaCast object_ :: GDNode))) () a1

processCreateWithGDObject_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (Bool)
processCreateWithGDObject_super object_ a1 = (processCreateWithGDObject_impl (javaCast object_ :: GDNode)) a1

processCreateWithGDObject_impl :: GDNode -> GDObject.GDObject -> IO (Bool)
processCreateWithGDObject_impl this gdObject = do
        when True $ do
            javaThrow ((JavaException "RuntimeException" ""))
        jpure (True)


-- throws Exception
processCreateByName :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> String -> Int -> IO (Bool)
processCreateByName object_ a1 a2 a3 = jmethod object_ "processCreateByName" (\() -> (processCreateByName_impl (javaCast object_ :: GDNode))) () a1 a2 a3

processCreateByName_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> String -> Int -> IO (Bool)
processCreateByName_super object_ a1 a2 a3 = (processCreateByName_impl (javaCast object_ :: GDNode)) a1 a2 a3

processCreateByName_impl :: GDNode -> GDObject.GDObject -> String -> Int -> IO (Bool)
processCreateByName_impl this gdObject !createString !createIndex = do
        when True $ do
            javaThrow ((JavaException "RuntimeException" ""))
        jpure (True)


-- throws Exception
processCreateGD :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
processCreateGD object_ a1 = jmethod object_ "processCreateGD" (\() -> (processCreateGD_impl (javaCast object_ :: GDNode))) () a1

processCreateGD_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
processCreateGD_super object_ a1 = (processCreateGD_impl (javaCast object_ :: GDNode)) a1

processCreateGD_impl :: GDNode -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
processCreateGD_impl this gameLayerArray = do
        when True $ do
            javaThrow ((JavaException "RuntimeException" ""))
        jpure (True)


processCreateStats :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (())
processCreateStats object_ a1 = jmethod object_ "processCreateStats" (\() -> (processCreateStats_impl (javaCast object_ :: GDNode))) () a1

processCreateStats_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (())
processCreateStats_super object_ a1 = (processCreateStats_impl (javaCast object_ :: GDNode)) a1

processCreateStats_impl :: GDNode -> GDObject.GDObject -> IO (())
processCreateStats_impl this gdObject = do
        Control.Monad.void (BaseGDNodeStats.push ((jget (this).nodeStatsFactory)) 10 (jget (this).name))
        pure ()


processReleasedStats_j1 :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (())
processReleasedStats_j1 object_ a1 = jmethod object_ "processReleasedStats_1" (\() -> (processReleasedStats_j1_impl (javaCast object_ :: GDNode))) () a1

processReleasedStats_j1_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (())
processReleasedStats_j1_super object_ a1 = (processReleasedStats_j1_impl (javaCast object_ :: GDNode)) a1

processReleasedStats_j1_impl :: GDNode -> GDObject.GDObject -> IO (())
processReleasedStats_j1_impl this gdObject = do
        Control.Monad.void (BaseGDNodeStats.push ((jget (this).nodeStatsFactory)) 11 (jget (this).name))
        pure ()

-- The Java overloads of processReleasedStats by their parameter count
class JArity_GDNode_processReleasedStats f_ where
    processReleasedStats :: f_
instance (JavaObjectClass this_, r_ ~ (())) => JArity_GDNode_processReleasedStats (this_ -> IO r_) where
    processReleasedStats = processReleasedStats_j0
instance (JavaObjectClass this_, a1 ~ (GDObject.GDObject), r_ ~ (())) => JArity_GDNode_processReleasedStats (this_ -> a1 -> IO r_) where
    processReleasedStats = processReleasedStats_j1


-- throws Exception
processGD :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
processGD object_ a1 = jmethod object_ "processGD" (\() -> (processGD_impl (javaCast object_ :: GDNode))) () a1

processGD_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
processGD_super object_ a1 = (processGD_impl (javaCast object_ :: GDNode)) a1

processGD_impl :: GDNode -> JavaArray (GDGameLayer.GDGameLayer) -> IO (Bool)
processGD_impl this gameLayerArray = do
        Control.Monad.void (GDNode.processGDStats this gameLayerArray)
        jpure (False)


processGDStats :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (())
processGDStats object_ a1 = jmethod object_ "processGDStats" (\() -> (processGDStats_impl (javaCast object_ :: GDNode))) () a1

processGDStats_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (())
processGDStats_super object_ a1 = (processGDStats_impl (javaCast object_ :: GDNode)) a1

processGDStats_impl :: GDNode -> JavaArray (GDGameLayer.GDGameLayer) -> IO (())
processGDStats_impl this gameLayerArray = do
        Control.Monad.void (BaseGDNodeStats.push ((jget (this).nodeStatsFactory)) 14 (jget (this).name))
        pure ()


processGDGameLayer :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
processGDGameLayer object_ a1 a2 a3 = jmethod object_ "processGDGameLayer" (\() -> (processGDGameLayer_impl (javaCast object_ :: GDNode))) () a1 a2 a3

processGDGameLayer_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
processGDGameLayer_super object_ a1 a2 a3 = (processGDGameLayer_impl (javaCast object_ :: GDNode)) a1 a2 a3

processGDGameLayer_impl :: GDNode -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
processGDGameLayer_impl this gameLayer !x !y = do
        javaThrow ((JavaException "RuntimeException" ""))
        pure ()


processGDObject :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Int -> Int -> IO (())
processGDObject object_ a1 a2 a3 = jmethod object_ "processGDObject" (\() -> (processGDObject_impl (javaCast object_ :: GDNode))) () a1 a2 a3

processGDObject_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> Int -> Int -> IO (())
processGDObject_super object_ a1 a2 a3 = (processGDObject_impl (javaCast object_ :: GDNode)) a1 a2 a3

processGDObject_impl :: GDNode -> GDObject.GDObject -> Int -> Int -> IO (())
processGDObject_impl this gdObject !x !y = do
        javaThrow ((JavaException "RuntimeException" ""))
        pure ()


-- throws Exception
processSub :: (JavaObjectClass this_) => this_ -> IO (())
processSub object_ = jmethod object_ "processSub" (\() -> (processSub_impl (javaCast object_ :: GDNode))) ()

processSub_super :: (JavaObjectClass this_) => this_ -> IO (())
processSub_super object_ = (processSub_impl (javaCast object_ :: GDNode))

processSub_impl :: GDNode -> IO (())
processSub_impl this = do
        javaThrow ((JavaException "RuntimeException" ""))
        pure ()


-- throws Exception
processMotionSub :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> MotionGestureInput.MotionGestureInput -> IO (())
processMotionSub object_ a1 a2 = jmethod object_ "processMotionSub" (\() -> (processMotionSub_impl (javaCast object_ :: GDNode))) () a1 a2

processMotionSub_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> MotionGestureInput.MotionGestureInput -> IO (())
processMotionSub_super object_ a1 a2 = (processMotionSub_impl (javaCast object_ :: GDNode)) a1 a2

processMotionSub_impl :: GDNode -> MotionGestureEvent.MotionGestureEvent -> MotionGestureInput.MotionGestureInput -> IO (())
processMotionSub_impl this motionGestureEvent lastMotionGestureInput = do
        javaThrow ((JavaException "RuntimeException" ""))
        pure ()


-- throws Exception
processArraySub :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (())
processArraySub object_ a1 = jmethod object_ "processArraySub" (\() -> (processArraySub_impl (javaCast object_ :: GDNode))) () a1

processArraySub_super :: (JavaObjectClass this_) => this_ -> JavaArray (GDGameLayer.GDGameLayer) -> IO (())
processArraySub_super object_ a1 = (processArraySub_impl (javaCast object_ :: GDNode)) a1

processArraySub_impl :: GDNode -> JavaArray (GDGameLayer.GDGameLayer) -> IO (())
processArraySub_impl this gameLayerArray = do
        javaThrow ((JavaException "RuntimeException" ""))
        pure ()


-- throws Exception
processC :: (JavaObjectClass this_) => this_ -> IO (Bool)
processC object_ = jmethod object_ "processC" (\() -> (processC_impl (javaCast object_ :: GDNode))) ()

processC_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
processC_super object_ = (processC_impl (javaCast object_ :: GDNode))

processC_impl :: GDNode -> IO (Bool)
processC_impl this = do
        javaThrow ((JavaException "RuntimeException" ""))


getReturnValue :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getReturnValue object_ = jmethod object_ "getReturnValue" (\() -> (getReturnValue_impl (javaCast object_ :: GDNode))) ()

getReturnValue_super :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getReturnValue_super object_ = (getReturnValue_impl (javaCast object_ :: GDNode))

getReturnValue_impl :: GDNode -> IO (Any.Any)
getReturnValue_impl this = do
        hoisted_N68963 <- (NullUtil.getInstance)
        jpure ((jtoObject (jget (hoisted_N68963).nULL_OBJECT)))


getName :: (JavaObjectClass this_) => this_ -> IO (Int64)
getName object_ = jmethod object_ "getName" (\() -> (getName_impl (javaCast object_ :: GDNode))) ()

getName_super :: (JavaObjectClass this_) => this_ -> IO (Int64)
getName_super object_ = (getName_impl (javaCast object_ :: GDNode))

getName_impl :: GDNode -> IO (Int64)
getName_impl this = do
        jpure ((Prelude.fromIntegral (jget (this).name)))


