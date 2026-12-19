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
-- package org.allbinary.input.motion.button
module GDGameNeededMultiTouchButtonsBuilder (module GDGameNeededMultiTouchButtonsBuilder, module BaseTouchInput) where

import BaseTouchInput hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getList, getList_super, getList_impl, logUtil)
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
import qualified TouchButtonLocationHelper -- same package or java.lang
import qualified BasicTouchButtonCellPositionFactory -- same package or java.lang
import qualified CommonButtons -- same package or java.lang
import qualified BasicTouchInputFactory -- same package or java.lang
import qualified TouchButton -- same package or java.lang
import qualified TouchButtonGenericActionResource -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified BasicArrayListUtil -- org.allbinary.util.BasicArrayListUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified Animation -- org.allbinary.animation.Animation
import qualified NullAnimationFactory -- org.allbinary.animation.NullAnimationFactory
import qualified CellPositionFactory -- org.allbinary.graphics.CellPositionFactory
import qualified BaseTouchInput

default (Int, Int64, Double)

data GDGameNeededMultiTouchButtonsBuilder = GDGameNeededMultiTouchButtonsBuilder
    { header_ :: JavaHeader
    , base :: BaseTouchInput.BaseTouchInput
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull GDGameNeededMultiTouchButtonsBuilder where
    javaNull = javaNullRecord "GDGameNeededMultiTouchButtonsBuilder"

instance JavaEquals GDGameNeededMultiTouchButtonsBuilder where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameNeededMultiTouchButtonsBuilder where
    (==) = jrecordEquals

instance JavaObjectClass GDGameNeededMultiTouchButtonsBuilder where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.motion.button.GDGameNeededMultiTouchButtonsBuilder"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseTouchInput.BaseTouchInput) a => JavaFieldOf.JFieldOf n GDGameNeededMultiTouchButtonsBuilder a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDGameNeededMultiTouchButtonsBuilder a where
    jfieldOf object = object.logUtil

newRecord_ :: IO GDGameNeededMultiTouchButtonsBuilder
newRecord_ = do
    base <- BaseTouchInput.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = GDGameNeededMultiTouchButtonsBuilder header_ base logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getList" (\() -> getList_impl this)
    pure this

initFields_ :: GDGameNeededMultiTouchButtonsBuilder -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO GDGameNeededMultiTouchButtonsBuilder
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameNeededMultiTouchButtonsBuilder -> IO ()
init_ this = do
    BaseTouchInput.init_ this.base
    initFields_ this


getList :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getList object_ = jmethod object_ "getList" (\() -> (getList_impl (javaCast object_ :: GDGameNeededMultiTouchButtonsBuilder))) ()

getList_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getList_super object_ = (getList_impl (javaCast object_ :: GDGameNeededMultiTouchButtonsBuilder))

getList_impl :: GDGameNeededMultiTouchButtonsBuilder -> IO (BasicArrayList.BasicArrayList)
getList_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).gET_LIST) e)
            javaReturn =<< (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance))))
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
            list <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            touchButtonLocationHelper <- (TouchButtonLocationHelper.new_)
            basicTouchButtonCellPositionFactory <- (BasicTouchButtonCellPositionFactory.new_)
            animationInterface <- (NullAnimationFactory.getInstance ((jio (NullAnimationFactory.getFactoryInstance))) 0)
            hintAnimationInterface <- jpure (animationInterface)
            commonButtons <- (CommonButtons.getInstance)
            basicTouchInputFactory <- (BasicTouchInputFactory.getInstance)
            uP <- (TouchButton.new_7 (jget (basicTouchInputFactory).uP) animationInterface hintAnimationInterface (jget (commonButtons).nORMAL_BUTTON) (jget (basicTouchButtonCellPositionFactory).sECOND_FROM_BOTTOM_LEFT) (jio (TouchButtonLocationHelper.getColumnsRemainderHalf touchButtonLocationHelper)) (jio (TouchButtonLocationHelper.getRowsRemainderHalf touchButtonLocationHelper)))
            dOWN <- (TouchButton.new_7 (jget (basicTouchInputFactory).dOWN) animationInterface hintAnimationInterface (jget (commonButtons).nORMAL_BUTTON) (jget (basicTouchButtonCellPositionFactory).bOTTOM_LEFT) (jio (TouchButtonLocationHelper.getColumnsRemainderHalf touchButtonLocationHelper)) (jio (TouchButtonLocationHelper.getRowsRemainderHalf touchButtonLocationHelper)))
            lEFT <- (TouchButton.new_7 (jget (basicTouchInputFactory).lEFT) animationInterface hintAnimationInterface (jget (commonButtons).nORMAL_BUTTON) (jget (basicTouchButtonCellPositionFactory).bOTTOM_SECOND_FROM_RIGHT) (jio (TouchButtonLocationHelper.getColumnsRemainderHalf touchButtonLocationHelper)) (jio (TouchButtonLocationHelper.getRowsRemainderHalf touchButtonLocationHelper)))
            rIGHT <- (TouchButton.new_7 (jget (basicTouchInputFactory).rIGHT) animationInterface hintAnimationInterface (jget (commonButtons).nORMAL_BUTTON) (jget (basicTouchButtonCellPositionFactory).bOTTOM_RIGHT) (jio (TouchButtonLocationHelper.getColumnsRemainderHalf touchButtonLocationHelper)) (jio (TouchButtonLocationHelper.getRowsRemainderHalf touchButtonLocationHelper)))
            lEFT_STRAFE <- (TouchButton.new_7 (jget (basicTouchInputFactory).sPECIAL_BUTTON_FOUR) animationInterface hintAnimationInterface (jget (commonButtons).nORMAL_BUTTON) (jget (basicTouchButtonCellPositionFactory).sECOND_FROM_BOTTOM_SECOND_FROM_RIGHT) (jio (TouchButtonLocationHelper.getColumnsRemainderHalf touchButtonLocationHelper)) (jio (TouchButtonLocationHelper.getRowsRemainderHalf touchButtonLocationHelper)))
            rIGHT_STRAFE <- (TouchButton.new_7 (jget (basicTouchInputFactory).sPECIAL_BUTTON_THREE) animationInterface hintAnimationInterface (jget (commonButtons).nORMAL_BUTTON) (jget (basicTouchButtonCellPositionFactory).sECOND_FROM_BOTTOM_RIGHT) (jio (TouchButtonLocationHelper.getColumnsRemainderHalf touchButtonLocationHelper)) (jio (TouchButtonLocationHelper.getRowsRemainderHalf touchButtonLocationHelper)))
            Control.Monad.void (BasicArrayList.add list uP)
            Control.Monad.void (BasicArrayList.add list dOWN)
            Control.Monad.void (BasicArrayList.add list lEFT)
            Control.Monad.void (BasicArrayList.add list rIGHT)
            Control.Monad.void (BasicArrayList.add list lEFT_STRAFE)
            Control.Monad.void (BasicArrayList.add list rIGHT_STRAFE)
            readIORef (basicTouchButtonCellPositionFactory).tHIRD_FROM_BOTTOM_RIGHT >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget ((jio (CellPositionFactory.getInstance))).nONE)) $ do
                wEAPON <- (TouchButton.createButton (jget (basicTouchInputFactory).sPECIAL_BUTTON_TWO) (jio (TouchButtonGenericActionResource.getInstance)) (jget (commonButtons).nORMAL_BUTTON) (jget (basicTouchButtonCellPositionFactory).tHIRD_FROM_BOTTOM_RIGHT) (jio (TouchButtonLocationHelper.getColumnsRemainderHalf touchButtonLocationHelper)) (jio (TouchButtonLocationHelper.getRowsRemainderHalf touchButtonLocationHelper)))
                Control.Monad.void (BasicArrayList.add list wEAPON)
            zOOM_IN <- (TouchButton.new_7 (jget (basicTouchInputFactory).sPECIAL_BUTTON_ONE) animationInterface hintAnimationInterface (jget (commonButtons).nORMAL_BUTTON) (jget (basicTouchButtonCellPositionFactory).tOP_RIGHT) (jio (TouchButtonLocationHelper.getColumnsRemainderHalf touchButtonLocationHelper)) (jio (TouchButtonLocationHelper.getRowsRemainderHalf touchButtonLocationHelper)))
            zOOM_OUT <- (TouchButton.new_7 (jget (basicTouchInputFactory).sPECIAL_BUTTON_FIVE) animationInterface hintAnimationInterface (jget (commonButtons).nORMAL_BUTTON) (jget (basicTouchButtonCellPositionFactory).tOP_LEFT) (jio (TouchButtonLocationHelper.getColumnsRemainderHalf touchButtonLocationHelper)) (jio (TouchButtonLocationHelper.getRowsRemainderHalf touchButtonLocationHelper)))
            sPECIAL3 <- (TouchButton.createButton (jget (basicTouchInputFactory).sPECIAL_BUTTON_SIX) (jio (TouchButtonGenericActionResource.getInstance)) (jget (commonButtons).nORMAL_BUTTON) (jget (basicTouchButtonCellPositionFactory).tOP_LEFT) (jio (TouchButtonLocationHelper.getColumnsRemainderHalf touchButtonLocationHelper)) (jio (TouchButtonLocationHelper.getRowsRemainderHalf touchButtonLocationHelper)))
            sPECIAL4 <- (TouchButton.createButton (jget (basicTouchInputFactory).sPECIAL_BUTTON_SEVEN_TESTING_ONLY) (jio (TouchButtonGenericActionResource.getInstance)) (jget (commonButtons).nORMAL_BUTTON) (jget (basicTouchButtonCellPositionFactory).tOP_SECOND_FROM_LEFT) (jio (TouchButtonLocationHelper.getColumnsRemainderHalf touchButtonLocationHelper)) (jio (TouchButtonLocationHelper.getRowsRemainderHalf touchButtonLocationHelper)))
            Control.Monad.void (BasicArrayList.add list zOOM_IN)
            Control.Monad.void (BasicArrayList.add list zOOM_OUT)
            Control.Monad.void (BasicArrayList.add list sPECIAL3)
            Control.Monad.void (BasicArrayList.add list sPECIAL4)
            javaReturn (list)


