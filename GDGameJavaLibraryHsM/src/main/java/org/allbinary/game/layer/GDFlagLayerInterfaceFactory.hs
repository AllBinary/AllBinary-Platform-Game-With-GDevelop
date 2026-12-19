{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- To change this template, choose Tools | Templates 
-- and open the template in the editor.  
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDFlagLayerInterfaceFactory where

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
import qualified GDGameLayerFactory -- same package or java.lang
import qualified GDRotationBehaviorFactory -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified AllBinaryGameLayerManager -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified NullRotationAnimationFactory -- org.allbinary.animation.NullRotationAnimationFactory
import qualified Group -- org.allbinary.game.identification.Group
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified RectangleFactory -- org.allbinary.graphics.RectangleFactory
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified LayerInterfaceFactoryInterface -- org.allbinary.layer.LayerInterfaceFactoryInterface
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

-- implements LayerInterfaceFactoryInterface
data GDFlagLayerInterfaceFactory = GDFlagLayerInterfaceFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , index :: IORef (Int)
    }

instance JavaNull GDFlagLayerInterfaceFactory where
    javaNull = javaNullRecord "GDFlagLayerInterfaceFactory"

instance JavaEquals GDFlagLayerInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDFlagLayerInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDFlagLayerInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDFlagLayerInterfaceFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDFlagLayerInterfaceFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "index" GDFlagLayerInterfaceFactory a where
    jfieldOf object = object.index

instance_ :: GDFlagLayerInterfaceFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

nAME :: String
nAME = "GDFlagLayerInterfaceFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDFlagLayerInterfaceFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    index <- newIORef 0
    let this = GDFlagLayerInterfaceFactory header_ logUtil index
    jregisterLevel header_ this
    LayerInterfaceFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getNextInstance" (\() -> getNextInstance_impl this)
    pure this

initFields_ :: GDFlagLayerInterfaceFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.index (0)
    pure ()


getInstance :: IO (GDFlagLayerInterfaceFactory)
getInstance = do
        jpure (GDFlagLayerInterfaceFactory.instance_)

new_ :: IO GDFlagLayerInterfaceFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDFlagLayerInterfaceFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getNextInstance :: (JavaObjectClass this_) => this_ -> ABHashtable.ABHashtable -> Int -> Int -> Int -> IO (AllBinaryLayer.AllBinaryLayer)
getNextInstance object_ a1 a2 a3 a4 = jmethod object_ "getNextInstance" (\() -> (getNextInstance_impl (javaCast object_ :: GDFlagLayerInterfaceFactory))) () a1 a2 a3 a4

getNextInstance_super :: (JavaObjectClass this_) => this_ -> ABHashtable.ABHashtable -> Int -> Int -> Int -> IO (AllBinaryLayer.AllBinaryLayer)
getNextInstance_super object_ a1 a2 a3 a4 = (getNextInstance_impl (javaCast object_ :: GDFlagLayerInterfaceFactory)) a1 a2 a3 a4

getNextInstance_impl :: GDFlagLayerInterfaceFactory -> ABHashtable.ABHashtable -> Int -> Int -> Int -> IO (AllBinaryLayer.AllBinaryLayer)
getNextInstance_impl this hashtable x y z = do
        gameLayerList <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        gameLayerDestroyedList <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        behaviorList <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        groupInterface <- jpure ((jarrayFromList []))
        animationInterfaceFactoryInterfaceArray <- jpure ((jarrayFromList [(javaCast (jio (NullRotationAnimationFactory.getFactoryInstance)) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        proceduralAnimationInterfaceFactoryInterfaceArray <- jpure ((jarrayFromList [(javaCast (jio (NullRotationAnimationFactory.getFactoryInstance)) :: BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)]))
        layerInfo <- jpure (RectangleFactory.sINGLETON)
        rectangleArrayOfArrays <- jpure (RectangleFactory.aRRAY_OF_ARRAYS)
        gameLayerFactory <- (GDGameLayerFactory.new_10 gameLayerList gameLayerDestroyedList groupInterface behaviorList animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays (jio (GDRotationBehaviorFactory.getInstance)) False)
        gdObject <- (GDObject.new_4 0 0 (GDFlagLayerInterfaceFactory.nAME) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
        Control.Monad.void (GDObject.set gdObject (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) x y z)
        layer <- (GDGameLayerFactory.create gameLayerFactory (Prelude.negate 1) (GDFlagLayerInterfaceFactory.nAME) gdObject (0.0) (0.0) (jio (GDConditionWithGroupActions.new_)))
        Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager layer (javaCast (jio (ABHashtable.get hashtable (AllBinaryGameLayerManager.iD))) :: AllBinaryGameLayerManager.AllBinaryGameLayerManager))
        jpure ((javaCast layer :: AllBinaryLayer.AllBinaryLayer))


