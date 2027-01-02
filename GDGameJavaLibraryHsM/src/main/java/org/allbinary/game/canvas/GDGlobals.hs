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
module GDGlobals where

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
import qualified Any -- same package or java.lang
import qualified Channel -- same package or java.lang
import qualified GDExtensionSound -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified Class -- same package or java.lang
import qualified Field -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified HashSet -- java.util.HashSet
import qualified Control -- javax.microedition.media.Control
import qualified RateControl -- javax.microedition.media.control.RateControl
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified Player -- javax.microedition.media.Player
import qualified CompositeSound -- org.allbinary.media.audio.CompositeSound
import qualified NoPlayer -- org.allbinary.media.audio.NoPlayer
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified PlayerComposite -- org.allbinary.media.audio.PlayerComposite
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil

default (Int, Int64, Double)

data GDGlobals = GDGlobals
    { header_ :: JavaHeader
    , extensionNodes :: IORef (HashMap.HashMap)
    , implicitStructureStrings :: IORef (HashMap.HashMap)
    , selectedLeaderboardIndex :: IORef (Int)
    , highScoresTitle :: IORef (String)
    , highScoresNameArray :: IORef (JavaArray (String))
    , highScoresLongArray :: IORef (JavaArray (Int64))
    , masterVolumeField :: IORef (Double)
    , listenerX :: IORef (Double)
    , listenerY :: IORef (Double)
    , listenerZ :: IORef (Double)
    , pendingSoundPositions :: IORef (HashMap.HashMap)
    , songShare :: IORef (Int)
    , soundShare :: IORef (Int)
    , songVolumes :: IORef (HashMap.HashMap)
    , soundChannels :: IORef (HashMap.HashMap)
    , musicChannels :: IORef (HashMap.HashMap)
    , loadedSounds :: IORef (HashSet.HashSet)
    , extensionSounds :: IORef (HashMap.HashMap)
    , extraChannels :: IORef (HashMap.HashMap)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , groupFactory :: IORef (GroupFactory.GroupFactory)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    }

instance JavaNull GDGlobals where
    javaNull = javaNullRecord "GDGlobals"

instance JavaEquals GDGlobals where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGlobals where
    (==) = jrecordEquals

instance JavaObjectClass GDGlobals where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGlobals"

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "extensionNodes" GDGlobals a where
    jfieldOf object = object.extensionNodes

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "implicitStructureStrings" GDGlobals a where
    jfieldOf object = object.implicitStructureStrings

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "selectedLeaderboardIndex" GDGlobals a where
    jfieldOf object = object.selectedLeaderboardIndex

instance (a ~ (String)) => JavaFieldOf.JFieldOf "highScoresTitle" GDGlobals a where
    jfieldOf object = object.highScoresTitle

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "highScoresNameArray" GDGlobals a where
    jfieldOf object = object.highScoresNameArray

instance (a ~ (JavaArray (Int64))) => JavaFieldOf.JFieldOf "highScoresLongArray" GDGlobals a where
    jfieldOf object = object.highScoresLongArray

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "masterVolumeField" GDGlobals a where
    jfieldOf object = object.masterVolumeField

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "listenerX" GDGlobals a where
    jfieldOf object = object.listenerX

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "listenerY" GDGlobals a where
    jfieldOf object = object.listenerY

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "listenerZ" GDGlobals a where
    jfieldOf object = object.listenerZ

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "pendingSoundPositions" GDGlobals a where
    jfieldOf object = object.pendingSoundPositions

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "songShare" GDGlobals a where
    jfieldOf object = object.songShare

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "soundShare" GDGlobals a where
    jfieldOf object = object.soundShare

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "songVolumes" GDGlobals a where
    jfieldOf object = object.songVolumes

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "soundChannels" GDGlobals a where
    jfieldOf object = object.soundChannels

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "musicChannels" GDGlobals a where
    jfieldOf object = object.musicChannels

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "loadedSounds" GDGlobals a where
    jfieldOf object = object.loadedSounds

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "extensionSounds" GDGlobals a where
    jfieldOf object = object.extensionSounds

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "extraChannels" GDGlobals a where
    jfieldOf object = object.extraChannels

instance (a ~ (NullUtil.NullUtil)) => JavaFieldOf.JFieldOf "nullUtil" GDGlobals a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) => JavaFieldOf.JFieldOf "arrayUtil" GDGlobals a where
    jfieldOf object = object.arrayUtil

