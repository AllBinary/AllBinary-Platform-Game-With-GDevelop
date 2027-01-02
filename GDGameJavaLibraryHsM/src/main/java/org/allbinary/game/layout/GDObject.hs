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
module GDObject where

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
import qualified JavaForEach
import qualified GDInitialVariables -- same package or java.lang
import qualified BaseOffsetBehavior -- same package or java.lang
import qualified GDVideoTimeline -- same package or java.lang
import qualified GDTurret -- same package or java.lang
import qualified OffsetBehavior -- same package or java.lang
import qualified GDConfig -- same package or java.lang
import qualified GDObjectStrings -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage
import qualified GDBehavior -- org.allbinary.game.layer.behavior.GDBehavior
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified GraphicsStrings -- org.allbinary.graphics.GraphicsStrings
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified NoDecimalTrigTable -- org.allbinary.math.NoDecimalTrigTable
import qualified PositionStrings -- org.allbinary.math.PositionStrings
import qualified CommonLabels -- org.allbinary.string.CommonLabels

default (Int, Int64, Double)

data GDObject = GDObject
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , noDecimalTrigTable :: IORef (NoDecimalTrigTable.NoDecimalTrigTable)
    , initialVariables :: IORef (GDInitialVariables.GDInitialVariables)
    , name :: IORef (String)
    , type_ :: IORef (String)
    , behaviorArray :: IORef (JavaArray (GDBehavior.GDBehavior))
    , isBehaviorEnabledArray :: IORef (JavaArray (Bool))
    , hasBehaviorArray :: IORef (JavaArray (Bool))
    , offsetBehavior :: IORef (BaseOffsetBehavior.BaseOffsetBehavior)
    , xP :: IORef (Int)
    , yP :: IORef (Int)
    , zOrder :: IORef (Int)
    , placementDepthBase :: IORef (Int)
    , gdLayerName :: IORef (String)
    , sharedFrame :: IORef (JavaArray (GDWorldImage.GDWorldImage))
    , rotationP :: IORef (Float)
    , rotationZP :: IORef (Float)
    , angleP :: IORef (Int16)
    , movement_angle :: IORef (Int)
    , scaleX :: IORef (Float)
    , scaleY :: IORef (Float)
    , initScaleX :: IORef (Float)
    , initScaleY :: IORef (Float)
    , customScale :: IORef (Float)
    , maskAnchorX :: IORef (Double)
    , maskAnchorY :: IORef (Double)
    , animation :: IORef (Int)
    , video :: IORef (GDVideoTimeline.GDVideoTimeline)
    , turrets :: IORef (JavaArray (GDTurret.GDTurret))
    , timeScale :: IORef (Float)
    , animationMixingDuration :: IORef (Float)
    , opacity :: IORef (Float)
    , basicColor :: IORef (BasicColor.BasicColor)
    , widthAtInitialScale :: IORef (Int)
    , heightAtInitialScale :: IORef (Int)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , halfWidth :: IORef (Int)
    , halfHeight :: IORef (Int)
    , updateSinceSetAngle :: IORef (Bool)
    , forceAngle :: IORef (Int)
    , remainderX :: IORef (Double)
    , remainderY :: IORef (Double)
    , centeredParts :: IORef (JavaArray (JavaArray (Double)))
    , animationParts :: IORef (JavaArray (JavaArray (JavaArray (Double))))
    , orbitSurface :: IORef (Bool)
    , boxOriginX :: IORef (Double)
    , boxOriginY :: IORef (Double)
    , centerAtOrigin :: IORef (Bool)
    , offsetX :: IORef (Float)
    , offsetY :: IORef (Float)
    }

instance JavaNull GDObject where
    javaNull = javaNullRecord "GDObject"

instance JavaEquals GDObject where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDObject where
    (==) = jrecordEquals

instance JavaObjectClass GDObject where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDObject"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDObject a where
    jfieldOf object = object.logUtil

instance (a ~ (NoDecimalTrigTable.NoDecimalTrigTable)) => JavaFieldOf.JFieldOf "noDecimalTrigTable" GDObject a where
    jfieldOf object = object.noDecimalTrigTable

instance (a ~ (GDInitialVariables.GDInitialVariables)) => JavaFieldOf.JFieldOf "initialVariables" GDObject a where
    jfieldOf object = object.initialVariables

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDObject a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" GDObject a where
    jfieldOf object = object.type_

instance (a ~ (JavaArray (GDBehavior.GDBehavior))) => JavaFieldOf.JFieldOf "behaviorArray" GDObject a where
    jfieldOf object = object.behaviorArray

instance (a ~ (JavaArray (Bool))) => JavaFieldOf.JFieldOf "isBehaviorEnabledArray" GDObject a where
    jfieldOf object = object.isBehaviorEnabledArray

instance (a ~ (JavaArray (Bool))) => JavaFieldOf.JFieldOf "hasBehaviorArray" GDObject a where
    jfieldOf object = object.hasBehaviorArray

instance (a ~ (BaseOffsetBehavior.BaseOffsetBehavior)) => JavaFieldOf.JFieldOf "offsetBehavior" GDObject a where
    jfieldOf object = object.offsetBehavior

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "xP" GDObject a where
    jfieldOf object = object.xP

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "yP" GDObject a where
    jfieldOf object = object.yP

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "zOrder" GDObject a where
    jfieldOf object = object.zOrder

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "placementDepthBase" GDObject a where
    jfieldOf object = object.placementDepthBase

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gdLayerName" GDObject a where
    jfieldOf object = object.gdLayerName

instance (a ~ (JavaArray (GDWorldImage.GDWorldImage))) => JavaFieldOf.JFieldOf "sharedFrame" GDObject a where
    jfieldOf object = object.sharedFrame

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "rotationP" GDObject a where
    jfieldOf object = object.rotationP

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "rotationZP" GDObject a where
    jfieldOf object = object.rotationZP

instance (a ~ (Int16)) => JavaFieldOf.JFieldOf "angleP" GDObject a where
    jfieldOf object = object.angleP

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "movement_angle" GDObject a where
    jfieldOf object = object.movement_angle

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "scaleX" GDObject a where
    jfieldOf object = object.scaleX

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "scaleY" GDObject a where
    jfieldOf object = object.scaleY

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "initScaleX" GDObject a where
    jfieldOf object = object.initScaleX

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "initScaleY" GDObject a where
    jfieldOf object = object.initScaleY

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "customScale" GDObject a where
    jfieldOf object = object.customScale

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "maskAnchorX" GDObject a where
    jfieldOf object = object.maskAnchorX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "maskAnchorY" GDObject a where
    jfieldOf object = object.maskAnchorY

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "animation" GDObject a where
    jfieldOf object = object.animation

instance (a ~ (GDVideoTimeline.GDVideoTimeline)) => JavaFieldOf.JFieldOf "video" GDObject a where
    jfieldOf object = object.video

instance (a ~ (JavaArray (GDTurret.GDTurret))) => JavaFieldOf.JFieldOf "turrets" GDObject a where
    jfieldOf object = object.turrets

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "timeScale" GDObject a where
    jfieldOf object = object.timeScale

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "animationMixingDuration" GDObject a where
    jfieldOf object = object.animationMixingDuration

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "opacity" GDObject a where
    jfieldOf object = object.opacity

instance (a ~ (BasicColor.BasicColor)) => JavaFieldOf.JFieldOf "basicColor" GDObject a where
    jfieldOf object = object.basicColor

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "widthAtInitialScale" GDObject a where
    jfieldOf object = object.widthAtInitialScale

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "heightAtInitialScale" GDObject a where
    jfieldOf object = object.heightAtInitialScale

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" GDObject a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" GDObject a where
    jfieldOf object = object.height

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "halfWidth" GDObject a where
    jfieldOf object = object.halfWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "halfHeight" GDObject a where
    jfieldOf object = object.halfHeight

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "updateSinceSetAngle" GDObject a where
    jfieldOf object = object.updateSinceSetAngle

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "forceAngle" GDObject a where
    jfieldOf object = object.forceAngle

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "remainderX" GDObject a where
    jfieldOf object = object.remainderX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "remainderY" GDObject a where
    jfieldOf object = object.remainderY

instance (a ~ (JavaArray (JavaArray (Double)))) => JavaFieldOf.JFieldOf "centeredParts" GDObject a where
    jfieldOf object = object.centeredParts

instance (a ~ (JavaArray (JavaArray (JavaArray (Double))))) => JavaFieldOf.JFieldOf "animationParts" GDObject a where
    jfieldOf object = object.animationParts

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "orbitSurface" GDObject a where
    jfieldOf object = object.orbitSurface

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "boxOriginX" GDObject a where
    jfieldOf object = object.boxOriginX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "boxOriginY" GDObject a where
    jfieldOf object = object.boxOriginY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "centerAtOrigin" GDObject a where
    jfieldOf object = object.centerAtOrigin

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "offsetX" GDObject a where
    jfieldOf object = object.offsetX

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "offsetY" GDObject a where
    jfieldOf object = object.offsetY

nO_SHARED_FRAME :: JavaArray (GDWorldImage.GDWorldImage)
nO_SHARED_FRAME = (jnewArray (0) javaNull)

