{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPhysicsPool where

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
import qualified ArrayList -- java.util.ArrayList
import qualified AABB -- org.jbox2d.collision.AABB
import qualified Collision -- org.jbox2d.collision.Collision
import qualified Distance -- org.jbox2d.collision.Distance
import qualified TimeOfImpact -- org.jbox2d.collision.TimeOfImpact
import qualified Mat22 -- org.jbox2d.common.Mat22
import qualified Mat33 -- org.jbox2d.common.Mat33
import qualified Rot -- org.jbox2d.common.Rot
import qualified Vec2 -- org.jbox2d.common.Vec2
import qualified Vec3 -- org.jbox2d.common.Vec3
import qualified World -- org.jbox2d.dynamics.World
import qualified Contact -- org.jbox2d.dynamics.contacts.Contact
import qualified IDynamicStack -- org.jbox2d.pooling.IDynamicStack
import qualified IWorldPool -- org.jbox2d.pooling.IWorldPool
import qualified DefaultWorldPool -- org.jbox2d.pooling.normal.DefaultWorldPool

default (Int, Int64, Double)

-- implements IWorldPool
data GDPhysicsPool = GDPhysicsPool
    { header_ :: JavaHeader
    , pool :: IORef (DefaultWorldPool.DefaultWorldPool)
    , rotationStack :: IORef (ArrayList.ArrayList)
    , vectorStack :: IORef (ArrayList.ArrayList)
    , rotations :: IORef (Int)
    , vectors :: IORef (Int)
    }

instance JavaNull GDPhysicsPool where
    javaNull = javaNullRecord "GDPhysicsPool"

instance JavaEquals GDPhysicsPool where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPhysicsPool where
    (==) = jrecordEquals

instance JavaObjectClass GDPhysicsPool where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPhysicsPool"

instance (a ~ (DefaultWorldPool.DefaultWorldPool)) => JavaFieldOf.JFieldOf "pool" GDPhysicsPool a where
    jfieldOf object = object.pool

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "rotationStack" GDPhysicsPool a where
    jfieldOf object = object.rotationStack

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "vectorStack" GDPhysicsPool a where
    jfieldOf object = object.vectorStack

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "rotations" GDPhysicsPool a where
    jfieldOf object = object.rotations

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "vectors" GDPhysicsPool a where
    jfieldOf object = object.vectors

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPhysicsPool
newRecord_ = do
    header_ <- newJavaHeader
    pool <- newIORef javaNull
    rotationStack <- newIORef javaNull
    vectorStack <- newIORef javaNull
    rotations <- newIORef 0
    vectors <- newIORef 0
    let this = GDPhysicsPool header_ pool rotationStack vectorStack rotations vectors
    jregisterLevel header_ this
    IWorldPool.registerInterface_ header_
    jregisterMethod header_ "step" (\() -> step_impl this)
    jregisterMethod header_ "popRot" (\() -> popRot_impl this)
    jregisterMethod header_ "pushRot" (\() -> pushRot_impl this)
    jregisterMethod header_ "popVec2" (\() -> popVec2_impl this)
    jregisterMethod header_ "popVec2Array" (\() -> popVec2Array_impl this)
    jregisterMethod header_ "pushVec2" (\() -> pushVec2_impl this)
    jregisterMethod header_ "getPolyContactStack" (\() -> getPolyContactStack_impl this)
    jregisterMethod header_ "getCircleContactStack" (\() -> getCircleContactStack_impl this)
    jregisterMethod header_ "getPolyCircleContactStack" (\() -> getPolyCircleContactStack_impl this)
    jregisterMethod header_ "getEdgeCircleContactStack" (\() -> getEdgeCircleContactStack_impl this)
    jregisterMethod header_ "getEdgePolyContactStack" (\() -> getEdgePolyContactStack_impl this)
    jregisterMethod header_ "getChainCircleContactStack" (\() -> getChainCircleContactStack_impl this)
    jregisterMethod header_ "getChainPolyContactStack" (\() -> getChainPolyContactStack_impl this)
    jregisterMethod header_ "popVec3" (\() -> popVec3_impl this)
    jregisterMethod header_ "popVec3Array" (\() -> popVec3Array_impl this)
    jregisterMethod header_ "pushVec3" (\() -> pushVec3_impl this)
    jregisterMethod header_ "popMat22" (\() -> popMat22_impl this)
    jregisterMethod header_ "popMat22Array" (\() -> popMat22Array_impl this)
    jregisterMethod header_ "pushMat22" (\() -> pushMat22_impl this)
    jregisterMethod header_ "popMat33" (\() -> popMat33_impl this)
    jregisterMethod header_ "pushMat33" (\() -> pushMat33_impl this)
    jregisterMethod header_ "popAABB" (\() -> popAABB_impl this)
    jregisterMethod header_ "popAABBArray" (\() -> popAABBArray_impl this)
    jregisterMethod header_ "pushAABB" (\() -> pushAABB_impl this)
    jregisterMethod header_ "getCollision" (\() -> getCollision_impl this)
    jregisterMethod header_ "getTimeOfImpact" (\() -> getTimeOfImpact_impl this)
    jregisterMethod header_ "getDistance" (\() -> getDistance_impl this)
    jregisterMethod header_ "getFloatArray" (\() -> getFloatArray_impl this)
    jregisterMethod header_ "getIntArray" (\() -> getIntArray_impl this)
    jregisterMethod header_ "getVec2Array" (\() -> getVec2Array_impl this)
    pure this

initFields_ :: GDPhysicsPool -> IO ()
initFields_ this = do
    jset this.pool =<< (DefaultWorldPool.new_2 (World.wORLD_POOL_SIZE) (World.wORLD_POOL_CONTAINER_SIZE))
    jset this.rotationStack =<< (ArrayList.new_)
    jset this.vectorStack =<< (ArrayList.new_)
    pure ()

new_ :: IO GDPhysicsPool
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPhysicsPool -> IO ()
init_ this = do
    initFields_ this


step :: (JavaObjectClass this_) => this_ -> World.World -> Float -> Int -> Int -> IO (())
step object_ a1 a2 a3 a4 = jmethod object_ "step" (\() -> (step_impl (javaCast object_ :: GDPhysicsPool))) () a1 a2 a3 a4

step_super :: (JavaObjectClass this_) => this_ -> World.World -> Float -> Int -> Int -> IO (())
step_super object_ a1 a2 a3 a4 = (step_impl (javaCast object_ :: GDPhysicsPool)) a1 a2 a3 a4

step_impl :: GDPhysicsPool -> World.World -> Float -> Int -> Int -> IO (())
step_impl this world !seconds !velocityIterations !positionIterations = do
        startRotations <- jpure ((jget (this).rotations))
        startVectors <- jpure ((jget (this).vectors))
        Control.Monad.void (World.step world (seconds) velocityIterations positionIterations)
        readIORef (this).rotations >>= \javaGuardValue_ -> when (javaGuardValue_ > startRotations) $ do
            Control.Monad.void (GDPhysicsPool.pushRot this (jint ((jget (this).rotations) - startRotations)))
        readIORef (this).vectors >>= \javaGuardValue_ -> when (javaGuardValue_ > startVectors) $ do
            Control.Monad.void (GDPhysicsPool.pushVec2 this (jint ((jget (this).vectors) - startVectors)))
        pure ()


popRot :: (JavaObjectClass this_) => this_ -> IO (Rot.Rot)
popRot object_ = jmethod object_ "popRot" (\() -> (popRot_impl (javaCast object_ :: GDPhysicsPool))) ()

popRot_super :: (JavaObjectClass this_) => this_ -> IO (Rot.Rot)
popRot_super object_ = (popRot_impl (javaCast object_ :: GDPhysicsPool))

popRot_impl :: GDPhysicsPool -> IO (Rot.Rot)
popRot_impl this = do
        readIORef (this).rotations >>= \javaGuardValue_ -> when (javaGuardValue_ == (jio (ArrayList.size ((jget (this).rotationStack))))) $ do
            hoisted_N66790 <- (Rot.new_)
            Control.Monad.void (ArrayList.add ((jget (this).rotationStack)) (hoisted_N66790))
        hoisted_N66842 <- jpure ((jpostIncrement (this).rotations (jint . (+ 1))))
        hoisted_N66815 <- (ArrayList.get ((jget (this).rotationStack)) (hoisted_N66842))
        jpure ((javaCast hoisted_N66815 :: Rot.Rot))


pushRot :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushRot object_ a1 = jmethod object_ "pushRot" (\() -> (pushRot_impl (javaCast object_ :: GDPhysicsPool))) () a1

pushRot_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushRot_super object_ a1 = (pushRot_impl (javaCast object_ :: GDPhysicsPool)) a1

pushRot_impl :: GDPhysicsPool -> Int -> IO (())
pushRot_impl this !count = do
        when ((count < 0) || (count > (jget (this).rotations))) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Rotation pool underflow"))
        jset (this).rotations ((jint ((jget (this).rotations) - count)))
        pure ()


popVec2 :: (JavaObjectClass this_) => this_ -> IO (Vec2.Vec2)
popVec2 object_ = jmethod object_ "popVec2" (\() -> (popVec2_impl (javaCast object_ :: GDPhysicsPool))) ()

popVec2_super :: (JavaObjectClass this_) => this_ -> IO (Vec2.Vec2)
popVec2_super object_ = (popVec2_impl (javaCast object_ :: GDPhysicsPool))

popVec2_impl :: GDPhysicsPool -> IO (Vec2.Vec2)
popVec2_impl this = do
        readIORef (this).vectors >>= \javaGuardValue_ -> when (javaGuardValue_ == (jio (ArrayList.size ((jget (this).vectorStack))))) $ do
            hoisted_N67161 <- (Vec2.new_)
            Control.Monad.void (ArrayList.add ((jget (this).vectorStack)) (hoisted_N67161))
        hoisted_N67213 <- jpure ((jpostIncrement (this).vectors (jint . (+ 1))))
        hoisted_N67186 <- (ArrayList.get ((jget (this).vectorStack)) (hoisted_N67213))
        jpure ((javaCast hoisted_N67186 :: Vec2.Vec2))


popVec2Array :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Vec2.Vec2))
popVec2Array object_ a1 = jmethod object_ "popVec2Array" (\() -> (popVec2Array_impl (javaCast object_ :: GDPhysicsPool))) () a1