instance (a ~ (GroupFactory.GroupFactory)) => JavaFieldOf.JFieldOf "groupFactory" GDGlobals a where
    jfieldOf object = object.groupFactory

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" GDGlobals a where
    jfieldOf object = object.commonStrings

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGlobals
newRecord_ = do
    header_ <- newJavaHeader
    extensionNodes <- newIORef javaNull
    implicitStructureStrings <- newIORef javaNull
    selectedLeaderboardIndex <- newIORef 0
    highScoresTitle <- newIORef ""
    highScoresNameArray <- newIORef javaNull
    highScoresLongArray <- newIORef javaNull
    masterVolumeField <- newIORef 0.0
    listenerX <- newIORef 0.0
    listenerY <- newIORef 0.0
    listenerZ <- newIORef 0.0
    pendingSoundPositions <- newIORef javaNull
    songShare <- newIORef 0
    soundShare <- newIORef 0
    songVolumes <- newIORef javaNull
    soundChannels <- newIORef javaNull
    musicChannels <- newIORef javaNull
    loadedSounds <- newIORef javaNull
    extensionSounds <- newIORef javaNull
    extraChannels <- newIORef javaNull
    nullUtil <- newIORef javaNull
    arrayUtil <- newIORef javaNull
    groupFactory <- newIORef javaNull
    commonStrings <- newIORef javaNull
    let this = GDGlobals header_ extensionNodes implicitStructureStrings selectedLeaderboardIndex highScoresTitle highScoresNameArray highScoresLongArray masterVolumeField listenerX listenerY listenerZ pendingSoundPositions songShare soundShare songVolumes soundChannels musicChannels loadedSounds extensionSounds extraChannels nullUtil arrayUtil groupFactory commonStrings
    jregisterLevel header_ this
    jregisterMethod header_ "registerExtensionNode" (\() -> registerExtensionNode_impl this)
    jregisterMethod header_ "extensionNode" (\() -> extensionNode_impl this)
    jregisterMethod header_ "positionSound" (\() -> positionSound_impl this)
    jregisterMethod header_ "moveListener" (\() -> moveListener_impl this)
    jregisterMethod header_ "masterVolume" (\() -> masterVolume_impl this)
    jregisterMethod header_ "setPlaybackVolume" (\() -> setPlaybackVolume_impl this)
    jregisterMethod header_ "setSongVolume" (\() -> setSongVolume_impl this)
    jregisterMethod header_ "songLevel" (\() -> songLevel_impl this)
    jregisterMethod header_ "setVolumeShares" (\() -> setVolumeShares_impl this)
    jregisterMethod header_ "setMasterVolume" (\() -> setMasterVolume_impl this)
    jregisterMethod header_ "playExtensionSound" (\() -> playExtensionSound_j1_impl this)
    jregisterMethod header_ "playExtensionSound_2" (\() -> playExtensionSound_j2_impl this)
    jregisterMethod header_ "prepareAudio" (\() -> prepareAudio_impl this)
    jregisterMethod header_ "includeLoadedAudio" (\() -> includeLoadedAudio_impl this)
    jregisterMethod header_ "unloadAllAudio" (\() -> unloadAllAudio_impl this)
    jregisterMethod header_ "unloadAudio" (\() -> unloadAudio_impl this)
    jregisterMethod header_ "musicPaused" (\() -> musicPaused_impl this)
    jregisterMethod header_ "musicPlaying" (\() -> musicPlaying_impl this)
    jregisterMethod header_ "soundPaused" (\() -> soundPaused_impl this)
    jregisterMethod header_ "soundStopped" (\() -> soundStopped_impl this)
    jregisterMethod header_ "channelIndex" (\() -> channelIndex_impl this)
    jregisterMethod header_ "channelList" (\() -> channelList_impl this)
    jregisterMethod header_ "stopSoundChannel" (\() -> stopSoundChannel_impl this)
    jregisterMethod header_ "stopMusicChannel" (\() -> stopMusicChannel_impl this)
    jregisterMethod header_ "trackSound" (\() -> trackSound_impl this)
    jregisterMethod header_ "trackMusic" (\() -> trackMusic_impl this)
    pure this

