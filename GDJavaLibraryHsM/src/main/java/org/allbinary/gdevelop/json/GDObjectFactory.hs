{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDObjectFactory where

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
import qualified GDProjectStrings -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified GDParticleSystemParticleEmitterObject -- org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject
import qualified GDSpriteObject -- org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject
import qualified GDTileMapObject -- org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDObjectFactory = GDObjectFactory
    { header_ :: JavaHeader
    , sPRITE :: IORef (String)
    , tILE_MAP :: IORef (String)
    , pARTICLE_SYSTEM_PARTICLE_EMITTER :: IORef (String)
    }

instance JavaNull GDObjectFactory where
    javaNull = javaNullRecord "GDObjectFactory"

instance JavaEquals GDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDObjectFactory"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sPRITE" GDObjectFactory a where
    jfieldOf object = object.sPRITE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tILE_MAP" GDObjectFactory a where
    jfieldOf object = object.tILE_MAP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pARTICLE_SYSTEM_PARTICLE_EMITTER" GDObjectFactory a where
    jfieldOf object = object.pARTICLE_SYSTEM_PARTICLE_EMITTER

instance_ :: GDObjectFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDObjectFactory
newRecord_ = do
    header_ <- newJavaHeader
    sPRITE <- newIORef ""
    tILE_MAP <- newIORef ""
    pARTICLE_SYSTEM_PARTICLE_EMITTER <- newIORef ""
    let this = GDObjectFactory header_ sPRITE tILE_MAP pARTICLE_SYSTEM_PARTICLE_EMITTER
    jregisterLevel header_ this
    jregisterMethod header_ "create" (\() -> create_impl this)
    pure this

initFields_ :: GDObjectFactory -> IO ()
initFields_ this = do
    jset this.sPRITE ("Sprite")
    jset this.tILE_MAP ("TileMap::TileMap")
    jset this.pARTICLE_SYSTEM_PARTICLE_EMITTER ("ParticleSystem::ParticleEmitter")
    pure ()

new_ :: IO GDObjectFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDObjectFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDObjectFactory)
getInstance = do
        jpure (GDObjectFactory.instance_)


create :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> IO (GDObject.GDObject)
create object_ a1 = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: GDObjectFactory))) () a1

create_super :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> IO (GDObject.GDObject)
create_super object_ a1 = (create_impl (javaCast object_ :: GDObjectFactory)) a1

create_impl :: GDObjectFactory -> JSONObject.JSONObject -> IO (GDObject.GDObject)
create_impl this jsonObject = do
    javaCatchReturn $ do
        gdProjectStrings <- (GDProjectStrings.getInstance)
        type_ <- (JSONObject.getString jsonObject (jget (gdProjectStrings).tYPE))
        if ((Prelude.fromEnum (Prelude.compare type_ (jget (this).sPRITE)) - 1) == 0) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDObject.GDObject) (GDSpriteObject.new_2 (jget (this).sPRITE) jsonObject))
        else if ((Prelude.fromEnum (Prelude.compare type_ (jget (this).pARTICLE_SYSTEM_PARTICLE_EMITTER)) - 1) == 0) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDObject.GDObject) (GDParticleSystemParticleEmitterObject.new_2 (jget (this).pARTICLE_SYSTEM_PARTICLE_EMITTER) jsonObject))
        else if ((Prelude.fromEnum (Prelude.compare type_ (jget (this).tILE_MAP)) - 1) == 0) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDObject.GDObject) (GDTileMapObject.new_2 (jget (this).tILE_MAP) jsonObject))
        else do
            javaReturn =<< (GDObject.new_2 type_ jsonObject)