nO_TURRETS :: JavaArray (GDTurret.GDTurret)
nO_TURRETS = (jnewArray (0) javaNull)

nO_PARTS :: JavaArray (JavaArray (Double))
nO_PARTS = (jnewArray (0) javaNull)

nO_ANIMATION_PARTS :: JavaArray (JavaArray (JavaArray (Double)))
nO_ANIMATION_PARTS = (jnewArray (0) javaNull)

newRecord_ :: IO GDObject
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    noDecimalTrigTable <- newIORef javaNull
    initialVariables <- newIORef javaNull
    name <- newIORef ""
    type_ <- newIORef ""
    behaviorArray <- newIORef javaNull
    isBehaviorEnabledArray <- newIORef javaNull
    hasBehaviorArray <- newIORef javaNull
    offsetBehavior <- newIORef javaNull
    xP <- newIORef 0
    yP <- newIORef 0
    zOrder <- newIORef 0
    placementDepthBase <- newIORef 0
    gdLayerName <- newIORef ""
    sharedFrame <- newIORef javaNull
    rotationP <- newIORef 0.0
    rotationZP <- newIORef 0.0
    angleP <- newIORef 0
    movement_angle <- newIORef 0
    scaleX <- newIORef 0.0
    scaleY <- newIORef 0.0
    initScaleX <- newIORef 0.0
    initScaleY <- newIORef 0.0
    customScale <- newIORef 0.0
    maskAnchorX <- newIORef 0.0
    maskAnchorY <- newIORef 0.0
    animation <- newIORef 0
    video <- newIORef javaNull
    turrets <- newIORef javaNull
    timeScale <- newIORef 0.0
    animationMixingDuration <- newIORef 0.0
    opacity <- newIORef 0.0
    basicColor <- newIORef javaNull
    widthAtInitialScale <- newIORef 0
    heightAtInitialScale <- newIORef 0
    width <- newIORef 0
    height <- newIORef 0
    halfWidth <- newIORef 0
    halfHeight <- newIORef 0
    updateSinceSetAngle <- newIORef False
    forceAngle <- newIORef 0
    remainderX <- newIORef 0.0
    remainderY <- newIORef 0.0
    centeredParts <- newIORef javaNull
    animationParts <- newIORef javaNull
    orbitSurface <- newIORef False
    boxOriginX <- newIORef 0.0
    boxOriginY <- newIORef 0.0
    centerAtOrigin <- newIORef False
    offsetX <- newIORef 0.0
    offsetY <- newIORef 0.0
    let this = GDObject header_ logUtil noDecimalTrigTable initialVariables name type_ behaviorArray isBehaviorEnabledArray hasBehaviorArray offsetBehavior xP yP zOrder placementDepthBase gdLayerName sharedFrame rotationP rotationZP angleP movement_angle scaleX scaleY initScaleX initScaleY customScale maskAnchorX maskAnchorY animation video turrets timeScale animationMixingDuration opacity basicColor widthAtInitialScale heightAtInitialScale width height halfWidth halfHeight updateSinceSetAngle forceAngle remainderX remainderY centeredParts animationParts orbitSurface boxOriginX boxOriginY centerAtOrigin offsetX offsetY
    jregisterLevel header_ this
    jregisterMethod header_ "configureTurret" (\() -> configureTurret_impl this)
    jregisterMethod header_ "turret" (\() -> turret_impl this)
    jregisterMethod header_ "configureClip" (\() -> configureClip_impl this)
    jregisterMethod header_ "set_overload1" (\() -> set_overload1_impl this)
    jregisterMethod header_ "set_overload2" (\() -> set_overload2_impl this)
    jregisterMethod header_ "updateScale" (\() -> updateScale_impl this)
    jregisterMethod header_ "updateSize" (\() -> updateSize_impl this)
    jregisterMethod header_ "hasEffect" (\() -> hasEffect_impl this)
    jregisterMethod header_ "usesMultipleDirections" (\() -> usesMultipleDirections_impl this)
    jregisterMethod header_ "direction" (\() -> direction_impl this)
    jregisterMethod header_ "animation" (\() -> animation_Method_impl this)
    jregisterMethod header_ "directionOrAngle" (\() -> directionOrAngle_impl this)
    jregisterMethod header_ "forceAngle" (\() -> forceAngle_Method_impl this)
    jregisterMethod header_ "animationFrameCount" (\() -> animationFrameCount_impl this)
    jregisterMethod header_ "setAnimationByIndex" (\() -> setAnimationByIndex_impl this)
    jregisterMethod header_ "getAnimationFromIndex" (\() -> getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -> getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -> setAnimation_impl this)
    jregisterMethod header_ "width" (\() -> width_Method_impl this)
    jregisterMethod header_ "height" (\() -> height_Method_impl this)
    jregisterMethod header_ "addX" (\() -> addX_impl this)
    jregisterMethod header_ "setX_overload1" (\() -> setX_overload1_impl this)
    jregisterMethod header_ "setX_overload2" (\() -> setX_overload2_impl this)
    jregisterMethod header_ "addY" (\() -> addY_impl this)
    jregisterMethod header_ "setY_overload1" (\() -> setY_overload1_impl this)
    jregisterMethod header_ "setY_overload2" (\() -> setY_overload2_impl this)
    jregisterMethod header_ "x" (\() -> x_impl this)
    jregisterMethod header_ "y" (\() -> y_impl this)
    jregisterMethod header_ "angleToObject" (\() -> angleToObject_impl this)
    jregisterMethod header_ "angleToPosition" (\() -> angleToPosition_impl this)
    jregisterMethod header_ "boundingBoxLeft" (\() -> boundingBoxLeft_impl this)
    jregisterMethod header_ "boundingBoxBottom" (\() -> boundingBoxBottom_impl this)
    jregisterMethod header_ "boundingBoxTop" (\() -> boundingBoxTop_impl this)
    jregisterMethod header_ "xFromAngleAndDistance" (\() -> xFromAngleAndDistance_impl this)
    jregisterMethod header_ "yFromAngleAndDistance" (\() -> yFromAngleAndDistance_impl this)
    jregisterMethod header_ "boundingBoxCenterX" (\() -> boundingBoxCenterX_impl this)
    jregisterMethod header_ "boundingBoxCenterY" (\() -> boundingBoxCenterY_impl this)
    jregisterMethod header_ "boundingBoxRight" (\() -> boundingBoxRight_impl this)
    jregisterMethod header_ "scaleX" (\() -> scaleX_Method_impl this)
    jregisterMethod header_ "scaleY" (\() -> scaleY_Method_impl this)
    jregisterMethod header_ "collisionParts" (\() -> collisionParts_impl this)
    jregisterMethod header_ "intersectsCenteredParts" (\() -> intersectsCenteredParts_impl this)
    jregisterMethod header_ "rotateAboutOrigin" (\() -> rotateAboutOrigin_impl this)
    jregisterMethod header_ "centerX" (\() -> centerX_impl this)
    jregisterMethod header_ "centerY" (\() -> centerY_impl this)
    jregisterMethod header_ "x2" (\() -> x2_impl this)
    jregisterMethod header_ "y2" (\() -> y2_impl this)
    jregisterMethod header_ "pointX" (\() -> pointX_impl this)
    jregisterMethod header_ "pointY" (\() -> pointY_impl this)
    jregisterMethod header_ "setAngle" (\() -> setAngle_j1_impl this)
    jregisterMethod header_ "setAngle_2" (\() -> setAngle_j2_impl this)
    jregisterMethod header_ "angle" (\() -> angle_j1_impl this)
    jregisterMethod header_ "angle_0" (\() -> angle_j0_impl this)
    jregisterMethod header_ "variable_overload1" (\() -> variable_overload1_impl this)
    jregisterMethod header_ "variable_overload2" (\() -> variable_overload2_impl this)
    jregisterMethod header_ "variableChildCount_overload1" (\() -> variableChildCount_overload1_impl this)
    jregisterMethod header_ "variableChildCount_overload2" (\() -> variableChildCount_overload2_impl this)
    jregisterMethod header_ "objectName" (\() -> objectName_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "getBehavior" (\() -> getBehavior_impl this)
    jregisterMethod header_ "toShortString" (\() -> toShortString_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: GDObject -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.noDecimalTrigTable =<< (NoDecimalTrigTable.getInstance)
    jset this.initialVariables =<< (GDInitialVariables.getInstance)
    jset this.behaviorArray ((jnewArray ((jget ((jio (GDBehaviorUtil.getInstance_j0))).mAX)) javaNull))
    jset this.isBehaviorEnabledArray ((jnewArray (10) False :: JavaArray (Bool)))
    jset this.hasBehaviorArray ((jnewArray (10) False :: JavaArray (Bool)))
    jset this.gdLayerName ("")
    jset this.sharedFrame (GDObject.nO_SHARED_FRAME)
    jset this.scaleX (1.0)
    jset this.scaleY (1.0)
    jset this.initScaleX (1.0)
    jset this.initScaleY (1.0)
    jset this.customScale (1.0)
    jset this.video (GDVideoTimeline.eMPTY)
    jset this.turrets (GDObject.nO_TURRETS)
    jset this.timeScale (1.0)
    jset this.opacity ((255 :: Float))
    jset this.basicColor ((jget ((jio (BasicColorFactory.getInstance))).nULL_COLOR))
    jset this.forceAngle (0)
    jset this.centeredParts (GDObject.nO_PARTS)
    jset this.animationParts (GDObject.nO_ANIMATION_PARTS)
    jset this.offsetX =<< (GDConfig.getInverseScale ((jio (GDConfig.getInstance))))
    jset this.offsetY (1.00)
    pure ()


configureTurret :: (JavaObjectClass this_) => this_ -> String -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (())
configureTurret object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "configureTurret" (\() -> (configureTurret_impl (javaCast object_ :: GDObject))) () a1 a2 a3 a4 a5 a6 a7

configureTurret_super :: (JavaObjectClass this_) => this_ -> String -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (())
configureTurret_super object_ a1 a2 a3 a4 a5 a6 a7 = (configureTurret_impl (javaCast object_ :: GDObject)) a1 a2 a3 a4 a5 a6 a7

configureTurret_impl :: GDObject -> String -> Double -> Double -> Double -> Double -> Double -> Bool -> IO (())
configureTurret_impl this !name !minimum !maximum !speedMax !acceleration !deceleration !rotate = do
        configured <- jpure ((jnewArray ((jint ((jlength (jget (this).turrets)) + 1))) javaNull))
        Control.Monad.void (jarraycopy (jget (this).turrets) 0 configured 0 (jlength (jget (this).turrets)))
        hoisted_N67602 <- jpure ((jlength (jget (this).turrets)))
        assignedValue <- (GDTurret.new_7 name (minimum) (maximum) (speedMax) (acceleration) (deceleration) rotate)
        jsetIndex configured (hoisted_N67602) (assignedValue)
        jset (this).turrets (configured)
        pure ()


turret :: (JavaObjectClass this_) => this_ -> String -> IO (GDTurret.GDTurret)
turret object_ a1 = jmethod object_ "turret" (\() -> (turret_impl (javaCast object_ :: GDObject))) () a1

turret_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDTurret.GDTurret)
turret_super object_ a1 = (turret_impl (javaCast object_ :: GDObject)) a1

turret_impl :: GDObject -> String -> IO (GDTurret.GDTurret)
turret_impl this !name = do
    javaCatchReturn $ do
        jpure ((jget (this).turrets)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \turret -> javaIteration (pure ()) $ do
            when ((jget ((jget turret)).name) == name) $ do
                javaReturn ((jget turret))
        javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Unknown turret "), (name)])))


configureClip :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> Bool -> Double -> IO (())
configureClip object_ a1 a2 a3 a4 a5 = jmethod object_ "configureClip" (\() -> (configureClip_impl (javaCast object_ :: GDObject))) () a1 a2 a3 a4 a5

configureClip_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Double -> Bool -> Double -> IO (())
configureClip_super object_ a1 a2 a3 a4 a5 = (configureClip_impl (javaCast object_ :: GDObject)) a1 a2 a3 a4 a5

configureClip_impl :: GDObject -> Int -> Int -> Double -> Bool -> Double -> IO (())
configureClip_impl this !frames !strip !rate !loop_ !volume = do
        assignedValue <- (GDVideoTimeline.new_5 frames strip (rate) loop_ (volume))
        jset (this).video (assignedValue)
        pure ()

new_4 :: Int -> Int -> String -> String -> IO GDObject
new_4 width height name type_ = do
    this <- newRecord_
    init_4 this width height name type_
    pure this

init_4 :: GDObject -> Int -> Int -> String -> String -> IO ()
init_4 this width height name type_ = do
        initFields_ this
        jset (this).name (jforceString (name))
        jset (this).type_ (jforceString (type_))
        Control.Monad.void (GDObject.updateSize this width height)
        features <- (Features.getInstance)
        openGLFeatureFactory <- (OpenGLFeatureFactory.getInstance)
        (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_2D_AND_3D))) >>= \javaGuardValue_ -> if (javaGuardValue_ || (jio (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_3D))))) then do
            assignedValue <- (BaseOffsetBehavior.getInstance)
            jset (this).offsetBehavior (assignedValue)
        else do
            assignedValue <- (fmap (\value_ -> javaCast value_ :: BaseOffsetBehavior.BaseOffsetBehavior) (OffsetBehavior.getInstance))
            jset (this).offsetBehavior (assignedValue)
        pure ()


