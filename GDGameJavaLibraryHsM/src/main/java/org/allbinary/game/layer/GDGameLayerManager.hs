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
module GDGameLayerManager (module GDGameLayerManager, module AllBinaryGameLayerManager) where

import AllBinaryGameLayerManager hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, remove, remove_super, remove_impl, getGeographicMapInterface, getGeographicMapInterface_super, getGeographicMapInterface_impl, setGeographicMapInterface, setGeographicMapInterface_super, setGeographicMapInterface_impl, geographicMapCellTypeArray, geographicMapCellTypeArray_super, geographicMapCellTypeArray_impl, geographicMapInterfaceArray, geographicMapCellTypeArrayField, mAX_LEVEL, layout)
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
import qualified LogUtil -- same package or java.lang
import qualified AllBinaryLayerManager -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified SimpleGeographicMap -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified GameInfo -- org.allbinary.game.GameInfo
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified GeographicMapCellType -- org.allbinary.media.graphics.geography.map.GeographicMapCellType
import qualified GeographicMapCompositeInterface -- org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import qualified GeographicMapEventHandler -- org.allbinary.media.graphics.geography.map.GeographicMapEventHandler
import qualified AllBinaryGameLayerManager

default (Int, Int64, Double)

-- implements GeographicMapCompositeInterface
data GDGameLayerManager = GDGameLayerManager
    { header_ :: JavaHeader
    , base :: AllBinaryGameLayerManager.AllBinaryGameLayerManager
    , geographicMapInterfaceArray :: IORef (JavaArray (BasicGeographicMap.BasicGeographicMap))
    , geographicMapCellTypeArrayField :: IORef (JavaArray (GeographicMapCellType.GeographicMapCellType))
    , layout :: IORef (Int)
    }

instance JavaNull GDGameLayerManager where
    javaNull = javaNullRecord "GDGameLayerManager"

instance JavaEquals GDGameLayerManager where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameLayerManager where
    (==) = jrecordEquals

instance JavaObjectClass GDGameLayerManager where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDGameLayerManager"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AllBinaryGameLayerManager.AllBinaryGameLayerManager) a => JavaFieldOf.JFieldOf n GDGameLayerManager a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (JavaArray (BasicGeographicMap.BasicGeographicMap))) => JavaFieldOf.JFieldOf "geographicMapInterfaceArray" GDGameLayerManager a where
    jfieldOf object = object.geographicMapInterfaceArray

instance (a ~ (JavaArray (GeographicMapCellType.GeographicMapCellType))) => JavaFieldOf.JFieldOf "geographicMapCellTypeArrayField" GDGameLayerManager a where
    jfieldOf object = object.geographicMapCellTypeArrayField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "layout" GDGameLayerManager a where
    jfieldOf object = object.layout

