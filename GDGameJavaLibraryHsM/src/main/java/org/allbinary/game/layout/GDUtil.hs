{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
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
module GDUtil where

import Prelude hiding (mod, mod, round, round, round, round)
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
import qualified Any -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GPoint -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Date -- java.util.Date
import qualified GDSceneGlobals -- org.allbinary.game.canvas.GDSceneGlobals
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper

default (Int, Int64, Double)

data GDUtil = GDUtil
    { header_ :: JavaHeader
    , commonSeps :: IORef (CommonSeps.CommonSeps)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , randomFactory :: IORef (MyRandomFactory.MyRandomFactory)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , globalsGameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , adaptResolution :: IORef (Bool)
    , resizeMode :: IORef (String)
    , resolutionWidth :: IORef (Int)
    , resolutionHeight :: IORef (Int)
    , currentSceneName :: IORef (String)
    , fStringMaker :: IORef (StringMaker.StringMaker)
    }

instance JavaNull GDUtil where
    javaNull = javaNullRecord "GDUtil"

instance JavaEquals GDUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDUtil where
    (==) = jrecordEquals

instance JavaObjectClass GDUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDUtil"

instance (a ~ (CommonSeps.CommonSeps)) => JavaFieldOf.JFieldOf "commonSeps" GDUtil a where
    jfieldOf object = object.commonSeps

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) => JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GDUtil a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (MyRandomFactory.MyRandomFactory)) => JavaFieldOf.JFieldOf "randomFactory" GDUtil a where
    jfieldOf object = object.randomFactory

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) => JavaFieldOf.JFieldOf "gameGlobalsFactory" GDUtil a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) => JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GDUtil a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) => JavaFieldOf.JFieldOf "globalsGameTickTimeDelayHelper" GDUtil a where
    jfieldOf object = object.globalsGameTickTimeDelayHelper

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "adaptResolution" GDUtil a where
    jfieldOf object = object.adaptResolution

instance (a ~ (String)) => JavaFieldOf.JFieldOf "resizeMode" GDUtil a where
    jfieldOf object = object.resizeMode

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "resolutionWidth" GDUtil a where
    jfieldOf object = object.resolutionWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "resolutionHeight" GDUtil a where
    jfieldOf object = object.resolutionHeight

instance (a ~ (String)) => JavaFieldOf.JFieldOf "currentSceneName" GDUtil a where
    jfieldOf object = object.currentSceneName

instance (a ~ (StringMaker.StringMaker)) => JavaFieldOf.JFieldOf "fStringMaker" GDUtil a where
    jfieldOf object = object.fStringMaker

instance_ :: GDUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GDUtil
newRecord_ = do
    header_ <- newJavaHeader
    commonSeps <- newIORef javaNull
    smallIntegerSingletonFactory <- newIORef javaNull
    randomFactory <- newIORef javaNull
    gameGlobalsFactory <- newIORef javaNull
    gameTickDisplayInfoSingleton <- newIORef javaNull
    globalsGameTickTimeDelayHelper <- newIORef javaNull
    adaptResolution <- newIORef False
    resizeMode <- newIORef ""
    resolutionWidth <- newIORef 0
    resolutionHeight <- newIORef 0
    currentSceneName <- newIORef ""
    fStringMaker <- newIORef javaNull
    let this = GDUtil header_ commonSeps smallIntegerSingletonFactory randomFactory gameGlobalsFactory gameTickDisplayInfoSingleton globalsGameTickTimeDelayHelper adaptResolution resizeMode resolutionWidth resolutionHeight currentSceneName fStringMaker
    jregisterLevel header_ this
    jregisterMethod header_ "timeDelta" (\() -> timeDelta_impl this)
    jregisterMethod header_ "setAdaptResolution" (\() -> setAdaptResolution_impl this)
    jregisterMethod header_ "setResizeMode" (\() -> setResizeMode_impl this)
    jregisterMethod header_ "mouseInsideCanvas" (\() -> mouseInsideCanvas_impl this)
    jregisterMethod header_ "setResolution" (\() -> setResolution_impl this)
    jregisterMethod header_ "resetResolution" (\() -> resetResolution_impl this)
    jregisterMethod header_ "screenWidth" (\() -> screenWidth_impl this)
    jregisterMethod header_ "setCurrentSceneName" (\() -> setCurrentSceneName_impl this)
    jregisterMethod header_ "currentSceneName" (\() -> currentSceneName_impl this)
    jregisterMethod header_ "sceneWindowWidth" (\() -> sceneWindowWidth_impl this)
    jregisterMethod header_ "getWindowHeightScale" (\() -> getWindowHeightScale_impl this)
    jregisterMethod header_ "sceneWindowHeight" (\() -> sceneWindowHeight_impl this)
    jregisterMethod header_ "createTint" (\() -> createTint_impl this)
    jregisterMethod header_ "randomInRange" (\() -> randomInRange_impl this)
    jregisterMethod header_ "cameraBorderLeft" (\() -> cameraBorderLeft_j0_impl this)
    jregisterMethod header_ "cameraBorderLeft_1" (\() -> cameraBorderLeft_j1_impl this)
    jregisterMethod header_ "cameraBorderTop" (\() -> cameraBorderTop_j1_impl this)
    jregisterMethod header_ "cameraBorderBottom" (\() -> cameraBorderBottom_j1_impl this)
    jregisterMethod header_ "cameraZoom" (\() -> cameraZoom_impl this)
    jregisterMethod header_ "cameraBorderLeft_2" (\() -> cameraBorderLeft_j2_impl this)
    jregisterMethod header_ "cameraBorderTop_2" (\() -> cameraBorderTop_j2_impl this)
    jregisterMethod header_ "cameraBorderRight" (\() -> cameraBorderRight_j2_impl this)
    jregisterMethod header_ "cameraBorderBottom_2" (\() -> cameraBorderBottom_j2_impl this)
    jregisterMethod header_ "cameraBorderTop_0" (\() -> cameraBorderTop_j0_impl this)
    jregisterMethod header_ "cameraBorderRight_0" (\() -> cameraBorderRight_j0_impl this)
    jregisterMethod header_ "cameraBorderRight_1" (\() -> cameraBorderRight_j1_impl this)
    jregisterMethod header_ "cameraBorderBottom_0" (\() -> cameraBorderBottom_j0_impl this)
    jregisterMethod header_ "cursorX" (\() -> cursorX_j0_impl this)
    jregisterMethod header_ "cursorY" (\() -> cursorY_j0_impl this)
    jregisterMethod header_ "cursorX_2" (\() -> cursorX_j2_impl this)
    jregisterMethod header_ "cursorY_2" (\() -> cursorY_j2_impl this)
    jregisterMethod header_ "random_overload1" (\() -> random_overload1_impl this)
    jregisterMethod header_ "distanceBetweenPositions" (\() -> distanceBetweenPositions_impl this)
    jregisterMethod header_ "lerp" (\() -> lerp_impl this)
    jregisterMethod header_ "randomWithStep_overload1" (\() -> randomWithStep_overload1_impl this)
    jregisterMethod header_ "randomWithStep_overload2" (\() -> randomWithStep_overload2_impl this)
    jregisterMethod header_ "randomFloat" (\() -> randomFloat_impl this)
    jregisterMethod header_ "random_overload2" (\() -> random_overload2_impl this)
    jregisterMethod header_ "randomFloatInRange_overload1" (\() -> randomFloatInRange_overload1_impl this)
    jregisterMethod header_ "randomFloatInRange_overload2" (\() -> randomFloatInRange_overload2_impl this)
    jregisterMethod header_ "variable_overload1" (\() -> variable_overload1_impl this)
    jregisterMethod header_ "variable_overload2" (\() -> variable_overload2_impl this)
    jregisterMethod header_ "variable_overload3" (\() -> variable_overload3_impl this)
    jregisterMethod header_ "variable_overload4" (\() -> variable_overload4_impl this)
    jregisterMethod header_ "variableString_overload1" (\() -> variableString_overload1_impl this)
    jregisterMethod header_ "variableString_overload2" (\() -> variableString_overload2_impl this)
    jregisterMethod header_ "variableString_overload3" (\() -> variableString_overload3_impl this)
    jregisterMethod header_ "variableChildCount_overload1" (\() -> variableChildCount_overload1_impl this)
    jregisterMethod header_ "variableChildCount_overload2" (\() -> variableChildCount_overload2_impl this)
    jregisterMethod header_ "globalVariable_overload1" (\() -> globalVariable_overload1_impl this)
    jregisterMethod header_ "globalVariable_overload2" (\() -> globalVariable_overload2_impl this)
    jregisterMethod header_ "globalVariable_overload3" (\() -> globalVariable_overload3_impl this)
    jregisterMethod header_ "globalVariable_overload4" (\() -> globalVariable_overload4_impl this)
    jregisterMethod header_ "globalVariableString_overload1" (\() -> globalVariableString_overload1_impl this)
    jregisterMethod header_ "globalVariableString_overload2" (\() -> globalVariableString_overload2_impl this)
    jregisterMethod header_ "globalVariableString_overload3" (\() -> globalVariableString_overload3_impl this)
    jregisterMethod header_ "globalVariableChildCount_overload1" (\() -> globalVariableChildCount_overload1_impl this)
    jregisterMethod header_ "globalVariableChildCount_overload2" (\() -> globalVariableChildCount_overload2_impl this)
    jregisterMethod header_ "globalVariableChildCount_overload3" (\() -> globalVariableChildCount_overload3_impl this)
    jregisterMethod header_ "globalVarToJSON_overload1" (\() -> globalVarToJSON_overload1_impl this)
    jregisterMethod header_ "globalVarToJSON_overload2" (\() -> globalVarToJSON_overload2_impl this)
    jregisterMethod header_ "globalVarToJSON_overload3" (\() -> globalVarToJSON_overload3_impl this)
    jregisterMethod header_ "toJSONType" (\() -> toJSONType_impl this)
    jregisterMethod header_ "toJSON_overload1" (\() -> toJSON_overload1_impl this)
    jregisterMethod header_ "toJSON_overload2" (\() -> toJSON_overload2_impl this)
    jregisterMethod header_ "toJSON_overload3" (\() -> toJSON_overload3_impl this)
    jregisterMethod header_ "toJSON_overload4" (\() -> toJSON_overload4_impl this)
    jregisterMethod header_ "sceneInstancesCount" (\() -> sceneInstancesCount_impl this)
    jregisterMethod header_ "mouseX" (\() -> mouseX_j0_impl this)
    jregisterMethod header_ "mouseY" (\() -> mouseY_j0_impl this)
    jregisterMethod header_ "mouseX_2" (\() -> mouseX_j2_impl this)
    jregisterMethod header_ "mouseY_2" (\() -> mouseY_j2_impl this)
    jregisterMethod header_ "cameraCenterX" (\() -> cameraCenterX_j0_impl this)
    jregisterMethod header_ "cameraCenterY" (\() -> cameraCenterY_j0_impl this)
    jregisterMethod header_ "cameraCenterX_1" (\() -> cameraCenterX_j1_impl this)
    jregisterMethod header_ "cameraCenterY_1" (\() -> cameraCenterY_j1_impl this)
    jregisterMethod header_ "cameraCenterX_2" (\() -> cameraCenterX_j2_impl this)
    jregisterMethod header_ "cameraCenterY_2" (\() -> cameraCenterY_j2_impl this)
    jregisterMethod header_ "cameraX" (\() -> cameraX_j0_impl this)
    jregisterMethod header_ "cameraX_2" (\() -> cameraX_j2_impl this)
    jregisterMethod header_ "cameraY" (\() -> cameraY_impl this)
    jregisterMethod header_ "cameraWidth" (\() -> cameraWidth_j0_impl this)
    jregisterMethod header_ "cameraHeight" (\() -> cameraHeight_j0_impl this)
    jregisterMethod header_ "cameraWidth_2" (\() -> cameraWidth_j2_impl this)
    jregisterMethod header_ "cameraHeight_2" (\() -> cameraHeight_j2_impl this)
    jregisterMethod header_ "timerElapsedTime" (\() -> timerElapsedTime_impl this)
    jregisterMethod header_ "getArgumentAsNumber" (\() -> getArgumentAsNumber_impl this)
    jregisterMethod header_ "trunc" (\() -> trunc_impl this)
    jregisterMethod header_ "floor_overload1" (\() -> floor_overload1_impl this)
    jregisterMethod header_ "floor_overload2" (\() -> floor_overload2_impl this)
    jregisterMethod header_ "floor_overload3" (\() -> floor_overload3_impl this)
    jregisterMethod header_ "floor_overload4" (\() -> floor_overload4_impl this)
    jregisterMethod header_ "mod_overload1" (\() -> mod_overload1_impl this)
    jregisterMethod header_ "mod_overload2" (\() -> mod_overload2_impl this)
    jregisterMethod header_ "xFromAngleAndDistance" (\() -> xFromAngleAndDistance_impl this)
    jregisterMethod header_ "yFromAngleAndDistance" (\() -> yFromAngleAndDistance_impl this)
    jregisterMethod header_ "angleDifference" (\() -> angleDifference_impl this)
    jregisterMethod header_ "angleBetweenPositions" (\() -> angleBetweenPositions_impl this)
    jregisterMethod header_ "clamp" (\() -> clamp_impl this)
    jregisterMethod header_ "round_overload1" (\() -> round_overload1_impl this)
    jregisterMethod header_ "round_overload2" (\() -> round_overload2_impl this)
    jregisterMethod header_ "round_overload3" (\() -> round_overload3_impl this)
    jregisterMethod header_ "round_overload4" (\() -> round_overload4_impl this)
    jregisterMethod header_ "abs_overload1" (\() -> abs_overload1_impl this)
    jregisterMethod header_ "abs_overload2" (\() -> abs_overload2_impl this)
    jregisterMethod header_ "abs_overload3" (\() -> abs_overload3_impl this)
    jregisterMethod header_ "log2" (\() -> log2_impl this)
    jregisterMethod header_ "sqrt" (\() -> sqrt_impl this)
    jregisterMethod header_ "sin" (\() -> sin_impl this)
    jregisterMethod header_ "cos" (\() -> cos_impl this)
    jregisterMethod header_ "min_overload1" (\() -> min_overload1_impl this)
    jregisterMethod header_ "max_overload1" (\() -> max_overload1_impl this)
    jregisterMethod header_ "min_overload2" (\() -> min_overload2_impl this)
    jregisterMethod header_ "max_overload2" (\() -> max_overload2_impl this)
    jregisterMethod header_ "ceil" (\() -> ceil_impl this)
    jregisterMethod header_ "toRad" (\() -> toRad_impl this)
    jregisterMethod header_ "time" (\() -> time_impl this)
    jregisterMethod header_ "timeFromStart" (\() -> timeFromStart_impl this)
    jregisterMethod header_ "newLine" (\() -> newLine_impl this)
    jregisterMethod header_ "lastTouchId" (\() -> lastTouchId_impl this)
    jregisterMethod header_ "lastEndedTouchId" (\() -> lastEndedTouchId_impl this)
    jregisterMethod header_ "startedTouchCount" (\() -> startedTouchCount_impl this)
    jregisterMethod header_ "startedTouchId" (\() -> startedTouchId_impl this)
    jregisterMethod header_ "touchX" (\() -> touchX_j1_impl this)
    jregisterMethod header_ "touchY" (\() -> touchY_j1_impl this)
    jregisterMethod header_ "touchX_3" (\() -> touchX_j3_impl this)
    jregisterMethod header_ "touchY_3" (\() -> touchY_j3_impl this)
    jregisterMethod header_ "toNumber" (\() -> toNumber_impl this)
    jregisterMethod header_ "strLength" (\() -> strLength_impl this)
    jregisterMethod header_ "strFind" (\() -> strFind_impl this)
    jregisterMethod header_ "strReplaceAll" (\() -> strReplaceAll_impl this)
    jregisterMethod header_ "subStr" (\() -> subStr_impl this)
    jregisterMethod header_ "toString_overload1" (\() -> toString_overload1_impl this)
    jregisterMethod header_ "toString_overload2" (\() -> toString_overload2_impl this)
    jregisterMethod header_ "toString_overload3" (\() -> toString_overload3_impl this)
    jregisterMethod header_ "largeNumberToString_overload1" (\() -> largeNumberToString_overload1_impl this)
    jregisterMethod header_ "largeNumberToString_overload2" (\() -> largeNumberToString_overload2_impl this)
    jregisterMethod header_ "toString_overload4" (\() -> toString_overload4_impl this)
    jregisterMethod header_ "toNotString" (\() -> toNotString_impl this)
    pure this