-- Java overloads of set: calls the overload for the types of the arguments
set :: (JavaObjectClass this_, JavaObjectClass o2, JavaObjectClass o3) => this_ -> String -> o2 -> o3 -> Int -> IO (())
set this a1 a2 a3 a4
    | joverloadMatches a2 (javaNull :: Double) && joverloadMatches a3 (javaNull :: Double) = set_overload1 this a1 (javaCast a2 :: Double) (javaCast a3 :: Double) a4
    | joverloadMatches a2 (javaNull :: Int) && joverloadMatches a3 (javaNull :: Int) = set_overload2 this a1 (javaCast a2 :: Int) (javaCast a3 :: Int) a4
    | jisWidenedArgument a2 (javaNull :: Double) && jisWidenedArgument a3 (javaNull :: Double) = set_overload1 this a1 (jwidenArgument a2 :: Double) (jwidenArgument a3 :: Double) a4
    | otherwise = set_overload2 this a1 (javaCast a2 :: Int) (javaCast a3 :: Int) a4

set_overload1 :: (JavaObjectClass this_) => this_ -> String -> Double -> Double -> Int -> IO (())
set_overload1 object_ a1 a2 a3 a4 = jmethod object_ "set_overload1" (\() -> (set_overload1_impl (javaCast object_ :: GDObject))) () a1 a2 a3 a4

set_overload1_super :: (JavaObjectClass this_) => this_ -> String -> Double -> Double -> Int -> IO (())
set_overload1_super object_ a1 a2 a3 a4 = (set_overload1_impl (javaCast object_ :: GDObject)) a1 a2 a3 a4

set_overload1_impl :: GDObject -> String -> Double -> Double -> Int -> IO (())
set_overload1_impl this !unknown !x !y !zOrder = do
        Control.Monad.void (GDObject.set this unknown (jd2i x) (jd2i y) zOrder)
        pure ()


set_overload2 :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Int -> IO (())
set_overload2 object_ a1 a2 a3 a4 = jmethod object_ "set_overload2" (\() -> (set_overload2_impl (javaCast object_ :: GDObject))) () a1 a2 a3 a4

set_overload2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> Int -> IO (())
set_overload2_super object_ a1 a2 a3 a4 = (set_overload2_impl (javaCast object_ :: GDObject)) a1 a2 a3 a4

set_overload2_impl :: GDObject -> String -> Int -> Int -> Int -> IO (())
set_overload2_impl this !unknown !x !y !zOrder = do
        jset (this).xP (x)
        jset (this).yP (y)
        jset (this).remainderX ((0 :: Double))
        jset (this).remainderY ((0 :: Double))
        jset (this).zOrder (zOrder)
        jset (this).placementDepthBase (0)
        pure ()


updateScale :: (JavaObjectClass this_) => this_ -> Float -> Float -> IO (())
updateScale object_ a1 a2 = jmethod object_ "updateScale" (\() -> (updateScale_impl (javaCast object_ :: GDObject))) () a1 a2

updateScale_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> IO (())
updateScale_super object_ a1 a2 = (updateScale_impl (javaCast object_ :: GDObject)) a1 a2

updateScale_impl :: GDObject -> Float -> Float -> IO (())
updateScale_impl this !scaleX !scaleY = do
        jset (this).initScaleX (scaleX)
        jset (this).initScaleY (scaleY)
        Control.Monad.void (GDObject.updateSize this (jd2i ((((Prelude.fromIntegral (jget (this).width))) * scaleX))) (jd2i ((((Prelude.fromIntegral (jget (this).height))) * scaleY))))
        pure ()


updateSize :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
updateSize object_ a1 a2 = jmethod object_ "updateSize" (\() -> (updateSize_impl (javaCast object_ :: GDObject))) () a1 a2

updateSize_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
updateSize_super object_ a1 a2 = (updateSize_impl (javaCast object_ :: GDObject)) a1 a2

updateSize_impl :: GDObject -> Int -> Int -> IO (())
updateSize_impl this !width !height = do
        jset (this).width (width)
        jset (this).height (height)
        jset (this).halfWidth ((jidiv width 2))
        jset (this).halfHeight ((jidiv height 2))
        pure ()


hasEffect :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
hasEffect object_ a1 = jmethod object_ "hasEffect" (\() -> (hasEffect_impl (javaCast object_ :: GDObject))) () a1

hasEffect_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
hasEffect_super object_ a1 = (hasEffect_impl (javaCast object_ :: GDObject)) a1

hasEffect_impl :: GDObject -> String -> IO (Bool)
hasEffect_impl this !name = do
        jpure (False)


usesMultipleDirections :: (JavaObjectClass this_) => this_ -> IO (Bool)
usesMultipleDirections object_ = jmethod object_ "usesMultipleDirections" (\() -> (usesMultipleDirections_impl (javaCast object_ :: GDObject))) ()

