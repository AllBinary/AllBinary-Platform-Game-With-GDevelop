{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.game.gd.layer.resources
module AppShaderResources where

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

default (Int, Int64, Double)

data AppShaderResources = AppShaderResources
    { header_ :: JavaHeader
    , lIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER :: IORef (String)
    , lIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER :: IORef (String)
    , vERTEX_ARRAY :: IORef (JavaArray (String))
    , fRAGMENT_ARRAY :: IORef (JavaArray (String))
    }

instance JavaNull AppShaderResources where
    javaNull = javaNullRecord "AppShaderResources"

instance JavaEquals AppShaderResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AppShaderResources where
    (==) = jrecordEquals

instance JavaObjectClass AppShaderResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.gd.layer.resources.AppShaderResources"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER" AppShaderResources a where
    jfieldOf object = object.lIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER" AppShaderResources a where
    jfieldOf object = object.lIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "vERTEX_ARRAY" AppShaderResources a where
    jfieldOf object = object.vERTEX_ARRAY

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "fRAGMENT_ARRAY" AppShaderResources a where
    jfieldOf object = object.fRAGMENT_ARRAY

instance_ :: AppShaderResources
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AppShaderResources
newRecord_ = do
    header_ <- newJavaHeader
    lIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER <- newIORef ""
    lIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER <- newIORef ""
    vERTEX_ARRAY <- newIORef javaNull
    fRAGMENT_ARRAY <- newIORef javaNull
    let this = AppShaderResources header_ lIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER lIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER vERTEX_ARRAY fRAGMENT_ARRAY
    jregisterLevel header_ this
    jregisterMethod header_ "getVertexShader" (\() -> getVertexShader_impl this)
    jregisterMethod header_ "getFragmentShader" (\() -> getFragmentShader_impl this)
    pure this

initFields_ :: AppShaderResources -> IO ()
initFields_ this = do
    jset this.lIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER ("like2_fixed_pipeline_lighting_vertex_shader_glsl")
    jset this.lIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER ("like2_fixed_pipeline_lighting_fragment_shader_glsl")
    jset this.vERTEX_ARRAY ((jarrayFromList [(jget (this).lIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER)]))
    jset this.fRAGMENT_ARRAY ((jarrayFromList [(jget (this).lIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER)]))
    pure ()

new_ :: IO AppShaderResources
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AppShaderResources -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (AppShaderResources)
getInstance = do
        jpure (AppShaderResources.instance_)


getVertexShader :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
getVertexShader object_ a1 = jmethod object_ "getVertexShader" (\() -> (getVertexShader_impl (javaCast object_ :: AppShaderResources))) () a1

getVertexShader_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
getVertexShader_super object_ a1 = (getVertexShader_impl (javaCast object_ :: AppShaderResources)) a1

getVertexShader_impl :: AppShaderResources -> Int -> IO (String)
getVertexShader_impl this shaderIndex = do
        jpure ((jindex ((jget (this).vERTEX_ARRAY)) (shaderIndex)))


getFragmentShader :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
getFragmentShader object_ a1 = jmethod object_ "getFragmentShader" (\() -> (getFragmentShader_impl (javaCast object_ :: AppShaderResources))) () a1

getFragmentShader_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
getFragmentShader_super object_ a1 = (getFragmentShader_impl (javaCast object_ :: AppShaderResources)) a1

getFragmentShader_impl :: AppShaderResources -> Int -> IO (String)
getFragmentShader_impl this shaderIndex = do
        jpure ((jindex ((jget (this).fRAGMENT_ARRAY)) (shaderIndex)))