initFields_ :: GDUtil -> IO ()
initFields_ this = do
    jset this.commonSeps =<< (CommonSeps.getInstance)
    jset this.smallIntegerSingletonFactory =<< (SmallIntegerSingletonFactory.getInstance)
    jset this.randomFactory =<< (MyRandomFactory.getInstance)
    jset this.gameGlobalsFactory =<< (GameGlobalsFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =<< (GameTickDisplayInfoSingleton.getInstance)
    jset this.globalsGameTickTimeDelayHelper =<< (GameTickTimeDelayHelper.new_1 (jio jcurrentTimeMillis))
    jset this.resizeMode ("")
    jset this.currentSceneName ("")
    jset this.fStringMaker =<< (StringMaker.new_)
    pure ()

new_ :: IO GDUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDUtil -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDUtil)
getInstance = do
        jpure (GDUtil.instance_)


timeDelta :: (JavaObjectClass this_) => this_ -> IO (Double)
timeDelta object_ = jmethod object_ "timeDelta" (\() -> (timeDelta_impl (javaCast object_ :: GDUtil))) ()

timeDelta_super :: (JavaObjectClass this_) => this_ -> IO (Double)
timeDelta_super object_ = (timeDelta_impl (javaCast object_ :: GDUtil))

timeDelta_impl :: GDUtil -> IO (Double)
timeDelta_impl this = do
        jpure ((((Prelude.fromIntegral (jget ((jget (this).globalsGameTickTimeDelayHelper)).timeDelta))) * 0.001))


setAdaptResolution :: (JavaObjectClass this_) => this_ -> Bool -> Int -> Int -> IO (())
setAdaptResolution object_ a1 a2 a3 = jmethod object_ "setAdaptResolution" (\() -> (setAdaptResolution_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

setAdaptResolution_super :: (JavaObjectClass this_) => this_ -> Bool -> Int -> Int -> IO (())
setAdaptResolution_super object_ a1 a2 a3 = (setAdaptResolution_impl (javaCast object_ :: GDUtil)) a1 a2 a3

setAdaptResolution_impl :: GDUtil -> Bool -> Int -> Int -> IO (())
setAdaptResolution_impl this !enabled !projectWidth !projectHeight = do
        when (enabled && ((jget (this).resolutionWidth) == 0)) $ do
            Control.Monad.void (GDUtil.setResolution this projectWidth projectHeight)
        jset (this).adaptResolution (enabled)
        pure ()


setResizeMode :: (JavaObjectClass this_) => this_ -> String -> IO (())
setResizeMode object_ a1 = jmethod object_ "setResizeMode" (\() -> (setResizeMode_impl (javaCast object_ :: GDUtil))) () a1

setResizeMode_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setResizeMode_super object_ a1 = (setResizeMode_impl (javaCast object_ :: GDUtil)) a1

setResizeMode_impl :: GDUtil -> String -> IO (())
setResizeMode_impl this !mode = do
        jset (this).resizeMode (jforceString (mode))
        pure ()


mouseInsideCanvas :: (JavaObjectClass this_) => this_ -> IO (Bool)
mouseInsideCanvas object_ = jmethod object_ "mouseInsideCanvas" (\() -> (mouseInsideCanvas_impl (javaCast object_ :: GDUtil))) ()

mouseInsideCanvas_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
mouseInsideCanvas_super object_ = (mouseInsideCanvas_impl (javaCast object_ :: GDUtil))

mouseInsideCanvas_impl :: GDUtil -> IO (Bool)
mouseInsideCanvas_impl this = do
        x <- (GDUtil.mouseX_j0 this)
        y <- (GDUtil.mouseY_j0 this)
        jpure (((((x >= 0) && (y >= 0)) && (x < (jio (GDUtil.screenWidth this)))) && (y < (jio (GameTickDisplayInfoSingleton.getLastHeight ((jget (this).gameTickDisplayInfoSingleton)))))))


setResolution :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
setResolution object_ a1 a2 = jmethod object_ "setResolution" (\() -> (setResolution_impl (javaCast object_ :: GDUtil))) () a1 a2

setResolution_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
setResolution_super object_ a1 a2 = (setResolution_impl (javaCast object_ :: GDUtil)) a1 a2

setResolution_impl :: GDUtil -> Int -> Int -> IO (())
setResolution_impl this !width !height = do
        when ((width > 0) && (height > 0)) $ do
            jset (this).resolutionWidth (width)
            jset (this).resolutionHeight (height)
        pure ()


resetResolution :: (JavaObjectClass this_) => this_ -> IO (())
resetResolution object_ = jmethod object_ "resetResolution" (\() -> (resetResolution_impl (javaCast object_ :: GDUtil))) ()

resetResolution_super :: (JavaObjectClass this_) => this_ -> IO (())
resetResolution_super object_ = (resetResolution_impl (javaCast object_ :: GDUtil))

resetResolution_impl :: GDUtil -> IO (())
resetResolution_impl this = do
        jset (this).adaptResolution (False)
        jset (this).resizeMode (jforceString (""))
        jset (this).resolutionWidth (0)
        jset (this).resolutionHeight (0)
        pure ()


screenWidth :: (JavaObjectClass this_) => this_ -> IO (Int)
screenWidth object_ = jmethod object_ "screenWidth" (\() -> (screenWidth_impl (javaCast object_ :: GDUtil))) ()

screenWidth_super :: (JavaObjectClass this_) => this_ -> IO (Int)
screenWidth_super object_ = (screenWidth_impl (javaCast object_ :: GDUtil))

screenWidth_impl :: GDUtil -> IO (Int)
screenWidth_impl this = do
        (GameTickDisplayInfoSingleton.getLastWidth ((jget (this).gameTickDisplayInfoSingleton)))


setCurrentSceneName :: (JavaObjectClass this_) => this_ -> String -> IO (())
setCurrentSceneName object_ a1 = jmethod object_ "setCurrentSceneName" (\() -> (setCurrentSceneName_impl (javaCast object_ :: GDUtil))) () a1

setCurrentSceneName_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setCurrentSceneName_super object_ a1 = (setCurrentSceneName_impl (javaCast object_ :: GDUtil)) a1

setCurrentSceneName_impl :: GDUtil -> String -> IO (())
setCurrentSceneName_impl this !name = do
        jset (this).currentSceneName (jforceString (name))
        pure ()


currentSceneName :: (JavaObjectClass this_) => this_ -> IO (String)
currentSceneName object_ = jmethod object_ "currentSceneName" (\() -> (currentSceneName_impl (javaCast object_ :: GDUtil))) ()

currentSceneName_super :: (JavaObjectClass this_) => this_ -> IO (String)
currentSceneName_super object_ = (currentSceneName_impl (javaCast object_ :: GDUtil))

currentSceneName_impl :: GDUtil -> IO (String)
currentSceneName_impl this = do
        jpure ((jget (this).currentSceneName))


sceneWindowWidth :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowWidth object_ = jmethod object_ "sceneWindowWidth" (\() -> (sceneWindowWidth_impl (javaCast object_ :: GDUtil))) ()

sceneWindowWidth_super :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowWidth_super object_ = (sceneWindowWidth_impl (javaCast object_ :: GDUtil))

sceneWindowWidth_impl :: GDUtil -> IO (Int)
sceneWindowWidth_impl this = do
    javaCatchReturn $ do
        physical <- (GameTickDisplayInfoSingleton.getLastWidth ((jget (this).gameTickDisplayInfoSingleton)))
        other <- (GameTickDisplayInfoSingleton.getLastHeight ((jget (this).gameTickDisplayInfoSingleton)))
        when (((((jget (this).adaptResolution) && ((jget (this).resolutionHeight) > 0)) && (physical > 0)) && (other > 0)) && ((("adaptWidth" == (jget (this).resizeMode)) || ((("scaleOuter" == (jget (this).resizeMode)) && (((Prelude.fromIntegral physical) * ((Prelude.fromIntegral (jget (this).resolutionHeight)))) > ((Prelude.fromIntegral other) * ((Prelude.fromIntegral (jget (this).resolutionWidth)))))))))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral ((jldiv ((Prelude.fromIntegral (jget (this).resolutionHeight)) * ((Prelude.fromIntegral physical))) ((Prelude.fromIntegral other))))))) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if ((jget (this).resolutionWidth) > 0) then (jget (this).resolutionWidth) else physical)) :: Int32) :: Int))


getWindowHeightScale :: (JavaObjectClass this_) => this_ -> Int -> IO (Float)
getWindowHeightScale object_ a1 = jmethod object_ "getWindowHeightScale" (\() -> (getWindowHeightScale_impl (javaCast object_ :: GDUtil))) () a1

getWindowHeightScale_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Float)
getWindowHeightScale_super object_ a1 = (getWindowHeightScale_impl (javaCast object_ :: GDUtil)) a1

getWindowHeightScale_impl :: GDUtil -> Int -> IO (Float)
getWindowHeightScale_impl this !designHeight = do
        height <- (GameTickDisplayInfoSingleton.getLastHeight ((jget (this).gameTickDisplayInfoSingleton)))
        jpure ((if (height > 0) then (((Prelude.fromIntegral height)) / ((Prelude.fromIntegral designHeight))) else 1.0))


sceneWindowHeight :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowHeight object_ = jmethod object_ "sceneWindowHeight" (\() -> (sceneWindowHeight_impl (javaCast object_ :: GDUtil))) ()

sceneWindowHeight_super :: (JavaObjectClass this_) => this_ -> IO (Int)
sceneWindowHeight_super object_ = (sceneWindowHeight_impl (javaCast object_ :: GDUtil))

sceneWindowHeight_impl :: GDUtil -> IO (Int)
sceneWindowHeight_impl this = do
    javaCatchReturn $ do
        physical <- (GameTickDisplayInfoSingleton.getLastHeight ((jget (this).gameTickDisplayInfoSingleton)))
        other <- (GameTickDisplayInfoSingleton.getLastWidth ((jget (this).gameTickDisplayInfoSingleton)))
        when (((((jget (this).adaptResolution) && ((jget (this).resolutionWidth) > 0)) && (physical > 0)) && (other > 0)) && ((("adaptHeight" == (jget (this).resizeMode)) || ((("scaleOuter" == (jget (this).resizeMode)) && (((Prelude.fromIntegral physical) * ((Prelude.fromIntegral (jget (this).resolutionWidth)))) > ((Prelude.fromIntegral other) * ((Prelude.fromIntegral (jget (this).resolutionHeight)))))))))) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral ((jldiv ((Prelude.fromIntegral (jget (this).resolutionWidth)) * ((Prelude.fromIntegral physical))) ((Prelude.fromIntegral other))))))) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if ((jget (this).resolutionHeight) > 0) then (jget (this).resolutionHeight) else physical)) :: Int32) :: Int))


createTint :: (JavaObjectClass this_) => this_ -> Int -> IO (BasicColor.BasicColor)
createTint object_ a1 = jmethod object_ "createTint" (\() -> (createTint_impl (javaCast object_ :: GDUtil))) () a1

createTint_super :: (JavaObjectClass this_) => this_ -> Int -> IO (BasicColor.BasicColor)
createTint_super object_ a1 = (createTint_impl (javaCast object_ :: GDUtil)) a1

createTint_impl :: GDUtil -> Int -> IO (BasicColor.BasicColor)
createTint_impl this !argb = do
        (BasicColorFactory.createInstanceA ((jio (BasicColorFactory.getInstance))) (argb Data.Bits..&. (0xff000000 - 0x100000000)) (argb Data.Bits..&. 0xffffff))


randomInRange :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
randomInRange object_ a1 a2 = jmethod object_ "randomInRange" (\() -> (randomInRange_impl (javaCast object_ :: GDUtil))) () a1 a2

randomInRange_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
randomInRange_super object_ a1 a2 = (randomInRange_impl (javaCast object_ :: GDUtil)) a1 a2

randomInRange_impl :: GDUtil -> Int -> Int -> IO (Int)
randomInRange_impl this !a !b = do
        hoisted_N69257 <- (GDUtil.random_overload1 this (Prelude.abs (jint (b - a))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint ((jmin (a) (b)) + hoisted_N69257))) :: Int32) :: Int))


cameraBorderLeft_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraBorderLeft_j0 object_ = jmethod object_ "cameraBorderLeft" (\() -> (cameraBorderLeft_j0_impl (javaCast object_ :: GDUtil))) ()

cameraBorderLeft_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraBorderLeft_j0_super object_ = (cameraBorderLeft_j0_impl (javaCast object_ :: GDUtil))

cameraBorderLeft_j0_impl :: GDUtil -> IO (Int)
cameraBorderLeft_j0_impl this = do
        hoisted_N69397 <- (GDUtil.cameraX_j2 this "" 0)
        hoisted_N69430 <- (GDUtil.sceneWindowWidth this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N69397 - (jidiv hoisted_N69430 2)))) :: Int32) :: Int))


cameraBorderLeft_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraBorderLeft_j1 object_ a1 = jmethod object_ "cameraBorderLeft_1" (\() -> (cameraBorderLeft_j1_impl (javaCast object_ :: GDUtil))) () a1

cameraBorderLeft_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraBorderLeft_j1_super object_ a1 = (cameraBorderLeft_j1_impl (javaCast object_ :: GDUtil)) a1

cameraBorderLeft_j1_impl :: GDUtil -> String -> IO (Int)
cameraBorderLeft_j1_impl this !layer = do
        (GDUtil.cameraBorderLeft_j2 this layer 0)


cameraBorderTop_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraBorderTop_j1 object_ a1 = jmethod object_ "cameraBorderTop" (\() -> (cameraBorderTop_j1_impl (javaCast object_ :: GDUtil))) () a1

cameraBorderTop_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraBorderTop_j1_super object_ a1 = (cameraBorderTop_j1_impl (javaCast object_ :: GDUtil)) a1

cameraBorderTop_j1_impl :: GDUtil -> String -> IO (Int)
cameraBorderTop_j1_impl this !layer = do
        (GDUtil.cameraBorderTop_j2 this layer 0)


cameraBorderBottom_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraBorderBottom_j1 object_ a1 = jmethod object_ "cameraBorderBottom" (\() -> (cameraBorderBottom_j1_impl (javaCast object_ :: GDUtil))) () a1

cameraBorderBottom_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraBorderBottom_j1_super object_ a1 = (cameraBorderBottom_j1_impl (javaCast object_ :: GDUtil)) a1

cameraBorderBottom_j1_impl :: GDUtil -> String -> IO (Int)
cameraBorderBottom_j1_impl this !layer = do
        (GDUtil.cameraBorderBottom_j2 this layer 0)


