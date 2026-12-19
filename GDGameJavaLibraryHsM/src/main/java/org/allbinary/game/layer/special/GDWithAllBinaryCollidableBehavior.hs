{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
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
-- package org.allbinary.game.layer.special
module GDWithAllBinaryCollidableBehavior (module GDWithAllBinaryCollidableBehavior, module CollidableBaseBehavior) where

import CollidableBaseBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, isCollision, isCollision_super, isCollision_impl, collide, collide_super, collide_impl, isCollisionInterface, isCollisionInterface_super, isCollisionInterface_impl, collideInterface, collideInterface_super, collideInterface_impl, toString, toString_super, toString_impl, conditionWIthGroupActions, iS_COLLISION)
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
import qualified GDConditionWithGroupActions -- same package or java.lang
import qualified CollidableDestroyableDamageableLayer -- same package or java.lang
import qualified TempGameLayerUtil -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified CollidableBaseBehavior -- org.allbinary.game.collision.CollidableBaseBehavior
import qualified CollidableInterfaceCompositeInterface -- org.allbinary.game.collision.CollidableInterfaceCompositeInterface
import qualified Group -- org.allbinary.game.identification.Group
import qualified GroupInterface -- org.allbinary.game.identification.GroupInterface
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified ForcedLogUtil -- org.allbinary.logic.communication.log.ForcedLogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil

default (Int, Int64, Double)

data GDWithAllBinaryCollidableBehavior = GDWithAllBinaryCollidableBehavior
    { header_ :: JavaHeader
    , base :: CollidableBaseBehavior.CollidableBaseBehavior
    , conditionWIthGroupActions :: IORef (GDConditionWithGroupActions.GDConditionWithGroupActions)
    , iS_COLLISION :: IORef (String)
    }

instance JavaNull GDWithAllBinaryCollidableBehavior where
    javaNull = javaNullRecord "GDWithAllBinaryCollidableBehavior"

instance JavaEquals GDWithAllBinaryCollidableBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDWithAllBinaryCollidableBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDWithAllBinaryCollidableBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.special.GDWithAllBinaryCollidableBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CollidableBaseBehavior.CollidableBaseBehavior) a => JavaFieldOf.JFieldOf n GDWithAllBinaryCollidableBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDConditionWithGroupActions.GDConditionWithGroupActions)) => JavaFieldOf.JFieldOf "conditionWIthGroupActions" GDWithAllBinaryCollidableBehavior a where
    jfieldOf object = object.conditionWIthGroupActions

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iS_COLLISION" GDWithAllBinaryCollidableBehavior a where
    jfieldOf object = object.iS_COLLISION

newRecord_ :: IO GDWithAllBinaryCollidableBehavior
newRecord_ = do
    base <- CollidableBaseBehavior.newRecord_
    let header_ = base.header_
    conditionWIthGroupActions <- newIORef javaNull
    iS_COLLISION <- newIORef ""
    let this = GDWithAllBinaryCollidableBehavior header_ base conditionWIthGroupActions iS_COLLISION
    jregisterLevel header_ this
    jregisterMethod header_ "isCollision" (\() -> isCollision_impl this)
    jregisterMethod header_ "collide" (\() -> collide_impl this)
    jregisterMethod header_ "isCollisionInterface" (\() -> isCollisionInterface_impl this)
    jregisterMethod header_ "collideInterface" (\() -> collideInterface_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: GDWithAllBinaryCollidableBehavior -> IO ()
initFields_ this = do
    jset this.iS_COLLISION ("isCollision")
    pure ()

new_2 :: GDConditionWithGroupActions.GDConditionWithGroupActions -> Bool -> IO GDWithAllBinaryCollidableBehavior
new_2 collidableBehavior collidable = do
    this <- newRecord_
    init_2 this collidableBehavior collidable
    pure this

init_2 :: GDWithAllBinaryCollidableBehavior -> GDConditionWithGroupActions.GDConditionWithGroupActions -> Bool -> IO ()
init_2 this collidableBehavior collidable = do
        CollidableBaseBehavior.init_1 this.base (collidable)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).conditionWIthGroupActions (collidableBehavior)
        pure ()


isCollision :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (Bool)
isCollision object_ a1 a2 = jmethod object_ "isCollision" (\() -> (isCollision_impl (javaCast object_ :: GDWithAllBinaryCollidableBehavior))) () a1 a2

isCollision_super :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (Bool)
isCollision_super object_ a1 a2 = (isCollision_impl (javaCast object_ :: GDWithAllBinaryCollidableBehavior)) a1 a2

isCollision_impl :: GDWithAllBinaryCollidableBehavior -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (Bool)
isCollision_impl this ownerLayer collisionLayer = do
    javaCatchReturn $ do
        gdWithAllBinaryCollidableBehavior <- jpure (((javaCast (jio (CollidableCompositeLayer.getCollidableInferface collisionLayer)) :: GDWithAllBinaryCollidableBehavior)))
        (BasicArrayList.size ((jget ((jget (gdWithAllBinaryCollidableBehavior).conditionWIthGroupActions)).groupWithActionsList))) >>= \javaGuardValue_ -> if (javaGuardValue_ > 0) then do
            when ((jindex ((jio (CollidableCompositeLayer.getGroupInterface ownerLayer))) (0)) /= (jindex ((jio (CollidableCompositeLayer.getGroupInterface collisionLayer))) (0))) $ do
                when (ownerLayer /= collisionLayer) $ do
                    javaReturn =<< (CollidableBaseBehavior.isCollision_super this.base ownerLayer collisionLayer)
        else do
            pure ()
        jpure (False)