initFields_ :: GDGlobals -> IO ()
initFields_ this = do
    jset this.extensionNodes =<< (HashMap.new_)
    jset this.implicitStructureStrings =<< (HashMap.new_)
    jset this.highScoresTitle ("")
    jset this.highScoresNameArray ((jnewArray (0) javaNull))
    jset this.highScoresLongArray ((jnewArray (0) 0 :: JavaArray (Int64)))
    jset this.masterVolumeField ((100 :: Double))
    jset this.pendingSoundPositions =<< (HashMap.new_)
    jset this.songShare (100)
    jset this.soundShare (100)
    jset this.songVolumes =<< (HashMap.new_)
    jset this.soundChannels =<< (HashMap.new_)
    jset this.musicChannels =<< (HashMap.new_)
    jset this.loadedSounds =<< (HashSet.new_)
    jset this.extensionSounds =<< (HashMap.new_)
    jset this.extraChannels =<< (HashMap.new_)
    jset this.nullUtil =<< (NullUtil.getInstance)
    jset this.arrayUtil =<< (ArrayUtil.getInstance)
    jset this.groupFactory =<< (GroupFactory.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_ :: IO GDGlobals
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGlobals -> IO ()
init_ this = do
    initFields_ this


registerExtensionNode :: (JavaObjectClass this_) => this_ -> String -> GDNode.GDNode -> IO (())
registerExtensionNode object_ a1 a2 = jmethod object_ "registerExtensionNode" (\() -> (registerExtensionNode_impl (javaCast object_ :: GDGlobals))) () a1 a2

registerExtensionNode_super :: (JavaObjectClass this_) => this_ -> String -> GDNode.GDNode -> IO (())
registerExtensionNode_super object_ a1 a2 = (registerExtensionNode_impl (javaCast object_ :: GDGlobals)) a1 a2

registerExtensionNode_impl :: GDGlobals -> String -> GDNode.GDNode -> IO (())
registerExtensionNode_impl this !name node = do
        when (node /= javaNull) $ do
            Control.Monad.void (HashMap.put ((jget (this).extensionNodes)) name node)
        pure ()


-- throws Exception
extensionNode :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> String -> o2 -> IO (GDNode.GDNode)
extensionNode object_ a1 a2 = jmethod object_ "extensionNode" (\() -> (extensionNode_impl (javaCast object_ :: GDGlobals))) () a1 (jtoObject a2)

extensionNode_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> String -> o2 -> IO (GDNode.GDNode)
extensionNode_super object_ a1 a2 = (extensionNode_impl (javaCast object_ :: GDGlobals)) a1 (jtoObject a2)

extensionNode_impl :: GDGlobals -> String -> JavaObject -> IO (GDNode.GDNode)
extensionNode_impl this !name registryObject_ = do
    let registry = jtoObject registryObject_
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).extensionNodes)) name) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N66318 <- (HashMap.get ((jget (this).extensionNodes)) name)
            javaReturn ((javaCast hoisted_N66318 :: GDNode.GDNode))
        hoisted_N66374 <- (Field.get ((jio (Class.getField ((jio (jobjectGetClass registry))) name))) registry)
        jpure ((javaCast hoisted_N66374 :: GDNode.GDNode))


positionSound :: (JavaObjectClass this_) => this_ -> Int -> Double -> Double -> Double -> IO (())
positionSound object_ a1 a2 a3 a4 = jmethod object_ "positionSound" (\() -> (positionSound_impl (javaCast object_ :: GDGlobals))) () a1 a2 a3 a4

positionSound_super :: (JavaObjectClass this_) => this_ -> Int -> Double -> Double -> Double -> IO (())
positionSound_super object_ a1 a2 a3 a4 = (positionSound_impl (javaCast object_ :: GDGlobals)) a1 a2 a3 a4

positionSound_impl :: GDGlobals -> Int -> Double -> Double -> Double -> IO (())
positionSound_impl this !index !x !y !z = do
    javaCatchReturn $ do
        hoisted_N68504 <- (HashMap.get ((jget (this).soundChannels)) (index))
        sound <- jpure ((javaCast hoisted_N68504 :: Channel.Channel))
        when (sound == javaNull) $ do
            Control.Monad.void (HashMap.put ((jget (this).pendingSoundPositions)) (index) (jarrayFromList [x, y, z] :: JavaArray Double))
            javaReturn (())
        jset (sound).spatial (True)
        jset (sound).x (x)
        jset (sound).y (y)
        jset (sound).z (z)
        Control.Monad.void (Channel.setVolume sound (jget (sound).volume))
    pure ()


moveListener :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (())
moveListener object_ a1 a2 a3 = jmethod object_ "moveListener" (\() -> (moveListener_impl (javaCast object_ :: GDGlobals))) () a1 a2 a3

moveListener_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> IO (())
moveListener_super object_ a1 a2 a3 = (moveListener_impl (javaCast object_ :: GDGlobals)) a1 a2 a3

moveListener_impl :: GDGlobals -> Double -> Double -> Double -> IO (())
moveListener_impl this !x !y !z = do
    javaCatchReturn $ do
        when ((((jget (this).listenerX) == x) && ((jget (this).listenerY) == y)) && ((jget (this).listenerZ) == z)) $ do
            javaReturn (())
        jset (this).listenerX (x)
        jset (this).listenerY (y)
        jset (this).listenerZ (z)
        (HashMap.values ((jget (this).soundChannels))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Channel.Channel) >>= \sound -> javaIteration (pure ()) $ do
            readIORef ((jget sound)).spatial >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (Channel.setVolume ((jget sound)) (jget ((jget sound)).volume))
    pure ()


masterVolume :: (JavaObjectClass this_) => this_ -> IO (Double)
masterVolume object_ = jmethod object_ "masterVolume" (\() -> (masterVolume_impl (javaCast object_ :: GDGlobals))) ()

masterVolume_super :: (JavaObjectClass this_) => this_ -> IO (Double)
masterVolume_super object_ = (masterVolume_impl (javaCast object_ :: GDGlobals))

masterVolume_impl :: GDGlobals -> IO (Double)
masterVolume_impl this = do
        jpure ((jget (this).masterVolumeField))