cameraZoom :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Double)
cameraZoom object_ a1 a2 = jmethod object_ "cameraZoom" (\() -> (cameraZoom_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraZoom_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Double)
cameraZoom_super object_ a1 a2 = (cameraZoom_impl (javaCast object_ :: GDUtil)) a1 a2

cameraZoom_impl :: GDUtil -> String -> Int -> IO (Double)
cameraZoom_impl this !layer !camera = do
        hoisted_N69752 <- (GDSceneGlobals.hasCurrent)
        jpure ((if hoisted_N69752 then (jio (GDInstructionState.cameraZoom ((jget ((jio (GDSceneGlobals.current))).instructions)) layer)) else 1.0))


cameraBorderLeft_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraBorderLeft_j2 object_ a1 a2 = jmethod object_ "cameraBorderLeft_2" (\() -> (cameraBorderLeft_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraBorderLeft_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraBorderLeft_j2_super object_ a1 a2 = (cameraBorderLeft_j2_impl (javaCast object_ :: GDUtil)) a1 a2

cameraBorderLeft_j2_impl :: GDUtil -> String -> Int -> IO (Int)
cameraBorderLeft_j2_impl this !layer !camera = do
        hoisted_N69908 <- (GDUtil.cameraX_j2 this layer camera)
        hoisted_N69949 <- (GDUtil.sceneWindowWidth this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N69908 - (jidiv hoisted_N69949 2)))) :: Int32) :: Int))

-- The Java overloads of CameraBorderLeft by their parameter count
class JArity_GDUtil_cameraBorderLeft f_ where
    cameraBorderLeft :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_cameraBorderLeft (this_ -> IO r_) where
    cameraBorderLeft = cameraBorderLeft_j0
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (Int)) => JArity_GDUtil_cameraBorderLeft (this_ -> a1 -> IO r_) where
    cameraBorderLeft = cameraBorderLeft_j1
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_cameraBorderLeft (this_ -> a1 -> a2 -> IO r_) where
    cameraBorderLeft = cameraBorderLeft_j2


cameraBorderTop_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraBorderTop_j2 object_ a1 a2 = jmethod object_ "cameraBorderTop_2" (\() -> (cameraBorderTop_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraBorderTop_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraBorderTop_j2_super object_ a1 a2 = (cameraBorderTop_j2_impl (javaCast object_ :: GDUtil)) a1 a2

cameraBorderTop_j2_impl :: GDUtil -> String -> Int -> IO (Int)
cameraBorderTop_j2_impl this !layer !camera = do
        hoisted_N70052 <- (GDUtil.cameraY this layer camera)
        hoisted_N70093 <- (GDUtil.sceneWindowHeight this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N70052 - (jidiv hoisted_N70093 2)))) :: Int32) :: Int))


cameraBorderRight_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraBorderRight_j2 object_ a1 a2 = jmethod object_ "cameraBorderRight" (\() -> (cameraBorderRight_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraBorderRight_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraBorderRight_j2_super object_ a1 a2 = (cameraBorderRight_j2_impl (javaCast object_ :: GDUtil)) a1 a2

cameraBorderRight_j2_impl :: GDUtil -> String -> Int -> IO (Int)
cameraBorderRight_j2_impl this !layer !camera = do
        hoisted_N70196 <- (GDUtil.cameraBorderLeft_j2 this layer camera)
        hoisted_N70232 <- (GDUtil.sceneWindowWidth this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N70196 + hoisted_N70232))) :: Int32) :: Int))


cameraBorderBottom_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraBorderBottom_j2 object_ a1 a2 = jmethod object_ "cameraBorderBottom_2" (\() -> (cameraBorderBottom_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraBorderBottom_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraBorderBottom_j2_super object_ a1 a2 = (cameraBorderBottom_j2_impl (javaCast object_ :: GDUtil)) a1 a2

cameraBorderBottom_j2_impl :: GDUtil -> String -> Int -> IO (Int)
cameraBorderBottom_j2_impl this !layer !camera = do
        hoisted_N70329 <- (GDUtil.cameraBorderTop_j2 this layer camera)
        hoisted_N70365 <- (GDUtil.sceneWindowHeight this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N70329 + hoisted_N70365))) :: Int32) :: Int))


cameraBorderTop_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraBorderTop_j0 object_ = jmethod object_ "cameraBorderTop_0" (\() -> (cameraBorderTop_j0_impl (javaCast object_ :: GDUtil))) ()

cameraBorderTop_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraBorderTop_j0_super object_ = (cameraBorderTop_j0_impl (javaCast object_ :: GDUtil))

cameraBorderTop_j0_impl :: GDUtil -> IO (Int)
cameraBorderTop_j0_impl this = do
        hoisted_N70462 <- (GDUtil.cameraY this "" 0)
        hoisted_N70495 <- (GDUtil.sceneWindowHeight this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N70462 - (jidiv hoisted_N70495 2)))) :: Int32) :: Int))

-- The Java overloads of CameraBorderTop by their parameter count
class JArity_GDUtil_cameraBorderTop f_ where
    cameraBorderTop :: f_
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (Int)) => JArity_GDUtil_cameraBorderTop (this_ -> a1 -> IO r_) where
    cameraBorderTop = cameraBorderTop_j1
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_cameraBorderTop (this_ -> a1 -> a2 -> IO r_) where
    cameraBorderTop = cameraBorderTop_j2
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_cameraBorderTop (this_ -> IO r_) where
    cameraBorderTop = cameraBorderTop_j0


cameraBorderRight_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraBorderRight_j0 object_ = jmethod object_ "cameraBorderRight_0" (\() -> (cameraBorderRight_j0_impl (javaCast object_ :: GDUtil))) ()

cameraBorderRight_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraBorderRight_j0_super object_ = (cameraBorderRight_j0_impl (javaCast object_ :: GDUtil))

cameraBorderRight_j0_impl :: GDUtil -> IO (Int)
cameraBorderRight_j0_impl this = do
        hoisted_N70551 <- (GDUtil.cameraBorderLeft_j0 this)
        hoisted_N70565 <- (GDUtil.sceneWindowWidth this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N70551 + hoisted_N70565))) :: Int32) :: Int))


cameraBorderRight_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraBorderRight_j1 object_ a1 = jmethod object_ "cameraBorderRight_1" (\() -> (cameraBorderRight_j1_impl (javaCast object_ :: GDUtil))) () a1

cameraBorderRight_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraBorderRight_j1_super object_ a1 = (cameraBorderRight_j1_impl (javaCast object_ :: GDUtil)) a1

cameraBorderRight_j1_impl :: GDUtil -> String -> IO (Int)
cameraBorderRight_j1_impl this !layer = do
        width <- (GDUtil.sceneWindowWidth this)
        hoisted_N70664 <- (GDUtil.cameraX_j2 this layer 0)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint ((jint (hoisted_N70664 - (jidiv width 2))) + width))) :: Int32) :: Int))

-- The Java overloads of CameraBorderRight by their parameter count
class JArity_GDUtil_cameraBorderRight f_ where
    cameraBorderRight :: f_
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_cameraBorderRight (this_ -> a1 -> a2 -> IO r_) where
    cameraBorderRight = cameraBorderRight_j2
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_cameraBorderRight (this_ -> IO r_) where
    cameraBorderRight = cameraBorderRight_j0
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (Int)) => JArity_GDUtil_cameraBorderRight (this_ -> a1 -> IO r_) where
    cameraBorderRight = cameraBorderRight_j1


cameraBorderBottom_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraBorderBottom_j0 object_ = jmethod object_ "cameraBorderBottom_0" (\() -> (cameraBorderBottom_j0_impl (javaCast object_ :: GDUtil))) ()

cameraBorderBottom_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraBorderBottom_j0_super object_ = (cameraBorderBottom_j0_impl (javaCast object_ :: GDUtil))

cameraBorderBottom_j0_impl :: GDUtil -> IO (Int)
cameraBorderBottom_j0_impl this = do
        hoisted_N70789 <- (GDUtil.cameraBorderTop_j0 this)
        hoisted_N70803 <- (GDUtil.sceneWindowHeight this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N70789 + hoisted_N70803))) :: Int32) :: Int))

-- The Java overloads of CameraBorderBottom by their parameter count
class JArity_GDUtil_cameraBorderBottom f_ where
    cameraBorderBottom :: f_
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (Int)) => JArity_GDUtil_cameraBorderBottom (this_ -> a1 -> IO r_) where
    cameraBorderBottom = cameraBorderBottom_j1
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_cameraBorderBottom (this_ -> a1 -> a2 -> IO r_) where
    cameraBorderBottom = cameraBorderBottom_j2
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_cameraBorderBottom (this_ -> IO r_) where
    cameraBorderBottom = cameraBorderBottom_j0


cursorX_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
cursorX_j0 object_ = jmethod object_ "cursorX" (\() -> (cursorX_j0_impl (javaCast object_ :: GDUtil))) ()

cursorX_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
cursorX_j0_super object_ = (cursorX_j0_impl (javaCast object_ :: GDUtil))

cursorX_j0_impl :: GDUtil -> IO (Int)
cursorX_j0_impl this = do
        hoisted_N70853 <- (GDUtil.mouseX_j0 this)
        hoisted_N70867 <- (GDUtil.cameraBorderLeft_j0 this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N70853 + hoisted_N70867))) :: Int32) :: Int))


cursorY_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
cursorY_j0 object_ = jmethod object_ "cursorY" (\() -> (cursorY_j0_impl (javaCast object_ :: GDUtil))) ()

cursorY_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
cursorY_j0_super object_ = (cursorY_j0_impl (javaCast object_ :: GDUtil))

cursorY_j0_impl :: GDUtil -> IO (Int)
cursorY_j0_impl this = do
        hoisted_N70917 <- (GDUtil.mouseY_j0 this)
        hoisted_N70931 <- (GDUtil.cameraBorderTop_j0 this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N70917 + hoisted_N70931))) :: Int32) :: Int))


cursorX_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cursorX_j2 object_ a1 a2 = jmethod object_ "cursorX_2" (\() -> (cursorX_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

cursorX_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cursorX_j2_super object_ a1 a2 = (cursorX_j2_impl (javaCast object_ :: GDUtil)) a1 a2

cursorX_j2_impl :: GDUtil -> String -> Int -> IO (Int)
cursorX_j2_impl this !layer !camera = do
        hoisted_N70981 <- (GDUtil.mouseX_j0 this)
        hoisted_N70995 <- (GDUtil.cameraBorderLeft_j2 this layer camera)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N70981 + hoisted_N70995))) :: Int32) :: Int))

-- The Java overloads of CursorX by their parameter count
class JArity_GDUtil_cursorX f_ where
    cursorX :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_cursorX (this_ -> IO r_) where
    cursorX = cursorX_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_cursorX (this_ -> a1 -> a2 -> IO r_) where
    cursorX = cursorX_j2


cursorY_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cursorY_j2 object_ a1 a2 = jmethod object_ "cursorY_2" (\() -> (cursorY_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

cursorY_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cursorY_j2_super object_ a1 a2 = (cursorY_j2_impl (javaCast object_ :: GDUtil)) a1 a2

cursorY_j2_impl :: GDUtil -> String -> Int -> IO (Int)
cursorY_j2_impl this !layer !camera = do
        hoisted_N71114 <- (GDUtil.mouseY_j0 this)
        hoisted_N71128 <- (GDUtil.cameraBorderTop_j2 this layer camera)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N71114 + hoisted_N71128))) :: Int32) :: Int))

-- The Java overloads of CursorY by their parameter count
class JArity_GDUtil_cursorY f_ where
    cursorY :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_cursorY (this_ -> IO r_) where
    cursorY = cursorY_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_cursorY (this_ -> a1 -> a2 -> IO r_) where
    cursorY = cursorY_j2


-- Java overloads of Random: calls the overload for the types of the arguments
random :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
random this a1
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (random_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Double) = fmap jtoObject (random_overload2 this (javaCast a1 :: Double))
    | jisWidenedArgument a1 (javaNull :: Double) = fmap jtoObject (random_overload2 this (jwidenArgument a1 :: Double))
    | otherwise = fmap jtoObject (random_overload2 this (javaCast a1 :: Double))

random_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
random_overload1 object_ a1 = jmethod object_ "random_overload1" (\() -> (random_overload1_impl (javaCast object_ :: GDUtil))) () a1

random_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
random_overload1_super object_ a1 = (random_overload1_impl (javaCast object_ :: GDUtil)) a1

random_overload1_impl :: GDUtil -> Int -> IO (Int)
random_overload1_impl this !range = do
        (MyRandomFactory.getAbsoluteNextInt ((jget (this).randomFactory)) (jint (range + 1)))


distanceBetweenPositions :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> IO (Double)
distanceBetweenPositions object_ a1 a2 a3 a4 = jmethod object_ "distanceBetweenPositions" (\() -> (distanceBetweenPositions_impl (javaCast object_ :: GDUtil))) () a1 a2 a3 a4

distanceBetweenPositions_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> IO (Double)
distanceBetweenPositions_super object_ a1 a2 a3 a4 = (distanceBetweenPositions_impl (javaCast object_ :: GDUtil)) a1 a2 a3 a4

distanceBetweenPositions_impl :: GDUtil -> Double -> Double -> Double -> Double -> IO (Double)
distanceBetweenPositions_impl this !x !y !otherX !otherY = do
        dx <- jpure ((otherX - x))
        dy <- jpure ((otherY - y))
        jpure ((Prelude.sqrt ((dx * dx) + (dy * dy))))


lerp :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> IO (Int)
lerp object_ a1 a2 a3 = jmethod object_ "lerp" (\() -> (lerp_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

lerp_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> IO (Int)
lerp_super object_ a1 a2 a3 = (lerp_impl (javaCast object_ :: GDUtil)) a1 a2 a3

lerp_impl :: GDUtil -> Int -> Int -> Double -> IO (Int)
lerp_impl this !start !end !fraction = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral start)) + ((((Prelude.fromIntegral end) - ((Prelude.fromIntegral start)))) * fraction)))))) :: Int32) :: Int))


-- Java overloads of RandomWithStep: calls the overload for the types of the arguments
randomWithStep :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o2, JavaObjectClass o3) => this_ -> o1 -> o2 -> o3 -> IO (JavaObject)
randomWithStep this a1 a2 a3
    | joverloadMatches a1 (javaNull :: Double) && joverloadMatches a2 (javaNull :: Double) && joverloadMatches a3 (javaNull :: Double) = fmap jtoObject (randomWithStep_overload1 this (javaCast a1 :: Double) (javaCast a2 :: Double) (javaCast a3 :: Double))
    | joverloadMatches a1 (javaNull :: Int) && joverloadMatches a2 (javaNull :: Int) && joverloadMatches a3 (javaNull :: Int) = fmap jtoObject (randomWithStep_overload2 this (javaCast a1 :: Int) (javaCast a2 :: Int) (javaCast a3 :: Int))
    | jisWidenedArgument a1 (javaNull :: Double) && jisWidenedArgument a2 (javaNull :: Double) && jisWidenedArgument a3 (javaNull :: Double) = fmap jtoObject (randomWithStep_overload1 this (jwidenArgument a1 :: Double) (jwidenArgument a2 :: Double) (jwidenArgument a3 :: Double))
    | otherwise = fmap jtoObject (randomWithStep_overload2 this (javaCast a1 :: Int) (javaCast a2 :: Int) (javaCast a3 :: Int))