usesMultipleDirections_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
usesMultipleDirections_super object_ = (usesMultipleDirections_impl (javaCast object_ :: GDObject))

usesMultipleDirections_impl :: GDObject -> IO (Bool)
usesMultipleDirections_impl this = do
        jpure (False)


direction :: (JavaObjectClass this_) => this_ -> IO (Int)
direction object_ = jmethod object_ "direction" (\() -> (direction_impl (javaCast object_ :: GDObject))) ()

direction_super :: (JavaObjectClass this_) => this_ -> IO (Int)
direction_super object_ = (direction_impl (javaCast object_ :: GDObject))

direction_impl :: GDObject -> IO (Int)
direction_impl this = do
        (GDObject.directionOrAngle this)


animation_Method :: (JavaObjectClass this_) => this_ -> IO (Int)
animation_Method object_ = jmethod object_ "animation" (\() -> (animation_Method_impl (javaCast object_ :: GDObject))) ()

animation_Method_super :: (JavaObjectClass this_) => this_ -> IO (Int)
animation_Method_super object_ = (animation_Method_impl (javaCast object_ :: GDObject))

animation_Method_impl :: GDObject -> IO (Int)
animation_Method_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).animation)) :: Int32) :: Int))


directionOrAngle :: (JavaObjectClass this_) => this_ -> IO (Int)
directionOrAngle object_ = jmethod object_ "directionOrAngle" (\() -> (directionOrAngle_impl (javaCast object_ :: GDObject))) ()

directionOrAngle_super :: (JavaObjectClass this_) => this_ -> IO (Int)
directionOrAngle_super object_ = (directionOrAngle_impl (javaCast object_ :: GDObject))

directionOrAngle_impl :: GDObject -> IO (Int)
directionOrAngle_impl this = do
    javaCatchReturn $ do
        hoisted_N70509 <- (GDObject.angle_j0 this)
        angle <- jpure ((Prelude.fromIntegral (Prelude.fromIntegral hoisted_N70509 :: Int)))
        (GDObject.usesMultipleDirections this) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            normalized <- jpure ((jirem ((jint (((jirem angle 360)) + 360))) 360))
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jirem ((jidiv ((jint (normalized + 22))) 45)) 8)) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (angle) :: Int32) :: Int))


forceAngle_Method :: (JavaObjectClass this_) => this_ -> IO (Int)
forceAngle_Method object_ = jmethod object_ "forceAngle" (\() -> (forceAngle_Method_impl (javaCast object_ :: GDObject))) ()

forceAngle_Method_super :: (JavaObjectClass this_) => this_ -> IO (Int)
forceAngle_Method_super object_ = (forceAngle_Method_impl (javaCast object_ :: GDObject))

forceAngle_Method_impl :: GDObject -> IO (Int)
forceAngle_Method_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).forceAngle)) :: Int32) :: Int))


animationFrameCount :: (JavaObjectClass this_) => this_ -> IO (Int)
animationFrameCount object_ = jmethod object_ "animationFrameCount" (\() -> (animationFrameCount_impl (javaCast object_ :: GDObject))) ()

animationFrameCount_super :: (JavaObjectClass this_) => this_ -> IO (Int)
animationFrameCount_super object_ = (animationFrameCount_impl (javaCast object_ :: GDObject))

animationFrameCount_impl :: GDObject -> IO (Int)
animationFrameCount_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int))


setAnimationByIndex :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
setAnimationByIndex object_ a1 = jmethod object_ "setAnimationByIndex" (\() -> (setAnimationByIndex_impl (javaCast object_ :: GDObject))) () a1

setAnimationByIndex_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
setAnimationByIndex_super object_ a1 = (setAnimationByIndex_impl (javaCast object_ :: GDObject)) a1

setAnimationByIndex_impl :: GDObject -> Int -> IO (Bool)
setAnimationByIndex_impl this !index = do
        hoisted_N70838 <- (GDObject.getAnimationFromIndex this index)
        (GDObject.setAnimation this (hoisted_N70838))


getAnimationFromIndex :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -> (getAnimationFromIndex_impl (javaCast object_ :: GDObject))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: GDObject)) a1

getAnimationFromIndex_impl :: GDObject -> Int -> IO (String)
getAnimationFromIndex_impl this !index = do
        hoisted_N70930 <- (StringUtil.getInstance)
        jpure ((jget (hoisted_N70930).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) => this_ -> String -> IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -> (getAnimation_impl (javaCast object_ :: GDObject))) () a1

getAnimation_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: GDObject)) a1

getAnimation_impl :: GDObject -> String -> IO (String)
getAnimation_impl this !animationName = do
        javaThrow ((JavaException "RuntimeException" ""))


setAnimation :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -> (setAnimation_impl (javaCast object_ :: GDObject))) () a1

setAnimation_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: GDObject)) a1

setAnimation_impl :: GDObject -> String -> IO (Bool)
setAnimation_impl this !animationName = do
        jpure (False)


width_Method :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (Int)
width_Method object_ a1 = jmethod object_ "width" (\() -> (width_Method_impl (javaCast object_ :: GDObject))) () a1

width_Method_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (Int)
width_Method_super object_ a1 = (width_Method_impl (javaCast object_ :: GDObject)) a1

width_Method_impl :: GDObject -> Graphics.Graphics -> IO (Int)
width_Method_impl this graphicsCanBeNull = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).width)) :: Int32) :: Int))


height_Method :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (Int)
height_Method object_ a1 = jmethod object_ "height" (\() -> (height_Method_impl (javaCast object_ :: GDObject))) () a1

height_Method_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (Int)
height_Method_super object_ a1 = (height_Method_impl (javaCast object_ :: GDObject)) a1

height_Method_impl :: GDObject -> Graphics.Graphics -> IO (Int)
height_Method_impl this graphicsCanBeNull = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).height)) :: Int32) :: Int))


addX :: (JavaObjectClass this_) => this_ -> Double -> IO (())
addX object_ a1 = jmethod object_ "addX" (\() -> (addX_impl (javaCast object_ :: GDObject))) () a1

addX_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
addX_super object_ a1 = (addX_impl (javaCast object_ :: GDObject)) a1

addX_impl :: GDObject -> Double -> IO (())
addX_impl this !change = do
        jset (this).remainderX (((jget (this).remainderX) + change))
        delta <- jpure ((jint (Prelude.fromIntegral (jroundd (jget (this).remainderX)))))
        jset (this).remainderX (((jget (this).remainderX) - (Prelude.fromIntegral delta)))
        jset (this).xP ((jint ((jget (this).xP) + delta)))
        pure ()


-- Java overloads of setX: calls the overload for the types of the arguments
setX :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (())
setX this a1
    | joverloadMatches a1 (javaNull :: Double) = setX_overload1 this (javaCast a1 :: Double)
    | joverloadMatches a1 (javaNull :: Int) = setX_overload2 this (javaCast a1 :: Int)
    | jisWidenedArgument a1 (javaNull :: Double) = setX_overload1 this (jwidenArgument a1 :: Double)
    | otherwise = setX_overload2 this (javaCast a1 :: Int)

setX_overload1 :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setX_overload1 object_ a1 = jmethod object_ "setX_overload1" (\() -> (setX_overload1_impl (javaCast object_ :: GDObject))) () a1

setX_overload1_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setX_overload1_super object_ a1 = (setX_overload1_impl (javaCast object_ :: GDObject)) a1

setX_overload1_impl :: GDObject -> Double -> IO (())
setX_overload1_impl this !x = do
        Control.Monad.void (GDObject.setX_overload2 this (jd2i x))
        pure ()


setX_overload2 :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setX_overload2 object_ a1 = jmethod object_ "setX_overload2" (\() -> (setX_overload2_impl (javaCast object_ :: GDObject))) () a1

setX_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setX_overload2_super object_ a1 = (setX_overload2_impl (javaCast object_ :: GDObject)) a1

setX_overload2_impl :: GDObject -> Int -> IO (())
setX_overload2_impl this !x = do
        jset (this).xP (x)
        pure ()


addY :: (JavaObjectClass this_) => this_ -> Double -> IO (())
addY object_ a1 = jmethod object_ "addY" (\() -> (addY_impl (javaCast object_ :: GDObject))) () a1

addY_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
addY_super object_ a1 = (addY_impl (javaCast object_ :: GDObject)) a1

addY_impl :: GDObject -> Double -> IO (())
addY_impl this !change = do
        jset (this).remainderY (((jget (this).remainderY) + change))
        delta <- jpure ((jint (Prelude.fromIntegral (jroundd (jget (this).remainderY)))))
        jset (this).remainderY (((jget (this).remainderY) - (Prelude.fromIntegral delta)))
        jset (this).yP ((jint ((jget (this).yP) + delta)))
        pure ()


-- Java overloads of setY: calls the overload for the types of the arguments
setY :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (())
setY this a1
    | joverloadMatches a1 (javaNull :: Double) = setY_overload1 this (javaCast a1 :: Double)
    | joverloadMatches a1 (javaNull :: Int) = setY_overload2 this (javaCast a1 :: Int)
    | jisWidenedArgument a1 (javaNull :: Double) = setY_overload1 this (jwidenArgument a1 :: Double)
    | otherwise = setY_overload2 this (javaCast a1 :: Int)