setPlaybackVolume :: (JavaObjectClass this_) => this_ -> PlayerComposite.PlayerComposite -> Int -> IO (())
setPlaybackVolume object_ a1 a2 = jmethod object_ "setPlaybackVolume" (\() -> (setPlaybackVolume_impl (javaCast object_ :: GDGlobals))) () a1 a2

setPlaybackVolume_super :: (JavaObjectClass this_) => this_ -> PlayerComposite.PlayerComposite -> Int -> IO (())
setPlaybackVolume_super object_ a1 a2 = (setPlaybackVolume_impl (javaCast object_ :: GDGlobals)) a1 a2

setPlaybackVolume_impl :: GDGlobals -> PlayerComposite.PlayerComposite -> Int -> IO (())
setPlaybackVolume_impl this player !requested = do
        hoisted_N69687 <- (HashMap.containsKey ((jget (this).songVolumes)) player)
        share <- jpure ((if hoisted_N69687 then (jget (this).songShare) else (jget (this).soundShare)))
        level <- jpure ((jint (Prelude.fromIntegral (jroundd ((((((Prelude.fromIntegral requested)) * (jget (this).masterVolumeField)) / ((100 :: Double))) * ((Prelude.fromIntegral share))) / ((100 :: Double)))))))
        Control.Monad.void (PlayerComposite.setVolume player level level)
        pure ()


setSongVolume :: (JavaObjectClass this_) => this_ -> PlayerComposite.PlayerComposite -> Int -> IO (())
setSongVolume object_ a1 a2 = jmethod object_ "setSongVolume" (\() -> (setSongVolume_impl (javaCast object_ :: GDGlobals))) () a1 a2

setSongVolume_super :: (JavaObjectClass this_) => this_ -> PlayerComposite.PlayerComposite -> Int -> IO (())
setSongVolume_super object_ a1 a2 = (setSongVolume_impl (javaCast object_ :: GDGlobals)) a1 a2

setSongVolume_impl :: GDGlobals -> PlayerComposite.PlayerComposite -> Int -> IO (())
setSongVolume_impl this player !requested = do
        Control.Monad.void (HashMap.put ((jget (this).songVolumes)) player (requested))
        Control.Monad.void (GDGlobals.setPlaybackVolume this player requested)
        pure ()


songLevel :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
songLevel object_ a1 = jmethod object_ "songLevel" (\() -> (songLevel_impl (javaCast object_ :: GDGlobals))) () a1

songLevel_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
songLevel_super object_ a1 = (songLevel_impl (javaCast object_ :: GDGlobals)) a1

songLevel_impl :: GDGlobals -> Int -> IO (Int)
songLevel_impl this !requested = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jidiv (jint (requested * (jget (this).songShare))) 100)) :: Int32) :: Int))


setVolumeShares :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
setVolumeShares object_ a1 a2 = jmethod object_ "setVolumeShares" (\() -> (setVolumeShares_impl (javaCast object_ :: GDGlobals))) () a1 a2

setVolumeShares_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
setVolumeShares_super object_ a1 a2 = (setVolumeShares_impl (javaCast object_ :: GDGlobals)) a1 a2

setVolumeShares_impl :: GDGlobals -> Int -> Int -> IO (())
setVolumeShares_impl this !songShare !soundShare = do
    javaCatchReturn $ do
        when (((jget (this).songShare) == songShare) && ((jget (this).soundShare) == soundShare)) $ do
            javaReturn (())
        jset (this).songShare (songShare)
        jset (this).soundShare (soundShare)
        (HashMap.keySet ((jget (this).songVolumes))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: PlayerComposite.PlayerComposite) >>= \player -> javaIteration (pure ()) $ do
            hoisted_N70503 <- (HashMap.get ((jget (this).songVolumes)) (jget player))
            Control.Monad.void (GDGlobals.setPlaybackVolume this (jget player) ((javaCast hoisted_N70503 :: Int)))
        (HashMap.values ((jget (this).soundChannels))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Channel.Channel) >>= \channel -> javaIteration (pure ()) $ do
            Control.Monad.void (Channel.setVolume ((jget channel)) (jget ((jget channel)).volume))
        (HashMap.values ((jget (this).musicChannels))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Channel.Channel) >>= \channel -> javaIteration (pure ()) $ do
            Control.Monad.void (Channel.setVolume ((jget channel)) (jget ((jget channel)).volume))
    pure ()


setMasterVolume :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setMasterVolume object_ a1 = jmethod object_ "setMasterVolume" (\() -> (setMasterVolume_impl (javaCast object_ :: GDGlobals))) () a1

setMasterVolume_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setMasterVolume_super object_ a1 = (setMasterVolume_impl (javaCast object_ :: GDGlobals)) a1