randomWithStep_overload1 :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (Double)
randomWithStep_overload1 object_ a1 a2 a3 = jmethod object_ "randomWithStep_overload1" (\() -> (randomWithStep_overload1_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

randomWithStep_overload1_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (Double)
randomWithStep_overload1_super object_ a1 a2 a3 = (randomWithStep_overload1_impl (javaCast object_ :: GDUtil)) a1 a2 a3

randomWithStep_overload1_impl :: GDUtil -> Double -> Double -> Double -> IO (Double)
randomWithStep_overload1_impl this !min !max !step = do
    javaCatchReturn $ do
        when ((max <= min) || (step <= ((0 :: Double)))) $ do
            javaReturn (min :: Double)
        intervals <- jpure ((((max - min)) / step))
        choices <- jpure (((Prelude.fromIntegral (Prelude.floor (intervals + (julp intervals)) :: Integer) :: Double) + ((1 :: Double))))
        hoisted_N72178 <- jrandom
        jpure ((jmin (max) (min + ((Prelude.fromIntegral (Prelude.floor (hoisted_N72178 * choices) :: Integer) :: Double) * step))))


randomWithStep_overload2 :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (Int)
randomWithStep_overload2 object_ a1 a2 a3 = jmethod object_ "randomWithStep_overload2" (\() -> (randomWithStep_overload2_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

randomWithStep_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (Int)
randomWithStep_overload2_super object_ a1 a2 a3 = (randomWithStep_overload2_impl (javaCast object_ :: GDUtil)) a1 a2 a3

randomWithStep_overload2_impl :: GDUtil -> Int -> Int -> Int -> IO (Int)
randomWithStep_overload2_impl this !min !max !step = do
    javaCatchReturn $ do
        when (max <= min) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (min) :: Int32) :: Int) :: Int)
        stride <- jpure ((Prelude.fromIntegral (jmax (1) (step))))
        choices <- jpure (((jldiv (((Prelude.fromIntegral max) - ((Prelude.fromIntegral min)))) stride) + ((1 :: Int64))))
        when (choices <= ((Prelude.fromIntegral (2147483647 :: Int)))) $ do
            hoisted_N72623 <- (GDUtil.random_overload1 this (jint ((jint (Prelude.fromIntegral choices)) - 1)))
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral ((((Prelude.fromIntegral min)) + (((Prelude.fromIntegral hoisted_N72623)) * stride)))))) :: Int32) :: Int) :: Int)
        hoisted_N72743 <- jrandom
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral ((((Prelude.fromIntegral min)) + ((jd2l ((hoisted_N72743 * ((Prelude.fromIntegral choices))))) * stride)))))) :: Int32) :: Int))


randomFloat :: (JavaObjectClass this_) => this_ -> Double -> IO (Float)
randomFloat object_ a1 = jmethod object_ "randomFloat" (\() -> (randomFloat_impl (javaCast object_ :: GDUtil))) () a1

randomFloat_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Float)
randomFloat_super object_ a1 = (randomFloat_impl (javaCast object_ :: GDUtil)) a1

randomFloat_impl :: GDUtil -> Double -> IO (Float)
randomFloat_impl this !range = do
    javaCatchReturn $ do
        when (range <= ((0 :: Double))) $ do
            javaReturn ((0 :: Float) :: Float)
        (GDUtil.random_overload2 this range)


random_overload2 :: (JavaObjectClass this_) => this_ -> Double -> IO (Float)
random_overload2 object_ a1 = jmethod object_ "random_overload2" (\() -> (random_overload2_impl (javaCast object_ :: GDUtil))) () a1

random_overload2_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Float)
random_overload2_super object_ a1 = (random_overload2_impl (javaCast object_ :: GDUtil)) a1

random_overload2_impl :: GDUtil -> Double -> IO (Float)
random_overload2_impl this !range = do
        hoisted_N73037 <- (MyRandomFactory.getAbsoluteNextInt ((jget (this).randomFactory)) (jd2i ((range * ((1000 :: Double))))))
        jpure ((((Prelude.fromIntegral hoisted_N73037)) / ((1000 :: Float))))


-- Java overloads of RandomFloatInRange: calls the overload for the types of the arguments
randomFloatInRange :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o2) => this_ -> o1 -> o2 -> IO (Float)
randomFloatInRange this a1 a2
    | joverloadMatches a1 (javaNull :: Double) && joverloadMatches a2 (javaNull :: Double) = randomFloatInRange_overload1 this (javaCast a1 :: Double) (javaCast a2 :: Double)
    | joverloadMatches a1 (javaNull :: Float) && joverloadMatches a2 (javaNull :: Float) = randomFloatInRange_overload2 this (javaCast a1 :: Float) (javaCast a2 :: Float)
    | jisWidenedArgument a1 (javaNull :: Double) && jisWidenedArgument a2 (javaNull :: Double) = randomFloatInRange_overload1 this (jwidenArgument a1 :: Double) (jwidenArgument a2 :: Double)
    | jisWidenedArgument a1 (javaNull :: Float) && jisWidenedArgument a2 (javaNull :: Float) = randomFloatInRange_overload2 this (jwidenArgument a1 :: Float) (jwidenArgument a2 :: Float)
    | otherwise = randomFloatInRange_overload2 this (javaCast a1 :: Float) (javaCast a2 :: Float)

randomFloatInRange_overload1 :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Float)
randomFloatInRange_overload1 object_ a1 a2 = jmethod object_ "randomFloatInRange_overload1" (\() -> (randomFloatInRange_overload1_impl (javaCast object_ :: GDUtil))) () a1 a2

randomFloatInRange_overload1_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Float)
randomFloatInRange_overload1_super object_ a1 a2 = (randomFloatInRange_overload1_impl (javaCast object_ :: GDUtil)) a1 a2

randomFloatInRange_overload1_impl :: GDUtil -> Double -> Double -> IO (Float)
randomFloatInRange_overload1_impl this !min !max = do
        next <- jpure (((max - min)))
        nextF <- jpure (((jd2f next) * ((1000 :: Float))))
        nextI <- jpure ((jroundf nextF))
        random <- (MyRandomFactory.getAbsoluteNextInt ((jget (this).randomFactory)) nextI)
        randomF <- jpure ((Prelude.fromIntegral random))
        result <- jpure (((jd2f min) + ((randomF / ((1000 :: Float))))))
        jpure (result)


randomFloatInRange_overload2 :: (JavaObjectClass this_) => this_ -> Float -> Float -> IO (Float)
randomFloatInRange_overload2 object_ a1 a2 = jmethod object_ "randomFloatInRange_overload2" (\() -> (randomFloatInRange_overload2_impl (javaCast object_ :: GDUtil))) () a1 a2

randomFloatInRange_overload2_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> IO (Float)
randomFloatInRange_overload2_super object_ a1 a2 = (randomFloatInRange_overload2_impl (javaCast object_ :: GDUtil)) a1 a2

randomFloatInRange_overload2_impl :: GDUtil -> Float -> Float -> IO (Float)
randomFloatInRange_overload2_impl this !min !max = do
        nextF <- jpure ((((max - min)) * ((1000 :: Float))))
        nextI <- jpure ((jroundf nextF))
        random <- (MyRandomFactory.getAbsoluteNextInt ((jget (this).randomFactory)) nextI)
        randomF <- jpure ((Prelude.fromIntegral random))
        result <- jpure ((min + ((randomF / ((1000 :: Float))))))
        jpure (result)


-- Java overloads of Variable: calls the overload for the types of the arguments
variable :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
variable this a1
    | joverloadExact a1 (javaNull :: String) = fmap jtoObject (variable_overload4 this (javaCast a1 :: String))
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (variable_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (variable_overload2 this (javaCast a1 :: Float))
    | joverloadMatches a1 (javaNull :: Double) = fmap jtoObject (variable_overload3 this (javaCast a1 :: Double))
    | joverloadMatches a1 (javaNull :: String) = fmap jtoObject (variable_overload4 this (javaCast a1 :: String))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (variable_overload2 this (jwidenArgument a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Double) = fmap jtoObject (variable_overload3 this (jwidenArgument a1 :: Double))
    | otherwise = fmap jtoObject (variable_overload4 this (javaCast a1 :: String))

variable_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
variable_overload1 object_ a1 = jmethod object_ "variable_overload1" (\() -> (variable_overload1_impl (javaCast object_ :: GDUtil))) () a1

variable_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
variable_overload1_super object_ a1 = (variable_overload1_impl (javaCast object_ :: GDUtil)) a1

variable_overload1_impl :: GDUtil -> Int -> IO (Int)
variable_overload1_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


variable_overload2 :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
variable_overload2 object_ a1 = jmethod object_ "variable_overload2" (\() -> (variable_overload2_impl (javaCast object_ :: GDUtil))) () a1

variable_overload2_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
variable_overload2_super object_ a1 = (variable_overload2_impl (javaCast object_ :: GDUtil)) a1

variable_overload2_impl :: GDUtil -> Float -> IO (Float)
variable_overload2_impl this !value = do
        jpure (value)


variable_overload3 :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
variable_overload3 object_ a1 = jmethod object_ "variable_overload3" (\() -> (variable_overload3_impl (javaCast object_ :: GDUtil))) () a1

variable_overload3_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
variable_overload3_super object_ a1 = (variable_overload3_impl (javaCast object_ :: GDUtil)) a1

variable_overload3_impl :: GDUtil -> Double -> IO (Double)
variable_overload3_impl this !value = do
        jpure (value)


variable_overload4 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
variable_overload4 object_ a1 = jmethod object_ "variable_overload4" (\() -> (variable_overload4_impl (javaCast object_ :: GDUtil))) () a1

variable_overload4_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
variable_overload4_super object_ a1 = (variable_overload4_impl (javaCast object_ :: GDUtil)) a1

variable_overload4_impl :: GDUtil -> String -> IO (String)
variable_overload4_impl this !value = do
        jpure (value)


-- Java overloads of VariableString: calls the overload for the types of the arguments
variableString :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
variableString this a1
    | joverloadExact a1 (javaNull :: String) = fmap jtoObject (variableString_overload1 this (javaCast a1 :: String))
    | joverloadMatches a1 (javaNull :: String) = fmap jtoObject (variableString_overload1 this (javaCast a1 :: String))
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (variableString_overload3 this (javaCast a1 :: Int))
    | otherwise = fmap jtoObject (variableString_overload2 this a1)

variableString_overload1 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
variableString_overload1 object_ a1 = jmethod object_ "variableString_overload1" (\() -> (variableString_overload1_impl (javaCast object_ :: GDUtil))) () a1

variableString_overload1_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
variableString_overload1_super object_ a1 = (variableString_overload1_impl (javaCast object_ :: GDUtil)) a1

variableString_overload1_impl :: GDUtil -> String -> IO (String)
variableString_overload1_impl this !string = do
        jpure (string)


variableString_overload2 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
variableString_overload2 object_ a1 = jmethod object_ "variableString_overload2" (\() -> (variableString_overload2_impl (javaCast object_ :: GDUtil))) () (jtoObject a1)

variableString_overload2_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
variableString_overload2_super object_ a1 = (variableString_overload2_impl (javaCast object_ :: GDUtil)) (jtoObject a1)

variableString_overload2_impl :: GDUtil -> JavaObject -> IO (String)
variableString_overload2_impl this anyTypeObject_ = do
        let anyType = jtoObject anyTypeObject_
        (Any.toString anyType)


variableString_overload3 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
variableString_overload3 object_ a1 = jmethod object_ "variableString_overload3" (\() -> (variableString_overload3_impl (javaCast object_ :: GDUtil))) () a1

variableString_overload3_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
variableString_overload3_super object_ a1 = (variableString_overload3_impl (javaCast object_ :: GDUtil)) a1

variableString_overload3_impl :: GDUtil -> Int -> IO (Int)
variableString_overload3_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


-- Java overloads of VariableChildCount: calls the overload for the types of the arguments
variableChildCount :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Int)
variableChildCount this a1
    | joverloadMatches a1 (javaNull :: JavaArray (String)) = variableChildCount_overload1 this (javaCast a1 :: JavaArray (String))
    | joverloadMatches a1 (javaNull :: JavaArray (Int)) = variableChildCount_overload2 this (javaCast a1 :: JavaArray (Int))
    | otherwise = variableChildCount_overload2 this (javaCast a1 :: JavaArray (Int))

variableChildCount_overload1 :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Int)
variableChildCount_overload1 object_ a1 = jmethod object_ "variableChildCount_overload1" (\() -> (variableChildCount_overload1_impl (javaCast object_ :: GDUtil))) () a1

variableChildCount_overload1_super :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Int)
variableChildCount_overload1_super object_ a1 = (variableChildCount_overload1_impl (javaCast object_ :: GDUtil)) a1

variableChildCount_overload1_impl :: GDUtil -> JavaArray (String) -> IO (Int)
variableChildCount_overload1_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


variableChildCount_overload2 :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (Int)
variableChildCount_overload2 object_ a1 = jmethod object_ "variableChildCount_overload2" (\() -> (variableChildCount_overload2_impl (javaCast object_ :: GDUtil))) () a1

variableChildCount_overload2_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (Int)
variableChildCount_overload2_super object_ a1 = (variableChildCount_overload2_impl (javaCast object_ :: GDUtil)) a1

variableChildCount_overload2_impl :: GDUtil -> JavaArray (Int) -> IO (Int)
variableChildCount_overload2_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


-- Java overloads of GlobalVariable: calls the overload for the types of the arguments
globalVariable :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
globalVariable this a1
    | joverloadExact a1 (javaNull :: String) = fmap jtoObject (globalVariable_overload1 this (javaCast a1 :: String))
    | joverloadMatches a1 (javaNull :: String) = fmap jtoObject (globalVariable_overload1 this (javaCast a1 :: String))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (globalVariable_overload2 this (javaCast a1 :: Float))
    | joverloadMatches a1 (javaNull :: Int64) = fmap jtoObject (globalVariable_overload3 this (javaCast a1 :: Int64))
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (globalVariable_overload4 this (javaCast a1 :: Int))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (globalVariable_overload2 this (jwidenArgument a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Int64) = fmap jtoObject (globalVariable_overload3 this (jwidenArgument a1 :: Int64))
    | otherwise = fmap jtoObject (globalVariable_overload4 this (javaCast a1 :: Int))

globalVariable_overload1 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVariable_overload1 object_ a1 = jmethod object_ "globalVariable_overload1" (\() -> (globalVariable_overload1_impl (javaCast object_ :: GDUtil))) () a1

globalVariable_overload1_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVariable_overload1_super object_ a1 = (globalVariable_overload1_impl (javaCast object_ :: GDUtil)) a1

globalVariable_overload1_impl :: GDUtil -> String -> IO (String)
globalVariable_overload1_impl this !value = do
        jpure (value)


globalVariable_overload2 :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
globalVariable_overload2 object_ a1 = jmethod object_ "globalVariable_overload2" (\() -> (globalVariable_overload2_impl (javaCast object_ :: GDUtil))) () a1

globalVariable_overload2_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
globalVariable_overload2_super object_ a1 = (globalVariable_overload2_impl (javaCast object_ :: GDUtil)) a1

globalVariable_overload2_impl :: GDUtil -> Float -> IO (Float)
globalVariable_overload2_impl this !value = do
        jpure (value)


globalVariable_overload3 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
globalVariable_overload3 object_ a1 = jmethod object_ "globalVariable_overload3" (\() -> (globalVariable_overload3_impl (javaCast object_ :: GDUtil))) () a1

globalVariable_overload3_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
globalVariable_overload3_super object_ a1 = (globalVariable_overload3_impl (javaCast object_ :: GDUtil)) a1

globalVariable_overload3_impl :: GDUtil -> Int64 -> IO (Int64)
globalVariable_overload3_impl this !value = do
        jpure (value)


globalVariable_overload4 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
globalVariable_overload4 object_ a1 = jmethod object_ "globalVariable_overload4" (\() -> (globalVariable_overload4_impl (javaCast object_ :: GDUtil))) () a1

globalVariable_overload4_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
globalVariable_overload4_super object_ a1 = (globalVariable_overload4_impl (javaCast object_ :: GDUtil)) a1

globalVariable_overload4_impl :: GDUtil -> Int -> IO (Int)
globalVariable_overload4_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


-- Java overloads of GlobalVariableString: calls the overload for the types of the arguments
globalVariableString :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
globalVariableString this a1
    | joverloadExact a1 (javaNull :: String) = globalVariableString_overload3 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: Int) = globalVariableString_overload1 this (javaCast a1 :: Int)
    | joverloadMatches a1 (javaNull :: Int64) = globalVariableString_overload2 this (javaCast a1 :: Int64)
    | joverloadMatches a1 (javaNull :: String) = globalVariableString_overload3 this (javaCast a1 :: String)
    | jisWidenedArgument a1 (javaNull :: Int64) = globalVariableString_overload2 this (jwidenArgument a1 :: Int64)
    | otherwise = globalVariableString_overload3 this (javaCast a1 :: String)