setY_overload1 :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setY_overload1 object_ a1 = jmethod object_ "setY_overload1" (\() -> (setY_overload1_impl (javaCast object_ :: GDObject))) () a1

setY_overload1_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setY_overload1_super object_ a1 = (setY_overload1_impl (javaCast object_ :: GDObject)) a1

setY_overload1_impl :: GDObject -> Double -> IO (())
setY_overload1_impl this !y = do
        Control.Monad.void (GDObject.setY_overload2 this (jd2i y))
        pure ()


setY_overload2 :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setY_overload2 object_ a1 = jmethod object_ "setY_overload2" (\() -> (setY_overload2_impl (javaCast object_ :: GDObject))) () a1

setY_overload2_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setY_overload2_super object_ a1 = (setY_overload2_impl (javaCast object_ :: GDObject)) a1

setY_overload2_impl :: GDObject -> Int -> IO (())
setY_overload2_impl this !y = do
        jset (this).yP (y)
        pure ()


x :: (JavaObjectClass this_) => this_ -> IO (Int)
x object_ = jmethod object_ "x" (\() -> (x_impl (javaCast object_ :: GDObject))) ()

x_super :: (JavaObjectClass this_) => this_ -> IO (Int)
x_super object_ = (x_impl (javaCast object_ :: GDObject))

x_impl :: GDObject -> IO (Int)
x_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).xP)) :: Int32) :: Int))


y :: (JavaObjectClass this_) => this_ -> IO (Int)
y object_ = jmethod object_ "y" (\() -> (y_impl (javaCast object_ :: GDObject))) ()

y_super :: (JavaObjectClass this_) => this_ -> IO (Int)
y_super object_ = (y_impl (javaCast object_ :: GDObject))

y_impl :: GDObject -> IO (Int)
y_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).yP)) :: Int32) :: Int))


angleToObject :: (JavaObjectClass this_) => this_ -> GDObject -> IO (Int)
angleToObject object_ a1 = jmethod object_ "angleToObject" (\() -> (angleToObject_impl (javaCast object_ :: GDObject))) () a1

angleToObject_super :: (JavaObjectClass this_) => this_ -> GDObject -> IO (Int)
angleToObject_super object_ a1 = (angleToObject_impl (javaCast object_ :: GDObject)) a1

angleToObject_impl :: GDObject -> GDObject -> IO (Int)
angleToObject_impl this other = do
        hoisted_N72250 <- (GDObject.centerX other)
        hoisted_N72269 <- (GDObject.centerY other)
        (GDObject.angleToPosition this (hoisted_N72250) (hoisted_N72269))


angleToPosition :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
angleToPosition object_ a1 a2 = jmethod object_ "angleToPosition" (\() -> (angleToPosition_impl (javaCast object_ :: GDObject))) () a1 a2

angleToPosition_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (Int)
angleToPosition_super object_ a1 a2 = (angleToPosition_impl (javaCast object_ :: GDObject)) a1 a2

angleToPosition_impl :: GDObject -> Int -> Int -> IO (Int)
angleToPosition_impl this !x !y = do
        hoisted_N72421 <- (GDObject.centerY this)
        hoisted_N72455 <- (GDObject.centerX this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (Prelude.fromIntegral (jroundd ((Prelude.atan2 ((Prelude.fromIntegral (jint (y - hoisted_N72421)))) ((Prelude.fromIntegral (jint (x - hoisted_N72455))))) * 180 / pi))))) :: Int32) :: Int))


boundingBoxLeft :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxLeft object_ = jmethod object_ "boundingBoxLeft" (\() -> (boundingBoxLeft_impl (javaCast object_ :: GDObject))) ()

boundingBoxLeft_super :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxLeft_super object_ = (boundingBoxLeft_impl (javaCast object_ :: GDObject))

boundingBoxLeft_impl :: GDObject -> IO (Int)
boundingBoxLeft_impl this = do
        (GDObject.x this)


boundingBoxBottom :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxBottom object_ = jmethod object_ "boundingBoxBottom" (\() -> (boundingBoxBottom_impl (javaCast object_ :: GDObject))) ()

boundingBoxBottom_super :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxBottom_super object_ = (boundingBoxBottom_impl (javaCast object_ :: GDObject))

boundingBoxBottom_impl :: GDObject -> IO (Int)
boundingBoxBottom_impl this = do
        (GDObject.y2 this)


boundingBoxTop :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxTop object_ = jmethod object_ "boundingBoxTop" (\() -> (boundingBoxTop_impl (javaCast object_ :: GDObject))) ()

boundingBoxTop_super :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxTop_super object_ = (boundingBoxTop_impl (javaCast object_ :: GDObject))

boundingBoxTop_impl :: GDObject -> IO (Int)
boundingBoxTop_impl this = do
        (GDObject.y this)


xFromAngleAndDistance :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
xFromAngleAndDistance object_ a1 a2 = jmethod object_ "xFromAngleAndDistance" (\() -> (xFromAngleAndDistance_impl (javaCast object_ :: GDObject))) () a1 a2

xFromAngleAndDistance_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
xFromAngleAndDistance_super object_ a1 a2 = (xFromAngleAndDistance_impl (javaCast object_ :: GDObject)) a1 a2

xFromAngleAndDistance_impl :: GDObject -> Double -> Double -> IO (Double)
xFromAngleAndDistance_impl this !degrees !distance = do
        hoisted_N72698 <- (GDObject.centerX this)
        jpure ((((Prelude.fromIntegral hoisted_N72698)) + (distance * (Prelude.cos (degrees * pi / 180)))))


yFromAngleAndDistance :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
yFromAngleAndDistance object_ a1 a2 = jmethod object_ "yFromAngleAndDistance" (\() -> (yFromAngleAndDistance_impl (javaCast object_ :: GDObject))) () a1 a2

yFromAngleAndDistance_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (Double)
yFromAngleAndDistance_super object_ a1 a2 = (yFromAngleAndDistance_impl (javaCast object_ :: GDObject)) a1 a2

yFromAngleAndDistance_impl :: GDObject -> Double -> Double -> IO (Double)
yFromAngleAndDistance_impl this !degrees !distance = do
        hoisted_N72862 <- (GDObject.centerY this)
        jpure ((((Prelude.fromIntegral hoisted_N72862)) + (distance * (Prelude.sin (degrees * pi / 180)))))


boundingBoxCenterX :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxCenterX object_ = jmethod object_ "boundingBoxCenterX" (\() -> (boundingBoxCenterX_impl (javaCast object_ :: GDObject))) ()

boundingBoxCenterX_super :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxCenterX_super object_ = (boundingBoxCenterX_impl (javaCast object_ :: GDObject))

boundingBoxCenterX_impl :: GDObject -> IO (Int)
boundingBoxCenterX_impl this = do
        (GDObject.centerX this)


boundingBoxCenterY :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxCenterY object_ = jmethod object_ "boundingBoxCenterY" (\() -> (boundingBoxCenterY_impl (javaCast object_ :: GDObject))) ()

boundingBoxCenterY_super :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxCenterY_super object_ = (boundingBoxCenterY_impl (javaCast object_ :: GDObject))

boundingBoxCenterY_impl :: GDObject -> IO (Int)
boundingBoxCenterY_impl this = do
        (GDObject.centerY this)


boundingBoxRight :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxRight object_ = jmethod object_ "boundingBoxRight" (\() -> (boundingBoxRight_impl (javaCast object_ :: GDObject))) ()

boundingBoxRight_super :: (JavaObjectClass this_) => this_ -> IO (Int)
boundingBoxRight_super object_ = (boundingBoxRight_impl (javaCast object_ :: GDObject))

boundingBoxRight_impl :: GDObject -> IO (Int)
boundingBoxRight_impl this = do
        (GDObject.x2 this)


scaleX_Method :: (JavaObjectClass this_) => this_ -> IO (Float)
scaleX_Method object_ = jmethod object_ "scaleX" (\() -> (scaleX_Method_impl (javaCast object_ :: GDObject))) ()

scaleX_Method_super :: (JavaObjectClass this_) => this_ -> IO (Float)
scaleX_Method_super object_ = (scaleX_Method_impl (javaCast object_ :: GDObject))

scaleX_Method_impl :: GDObject -> IO (Float)
scaleX_Method_impl this = do
        jpure ((jget (this).scaleX))


scaleY_Method :: (JavaObjectClass this_) => this_ -> IO (Float)
scaleY_Method object_ = jmethod object_ "scaleY" (\() -> (scaleY_Method_impl (javaCast object_ :: GDObject))) ()

scaleY_Method_super :: (JavaObjectClass this_) => this_ -> IO (Float)
scaleY_Method_super object_ = (scaleY_Method_impl (javaCast object_ :: GDObject))

scaleY_Method_impl :: GDObject -> IO (Float)
scaleY_Method_impl this = do
        jpure ((jget (this).scaleY))