setMasterVolume_impl :: GDGlobals -> Double -> IO (())
setMasterVolume_impl this !value = do
        jset (this).masterVolumeField ((jmax (0 :: Double) (jmin (100 :: Double) (value))))
        (HashMap.values ((jget (this).soundChannels))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Channel.Channel) >>= \channel -> javaIteration (pure ()) $ do
            Control.Monad.void (Channel.setVolume ((jget channel)) (jget ((jget channel)).volume))
        (HashMap.values ((jget (this).musicChannels))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Channel.Channel) >>= \channel -> javaIteration (pure ()) $ do
            Control.Monad.void (Channel.setVolume ((jget channel)) (jget ((jget channel)).volume))
        pure ()


-- throws Exception
playExtensionSound_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (())
playExtensionSound_j1 object_ a1 = jmethod object_ "playExtensionSound" (\() -> (playExtensionSound_j1_impl (javaCast object_ :: GDGlobals))) () a1

playExtensionSound_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
playExtensionSound_j1_super object_ a1 = (playExtensionSound_j1_impl (javaCast object_ :: GDGlobals)) a1

playExtensionSound_j1_impl :: GDGlobals -> String -> IO (())
playExtensionSound_j1_impl this !name = do
        Control.Monad.void (GDGlobals.playExtensionSound_j2 this name 100)
        pure ()


-- throws Exception
playExtensionSound_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (())
playExtensionSound_j2 object_ a1 a2 = jmethod object_ "playExtensionSound_2" (\() -> (playExtensionSound_j2_impl (javaCast object_ :: GDGlobals))) () a1 a2

playExtensionSound_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (())
playExtensionSound_j2_super object_ a1 a2 = (playExtensionSound_j2_impl (javaCast object_ :: GDGlobals)) a1 a2

playExtensionSound_j2_impl :: GDGlobals -> String -> Int -> IO (())
playExtensionSound_j2_impl this !name !volume = do
        when ((((Prelude.not (Data.List.isSuffixOf ".wav" name)) || (Data.List.isInfixOf "/" name)) || (Data.List.isInfixOf "\\" name)) || (Data.List.isInfixOf ".." name)) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Expected a packaged WAV resource"))
        (HashMap.containsKey ((jget (this).extensionSounds)) name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N71941 <- (GDExtensionSound.new_1 name)
            Control.Monad.void (HashMap.put ((jget (this).extensionSounds)) name (hoisted_N71941))
        hoisted_N72010 <- (HashMap.get ((jget (this).extensionSounds)) name)
        player <- (GDGlobals.prepareAudio this (javaCast hoisted_N72010 :: Sound.Sound))
        Control.Monad.void (GDGlobals.setPlaybackVolume this player volume)
        Control.Monad.void (PlayerComposite.start player)
        pure ()

-- The Java overloads of playExtensionSound by their parameter count
class JArity_GDGlobals_playExtensionSound f_ where
    playExtensionSound :: f_
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (())) => JArity_GDGlobals_playExtensionSound (this_ -> a1 -> IO r_) where
    playExtensionSound = playExtensionSound_j1
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (())) => JArity_GDGlobals_playExtensionSound (this_ -> a1 -> a2 -> IO r_) where
    playExtensionSound = playExtensionSound_j2


-- throws Exception
prepareAudio :: (JavaObjectClass this_) => this_ -> Sound.Sound -> IO (PlayerComposite.PlayerComposite)
prepareAudio object_ a1 = jmethod object_ "prepareAudio" (\() -> (prepareAudio_impl (javaCast object_ :: GDGlobals))) () a1

prepareAudio_super :: (JavaObjectClass this_) => this_ -> Sound.Sound -> IO (PlayerComposite.PlayerComposite)
prepareAudio_super object_ a1 = (prepareAudio_impl (javaCast object_ :: GDGlobals)) a1

prepareAudio_impl :: GDGlobals -> Sound.Sound -> IO (PlayerComposite.PlayerComposite)
prepareAudio_impl this sound = do
        Control.Monad.void (HashSet.add ((jget (this).loadedSounds)) sound)
        (Sound.getPlayerP sound) >>= \javaGuardValue_ -> when ((jtoObject javaGuardValue_) == (jtoObject NoPlayer.nO_PLAYER)) $ do
            Control.Monad.void (Sound.init sound)
        hoisted_N72344 <- (Sound.getPlayerP sound)
        jpure ((javaCast hoisted_N72344 :: PlayerComposite.PlayerComposite))


-- throws Exception
includeLoadedAudio :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
includeLoadedAudio object_ a1 = jmethod object_ "includeLoadedAudio" (\() -> (includeLoadedAudio_impl (javaCast object_ :: GDGlobals))) () a1

includeLoadedAudio_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
includeLoadedAudio_super object_ a1 = (includeLoadedAudio_impl (javaCast object_ :: GDGlobals)) a1

