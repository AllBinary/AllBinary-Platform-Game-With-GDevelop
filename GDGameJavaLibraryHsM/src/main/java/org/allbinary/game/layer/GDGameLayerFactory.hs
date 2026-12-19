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
module GDGameLayerFactory where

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
import qualified GDAnimationBehaviorBaseFactory -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified NullAnimationFactory -- org.allbinary.animation.NullAnimationFactory
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified Group -- org.allbinary.game.identification.Group
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified RemoteInfo -- org.allbinary.game.multiplayer.layer.RemoteInfo
import qualified VelocityProperties -- org.allbinary.game.physics.velocity.VelocityProperties
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified ViewPosition -- org.allbinary.view.ViewPosition

default (Int, Int64, Double)

data GDGameLayerFactory = GDGameLayerFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , behaviorList :: IORef (BasicArrayList.BasicArrayList)
    , groupInterface :: IORef (JavaArray (Group.Group))
    , animationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , proceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , layerInfo :: IORef (Rectangle.Rectangle)
    , rectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , animationBehaviorFactory :: IORef (GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory)
    , gameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , gameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , resetAnimationBehavior :: IORef (Bool)
    }

instance JavaNull GDGameLayerFactory where
    javaNull = javaNullRecord "GDGameLayerFactory"

instance JavaEquals GDGameLayerFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameLayerFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDGameLayerFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDGameLayerFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDGameLayerFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "behaviorList" GDGameLayerFactory a where
    jfieldOf object = object.behaviorList

instance (a ~ (JavaArray (Group.Group))) => JavaFieldOf.JFieldOf "groupInterface" GDGameLayerFactory a where
    jfieldOf object = object.groupInterface

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) => JavaFieldOf.JFieldOf "animationInterfaceFactoryInterfaceArray" GDGameLayerFactory a where
    jfieldOf object = object.animationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) => JavaFieldOf.JFieldOf "proceduralAnimationInterfaceFactoryInterfaceArray" GDGameLayerFactory a where
    jfieldOf object = object.proceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) => JavaFieldOf.JFieldOf "layerInfo" GDGameLayerFactory a where
    jfieldOf object = object.layerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) => JavaFieldOf.JFieldOf "rectangleArrayOfArrays" GDGameLayerFactory a where
    jfieldOf object = object.rectangleArrayOfArrays

instance (a ~ (GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory)) => JavaFieldOf.JFieldOf "animationBehaviorFactory" GDGameLayerFactory a where
    jfieldOf object = object.animationBehaviorFactory

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "gameLayerList" GDGameLayerFactory a where
    jfieldOf object = object.gameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "gameLayerDestroyedList" GDGameLayerFactory a where
    jfieldOf object = object.gameLayerDestroyedList

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "resetAnimationBehavior" GDGameLayerFactory a where
    jfieldOf object = object.resetAnimationBehavior

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGameLayerFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    behaviorList <- newIORef javaNull
    groupInterface <- newIORef javaNull
    animationInterfaceFactoryInterfaceArray <- newIORef javaNull
    proceduralAnimationInterfaceFactoryInterfaceArray <- newIORef javaNull
    layerInfo <- newIORef javaNull
    rectangleArrayOfArrays <- newIORef javaNull
    animationBehaviorFactory <- newIORef javaNull
    gameLayerList <- newIORef javaNull
    gameLayerDestroyedList <- newIORef javaNull
    resetAnimationBehavior <- newIORef False
    let this = GDGameLayerFactory header_ logUtil behaviorList groupInterface animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays animationBehaviorFactory gameLayerList gameLayerDestroyedList resetAnimationBehavior
    jregisterLevel header_ this
    jregisterMethod header_ "create" (\() -> create_impl this)
    pure this

initFields_ :: GDGameLayerFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_10 :: BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> JavaArray (Group.Group) -> BasicArrayList.BasicArrayList -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface) -> Rectangle.Rectangle -> JavaArray (JavaArray (Rectangle.Rectangle)) -> GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory -> Bool -> IO GDGameLayerFactory
new_10 gameLayerList gameLayerDestroyedList groupInterface behaviorList animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays animationBehaviorFactory resetAnimationBehavior = do
    this <- newRecord_
    init_10 this gameLayerList gameLayerDestroyedList groupInterface behaviorList animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays animationBehaviorFactory resetAnimationBehavior
    pure this