popVec2Array_super :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Vec2.Vec2))
popVec2Array_super object_ a1 = (popVec2Array_impl (javaCast object_ :: GDPhysicsPool)) a1

popVec2Array_impl :: GDPhysicsPool -> Int -> IO (JavaArray (Vec2.Vec2))
popVec2Array_impl this !count = do
        values <- jpure ((jnewArray (count) javaNull))
        forM_ [0 .. count - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (GDPhysicsPool.popVec2 this)
            jsetIndex values (index) (assignedValue)
        jpure (values)


pushVec2 :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushVec2 object_ a1 = jmethod object_ "pushVec2" (\() -> (pushVec2_impl (javaCast object_ :: GDPhysicsPool))) () a1

pushVec2_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushVec2_super object_ a1 = (pushVec2_impl (javaCast object_ :: GDPhysicsPool)) a1

pushVec2_impl :: GDPhysicsPool -> Int -> IO (())
pushVec2_impl this !count = do
        when ((count < 0) || (count > (jget (this).vectors))) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Vector pool underflow"))
        jset (this).vectors ((jint ((jget (this).vectors) - count)))
        pure ()


getPolyContactStack :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getPolyContactStack object_ = jmethod object_ "getPolyContactStack" (\() -> (getPolyContactStack_impl (javaCast object_ :: GDPhysicsPool))) ()

getPolyContactStack_super :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getPolyContactStack_super object_ = (getPolyContactStack_impl (javaCast object_ :: GDPhysicsPool))

getPolyContactStack_impl :: GDPhysicsPool -> IO (IDynamicStack.IDynamicStack)
getPolyContactStack_impl this = do
        (DefaultWorldPool.getPolyContactStack ((jget (this).pool)))


getCircleContactStack :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getCircleContactStack object_ = jmethod object_ "getCircleContactStack" (\() -> (getCircleContactStack_impl (javaCast object_ :: GDPhysicsPool))) ()

getCircleContactStack_super :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getCircleContactStack_super object_ = (getCircleContactStack_impl (javaCast object_ :: GDPhysicsPool))

getCircleContactStack_impl :: GDPhysicsPool -> IO (IDynamicStack.IDynamicStack)
getCircleContactStack_impl this = do
        (DefaultWorldPool.getCircleContactStack ((jget (this).pool)))


getPolyCircleContactStack :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getPolyCircleContactStack object_ = jmethod object_ "getPolyCircleContactStack" (\() -> (getPolyCircleContactStack_impl (javaCast object_ :: GDPhysicsPool))) ()

getPolyCircleContactStack_super :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getPolyCircleContactStack_super object_ = (getPolyCircleContactStack_impl (javaCast object_ :: GDPhysicsPool))

getPolyCircleContactStack_impl :: GDPhysicsPool -> IO (IDynamicStack.IDynamicStack)
getPolyCircleContactStack_impl this = do
        (DefaultWorldPool.getPolyCircleContactStack ((jget (this).pool)))


getEdgeCircleContactStack :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getEdgeCircleContactStack object_ = jmethod object_ "getEdgeCircleContactStack" (\() -> (getEdgeCircleContactStack_impl (javaCast object_ :: GDPhysicsPool))) ()

getEdgeCircleContactStack_super :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getEdgeCircleContactStack_super object_ = (getEdgeCircleContactStack_impl (javaCast object_ :: GDPhysicsPool))

getEdgeCircleContactStack_impl :: GDPhysicsPool -> IO (IDynamicStack.IDynamicStack)
getEdgeCircleContactStack_impl this = do
        (DefaultWorldPool.getEdgeCircleContactStack ((jget (this).pool)))


getEdgePolyContactStack :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getEdgePolyContactStack object_ = jmethod object_ "getEdgePolyContactStack" (\() -> (getEdgePolyContactStack_impl (javaCast object_ :: GDPhysicsPool))) ()

getEdgePolyContactStack_super :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getEdgePolyContactStack_super object_ = (getEdgePolyContactStack_impl (javaCast object_ :: GDPhysicsPool))

getEdgePolyContactStack_impl :: GDPhysicsPool -> IO (IDynamicStack.IDynamicStack)
getEdgePolyContactStack_impl this = do
        (DefaultWorldPool.getEdgePolyContactStack ((jget (this).pool)))


getChainCircleContactStack :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getChainCircleContactStack object_ = jmethod object_ "getChainCircleContactStack" (\() -> (getChainCircleContactStack_impl (javaCast object_ :: GDPhysicsPool))) ()

getChainCircleContactStack_super :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getChainCircleContactStack_super object_ = (getChainCircleContactStack_impl (javaCast object_ :: GDPhysicsPool))

getChainCircleContactStack_impl :: GDPhysicsPool -> IO (IDynamicStack.IDynamicStack)
getChainCircleContactStack_impl this = do
        (DefaultWorldPool.getChainCircleContactStack ((jget (this).pool)))


getChainPolyContactStack :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getChainPolyContactStack object_ = jmethod object_ "getChainPolyContactStack" (\() -> (getChainPolyContactStack_impl (javaCast object_ :: GDPhysicsPool))) ()

getChainPolyContactStack_super :: (JavaObjectClass this_) => this_ -> IO (IDynamicStack.IDynamicStack)
getChainPolyContactStack_super object_ = (getChainPolyContactStack_impl (javaCast object_ :: GDPhysicsPool))

getChainPolyContactStack_impl :: GDPhysicsPool -> IO (IDynamicStack.IDynamicStack)
getChainPolyContactStack_impl this = do
        (DefaultWorldPool.getChainPolyContactStack ((jget (this).pool)))


popVec3 :: (JavaObjectClass this_) => this_ -> IO (Vec3.Vec3)
popVec3 object_ = jmethod object_ "popVec3" (\() -> (popVec3_impl (javaCast object_ :: GDPhysicsPool))) ()

popVec3_super :: (JavaObjectClass this_) => this_ -> IO (Vec3.Vec3)
popVec3_super object_ = (popVec3_impl (javaCast object_ :: GDPhysicsPool))

popVec3_impl :: GDPhysicsPool -> IO (Vec3.Vec3)
popVec3_impl this = do
        (DefaultWorldPool.popVec3 ((jget (this).pool)))


popVec3Array :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Vec3.Vec3))
popVec3Array object_ a1 = jmethod object_ "popVec3Array" (\() -> (popVec3Array_impl (javaCast object_ :: GDPhysicsPool))) () a1