globalVariableString_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
globalVariableString_overload1 object_ a1 = jmethod object_ "globalVariableString_overload1" (\() -> (globalVariableString_overload1_impl (javaCast object_ :: GDUtil))) () a1

globalVariableString_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
globalVariableString_overload1_super object_ a1 = (globalVariableString_overload1_impl (javaCast object_ :: GDUtil)) a1

globalVariableString_overload1_impl :: GDUtil -> Int -> IO (String)
globalVariableString_overload1_impl this !value = do
        jpure ((javaToString value))


globalVariableString_overload2 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
globalVariableString_overload2 object_ a1 = jmethod object_ "globalVariableString_overload2" (\() -> (globalVariableString_overload2_impl (javaCast object_ :: GDUtil))) () a1

globalVariableString_overload2_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
globalVariableString_overload2_super object_ a1 = (globalVariableString_overload2_impl (javaCast object_ :: GDUtil)) a1

globalVariableString_overload2_impl :: GDUtil -> Int64 -> IO (String)
globalVariableString_overload2_impl this !value = do
        jpure ((javaToString value))


globalVariableString_overload3 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVariableString_overload3 object_ a1 = jmethod object_ "globalVariableString_overload3" (\() -> (globalVariableString_overload3_impl (javaCast object_ :: GDUtil))) () a1

globalVariableString_overload3_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVariableString_overload3_super object_ a1 = (globalVariableString_overload3_impl (javaCast object_ :: GDUtil)) a1

globalVariableString_overload3_impl :: GDUtil -> String -> IO (String)
globalVariableString_overload3_impl this !value = do
        jpure (value)


-- Java overloads of GlobalVariableChildCount: calls the overload for the types of the arguments
globalVariableChildCount :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Int)
globalVariableChildCount this a1
    | joverloadMatches a1 (javaNull :: JavaArray (String)) = globalVariableChildCount_overload1 this (javaCast a1 :: JavaArray (String))
    | joverloadMatches a1 (javaNull :: JavaArray (Int)) = globalVariableChildCount_overload2 this (javaCast a1 :: JavaArray (Int))
    | joverloadMatches a1 (javaNull :: JavaArray (Int64)) = globalVariableChildCount_overload3 this (javaCast a1 :: JavaArray (Int64))
    | otherwise = globalVariableChildCount_overload3 this (javaCast a1 :: JavaArray (Int64))

globalVariableChildCount_overload1 :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Int)
globalVariableChildCount_overload1 object_ a1 = jmethod object_ "globalVariableChildCount_overload1" (\() -> (globalVariableChildCount_overload1_impl (javaCast object_ :: GDUtil))) () a1

globalVariableChildCount_overload1_super :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Int)
globalVariableChildCount_overload1_super object_ a1 = (globalVariableChildCount_overload1_impl (javaCast object_ :: GDUtil)) a1

globalVariableChildCount_overload1_impl :: GDUtil -> JavaArray (String) -> IO (Int)
globalVariableChildCount_overload1_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


globalVariableChildCount_overload2 :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (Int)
globalVariableChildCount_overload2 object_ a1 = jmethod object_ "globalVariableChildCount_overload2" (\() -> (globalVariableChildCount_overload2_impl (javaCast object_ :: GDUtil))) () a1

globalVariableChildCount_overload2_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (Int)
globalVariableChildCount_overload2_super object_ a1 = (globalVariableChildCount_overload2_impl (javaCast object_ :: GDUtil)) a1

globalVariableChildCount_overload2_impl :: GDUtil -> JavaArray (Int) -> IO (Int)
globalVariableChildCount_overload2_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


globalVariableChildCount_overload3 :: (JavaObjectClass this_) => this_ -> JavaArray (Int64) -> IO (Int)
globalVariableChildCount_overload3 object_ a1 = jmethod object_ "globalVariableChildCount_overload3" (\() -> (globalVariableChildCount_overload3_impl (javaCast object_ :: GDUtil))) () a1

globalVariableChildCount_overload3_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int64) -> IO (Int)
globalVariableChildCount_overload3_super object_ a1 = (globalVariableChildCount_overload3_impl (javaCast object_ :: GDUtil)) a1

globalVariableChildCount_overload3_impl :: GDUtil -> JavaArray (Int64) -> IO (Int)
globalVariableChildCount_overload3_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


-- Java overloads of GlobalVarToJSON: calls the overload for the types of the arguments
globalVarToJSON :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
globalVarToJSON this a1
    | joverloadExact a1 (javaNull :: String) = globalVarToJSON_overload1 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: String) = globalVarToJSON_overload1 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: Int) = globalVarToJSON_overload2 this (javaCast a1 :: Int)
    | joverloadMatches a1 (javaNull :: Int64) = globalVarToJSON_overload3 this (javaCast a1 :: Int64)
    | jisWidenedArgument a1 (javaNull :: Int64) = globalVarToJSON_overload3 this (jwidenArgument a1 :: Int64)
    | otherwise = globalVarToJSON_overload3 this (javaCast a1 :: Int64)

globalVarToJSON_overload1 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVarToJSON_overload1 object_ a1 = jmethod object_ "globalVarToJSON_overload1" (\() -> (globalVarToJSON_overload1_impl (javaCast object_ :: GDUtil))) () a1

globalVarToJSON_overload1_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
globalVarToJSON_overload1_super object_ a1 = (globalVarToJSON_overload1_impl (javaCast object_ :: GDUtil)) a1

globalVarToJSON_overload1_impl :: GDUtil -> String -> IO (String)
globalVarToJSON_overload1_impl this !value = do
        jpure (value)


globalVarToJSON_overload2 :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
globalVarToJSON_overload2 object_ a1 = jmethod object_ "globalVarToJSON_overload2" (\() -> (globalVarToJSON_overload2_impl (javaCast object_ :: GDUtil))) () a1

globalVarToJSON_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
globalVarToJSON_overload2_super object_ a1 = (globalVarToJSON_overload2_impl (javaCast object_ :: GDUtil)) a1

globalVarToJSON_overload2_impl :: GDUtil -> Int -> IO (String)
globalVarToJSON_overload2_impl this !value = do
        jpure ((javaToString value))


globalVarToJSON_overload3 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
globalVarToJSON_overload3 object_ a1 = jmethod object_ "globalVarToJSON_overload3" (\() -> (globalVarToJSON_overload3_impl (javaCast object_ :: GDUtil))) () a1

globalVarToJSON_overload3_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
globalVarToJSON_overload3_super object_ a1 = (globalVarToJSON_overload3_impl (javaCast object_ :: GDUtil)) a1

globalVarToJSON_overload3_impl :: GDUtil -> Int64 -> IO (String)
globalVarToJSON_overload3_impl this !value = do
        jpure ((javaToString value))


toJSONType :: (JavaObjectClass this_) => this_ -> GDStructure.GDStructure -> IO (Int)
toJSONType object_ a1 = jmethod object_ "toJSONType" (\() -> (toJSONType_impl (javaCast object_ :: GDUtil))) () a1

toJSONType_super :: (JavaObjectClass this_) => this_ -> GDStructure.GDStructure -> IO (Int)
toJSONType_super object_ a1 = (toJSONType_impl (javaCast object_ :: GDUtil)) a1

toJSONType_impl :: GDUtil -> GDStructure.GDStructure -> IO (Int)
toJSONType_impl this value = do
        (GDStructure.getJSONType value)


-- Java overloads of ToJSON: calls the overload for the types of the arguments
toJSON :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
toJSON this a1
    | joverloadExact a1 (javaNull :: GDStructure.GDStructure) = toJSON_overload1 this (javaCast a1 :: GDStructure.GDStructure)
    | joverloadExact a1 (javaNull :: String) = toJSON_overload2 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: GDStructure.GDStructure) = toJSON_overload1 this (javaCast a1 :: GDStructure.GDStructure)
    | joverloadMatches a1 (javaNull :: String) = toJSON_overload2 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: Int) = toJSON_overload3 this (javaCast a1 :: Int)
    | joverloadMatches a1 (javaNull :: Int64) = toJSON_overload4 this (javaCast a1 :: Int64)
    | jisWidenedArgument a1 (javaNull :: Int64) = toJSON_overload4 this (jwidenArgument a1 :: Int64)
    | otherwise = toJSON_overload4 this (javaCast a1 :: Int64)

toJSON_overload1 :: (JavaObjectClass this_) => this_ -> GDStructure.GDStructure -> IO (String)
toJSON_overload1 object_ a1 = jmethod object_ "toJSON_overload1" (\() -> (toJSON_overload1_impl (javaCast object_ :: GDUtil))) () a1

toJSON_overload1_super :: (JavaObjectClass this_) => this_ -> GDStructure.GDStructure -> IO (String)
toJSON_overload1_super object_ a1 = (toJSON_overload1_impl (javaCast object_ :: GDUtil)) a1

toJSON_overload1_impl :: GDUtil -> GDStructure.GDStructure -> IO (String)
toJSON_overload1_impl this value = do
        (GDStructure.toJSONAsString value)


toJSON_overload2 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
toJSON_overload2 object_ a1 = jmethod object_ "toJSON_overload2" (\() -> (toJSON_overload2_impl (javaCast object_ :: GDUtil))) () a1

toJSON_overload2_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
toJSON_overload2_super object_ a1 = (toJSON_overload2_impl (javaCast object_ :: GDUtil)) a1

toJSON_overload2_impl :: GDUtil -> String -> IO (String)
toJSON_overload2_impl this !value = do
        jpure (value)


toJSON_overload3 :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
toJSON_overload3 object_ a1 = jmethod object_ "toJSON_overload3" (\() -> (toJSON_overload3_impl (javaCast object_ :: GDUtil))) () a1

toJSON_overload3_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
toJSON_overload3_super object_ a1 = (toJSON_overload3_impl (javaCast object_ :: GDUtil)) a1

toJSON_overload3_impl :: GDUtil -> Int -> IO (String)
toJSON_overload3_impl this !value = do
        jpure ((javaToString value))


toJSON_overload4 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
toJSON_overload4 object_ a1 = jmethod object_ "toJSON_overload4" (\() -> (toJSON_overload4_impl (javaCast object_ :: GDUtil))) () a1

toJSON_overload4_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
toJSON_overload4_super object_ a1 = (toJSON_overload4_impl (javaCast object_ :: GDUtil)) a1

toJSON_overload4_impl :: GDUtil -> Int64 -> IO (String)
toJSON_overload4_impl this !value = do
        jpure ((javaToString value))


sceneInstancesCount :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
sceneInstancesCount object_ a1 = jmethod object_ "sceneInstancesCount" (\() -> (sceneInstancesCount_impl (javaCast object_ :: GDUtil))) () a1

sceneInstancesCount_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
sceneInstancesCount_super object_ a1 = (sceneInstancesCount_impl (javaCast object_ :: GDUtil)) a1

sceneInstancesCount_impl :: GDUtil -> Int -> IO (Int)
sceneInstancesCount_impl this !size = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (size) :: Int32) :: Int))


mouseX_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
mouseX_j0 object_ = jmethod object_ "mouseX" (\() -> (mouseX_j0_impl (javaCast object_ :: GDUtil))) ()

mouseX_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
mouseX_j0_super object_ = (mouseX_j0_impl (javaCast object_ :: GDUtil))

mouseX_j0_impl :: GDUtil -> IO (Int)
mouseX_j0_impl this = do
        (GPoint.getX ((jget ((jget (this).gameGlobalsFactory)).point)))


mouseY_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
mouseY_j0 object_ = jmethod object_ "mouseY" (\() -> (mouseY_j0_impl (javaCast object_ :: GDUtil))) ()

mouseY_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
mouseY_j0_super object_ = (mouseY_j0_impl (javaCast object_ :: GDUtil))

mouseY_j0_impl :: GDUtil -> IO (Int)
mouseY_j0_impl this = do
        (GPoint.getY ((jget ((jget (this).gameGlobalsFactory)).point)))


mouseX_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
mouseX_j2 object_ a1 a2 = jmethod object_ "mouseX_2" (\() -> (mouseX_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

mouseX_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
mouseX_j2_super object_ a1 a2 = (mouseX_j2_impl (javaCast object_ :: GDUtil)) a1 a2

mouseX_j2_impl :: GDUtil -> String -> Int -> IO (Int)
mouseX_j2_impl this !layer !camera = do
        hoisted_N76343 <- (GDSceneGlobals.hasCurrent)
        zoom <- jpure ((if hoisted_N76343 then (jio (GDInstructionState.cameraZoom ((jget ((jio (GDSceneGlobals.current))).instructions)) layer)) else 1.0))
        hoisted_N76452 <- (GDUtil.mouseX_j0 this)
        hoisted_N76471 <- (GDUtil.sceneWindowWidth this)
        offset <- jpure ((jint (hoisted_N76452 - (jidiv hoisted_N76471 2))))
        hoisted_N76512 <- (GDUtil.cameraX_j2 this layer camera)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N76512 + (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral offset)) / zoom))))))) :: Int32) :: Int))

-- The Java overloads of MouseX by their parameter count
class JArity_GDUtil_mouseX f_ where
    mouseX :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_mouseX (this_ -> IO r_) where
    mouseX = mouseX_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_mouseX (this_ -> a1 -> a2 -> IO r_) where
    mouseX = mouseX_j2


mouseY_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
mouseY_j2 object_ a1 a2 = jmethod object_ "mouseY_2" (\() -> (mouseY_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

mouseY_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
mouseY_j2_super object_ a1 a2 = (mouseY_j2_impl (javaCast object_ :: GDUtil)) a1 a2

mouseY_j2_impl :: GDUtil -> String -> Int -> IO (Int)
mouseY_j2_impl this !layer !camera = do
        hoisted_N76705 <- (GDSceneGlobals.hasCurrent)
        zoom <- jpure ((if hoisted_N76705 then (jio (GDInstructionState.cameraZoom ((jget ((jio (GDSceneGlobals.current))).instructions)) layer)) else 1.0))
        hoisted_N76814 <- (GDUtil.mouseY_j0 this)
        hoisted_N76833 <- (GDUtil.sceneWindowHeight this)
        offset <- jpure ((jint (hoisted_N76814 - (jidiv hoisted_N76833 2))))
        hoisted_N76874 <- (GDUtil.cameraY this layer camera)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N76874 + (jint (Prelude.fromIntegral (jroundd (((Prelude.fromIntegral offset)) / zoom))))))) :: Int32) :: Int))

-- The Java overloads of MouseY by their parameter count
class JArity_GDUtil_mouseY f_ where
    mouseY :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_mouseY (this_ -> IO r_) where
    mouseY = mouseY_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_mouseY (this_ -> a1 -> a2 -> IO r_) where
    mouseY = mouseY_j2


cameraCenterX_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraCenterX_j0 object_ = jmethod object_ "cameraCenterX" (\() -> (cameraCenterX_j0_impl (javaCast object_ :: GDUtil))) ()

cameraCenterX_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraCenterX_j0_super object_ = (cameraCenterX_j0_impl (javaCast object_ :: GDUtil))

cameraCenterX_j0_impl :: GDUtil -> IO (Int)
cameraCenterX_j0_impl this = do
        (GDUtil.cameraX_j2 this "" 0)


