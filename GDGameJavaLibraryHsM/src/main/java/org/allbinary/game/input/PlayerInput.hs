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
-- package org.allbinary.game.input
module PlayerInput (module PlayerInput, module PlayerGameInput) where

import PlayerGameInput hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, onDownKey, onDownKey_super, onDownKey_impl, onUpKeyEvent, onUpKeyEvent_super, onUpKeyEvent_impl, addKey, addKey_super, addKey_impl, addKeyForRemoval, addKeyForRemoval_super, addKeyForRemoval_impl, isKeyForRemoval, isKeyForRemoval_super, isKeyForRemoval_impl, clear, clear_super, clear_impl, removeNonAIInputGameKeyEvents, removeNonAIInputGameKeyEvents_super, removeNonAIInputGameKeyEvents_impl, update, update_super, update_impl, keyEventList, removalKeyEventList)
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
import qualified CommonStrings -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified DownKeyEventListenerInterface -- org.allbinary.game.input.event.DownKeyEventListenerInterface
import qualified UpKeyEventListenerInterface -- org.allbinary.game.input.event.UpKeyEventListenerInterface
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified PlayerGameInput

default (Int, Int64, Double)

-- implements DownKeyEventListenerInterface
-- implements UpKeyEventListenerInterface
data PlayerInput = PlayerInput
    { header_ :: JavaHeader
    , base :: PlayerGameInput.PlayerGameInput
    , keyEventList :: IORef (BasicArrayList.BasicArrayList)
    , removalKeyEventList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull PlayerInput where
    javaNull = javaNullRecord "PlayerInput"

instance JavaEquals PlayerInput where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PlayerInput where
    (==) = jrecordEquals

instance JavaObjectClass PlayerInput where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.PlayerInput"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (PlayerGameInput.PlayerGameInput) a => JavaFieldOf.JFieldOf n PlayerInput a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "keyEventList" PlayerInput a where
    jfieldOf object = object.keyEventList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "removalKeyEventList" PlayerInput a where
    jfieldOf object = object.removalKeyEventList

newRecord_ :: IO PlayerInput
newRecord_ = do
    base <- PlayerGameInput.newRecord_
    let header_ = base.header_
    keyEventList <- newIORef javaNull
    removalKeyEventList <- newIORef javaNull
    let this = PlayerInput header_ base keyEventList removalKeyEventList
    jregisterLevel header_ this
    DownKeyEventListenerInterface.registerInterface_ header_
    UpKeyEventListenerInterface.registerInterface_ header_
    jregisterMethod header_ "onDownKey" (\() -> onDownKey_impl this)
    jregisterMethod header_ "onUpKeyEvent" (\() -> onUpKeyEvent_impl this)
    jregisterMethod header_ "addKey" (\() -> addKey_impl this)
    jregisterMethod header_ "addKeyForRemoval" (\() -> addKeyForRemoval_impl this)
    jregisterMethod header_ "isKeyForRemoval" (\() -> isKeyForRemoval_impl this)
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    jregisterMethod header_ "removeNonAIInputGameKeyEvents" (\() -> removeNonAIInputGameKeyEvents_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: PlayerInput -> IO ()
initFields_ this = do
    pure ()

new_5 :: BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> Int -> IO PlayerInput
new_5 keyEventList removalKeyEventList gameKeyEventList removalGameKeyEventList playerInputId = do
    this <- newRecord_
    init_5 this keyEventList removalKeyEventList gameKeyEventList removalGameKeyEventList playerInputId
    pure this

init_5 :: PlayerInput -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> Int -> IO ()
init_5 this keyEventList removalKeyEventList gameKeyEventList removalGameKeyEventList playerInputId = do
        PlayerGameInput.init_3 this.base (gameKeyEventList) (removalGameKeyEventList) (playerInputId)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).keyEventList (keyEventList)
        jset (this).removalKeyEventList (removalKeyEventList)
        pure ()


onDownKey :: (JavaObjectClass this_) => this_ -> Int -> IO (())
onDownKey object_ a1 = jmethod object_ "onDownKey" (\() -> (onDownKey_impl (javaCast object_ :: PlayerInput))) () a1

onDownKey_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
onDownKey_super object_ a1 = (onDownKey_impl (javaCast object_ :: PlayerInput)) a1

onDownKey_impl :: PlayerInput -> Int -> IO (())
onDownKey_impl this keyInteger = do
        if (keyInteger > 0) then do
            Control.Monad.void (PlayerInput.addKey this keyInteger)
        else do
            pure ()
        pure ()


onUpKeyEvent :: (JavaObjectClass this_) => this_ -> Int -> IO (())
onUpKeyEvent object_ a1 = jmethod object_ "onUpKeyEvent" (\() -> (onUpKeyEvent_impl (javaCast object_ :: PlayerInput))) () a1

onUpKeyEvent_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
onUpKeyEvent_super object_ a1 = (onUpKeyEvent_impl (javaCast object_ :: PlayerInput)) a1

onUpKeyEvent_impl :: PlayerInput -> Int -> IO (())
onUpKeyEvent_impl this keyInteger = do
        if (keyInteger > 0) then do
            Control.Monad.void (PlayerInput.addKeyForRemoval this keyInteger)
        else do
            pure ()
        pure ()


addKey :: (JavaObjectClass this_) => this_ -> Int -> IO (())
addKey object_ a1 = jmethod object_ "addKey" (\() -> (addKey_impl (javaCast object_ :: PlayerInput))) () a1

addKey_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
addKey_super object_ a1 = (addKey_impl (javaCast object_ :: PlayerInput)) a1

addKey_impl :: PlayerInput -> Int -> IO (())
addKey_impl this keyInteger = do
    javaCatchReturn $ do
        readIORef (JavaFieldOf.jfieldOf @"isRemoveDuplicateKeyPresses" (this)) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (BasicArrayList.contains ((jget (this).keyEventList)) keyInteger))) $ do
            javaReturn (())
        if (keyInteger /= javaNull) then do
            Control.Monad.void (BasicArrayList.add ((jget (this).keyEventList)) keyInteger)
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Danger Passed Null KeyEvent" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).aDD))
    pure ()