popVec3Array_super :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Vec3.Vec3))
popVec3Array_super object_ a1 = (popVec3Array_impl (javaCast object_ :: GDPhysicsPool)) a1

popVec3Array_impl :: GDPhysicsPool -> Int -> IO (JavaArray (Vec3.Vec3))
popVec3Array_impl this !count = do
        (DefaultWorldPool.popVec3Array ((jget (this).pool)) count)


pushVec3 :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushVec3 object_ a1 = jmethod object_ "pushVec3" (\() -> (pushVec3_impl (javaCast object_ :: GDPhysicsPool))) () a1

pushVec3_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushVec3_super object_ a1 = (pushVec3_impl (javaCast object_ :: GDPhysicsPool)) a1

pushVec3_impl :: GDPhysicsPool -> Int -> IO (())
pushVec3_impl this !count = do
        Control.Monad.void (DefaultWorldPool.pushVec3 ((jget (this).pool)) count)
        pure ()


popMat22 :: (JavaObjectClass this_) => this_ -> IO (Mat22.Mat22)
popMat22 object_ = jmethod object_ "popMat22" (\() -> (popMat22_impl (javaCast object_ :: GDPhysicsPool))) ()

popMat22_super :: (JavaObjectClass this_) => this_ -> IO (Mat22.Mat22)
popMat22_super object_ = (popMat22_impl (javaCast object_ :: GDPhysicsPool))

