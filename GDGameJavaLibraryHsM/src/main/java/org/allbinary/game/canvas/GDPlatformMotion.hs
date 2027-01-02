{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPlatformMotion where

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
import qualified GDPlatformMotionBody -- same package or java.lang
import qualified GDPlatformerTrajectory -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDMutableGrid -- org.allbinary.game.layer.GDMutableGrid
import qualified GDPrimitiveDrawing -- org.allbinary.game.layer.GDPrimitiveDrawing
import qualified GDMarchingField -- org.allbinary.game.layer.GDMarchingField
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDPlatformMotion = GDPlatformMotion
    { header_ :: JavaHeader
    , bodies :: IORef (WeakHashMap.WeakHashMap)
    , bounds :: IORef (IdentityHashMap.IdentityHashMap)
    , surfaces :: IORef (ArrayList.ArrayList)
    , ladders :: IORef (ArrayList.ArrayList)
    }

instance JavaNull GDPlatformMotion where
    javaNull = javaNullRecord "GDPlatformMotion"

instance JavaEquals GDPlatformMotion where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPlatformMotion where
    (==) = jrecordEquals

instance JavaObjectClass GDPlatformMotion where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPlatformMotion"

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "bodies" GDPlatformMotion a where
    jfieldOf object = object.bodies

instance (a ~ (IdentityHashMap.IdentityHashMap)) => JavaFieldOf.JFieldOf "bounds" GDPlatformMotion a where
    jfieldOf object = object.bounds

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "surfaces" GDPlatformMotion a where
    jfieldOf object = object.surfaces

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "ladders" GDPlatformMotion a where
    jfieldOf object = object.ladders

wHOLE_OBJECT :: JavaArray (Int)
wHOLE_OBJECT = (jnewArray (0) 0 :: JavaArray (Int))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPlatformMotion
newRecord_ = do
    header_ <- newJavaHeader
    bodies <- newIORef javaNull
    bounds <- newIORef javaNull
    surfaces <- newIORef javaNull
    ladders <- newIORef javaNull
    let this = GDPlatformMotion header_ bodies bounds surfaces ladders
    jregisterLevel header_ this
    jregisterMethod header_ "body" (\() -> body_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "beginFrame" (\() -> beginFrame_impl this)
    jregisterMethod header_ "addLadders" (\() -> addLadders_j1_impl this)
    jregisterMethod header_ "addLadders_2" (\() -> addLadders_j2_impl this)
    jregisterMethod header_ "addJumpThroughTiles" (\() -> addJumpThroughTiles_impl this)
    jregisterMethod header_ "onLadder" (\() -> onLadder_impl this)
    jregisterMethod header_ "nearLadder" (\() -> nearLadder_impl this)
    jregisterMethod header_ "addSurfaces" (\() -> addSurfaces_j1_impl this)
    jregisterMethod header_ "contains" (\() -> contains_impl this)
    jregisterMethod header_ "addSurfaces_2" (\() -> addSurfaces_j2_impl this)
    jregisterMethod header_ "falling" (\() -> falling_impl this)
    jregisterMethod header_ "grounded" (\() -> grounded_impl this)
    jregisterMethod header_ "markFootOrigin" (\() -> markFootOrigin_impl this)
    jregisterMethod header_ "canJump" (\() -> canJump_impl this)
    jregisterMethod header_ "allowJump" (\() -> allowJump_impl this)
    jregisterMethod header_ "jumpSpeed" (\() -> jumpSpeed_j1_impl this)
    jregisterMethod header_ "configureEvaluator" (\() -> configureEvaluator_impl this)
    jregisterMethod header_ "gravity" (\() -> gravity_j1_impl this)
    jregisterMethod header_ "maxFall" (\() -> maxFall_j1_impl this)
    jregisterMethod header_ "sustain" (\() -> sustain_j1_impl this)
    jregisterMethod header_ "gravity_2" (\() -> gravity_j2_impl this)
    jregisterMethod header_ "maxFall_2" (\() -> maxFall_j2_impl this)
    jregisterMethod header_ "sustain_2" (\() -> sustain_j2_impl this)
    jregisterMethod header_ "jumpHeight" (\() -> jumpHeight_impl this)
    jregisterMethod header_ "drawJump" (\() -> drawJump_impl this)
    jregisterMethod header_ "evaluateJump" (\() -> evaluateJump_impl this)
    jregisterMethod header_ "jumpSpeed_2" (\() -> jumpSpeed_j2_impl this)
    jregisterMethod header_ "coyoteTime" (\() -> coyoteTime_impl this)
    jregisterMethod header_ "canCoyoteJump" (\() -> canCoyoteJump_impl this)
    jregisterMethod header_ "jumping" (\() -> jumping_impl this)
    jregisterMethod header_ "hasBodies" (\() -> hasBodies_impl this)
    jregisterMethod header_ "usesLayerBounds" (\() -> usesLayerBounds_impl this)
    jregisterMethod header_ "horizontalSpeed" (\() -> horizontalSpeed_impl this)
    jregisterMethod header_ "moving" (\() -> moving_impl this)
    jregisterMethod header_ "movingEvenALittle" (\() -> movingEvenALittle_impl this)
    jregisterMethod header_ "setMaximumSpeed" (\() -> setMaximumSpeed_impl this)
    jregisterMethod header_ "maximumSpeed" (\() -> maximumSpeed_impl this)
    jregisterMethod header_ "ignoreControls" (\() -> ignoreControls_impl this)
    jregisterMethod header_ "jumpThrough" (\() -> jumpThrough_impl this)
    jregisterMethod header_ "active" (\() -> active_impl this)
    jregisterMethod header_ "configureDive" (\() -> configureDive_impl this)
    jregisterMethod header_ "configureDash" (\() -> configureDash_impl this)
    jregisterMethod header_ "dash" (\() -> dash_impl this)
    jregisterMethod header_ "dive" (\() -> dive_impl this)
    jregisterMethod header_ "setJumpSustain" (\() -> setJumpSustain_impl this)
    jregisterMethod header_ "mapControls" (\() -> mapControls_impl this)
    jregisterMethod header_ "remappedControls" (\() -> remappedControls_impl this)
    jregisterMethod header_ "defaultControls" (\() -> defaultControls_impl this)
    jregisterMethod header_ "touchControls" (\() -> touchControls_impl this)
    jregisterMethod header_ "control" (\() -> control_impl this)
    jregisterMethod header_ "step" (\() -> step_impl this)
    pure this

initFields_ :: GDPlatformMotion -> IO ()
initFields_ this = do
    jset this.bodies =<< (WeakHashMap.new_)
    jset this.bounds =<< (IdentityHashMap.new_)
    jset this.surfaces =<< (ArrayList.new_)
    jset this.ladders =<< (ArrayList.new_)
    pure ()

new_ :: IO GDPlatformMotion
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPlatformMotion -> IO ()
init_ this = do
    initFields_ this


body :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GDPlatformMotionBody.GDPlatformMotionBody)
body object_ a1 = jmethod object_ "body" (\() -> (body_impl (javaCast object_ :: GDPlatformMotion))) () a1

body_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (GDPlatformMotionBody.GDPlatformMotionBody)
body_super object_ a1 = (body_impl (javaCast object_ :: GDPlatformMotion)) a1

body_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (GDPlatformMotionBody.GDPlatformMotionBody)
body_impl this layer = do
        (WeakHashMap.containsKey ((jget (this).bodies)) layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N67396 <- (GDPlatformMotionBody.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).bodies)) layer (hoisted_N67396))
        hoisted_N67420 <- (WeakHashMap.get ((jget (this).bodies)) layer)
        jpure ((javaCast hoisted_N67420 :: GDPlatformMotionBody.GDPlatformMotionBody))


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDPlatformMotion))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDPlatformMotion))

reset_impl :: GDPlatformMotion -> IO (())
reset_impl this = do
        Control.Monad.void (ArrayList.clear ((jget (this).surfaces)))
        Control.Monad.void (ArrayList.clear ((jget (this).ladders)))
        Control.Monad.void (WeakHashMap.clear ((jget (this).bodies)))
        Control.Monad.void (IdentityHashMap.clear ((jget (this).bounds)))
        pure ()