addKeyForRemoval :: (JavaObjectClass this_) => this_ -> Int -> IO (())
addKeyForRemoval object_ a1 = jmethod object_ "addKeyForRemoval" (\() -> (addKeyForRemoval_impl (javaCast object_ :: PlayerInput))) () a1

addKeyForRemoval_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
addKeyForRemoval_super object_ a1 = (addKeyForRemoval_impl (javaCast object_ :: PlayerInput)) a1

addKeyForRemoval_impl :: PlayerInput -> Int -> IO (())
addKeyForRemoval_impl this keyInteger = do
        Control.Monad.void (BasicArrayList.add ((jget (this).removalKeyEventList)) keyInteger)
        pure ()


isKeyForRemoval :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
isKeyForRemoval object_ a1 = jmethod object_ "isKeyForRemoval" (\() -> (isKeyForRemoval_impl (javaCast object_ :: PlayerInput))) () a1

isKeyForRemoval_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
isKeyForRemoval_super object_ a1 = (isKeyForRemoval_impl (javaCast object_ :: PlayerInput)) a1

isKeyForRemoval_impl :: PlayerInput -> Int -> IO (Bool)
isKeyForRemoval_impl this keyInteger = do
        (BasicArrayList.contains ((jget (this).removalKeyEventList)) keyInteger)


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: PlayerInput))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: PlayerInput))

clear_impl :: PlayerInput -> IO (())
clear_impl this = do
        Control.Monad.void (PlayerGameInput.clear_super this.base)
        Control.Monad.void (BasicArrayList.clear ((jget (this).keyEventList)))
        pure ()


removeNonAIInputGameKeyEvents :: (JavaObjectClass this_) => this_ -> IO (())
removeNonAIInputGameKeyEvents object_ = jmethod object_ "removeNonAIInputGameKeyEvents" (\() -> (removeNonAIInputGameKeyEvents_impl (javaCast object_ :: PlayerInput))) ()

removeNonAIInputGameKeyEvents_super :: (JavaObjectClass this_) => this_ -> IO (())
removeNonAIInputGameKeyEvents_super object_ = (removeNonAIInputGameKeyEvents_impl (javaCast object_ :: PlayerInput))

removeNonAIInputGameKeyEvents_impl :: PlayerInput -> IO (())
removeNonAIInputGameKeyEvents_impl this = do
        Control.Monad.void (PlayerGameInput.removeNonAIInputGameKeyEvents_super this.base)
        list <- jpure ((jget (this).keyEventList))
        index <- newIORef =<< (BasicArrayList.size list)
        fix $ \loop -> pure () >>= \() -> when ((jpreIncrement index (Prelude.subtract 1)) >= 0) $ javaIteration (do { loop }) $ do
            Control.Monad.void (BasicArrayList.removeAt list (jget index))
        pure ()


update :: (JavaObjectClass this_) => this_ -> IO (())
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: PlayerInput))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (())
update_super object_ = (update_impl (javaCast object_ :: PlayerInput))

update_impl :: PlayerInput -> IO (())
update_impl this = do
        Control.Monad.void (PlayerGameInput.update_super this.base)
        removeList <- jpure ((jget (this).removalKeyEventList))
        list <- jpure ((jget (this).keyEventList))
        size <- (BasicArrayList.size removeList)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            anyType <- jpure ((jindex ((jget (removeList).objectArray)) (index)))
            index2 <- newIORef =<< (BasicArrayList.size list)
            fix $ \loop -> pure () >>= \() -> when ((jpreIncrement index2 (Prelude.subtract 1)) >= 0) $ javaIteration (do { loop }) $ do
                when ((jindex ((jget (list).objectArray)) ((jget index2))) == anyType) $ do
                    Control.Monad.void (BasicArrayList.removeAt list (jget index2))
        Control.Monad.void (BasicArrayList.clear removeList)
        pure ()