popMat22_impl :: GDPhysicsPool -> IO (Mat22.Mat22)
popMat22_impl this = do
        (DefaultWorldPool.popMat22 ((jget (this).pool)))


popMat22Array :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Mat22.Mat22))
popMat22Array object_ a1 = jmethod object_ "popMat22Array" (\() -> (popMat22Array_impl (javaCast object_ :: GDPhysicsPool))) () a1

popMat22Array_super :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Mat22.Mat22))
popMat22Array_super object_ a1 = (popMat22Array_impl (javaCast object_ :: GDPhysicsPool)) a1

popMat22Array_impl :: GDPhysicsPool -> Int -> IO (JavaArray (Mat22.Mat22))
popMat22Array_impl this !count = do
        (DefaultWorldPool.popMat22Array ((jget (this).pool)) count)


pushMat22 :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushMat22 object_ a1 = jmethod object_ "pushMat22" (\() -> (pushMat22_impl (javaCast object_ :: GDPhysicsPool))) () a1

pushMat22_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushMat22_super object_ a1 = (pushMat22_impl (javaCast object_ :: GDPhysicsPool)) a1

pushMat22_impl :: GDPhysicsPool -> Int -> IO (())
pushMat22_impl this !count = do
        Control.Monad.void (DefaultWorldPool.pushMat22 ((jget (this).pool)) count)
        pure ()