cameraCenterY_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraCenterY_j0 object_ = jmethod object_ "cameraCenterY" (\() -> (cameraCenterY_j0_impl (javaCast object_ :: GDUtil))) ()

cameraCenterY_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraCenterY_j0_super object_ = (cameraCenterY_j0_impl (javaCast object_ :: GDUtil))

cameraCenterY_j0_impl :: GDUtil -> IO (Int)
cameraCenterY_j0_impl this = do
        (GDUtil.cameraY this "" 0)


cameraCenterX_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraCenterX_j1 object_ a1 = jmethod object_ "cameraCenterX_1" (\() -> (cameraCenterX_j1_impl (javaCast object_ :: GDUtil))) () a1

cameraCenterX_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraCenterX_j1_super object_ a1 = (cameraCenterX_j1_impl (javaCast object_ :: GDUtil)) a1

cameraCenterX_j1_impl :: GDUtil -> String -> IO (Int)
cameraCenterX_j1_impl this !layer = do
        (GDUtil.cameraX_j2 this layer 0)


cameraCenterY_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraCenterY_j1 object_ a1 = jmethod object_ "cameraCenterY_1" (\() -> (cameraCenterY_j1_impl (javaCast object_ :: GDUtil))) () a1

cameraCenterY_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
cameraCenterY_j1_super object_ a1 = (cameraCenterY_j1_impl (javaCast object_ :: GDUtil)) a1

cameraCenterY_j1_impl :: GDUtil -> String -> IO (Int)
cameraCenterY_j1_impl this !layer = do
        (GDUtil.cameraY this layer 0)


cameraCenterX_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraCenterX_j2 object_ a1 a2 = jmethod object_ "cameraCenterX_2" (\() -> (cameraCenterX_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraCenterX_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraCenterX_j2_super object_ a1 a2 = (cameraCenterX_j2_impl (javaCast object_ :: GDUtil)) a1 a2

cameraCenterX_j2_impl :: GDUtil -> String -> Int -> IO (Int)
cameraCenterX_j2_impl this !layer !camera = do
        (GDUtil.cameraX_j2 this layer camera)

-- The Java overloads of CameraCenterX by their parameter count
class JArity_GDUtil_cameraCenterX f_ where
    cameraCenterX :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_cameraCenterX (this_ -> IO r_) where
    cameraCenterX = cameraCenterX_j0
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (Int)) => JArity_GDUtil_cameraCenterX (this_ -> a1 -> IO r_) where
    cameraCenterX = cameraCenterX_j1
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_cameraCenterX (this_ -> a1 -> a2 -> IO r_) where
    cameraCenterX = cameraCenterX_j2


cameraCenterY_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraCenterY_j2 object_ a1 a2 = jmethod object_ "cameraCenterY_2" (\() -> (cameraCenterY_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraCenterY_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraCenterY_j2_super object_ a1 a2 = (cameraCenterY_j2_impl (javaCast object_ :: GDUtil)) a1 a2

cameraCenterY_j2_impl :: GDUtil -> String -> Int -> IO (Int)
cameraCenterY_j2_impl this !layer !camera = do
        (GDUtil.cameraY this layer camera)

-- The Java overloads of CameraCenterY by their parameter count
class JArity_GDUtil_cameraCenterY f_ where
    cameraCenterY :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_cameraCenterY (this_ -> IO r_) where
    cameraCenterY = cameraCenterY_j0
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (Int)) => JArity_GDUtil_cameraCenterY (this_ -> a1 -> IO r_) where
    cameraCenterY = cameraCenterY_j1
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_cameraCenterY (this_ -> a1 -> a2 -> IO r_) where
    cameraCenterY = cameraCenterY_j2


cameraX_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraX_j0 object_ = jmethod object_ "cameraX" (\() -> (cameraX_j0_impl (javaCast object_ :: GDUtil))) ()

cameraX_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraX_j0_super object_ = (cameraX_j0_impl (javaCast object_ :: GDUtil))

cameraX_j0_impl :: GDUtil -> IO (Int)
cameraX_j0_impl this = do
        (GDUtil.cameraX_j2 this "" 0)


cameraX_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraX_j2 object_ a1 a2 = jmethod object_ "cameraX_2" (\() -> (cameraX_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraX_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraX_j2_super object_ a1 a2 = (cameraX_j2_impl (javaCast object_ :: GDUtil)) a1 a2

cameraX_j2_impl :: GDUtil -> String -> Int -> IO (Int)
cameraX_j2_impl this !layer !camera = do
        hoisted_N77639 <- (GDSceneGlobals.hasCurrent)
        hoisted_N77719 <- (GDUtil.sceneWindowWidth this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (((if hoisted_N77639 then (jio (GDInstructionState.cameraLeft ((jget ((jio (GDSceneGlobals.current))).instructions)) layer)) else 0)) + (jidiv hoisted_N77719 2)))) :: Int32) :: Int))

-- The Java overloads of CameraX by their parameter count
class JArity_GDUtil_cameraX f_ where
    cameraX :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_cameraX (this_ -> IO r_) where
    cameraX = cameraX_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_cameraX (this_ -> a1 -> a2 -> IO r_) where
    cameraX = cameraX_j2


cameraY :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraY object_ a1 a2 = jmethod object_ "cameraY" (\() -> (cameraY_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraY_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraY_super object_ a1 a2 = (cameraY_impl (javaCast object_ :: GDUtil)) a1 a2

cameraY_impl :: GDUtil -> String -> Int -> IO (Int)
cameraY_impl this !layer !camera = do
        hoisted_N77830 <- (GDSceneGlobals.hasCurrent)
        hoisted_N77910 <- (GDUtil.sceneWindowHeight this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (((if hoisted_N77830 then (jio (GDInstructionState.cameraTop ((jget ((jio (GDSceneGlobals.current))).instructions)) layer)) else 0)) + (jidiv hoisted_N77910 2)))) :: Int32) :: Int))


cameraWidth_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraWidth_j0 object_ = jmethod object_ "cameraWidth" (\() -> (cameraWidth_j0_impl (javaCast object_ :: GDUtil))) ()

cameraWidth_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraWidth_j0_super object_ = (cameraWidth_j0_impl (javaCast object_ :: GDUtil))

cameraWidth_j0_impl :: GDUtil -> IO (Int)
cameraWidth_j0_impl this = do
        (GDUtil.cameraWidth_j2 this "" 0)


cameraHeight_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraHeight_j0 object_ = jmethod object_ "cameraHeight" (\() -> (cameraHeight_j0_impl (javaCast object_ :: GDUtil))) ()

cameraHeight_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
cameraHeight_j0_super object_ = (cameraHeight_j0_impl (javaCast object_ :: GDUtil))

cameraHeight_j0_impl :: GDUtil -> IO (Int)
cameraHeight_j0_impl this = do
        (GDUtil.cameraHeight_j2 this "" 0)


cameraWidth_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraWidth_j2 object_ a1 a2 = jmethod object_ "cameraWidth_2" (\() -> (cameraWidth_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraWidth_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraWidth_j2_super object_ a1 a2 = (cameraWidth_j2_impl (javaCast object_ :: GDUtil)) a1 a2

cameraWidth_j2_impl :: GDUtil -> String -> Int -> IO (Int)
cameraWidth_j2_impl this !layer !camera = do
        (GDUtil.sceneWindowWidth this)

-- The Java overloads of CameraWidth by their parameter count
class JArity_GDUtil_cameraWidth f_ where
    cameraWidth :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_cameraWidth (this_ -> IO r_) where
    cameraWidth = cameraWidth_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_cameraWidth (this_ -> a1 -> a2 -> IO r_) where
    cameraWidth = cameraWidth_j2


cameraHeight_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraHeight_j2 object_ a1 a2 = jmethod object_ "cameraHeight_2" (\() -> (cameraHeight_j2_impl (javaCast object_ :: GDUtil))) () a1 a2

cameraHeight_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (Int)
cameraHeight_j2_super object_ a1 a2 = (cameraHeight_j2_impl (javaCast object_ :: GDUtil)) a1 a2

cameraHeight_j2_impl :: GDUtil -> String -> Int -> IO (Int)
cameraHeight_j2_impl this !layer !camera = do
        (GDUtil.sceneWindowHeight this)

-- The Java overloads of CameraHeight by their parameter count
class JArity_GDUtil_cameraHeight f_ where
    cameraHeight :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDUtil_cameraHeight (this_ -> IO r_) where
    cameraHeight = cameraHeight_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_cameraHeight (this_ -> a1 -> a2 -> IO r_) where
    cameraHeight = cameraHeight_j2


timerElapsedTime :: (JavaObjectClass this_) => this_ -> TimeDelayHelper.TimeDelayHelper -> IO (Int64)
timerElapsedTime object_ a1 = jmethod object_ "timerElapsedTime" (\() -> (timerElapsedTime_impl (javaCast object_ :: GDUtil))) () a1

timerElapsedTime_super :: (JavaObjectClass this_) => this_ -> TimeDelayHelper.TimeDelayHelper -> IO (Int64)
timerElapsedTime_super object_ a1 = (timerElapsedTime_impl (javaCast object_ :: GDUtil)) a1

timerElapsedTime_impl :: GDUtil -> TimeDelayHelper.TimeDelayHelper -> IO (Int64)
timerElapsedTime_impl this timeDelayHelper = do
        hoisted_N78311 <- (TimeDelayHelper.getElapsed timeDelayHelper (jget ((jget (this).globalsGameTickTimeDelayHelper)).lastStartTime))
        jpure ((jldiv hoisted_N78311 ((1000 :: Int64))))


getArgumentAsNumber :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getArgumentAsNumber object_ a1 = jmethod object_ "getArgumentAsNumber" (\() -> (getArgumentAsNumber_impl (javaCast object_ :: GDUtil))) () a1

getArgumentAsNumber_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
getArgumentAsNumber_super object_ a1 = (getArgumentAsNumber_impl (javaCast object_ :: GDUtil)) a1

getArgumentAsNumber_impl :: GDUtil -> Int -> IO (Int)
getArgumentAsNumber_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


trunc :: (JavaObjectClass this_) => this_ -> Double -> IO (Int)
trunc object_ a1 = jmethod object_ "trunc" (\() -> (trunc_impl (javaCast object_ :: GDUtil))) () a1

trunc_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Int)
trunc_super object_ a1 = (trunc_impl (javaCast object_ :: GDUtil)) a1

trunc_impl :: GDUtil -> Double -> IO (Int)
trunc_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i value)) :: Int32) :: Int))


-- Java overloads of floor: calls the overload for the types of the arguments
floor :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
floor this a1
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (floor_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Int64) = fmap jtoObject (floor_overload2 this (javaCast a1 :: Int64))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (floor_overload3 this (javaCast a1 :: Float))
    | joverloadMatches a1 (javaNull :: Double) = fmap jtoObject (floor_overload4 this (javaCast a1 :: Double))
    | jisWidenedArgument a1 (javaNull :: Int64) = fmap jtoObject (floor_overload2 this (jwidenArgument a1 :: Int64))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (floor_overload3 this (jwidenArgument a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Double) = fmap jtoObject (floor_overload4 this (jwidenArgument a1 :: Double))
    | otherwise = fmap jtoObject (floor_overload4 this (javaCast a1 :: Double))

floor_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
floor_overload1 object_ a1 = jmethod object_ "floor_overload1" (\() -> (floor_overload1_impl (javaCast object_ :: GDUtil))) () a1

floor_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
floor_overload1_super object_ a1 = (floor_overload1_impl (javaCast object_ :: GDUtil)) a1

floor_overload1_impl :: GDUtil -> Int -> IO (Int)
floor_overload1_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


floor_overload2 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Float)
floor_overload2 object_ a1 = jmethod object_ "floor_overload2" (\() -> (floor_overload2_impl (javaCast object_ :: GDUtil))) () a1

floor_overload2_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Float)
floor_overload2_super object_ a1 = (floor_overload2_impl (javaCast object_ :: GDUtil)) a1

floor_overload2_impl :: GDUtil -> Int64 -> IO (Float)
floor_overload2_impl this !value = do
        jpure ((Prelude.fromIntegral value))


floor_overload3 :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
floor_overload3 object_ a1 = jmethod object_ "floor_overload3" (\() -> (floor_overload3_impl (javaCast object_ :: GDUtil))) () a1

floor_overload3_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
floor_overload3_super object_ a1 = (floor_overload3_impl (javaCast object_ :: GDUtil)) a1

floor_overload3_impl :: GDUtil -> Float -> IO (Float)
floor_overload3_impl this !value = do
        jpure ((jd2f (Prelude.fromIntegral (Prelude.floor (jf2d value) :: Integer) :: Double)))


floor_overload4 :: (JavaObjectClass this_) => this_ -> Double -> IO (Int)
floor_overload4 object_ a1 = jmethod object_ "floor_overload4" (\() -> (floor_overload4_impl (javaCast object_ :: GDUtil))) () a1

floor_overload4_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Int)
floor_overload4_super object_ a1 = (floor_overload4_impl (javaCast object_ :: GDUtil)) a1

floor_overload4_impl :: GDUtil -> Double -> IO (Int)
floor_overload4_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i (Prelude.fromIntegral (Prelude.floor value :: Integer) :: Double))) :: Int32) :: Int))


-- Java overloads of mod: calls the overload for the types of the arguments
mod :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o2) => this_ -> o1 -> o2 -> IO (JavaObject)
mod this a1 a2
    | joverloadMatches a1 (javaNull :: Double) && joverloadMatches a2 (javaNull :: Double) = fmap jtoObject (mod_overload1 this (javaCast a1 :: Double) (javaCast a2 :: Double))
    | joverloadMatches a1 (javaNull :: Int) && joverloadMatches a2 (javaNull :: Int) = fmap jtoObject (mod_overload2 this (javaCast a1 :: Int) (javaCast a2 :: Int))
    | jisWidenedArgument a1 (javaNull :: Double) && jisWidenedArgument a2 (javaNull :: Double) = fmap jtoObject (mod_overload1 this (jwidenArgument a1 :: Double) (jwidenArgument a2 :: Double))
    | otherwise = fmap jtoObject (mod_overload2 this (javaCast a1 :: Int) (javaCast a2 :: Int))

mod_overload1 :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Float)
mod_overload1 object_ a1 a2 = jmethod object_ "mod_overload1" (\() -> (mod_overload1_impl (javaCast object_ :: GDUtil))) () a1 a2

mod_overload1_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Float)
mod_overload1_super object_ a1 a2 = (mod_overload1_impl (javaCast object_ :: GDUtil)) a1 a2

mod_overload1_impl :: GDUtil -> Double -> Double -> IO (Float)
mod_overload1_impl this !value !mod = do
        jpure ((jd2f (((let { remainderLeft_ = value; remainderRight_ = mod } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))))


mod_overload2 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
mod_overload2 object_ a1 a2 = jmethod object_ "mod_overload2" (\() -> (mod_overload2_impl (javaCast object_ :: GDUtil))) () a1 a2

mod_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
mod_overload2_super object_ a1 a2 = (mod_overload2_impl (javaCast object_ :: GDUtil)) a1 a2

mod_overload2_impl :: GDUtil -> Int -> Int -> IO (Int)
mod_overload2_impl this !value !mod = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jirem value mod)) :: Int32) :: Int))


xFromAngleAndDistance :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
xFromAngleAndDistance object_ a1 a2 = jmethod object_ "xFromAngleAndDistance" (\() -> (xFromAngleAndDistance_impl (javaCast object_ :: GDUtil))) () a1 a2

xFromAngleAndDistance_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
xFromAngleAndDistance_super object_ a1 a2 = (xFromAngleAndDistance_impl (javaCast object_ :: GDUtil)) a1 a2