beginFrame :: (JavaObjectClass this_) => this_ -> IO (())
beginFrame object_ = jmethod object_ "beginFrame" (\() -> (beginFrame_impl (javaCast object_ :: GDPlatformMotion))) ()

beginFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
beginFrame_super object_ = (beginFrame_impl (javaCast object_ :: GDPlatformMotion))

beginFrame_impl :: GDPlatformMotion -> IO (())
beginFrame_impl this = do
        Control.Monad.void (ArrayList.clear ((jget (this).surfaces)))
        Control.Monad.void (ArrayList.clear ((jget (this).ladders)))
        pure ()


addLadders_j1 :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
addLadders_j1 object_ a1 = jmethod object_ "addLadders" (\() -> (addLadders_j1_impl (javaCast object_ :: GDPlatformMotion))) () a1

addLadders_j1_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
addLadders_j1_super object_ a1 = (addLadders_j1_impl (javaCast object_ :: GDPlatformMotion)) a1

addLadders_j1_impl :: GDPlatformMotion -> BasicArrayList.BasicArrayList -> IO (())
addLadders_j1_impl this platforms = do
        Control.Monad.void (ArrayList.add ((jget (this).ladders)) platforms)
        pure ()


addLadders_j2 :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> JavaArray (Int) -> IO (())
addLadders_j2 object_ a1 a2 = jmethod object_ "addLadders_2" (\() -> (addLadders_j2_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

addLadders_j2_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> JavaArray (Int) -> IO (())
addLadders_j2_super object_ a1 a2 = (addLadders_j2_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

addLadders_j2_impl :: GDPlatformMotion -> BasicArrayList.BasicArrayList -> JavaArray (Int) -> IO (())
addLadders_j2_impl this platforms rectangles = do
        Control.Monad.void (GDPlatformMotion.addLadders_j1 this platforms)
        Control.Monad.void (IdentityHashMap.put ((jget (this).bounds)) platforms rectangles)
        pure ()

-- The Java overloads of addLadders by their parameter count
class JArity_GDPlatformMotion_addLadders f_ where
    addLadders :: f_
instance (JavaObjectClass this_, a1 ~ (BasicArrayList.BasicArrayList), r_ ~ (())) => JArity_GDPlatformMotion_addLadders (this_ -> a1 -> IO r_) where
    addLadders = addLadders_j1
instance (JavaObjectClass this_, a1 ~ (BasicArrayList.BasicArrayList), a2 ~ (JavaArray (Int)), r_ ~ (())) => JArity_GDPlatformMotion_addLadders (this_ -> a1 -> a2 -> IO r_) where
    addLadders = addLadders_j2


-- throws Exception
addJumpThroughTiles :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> JavaArray (Int) -> IO (())
addJumpThroughTiles object_ a1 a2 = jmethod object_ "addJumpThroughTiles" (\() -> (addJumpThroughTiles_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

addJumpThroughTiles_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> JavaArray (Int) -> IO (())
addJumpThroughTiles_super object_ a1 a2 = (addJumpThroughTiles_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

addJumpThroughTiles_impl :: GDPlatformMotion -> BasicArrayList.BasicArrayList -> JavaArray (Int) -> IO (())
addJumpThroughTiles_impl this platforms rectangles = do
        Control.Monad.void (GDPlatformMotion.addSurfaces_j2 this platforms rectangles)
        forM_ [0 .. (jio (BasicArrayList.size platforms)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N68063 <- (BasicArrayList.get platforms i)
            Control.Monad.void (GDPlatformMotion.jumpThrough this (javaCast hoisted_N68063 :: GDGameLayer.GDGameLayer) True)
        pure ()


onLadder :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
onLadder object_ a1 = jmethod object_ "onLadder" (\() -> (onLadder_impl (javaCast object_ :: GDPlatformMotion))) () a1

onLadder_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
onLadder_super object_ a1 = (onLadder_impl (javaCast object_ :: GDPlatformMotion)) a1

onLadder_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
onLadder_impl this layer = do
        hoisted_N68294 <- (GDPlatformMotion.body this layer)
        jpure ((jget (hoisted_N68294).climbing))


-- throws Exception
nearLadder :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
nearLadder object_ a1 = jmethod object_ "nearLadder" (\() -> (nearLadder_impl (javaCast object_ :: GDPlatformMotion))) () a1

nearLadder_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
nearLadder_super object_ a1 = (nearLadder_impl (javaCast object_ :: GDPlatformMotion)) a1

nearLadder_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
nearLadder_impl this layer = do
    javaCatchReturn $ do
        hoisted_N68392 <- (GDGameLayer.getXP layer)
        mid <- jpure ((jint (hoisted_N68392 + (jidiv (jget ((jget (layer).gdObject)).width) 2))))
        jpure ((jget (this).ladders)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: BasicArrayList.BasicArrayList) >>= \list -> javaIteration (pure ()) $ do
            forM_ [0 .. (jio (BasicArrayList.size ((jget list)))) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N68505 <- (BasicArrayList.get ((jget list)) i)
                ladder <- jpure ((javaCast hoisted_N68505 :: GDGameLayer.GDGameLayer))
                (GDGameLayer.isDestroyed ladder) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    throwIO JavaContinue
                (IdentityHashMap.containsKey ((jget (this).bounds)) (jget list)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N68661 <- (IdentityHashMap.get ((jget (this).bounds)) (jget list))
                    rectangles <- jpure ((javaCast hoisted_N68661 :: JavaArray (Int)))
                    forM_ [0, 0 + (4) .. (jlength rectangles) - 1] $ \r -> javaIteration (pure ()) $ do
                        hoisted_N68753 <- (GDGameLayer.getXP ladder)
                        left <- jpure ((jint (hoisted_N68753 + (jindex rectangles (r)))))
                        hoisted_N68832 <- (GDGameLayer.getYP ladder)
                        top <- jpure ((jint (hoisted_N68832 + (jindex rectangles ((jint (r + 1)))))))
                        when ((((mid >= left) && (mid < (jint (left + (jindex rectangles ((jint (r + 2)))))))) && ((jio (GDGameLayer.getY2 layer)) > top)) && ((jio (GDGameLayer.getYP layer)) < (jint (top + (jindex rectangles ((jint (r + 3)))))))) $ do
                            javaReturn (True :: Bool)
                    throwIO JavaContinue
                when ((((mid >= (jio (GDGameLayer.getXP ladder))) && (mid < (jio (GDGameLayer.getX2 ladder)))) && ((jio (GDGameLayer.getY2 layer)) > (jio (GDGameLayer.getYP ladder)))) && ((jio (GDGameLayer.getYP layer)) < (jio (GDGameLayer.getY2 ladder)))) $ do
                    javaReturn (True :: Bool)
        jpure (False)


addSurfaces_j1 :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
addSurfaces_j1 object_ a1 = jmethod object_ "addSurfaces" (\() -> (addSurfaces_j1_impl (javaCast object_ :: GDPlatformMotion))) () a1

addSurfaces_j1_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
addSurfaces_j1_super object_ a1 = (addSurfaces_j1_impl (javaCast object_ :: GDPlatformMotion)) a1

addSurfaces_j1_impl :: GDPlatformMotion -> BasicArrayList.BasicArrayList -> IO (())
addSurfaces_j1_impl this platforms = do
        Control.Monad.void (ArrayList.add ((jget (this).surfaces)) platforms)
        pure ()


contains :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
contains object_ a1 a2 a3 = jmethod object_ "contains" (\() -> (contains_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2 a3

contains_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
contains_super object_ a1 a2 a3 = (contains_impl (javaCast object_ :: GDPlatformMotion)) a1 a2 a3

contains_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Int -> Int -> IO (Bool)
contains_impl this target !x !y = do
    javaCatchReturn $ do
        (IdentityHashMap.keySet ((jget (this).bounds))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: BasicArrayList.BasicArrayList) >>= \list -> javaIteration (pure ()) $ do
            (BasicArrayList.contains ((jget list)) target) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                throwIO JavaContinue
            hoisted_N69801 <- (IdentityHashMap.get ((jget (this).bounds)) (jget list))
            rectangles <- jpure ((javaCast hoisted_N69801 :: JavaArray (Int)))
            forM_ [0, 0 + (4) .. (jlength rectangles) - 1] $ \r -> javaIteration (pure ()) $ do
                hoisted_N69893 <- (GDGameLayer.getXP target)
                left <- jpure ((jint (hoisted_N69893 + (jindex rectangles (r)))))
                hoisted_N69972 <- (GDGameLayer.getYP target)
                top <- jpure ((jint (hoisted_N69972 + (jindex rectangles ((jint (r + 1)))))))
                when ((((x >= left) && (x < (jint (left + (jindex rectangles ((jint (r + 2)))))))) && (y >= top)) && (y < (jint (top + (jindex rectangles ((jint (r + 3)))))))) $ do
                    javaReturn (True :: Bool)
            javaReturn (False :: Bool)
        hoisted_N70442 <- (GDGameLayer.getXP target)
        jpure (((((x >= hoisted_N70442) && (x < (jio (GDGameLayer.getX2 target)))) && (y >= (jio (GDGameLayer.getYP target)))) && (y < (jio (GDGameLayer.getY2 target)))))


addSurfaces_j2 :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> JavaArray (Int) -> IO (())
addSurfaces_j2 object_ a1 a2 = jmethod object_ "addSurfaces_2" (\() -> (addSurfaces_j2_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

addSurfaces_j2_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> JavaArray (Int) -> IO (())
addSurfaces_j2_super object_ a1 a2 = (addSurfaces_j2_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

addSurfaces_j2_impl :: GDPlatformMotion -> BasicArrayList.BasicArrayList -> JavaArray (Int) -> IO (())
addSurfaces_j2_impl this platforms rectangles = do
        Control.Monad.void (GDPlatformMotion.addSurfaces_j1 this platforms)
        Control.Monad.void (IdentityHashMap.put ((jget (this).bounds)) platforms rectangles)
        pure ()

-- The Java overloads of addSurfaces by their parameter count
class JArity_GDPlatformMotion_addSurfaces f_ where
    addSurfaces :: f_
instance (JavaObjectClass this_, a1 ~ (BasicArrayList.BasicArrayList), r_ ~ (())) => JArity_GDPlatformMotion_addSurfaces (this_ -> a1 -> IO r_) where
    addSurfaces = addSurfaces_j1
instance (JavaObjectClass this_, a1 ~ (BasicArrayList.BasicArrayList), a2 ~ (JavaArray (Int)), r_ ~ (())) => JArity_GDPlatformMotion_addSurfaces (this_ -> a1 -> a2 -> IO r_) where
    addSurfaces = addSurfaces_j2


falling :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
falling object_ a1 = jmethod object_ "falling" (\() -> (falling_impl (javaCast object_ :: GDPlatformMotion))) () a1

falling_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
falling_super object_ a1 = (falling_impl (javaCast object_ :: GDPlatformMotion)) a1

falling_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
falling_impl this layer = do
        hoisted_N70832 <- (GDPlatformMotion.body this layer)
        jpure (((jget (hoisted_N70832).vy) > ((0 :: Double))))


grounded :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
grounded object_ a1 = jmethod object_ "grounded" (\() -> (grounded_impl (javaCast object_ :: GDPlatformMotion))) () a1

grounded_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
grounded_super object_ a1 = (grounded_impl (javaCast object_ :: GDPlatformMotion)) a1

grounded_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
grounded_impl this layer = do
        hoisted_N70932 <- (GDPlatformMotion.body this layer)
        jpure ((jget (hoisted_N70932).grounded))


markFootOrigin :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
markFootOrigin object_ a1 = jmethod object_ "markFootOrigin" (\() -> (markFootOrigin_impl (javaCast object_ :: GDPlatformMotion))) () a1

markFootOrigin_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
markFootOrigin_super object_ a1 = (markFootOrigin_impl (javaCast object_ :: GDPlatformMotion)) a1

markFootOrigin_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (())
markFootOrigin_impl this layer = do
        hoisted_N71024 <- (GDPlatformMotion.body this layer)
        jset (hoisted_N71024).footOrigin (True)
        pure ()


canJump :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
canJump object_ a1 = jmethod object_ "canJump" (\() -> (canJump_impl (javaCast object_ :: GDPlatformMotion))) () a1

canJump_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
canJump_super object_ a1 = (canJump_impl (javaCast object_ :: GDPlatformMotion)) a1

canJump_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
canJump_impl this layer = do
        body <- (GDPlatformMotion.body this layer)
        jpure (((Prelude.not (jget (body).paused)) && (((jget (body).canJump) || ((jget (body).remainingMillis) > ((0 :: Int64)))))))


allowJump :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
allowJump object_ a1 = jmethod object_ "allowJump" (\() -> (allowJump_impl (javaCast object_ :: GDPlatformMotion))) () a1

allowJump_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
allowJump_super object_ a1 = (allowJump_impl (javaCast object_ :: GDPlatformMotion)) a1

allowJump_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (())
allowJump_impl this layer = do
        hoisted_N71337 <- (GDPlatformMotion.body this layer)
        jset (hoisted_N71337).canJump (True)
        pure ()


jumpSpeed_j1 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
jumpSpeed_j1 object_ a1 = jmethod object_ "jumpSpeed" (\() -> (jumpSpeed_j1_impl (javaCast object_ :: GDPlatformMotion))) () a1

jumpSpeed_j1_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
jumpSpeed_j1_super object_ a1 = (jumpSpeed_j1_impl (javaCast object_ :: GDPlatformMotion)) a1

jumpSpeed_j1_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Double)
jumpSpeed_j1_impl this layer = do
        hoisted_N71429 <- (GDPlatformMotion.body this layer)
        jpure ((jget (hoisted_N71429).jumpSpeed))


-- throws Exception
configureEvaluator :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Double -> Double -> Double -> Double -> Double -> IO (())
configureEvaluator object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "configureEvaluator" (\() -> (configureEvaluator_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2 a3 a4 a5 a6

configureEvaluator_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Double -> Double -> Double -> Double -> Double -> IO (())
configureEvaluator_super object_ a1 a2 a3 a4 a5 a6 = (configureEvaluator_impl (javaCast object_ :: GDPlatformMotion)) a1 a2 a3 a4 a5 a6

configureEvaluator_impl :: GDPlatformMotion -> BasicArrayList.BasicArrayList -> Double -> Double -> Double -> Double -> Double -> IO (())
configureEvaluator_impl this characters !gravity !maxFall !maxSpeed !sustain !height = do
        forM_ [0 .. (jio (BasicArrayList.size characters)) - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N71535 <- (BasicArrayList.get characters index)
            layer <- jpure ((javaCast hoisted_N71535 :: GDGameLayer.GDGameLayer))
            body <- (GDPlatformMotion.body this layer)
            readIORef (body).evaluator >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            jset (body).evaluator (True)
            jset (body).gravity (gravity)
            jset (body).maxFall (maxFall)
            jset (body).maxSpeed (maxSpeed)
            Control.Monad.void (GDPlatformMotion.setJumpSustain this layer (sustain))
            Control.Monad.void (GDPlatformMotion.jumpHeight this layer (height))
        pure ()


gravity_j1 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
gravity_j1 object_ a1 = jmethod object_ "gravity" (\() -> (gravity_j1_impl (javaCast object_ :: GDPlatformMotion))) () a1

gravity_j1_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
gravity_j1_super object_ a1 = (gravity_j1_impl (javaCast object_ :: GDPlatformMotion)) a1

gravity_j1_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Double)
gravity_j1_impl this layer = do
        hoisted_N72179 <- (GDPlatformMotion.body this layer)
        jpure ((jget (hoisted_N72179).gravity))


maxFall_j1 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
maxFall_j1 object_ a1 = jmethod object_ "maxFall" (\() -> (maxFall_j1_impl (javaCast object_ :: GDPlatformMotion))) () a1

maxFall_j1_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
maxFall_j1_super object_ a1 = (maxFall_j1_impl (javaCast object_ :: GDPlatformMotion)) a1

maxFall_j1_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Double)
maxFall_j1_impl this layer = do
        hoisted_N72266 <- (GDPlatformMotion.body this layer)
        jpure ((jget (hoisted_N72266).maxFall))


sustain_j1 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
sustain_j1 object_ a1 = jmethod object_ "sustain" (\() -> (sustain_j1_impl (javaCast object_ :: GDPlatformMotion))) () a1

sustain_j1_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
sustain_j1_super object_ a1 = (sustain_j1_impl (javaCast object_ :: GDPlatformMotion)) a1

sustain_j1_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Double)
sustain_j1_impl this layer = do
        hoisted_N72353 <- (GDPlatformMotion.body this layer)
        jpure ((jget (hoisted_N72353).sustainDuration))


gravity_j2 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
gravity_j2 object_ a1 a2 = jmethod object_ "gravity_2" (\() -> (gravity_j2_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

gravity_j2_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
gravity_j2_super object_ a1 a2 = (gravity_j2_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

gravity_j2_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Double -> IO (())
gravity_j2_impl this layer !value = do
        body <- (GDPlatformMotion.body this layer)
        jset (body).gravity ((jmax (0 :: Double) (value)))
        jset (body).customGravity (True)
        pure ()

-- The Java overloads of gravity by their parameter count
class JArity_GDPlatformMotion_gravity f_ where
    gravity :: f_
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), r_ ~ (Double)) => JArity_GDPlatformMotion_gravity (this_ -> a1 -> IO r_) where
    gravity = gravity_j1
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (Double), r_ ~ (())) => JArity_GDPlatformMotion_gravity (this_ -> a1 -> a2 -> IO r_) where
    gravity = gravity_j2


maxFall_j2 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
maxFall_j2 object_ a1 a2 = jmethod object_ "maxFall_2" (\() -> (maxFall_j2_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

maxFall_j2_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
maxFall_j2_super object_ a1 a2 = (maxFall_j2_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

maxFall_j2_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Double -> IO (())
maxFall_j2_impl this layer !value = do
        body <- (GDPlatformMotion.body this layer)
        jset (body).maxFall ((jmax (0 :: Double) (value)))
        jset (body).customMaxFall (True)
        pure ()

-- The Java overloads of maxFall by their parameter count
class JArity_GDPlatformMotion_maxFall f_ where
    maxFall :: f_
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), r_ ~ (Double)) => JArity_GDPlatformMotion_maxFall (this_ -> a1 -> IO r_) where
    maxFall = maxFall_j1
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (Double), r_ ~ (())) => JArity_GDPlatformMotion_maxFall (this_ -> a1 -> a2 -> IO r_) where
    maxFall = maxFall_j2


sustain_j2 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
sustain_j2 object_ a1 a2 = jmethod object_ "sustain_2" (\() -> (sustain_j2_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

sustain_j2_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
sustain_j2_super object_ a1 a2 = (sustain_j2_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

sustain_j2_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Double -> IO (())
sustain_j2_impl this layer !value = do
        body <- (GDPlatformMotion.body this layer)
        jset (body).sustainDuration ((jmax (0 :: Double) (value)))
        jset (body).customSustain (True)
        pure ()

-- The Java overloads of sustain by their parameter count
class JArity_GDPlatformMotion_sustain f_ where
    sustain :: f_
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), r_ ~ (Double)) => JArity_GDPlatformMotion_sustain (this_ -> a1 -> IO r_) where
    sustain = sustain_j1
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (Double), r_ ~ (())) => JArity_GDPlatformMotion_sustain (this_ -> a1 -> a2 -> IO r_) where
    sustain = sustain_j2


jumpHeight :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
jumpHeight object_ a1 a2 = jmethod object_ "jumpHeight" (\() -> (jumpHeight_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

jumpHeight_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
jumpHeight_super object_ a1 a2 = (jumpHeight_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

jumpHeight_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Double -> IO (())
jumpHeight_impl this layer !height = do
        body <- (GDPlatformMotion.body this layer)
        hoisted_N73202 <- (GDPlatformerTrajectory.speedForHeight (height) (jget (body).sustainDuration) (jget (body).gravity) (jget (body).maxFall))
        Control.Monad.void (GDPlatformMotion.jumpSpeed_j2 this layer (hoisted_N73202))
        pure ()


drawJump :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDPrimitiveDrawing.GDPrimitiveDrawing -> IO (())
drawJump object_ a1 a2 = jmethod object_ "drawJump" (\() -> (drawJump_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

drawJump_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDPrimitiveDrawing.GDPrimitiveDrawing -> IO (())
drawJump_super object_ a1 a2 = (drawJump_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

drawJump_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> GDPrimitiveDrawing.GDPrimitiveDrawing -> IO (())
drawJump_impl this layer painter = do
        body <- (GDPlatformMotion.body this layer)
        frequency <- jpure (30)
        samples <- jpure ((jint (3 * frequency)))
        x <- jpure ((jnewArray (samples) 0 :: JavaArray (Int)))
        held <- jpure ((jnewArray (samples) 0 :: JavaArray (Int)))
        released <- jpure ((jnewArray (samples) 0 :: JavaArray (Int)))
        speed <- (GDPlatformMotion.maximumSpeed this layer)
        forM_ [0 .. samples - 1] $ \index -> javaIteration (pure ()) $ do
            time <- jpure (((Prelude.fromIntegral index) / ((Prelude.fromIntegral frequency))))
            jsetIndex x (index) ((jint (Prelude.fromIntegral (jroundd (speed * time)))))
            hoisted_N73988 <- (GDPlatformerTrajectory.jumpY (time) (jget (body).sustainDuration) (jget (body).jumpSpeed) (jget (body).gravity) (jget (body).maxFall))
            jsetIndex held (index) ((jint (Prelude.fromIntegral (jroundd (hoisted_N73988)))))
            hoisted_N74181 <- (GDPlatformerTrajectory.jumpY (time) (0 :: Double) (jget (body).jumpSpeed) (jget (body).gravity) (jget (body).maxFall))
            jsetIndex released (index) ((jint (Prelude.fromIntegral (jroundd (hoisted_N74181)))))
        Control.Monad.void (GDPrimitiveDrawing.drawBand painter x held released)
        pure ()


evaluateJump :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> IO (Double)
evaluateJump object_ a1 a2 a3 a4 = jmethod object_ "evaluateJump" (\() -> (evaluateJump_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2 a3 a4

evaluateJump_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> IO (Double)
evaluateJump_super object_ a1 a2 a3 a4 = (evaluateJump_impl (javaCast object_ :: GDPlatformMotion)) a1 a2 a3 a4

evaluateJump_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> String -> Double -> Double -> IO (Double)
evaluateJump_impl this layer !property !value !sustain = do
    javaCatchReturn $ do
        body <- (GDPlatformMotion.body this layer)
        speed <- jpure ((jget (body).jumpSpeed))
        when (property == "JumpY") $ do
            javaReturn =<< (GDPlatformerTrajectory.jumpY (value) (sustain) (speed) (jget (body).gravity) (jget (body).maxFall))
        when ((property == "JumpPeakTime") || (property == "JumpPeakY")) $ do
            peak <- (GDPlatformerTrajectory.peakTime (sustain) (speed) (jget (body).gravity) (jget (body).maxFall))
            javaReturn ((if (property == "JumpPeakTime") then peak else (jio (GDPlatformerTrajectory.jumpY (peak) (sustain) (speed) (jget (body).gravity) (jget (body).maxFall)))) :: Double)
        (GDPlatformerTrajectory.crossingTime (value) (property == "JumpDownTime") (sustain) (speed) (jget (body).gravity) (jget (body).maxFall))


jumpSpeed_j2 :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
jumpSpeed_j2 object_ a1 a2 = jmethod object_ "jumpSpeed_2" (\() -> (jumpSpeed_j2_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

jumpSpeed_j2_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
jumpSpeed_j2_super object_ a1 a2 = (jumpSpeed_j2_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

jumpSpeed_j2_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Double -> IO (())
jumpSpeed_j2_impl this layer !value = do
        body <- (GDPlatformMotion.body this layer)
        jset (body).jumpSpeed ((jmax (0 :: Double) (value)))
        jset (body).customJumpSpeed (True)
        pure ()

-- The Java overloads of jumpSpeed by their parameter count
class JArity_GDPlatformMotion_jumpSpeed f_ where
    jumpSpeed :: f_
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), r_ ~ (Double)) => JArity_GDPlatformMotion_jumpSpeed (this_ -> a1 -> IO r_) where
    jumpSpeed = jumpSpeed_j1
instance (JavaObjectClass this_, a1 ~ (GDGameLayer.GDGameLayer), a2 ~ (Double), r_ ~ (())) => JArity_GDPlatformMotion_jumpSpeed (this_ -> a1 -> a2 -> IO r_) where
    jumpSpeed = jumpSpeed_j2


coyoteTime :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
coyoteTime object_ a1 a2 = jmethod object_ "coyoteTime" (\() -> (coyoteTime_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

coyoteTime_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
coyoteTime_super object_ a1 a2 = (coyoteTime_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

coyoteTime_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Double -> IO (())
coyoteTime_impl this layer !seconds = do
        body <- (GDPlatformMotion.body this layer)
        readIORef (body).initialStep >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            jset (body).canJump (False)
        jset (body).graceMillis ((jmax (0) (jroundd (seconds * ((1000 :: Double))))))
        pure ()


canCoyoteJump :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
canCoyoteJump object_ a1 = jmethod object_ "canCoyoteJump" (\() -> (canCoyoteJump_impl (javaCast object_ :: GDPlatformMotion))) () a1

canCoyoteJump_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
canCoyoteJump_super object_ a1 = (canCoyoteJump_impl (javaCast object_ :: GDPlatformMotion)) a1

canCoyoteJump_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
canCoyoteJump_impl this layer = do
        hoisted_N75915 <- (GDPlatformMotion.body this layer)
        jpure (((jget (hoisted_N75915).remainingMillis) > ((0 :: Int64))))


jumping :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
jumping object_ a1 = jmethod object_ "jumping" (\() -> (jumping_impl (javaCast object_ :: GDPlatformMotion))) () a1

jumping_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
jumping_super object_ a1 = (jumping_impl (javaCast object_ :: GDPlatformMotion)) a1

jumping_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
jumping_impl this layer = do
        hoisted_N76016 <- (GDPlatformMotion.onLadder this layer)
        jpure (((Prelude.not hoisted_N76016) && ((jget ((jio (GDPlatformMotion.body this layer))).vy) < ((0 :: Double)))))


hasBodies :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasBodies object_ = jmethod object_ "hasBodies" (\() -> (hasBodies_impl (javaCast object_ :: GDPlatformMotion))) ()

hasBodies_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
hasBodies_super object_ = (hasBodies_impl (javaCast object_ :: GDPlatformMotion))

hasBodies_impl :: GDPlatformMotion -> IO (Bool)
hasBodies_impl this = do
        hoisted_N76155 <- (WeakHashMap.isEmpty ((jget (this).bodies)))
        jpure ((Prelude.not hoisted_N76155))


usesLayerBounds :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
usesLayerBounds object_ a1 = jmethod object_ "usesLayerBounds" (\() -> (usesLayerBounds_impl (javaCast object_ :: GDPlatformMotion))) () a1

usesLayerBounds_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
usesLayerBounds_super object_ a1 = (usesLayerBounds_impl (javaCast object_ :: GDPlatformMotion)) a1

usesLayerBounds_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
usesLayerBounds_impl this layer = do
        hoisted_N76209 <- (WeakHashMap.containsKey ((jget (this).bodies)) layer)
        jpure ((hoisted_N76209 && ((jget ((jio (GDPlatformMotion.body this layer))).maxSpeed) > ((0 :: Double)))))


horizontalSpeed :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
horizontalSpeed object_ a1 = jmethod object_ "horizontalSpeed" (\() -> (horizontalSpeed_impl (javaCast object_ :: GDPlatformMotion))) () a1

horizontalSpeed_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
horizontalSpeed_super object_ a1 = (horizontalSpeed_impl (javaCast object_ :: GDPlatformMotion)) a1

horizontalSpeed_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Double)
horizontalSpeed_impl this layer = do
        hoisted_N76366 <- (GDPlatformMotion.body this layer)
        jpure ((jget (hoisted_N76366).vx))


moving :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
moving object_ a1 = jmethod object_ "moving" (\() -> (moving_impl (javaCast object_ :: GDPlatformMotion))) () a1

moving_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
moving_super object_ a1 = (moving_impl (javaCast object_ :: GDPlatformMotion)) a1

moving_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
moving_impl this layer = do
        body <- (GDPlatformMotion.body this layer)
        jpure (((((jget (body).vx) /= ((0 :: Double))) || ((jget (body).vy) /= ((0 :: Double)))) || ((jget (body).move) /= 0)))


movingEvenALittle :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
movingEvenALittle object_ a1 = jmethod object_ "movingEvenALittle" (\() -> (movingEvenALittle_impl (javaCast object_ :: GDPlatformMotion))) () a1

movingEvenALittle_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Bool)
movingEvenALittle_super object_ a1 = (movingEvenALittle_impl (javaCast object_ :: GDPlatformMotion)) a1

movingEvenALittle_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Bool)
movingEvenALittle_impl this layer = do
        body <- (GDPlatformMotion.body this layer)
        jpure ((((jget (body).vx) /= ((0 :: Double))) || ((jget (body).vy) /= ((0 :: Double)))))


setMaximumSpeed :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
setMaximumSpeed object_ a1 a2 = jmethod object_ "setMaximumSpeed" (\() -> (setMaximumSpeed_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

setMaximumSpeed_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
setMaximumSpeed_super object_ a1 a2 = (setMaximumSpeed_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

setMaximumSpeed_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Double -> IO (())
setMaximumSpeed_impl this layer !value = do
        hoisted_N76876 <- (GDPlatformMotion.body this layer)
        jset (hoisted_N76876).speedLimit ((jmax (0 :: Double) (value)))
        pure ()


maximumSpeed :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
maximumSpeed object_ a1 = jmethod object_ "maximumSpeed" (\() -> (maximumSpeed_impl (javaCast object_ :: GDPlatformMotion))) () a1

maximumSpeed_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (Double)
maximumSpeed_super object_ a1 = (maximumSpeed_impl (javaCast object_ :: GDPlatformMotion)) a1

maximumSpeed_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (Double)
maximumSpeed_impl this layer = do
        body <- (GDPlatformMotion.body this layer)
        jpure ((if ((jget (body).speedLimit) >= ((0 :: Double))) then (jget (body).speedLimit) else (jget (body).maxSpeed)))


ignoreControls :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
ignoreControls object_ a1 a2 = jmethod object_ "ignoreControls" (\() -> (ignoreControls_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

ignoreControls_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
ignoreControls_super object_ a1 a2 = (ignoreControls_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

ignoreControls_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Bool -> IO (())
ignoreControls_impl this layer !ignore = do
        hoisted_N77218 <- (GDPlatformMotion.body this layer)
        jset (hoisted_N77218).ignoreControls (ignore)
        pure ()


jumpThrough :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
jumpThrough object_ a1 a2 = jmethod object_ "jumpThrough" (\() -> (jumpThrough_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

jumpThrough_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
jumpThrough_super object_ a1 a2 = (jumpThrough_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

jumpThrough_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Bool -> IO (())
jumpThrough_impl this layer !jumpThrough = do
        hoisted_N77339 <- (GDPlatformMotion.body this layer)
        jset (hoisted_N77339).jumpThrough (jumpThrough)
        pure ()


active :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
active object_ a1 a2 = jmethod object_ "active" (\() -> (active_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

active_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Bool -> IO (())
active_super object_ a1 a2 = (active_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

active_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Bool -> IO (())
active_impl this layer !active = do
        hoisted_N77460 <- (GDPlatformMotion.body this layer)
        jset (hoisted_N77460).paused ((Prelude.not active))
        pure ()


configureDive :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> IO (())
configureDive object_ a1 a2 a3 a4 = jmethod object_ "configureDive" (\() -> (configureDive_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2 a3 a4

configureDive_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> IO (())
configureDive_super object_ a1 a2 a3 a4 = (configureDive_impl (javaCast object_ :: GDPlatformMotion)) a1 a2 a3 a4

configureDive_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> IO (())
configureDive_impl this layer !speed !gravity !limit = do
        body <- (GDPlatformMotion.body this layer)
        jset (body).diveSpeed (speed)
        jset (body).diveGravity (gravity)
        jset (body).diveLimit (limit)
        pure ()


configureDash :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
configureDash object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "configureDash" (\() -> (configureDash_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2 a3 a4 a5 a6 a7

configureDash_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
configureDash_super object_ a1 a2 a3 a4 a5 a6 a7 = (configureDash_impl (javaCast object_ :: GDPlatformMotion)) a1 a2 a3 a4 a5 a6 a7

configureDash_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
configureDash_impl this layer !initial !acceleration !maximum !gravity !minimumTime !maximumTime = do
        body <- (GDPlatformMotion.body this layer)
        jset (body).dashInitial (initial)
        jset (body).dashAcceleration (acceleration)
        jset (body).dashMax (maximum)
        jset (body).dashGravity (gravity)
        jset (body).minDuration (minimumTime)
        jset (body).maxDuration (maximumTime)
        pure ()


dash :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
dash object_ a1 = jmethod object_ "dash" (\() -> (dash_impl (javaCast object_ :: GDPlatformMotion))) () a1

dash_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
dash_super object_ a1 = (dash_impl (javaCast object_ :: GDPlatformMotion)) a1

dash_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (())
dash_impl this layer = do
        hoisted_N78335 <- (GDPlatformMotion.body this layer)
        jset (hoisted_N78335).dashHeld (True)
        pure ()


dive :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
dive object_ a1 = jmethod object_ "dive" (\() -> (dive_impl (javaCast object_ :: GDPlatformMotion))) () a1

dive_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
dive_super object_ a1 = (dive_impl (javaCast object_ :: GDPlatformMotion)) a1

dive_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> IO (())
dive_impl this layer = do
        body <- (GDPlatformMotion.body this layer)
        when ((((Prelude.not (jget (body).paused)) && (Prelude.not (jget (body).grounded))) && (Prelude.not (jget (body).diving))) && ((jget (body).vy) /= ((0 :: Double)))) $ do
            jset (body).requestDive (True)
        pure ()


setJumpSustain :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
setJumpSustain object_ a1 a2 = jmethod object_ "setJumpSustain" (\() -> (setJumpSustain_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

setJumpSustain_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Double -> IO (())
setJumpSustain_super object_ a1 a2 = (setJumpSustain_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

setJumpSustain_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Double -> IO (())
setJumpSustain_impl this layer !seconds = do
        body <- (GDPlatformMotion.body this layer)
        readIORef (body).customSustain >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (body).sustainDuration ((jmax (0 :: Double) (seconds)))
        pure ()


mapControls :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> String -> String -> String -> IO (())
mapControls object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "mapControls" (\() -> (mapControls_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2 a3 a4 a5 a6

mapControls_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> String -> String -> String -> IO (())
mapControls_super object_ a1 a2 a3 a4 a5 a6 = (mapControls_impl (javaCast object_ :: GDPlatformMotion)) a1 a2 a3 a4 a5 a6

mapControls_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> String -> String -> String -> String -> String -> IO (())
mapControls_impl this layer !up !left !down !right !jump = do
        hoisted_N78952 <- (GDPlatformMotion.body this layer)
        jset (hoisted_N78952).controls ((jarrayFromList [up, left, down, right, jump]))
        pure ()


remappedControls :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Bool -> IO (())
remappedControls object_ a1 a2 a3 = jmethod object_ "remappedControls" (\() -> (remappedControls_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2 a3

remappedControls_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Bool -> IO (())
remappedControls_super object_ a1 a2 a3 = (remappedControls_impl (javaCast object_ :: GDPlatformMotion)) a1 a2 a3

remappedControls_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> Bool -> IO (())
remappedControls_impl this layer state !defaults = do
    javaCatchReturn $ do
        body <- (GDPlatformMotion.body this layer)
        when ((jlength (jget (body).controls)) == 0) $ do
            when defaults $ do
                Control.Monad.void (GDPlatformMotion.defaultControls this layer state)
            javaReturn (())
        readIORef (body).ignoreControls >>= \javaGuardValue_ -> when (javaGuardValue_ || (jget (body).paused)) $ do
            javaReturn (())
        (GDInstructionState.held state (jindex ((jget (body).controls)) (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDPlatformMotion.control this layer "Up")
        (GDInstructionState.held state (jindex ((jget (body).controls)) (1))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDPlatformMotion.control this layer "Left")
        (GDInstructionState.held state (jindex ((jget (body).controls)) (2))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDPlatformMotion.control this layer "Down")
        (GDInstructionState.held state (jindex ((jget (body).controls)) (3))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDPlatformMotion.control this layer "Right")
        assignedValue <- (GDInstructionState.held state (jindex ((jget (body).controls)) (4)))
        jset (body).jumpHeld (assignedValue)
        (GDInstructionState.justPressed state (jindex ((jget (body).controls)) (4))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDPlatformMotion.control this layer "Jump")
    pure ()


defaultControls :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> IO (())
defaultControls object_ a1 a2 = jmethod object_ "defaultControls" (\() -> (defaultControls_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

defaultControls_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> IO (())
defaultControls_super object_ a1 a2 = (defaultControls_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

defaultControls_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> IO (())
defaultControls_impl this layer state = do
    javaCatchReturn $ do
        body <- (GDPlatformMotion.body this layer)
        readIORef (body).ignoreControls >>= \javaGuardValue_ -> when (javaGuardValue_ || (jget (body).paused)) $ do
            javaReturn (())
        (ArrayList.isEmpty ((jget (this).ladders))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            (GDInstructionState.held state "Up") >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDPlatformMotion.control this layer "Up")
            (GDInstructionState.held state "Down") >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDPlatformMotion.control this layer "Down")
        (GDInstructionState.held state "Left") >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDPlatformMotion.control this layer "Left")
        (GDInstructionState.held state "Right") >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDPlatformMotion.control this layer "Right")
        hoisted_N80635 <- (GDInstructionState.held state "Space")
        jset (body).jumpHeld (((hoisted_N80635 || (jio (GDInstructionState.held state "Up"))) || (jio (GDInstructionState.held state "LShift"))))
        when (((jio (GDInstructionState.justPressed state "Space")) || (jio (GDInstructionState.justPressed state "Up"))) || (jio (GDInstructionState.justPressed state "LShift"))) $ do
            Control.Monad.void (GDPlatformMotion.control this layer "Jump")
    pure ()


touchControls :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> IO (())
touchControls object_ a1 a2 a3 a4 a5 = jmethod object_ "touchControls" (\() -> (touchControls_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2 a3 a4 a5

touchControls_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> IO (())
touchControls_super object_ a1 a2 a3 a4 a5 = (touchControls_impl (javaCast object_ :: GDPlatformMotion)) a1 a2 a3 a4 a5

touchControls_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> GDInstructionState.GDInstructionState -> String -> BasicArrayList.BasicArrayList -> BasicArrayList.BasicArrayList -> IO (())
touchControls_impl this layer state !mapper sticks buttons = do
    javaCatchReturn $ do
        body <- (GDPlatformMotion.body this layer)
        readIORef (body).paused >>= \javaGuardValue_ -> when (javaGuardValue_ || (Prelude.not (jio (GDInstructionState.enabled state layer mapper)))) $ do
            jset (body).touchJumpHeld (False)
            javaReturn (())
        Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [0 .. (jio (BasicArrayList.size sticks)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N81155 <- (BasicArrayList.get sticks i)
            stick <- jpure ((javaCast hoisted_N81155 :: GDGameLayer.GDGameLayer))
            (GDInstructionState.joystick state stick False) >>= \javaGuardValue_ -> when (javaGuardValue_ <= 0.2) $ do
                throwIO JavaContinue
            direction <- (GDInstructionState.joystick state stick True)
            angle <- jpure ((Prelude.abs direction))
            when (angle < 67.5) $ do
                Control.Monad.void (GDPlatformMotion.control this layer "Right")
            when (angle > 112.5) $ do
                Control.Monad.void (GDPlatformMotion.control this layer "Left")
            when (((Prelude.not (jio (ArrayList.isEmpty ((jget (this).ladders))))) && (angle > 22.5)) && (angle < 157.5)) $ do
                Control.Monad.void (GDPlatformMotion.control this layer (if (direction < ((0 :: Double))) then "Up" else "Down"))
            throwIO JavaBreak
        pressed <- (GDInstructionState.pressingAny state buttons)
        when (pressed && (Prelude.not (jget (body).touchJumpHeld))) $ do
            Control.Monad.void (GDPlatformMotion.control this layer "Jump")
        jset (body).touchJumpHeld (pressed)
        jset (body).jumpHeld (((jget (body).jumpHeld) || pressed))
    pure ()


control :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
control object_ a1 a2 = jmethod object_ "control" (\() -> (control_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2

control_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (())
control_super object_ a1 a2 = (control_impl (javaCast object_ :: GDPlatformMotion)) a1 a2

control_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> String -> IO (())
control_impl this layer !command = do
        body <- (GDPlatformMotion.body this layer)
        when (Prelude.map Data.Char.toLower "Jump" == Prelude.map Data.Char.toLower command) $ do
            jset (body).jump (True)
            jset (body).jumpHeld (True)
        when (Prelude.map Data.Char.toLower "Ladder" == Prelude.map Data.Char.toLower command) $ do
            jset (body).grabLadder (True)
        when (Prelude.map Data.Char.toLower "Up" == Prelude.map Data.Char.toLower command) $ do
            jset (body).climb ((Prelude.negate 1))
        when (Prelude.map Data.Char.toLower "Down" == Prelude.map Data.Char.toLower command) $ do
            jset (body).climb (1)
        when (Prelude.map Data.Char.toLower "Right" == Prelude.map Data.Char.toLower command) $ do
            jset (body).move (jint ((jget (body).move) + 1))
        when (Prelude.map Data.Char.toLower "Left" == Prelude.map Data.Char.toLower command) $ do
            jset (body).move (jint ((jget (body).move) - 1))
        pure ()


-- throws Exception
step :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
step object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDPlatformMotion))) () a1 a2 a3 a4 a5 a6 a7 a8

step_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
step_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (step_impl (javaCast object_ :: GDPlatformMotion)) a1 a2 a3 a4 a5 a6 a7 a8

step_impl :: GDPlatformMotion -> GDGameLayer.GDGameLayer -> Int64 -> Double -> Double -> Double -> Double -> Double -> Double -> IO (())
step_impl this layer !elapsed !gravity !maxFall !jump !maxSpeed !acceleration !deceleration = do
    javaCatchReturn $ do
        when ((elapsed <= ((0 :: Int64))) || (jio (GDGameLayer.isDestroyed layer))) $ do
            javaReturn (())
        body <- (GDPlatformMotion.body this layer)
        readIORef (body).customJumpSpeed >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (body).jumpSpeed (jump)
        readIORef (body).customGravity >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (body).gravity (gravity)
        readIORef (body).customMaxFall >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset (body).maxFall (maxFall)
        readIORef (body).paused >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        jset (body).maxSpeed (maxSpeed)
        limit <- (GDPlatformMotion.maximumSpeed this layer)
        seconds <- jpure ((((Prelude.fromIntegral (jmin (elapsed) (100)))) / 1000.0))
        readIORef (body).remainingMillis >>= \javaGuardValue_ -> when (javaGuardValue_ > ((0 :: Int64))) $ do
            jset (body).remainingMillis ((jmax (0) ((jget (body).remainingMillis) - elapsed)))
        hoisted_N83495 <- (ArrayList.isEmpty ((jget (this).ladders)))
        ladder <- jpure (((((Prelude.not hoisted_N83495) && ((((jget (body).climbing) || (jget (body).grabLadder)) || ((jget (body).climb) /= 0))))) && (jio (GDPlatformMotion.nearLadder this layer))))
        jset (body).climbing ((ladder && (((Prelude.not (jget (body).jump)) || ((jget (body).climb) /= 0)))))
        jset (body).grabLadder (False)
        readIORef (body).climbing >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            jset (body).jump (False)
            jset (body).canJump (True)
            jset (body).sustainLeft ((0 :: Double))
        takingOff <- jpure (((((jget (body).canJump) || ((jget (body).remainingMillis) > ((0 :: Int64))))) && (jget (body).jump)))
        when takingOff $ do
            jset (body).remainingMillis ((0 :: Int64))
            jset (body).vy ((Prelude.negate (jget (body).jumpSpeed)))
            readIORef (body).evaluator >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                jset (body).flightTime ((0 :: Double))
                jset (body).flightSpeed ((jget (body).jumpSpeed))
                jset (body).flightSustain ((jget (body).sustainDuration))
            jset (body).sustainLeft ((jget (body).sustainDuration))
            jset (body).canJump (False)
        jset (body).jump (False)
        when ((Prelude.not (jget (body).dashing)) && ((jget (body).move) /= 0)) $ do
            jset (body).facing ((if ((jget (body).move) < 0) then (Prelude.negate 1) else 1))
        when (((jget (body).dashHeld) && (jget (body).dashReady)) && ((jget (body).maxDuration) > ((0 :: Double)))) $ do
            jset (body).dashReady (False)
            jset (body).dashing (True)
            jset (body).dashTime ((0 :: Double))
            jset (body).vx ((((Prelude.fromIntegral (jget (body).facing))) * (jget (body).dashInitial)))
            jset (body).vy ((0 :: Double))
            jset (body).remainderY ((0 :: Double))
        readIORef (body).dashing >>= \javaGuardValue_ -> when (javaGuardValue_ && ((((jget (body).requestDive) || ((jget (body).dashTime) >= (jget (body).maxDuration))) || (((Prelude.not (jget (body).dashHeld)) && ((jget (body).dashTime) >= (jget (body).minDuration))))))) $ do
            jset (body).dashing (False)
        when (((Prelude.not (jget (body).dashHeld)) && (jget (body).grounded)) && (Prelude.not (jget (body).dashing))) $ do
            jset (body).dashReady (True)
        jset (body).dashHeld (False)
        readIORef (body).dashing >>= \javaGuardValue_ -> if javaGuardValue_ then do
            jset (body).dashTime (((jget (body).dashTime) + seconds))
            hoisted_N85871 <- jpure ((jget (body).facing))
            hoisted_N85911 <- jpure ((jget (body).dashMax))
            jset (body).vx ((((Prelude.fromIntegral hoisted_N85871)) * (jmin (hoisted_N85911) ((Prelude.abs (jget (body).vx)) + ((jget (body).dashAcceleration) * seconds)))))
        else readIORef (body).move >>= \javaGuardValue_ -> if (javaGuardValue_ /= 0) then do
            hoisted_N85682 <- jpure ((jget (body).vx))
            jset (body).vx ((jmax (Prelude.negate limit) (jmin (limit) (hoisted_N85682 + ((((jf2d (jsignum (Prelude.fromIntegral (jget (body).move))))) * acceleration) * seconds)))))
        else do
            hoisted_N85460 <- jpure ((jget (body).vx))
            jset (body).vx (((jsignum (hoisted_N85460)) * (jmax (0 :: Double) ((Prelude.abs (jget (body).vx)) - (deceleration * seconds)))))
        jset (body).move (0)
        readIORef (body).requestDive >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jget (body).diveLimit) > ((0 :: Double)))) $ do
            jset (body).diving (True)
            jset (body).remainingMillis ((0 :: Int64))
            jset (body).canJump (False)
            jset (body).vy ((jget (body).diveSpeed))
            jset (body).remainderY ((0 :: Double))
        jset (body).requestDive (False)
        when ((Prelude.not (jget (body).jumpHeld)) && (jget (body).evaluator)) $ do
            jset (body).flightSustain ((jmin (jget (body).flightTime) (jget (body).flightSustain)))
        when ((((Prelude.not (jget (body).jumpHeld)) || ((jget (body).vy) >= ((0 :: Double)))) || (jget (body).dashing)) || (jget (body).diving)) $ do
            jset (body).sustainLeft ((0 :: Double))
        jset (body).jumpHeld (False)
        sustained <- jpure ((jmin (seconds) (jget (body).sustainLeft)))
        jset (body).sustainLeft (((jget (body).sustainLeft) - sustained))
        jset (body).remainderX (((jget (body).remainderX) + ((jget (body).vx) * seconds)))
        if (((((jget (body).evaluator) && ((jget (body).flightSpeed) > ((0 :: Double)))) && (Prelude.not (jget (body).diving))) && (Prelude.not (jget (body).dashing))) && (Prelude.not (jget (body).climbing))) then do
            before <- (GDPlatformerTrajectory.jumpY (jget (body).flightTime) (jget (body).flightSustain) (jget (body).flightSpeed) (jget (body).gravity) (jget (body).maxFall))
            jset (body).flightTime (((jget (body).flightTime) + seconds))
            after <- (GDPlatformerTrajectory.jumpY (jget (body).flightTime) (jget (body).flightSustain) (jget (body).flightSpeed) (jget (body).gravity) (jget (body).maxFall))
            jset (body).vy ((((after - before)) / seconds))
            jset (body).remainderY (((jget (body).remainderY) + (after - before)))
        else do
            jset (body).flightSpeed ((0 :: Double))
            hoisted_N87114 <- jpure ((jget (body).diving))
            jset (body).vy ((if hoisted_N87114 then (jmin (jget (body).diveLimit) ((jget (body).vy) + ((jget (body).diveGravity) * seconds))) else (jmin (jget (body).maxFall) ((jget (body).vy) + (((if (jget (body).dashing) then (jget (body).dashGravity) else (jget (body).gravity))) * ((seconds - sustained)))))))
            readIORef (body).climbing >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                jset (body).vy ((((Prelude.fromIntegral (jget (body).climb))) * limit))
            jset (body).remainderY (((jget (body).remainderY) + ((jget (body).vy) * seconds)))
        jset (body).climb (0)
        dx <- jpure ((jd2i (jget (body).remainderX)))
        dy <- jpure ((jd2i (jget (body).remainderY)))
        jset (body).remainderX (((jget (body).remainderX) - (Prelude.fromIntegral dx)))
        jset (body).remainderY (((jget (body).remainderY) - (Prelude.fromIntegral dy)))
        hoisted_N88326 <- (GDGameLayer.getXP layer)
        x <- jpure ((jint (hoisted_N88326 + dx)))
        hoisted_N88383 <- (GDGameLayer.getYP layer)
        y <- newIORef =<< jpure ((jint (hoisted_N88383 + dy)) :: Int)
        hoisted_N88447 <- (GDGameLayer.getY2 layer)
        hoisted_N88466 <- (GDGameLayer.getYP layer)
        height <- jpure ((jint (hoisted_N88447 - hoisted_N88466)))
        wasGrounded <- jpure ((jget (body).grounded))
        jset (body).grounded (False)
        jpure ((jget (this).surfaces)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: BasicArrayList.BasicArrayList) >>= \platforms -> javaIteration (pure ()) $ do
            hoisted_N88609 <- (IdentityHashMap.getOrDefault ((jget (this).bounds)) (jget platforms) (GDPlatformMotion.wHOLE_OBJECT))
            fixed <- jpure ((javaCast hoisted_N88609 :: JavaArray (Int)))
            forM_ [0 .. (jio (BasicArrayList.size ((jget platforms)))) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N88719 <- (BasicArrayList.get ((jget platforms)) i)
                platform <- jpure ((javaCast hoisted_N88719 :: GDGameLayer.GDGameLayer))
                when ((platform == layer) || (jio (GDGameLayer.isDestroyed platform))) $ do
                    throwIO JavaContinue
                field <- jpure (((jget (platform).field) /= GDMarchingField.eMPTY))
                grid <- jpure (((jget (platform).grid) /= GDMutableGrid.eMPTY))
                rectangles <- jpure ((if field then (jio (GDMarchingField.hitboxes ((jget (platform).field)))) else (if grid then (jget ((jget (platform).grid)).bounds) else fixed)))
                whole <- jpure (((jlength rectangles) == 0))
                when (((field || grid)) && whole) $ do
                    throwIO JavaContinue
                forM_ [0, 0 + (4) .. (jmax (4) (jlength rectangles)) - 1] $ \r -> javaIteration (pure ()) $ do
                    left <- jpure ((jint (((if field then 0 else (jio (GDGameLayer.getXP platform)))) + ((if whole then 0 else (jindex rectangles (r)))))))
                    right <- jpure ((if whole then (jio (GDGameLayer.getX2 platform)) else (jint (left + (jindex rectangles ((jint (r + 2))))))))
                    when ((x >= right) || ((jint ((jio (GDGameLayer.getX2 layer)) + dx)) <= left)) $ do
                        throwIO JavaContinue
                    top <- jpure ((jint (((if field then 0 else (jio (GDGameLayer.getYP platform)))) + ((if whole then 0 else (jindex rectangles ((jint (r + 1)))))))))
                    bottom <- jpure ((if whole then (jio (GDGameLayer.getY2 platform)) else (jint (top + (jindex rectangles ((jint (r + 3))))))))
                    hoisted_N89867 <- jpure ((jget (body).initialStep))
                    footAtTop <- jpure (((hoisted_N89867 && (jget (body).footOrigin)) && ((jio (GDGameLayer.getYP layer)) == top)))
                    hoisted_N89999 <- jpure ((jget (body).initialStep))
                    startsOnFloor <- jpure ((((((hoisted_N89999 || grid)) && (Prelude.not (jget ((jio (GDPlatformMotion.body this platform))).jumpThrough))) && ((footAtTop || ((jint ((jio (GDGameLayer.getYP layer)) + (jidiv height 2))) <= top)))) && ((jio (GDGameLayer.getY2 layer)) > top)))
                    if ((((jget (body).vy) >= ((0 :: Double))) && ((((jio (GDGameLayer.getY2 layer)) <= top) || startsOnFloor))) && ((jint ((jget y) + height)) >= top)) then do
                        jset y ((jint (top - height)))
                        jset (body).flightSpeed ((0 :: Double))
                        jset (body).grounded (True)
                        jset (body).diving (False)
                        jset (body).canJump (True)
                        jset (body).vy ((0 :: Double))
                        jset (body).remainderY ((0 :: Double))
                    else when ((((Prelude.not (jget ((jio (GDPlatformMotion.body this platform))).jumpThrough)) && ((jget (body).vy) < ((0 :: Double)))) && ((jio (GDGameLayer.getYP layer)) >= bottom)) && ((jget y) <= bottom)) $ do
                        jset y (bottom)
                        jset (body).flightSpeed ((0 :: Double))
                        jset (body).vy ((0 :: Double))
                        jset (body).remainderY ((0 :: Double))
        readIORef (body).grounded >>= \javaGuardValue_ -> if javaGuardValue_ then do
            jset (body).remainingMillis ((0 :: Int64))
        else when ((wasGrounded && (Prelude.not takingOff)) && ((jget (body).graceMillis) >= ((0 :: Int64)))) $ do
            jset (body).canJump (False)
            jset (body).remainingMillis ((jget (body).graceMillis))
        jset (body).initialStep (False)
        hoisted_N91480 <- (GDGameLayer.getZP layer)
        Control.Monad.void (GDGameLayer.setPosition layer x (jget y) (hoisted_N91480))
        Control.Monad.void (GDGameLayer.updateGDObject layer (elapsed))
    pure ()

-- Java nested class GDPlatformMotionBody: move it to its own module GDPlatformMotionBody

