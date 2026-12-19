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
-- package org.allbinary.game.canvas
module GDGameInputProcessor where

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
import qualified GDSpecialAnimation -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GameInputProcessor -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified Animation -- org.allbinary.animation.Animation
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameInputStrings -- org.allbinary.game.input.GameInputStrings
import qualified PlayerGameInput -- org.allbinary.game.input.PlayerGameInput
import qualified PlayerInput -- org.allbinary.game.input.PlayerInput
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data GDGameInputProcessor = GDGameInputProcessor
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , gameInputStrings :: IORef (GameInputStrings.GameInputStrings)
    , gameKeyEventList :: IORef (BasicArrayList.BasicArrayList)
    , removalGameKeyEventList :: IORef (BasicArrayList.BasicArrayList)
    , keyEventList :: IORef (BasicArrayList.BasicArrayList)
    , removalKeyEventList :: IORef (BasicArrayList.BasicArrayList)
    , playerGameInput :: IORef (PlayerGameInput.PlayerGameInput)
    }

instance JavaNull GDGameInputProcessor where
    javaNull = javaNullRecord "GDGameInputProcessor"

instance JavaEquals GDGameInputProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameInputProcessor where
    (==) = jrecordEquals

instance JavaObjectClass GDGameInputProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGameInputProcessor"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDGameInputProcessor a where
    jfieldOf object = object.logUtil

instance (a ~ (GameInputStrings.GameInputStrings)) => JavaFieldOf.JFieldOf "gameInputStrings" GDGameInputProcessor a where
    jfieldOf object = object.gameInputStrings

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "gameKeyEventList" GDGameInputProcessor a where
    jfieldOf object = object.gameKeyEventList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "removalGameKeyEventList" GDGameInputProcessor a where
    jfieldOf object = object.removalGameKeyEventList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "keyEventList" GDGameInputProcessor a where
    jfieldOf object = object.keyEventList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "removalKeyEventList" GDGameInputProcessor a where
    jfieldOf object = object.removalKeyEventList

instance (a ~ (PlayerGameInput.PlayerGameInput)) => JavaFieldOf.JFieldOf "playerGameInput" GDGameInputProcessor a where
    jfieldOf object = object.playerGameInput

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGameInputProcessor
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    gameInputStrings <- newIORef javaNull
    gameKeyEventList <- newIORef javaNull
    removalGameKeyEventList <- newIORef javaNull
    keyEventList <- newIORef javaNull
    removalKeyEventList <- newIORef javaNull
    playerGameInput <- newIORef javaNull
    let this = GDGameInputProcessor header_ logUtil gameInputStrings gameKeyEventList removalGameKeyEventList keyEventList removalKeyEventList playerGameInput
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "processInput" (\() -> processInput_impl this)
    jregisterMethod header_ "getPlayerGameInput" (\() -> getPlayerGameInput_impl this)
    jregisterMethod header_ "getGameKeyEventList" (\() -> getGameKeyEventList_impl this)
    pure this

initFields_ :: GDGameInputProcessor -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.gameInputStrings =<< (GameInputStrings.getInstance)
    jset this.gameKeyEventList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.removalGameKeyEventList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.keyEventList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.removalKeyEventList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.playerGameInput =<< (fmap (\value_ -> javaCast value_ :: PlayerGameInput.PlayerGameInput) (PlayerInput.new_5 (jget (this).keyEventList) (jget (this).removalKeyEventList) (jget (this).gameKeyEventList) (jget (this).removalGameKeyEventList) 0))
    pure ()

new_ :: IO GDGameInputProcessor
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameInputProcessor -> IO ()
init_ this = do
    initFields_ this


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> Animation.Animation -> IO (())
process object_ a1 a2 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: GDGameInputProcessor))) () a1 a2

process_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> Animation.Animation -> IO (())
process_super object_ a1 a2 = (process_impl (javaCast object_ :: GDGameInputProcessor)) a1 a2

