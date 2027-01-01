{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.resource
module GDResourceFactory where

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
import qualified GDResource -- same package or java.lang
import qualified GDBitmapFontResource -- same package or java.lang
import qualified GDJsonResource -- same package or java.lang
import qualified GDVideoResource -- same package or java.lang
import qualified GDFontResource -- same package or java.lang
import qualified GDAudioResource -- same package or java.lang
import qualified GDImageResource -- same package or java.lang
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDResourceFactory = GDResourceFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , kIND :: IORef (String)
    , iMAGE :: IORef (String)
    , aUDIO :: IORef (String)
    , aTLAS :: IORef (String)
    , sPINE :: IORef (String)
    , mODEL_3D :: IORef (String)
    , fONT :: IORef (String)
    , vIDEO :: IORef (String)
    , jSON :: IORef (String)
    , bITMAP_FONT :: IORef (String)
    , tILE_MAP :: IORef (String)
    , tILE_SET :: IORef (String)
    }

instance JavaNull GDResourceFactory where
    javaNull = javaNullRecord "GDResourceFactory"

instance JavaEquals GDResourceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDResourceFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDResourceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.resource.GDResourceFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GDResourceFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "kIND" GDResourceFactory a where
    jfieldOf object = object.kIND

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iMAGE" GDResourceFactory a where
    jfieldOf object = object.iMAGE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aUDIO" GDResourceFactory a where
    jfieldOf object = object.aUDIO

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aTLAS" GDResourceFactory a where
    jfieldOf object = object.aTLAS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sPINE" GDResourceFactory a where
    jfieldOf object = object.sPINE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mODEL_3D" GDResourceFactory a where
    jfieldOf object = object.mODEL_3D

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fONT" GDResourceFactory a where
    jfieldOf object = object.fONT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vIDEO" GDResourceFactory a where
    jfieldOf object = object.vIDEO

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jSON" GDResourceFactory a where
    jfieldOf object = object.jSON

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bITMAP_FONT" GDResourceFactory a where
    jfieldOf object = object.bITMAP_FONT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tILE_MAP" GDResourceFactory a where
    jfieldOf object = object.tILE_MAP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tILE_SET" GDResourceFactory a where
    jfieldOf object = object.tILE_SET

instance_ :: GDResourceFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDResourceFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    kIND <- newIORef ""
    iMAGE <- newIORef ""
    aUDIO <- newIORef ""
    aTLAS <- newIORef ""
    sPINE <- newIORef ""
    mODEL_3D <- newIORef ""
    fONT <- newIORef ""
    vIDEO <- newIORef ""
    jSON <- newIORef ""
    bITMAP_FONT <- newIORef ""
    tILE_MAP <- newIORef ""
    tILE_SET <- newIORef ""
    let this = GDResourceFactory header_ logUtil kIND iMAGE aUDIO aTLAS sPINE mODEL_3D fONT vIDEO jSON bITMAP_FONT tILE_MAP tILE_SET
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -> get_impl this)
    jregisterMethod header_ "create" (\() -> create_impl this)
    pure this

initFields_ :: GDResourceFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.kIND ("kind")
    jset this.iMAGE ("image")
    jset this.aUDIO ("audio")
    jset this.aTLAS ("atlas")
    jset this.sPINE ("spine")
    jset this.mODEL_3D ("model3D")
    jset this.fONT ("font")
    jset this.vIDEO ("video")
    jset this.jSON ("json")
    jset this.bITMAP_FONT ("bitmapFont")
    jset this.tILE_MAP ("tilemap")
    jset this.tILE_SET ("tileset")
    pure ()

new_ :: IO GDResourceFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDResourceFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDResourceFactory)
getInstance = do
        jpure (GDResourceFactory.instance_)


get :: (JavaObjectClass this_) => this_ -> String -> IO (String)
get object_ a1 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: GDResourceFactory))) () a1

get_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
get_super object_ a1 = (get_impl (javaCast object_ :: GDResourceFactory)) a1

