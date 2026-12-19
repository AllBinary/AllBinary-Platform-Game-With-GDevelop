{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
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
-- package org.allbinary.game.layer
module NullGDGameLayerFactory (module NullGDGameLayerFactory, module GDGameLayerFactory) where

import GDGameLayerFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, create, create_super, create_impl, nULL_GD_GAME_LAYER_FACTORY)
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
import qualified GDRotationBehaviorFactory -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified NullRotationAnimationFactory -- org.allbinary.animation.NullRotationAnimationFactory
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified RectangleFactory -- org.allbinary.graphics.RectangleFactory
import qualified BasicArrayListUtil -- org.allbinary.util.BasicArrayListUtil
import qualified GDGameLayerFactory

default (Int, Int64, Double)

data NullGDGameLayerFactory = NullGDGameLayerFactory
    { header_ :: JavaHeader
    , base :: GDGameLayerFactory.GDGameLayerFactory
    }

instance JavaNull NullGDGameLayerFactory where
    javaNull = javaNullRecord "NullGDGameLayerFactory"

instance JavaEquals NullGDGameLayerFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NullGDGameLayerFactory where
    (==) = jrecordEquals

instance JavaObjectClass NullGDGameLayerFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.NullGDGameLayerFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDGameLayerFactory.GDGameLayerFactory) a => JavaFieldOf.JFieldOf n NullGDGameLayerFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

nULL_GD_GAME_LAYER_FACTORY :: NullGDGameLayerFactory
{-# NOINLINE nULL_GD_GAME_LAYER_FACTORY #-}
nULL_GD_GAME_LAYER_FACTORY = unsafePerformIO ((new_))

newRecord_ :: IO NullGDGameLayerFactory
newRecord_ = do
    base <- GDGameLayerFactory.newRecord_
    let header_ = base.header_
    let this = NullGDGameLayerFactory header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "create_1" (\() -> create_impl this)
    pure this

initFields_ :: NullGDGameLayerFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO NullGDGameLayerFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NullGDGameLayerFactory -> IO ()
init_ this = do
        GDGameLayerFactory.init_10 this.base (jio (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance))))) (jio (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance))))) (jget ((jio (GroupFactory.getInstance))).nULL_GROUP_ARRAY) (jio (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance))))) (jarrayFromList [(javaCast (jio (NullRotationAnimationFactory.getFactoryInstance)) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]) (jarrayFromList [(javaCast (jio (NullRotationAnimationFactory.getFactoryInstance)) :: BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)]) (RectangleFactory.sINGLETON) (RectangleFactory.aRRAY_OF_ARRAYS) (jio (GDRotationBehaviorFactory.getInstance)) (False)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


create :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (GDGameLayer.GDGameLayer)
create object_ a1 = jmethod object_ "create_1" (\() -> (create_impl (javaCast object_ :: NullGDGameLayerFactory))) () a1

create_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> IO (GDGameLayer.GDGameLayer)
create_super object_ a1 = (create_impl (javaCast object_ :: NullGDGameLayerFactory)) a1

create_impl :: NullGDGameLayerFactory -> GDObject.GDObject -> IO (GDGameLayer.GDGameLayer)
create_impl this gdObject = do
        javaThrow ((JavaException "RuntimeException" ""))