xFromAngleAndDistance_impl :: GDUtil -> Double -> Double -> IO (Double)
xFromAngleAndDistance_impl this !degrees !distance = do
        jpure ((distance * (Prelude.cos (degrees * pi / 180))))


yFromAngleAndDistance :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
yFromAngleAndDistance object_ a1 a2 = jmethod object_ "yFromAngleAndDistance" (\() -> (yFromAngleAndDistance_impl (javaCast object_ :: GDUtil))) () a1 a2

yFromAngleAndDistance_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
yFromAngleAndDistance_super object_ a1 a2 = (yFromAngleAndDistance_impl (javaCast object_ :: GDUtil)) a1 a2

yFromAngleAndDistance_impl :: GDUtil -> Double -> Double -> IO (Double)
yFromAngleAndDistance_impl this !degrees !distance = do
        jpure ((distance * (Prelude.sin (degrees * pi / 180))))


angleDifference :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
angleDifference object_ a1 a2 = jmethod object_ "angleDifference" (\() -> (angleDifference_impl (javaCast object_ :: GDUtil))) () a1 a2

angleDifference_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
angleDifference_super object_ a1 a2 = (angleDifference_impl (javaCast object_ :: GDUtil)) a1 a2

angleDifference_impl :: GDUtil -> Double -> Double -> IO (Double)
angleDifference_impl this !first !second = do
        jpure ((jieeeRemainder (first - second) (360.0)))


angleBetweenPositions :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> IO (Double)
angleBetweenPositions object_ a1 a2 a3 a4 = jmethod object_ "angleBetweenPositions" (\() -> (angleBetweenPositions_impl (javaCast object_ :: GDUtil))) () a1 a2 a3 a4

angleBetweenPositions_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> IO (Double)
angleBetweenPositions_super object_ a1 a2 a3 a4 = (angleBetweenPositions_impl (javaCast object_ :: GDUtil)) a1 a2 a3 a4

angleBetweenPositions_impl :: GDUtil -> Double -> Double -> Double -> Double -> IO (Double)
angleBetweenPositions_impl this !x1 !y1 !x2 !y2 = do
        jpure (((Prelude.atan2 ((y2 - y1)) ((x2 - x1))) * 180 / pi))


clamp :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (Int)
clamp object_ a1 a2 a3 = jmethod object_ "clamp" (\() -> (clamp_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

clamp_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (Int)
clamp_super object_ a1 a2 a3 = (clamp_impl (javaCast object_ :: GDUtil)) a1 a2 a3

clamp_impl :: GDUtil -> Int -> Int -> Int -> IO (Int)
clamp_impl this !value !minimum !maximum = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmin (maximum) (jmax (minimum) (value)))) :: Int32) :: Int))


-- Java overloads of round: calls the overload for the types of the arguments
round :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
round this a1
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (round_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Int64) = fmap jtoObject (round_overload2 this (javaCast a1 :: Int64))
    | joverloadMatches a1 (javaNull :: Double) = fmap jtoObject (round_overload3 this (javaCast a1 :: Double))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (round_overload4 this (javaCast a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Int64) = fmap jtoObject (round_overload2 this (jwidenArgument a1 :: Int64))
    | jisWidenedArgument a1 (javaNull :: Double) = fmap jtoObject (round_overload3 this (jwidenArgument a1 :: Double))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (round_overload4 this (jwidenArgument a1 :: Float))
    | otherwise = fmap jtoObject (round_overload4 this (javaCast a1 :: Float))

round_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
round_overload1 object_ a1 = jmethod object_ "round_overload1" (\() -> (round_overload1_impl (javaCast object_ :: GDUtil))) () a1

round_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
round_overload1_super object_ a1 = (round_overload1_impl (javaCast object_ :: GDUtil)) a1

round_overload1_impl :: GDUtil -> Int -> IO (Int)
round_overload1_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


round_overload2 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
round_overload2 object_ a1 = jmethod object_ "round_overload2" (\() -> (round_overload2_impl (javaCast object_ :: GDUtil))) () a1

round_overload2_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
round_overload2_super object_ a1 = (round_overload2_impl (javaCast object_ :: GDUtil)) a1

round_overload2_impl :: GDUtil -> Int64 -> IO (Int64)
round_overload2_impl this !value = do
        jpure (value)


round_overload3 :: (JavaObjectClass this_) => this_ -> Double -> IO (Int64)
round_overload3 object_ a1 = jmethod object_ "round_overload3" (\() -> (round_overload3_impl (javaCast object_ :: GDUtil))) () a1

round_overload3_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Int64)
round_overload3_super object_ a1 = (round_overload3_impl (javaCast object_ :: GDUtil)) a1

round_overload3_impl :: GDUtil -> Double -> IO (Int64)
round_overload3_impl this !value = do
        jpure ((jroundd value))


round_overload4 :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
round_overload4 object_ a1 = jmethod object_ "round_overload4" (\() -> (round_overload4_impl (javaCast object_ :: GDUtil))) () a1

round_overload4_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
round_overload4_super object_ a1 = (round_overload4_impl (javaCast object_ :: GDUtil)) a1

round_overload4_impl :: GDUtil -> Float -> IO (Float)
round_overload4_impl this !value = do
        jpure ((Prelude.fromIntegral (jroundf value)))


-- Java overloads of abs: calls the overload for the types of the arguments
abs :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
abs this a1
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (abs_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Double) = fmap jtoObject (abs_overload2 this (javaCast a1 :: Double))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (abs_overload3 this (javaCast a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Double) = fmap jtoObject (abs_overload2 this (jwidenArgument a1 :: Double))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (abs_overload3 this (jwidenArgument a1 :: Float))
    | otherwise = fmap jtoObject (abs_overload3 this (javaCast a1 :: Float))

abs_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
abs_overload1 object_ a1 = jmethod object_ "abs_overload1" (\() -> (abs_overload1_impl (javaCast object_ :: GDUtil))) () a1

abs_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
abs_overload1_super object_ a1 = (abs_overload1_impl (javaCast object_ :: GDUtil)) a1

abs_overload1_impl :: GDUtil -> Int -> IO (Int)
abs_overload1_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.abs value)) :: Int32) :: Int))


abs_overload2 :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
abs_overload2 object_ a1 = jmethod object_ "abs_overload2" (\() -> (abs_overload2_impl (javaCast object_ :: GDUtil))) () a1

abs_overload2_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
abs_overload2_super object_ a1 = (abs_overload2_impl (javaCast object_ :: GDUtil)) a1

abs_overload2_impl :: GDUtil -> Double -> IO (Double)
abs_overload2_impl this !value = do
        jpure ((Prelude.abs value))


abs_overload3 :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
abs_overload3 object_ a1 = jmethod object_ "abs_overload3" (\() -> (abs_overload3_impl (javaCast object_ :: GDUtil))) () a1

abs_overload3_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
abs_overload3_super object_ a1 = (abs_overload3_impl (javaCast object_ :: GDUtil)) a1

abs_overload3_impl :: GDUtil -> Float -> IO (Float)
abs_overload3_impl this !value = do
        jpure ((Prelude.abs value))


log2 :: (JavaObjectClass this_) => this_ -> Int -> IO (Double)
log2 object_ a1 = jmethod object_ "log2" (\() -> (log2_impl (javaCast object_ :: GDUtil))) () a1

log2_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Double)
log2_super object_ a1 = (log2_impl (javaCast object_ :: GDUtil)) a1

log2_impl :: GDUtil -> Int -> IO (Double)
log2_impl this !value = do
        jpure ((Prelude.log (Prelude.fromIntegral value)))


sqrt :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
sqrt object_ a1 = jmethod object_ "sqrt" (\() -> (sqrt_impl (javaCast object_ :: GDUtil))) () a1

sqrt_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
sqrt_super object_ a1 = (sqrt_impl (javaCast object_ :: GDUtil)) a1

sqrt_impl :: GDUtil -> Double -> IO (Double)
sqrt_impl this !value = do
        jpure ((Prelude.sqrt value))


sin :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
sin object_ a1 = jmethod object_ "sin" (\() -> (sin_impl (javaCast object_ :: GDUtil))) () a1

sin_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
sin_super object_ a1 = (sin_impl (javaCast object_ :: GDUtil)) a1

sin_impl :: GDUtil -> Double -> IO (Double)
sin_impl this !angle = do
        jpure ((Prelude.sin angle))


cos :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
cos object_ a1 = jmethod object_ "cos" (\() -> (cos_impl (javaCast object_ :: GDUtil))) () a1

cos_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
cos_super object_ a1 = (cos_impl (javaCast object_ :: GDUtil)) a1

cos_impl :: GDUtil -> Double -> IO (Double)
cos_impl this !angle = do
        jpure ((Prelude.cos angle))


-- Java overloads of min: calls the overload for the types of the arguments
min :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o2) => this_ -> o1 -> o2 -> IO (JavaObject)
min this a1 a2
    | joverloadMatches a1 (javaNull :: Double) && joverloadMatches a2 (javaNull :: Double) = fmap jtoObject (min_overload1 this (javaCast a1 :: Double) (javaCast a2 :: Double))
    | joverloadMatches a1 (javaNull :: Int) && joverloadMatches a2 (javaNull :: Int) = fmap jtoObject (min_overload2 this (javaCast a1 :: Int) (javaCast a2 :: Int))
    | jisWidenedArgument a1 (javaNull :: Double) && jisWidenedArgument a2 (javaNull :: Double) = fmap jtoObject (min_overload1 this (jwidenArgument a1 :: Double) (jwidenArgument a2 :: Double))
    | otherwise = fmap jtoObject (min_overload2 this (javaCast a1 :: Int) (javaCast a2 :: Int))

min_overload1 :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
min_overload1 object_ a1 a2 = jmethod object_ "min_overload1" (\() -> (min_overload1_impl (javaCast object_ :: GDUtil))) () a1 a2

min_overload1_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
min_overload1_super object_ a1 a2 = (min_overload1_impl (javaCast object_ :: GDUtil)) a1 a2

min_overload1_impl :: GDUtil -> Double -> Double -> IO (Double)
min_overload1_impl this !first !second = do
        jpure ((jmin (first) (second)))


-- Java overloads of max: calls the overload for the types of the arguments
max :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o2) => this_ -> o1 -> o2 -> IO (JavaObject)
max this a1 a2
    | joverloadMatches a1 (javaNull :: Double) && joverloadMatches a2 (javaNull :: Double) = fmap jtoObject (max_overload1 this (javaCast a1 :: Double) (javaCast a2 :: Double))
    | joverloadMatches a1 (javaNull :: Int) && joverloadMatches a2 (javaNull :: Int) = fmap jtoObject (max_overload2 this (javaCast a1 :: Int) (javaCast a2 :: Int))
    | jisWidenedArgument a1 (javaNull :: Double) && jisWidenedArgument a2 (javaNull :: Double) = fmap jtoObject (max_overload1 this (jwidenArgument a1 :: Double) (jwidenArgument a2 :: Double))
    | otherwise = fmap jtoObject (max_overload2 this (javaCast a1 :: Int) (javaCast a2 :: Int))

max_overload1 :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
max_overload1 object_ a1 a2 = jmethod object_ "max_overload1" (\() -> (max_overload1_impl (javaCast object_ :: GDUtil))) () a1 a2

max_overload1_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
max_overload1_super object_ a1 a2 = (max_overload1_impl (javaCast object_ :: GDUtil)) a1 a2

max_overload1_impl :: GDUtil -> Double -> Double -> IO (Double)
max_overload1_impl this !first !second = do
        jpure ((jmax (first) (second)))


min_overload2 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
min_overload2 object_ a1 a2 = jmethod object_ "min_overload2" (\() -> (min_overload2_impl (javaCast object_ :: GDUtil))) () a1 a2

min_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
min_overload2_super object_ a1 a2 = (min_overload2_impl (javaCast object_ :: GDUtil)) a1 a2

min_overload2_impl :: GDUtil -> Int -> Int -> IO (Int)
min_overload2_impl this !min !max = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmin (min) (max))) :: Int32) :: Int))


max_overload2 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
max_overload2 object_ a1 a2 = jmethod object_ "max_overload2" (\() -> (max_overload2_impl (javaCast object_ :: GDUtil))) () a1 a2

max_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
max_overload2_super object_ a1 a2 = (max_overload2_impl (javaCast object_ :: GDUtil)) a1 a2

max_overload2_impl :: GDUtil -> Int -> Int -> IO (Int)
max_overload2_impl this !min !max = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmax (min) (max))) :: Int32) :: Int))


ceil :: (JavaObjectClass this_) => this_ -> Double -> IO (Int)
ceil object_ a1 = jmethod object_ "ceil" (\() -> (ceil_impl (javaCast object_ :: GDUtil))) () a1

ceil_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Int)
ceil_super object_ a1 = (ceil_impl (javaCast object_ :: GDUtil)) a1

ceil_impl :: GDUtil -> Double -> IO (Int)
ceil_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i (Prelude.fromIntegral (Prelude.ceiling value :: Integer) :: Double))) :: Int32) :: Int))


toRad :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
toRad object_ a1 = jmethod object_ "toRad" (\() -> (toRad_impl (javaCast object_ :: GDUtil))) () a1

toRad_super :: (JavaObjectClass this_) => this_ -> Double -> IO (Double)
toRad_super object_ a1 = (toRad_impl (javaCast object_ :: GDUtil)) a1

toRad_impl :: GDUtil -> Double -> IO (Double)
toRad_impl this !angdeg = do
        jpure (angdeg)


time :: (JavaObjectClass this_) => this_ -> String -> IO (Int64)
time object_ a1 = jmethod object_ "time" (\() -> (time_impl (javaCast object_ :: GDUtil))) () a1

time_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int64)
time_super object_ a1 = (time_impl (javaCast object_ :: GDUtil)) a1

time_impl :: GDUtil -> String -> IO (Int64)
time_impl this !field = do
    javaCatchReturn $ do
        now <- (Date.new_)
        case field of
            switchValue | switchValue == "timestamp" -> do
                javaReturn =<< (Date.getTime now)
            switchValue | switchValue == "hour" -> do
                hoisted_N81467 <- (Date.getHours now)
                javaReturn ((Prelude.fromIntegral hoisted_N81467) :: Int64)
            switchValue | switchValue == "min" -> do
                hoisted_N81513 <- (Date.getMinutes now)
                javaReturn ((Prelude.fromIntegral hoisted_N81513) :: Int64)
            switchValue | switchValue == "sec" -> do
                hoisted_N81559 <- (Date.getSeconds now)
                javaReturn ((Prelude.fromIntegral hoisted_N81559) :: Int64)
            switchValue | switchValue == "mday" -> do
                hoisted_N81605 <- (Date.getDate now)
                javaReturn ((Prelude.fromIntegral hoisted_N81605) :: Int64)
            switchValue | switchValue == "mon" -> do
                hoisted_N81651 <- (Date.getMonth now)
                javaReturn ((Prelude.fromIntegral hoisted_N81651) :: Int64)
            switchValue | switchValue == "year" -> do
                hoisted_N81697 <- (Date.getYear now)
                javaReturn ((Prelude.fromIntegral hoisted_N81697) :: Int64)
            switchValue | switchValue == "wday" -> do
                hoisted_N81743 <- (Date.getDay now)
                javaReturn ((Prelude.fromIntegral hoisted_N81743) :: Int64)
            switchValue | switchValue == "yday" -> do
                hoisted_N81801 <- (Date.getTime now)
                hoisted_N81843 <- (Date.getYear now)
                hoisted_N81820 <- (Date.getTime ((jio (Date.new_3 (hoisted_N81843) 0 0))))
                javaReturn ((jldiv ((hoisted_N81801 - hoisted_N81820)) 86400000) :: Int64)
            _ -> do
                javaReturn ((0 :: Int64) :: Int64)