init_10 :: GDGameLayerFactory -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> JavaArray (Group.Group) -> BasicArrayList.BasicArrayList -> JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -> JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface) -> Rectangle.Rectangle -> JavaArray (JavaArray (Rectangle.Rectangle)) -> GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory -> Bool -> IO ()
init_10 this gameLayerList gameLayerDestroyedList groupInterface behaviorList animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays animationBehaviorFactory resetAnimationBehavior = do
        initFields_ this
        jset (this).groupInterface (groupInterface)
        jset (this).behaviorList (behaviorList)
        jset (this).animationInterfaceFactoryInterfaceArray (animationInterfaceFactoryInterfaceArray)
        jset (this).proceduralAnimationInterfaceFactoryInterfaceArray (proceduralAnimationInterfaceFactoryInterfaceArray)
        jset (this).layerInfo (layerInfo)
        jset (this).rectangleArrayOfArrays (rectangleArrayOfArrays)
        jset (this).animationBehaviorFactory (animationBehaviorFactory)
        jset (this).gameLayerList (gameLayerList)
        jset (this).gameLayerDestroyedList (gameLayerDestroyedList)
        jset (this).resetAnimationBehavior (resetAnimationBehavior)
        pure ()


-- throws Exception
create :: (JavaObjectClass this_) => this_ -> Int -> String -> GDObject.GDObject -> Float -> Float -> GDConditionWithGroupActions.GDConditionWithGroupActions -> IO (GDGameLayer.GDGameLayer)
create object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: GDGameLayerFactory))) () a1 a2 a3 a4 a5 a6

create_super :: (JavaObjectClass this_) => this_ -> Int -> String -> GDObject.GDObject -> Float -> Float -> GDConditionWithGroupActions.GDConditionWithGroupActions -> IO (GDGameLayer.GDGameLayer)
create_super object_ a1 a2 a3 a4 a5 a6 = (create_impl (javaCast object_ :: GDGameLayerFactory)) a1 a2 a3 a4 a5 a6

create_impl :: GDGameLayerFactory -> Int -> String -> GDObject.GDObject -> Float -> Float -> GDConditionWithGroupActions.GDConditionWithGroupActions -> IO (GDGameLayer.GDGameLayer)
create_impl this layoutIndex name gdObject scaleX scaleY collidableBehavior = do
        when (Prelude.not (Data.List.isPrefixOf (jget (gdObject).name) name)) $ do
            animationName <- jpure ((if ((jlength (jget (this).animationInterfaceFactoryInterfaceArray)) > 0) then (jio (AnimationInterfaceFactoryInterface.toString ((jindex ((jget (this).animationInterfaceFactoryInterfaceArray)) (0))))) else "empty"))
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) name))) " GDObject name: "))) (jget (gdObject).name)))) " animationInterfaceFactoryInterfaceArray size: "))) (jlength (jget (this).animationInterfaceFactoryInterfaceArray))))) " animationInterfaceFactoryInterfaceArray[0]: "))) animationName))))) this "create" (JavaException "Exception" ""))
        rectangle <- (Rectangle.new_3 (jget ((jio (PointFactory.getInstance))).zERO_ZERO) (Prelude.truncate (((Prelude.fromIntegral (jio (Rectangle.getWidth ((jget (this).layerInfo))))) * scaleX))) (Prelude.truncate (((Prelude.fromIntegral (jio (Rectangle.getHeight ((jget (this).layerInfo))))) * scaleY))))
        Control.Monad.void (GDObject.updateScale gdObject (scaleX) (scaleY))
        gameLayer <- (GDGameLayer.new_16 (jio (NullAnimationFactory.getInstance ((jio (NullAnimationFactory.getFactoryInstance))) 0)) (jget (this).gameLayerList) (jget (this).gameLayerDestroyedList) (jget (this).behaviorList) (jio (VelocityProperties.new_2 9600 9600)) (RemoteInfo.rEMOTE_INFO) (jget (this).groupInterface) name (jget (this).animationInterfaceFactoryInterfaceArray) (jget (this).proceduralAnimationInterfaceFactoryInterfaceArray) rectangle (jget (this).rectangleArrayOfArrays) (jio (ViewPosition.getInstanceD)) gdObject (jio (GDAnimationBehaviorBaseFactory.create ((jget (this).animationBehaviorFactory)))) (jget (this).resetAnimationBehavior))
        jpure (gameLayer)