popMat33 :: (JavaObjectClass this_) => this_ -> IO (Mat33.Mat33)
popMat33 object_ = jmethod object_ "popMat33" (\() -> (popMat33_impl (javaCast object_ :: GDPhysicsPool))) ()

popMat33_super :: (JavaObjectClass this_) => this_ -> IO (Mat33.Mat33)
popMat33_super object_ = (popMat33_impl (javaCast object_ :: GDPhysicsPool))

popMat33_impl :: GDPhysicsPool -> IO (Mat33.Mat33)
popMat33_impl this = do
        (DefaultWorldPool.popMat33 ((jget (this).pool)))


pushMat33 :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushMat33 object_ a1 = jmethod object_ "pushMat33" (\() -> (pushMat33_impl (javaCast object_ :: GDPhysicsPool))) () a1

pushMat33_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushMat33_super object_ a1 = (pushMat33_impl (javaCast object_ :: GDPhysicsPool)) a1

pushMat33_impl :: GDPhysicsPool -> Int -> IO (())
pushMat33_impl this !count = do
        Control.Monad.void (DefaultWorldPool.pushMat33 ((jget (this).pool)) count)
        pure ()


popAABB :: (JavaObjectClass this_) => this_ -> IO (AABB.AABB)
popAABB object_ = jmethod object_ "popAABB" (\() -> (popAABB_impl (javaCast object_ :: GDPhysicsPool))) ()

popAABB_super :: (JavaObjectClass this_) => this_ -> IO (AABB.AABB)
popAABB_super object_ = (popAABB_impl (javaCast object_ :: GDPhysicsPool))

popAABB_impl :: GDPhysicsPool -> IO (AABB.AABB)
popAABB_impl this = do
        (DefaultWorldPool.popAABB ((jget (this).pool)))


popAABBArray :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (AABB.AABB))
popAABBArray object_ a1 = jmethod object_ "popAABBArray" (\() -> (popAABBArray_impl (javaCast object_ :: GDPhysicsPool))) () a1

popAABBArray_super :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (AABB.AABB))
popAABBArray_super object_ a1 = (popAABBArray_impl (javaCast object_ :: GDPhysicsPool)) a1

popAABBArray_impl :: GDPhysicsPool -> Int -> IO (JavaArray (AABB.AABB))
popAABBArray_impl this !count = do
        (DefaultWorldPool.popAABBArray ((jget (this).pool)) count)


