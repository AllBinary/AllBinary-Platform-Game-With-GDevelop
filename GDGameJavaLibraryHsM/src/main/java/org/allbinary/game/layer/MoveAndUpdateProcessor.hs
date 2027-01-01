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
-- package org.allbinary.game.layer
module MoveAndUpdateProcessor (module MoveAndUpdateProcessor, module Processor) where

import Processor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, processt, processt_super, processt_impl, jouter, gameLayer)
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
import qualified GDGameLayer -- same package or java.lang
import qualified GL -- javax.microedition.khronos.opengles.GL
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDPathMotion -- org.allbinary.game.canvas.GDPathMotion
import qualified GDTitleMenu -- org.allbinary.game.canvas.GDTitleMenu
import qualified GDUpgradePicker -- org.allbinary.game.canvas.GDUpgradePicker
import qualified GDGamepadTester -- org.allbinary.game.canvas.GDGamepadTester
import qualified GDWeaponHud -- org.allbinary.game.canvas.GDWeaponHud
import qualified GDCharacterSelector -- org.allbinary.game.canvas.GDCharacterSelector
import qualified GDQuestUI -- org.allbinary.game.canvas.GDQuestUI
import qualified GDGameOverDialog -- org.allbinary.game.canvas.GDGameOverDialog
import qualified GDDialogueBox -- org.allbinary.game.canvas.GDDialogueBox
import qualified GDFlashTransition -- org.allbinary.game.canvas.GDFlashTransition
import qualified GDRecolorizer -- org.allbinary.game.canvas.GDRecolorizer
import qualified GDSettingsDialog -- org.allbinary.game.canvas.GDSettingsDialog
import qualified GDShopDialog -- org.allbinary.game.canvas.GDShopDialog
import qualified NullGraphics -- javax.microedition.lcdui.NullGraphics
import qualified Animation -- org.allbinary.animation.Animation
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified IndexedAnimationBehavior -- org.allbinary.animation.IndexedAnimationBehavior
import qualified NullIndexedAnimationFactory -- org.allbinary.animation.NullIndexedAnimationFactory
import qualified NullRotationAnimationFactory -- org.allbinary.animation.NullRotationAnimationFactory
import qualified RotationAnimation -- org.allbinary.animation.RotationAnimation
import qualified CustomTextBoxIndexedAnimationFactory -- org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
import qualified TextChangeListener -- org.allbinary.animation.text.TextChangeListener
import qualified Processor -- org.allbinary.canvas.Processor
import qualified CombatBaseBehavior -- org.allbinary.game.combat.CombatBaseBehavior
import qualified DamageableBaseBehavior -- org.allbinary.game.combat.damage.DamageableBaseBehavior
import qualified GDDestroyableSimpleBehavior -- org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDVideoTimeline -- org.allbinary.game.layout.GDVideoTimeline
import qualified Group -- org.allbinary.game.identification.Group
import qualified MultiPlayerGameLayer -- org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
import qualified RemoteInfo -- org.allbinary.game.multiplayer.layer.RemoteInfo
import qualified VelocityProperties -- org.allbinary.game.physics.velocity.VelocityProperties
import qualified DragVelocityBehavior -- org.allbinary.game.physics.velocity.DragVelocityBehavior
import qualified VelocityBehaviorBase -- org.allbinary.game.physics.velocity.VelocityBehaviorBase
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified OpenGLSurfaceChangedInterface -- org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified ScaleFactorFactory -- org.allbinary.logic.math.ScaleFactorFactory
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified FrameUtil -- org.allbinary.math.FrameUtil
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified ViewPosition -- org.allbinary.view.ViewPosition
import qualified ViewPositionBase -- org.allbinary.view.ViewPositionBase
import qualified TextInterface -- org.allbinary.animation.text.TextInterface
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory

default (Int, Int64, Double)

data MoveAndUpdateProcessor = MoveAndUpdateProcessor
    { header_ :: JavaHeader
    , base :: Processor.Processor
    , jouter :: IORef (GDGameLayer.GDGameLayer)
    , gameLayer :: IORef (GDGameLayer.GDGameLayer)
    }

instance JavaNull MoveAndUpdateProcessor where
    javaNull = javaNullRecord "MoveAndUpdateProcessor"

instance JavaEquals MoveAndUpdateProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MoveAndUpdateProcessor where
    (==) = jrecordEquals

instance JavaObjectClass MoveAndUpdateProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.MoveAndUpdateProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Processor.Processor) a => JavaFieldOf.JFieldOf n MoveAndUpdateProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "jouter" MoveAndUpdateProcessor a where
    jfieldOf object = object.jouter

instance (a ~ (GDGameLayer.GDGameLayer)) => JavaFieldOf.JFieldOf "gameLayer" MoveAndUpdateProcessor a where
    jfieldOf object = object.gameLayer

newRecord_ :: IO MoveAndUpdateProcessor
newRecord_ = do
    base <- Processor.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    gameLayer <- newIORef javaNull
    let this = MoveAndUpdateProcessor header_ base jouter gameLayer
    jregisterLevel header_ this
    jregisterMethod header_ "processt" (\() -> processt_impl this)
    pure this

initFields_ :: MoveAndUpdateProcessor -> IO ()
initFields_ this = do
    pure ()

new_2 :: GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO MoveAndUpdateProcessor
new_2 jouter gameLayer = do
    this <- newRecord_
    init_2 this jouter gameLayer
    pure this

init_2 :: MoveAndUpdateProcessor -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO ()
init_2 this jouter gameLayer = do
        Processor.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        jset (this).gameLayer (gameLayer)
        pure ()


-- throws Exception
processt :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
processt object_ a1 = jmethod object_ "processt" (\() -> (processt_impl (javaCast object_ :: MoveAndUpdateProcessor))) () a1

processt_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
processt_super object_ a1 = (processt_impl (javaCast object_ :: MoveAndUpdateProcessor)) a1

processt_impl :: MoveAndUpdateProcessor -> Int64 -> IO (())
processt_impl this !timeDelta = do
        Control.Monad.void (GDGameLayer.move ((jget (this).gameLayer)))
        Control.Monad.void (GDGameLayer.updateGDObject ((jget (this).gameLayer)) (timeDelta))
        pure ()