process_impl :: GDGameInputProcessor -> AllBinaryLayerManager.AllBinaryLayerManager -> Animation.Animation -> IO (())
process_impl this allbinaryLayerManager specialAnimation = do
    javaCatchReturn $ do
        when ((jtoObject specialAnimation) == (jtoObject (jio (SpecialAnimation.getInstance)))) $ do
            javaReturn (())
        globals <- (GDSpecialAnimation.getGlobals (((javaCast specialAnimation :: GDSpecialAnimation.GDSpecialAnimation))))
        gameKeyEvent <- newIORef =<< jpure (javaNull)
        size <- (BasicArrayList.size ((jget (this).gameKeyEventList)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset gameKeyEvent ((javaCast (jio (BasicArrayList.get ((jget (this).gameKeyEventList)) index)) :: GameKeyEvent.GameKeyEvent))
            Control.Monad.void (GameInputProcessor.processEvent ((jindex ((jget (globals).inputProcessorArray)) ((jio (GameKeyEvent.getKey ((jget gameKeyEvent))))))) allbinaryLayerManager (jget gameKeyEvent))
        size2 <- (BasicArrayList.size ((jget (this).removalGameKeyEventList)))
        forM_ [0 .. size2 - 1] $ \index -> javaIteration (pure ()) $ do
            jset gameKeyEvent ((javaCast (jio (BasicArrayList.get ((jget (this).removalGameKeyEventList)) index)) :: GameKeyEvent.GameKeyEvent))
            Control.Monad.void (GameInputProcessor.processReleasedEvent ((jindex ((jget (globals).inputProcessorArray)) ((jio (GameKeyEvent.getKey ((jget gameKeyEvent))))))) allbinaryLayerManager (jget gameKeyEvent))
        keyAsInteger <- newIORef =<< jpure (javaNull)
        size3 <- (BasicArrayList.size ((jget (this).keyEventList)))
        when (size3 > 0) $ do
            jset keyAsInteger ((javaCast (jio (BasicArrayList.get ((jget (this).keyEventList)) 0)) :: Int))
            Control.Monad.void (GameInputProcessor.process ((jindex ((jget (globals).anyKeyProcessorArray)) (0))) allbinaryLayerManager (jget keyAsInteger))
        forM_ [0 .. size3 - 1] $ \index -> javaIteration (pure ()) $ do
            jset keyAsInteger ((javaCast (jio (BasicArrayList.get ((jget (this).keyEventList)) index)) :: Int))
            Control.Monad.void (GameInputProcessor.process ((jindex ((jget (globals).unmappedInputProcessorArray)) ((jget keyAsInteger)))) allbinaryLayerManager (jget keyAsInteger))
        size4 <- (BasicArrayList.size ((jget (this).removalKeyEventList)))
        forM_ [0 .. size4 - 1] $ \index -> javaIteration (pure ()) $ do
            jset keyAsInteger ((javaCast (jio (BasicArrayList.get ((jget (this).removalKeyEventList)) index)) :: Int))
            Control.Monad.void (GameInputProcessor.processReleased ((jindex ((jget (globals).unmappedInputProcessorArray)) ((jget keyAsInteger)))) allbinaryLayerManager (jget keyAsInteger))
        Control.Monad.void (GDGameInputProcessor.processInput this allbinaryLayerManager)
    pure ()


-- throws Exception
processInput :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processInput object_ a1 = jmethod object_ "processInput" (\() -> (processInput_impl (javaCast object_ :: GDGameInputProcessor))) () a1

processInput_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processInput_super object_ a1 = (processInput_impl (javaCast object_ :: GDGameInputProcessor)) a1

processInput_impl :: GDGameInputProcessor -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processInput_impl this allbinaryLayerManager = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget ((jget (this).gameInputStrings)).pROCESS_INPUT))
            ) $ do
            Control.Monad.void (PlayerGameInput.update ((jget (this).playerGameInput)))
        pure ()


getPlayerGameInput :: (JavaObjectClass this_) => this_ -> IO (PlayerGameInput.PlayerGameInput)
getPlayerGameInput object_ = jmethod object_ "getPlayerGameInput" (\() -> (getPlayerGameInput_impl (javaCast object_ :: GDGameInputProcessor))) ()

getPlayerGameInput_super :: (JavaObjectClass this_) => this_ -> IO (PlayerGameInput.PlayerGameInput)
getPlayerGameInput_super object_ = (getPlayerGameInput_impl (javaCast object_ :: GDGameInputProcessor))

getPlayerGameInput_impl :: GDGameInputProcessor -> IO (PlayerGameInput.PlayerGameInput)
getPlayerGameInput_impl this = do
        jpure ((jget (this).playerGameInput))


getGameKeyEventList :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getGameKeyEventList object_ = jmethod object_ "getGameKeyEventList" (\() -> (getGameKeyEventList_impl (javaCast object_ :: GDGameInputProcessor))) ()

getGameKeyEventList_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getGameKeyEventList_super object_ = (getGameKeyEventList_impl (javaCast object_ :: GDGameInputProcessor))

getGameKeyEventList_impl :: GDGameInputProcessor -> IO (BasicArrayList.BasicArrayList)
getGameKeyEventList_impl this = do
        jpure ((jget (this).gameKeyEventList))