collisionParts :: (JavaObjectClass this_) => this_ -> IO (JavaArray (JavaArray (Double)))
collisionParts object_ = jmethod object_ "collisionParts" (\() -> (collisionParts_impl (javaCast object_ :: GDObject))) ()

collisionParts_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (JavaArray (Double)))
collisionParts_super object_ = (collisionParts_impl (javaCast object_ :: GDObject))

collisionParts_impl :: GDObject -> IO (JavaArray (JavaArray (Double)))
collisionParts_impl this = do
        jpure ((if (((jget (this).animation) >= 0) && ((jget (this).animation) < (jlength (jget (this).animationParts)))) then (jindex ((jget (this).animationParts)) ((jget (this).animation))) else (jget (this).centeredParts)))


intersectsCenteredParts :: (JavaObjectClass this_) => this_ -> GDObject -> IO (Bool)
intersectsCenteredParts object_ a1 = jmethod object_ "intersectsCenteredParts" (\() -> (intersectsCenteredParts_impl (javaCast object_ :: GDObject))) () a1

intersectsCenteredParts_super :: (JavaObjectClass this_) => this_ -> GDObject -> IO (Bool)
intersectsCenteredParts_super object_ a1 = (intersectsCenteredParts_impl (javaCast object_ :: GDObject)) a1

intersectsCenteredParts_impl :: GDObject -> GDObject -> IO (Bool)
intersectsCenteredParts_impl this box = do
    javaCatchReturn $ do
        when (((jget (this).scaleX) == ((0 :: Float))) || ((jget (this).scaleY) == ((0 :: Float)))) $ do
            javaReturn (False :: Bool)
        hoisted_N73895 <- (GDObject.x box)
        hoisted_N73926 <- jpure ((jget (box).width))
        hoisted_N73961 <- jpure ((jget (box).boxOriginX))
        hoisted_N74003 <- jpure ((jget (box).scaleX))
        hoisted_N74034 <- (GDObject.x this)
        cx <- jpure ((((((((Prelude.fromIntegral hoisted_N73895)) + (((Prelude.fromIntegral hoisted_N73926)) * 0.5)) - (hoisted_N73961 * ((jf2d (Prelude.abs (hoisted_N74003)))))) - ((Prelude.fromIntegral hoisted_N74034)))) / ((jf2d (jget (this).scaleX)))))
        hoisted_N74134 <- (GDObject.y box)
        hoisted_N74165 <- jpure ((jget (box).height))
        hoisted_N74200 <- jpure ((jget (box).boxOriginY))
        hoisted_N74242 <- jpure ((jget (box).scaleY))
        hoisted_N74273 <- (GDObject.y this)
        cy <- jpure ((((((((Prelude.fromIntegral hoisted_N74134)) + (((Prelude.fromIntegral hoisted_N74165)) * 0.5)) - (hoisted_N74200 * ((jf2d (Prelude.abs (hoisted_N74242)))))) - ((Prelude.fromIntegral hoisted_N74273)))) / ((jf2d (jget (this).scaleY)))))
        halfWidth <- jpure ((Prelude.abs ((((Prelude.fromIntegral (jget (box).width))) * 0.5) / ((jf2d (jget (this).scaleX))))))
        halfHeight <- jpure ((Prelude.abs ((((Prelude.fromIntegral (jget (box).height))) * 0.5) / ((jf2d (jget (this).scaleY))))))
        (GDObject.collisionParts this) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \vertices -> javaIteration (pure ()) $ do
            separated <- newIORef =<< jpure (False :: Bool)
            Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [(Prelude.negate 4), (Prelude.negate 4) + (2) .. (jlength (jget vertices)) - 1] $ \edge -> javaIteration (pure ()) $ do
                next <- jpure ((if ((jint (edge + 2)) == (jlength (jget vertices))) then 0 else (jint (edge + 2))))
                nx <- jpure ((if (edge < 0) then (Prelude.fromIntegral ((if (edge == (Prelude.negate 4)) then 1 else 0))) else ((jindex ((jget vertices)) ((jint (next + 1)))) - (jindex ((jget vertices)) ((jint (edge + 1)))))))
                ny <- jpure ((if (edge < 0) then (Prelude.fromIntegral ((if (edge == (Prelude.negate 2)) then 1 else 0))) else ((jindex ((jget vertices)) (edge)) - (jindex ((jget vertices)) (next)))))
                when ((nx == ((0 :: Double))) && (ny == ((0 :: Double)))) $ do
                    throwIO JavaContinue
                radius <- jpure (((halfWidth * (Prelude.abs nx)) + (halfHeight * (Prelude.abs ny))))
                min <- newIORef =<< jpure ((1 / 0 :: Double) :: Double)
                max <- newIORef =<< jpure (((-1) / 0 :: Double) :: Double)
                forM_ [0, 0 + (2) .. (jlength (jget vertices)) - 1] $ \point -> javaIteration (pure ()) $ do
                    distance <- jpure ((((((jindex ((jget vertices)) (point)) - cx)) * nx) + ((((jindex ((jget vertices)) ((jint (point + 1)))) - cy)) * ny)))
                    jset min ((jmin (jget min) (distance)))
                    jset max ((jmax (jget max) (distance)))
                when (((jget min) > radius) || ((jget max) < (Prelude.negate radius))) $ do
                    jset separated (True)
                    throwIO JavaBreak
            readIORef separated >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                javaReturn (True :: Bool)
        jpure (False)


rotateAboutOrigin :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
rotateAboutOrigin object_ a1 a2 = jmethod object_ "rotateAboutOrigin" (\() -> (rotateAboutOrigin_impl (javaCast object_ :: GDObject))) () a1 a2

rotateAboutOrigin_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> IO (())
rotateAboutOrigin_super object_ a1 a2 = (rotateAboutOrigin_impl (javaCast object_ :: GDObject)) a1 a2

rotateAboutOrigin_impl :: GDObject -> Double -> Double -> IO (())
rotateAboutOrigin_impl this !originX !originY = do
        jset (this).centerAtOrigin (True)
        hoisted_N76138 <- (GDObject.angle_j0 this)
        radians <- jpure (((Prelude.fromIntegral hoisted_N76138) * pi / 180))
        cosine <- jpure ((Prelude.cos radians))
        sine <- jpure ((Prelude.sin radians))
        x <- jpure (((((Prelude.fromIntegral (jget (this).width))) * 0.5) - originX))
        y <- jpure (((((Prelude.fromIntegral (jget (this).height))) * 0.5) - originY))
        jset (this).boxOriginX (((((Prelude.fromIntegral (jget (this).width))) * 0.5) - (((x * cosine) - (y * sine)))))
        jset (this).boxOriginY (((((Prelude.fromIntegral (jget (this).height))) * 0.5) - (((x * sine) + (y * cosine)))))
        pure ()


centerX :: (JavaObjectClass this_) => this_ -> IO (Int)
centerX object_ = jmethod object_ "centerX" (\() -> (centerX_impl (javaCast object_ :: GDObject))) ()

centerX_super :: (JavaObjectClass this_) => this_ -> IO (Int)
centerX_super object_ = (centerX_impl (javaCast object_ :: GDObject))

centerX_impl :: GDObject -> IO (Int)
centerX_impl this = do
        hoisted_N76768 <- jpure ((jget (this).centerAtOrigin))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if hoisted_N76768 then (jio (GDObject.x this)) else (jint ((jint ((jio (GDObject.x this)) + (jidiv (jget (this).width) 2))) - (jd2i ((((Prelude.fromIntegral (jget (this).width))) * (jget (this).maskAnchorX)))))))) :: Int32) :: Int))


centerY :: (JavaObjectClass this_) => this_ -> IO (Int)
centerY object_ = jmethod object_ "centerY" (\() -> (centerY_impl (javaCast object_ :: GDObject))) ()

centerY_super :: (JavaObjectClass this_) => this_ -> IO (Int)
centerY_super object_ = (centerY_impl (javaCast object_ :: GDObject))

centerY_impl :: GDObject -> IO (Int)
centerY_impl this = do
        hoisted_N76941 <- jpure ((jget (this).centerAtOrigin))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if hoisted_N76941 then (jio (GDObject.y this)) else (jint ((jint ((jio (GDObject.y this)) + (jidiv (jget (this).height) 2))) - (jd2i ((((Prelude.fromIntegral (jget (this).height))) * (jget (this).maskAnchorY)))))))) :: Int32) :: Int))


x2 :: (JavaObjectClass this_) => this_ -> IO (Int)
x2 object_ = jmethod object_ "x2" (\() -> (x2_impl (javaCast object_ :: GDObject))) ()

x2_super :: (JavaObjectClass this_) => this_ -> IO (Int)
x2_super object_ = (x2_impl (javaCast object_ :: GDObject))

x2_impl :: GDObject -> IO (Int)
x2_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint ((jget (this).xP) + (jget (this).width)))) :: Int32) :: Int))


y2 :: (JavaObjectClass this_) => this_ -> IO (Int)
y2 object_ = jmethod object_ "y2" (\() -> (y2_impl (javaCast object_ :: GDObject))) ()

y2_super :: (JavaObjectClass this_) => this_ -> IO (Int)
y2_super object_ = (y2_impl (javaCast object_ :: GDObject))