-- throws Exception
collide :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (())
collide object_ a1 a2 = jmethod object_ "collide" (\() -> (collide_impl (javaCast object_ :: GDWithAllBinaryCollidableBehavior))) () a1 a2

collide_super :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (())
collide_super object_ a1 a2 = (collide_impl (javaCast object_ :: GDWithAllBinaryCollidableBehavior)) a1 a2

collide_impl :: GDWithAllBinaryCollidableBehavior -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (())
collide_impl this ownerLayer collisionLayer = do
    javaCatchReturn $ do
        (CollidableDestroyableDamageableLayer.isDestroyed (((javaCast collisionLayer :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        (CollidableDestroyableDamageableLayer.isDestroyed (((javaCast ownerLayer :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        (BasicArrayList.size ((jget ((jget (this).conditionWIthGroupActions)).groupWithActionsList))) >>= \javaGuardValue_ -> if (javaGuardValue_ > 0) then do
            groupInterfaceArray <- (CollidableCompositeLayer.getGroupInterface collisionLayer)
            size <- jpure ((jlength groupInterfaceArray))
            indexOfGroup <- newIORef =<< jpure (0 :: Int)
            node <- newIORef =<< jpure (javaNull)
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                assignedValue <- (BasicArrayList.indexOf ((jget ((jget (this).conditionWIthGroupActions)).groupWithActionsList)) (jindex groupInterfaceArray (index)))
                jset indexOfGroup (assignedValue)
                readIORef indexOfGroup >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ do
                    jset node (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).conditionWIthGroupActions)).actionForGroupsList)) (jget indexOfGroup))) :: GDNode.GDNode)))
                    tempGameLayerUtil <- (TempGameLayerUtil.getInstance)
                    Control.Monad.void (TempGameLayerUtil.clear tempGameLayerUtil)
                    jsetIndex ((jget (tempGameLayerUtil).gameLayerArray)) (0) (ownerLayer)
                    jsetIndex ((jget (tempGameLayerUtil).gameLayerArray)) (1) (collisionLayer)
                    Control.Monad.void (TempGameLayerUtil.clear2 tempGameLayerUtil)
        else do
            pure ()
    pure ()


isCollisionInterface :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (Bool)
isCollisionInterface object_ a1 a2 = jmethod object_ "isCollisionInterface" (\() -> (isCollisionInterface_impl (javaCast object_ :: GDWithAllBinaryCollidableBehavior))) () a1 a2

isCollisionInterface_super :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (Bool)
isCollisionInterface_super object_ a1 a2 = (isCollisionInterface_impl (javaCast object_ :: GDWithAllBinaryCollidableBehavior)) a1 a2

isCollisionInterface_impl :: GDWithAllBinaryCollidableBehavior -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (Bool)
isCollisionInterface_impl this ownerLayer collidableInterfaceCompositeInterface = do
        Control.Monad.void (ForcedLogUtil.log "No Longer Used" this)
        jpure (False)


-- throws Exception
collideInterface :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (())
collideInterface object_ a1 a2 = jmethod object_ "collideInterface" (\() -> (collideInterface_impl (javaCast object_ :: GDWithAllBinaryCollidableBehavior))) () a1 a2

collideInterface_super :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (())
collideInterface_super object_ a1 a2 = (collideInterface_impl (javaCast object_ :: GDWithAllBinaryCollidableBehavior)) a1 a2

collideInterface_impl :: GDWithAllBinaryCollidableBehavior -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (())
collideInterface_impl this ownerLayer collidableInterfaceCompositeInterface = do
        Control.Monad.void (ForcedLogUtil.log "No Longer Used" this)
        pure ()


toString :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> StringMaker.StringMaker -> IO (String)
toString object_ a1 a2 a3 = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: GDWithAllBinaryCollidableBehavior))) () a1 a2 a3

toString_super :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> StringMaker.StringMaker -> IO (String)
toString_super object_ a1 a2 a3 = (toString_impl (javaCast object_ :: GDWithAllBinaryCollidableBehavior)) a1 a2 a3

toString_impl :: GDWithAllBinaryCollidableBehavior -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> StringMaker.StringMaker -> IO (String)
toString_impl this ownerLayer collisionLayer stringBuilder = do
        stringUtil <- (StringUtil.getInstance)
        size <- newIORef =<< jpure ((jlength (jio (CollidableCompositeLayer.getGroupInterface ownerLayer))) :: Int)
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (StringMaker.append stringBuilder (jio (StringUtil.toString stringUtil (jindex ((jio (CollidableCompositeLayer.getGroupInterface ownerLayer))) (index)))))
        Control.Monad.void (StringMaker.append stringBuilder " != ")
        jset size ((jlength (jio (CollidableCompositeLayer.getGroupInterface collisionLayer))))
        forM_ [0 .. (jget size) - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (StringMaker.append stringBuilder (jio (StringUtil.toString stringUtil (jindex ((jio (CollidableCompositeLayer.getGroupInterface collisionLayer))) (index)))))
        (StringMaker.toString stringBuilder)


