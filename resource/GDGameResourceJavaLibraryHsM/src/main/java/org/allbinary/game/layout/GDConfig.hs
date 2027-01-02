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
module GDConfig where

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
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory

default (Int, Int64, Double)

data GDConfig = GDConfig
    { header_ :: JavaHeader
    , fingerControls :: IORef (Bool)
    , exactText :: IORef (Bool)
    }

instance JavaNull GDConfig where
    javaNull = javaNullRecord "GDConfig"

instance JavaEquals GDConfig where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDConfig where
    (==) = jrecordEquals

instance JavaObjectClass GDConfig where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layout.GDConfig"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "fingerControls" GDConfig a where
    jfieldOf object = object.fingerControls

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "exactText" GDConfig a where
    jfieldOf object = object.exactText

instance_ :: GDConfig
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDConfig
newRecord_ = do
    header_ <- newJavaHeader
    fingerControls <- newIORef False
    exactText <- newIORef False
    let this = GDConfig header_ fingerControls exactText
    jregisterLevel header_ this
    jregisterMethod header_ "getScale" (\() -> getScale_impl this)
    jregisterMethod header_ "getScale2" (\() -> getScale2_impl this)
    jregisterMethod header_ "getInverseScale" (\() -> getInverseScale_impl this)
    jregisterMethod header_ "getScaleHack" (\() -> getScaleHack_impl this)
    jregisterMethod header_ "getFontScale" (\() -> getFontScale_impl this)
    jregisterMethod header_ "getGameScale" (\() -> getGameScale_impl this)
    jregisterMethod header_ "setFingerControls" (\() -> setFingerControls_impl this)
    jregisterMethod header_ "isFingerControls" (\() -> isFingerControls_impl this)
    jregisterMethod header_ "setExactText" (\() -> setExactText_impl this)
    jregisterMethod header_ "getTextScale" (\() -> getTextScale_impl this)
    jregisterMethod header_ "getScaleThreed" (\() -> getScaleThreed_impl this)
    pure this

initFields_ :: GDConfig -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDConfig
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDConfig -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDConfig)
getInstance = do
        jpure (GDConfig.instance_)


getScale :: (JavaObjectClass this_) => this_ -> IO (Float)
getScale object_ = jmethod object_ "getScale" (\() -> (getScale_impl (javaCast object_ :: GDConfig))) ()

getScale_super :: (JavaObjectClass this_) => this_ -> IO (Float)
getScale_super object_ = (getScale_impl (javaCast object_ :: GDConfig))

getScale_impl :: GDConfig -> IO (Float)
getScale_impl this = do
    javaCatchReturn $ do
        (AndroidUtil.isAndroid) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            javaReturn (0.75 :: Float)
        else do
            javaReturn (1.0 :: Float)


getScale2 :: (JavaObjectClass this_) => this_ -> IO (Float)
getScale2 object_ = jmethod object_ "getScale2" (\() -> (getScale2_impl (javaCast object_ :: GDConfig))) ()

getScale2_super :: (JavaObjectClass this_) => this_ -> IO (Float)
getScale2_super object_ = (getScale2_impl (javaCast object_ :: GDConfig))

getScale2_impl :: GDConfig -> IO (Float)
getScale2_impl this = do
    javaCatchReturn $ do
        (AndroidUtil.isAndroid) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            javaReturn (0.75 :: Float)
        else do
            javaReturn (2.0 :: Float)


getInverseScale :: (JavaObjectClass this_) => this_ -> IO (Float)
getInverseScale object_ = jmethod object_ "getInverseScale" (\() -> (getInverseScale_impl (javaCast object_ :: GDConfig))) ()

getInverseScale_super :: (JavaObjectClass this_) => this_ -> IO (Float)
getInverseScale_super object_ = (getInverseScale_impl (javaCast object_ :: GDConfig))

getInverseScale_impl :: GDConfig -> IO (Float)
getInverseScale_impl this = do
    javaCatchReturn $ do
        (AndroidUtil.isAndroid) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            javaReturn (1.0 :: Float)
        else do
            javaReturn (0.75 :: Float)


getScaleHack :: (JavaObjectClass this_) => this_ -> IO (Int)
getScaleHack object_ = jmethod object_ "getScaleHack" (\() -> (getScaleHack_impl (javaCast object_ :: GDConfig))) ()

getScaleHack_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getScaleHack_super object_ = (getScaleHack_impl (javaCast object_ :: GDConfig))

getScaleHack_impl :: GDConfig -> IO (Int)
getScaleHack_impl this = do
    javaCatchReturn $ do
        readIORef SWTUtil.isSWT >>= \javaGuardValue_ -> if (javaGuardValue_ || (jio (AndroidUtil.isAndroid))) then do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (2) :: Int32) :: Int) :: Int)
        else do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (3) :: Int32) :: Int) :: Int)