y2_impl :: GDObject -> IO (Int)
y2_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint ((jget (this).yP) + (jget (this).height)))) :: Int32) :: Int))


pointX :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (Int)
pointX object_ a1 = jmethod object_ "pointX" (\() -> (pointX_impl (javaCast object_ :: GDObject))) () a1

pointX_super :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (Int)
pointX_super object_ a1 = (pointX_impl (javaCast object_ :: GDObject)) a1

pointX_impl :: GDObject -> GPoint.GPoint -> IO (Int)
pointX_impl this point = do
        adjustedAngle <- newIORef =<< jpure ((Prelude.fromIntegral (Prelude.fromIntegral (jget (this).angleP) :: Int)) :: Int)
        fix $ \loop -> pure () >>= \() -> readIORef adjustedAngle >>= \javaGuardValue_ -> when (javaGuardValue_ > 359) $ javaIteration (loop) $ do
            jset adjustedAngle ((jint ((jget adjustedAngle) - 360)))
        fix $ \loop -> pure () >>= \() -> readIORef adjustedAngle >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ javaIteration (loop) $ do
            jset adjustedAngle ((jint ((jget adjustedAngle) + 360)))
        hoisted_N77522 <- (NoDecimalTrigTable.cos ((jget (this).noDecimalTrigTable)) (jget adjustedAngle))
        hoisted_N77577 <- (GPoint.getX point)
        x <- jpure ((jidiv (jint (Prelude.fromIntegral ((hoisted_N77522 * ((Prelude.fromIntegral ((jint ((jint (hoisted_N77577 - (jget (this).halfWidth))) - ((jidiv (jget (this).halfWidth) 2))))))))))) (jget ((jget (this).noDecimalTrigTable)).sCALE)))
        hoisted_N77719 <- jpure ((jget (this).xP))
        hoisted_N77762 <- jpure ((jget (this).offsetX))
        hoisted_N77784 <- (BaseOffsetBehavior.pointX ((jget (this).offsetBehavior)) (jget (this).halfWidth))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i (((((Prelude.fromIntegral hoisted_N77719)) + ((((Prelude.fromIntegral x)) * hoisted_N77762))) + ((Prelude.fromIntegral hoisted_N77784)))))) :: Int32) :: Int))


pointY :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (Int)
pointY object_ a1 = jmethod object_ "pointY" (\() -> (pointY_impl (javaCast object_ :: GDObject))) () a1

pointY_super :: (JavaObjectClass this_) => this_ -> GPoint.GPoint -> IO (Int)
pointY_super object_ a1 = (pointY_impl (javaCast object_ :: GDObject)) a1

pointY_impl :: GDObject -> GPoint.GPoint -> IO (Int)
pointY_impl this point = do
    javaCatchReturn $ do
        adjustedAngle <- newIORef =<< jpure ((Prelude.fromIntegral (Prelude.fromIntegral (jget (this).angleP) :: Int)) :: Int)
        fix $ \loop -> pure () >>= \() -> readIORef adjustedAngle >>= \javaGuardValue_ -> when (javaGuardValue_ > 359) $ javaIteration (loop) $ do
            jset adjustedAngle ((jint ((jget adjustedAngle) - 360)))
        fix $ \loop -> pure () >>= \() -> readIORef adjustedAngle >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ javaIteration (loop) $ do
            jset adjustedAngle ((jint ((jget adjustedAngle) + 360)))
        (GPoint.getX point) >>= \javaGuardValue_ -> if (javaGuardValue_ > (jget (this).halfWidth)) then do
            hoisted_N78480 <- (NoDecimalTrigTable.sin ((jget (this).noDecimalTrigTable)) (jget adjustedAngle))
            hoisted_N78530 <- (GPoint.getY point)
            y <- jpure ((jidiv (jint (Prelude.fromIntegral ((hoisted_N78480 * ((Prelude.fromIntegral ((jint (hoisted_N78530 - ((jidiv (jget (this).halfHeight) 2))))))))))) (jget ((jget (this).noDecimalTrigTable)).sCALE)))
            hoisted_N78656 <- jpure ((jget (this).yP))
            hoisted_N78699 <- jpure ((jget (this).offsetY))
            hoisted_N78721 <- (BaseOffsetBehavior.pointY ((jget (this).offsetBehavior)) (jget (this).halfHeight))
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i (((((Prelude.fromIntegral hoisted_N78656)) + ((((Prelude.fromIntegral y)) * hoisted_N78699))) + ((Prelude.fromIntegral hoisted_N78721)))))) :: Int32) :: Int) :: Int)
        else do
            hoisted_N78136 <- (NoDecimalTrigTable.sin ((jget (this).noDecimalTrigTable)) (jget adjustedAngle))
            hoisted_N78191 <- (GPoint.getY point)
            y <- jpure ((jidiv (jint (Prelude.fromIntegral ((hoisted_N78136 * ((Prelude.fromIntegral (jint (Prelude.negate ((jint (hoisted_N78191 - ((jidiv (jget (this).halfHeight) 2))))))))))))) (jget ((jget (this).noDecimalTrigTable)).sCALE)))
            hoisted_N78318 <- jpure ((jget (this).yP))
            hoisted_N78361 <- jpure ((jget (this).offsetY))
            hoisted_N78383 <- (BaseOffsetBehavior.pointY ((jget (this).offsetBehavior)) (jget (this).halfHeight))
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jd2i (((((Prelude.fromIntegral hoisted_N78318)) + ((((Prelude.fromIntegral y)) * hoisted_N78361))) + ((Prelude.fromIntegral hoisted_N78383)))))) :: Int32) :: Int) :: Int)


setAngle_j1 :: (JavaObjectClass this_) => this_ -> Int16 -> IO (())
setAngle_j1 object_ a1 = jmethod object_ "setAngle" (\() -> (setAngle_j1_impl (javaCast object_ :: GDObject))) () a1

setAngle_j1_super :: (JavaObjectClass this_) => this_ -> Int16 -> IO (())
setAngle_j1_super object_ a1 = (setAngle_j1_impl (javaCast object_ :: GDObject)) a1

setAngle_j1_impl :: GDObject -> Int16 -> IO (())
setAngle_j1_impl this !angle = do
        jset (this).angleP (angle)
        pure ()


setAngle_j2 :: (JavaObjectClass this_) => this_ -> Int16 -> GDGameLayer.GDGameLayer -> IO (())
setAngle_j2 object_ a1 a2 = jmethod object_ "setAngle_2" (\() -> (setAngle_j2_impl (javaCast object_ :: GDObject))) () a1 a2

setAngle_j2_super :: (JavaObjectClass this_) => this_ -> Int16 -> GDGameLayer.GDGameLayer -> IO (())
setAngle_j2_super object_ a1 a2 = (setAngle_j2_impl (javaCast object_ :: GDObject)) a1 a2

setAngle_j2_impl :: GDObject -> Int16 -> GDGameLayer.GDGameLayer -> IO (())
setAngle_j2_impl this !angle gameLayer = do
        jset (this).updateSinceSetAngle (False)
        adjustedAngle <- newIORef =<< jpure (angle :: Int16)
        fix $ \loop -> pure () >>= \() -> when (((Prelude.fromIntegral (Prelude.fromIntegral (jget adjustedAngle) :: Int))) > 359) $ javaIteration (loop) $ do
            jset adjustedAngle ((Prelude.fromIntegral (jint ((Prelude.fromIntegral (jget adjustedAngle) :: Int) - 360))))
        fix $ \loop -> pure () >>= \() -> when (((Prelude.fromIntegral (Prelude.fromIntegral (jget adjustedAngle) :: Int))) < 0) $ javaIteration (loop) $ do
            jset adjustedAngle ((Prelude.fromIntegral (jint ((Prelude.fromIntegral (jget adjustedAngle) :: Int) + 360))))
        change <- jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (((Prelude.fromIntegral (Prelude.fromIntegral (jget adjustedAngle) :: Int))) - ((Prelude.fromIntegral (Prelude.fromIntegral (jget (this).angleP) :: Int)))))) :: Int16)))
        jset (this).angleP ((jget adjustedAngle))
        Control.Monad.void (GDGameLayer.setRotation gameLayer change)
        pure ()

-- The Java overloads of setAngle by their parameter count
class JArity_GDObject_setAngle f_ where
    setAngle :: f_
instance (JavaObjectClass this_, a1 ~ (Int16), r_ ~ (())) => JArity_GDObject_setAngle (this_ -> a1 -> IO r_) where
    setAngle = setAngle_j1
instance (JavaObjectClass this_, a1 ~ (Int16), a2 ~ (GDGameLayer.GDGameLayer), r_ ~ (())) => JArity_GDObject_setAngle (this_ -> a1 -> a2 -> IO r_) where
    setAngle = setAngle_j2


angle_j1 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int16)
angle_j1 object_ a1 = jmethod object_ "angle" (\() -> (angle_j1_impl (javaCast object_ :: GDObject))) () a1

angle_j1_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Int16)
angle_j1_super object_ a1 = (angle_j1_impl (javaCast object_ :: GDObject)) a1