includeLoadedAudio_impl :: GDGlobals -> BasicArrayList.BasicArrayList -> IO (())
includeLoadedAudio_impl this sounds = do
        forM_ [0 .. (jio (BasicArrayList.size sounds)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N72485 <- (BasicArrayList.get sounds i)
            Control.Monad.void (HashSet.add ((jget (this).loadedSounds)) (javaCast hoisted_N72485 :: Sound.Sound))
        pure ()


-- throws Exception
unloadAllAudio :: (JavaObjectClass this_) => this_ -> JavaArray (BasicArrayList.BasicArrayList) -> IO (())
unloadAllAudio object_ a1 = jmethod object_ "unloadAllAudio" (\() -> (unloadAllAudio_impl (javaCast object_ :: GDGlobals))) () a1

unloadAllAudio_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicArrayList.BasicArrayList) -> IO (())
unloadAllAudio_super object_ a1 = (unloadAllAudio_impl (javaCast object_ :: GDGlobals)) a1

unloadAllAudio_impl :: GDGlobals -> JavaArray (BasicArrayList.BasicArrayList) -> IO (())
unloadAllAudio_impl this channels = do
        (HashSet.new_1 (jget (this).loadedSounds)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Sound.Sound) >>= \sound -> javaIteration (pure ()) $ do
            Control.Monad.void (GDGlobals.unloadAudio this (jget sound))
        Control.Monad.void (HashMap.clear ((jget (this).musicChannels)))
        Control.Monad.void (HashMap.clear ((jget (this).pendingSoundPositions)))
        Control.Monad.void (HashMap.clear ((jget (this).soundChannels)))
        Control.Monad.void (HashMap.clear ((jget (this).extraChannels)))
        jpure (channels) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \list -> javaIteration (pure ()) $ do
            readIORef list >>= \javaGuardValue_ -> when (javaGuardValue_ /= javaNull) $ do
                Control.Monad.void (BasicArrayList.clear ((jget list)))
        pure ()


removeChannels :: HashMap.HashMap -> Player.Player -> IO (())
removeChannels channels player = do
        matching <- (HashSet.new_)
        (HashMap.keySet channels) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \index -> javaIteration (pure ()) $ do
            readIORef (((javaCast (jio (HashMap.get channels (jget index))) :: Channel.Channel))).player >>= \javaGuardValue_ -> when ((jtoObject javaGuardValue_) == (jtoObject player)) $ do
                Control.Monad.void (HashSet.add matching (jget index))
        jpure (matching) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Int) >>= \index -> javaIteration (pure ()) $ do
            Control.Monad.void (HashMap.remove channels (jget index))
        pure ()


-- throws Exception
unloadAudio :: (JavaObjectClass this_) => this_ -> Sound.Sound -> IO (())
unloadAudio object_ a1 = jmethod object_ "unloadAudio" (\() -> (unloadAudio_impl (javaCast object_ :: GDGlobals))) () a1

unloadAudio_super :: (JavaObjectClass this_) => this_ -> Sound.Sound -> IO (())
unloadAudio_super object_ a1 = (unloadAudio_impl (javaCast object_ :: GDGlobals)) a1

unloadAudio_impl :: GDGlobals -> Sound.Sound -> IO (())
unloadAudio_impl this sound = do
    javaCatchReturn $ do
        Control.Monad.void (HashSet.remove ((jget (this).loadedSounds)) sound)
        (Sound.getPlayerP sound) >>= \javaGuardValue_ -> when ((jtoObject javaGuardValue_) == (jtoObject NoPlayer.nO_PLAYER)) $ do
            javaReturn (())
        player <- (Sound.getPlayerP sound)
        Control.Monad.void (GDGlobals.removeChannels (jget (this).soundChannels) player)
        Control.Monad.void (GDGlobals.removeChannels (jget (this).musicChannels) player)
        Control.Monad.void (HashMap.remove ((jget (this).songVolumes)) player)
        Control.Monad.void (Player.stop player)
        Control.Monad.void (Player.deallocate player)
        Control.Monad.void (Player.close player)
        Control.Monad.void (Sound.setPlayerP sound (javaCast NoPlayer.nO_PLAYER))
    pure ()


musicPaused :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
musicPaused object_ a1 = jmethod object_ "musicPaused" (\() -> (musicPaused_impl (javaCast object_ :: GDGlobals))) () a1

musicPaused_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
musicPaused_super object_ a1 = (musicPaused_impl (javaCast object_ :: GDGlobals)) a1

musicPaused_impl :: GDGlobals -> Int -> IO (Bool)
musicPaused_impl this !index = do
        hoisted_N74008 <- (HashMap.get ((jget (this).musicChannels)) (index))
        music <- jpure ((javaCast hoisted_N74008 :: Channel.Channel))
        jpure (((music /= javaNull) && (jget (music).paused)))


musicPlaying :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
musicPlaying object_ a1 = jmethod object_ "musicPlaying" (\() -> (musicPlaying_impl (javaCast object_ :: GDGlobals))) () a1

musicPlaying_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
musicPlaying_super object_ a1 = (musicPlaying_impl (javaCast object_ :: GDGlobals)) a1