timeFromStart :: (JavaObjectClass this_) => this_ -> IO (Int64)
timeFromStart object_ = jmethod object_ "timeFromStart" (\() -> (timeFromStart_impl (javaCast object_ :: GDUtil))) ()

timeFromStart_super :: (JavaObjectClass this_) => this_ -> IO (Int64)
timeFromStart_super object_ = (timeFromStart_impl (javaCast object_ :: GDUtil))

timeFromStart_impl :: GDUtil -> IO (Int64)
timeFromStart_impl this = do
        hoisted_N81991 <- (GameTickTimeDelayHelper.getTimeFromStart ((jget (this).globalsGameTickTimeDelayHelper)))
        jpure ((jldiv hoisted_N81991 ((100 :: Int64))))


newLine :: (JavaObjectClass this_) => this_ -> IO (String)
newLine object_ = jmethod object_ "newLine" (\() -> (newLine_impl (javaCast object_ :: GDUtil))) ()

newLine_super :: (JavaObjectClass this_) => this_ -> IO (String)
newLine_super object_ = (newLine_impl (javaCast object_ :: GDUtil))

newLine_impl :: GDUtil -> IO (String)
newLine_impl this = do
        jpure ((jget ((jget (this).commonSeps)).nEW_LINE))


lastTouchId :: (JavaObjectClass this_) => this_ -> IO (Int)
lastTouchId object_ = jmethod object_ "lastTouchId" (\() -> (lastTouchId_impl (javaCast object_ :: GDUtil))) ()

lastTouchId_super :: (JavaObjectClass this_) => this_ -> IO (Int)
lastTouchId_super object_ = (lastTouchId_impl (javaCast object_ :: GDUtil))

lastTouchId_impl :: GDUtil -> IO (Int)
lastTouchId_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


lastEndedTouchId :: (JavaObjectClass this_) => this_ -> IO (Int)
lastEndedTouchId object_ = jmethod object_ "lastEndedTouchId" (\() -> (lastEndedTouchId_impl (javaCast object_ :: GDUtil))) ()

lastEndedTouchId_super :: (JavaObjectClass this_) => this_ -> IO (Int)
lastEndedTouchId_super object_ = (lastEndedTouchId_impl (javaCast object_ :: GDUtil))

lastEndedTouchId_impl :: GDUtil -> IO (Int)
lastEndedTouchId_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


startedTouchCount :: (JavaObjectClass this_) => this_ -> IO (Int)
startedTouchCount object_ = jmethod object_ "startedTouchCount" (\() -> (startedTouchCount_impl (javaCast object_ :: GDUtil))) ()

startedTouchCount_super :: (JavaObjectClass this_) => this_ -> IO (Int)
startedTouchCount_super object_ = (startedTouchCount_impl (javaCast object_ :: GDUtil))

startedTouchCount_impl :: GDUtil -> IO (Int)
startedTouchCount_impl this = do
        hoisted_N82208 <- (GDSceneGlobals.current)
        (GDInstructionState.startedTouches ((jget (hoisted_N82208).instructions)))


startedTouchId :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
startedTouchId object_ a1 = jmethod object_ "startedTouchId" (\() -> (startedTouchId_impl (javaCast object_ :: GDUtil))) () a1

startedTouchId_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
startedTouchId_super object_ a1 = (startedTouchId_impl (javaCast object_ :: GDUtil)) a1

startedTouchId_impl :: GDUtil -> Int -> IO (Int)
startedTouchId_impl this !index = do
        hoisted_N82276 <- (GDSceneGlobals.current)
        (GDInstructionState.startedId ((jget (hoisted_N82276).instructions)) index)


touchX_j1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
touchX_j1 object_ a1 = jmethod object_ "touchX" (\() -> (touchX_j1_impl (javaCast object_ :: GDUtil))) () a1

touchX_j1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
touchX_j1_super object_ a1 = (touchX_j1_impl (javaCast object_ :: GDUtil)) a1

touchX_j1_impl :: GDUtil -> Int -> IO (Int)
touchX_j1_impl this !touchId = do
        hoisted_N82379 <- (GDSceneGlobals.current)
        (GDInstructionState.touchCoordinate ((jget (hoisted_N82379).instructions)) touchId True)


touchY_j1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
touchY_j1 object_ a1 = jmethod object_ "touchY" (\() -> (touchY_j1_impl (javaCast object_ :: GDUtil))) () a1

touchY_j1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
touchY_j1_super object_ a1 = (touchY_j1_impl (javaCast object_ :: GDUtil)) a1

touchY_j1_impl :: GDUtil -> Int -> IO (Int)
touchY_j1_impl this !touchId = do
        hoisted_N82487 <- (GDSceneGlobals.current)
        (GDInstructionState.touchCoordinate ((jget (hoisted_N82487).instructions)) touchId False)


touchX_j3 :: (JavaObjectClass this_) => this_ -> Int -> String -> Int -> IO (Int)
touchX_j3 object_ a1 a2 a3 = jmethod object_ "touchX_3" (\() -> (touchX_j3_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

touchX_j3_super :: (JavaObjectClass this_) => this_ -> Int -> String -> Int -> IO (Int)
touchX_j3_super object_ a1 a2 a3 = (touchX_j3_impl (javaCast object_ :: GDUtil)) a1 a2 a3

touchX_j3_impl :: GDUtil -> Int -> String -> Int -> IO (Int)
touchX_j3_impl this !touchId !name !unknown = do
        hoisted_N82582 <- (GDUtil.touchX_j1 this touchId)
        hoisted_N82626 <- (GDSceneGlobals.current)
        hoisted_N82608 <- (GDInstructionState.cameraLeft ((jget (hoisted_N82626).instructions)) name)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N82582 + hoisted_N82608))) :: Int32) :: Int))

-- The Java overloads of TouchX by their parameter count
class JArity_GDUtil_touchX f_ where
    touchX :: f_
instance (JavaObjectClass this_, a1 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_touchX (this_ -> a1 -> IO r_) where
    touchX = touchX_j1
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (String), a3 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_touchX (this_ -> a1 -> a2 -> a3 -> IO r_) where
    touchX = touchX_j3


touchY_j3 :: (JavaObjectClass this_) => this_ -> Int -> String -> Int -> IO (Int)
touchY_j3 object_ a1 a2 a3 = jmethod object_ "touchY_3" (\() -> (touchY_j3_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

touchY_j3_super :: (JavaObjectClass this_) => this_ -> Int -> String -> Int -> IO (Int)
touchY_j3_super object_ a1 a2 a3 = (touchY_j3_impl (javaCast object_ :: GDUtil)) a1 a2 a3

touchY_j3_impl :: GDUtil -> Int -> String -> Int -> IO (Int)
touchY_j3_impl this !touchId !name !unknown = do
        hoisted_N82762 <- (GDUtil.touchY_j1 this touchId)
        hoisted_N82806 <- (GDSceneGlobals.current)
        hoisted_N82788 <- (GDInstructionState.cameraTop ((jget (hoisted_N82806).instructions)) name)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N82762 + hoisted_N82788))) :: Int32) :: Int))

-- The Java overloads of TouchY by their parameter count
class JArity_GDUtil_touchY f_ where
    touchY :: f_
instance (JavaObjectClass this_, a1 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_touchY (this_ -> a1 -> IO r_) where
    touchY = touchY_j1
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (String), a3 ~ (Int), r_ ~ (Int)) => JArity_GDUtil_touchY (this_ -> a1 -> a2 -> a3 -> IO r_) where
    touchY = touchY_j3


toNumber :: (JavaObjectClass this_) => this_ -> String -> IO (Float)
toNumber object_ a1 = jmethod object_ "toNumber" (\() -> (toNumber_impl (javaCast object_ :: GDUtil))) () a1

toNumber_super :: (JavaObjectClass this_) => this_ -> String -> IO (Float)
toNumber_super object_ a1 = (toNumber_impl (javaCast object_ :: GDUtil)) a1

toNumber_impl :: GDUtil -> String -> IO (Float)
toNumber_impl this !string = do
        (jparseFloat string)


strLength :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
strLength object_ a1 = jmethod object_ "strLength" (\() -> (strLength_impl (javaCast object_ :: GDUtil))) () a1

strLength_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
strLength_super object_ a1 = (strLength_impl (javaCast object_ :: GDUtil)) a1

strLength_impl :: GDUtil -> String -> IO (Int)
strLength_impl this !string = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.length string)) :: Int32) :: Int))


strFind :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Int)
strFind object_ a1 a2 = jmethod object_ "strFind" (\() -> (strFind_impl (javaCast object_ :: GDUtil))) () a1 a2

strFind_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Int)
strFind_super object_ a1 a2 = (strFind_impl (javaCast object_ :: GDUtil)) a1 a2

strFind_impl :: GDUtil -> String -> String -> IO (Int)
strFind_impl this !string !key = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jstringIndexOf string key 0)) :: Int32) :: Int))


strReplaceAll :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (String)
strReplaceAll object_ a1 a2 a3 = jmethod object_ "strReplaceAll" (\() -> (strReplaceAll_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

strReplaceAll_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (String)
strReplaceAll_super object_ a1 a2 a3 = (strReplaceAll_impl (javaCast object_ :: GDUtil)) a1 a2 a3

strReplaceAll_impl :: GDUtil -> String -> String -> String -> IO (String)
strReplaceAll_impl this !string !find !replace = do
        jpure ((jstringReplace string find replace))


subStr :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (String)
subStr object_ a1 a2 a3 = jmethod object_ "subStr" (\() -> (subStr_impl (javaCast object_ :: GDUtil))) () a1 a2 a3

subStr_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (String)
subStr_super object_ a1 a2 a3 = (subStr_impl (javaCast object_ :: GDUtil)) a1 a2 a3

subStr_impl :: GDUtil -> String -> Int -> Int -> IO (String)
subStr_impl this !string !startIndex !endIndex = do
        jpure ((Prelude.take ((endIndex) - (startIndex)) (Prelude.drop (startIndex) string)))


-- Java overloads of ToString: calls the overload for the types of the arguments
toString :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
toString this a1
    | joverloadExact a1 (javaNull :: String) = toString_overload1 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: String) = toString_overload1 this (javaCast a1 :: String)
    | joverloadMatches a1 (javaNull :: Int) = toString_overload2 this (javaCast a1 :: Int)
    | joverloadMatches a1 (javaNull :: Int64) = toString_overload3 this (javaCast a1 :: Int64)
    | joverloadMatches a1 (javaNull :: Float) = toString_overload4 this (javaCast a1 :: Float)
    | jisWidenedArgument a1 (javaNull :: Int64) = toString_overload3 this (jwidenArgument a1 :: Int64)
    | jisWidenedArgument a1 (javaNull :: Float) = toString_overload4 this (jwidenArgument a1 :: Float)
    | otherwise = toString_overload4 this (javaCast a1 :: Float)

toString_overload1 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
toString_overload1 object_ a1 = jmethod object_ "toString_overload1" (\() -> (toString_overload1_impl (javaCast object_ :: GDUtil))) () a1

toString_overload1_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
toString_overload1_super object_ a1 = (toString_overload1_impl (javaCast object_ :: GDUtil)) a1

toString_overload1_impl :: GDUtil -> String -> IO (String)
toString_overload1_impl this !value = do
        jpure (value)


toString_overload2 :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
toString_overload2 object_ a1 = jmethod object_ "toString_overload2" (\() -> (toString_overload2_impl (javaCast object_ :: GDUtil))) () a1

toString_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
toString_overload2_super object_ a1 = (toString_overload2_impl (javaCast object_ :: GDUtil)) a1

toString_overload2_impl :: GDUtil -> Int -> IO (String)
toString_overload2_impl this !value = do
    javaCatchReturn $ do
        (GDUtil.abs_overload1 this value) >>= \javaGuardValue_ -> if (javaGuardValue_ > 499) then do
            javaReturn ((javaToString value))
        else do
            javaReturn =<< (SmallIntegerSingletonFactory.getString ((jget (this).smallIntegerSingletonFactory)) value)


toString_overload3 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
toString_overload3 object_ a1 = jmethod object_ "toString_overload3" (\() -> (toString_overload3_impl (javaCast object_ :: GDUtil))) () a1

toString_overload3_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
toString_overload3_super object_ a1 = (toString_overload3_impl (javaCast object_ :: GDUtil)) a1

toString_overload3_impl :: GDUtil -> Int64 -> IO (String)
toString_overload3_impl this !value = do
        jpure ((javaToString value))


-- Java overloads of LargeNumberToString: calls the overload for the types of the arguments
largeNumberToString :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (String)
largeNumberToString this a1
    | joverloadMatches a1 (javaNull :: Int64) = largeNumberToString_overload1 this (javaCast a1 :: Int64)
    | joverloadMatches a1 (javaNull :: Float) = largeNumberToString_overload2 this (javaCast a1 :: Float)
    | jisWidenedArgument a1 (javaNull :: Int64) = largeNumberToString_overload1 this (jwidenArgument a1 :: Int64)
    | jisWidenedArgument a1 (javaNull :: Float) = largeNumberToString_overload2 this (jwidenArgument a1 :: Float)
    | otherwise = largeNumberToString_overload2 this (javaCast a1 :: Float)

largeNumberToString_overload1 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
largeNumberToString_overload1 object_ a1 = jmethod object_ "largeNumberToString_overload1" (\() -> (largeNumberToString_overload1_impl (javaCast object_ :: GDUtil))) () a1

largeNumberToString_overload1_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
largeNumberToString_overload1_super object_ a1 = (largeNumberToString_overload1_impl (javaCast object_ :: GDUtil)) a1

largeNumberToString_overload1_impl :: GDUtil -> Int64 -> IO (String)
largeNumberToString_overload1_impl this !value = do
        jpure ((javaToString value))


largeNumberToString_overload2 :: (JavaObjectClass this_) => this_ -> Float -> IO (String)
largeNumberToString_overload2 object_ a1 = jmethod object_ "largeNumberToString_overload2" (\() -> (largeNumberToString_overload2_impl (javaCast object_ :: GDUtil))) () a1

largeNumberToString_overload2_super :: (JavaObjectClass this_) => this_ -> Float -> IO (String)
largeNumberToString_overload2_super object_ a1 = (largeNumberToString_overload2_impl (javaCast object_ :: GDUtil)) a1

largeNumberToString_overload2_impl :: GDUtil -> Float -> IO (String)
largeNumberToString_overload2_impl this !value = do
        jpure ((javaToString (jd2l value)))


toString_overload4 :: (JavaObjectClass this_) => this_ -> Float -> IO (String)
toString_overload4 object_ a1 = jmethod object_ "toString_overload4" (\() -> (toString_overload4_impl (javaCast object_ :: GDUtil))) () a1

toString_overload4_super :: (JavaObjectClass this_) => this_ -> Float -> IO (String)
toString_overload4_super object_ a1 = (toString_overload4_impl (javaCast object_ :: GDUtil)) a1

toString_overload4_impl :: GDUtil -> Float -> IO (String)
toString_overload4_impl this !value = do
        hoisted_N84126 <- (StringMaker.length ((jget (this).fStringMaker)))
        Control.Monad.void (StringMaker.delete ((jget (this).fStringMaker)) 0 (hoisted_N84126))
        (StringMaker.toString ((jio (StringMaker.appendfloat ((jget (this).fStringMaker)) (value)))))


toNotString :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
toNotString object_ a1 = jmethod object_ "toNotString" (\() -> (toNotString_impl (javaCast object_ :: GDUtil))) () a1

toNotString_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
toNotString_super object_ a1 = (toNotString_impl (javaCast object_ :: GDUtil)) a1

toNotString_impl :: GDUtil -> Int -> IO (Int)
toNotString_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