mAX_LEVEL :: IORef (Int)
{-# NOINLINE mAX_LEVEL #-}
mAX_LEVEL = unsafePerformIO (newIORef (7))

newRecord_ :: IO GDGameLayerManager
newRecord_ = do
    base <- AllBinaryGameLayerManager.newRecord_
    let header_ = base.header_
    geographicMapInterfaceArray <- newIORef javaNull
    geographicMapCellTypeArrayField <- newIORef javaNull
    layout <- newIORef 0
    let this = GDGameLayerManager header_ base geographicMapInterfaceArray geographicMapCellTypeArrayField layout
    jregisterLevel header_ this
    GeographicMapCompositeInterface.registerInterface_ header_
    jregisterMethod header_ "remove" (\() -> remove_impl this)
    jregisterMethod header_ "getGeographicMapInterface" (\() -> getGeographicMapInterface_impl this)
    jregisterMethod header_ "setGeographicMapInterface" (\() -> setGeographicMapInterface_impl this)
    jregisterMethod header_ "geographicMapCellTypeArray" (\() -> geographicMapCellTypeArray_impl this)
    pure this

initFields_ :: GDGameLayerManager -> IO ()
initFields_ this = do
    jset this.geographicMapInterfaceArray (BasicGeographicMap.nULL_BASIC_GEOGRAPHIC_MAP_ARRAY)
    jset this.geographicMapCellTypeArrayField (GeographicMapCellType.nULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)
    jset this.layout (0)
    pure ()

new_3 :: BasicColor.BasicColor -> BasicColor.BasicColor -> GameInfo.GameInfo -> IO GDGameLayerManager
new_3 backgroundBasicColor foregroundBasicColor gameInfo = do
    this <- newRecord_
    init_3 this backgroundBasicColor foregroundBasicColor gameInfo
    pure this

init_3 :: GDGameLayerManager -> BasicColor.BasicColor -> BasicColor.BasicColor -> GameInfo.GameInfo -> IO ()
init_3 this backgroundBasicColor foregroundBasicColor gameInfo = do
        AllBinaryGameLayerManager.init_3 this.base (backgroundBasicColor) (foregroundBasicColor) (gameInfo)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
remove :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (())
remove object_ a1 = jmethod object_ "remove" (\() -> (remove_impl (javaCast object_ :: GDGameLayerManager))) () a1

remove_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (())
remove_super object_ a1 = (remove_impl (javaCast object_ :: GDGameLayerManager)) a1

remove_impl :: GDGameLayerManager -> AllBinaryLayer.AllBinaryLayer -> IO (())
remove_impl this layerInterface = do
    javaCatchReturn $ do
        when (layerInterface == javaNull) $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Remove: null" this "remove")
            javaReturn (())
        Control.Monad.void (AllBinaryGameLayerManager.remove_super this.base layerInterface)
    pure ()


getGeographicMapInterface :: (JavaObjectClass this_) => this_ -> IO (JavaArray (BasicGeographicMap.BasicGeographicMap))
getGeographicMapInterface object_ = jmethod object_ "getGeographicMapInterface" (\() -> (getGeographicMapInterface_impl (javaCast object_ :: GDGameLayerManager))) ()

getGeographicMapInterface_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (BasicGeographicMap.BasicGeographicMap))
getGeographicMapInterface_super object_ = (getGeographicMapInterface_impl (javaCast object_ :: GDGameLayerManager))

getGeographicMapInterface_impl :: GDGameLayerManager -> IO (JavaArray (BasicGeographicMap.BasicGeographicMap))
getGeographicMapInterface_impl this = do
        jpure ((jget (this).geographicMapInterfaceArray))


setGeographicMapInterface :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> IO (())
setGeographicMapInterface object_ a1 = jmethod object_ "setGeographicMapInterface" (\() -> (setGeographicMapInterface_impl (javaCast object_ :: GDGameLayerManager))) () a1

setGeographicMapInterface_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> IO (())
setGeographicMapInterface_super object_ a1 = (setGeographicMapInterface_impl (javaCast object_ :: GDGameLayerManager)) a1

setGeographicMapInterface_impl :: GDGameLayerManager -> JavaArray (BasicGeographicMap.BasicGeographicMap) -> IO (())
setGeographicMapInterface_impl this geographicMapInterfaceArray = do
        commonStrings <- (CommonStrings.getInstance)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) ((jget (commonStrings).sTART) ++ jconcatObject LayerManager.toString this) this (jget (commonStrings).pROCESS))
        jset (this).geographicMapInterfaceArray (geographicMapInterfaceArray)
        jset (this).geographicMapCellTypeArrayField ((jnewArray ((jlength (jget (this).geographicMapInterfaceArray))) javaNull))
        geographicMapEventHandler <- (GeographicMapEventHandler.getInstance)
        Control.Monad.void (GeographicMapEventHandler.fireEvent geographicMapEventHandler)
        Control.Monad.void (GeographicMapEventHandler.removeAllListeners geographicMapEventHandler)
        pure ()


geographicMapCellTypeArray :: (JavaObjectClass this_) => this_ -> IO (JavaArray (GeographicMapCellType.GeographicMapCellType))
geographicMapCellTypeArray object_ = jmethod object_ "geographicMapCellTypeArray" (\() -> (geographicMapCellTypeArray_impl (javaCast object_ :: GDGameLayerManager))) ()

geographicMapCellTypeArray_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (GeographicMapCellType.GeographicMapCellType))
geographicMapCellTypeArray_super object_ = (geographicMapCellTypeArray_impl (javaCast object_ :: GDGameLayerManager))

geographicMapCellTypeArray_impl :: GDGameLayerManager -> IO (JavaArray (GeographicMapCellType.GeographicMapCellType))
geographicMapCellTypeArray_impl this = do
        jpure ((jget (this).geographicMapCellTypeArrayField))


