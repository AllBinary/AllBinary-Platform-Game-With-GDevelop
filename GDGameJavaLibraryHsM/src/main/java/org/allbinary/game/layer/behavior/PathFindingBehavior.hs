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
-- package org.allbinary.game.layer.behavior
module PathFindingBehavior (module PathFindingBehavior, module GDBehavior) where

import GDBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, process, process_super, process_impl, setTarget, setTarget_super, setTarget_impl, instance_)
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
import qualified CollidableDestroyableDamageableLayer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified PathFindingLayerInterface -- org.allbinary.game.layer.PathFindingLayerInterface
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified GDBehavior

default (Int, Int64, Double)

data PathFindingBehavior = PathFindingBehavior
    { header_ :: JavaHeader
    , base :: GDBehavior.GDBehavior
    }

instance JavaNull PathFindingBehavior where
    javaNull = javaNullRecord "PathFindingBehavior"

instance JavaEquals PathFindingBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PathFindingBehavior where
    (==) = jrecordEquals

instance JavaObjectClass PathFindingBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.behavior.PathFindingBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDBehavior.GDBehavior) a => JavaFieldOf.JFieldOf n PathFindingBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: PathFindingBehavior
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO PathFindingBehavior
newRecord_ = do
    base <- GDBehavior.newRecord_
    let header_ = base.header_
    let this = PathFindingBehavior header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "setTarget" (\() -> setTarget_impl this)
    pure this

initFields_ :: PathFindingBehavior -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (PathFindingBehavior)
getInstance = do
        jpure (PathFindingBehavior.instance_)

new_ :: IO PathFindingBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: PathFindingBehavior -> IO ()
init_ this = do
        GDBehavior.init_ this.base
        initFields_ this
        pure ()
        pure ()


process :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process object_ a1 a2 a3 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: PathFindingBehavior))) () a1 a2 a3

process_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process_super object_ a1 a2 a3 = (process_impl (javaCast object_ :: PathFindingBehavior)) a1 a2 a3

process_impl :: PathFindingBehavior -> BasicArrayList.BasicArrayList -> Int -> Graphics.Graphics -> IO (Bool)
process_impl this gameLayerList index graphics = do
    javaCatchReturn $ do
        gameLayer <- jpure ((javaCast (jio (BasicArrayList.get gameLayerList index)) :: GDGameLayer.GDGameLayer))
        gdObject <- jpure ((jget (gameLayer).gdObject))
        when (gdObject == javaNull) $ do
            javaReturn (False :: Bool)
        jpure (False)


-- throws Exception
setTarget :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
setTarget object_ a1 a2 a3 a4 = jmethod object_ "setTarget" (\() -> (setTarget_impl (javaCast object_ :: PathFindingBehavior))) () a1 a2 a3 a4

setTarget_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
setTarget_super object_ a1 a2 a3 a4 = (setTarget_impl (javaCast object_ :: PathFindingBehavior)) a1 a2 a3 a4

setTarget_impl :: PathFindingBehavior -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (())
setTarget_impl this sourceGameLayer targetGameLayer x y = do
        Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager targetGameLayer (jget (javaCast (sourceGameLayer) :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer).allBinaryGameLayerManagerP))
        pathFindingLayerInterface <- jpure (((javaCast sourceGameLayer :: PathFindingLayerInterface.PathFindingLayerInterface)))
        Control.Monad.void (PathFindingLayerInterface.setTarget pathFindingLayerInterface (javaCast targetGameLayer :: PathFindingLayerInterface.PathFindingLayerInterface))
        pure ()