musicPlaying_impl :: GDGlobals -> Int -> IO (Bool)
musicPlaying_impl this !index = do
        hoisted_N74198 <- (HashMap.get ((jget (this).musicChannels)) (index))
        music <- jpure ((javaCast hoisted_N74198 :: Channel.Channel))
        jpure ((((music /= javaNull) && (Prelude.not (jget (music).paused))) && ((jio (PlayerComposite.getState ((jget (music).player)))) == Player.sTARTED)))


soundPaused :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
soundPaused object_ a1 = jmethod object_ "soundPaused" (\() -> (soundPaused_impl (javaCast object_ :: GDGlobals))) () a1

soundPaused_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
soundPaused_super object_ a1 = (soundPaused_impl (javaCast object_ :: GDGlobals)) a1

soundPaused_impl :: GDGlobals -> Int -> IO (Bool)
soundPaused_impl this !index = do
        hoisted_N74452 <- (HashMap.get ((jget (this).soundChannels)) (index))
        channel <- jpure ((javaCast hoisted_N74452 :: Channel.Channel))
        jpure (((channel /= javaNull) && (jget (channel).paused)))


soundStopped :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
soundStopped object_ a1 = jmethod object_ "soundStopped" (\() -> (soundStopped_impl (javaCast object_ :: GDGlobals))) () a1

soundStopped_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
soundStopped_super object_ a1 = (soundStopped_impl (javaCast object_ :: GDGlobals)) a1

soundStopped_impl :: GDGlobals -> Int -> IO (Bool)
soundStopped_impl this !index = do
    javaCatchReturn $ do
        hoisted_N74642 <- (HashMap.get ((jget (this).soundChannels)) (index))
        channel <- jpure ((javaCast hoisted_N74642 :: Channel.Channel))
        when (channel == javaNull) $ do
            javaReturn (True :: Bool)
        readIORef (channel).paused >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (False :: Bool)
        state <- (PlayerComposite.getState ((jget (channel).player)))
        jpure (((state == Player.pREFETCHED) || (state == Player.cLOSED)))


channelIndex :: (JavaObjectClass this_) => this_ -> GDNode.GDNode -> String -> IO (Int)
channelIndex object_ a1 a2 = jmethod object_ "channelIndex" (\() -> (channelIndex_impl (javaCast object_ :: GDGlobals))) () a1 a2

channelIndex_super :: (JavaObjectClass this_) => this_ -> GDNode.GDNode -> String -> IO (Int)
channelIndex_super object_ a1 a2 = (channelIndex_impl (javaCast object_ :: GDGlobals)) a1 a2

channelIndex_impl :: GDGlobals -> GDNode.GDNode -> String -> IO (Int)
channelIndex_impl this expression !argument = do
        objects <- jpure ((jarrayFromList [(jtoObject ""), (jtoObject argument)]))
        Control.Monad.void (GDNode.processExtensionParams expression objects (jnewArray (2) 0 :: JavaArray (Int)) (jnewArray (2) 0 :: JavaArray (Int64)) (jnewArray (2) 0.0 :: JavaArray (Float)))
        hoisted_N75254 <- (GDNode.getReturnValue expression)
        (Number.intValue (((javaCast hoisted_N75254 :: Number.Number))))


channelList :: (JavaObjectClass this_) => this_ -> JavaArray (BasicArrayList.BasicArrayList) -> Int -> IO (BasicArrayList.BasicArrayList)
channelList object_ a1 a2 = jmethod object_ "channelList" (\() -> (channelList_impl (javaCast object_ :: GDGlobals))) () a1 a2

channelList_super :: (JavaObjectClass this_) => this_ -> JavaArray (BasicArrayList.BasicArrayList) -> Int -> IO (BasicArrayList.BasicArrayList)
channelList_super object_ a1 a2 = (channelList_impl (javaCast object_ :: GDGlobals)) a1 a2