pushAABB :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushAABB object_ a1 = jmethod object_ "pushAABB" (\() -> (pushAABB_impl (javaCast object_ :: GDPhysicsPool))) () a1

pushAABB_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
pushAABB_super object_ a1 = (pushAABB_impl (javaCast object_ :: GDPhysicsPool)) a1

pushAABB_impl :: GDPhysicsPool -> Int -> IO (())
pushAABB_impl this !count = do
        Control.Monad.void (DefaultWorldPool.pushAABB ((jget (this).pool)) count)
        pure ()


getCollision :: (JavaObjectClass this_) => this_ -> IO (Collision.Collision)
getCollision object_ = jmethod object_ "getCollision" (\() -> (getCollision_impl (javaCast object_ :: GDPhysicsPool))) ()

getCollision_super :: (JavaObjectClass this_) => this_ -> IO (Collision.Collision)
getCollision_super object_ = (getCollision_impl (javaCast object_ :: GDPhysicsPool))

getCollision_impl :: GDPhysicsPool -> IO (Collision.Collision)
getCollision_impl this = do
        (DefaultWorldPool.getCollision ((jget (this).pool)))


getTimeOfImpact :: (JavaObjectClass this_) => this_ -> IO (TimeOfImpact.TimeOfImpact)
getTimeOfImpact object_ = jmethod object_ "getTimeOfImpact" (\() -> (getTimeOfImpact_impl (javaCast object_ :: GDPhysicsPool))) ()

getTimeOfImpact_super :: (JavaObjectClass this_) => this_ -> IO (TimeOfImpact.TimeOfImpact)
getTimeOfImpact_super object_ = (getTimeOfImpact_impl (javaCast object_ :: GDPhysicsPool))

getTimeOfImpact_impl :: GDPhysicsPool -> IO (TimeOfImpact.TimeOfImpact)
getTimeOfImpact_impl this = do
        (DefaultWorldPool.getTimeOfImpact ((jget (this).pool)))


getDistance :: (JavaObjectClass this_) => this_ -> IO (Distance.Distance)
getDistance object_ = jmethod object_ "getDistance" (\() -> (getDistance_impl (javaCast object_ :: GDPhysicsPool))) ()

getDistance_super :: (JavaObjectClass this_) => this_ -> IO (Distance.Distance)
getDistance_super object_ = (getDistance_impl (javaCast object_ :: GDPhysicsPool))

getDistance_impl :: GDPhysicsPool -> IO (Distance.Distance)
getDistance_impl this = do
        (DefaultWorldPool.getDistance ((jget (this).pool)))


getFloatArray :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Float))
getFloatArray object_ a1 = jmethod object_ "getFloatArray" (\() -> (getFloatArray_impl (javaCast object_ :: GDPhysicsPool))) () a1

getFloatArray_super :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Float))
getFloatArray_super object_ a1 = (getFloatArray_impl (javaCast object_ :: GDPhysicsPool)) a1

getFloatArray_impl :: GDPhysicsPool -> Int -> IO (JavaArray (Float))
getFloatArray_impl this !count = do
        (DefaultWorldPool.getFloatArray ((jget (this).pool)) count)


getIntArray :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Int))
getIntArray object_ a1 = jmethod object_ "getIntArray" (\() -> (getIntArray_impl (javaCast object_ :: GDPhysicsPool))) () a1

getIntArray_super :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Int))
getIntArray_super object_ a1 = (getIntArray_impl (javaCast object_ :: GDPhysicsPool)) a1

getIntArray_impl :: GDPhysicsPool -> Int -> IO (JavaArray (Int))
getIntArray_impl this !count = do
        (DefaultWorldPool.getIntArray ((jget (this).pool)) count)


getVec2Array :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Vec2.Vec2))
getVec2Array object_ a1 = jmethod object_ "getVec2Array" (\() -> (getVec2Array_impl (javaCast object_ :: GDPhysicsPool))) () a1

getVec2Array_super :: (JavaObjectClass this_) => this_ -> Int -> IO (JavaArray (Vec2.Vec2))
getVec2Array_super object_ a1 = (getVec2Array_impl (javaCast object_ :: GDPhysicsPool)) a1

getVec2Array_impl :: GDPhysicsPool -> Int -> IO (JavaArray (Vec2.Vec2))
getVec2Array_impl this !count = do
        (DefaultWorldPool.getVec2Array ((jget (this).pool)) count)