angle_j1_impl :: GDObject -> GDGameLayer.GDGameLayer -> IO (Int16)
angle_j1_impl this gameLayer = do
        jpure ((jget (this).angleP))


angle_j0 :: (JavaObjectClass this_) => this_ -> IO (Int16)
angle_j0 object_ = jmethod object_ "angle_0" (\() -> (angle_j0_impl (javaCast object_ :: GDObject))) ()

angle_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int16)
angle_j0_super object_ = (angle_j0_impl (javaCast object_ :: GDObject))

angle_j0_impl :: GDObject -> IO (Int16)
angle_j0_impl this = do
        jpure ((jget (this).angleP))

-- The Java overloads of Angle by their parameter count
class JArity_GDObject_angle f_ where
    angle :: f_
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), r_ ~ (Int16)) => JArity_GDObject_angle (this_ -> a1 -> IO r_) where
    angle = angle_j1
instance (JavaObjectClass this_, r_ ~ (Int16)) => JArity_GDObject_angle (this_ -> IO r_) where
    angle = angle_j0


-- Java overloads of Variable: calls the overload for the types of the arguments
variable :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
variable this a1
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (variable_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (variable_overload2 this (javaCast a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (variable_overload2 this (jwidenArgument a1 :: Float))
    | otherwise = fmap jtoObject (variable_overload2 this (javaCast a1 :: Float))

variable_overload1 :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
variable_overload1 object_ a1 = jmethod object_ "variable_overload1" (\() -> (variable_overload1_impl (javaCast object_ :: GDObject))) () a1

variable_overload1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
variable_overload1_super object_ a1 = (variable_overload1_impl (javaCast object_ :: GDObject)) a1

variable_overload1_impl :: GDObject -> Int -> IO (Int)
variable_overload1_impl this !value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


variable_overload2 :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
variable_overload2 object_ a1 = jmethod object_ "variable_overload2" (\() -> (variable_overload2_impl (javaCast object_ :: GDObject))) () a1

variable_overload2_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
variable_overload2_super object_ a1 = (variable_overload2_impl (javaCast object_ :: GDObject)) a1

variable_overload2_impl :: GDObject -> Float -> IO (Float)
variable_overload2_impl this !value = do
        jpure (value)


-- Java overloads of VariableChildCount: calls the overload for the types of the arguments
variableChildCount :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Int)
variableChildCount this a1
    | joverloadMatches a1 (javaNull :: JavaArray (Int)) = variableChildCount_overload1 this (javaCast a1 :: JavaArray (Int))
    | joverloadMatches a1 (javaNull :: JavaArray (String)) = variableChildCount_overload2 this (javaCast a1 :: JavaArray (String))
    | otherwise = variableChildCount_overload2 this (javaCast a1 :: JavaArray (String))

variableChildCount_overload1 :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (Int)
variableChildCount_overload1 object_ a1 = jmethod object_ "variableChildCount_overload1" (\() -> (variableChildCount_overload1_impl (javaCast object_ :: GDObject))) () a1

variableChildCount_overload1_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> IO (Int)
variableChildCount_overload1_super object_ a1 = (variableChildCount_overload1_impl (javaCast object_ :: GDObject)) a1

variableChildCount_overload1_impl :: GDObject -> JavaArray (Int) -> IO (Int)
variableChildCount_overload1_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


variableChildCount_overload2 :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Int)
variableChildCount_overload2 object_ a1 = jmethod object_ "variableChildCount_overload2" (\() -> (variableChildCount_overload2_impl (javaCast object_ :: GDObject))) () a1

variableChildCount_overload2_super :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Int)
variableChildCount_overload2_super object_ a1 = (variableChildCount_overload2_impl (javaCast object_ :: GDObject)) a1

variableChildCount_overload2_impl :: GDObject -> JavaArray (String) -> IO (Int)
variableChildCount_overload2_impl this array = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength array)) :: Int32) :: Int))


objectName :: (JavaObjectClass this_) => this_ -> IO (String)
objectName object_ = jmethod object_ "objectName" (\() -> (objectName_impl (javaCast object_ :: GDObject))) ()

objectName_super :: (JavaObjectClass this_) => this_ -> IO (String)
objectName_super object_ = (objectName_impl (javaCast object_ :: GDObject))

objectName_impl :: GDObject -> IO (String)
objectName_impl this = do
        jpure ((jget (this).name))


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDObject))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDObject))

reset_impl :: GDObject -> IO (())
reset_impl this = do
        pure ()


getBehavior :: (JavaObjectClass this_) => this_ -> Int -> IO (GDBehavior.GDBehavior)
getBehavior object_ a1 = jmethod object_ "getBehavior" (\() -> (getBehavior_impl (javaCast object_ :: GDObject))) () a1

getBehavior_super :: (JavaObjectClass this_) => this_ -> Int -> IO (GDBehavior.GDBehavior)
getBehavior_super object_ a1 = (getBehavior_impl (javaCast object_ :: GDObject)) a1

getBehavior_impl :: GDObject -> Int -> IO (GDBehavior.GDBehavior)
getBehavior_impl this !index = do
        jpure ((javaCast (jindex ((jget (this).behaviorArray)) (index)) :: GDBehavior.GDBehavior))


toShortString :: (JavaObjectClass this_) => this_ -> IO (String)
toShortString object_ = jmethod object_ "toShortString" (\() -> (toShortString_impl (javaCast object_ :: GDObject))) ()

toShortString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toShortString_super object_ = (toShortString_impl (javaCast object_ :: GDObject))

toShortString_impl :: GDObject -> IO (String)
toShortString_impl this = do
        commonSeps <- (CommonSeps.getInstance)
        gdObjectStrings <- (GDObjectStrings.getInstance)
        positionStrings <- (PositionStrings.getInstance)
        commonLabels <- (CommonLabels.getInstance)
        stringBuilder <- (StringMaker.new_)
        hoisted_N80286 <- (StringMaker.append stringBuilder (jget (gdObjectStrings).gDOBJECT))
        hoisted_N80342 <- (CommonSeps.getInstance)
        (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append hoisted_N80286 (jget (hoisted_N80342).cOLON)))) (jget (this).name)))) (jget (commonSeps).sPACE)))) (jget (positionStrings).x_LABEL)))) (jget (this).xP)))) (jget (positionStrings).y_LABEL)))) (jget (this).yP)))) (jget (commonLabels).wIDTH_LABEL)))) (jget (this).width)))) (jget (commonLabels).hEIGHT_LABEL)))) (jget (this).height)))))


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: GDObject))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: GDObject))

toString_impl :: GDObject -> IO (String)
toString_impl this = do
        commonSeps <- (CommonSeps.getInstance)
        graphicsStrings <- (GraphicsStrings.getInstance)
        positionStrings <- (PositionStrings.getInstance)
        commonLabels <- (CommonLabels.getInstance)
        gdObjectStrings <- (GDObjectStrings.getInstance)
        stringBuilder <- (StringMaker.new_)
        hoisted_N81319 <- (StringMaker.append stringBuilder (jget (gdObjectStrings).gDOBJECT))
        hoisted_N81375 <- (CommonSeps.getInstance)
        hoisted_N81398 <- jpure ((jget (this).name))
        hoisted_N81301 <- (StringMaker.append ((jio (StringMaker.append hoisted_N81319 (jget (hoisted_N81375).cOLON)))) hoisted_N81398)
        (StringMaker.toString ((jio (StringMaker.appendfloat ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendfloat ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint hoisted_N81301 (javaHashCode this)))) (jget (commonSeps).sPACE)))) (jget (positionStrings).x_LABEL)))) (jget (this).xP)))) (jget (positionStrings).y_LABEL)))) (jget (this).yP)))) (jget (commonSeps).sPACE)))) (jget (positionStrings).z_LABEL)))) (jget (this).zOrder)))) (jget (commonSeps).sPACE)))) (jget (commonLabels).wIDTH_LABEL)))) (jget (this).width)))) (jget (commonSeps).sPACE)))) (jget (commonLabels).hEIGHT_LABEL)))) (jget (this).height)))) (jget (commonSeps).sPACE)))) (jget (commonLabels).wIDTH_LABEL)))) (jget (this).halfWidth)))) (jget (commonSeps).sPACE)))) (jget (commonLabels).hEIGHT_LABEL)))) (jget (this).halfHeight)))) (jget (commonSeps).sPACE)))) (jget (graphicsStrings).aNIMATION)))) (jget (this).animation)))) (jget (commonSeps).sPACE)))) (jget (graphicsStrings).aNGLE)))) (jget (commonSeps).cOLON)))) (Prelude.fromIntegral (Prelude.fromIntegral (jget (this).angleP) :: Int))))) (jget (commonSeps).sPACE)))) (jget (graphicsStrings).mOVEMENT_ANGLE)))) (jget (commonSeps).cOLON)))) (jget (this).movement_angle)))) (jget (commonSeps).sPACE)))) (jget (graphicsStrings).rOTATION)))) (jget (commonSeps).cOLON)))) (jget (this).rotationP)))) (jget (commonSeps).sPACE)))) (jget (graphicsStrings).oPACITY)))) (jget (commonSeps).cOLON)))) (jget (this).opacity)))))