getFontScale :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
getFontScale object_ a1 = jmethod object_ "getFontScale" (\() -> (getFontScale_impl (javaCast object_ :: GDConfig))) () a1

getFontScale_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
getFontScale_super object_ a1 = (getFontScale_impl (javaCast object_ :: GDConfig)) a1

getFontScale_impl :: GDConfig -> Float -> IO (Float)
getFontScale_impl this !fontSize = do
    javaCatchReturn $ do
        (AndroidUtil.isAndroid) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            javaReturn (fontSize :: Float)
        else do
            javaReturn ((fontSize / ((2 :: Float))) :: Float)


getGameScale :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (Float)
getGameScale object_ a1 a2 a3 = jmethod object_ "getGameScale" (\() -> (getGameScale_impl (javaCast object_ :: GDConfig))) () a1 a2 a3

getGameScale_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (Float)
getGameScale_super object_ a1 a2 a3 = (getGameScale_impl (javaCast object_ :: GDConfig)) a1 a2 a3

getGameScale_impl :: GDConfig -> Float -> Float -> Float -> IO (Float)
getGameScale_impl this !androidScale !htmlScale !j2seScale = do
    javaCatchReturn $ do
        (AndroidUtil.isAndroid) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            javaReturn (androidScale :: Float)
        else do
            (J2MEUtil.isHTML) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                javaReturn (htmlScale :: Float)
            else do
                javaReturn (j2seScale :: Float)


setFingerControls :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFingerControls object_ a1 = jmethod object_ "setFingerControls" (\() -> (setFingerControls_impl (javaCast object_ :: GDConfig))) () a1

setFingerControls_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setFingerControls_super object_ a1 = (setFingerControls_impl (javaCast object_ :: GDConfig)) a1

setFingerControls_impl :: GDConfig -> Bool -> IO (())
setFingerControls_impl this !fingerControls = do
        jset (this).fingerControls (fingerControls)
        pure ()


isFingerControls :: (JavaObjectClass this_) => this_ -> IO (Bool)
isFingerControls object_ = jmethod object_ "isFingerControls" (\() -> (isFingerControls_impl (javaCast object_ :: GDConfig))) ()

isFingerControls_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isFingerControls_super object_ = (isFingerControls_impl (javaCast object_ :: GDConfig))

isFingerControls_impl :: GDConfig -> IO (Bool)
isFingerControls_impl this = do
        jpure ((jget (this).fingerControls))


setExactText :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setExactText object_ a1 = jmethod object_ "setExactText" (\() -> (setExactText_impl (javaCast object_ :: GDConfig))) () a1

setExactText_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setExactText_super object_ a1 = (setExactText_impl (javaCast object_ :: GDConfig)) a1

setExactText_impl :: GDConfig -> Bool -> IO (())
setExactText_impl this !exactText = do
        jset (this).exactText (exactText)
        pure ()


getTextScale :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
getTextScale object_ a1 = jmethod object_ "getTextScale" (\() -> (getTextScale_impl (javaCast object_ :: GDConfig))) () a1

getTextScale_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
getTextScale_super object_ a1 = (getTextScale_impl (javaCast object_ :: GDConfig)) a1

getTextScale_impl :: GDConfig -> Float -> IO (Float)
getTextScale_impl this !layoutScale = do
        hoisted_N66758 <- jpure ((jget (this).exactText))
        jpure ((if hoisted_N66758 then 1.0 else (jio (GDConfig.getScaleThreed this (layoutScale)))))


getScaleThreed :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
getScaleThreed object_ a1 = jmethod object_ "getScaleThreed" (\() -> (getScaleThreed_impl (javaCast object_ :: GDConfig))) () a1

getScaleThreed_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Float)
getScaleThreed_super object_ a1 = (getScaleThreed_impl (javaCast object_ :: GDConfig)) a1

getScaleThreed_impl :: GDConfig -> Float -> IO (Float)
getScaleThreed_impl this !layoutScale = do
    javaCatchReturn $ do
        features <- (Features.getInstance)
        openGLFeatureFactory <- (OpenGLFeatureFactory.getInstance)
        isThreed <- newIORef =<< jpure (False :: Bool)
        (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_2D_AND_3D))) >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_3D))))) $ do
            jset isThreed (True)
        (AndroidUtil.isAndroid) >>= \javaGuardValue_ -> if (javaGuardValue_ && (jget isThreed)) then do
            javaReturn (layoutScale :: Float)
        else do
            javaReturn (1.0 :: Float)