channelList_impl :: GDGlobals -> JavaArray (BasicArrayList.BasicArrayList) -> Int -> IO (BasicArrayList.BasicArrayList)
channelList_impl this channels !index = do
    javaCatchReturn $ do
        when ((index >= 0) && (index < (jlength channels))) $ do
            javaReturn ((jindex channels (index)))
        when (index < 0) $ do
            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Negative channel "), (javaToString index)])))
        (HashMap.containsKey ((jget (this).extraChannels)) (index)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N75650 <- (BasicArrayListD.new_)
            Control.Monad.void (HashMap.put ((jget (this).extraChannels)) (index) (hoisted_N75650))
        hoisted_N75675 <- (HashMap.get ((jget (this).extraChannels)) (index))
        jpure ((javaCast hoisted_N75675 :: BasicArrayList.BasicArrayList))


-- throws Exception
stopSoundChannel :: (JavaObjectClass this_) => this_ -> Int -> IO (())
stopSoundChannel object_ a1 = jmethod object_ "stopSoundChannel" (\() -> (stopSoundChannel_impl (javaCast object_ :: GDGlobals))) () a1

stopSoundChannel_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
stopSoundChannel_super object_ a1 = (stopSoundChannel_impl (javaCast object_ :: GDGlobals)) a1

stopSoundChannel_impl :: GDGlobals -> Int -> IO (())
stopSoundChannel_impl this !index = do
        hoisted_N75832 <- (HashMap.remove ((jget (this).soundChannels)) (index))
        channel <- jpure ((javaCast hoisted_N75832 :: Channel.Channel))
        when (channel /= javaNull) $ do
            Control.Monad.void (PlayerComposite.stop ((jget (channel).player)))
        pure ()


-- throws Exception
stopMusicChannel :: (JavaObjectClass this_) => this_ -> Int -> IO (())
stopMusicChannel object_ a1 = jmethod object_ "stopMusicChannel" (\() -> (stopMusicChannel_impl (javaCast object_ :: GDGlobals))) () a1

stopMusicChannel_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
stopMusicChannel_super object_ a1 = (stopMusicChannel_impl (javaCast object_ :: GDGlobals)) a1

stopMusicChannel_impl :: GDGlobals -> Int -> IO (())
stopMusicChannel_impl this !index = do
        hoisted_N76046 <- (HashMap.remove ((jget (this).musicChannels)) (index))
        channel <- jpure ((javaCast hoisted_N76046 :: Channel.Channel))
        when (channel /= javaNull) $ do
            Control.Monad.void (PlayerComposite.stop ((jget (channel).player)))
        pure ()


pitch :: Channel.Channel -> IO (Double)
pitch channel = do
    javaCatchReturn $ do
        when (channel == javaNull) $ do
            javaReturn ((1 :: Double) :: Double)
        control <- (PlayerComposite.getControl ((jget (channel).player)) "RateControl")
        when (javaInstanceOf control "RateControl") $ do
            hoisted_N76399 <- (RateControl.getRate (((javaCast control :: RateControl.RateControl))))
            javaReturn ((((Prelude.fromIntegral hoisted_N76399)) / 100000.0) :: Double)
        jpure ((1 :: Double))


applyPitch :: PlayerComposite.PlayerComposite -> Double -> IO (())
applyPitch player !pitch = do
        control <- (PlayerComposite.getControl player "RateControl")
        when (javaInstanceOf control "RateControl") $ do
            Control.Monad.void (RateControl.setRate (((javaCast control :: RateControl.RateControl))) (jint (Prelude.fromIntegral (jroundd ((jmax (0.5) (jmin (4 :: Double) (pitch))) * ((100000 :: Double)))))))
        pure ()


trackSound :: (JavaObjectClass this_) => this_ -> Int -> PlayerComposite.PlayerComposite -> Int -> IO (())
trackSound object_ a1 a2 a3 = jmethod object_ "trackSound" (\() -> (trackSound_impl (javaCast object_ :: GDGlobals))) () a1 a2 a3

trackSound_super :: (JavaObjectClass this_) => this_ -> Int -> PlayerComposite.PlayerComposite -> Int -> IO (())
trackSound_super object_ a1 a2 a3 = (trackSound_impl (javaCast object_ :: GDGlobals)) a1 a2 a3

trackSound_impl :: GDGlobals -> Int -> PlayerComposite.PlayerComposite -> Int -> IO (())
trackSound_impl this !index player !volume = do
        hoisted_N76903 <- (Channel.new_3 this player volume)
        Control.Monad.void (HashMap.put ((jget (this).soundChannels)) (index) (hoisted_N76903))
        hoisted_N76963 <- (HashMap.remove ((jget (this).pendingSoundPositions)) (index))
        pending <- jpure ((javaCast hoisted_N76963 :: JavaArray (Double)))
        when (pending /= javaNull) $ do
            Control.Monad.void (GDGlobals.positionSound this index (jindex pending (0)) (jindex pending (1)) (jindex pending (2)))
        pure ()


trackMusic :: (JavaObjectClass this_) => this_ -> Int -> PlayerComposite.PlayerComposite -> Int -> IO (())
trackMusic object_ a1 a2 a3 = jmethod object_ "trackMusic" (\() -> (trackMusic_impl (javaCast object_ :: GDGlobals))) () a1 a2 a3

trackMusic_super :: (JavaObjectClass this_) => this_ -> Int -> PlayerComposite.PlayerComposite -> Int -> IO (())
trackMusic_super object_ a1 a2 a3 = (trackMusic_impl (javaCast object_ :: GDGlobals)) a1 a2 a3

trackMusic_impl :: GDGlobals -> Int -> PlayerComposite.PlayerComposite -> Int -> IO (())
trackMusic_impl this !index player !volume = do
        Control.Monad.void (HashMap.put ((jget (this).songVolumes)) player (volume))
        hoisted_N77374 <- (Channel.new_3 this player volume)
        Control.Monad.void (HashMap.put ((jget (this).musicChannels)) (index) (hoisted_N77374))
        pure ()

-- Java nested class Channel: move it to its own module Channel