get_impl :: GDResourceFactory -> String -> IO (String)
get_impl this !kind = do
    javaCatchReturn $ do
        when ((jget (this).aTLAS) == kind) $ do
            javaReturn ((jget (this).aTLAS))
        when ((jget (this).sPINE) == kind) $ do
            javaReturn ((jget (this).sPINE))
        when ((jget (this).mODEL_3D) == kind) $ do
            javaReturn ((jget (this).mODEL_3D))
        if ((Prelude.fromEnum (Prelude.compare kind (jget (this).iMAGE)) - 1) == 0) then do
            javaReturn ((jget (this).iMAGE))
        else if ((Prelude.fromEnum (Prelude.compare kind (jget (this).aUDIO)) - 1) == 0) then do
            javaReturn ((jget (this).aUDIO))
        else if ((Prelude.fromEnum (Prelude.compare kind (jget (this).fONT)) - 1) == 0) then do
            javaReturn ((jget (this).fONT))
        else if ((Prelude.fromEnum (Prelude.compare kind (jget (this).vIDEO)) - 1) == 0) then do
            javaReturn ((jget (this).vIDEO))
        else if ((Prelude.fromEnum (Prelude.compare kind (jget (this).jSON)) - 1) == 0) then do
            javaReturn ((jget (this).jSON))
        else if ((Prelude.fromEnum (Prelude.compare kind (jget (this).tILE_MAP)) - 1) == 0) then do
            javaReturn ((jget (this).tILE_MAP))
        else if ((Prelude.fromEnum (Prelude.compare kind (jget (this).tILE_SET)) - 1) == 0) then do
            javaReturn ((jget (this).tILE_SET))
        else if ((Prelude.fromEnum (Prelude.compare kind (jget (this).bITMAP_FONT)) - 1) == 0) then do
            javaReturn ((jget (this).bITMAP_FONT))
        else do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) kind this (jget (commonStrings).cONSTRUCTOR))
            javaThrow ((JavaException "RuntimeException" kind))


create :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> IO (GDResource.GDResource)
create object_ a1 = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: GDResourceFactory))) () a1

create_super :: (JavaObjectClass this_) => this_ -> JSONObject.JSONObject -> IO (GDResource.GDResource)
create_super object_ a1 = (create_impl (javaCast object_ :: GDResourceFactory)) a1

create_impl :: GDResourceFactory -> JSONObject.JSONObject -> IO (GDResource.GDResource)
create_impl this jsonObject = do
    javaCatchReturn $ do
        hoisted_N67236 <- (JSONObject.getString jsonObject (jget (this).kIND))
        kind <- (GDResourceFactory.get this (hoisted_N67236))
        when (((kind == (jget (this).aTLAS)) || (kind == (jget (this).sPINE))) || (kind == (jget (this).mODEL_3D))) $ do
            javaReturn =<< (GDResource.new_2 kind jsonObject)
        if (kind == (jget (this).iMAGE)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDResource.GDResource) (GDImageResource.new_2 kind jsonObject))
        else if (kind == (jget (this).aUDIO)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDResource.GDResource) (GDAudioResource.new_2 kind jsonObject))
        else if (kind == (jget (this).fONT)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDResource.GDResource) (GDFontResource.new_2 kind jsonObject))
        else if (kind == (jget (this).vIDEO)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDResource.GDResource) (GDVideoResource.new_2 kind jsonObject))
        else if (kind == (jget (this).jSON)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDResource.GDResource) (GDJsonResource.new_2 kind jsonObject))
        else if (kind == (jget (this).tILE_MAP)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDResource.GDResource) (GDJsonResource.new_2 kind jsonObject))
        else if (kind == (jget (this).tILE_SET)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDResource.GDResource) (GDJsonResource.new_2 kind jsonObject))
        else if (kind == (jget (this).bITMAP_FONT)) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: GDResource.GDResource) (GDBitmapFontResource.new_2 kind jsonObject))
        else do
            javaThrow ((JavaException "RuntimeException" kind))


