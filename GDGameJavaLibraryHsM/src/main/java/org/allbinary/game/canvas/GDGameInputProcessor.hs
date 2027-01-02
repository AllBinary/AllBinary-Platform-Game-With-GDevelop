{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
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
import qualified GDSceneGlobals -- same package or java.lang
import qualified PhysicalKey -- same package or java.lang
import qualified GDSpecialAnimation -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GameInputProcessor -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified ConcurrentLinkedQueue -- java.util.concurrent.ConcurrentLinkedQueue
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified Animation -- org.allbinary.animation.Animation
import qualified GDRGameInputProcessor -- org.allbinary.game.input.GDRGameInputProcessor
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
    , heldLetters :: IORef (JavaArray (Bool))
    , currentLetters :: IORef (ConcurrentLinkedQueue.ConcurrentLinkedQueue)
    , digitEvents :: IORef (JavaArray (GameKeyEvent.GameKeyEvent))
    , physicalSpace :: IORef (GameKeyEvent.GameKeyEvent)
    , physicalControl :: IORef (GameKeyEvent.GameKeyEvent)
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

instance (a ~ (JavaArray (Bool))) => JavaFieldOf.JFieldOf "heldLetters" GDGameInputProcessor a where
    jfieldOf object = object.heldLetters

instance (a ~ (ConcurrentLinkedQueue.ConcurrentLinkedQueue)) => JavaFieldOf.JFieldOf "currentLetters" GDGameInputProcessor a where
    jfieldOf object = object.currentLetters

instance (a ~ (JavaArray (GameKeyEvent.GameKeyEvent))) => JavaFieldOf.JFieldOf "digitEvents" GDGameInputProcessor a where
    jfieldOf object = object.digitEvents

instance (a ~ (GameKeyEvent.GameKeyEvent)) => JavaFieldOf.JFieldOf "physicalSpace" GDGameInputProcessor a where
    jfieldOf object = object.physicalSpace

instance (a ~ (GameKeyEvent.GameKeyEvent)) => JavaFieldOf.JFieldOf "physicalControl" GDGameInputProcessor a where
    jfieldOf object = object.physicalControl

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

lETTER_SCENES :: WeakHashMap.WeakHashMap
{-# NOINLINE lETTER_SCENES #-}
lETTER_SCENES = unsafePerformIO ((WeakHashMap.new_))

nO_LETTERS :: ConcurrentLinkedQueue.ConcurrentLinkedQueue
{-# NOINLINE nO_LETTERS #-}
nO_LETTERS = unsafePerformIO ((ConcurrentLinkedQueue.new_))

activeLetters :: IORef (ConcurrentLinkedQueue.ConcurrentLinkedQueue)
{-# NOINLINE activeLetters #-}
activeLetters = unsafePerformIO (newIORef (GDGameInputProcessor.nO_LETTERS))

boundLetters :: IORef (Int)
{-# NOINLINE boundLetters #-}
boundLetters = unsafePerformIO (newIORef (0))

sPACE :: PhysicalKey.PhysicalKey
{-# NOINLINE sPACE #-}
sPACE = unsafePerformIO ((PhysicalKey.new_1 32))

cONTROL :: PhysicalKey.PhysicalKey
{-# NOINLINE cONTROL #-}
cONTROL = unsafePerformIO ((PhysicalKey.new_1 17))

rETURN :: PhysicalKey.PhysicalKey
{-# NOINLINE rETURN #-}
rETURN = unsafePerformIO ((PhysicalKey.new_1 (Canvas.kEY_NUM0)))

dIGITS :: JavaArray (PhysicalKey.PhysicalKey)
{-# NOINLINE dIGITS #-}
dIGITS = unsafePerformIO ((GDGameInputProcessor.createDigitKeys))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGameInputProcessor
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    gameInputStrings <- newIORef javaNull
    heldLetters <- newIORef javaNull
    currentLetters <- newIORef javaNull
    digitEvents <- newIORef javaNull
    physicalSpace <- newIORef javaNull
    physicalControl <- newIORef javaNull
    gameKeyEventList <- newIORef javaNull
    removalGameKeyEventList <- newIORef javaNull
    keyEventList <- newIORef javaNull
    removalKeyEventList <- newIORef javaNull
    playerGameInput <- newIORef javaNull
    let this = GDGameInputProcessor header_ logUtil gameInputStrings heldLetters currentLetters digitEvents physicalSpace physicalControl gameKeyEventList removalGameKeyEventList keyEventList removalKeyEventList playerGameInput
    jregisterLevel header_ this
    jregisterMethod header_ "processLetters" (\() -> processLetters_impl this)
    jregisterMethod header_ "createDigitEvents" (\() -> createDigitEvents_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "processInput" (\() -> processInput_impl this)
    jregisterMethod header_ "getPlayerGameInput" (\() -> getPlayerGameInput_impl this)
    jregisterMethod header_ "getGameKeyEventList" (\() -> getGameKeyEventList_impl this)
    pure this

initFields_ :: GDGameInputProcessor -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.gameInputStrings =<< (GameInputStrings.getInstance)
    jset this.heldLetters ((jnewArray (26) False :: JavaArray (Bool)))
    jset this.currentLetters (GDGameInputProcessor.nO_LETTERS)
    jset this.digitEvents =<< (GDGameInputProcessor.createDigitEvents this)
    jset this.physicalSpace =<< (GameKeyEvent.createEvent this 0 (jget (GDGameInputProcessor.sPACE).code))
    jset this.physicalControl =<< (GameKeyEvent.createEvent this 0 (jget (GDGameInputProcessor.cONTROL).code))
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


enqueueBoundLetter :: Int -> Bool -> IO (Bool)
enqueueBoundLetter !letter !down = do
    javaCatchReturn $ do
        when (((letter < (Prelude.fromIntegral (Prelude.fromEnum ('A' :: Char)))) || (letter > (Prelude.fromIntegral (Prelude.fromEnum ('Z' :: Char))))) || ((((jget GDGameInputProcessor.boundLetters) Data.Bits..&. ((jishl 1 ((jint (letter - (Prelude.fromIntegral (Prelude.fromEnum ('A' :: Char)))))))))) == 0)) $ do
            javaReturn (False :: Bool)
        (GDGameInputProcessor.enqueueLetter letter down)


registerLetterInput :: GDSceneGlobals.GDSceneGlobals -> IO (())
registerLetterInput scene = do
        jsynchronized (GDGameInputProcessor.lETTER_SCENES) $ do -- synchronized
            (WeakHashMap.containsKey GDGameInputProcessor.lETTER_SCENES scene) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N66742 <- (ConcurrentLinkedQueue.new_)
                Control.Monad.void (WeakHashMap.put GDGameInputProcessor.lETTER_SCENES scene (hoisted_N66742))
        pure ()


enqueueLetter :: Int -> Bool -> IO (Bool)
enqueueLetter !letter !down = do
    javaCatchReturn $ do
        events <- jpure ((jget GDGameInputProcessor.activeLetters))
        when (((events == GDGameInputProcessor.nO_LETTERS) || (letter < (Prelude.fromIntegral (Prelude.fromEnum ('A' :: Char))))) || (letter > (Prelude.fromIntegral (Prelude.fromEnum ('Z' :: Char))))) $ do
            javaReturn (False :: Bool)
        Control.Monad.void (ConcurrentLinkedQueue.offer events ((if down then letter else (jint (Prelude.negate letter)))))
        jpure (True)


-- throws Exception
processLetters :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processLetters object_ a1 a2 = jmethod object_ "processLetters" (\() -> (processLetters_impl (javaCast object_ :: GDGameInputProcessor))) () a1 a2

processLetters_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processLetters_super object_ a1 a2 = (processLetters_impl (javaCast object_ :: GDGameInputProcessor)) a1 a2

processLetters_impl :: GDGameInputProcessor -> GDSceneGlobals.GDSceneGlobals -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processLetters_impl this globals manager = do
    javaCatchReturn $ do
        events <- newIORef =<< jpure (javaNull)
        polled <- (GDInstructionState.polledLetterMask ((jget (globals).instructions)))
        jsynchronized (GDGameInputProcessor.lETTER_SCENES) $ do -- synchronized
            when ((polled /= 0) && (Prelude.not (jio (WeakHashMap.containsKey GDGameInputProcessor.lETTER_SCENES globals)))) $ do
                Control.Monad.void (GDGameInputProcessor.registerLetterInput globals)
            (WeakHashMap.containsKey GDGameInputProcessor.lETTER_SCENES globals) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                key <- newIORef =<< jpure ((Prelude.fromIntegral (Prelude.fromEnum ('a' :: Char))) :: Int)
                Control.Exception.handle (\JavaBreak -> pure ()) $ fix $ \loop -> pure () >>= \() -> when (((jget key) <= (Prelude.fromIntegral (Prelude.fromEnum ('z' :: Char)))) && ((jget key) < (jlength (jget (globals).inputProcessorArray)))) $ javaIteration (do { jset key (jint ((jget key) + 1)); loop }) $ do
                    when (javaInstanceOf (jindex ((jget (globals).inputProcessorArray)) ((jget key))) "GDRGameInputProcessor") $ do
                        Control.Monad.void (GDGameInputProcessor.registerLetterInput globals)
                        throwIO JavaBreak
            hoisted_N67810 <- (WeakHashMap.getOrDefault GDGameInputProcessor.lETTER_SCENES globals (GDGameInputProcessor.nO_LETTERS))
            jset events ((javaCast hoisted_N67810 :: ConcurrentLinkedQueue.ConcurrentLinkedQueue))
        readIORef (this).currentLetters >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jget events)) $ do
            forM_ [0 .. (jlength (jget (this).heldLetters)) - 1] $ \i -> javaIteration (pure ()) $ do
                jsetIndex ((jget (this).heldLetters)) (i) (False)
            jset (this).currentLetters ((jget events))
        jset GDGameInputProcessor.activeLetters ((jget events))
        readIORef events >>= \javaGuardValue_ -> when (javaGuardValue_ == GDGameInputProcessor.nO_LETTERS) $ do
            jset GDGameInputProcessor.boundLetters (0)
            javaReturn (())
        hoisted_N68255 <- (ConcurrentLinkedQueue.poll ((jget events)))
        edge <- jpure ((javaCast hoisted_N68255 :: Int))
        when (edge /= javaNull) $ do
            letter <- jpure ((Prelude.abs (edge)))
            Control.Monad.void (GDInstructionState.key ((jget (globals).instructions)) letter ((edge) > 0))
            hoisted_N68501 <- jpure ((jget (this).heldLetters))
            jsetIndex hoisted_N68501 ((jint (letter - (Prelude.fromIntegral (Prelude.fromEnum ('A' :: Char)))))) (((edge) > 0))
        bindings <- newIORef =<< jpure (polled :: Int)
        forM_ [0 .. (jlength (jget (this).heldLetters)) - 1] $ \i -> javaIteration (pure ()) $ do
            code <- jpure ((jint ((Prelude.fromIntegral (Prelude.fromEnum ('a' :: Char))) + i)))
            when ((code >= (jlength (jget (globals).inputProcessorArray))) || (Prelude.not ((javaInstanceOf (jindex ((jget (globals).inputProcessorArray)) (code)) "GDRGameInputProcessor")))) $ do
                throwIO JavaContinue
            jset bindings (((jget bindings) Data.Bits..|. (jishl 1 i)))
            released <- jpure (((edge /= javaNull) && ((edge) == (jint (Prelude.negate ((jint ((Prelude.fromIntegral (Prelude.fromEnum ('A' :: Char))) + i))))))))
            when ((Prelude.not (jindex ((jget (this).heldLetters)) (i))) && (Prelude.not released)) $ do
                throwIO JavaContinue
            key <- newIORef =<< (GameKeyEvent.createEvent this 0 code)
            if released then do
                Control.Monad.void (GameInputProcessor.processReleasedEvent ((jindex ((jget (globals).inputProcessorArray)) (code))) manager (jget key))
            else do
                Control.Monad.void (GameInputProcessor.processEvent ((jindex ((jget (globals).inputProcessorArray)) (code))) manager (jget key))
        jset GDGameInputProcessor.boundLetters ((jget bindings))
    pure ()


createDigitKeys :: IO (JavaArray (PhysicalKey.PhysicalKey))
createDigitKeys = do
        keys <- jpure ((jnewArray (10) javaNull))
        jsetIndex keys (0) (GDGameInputProcessor.rETURN)
        forM_ [1 .. (jlength keys) - 1] $ \digit -> javaIteration (pure ()) $ do
            assignedValue <- (PhysicalKey.new_1 (jint (Canvas.kEY_NUM0 + digit)))
            jsetIndex keys (digit) (assignedValue)
        jpure (keys)


createDigitEvents :: (JavaObjectClass this_) => this_ -> IO (JavaArray (GameKeyEvent.GameKeyEvent))
createDigitEvents object_ = jmethod object_ "createDigitEvents" (\() -> (createDigitEvents_impl (javaCast object_ :: GDGameInputProcessor))) ()

createDigitEvents_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (GameKeyEvent.GameKeyEvent))
createDigitEvents_super object_ = (createDigitEvents_impl (javaCast object_ :: GDGameInputProcessor))

createDigitEvents_impl :: GDGameInputProcessor -> IO (JavaArray (GameKeyEvent.GameKeyEvent))
createDigitEvents_impl this = do
        events <- jpure ((jnewArray ((jlength GDGameInputProcessor.dIGITS)) javaNull))
        forM_ [0 .. (jlength events) - 1] $ \digit -> javaIteration (pure ()) $ do
            assignedValue <- (GameKeyEvent.createEvent this 0 (jget ((jindex GDGameInputProcessor.dIGITS (digit))).code))
            jsetIndex events (digit) (assignedValue)
        jpure (events)


enqueueDigit :: Int -> Bool -> IO (Bool)
enqueueDigit !digit !down = do
        (PhysicalKey.enqueue ((jindex GDGameInputProcessor.dIGITS (digit))) down)


enqueueControl :: Bool -> IO (Bool)
enqueueControl !down = do
        (PhysicalKey.enqueue GDGameInputProcessor.cONTROL down)


enqueueSpace :: Bool -> IO (Bool)
enqueueSpace !down = do
        (PhysicalKey.enqueue GDGameInputProcessor.sPACE down)


enqueueReturn :: Bool -> IO (Bool)
enqueueReturn !down = do
        (PhysicalKey.enqueue GDGameInputProcessor.rETURN down)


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
        Control.Monad.void (GDGameInputProcessor.processLetters this globals allbinaryLayerManager)
        Control.Monad.void (PhysicalKey.process GDGameInputProcessor.sPACE globals allbinaryLayerManager (jget (this).physicalSpace))
        Control.Monad.void (PhysicalKey.process GDGameInputProcessor.cONTROL globals allbinaryLayerManager (jget (this).physicalControl))
        forM_ [0 .. (jlength GDGameInputProcessor.dIGITS) - 1] $ \digit -> javaIteration (pure ()) $ do
            Control.Monad.void (PhysicalKey.process ((jindex GDGameInputProcessor.dIGITS (digit))) globals allbinaryLayerManager (jindex ((jget (this).digitEvents)) (digit)))
        gameKeyEvent <- newIORef =<< jpure (javaNull)
        size <- (BasicArrayList.size ((jget (this).gameKeyEventList)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N73245 <- (BasicArrayList.get ((jget (this).gameKeyEventList)) index)
            jset gameKeyEvent ((javaCast hoisted_N73245 :: GameKeyEvent.GameKeyEvent))
            hoisted_N73327 <- (GameKeyEvent.getKey ((jget gameKeyEvent)))
            Control.Monad.void (GDInstructionState.key ((jget (globals).instructions)) (hoisted_N73327) True)
            hoisted_N73392 <- jpure ((jget (globals).inputProcessorArray))
            hoisted_N73373 <- (GameKeyEvent.getKey ((jget gameKeyEvent)))
            Control.Monad.void (GameInputProcessor.processEvent ((jindex hoisted_N73392 (hoisted_N73373))) allbinaryLayerManager (jget gameKeyEvent))
        size2 <- (BasicArrayList.size ((jget (this).removalGameKeyEventList)))
        forM_ [0 .. size2 - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N73602 <- (BasicArrayList.get ((jget (this).removalGameKeyEventList)) index)
            jset gameKeyEvent ((javaCast hoisted_N73602 :: GameKeyEvent.GameKeyEvent))
            hoisted_N73684 <- (GameKeyEvent.getKey ((jget gameKeyEvent)))
            Control.Monad.void (GDInstructionState.key ((jget (globals).instructions)) (hoisted_N73684) False)
            hoisted_N73749 <- jpure ((jget (globals).inputProcessorArray))
            hoisted_N73730 <- (GameKeyEvent.getKey ((jget gameKeyEvent)))
            Control.Monad.void (GameInputProcessor.processReleasedEvent ((jindex hoisted_N73749 (hoisted_N73730))) allbinaryLayerManager (jget gameKeyEvent))
        keyAsInteger <- newIORef =<< jpure (javaNull)
        size3 <- (BasicArrayList.size ((jget (this).keyEventList)))
        when (size3 > 0) $ do
            hoisted_N74006 <- (BasicArrayList.get ((jget (this).keyEventList)) 0)
            jset keyAsInteger ((javaCast hoisted_N74006 :: Int))
            Control.Monad.void (GameInputProcessor.process ((jindex ((jget (globals).anyKeyProcessorArray)) (0))) allbinaryLayerManager (jget keyAsInteger))
        forM_ [0 .. size3 - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N74153 <- (BasicArrayList.get ((jget (this).keyEventList)) index)
            jset keyAsInteger ((javaCast hoisted_N74153 :: Int))
            hoisted_N74236 <- jpure ((jget (globals).unmappedInputProcessorArray))
            Control.Monad.void (GameInputProcessor.process ((jindex hoisted_N74236 ((jget keyAsInteger)))) allbinaryLayerManager (jget keyAsInteger))
        size4 <- (BasicArrayList.size ((jget (this).removalKeyEventList)))
        forM_ [0 .. size4 - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N74450 <- (BasicArrayList.get ((jget (this).removalKeyEventList)) index)
            jset keyAsInteger ((javaCast hoisted_N74450 :: Int))
            hoisted_N74533 <- jpure ((jget (globals).unmappedInputProcessorArray))
            Control.Monad.void (GameInputProcessor.processReleased ((jindex hoisted_N74533 ((jget keyAsInteger)))) allbinaryLayerManager (jget keyAsInteger))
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

-- Java nested class PhysicalKey: move it to its own module PhysicalKey

