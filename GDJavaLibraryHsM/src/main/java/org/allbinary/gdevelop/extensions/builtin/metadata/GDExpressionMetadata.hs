{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
module GDExpressionMetadata where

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
import qualified GDParameterFactory -- same package or java.lang
import qualified GDParameterMetadata -- same package or java.lang
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data GDExpressionMetadata = GDExpressionMetadata
    { header_ :: JavaHeader
    , stringUtil :: IORef (StringUtil.StringUtil)
    , parameterFactory :: IORef (GDParameterFactory.GDParameterFactory)
    , returnType :: IORef (String)
    , fullname :: IORef (String)
    , description :: IORef (String)
    , group :: IORef (String)
    , smallIconFilename :: IORef (String)
    , extensionNamespace :: IORef (String)
    , isPrivate :: IORef (Bool)
    , parameterMetadataList :: IORef (BasicArrayList.BasicArrayList)
    , shown :: IORef (Bool)
    , helpPath :: IORef (String)
    }

instance JavaNull GDExpressionMetadata where
    javaNull = javaNullRecord "GDExpressionMetadata"

instance JavaEquals GDExpressionMetadata where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDExpressionMetadata where
    (==) = jrecordEquals

instance JavaObjectClass GDExpressionMetadata where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata"

instance (a ~ (StringUtil.StringUtil)) => JavaFieldOf.JFieldOf "stringUtil" GDExpressionMetadata a where
    jfieldOf object = object.stringUtil

instance (a ~ (GDParameterFactory.GDParameterFactory)) => JavaFieldOf.JFieldOf "parameterFactory" GDExpressionMetadata a where
    jfieldOf object = object.parameterFactory

instance (a ~ (String)) => JavaFieldOf.JFieldOf "returnType" GDExpressionMetadata a where
    jfieldOf object = object.returnType

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fullname" GDExpressionMetadata a where
    jfieldOf object = object.fullname

instance (a ~ (String)) => JavaFieldOf.JFieldOf "description" GDExpressionMetadata a where
    jfieldOf object = object.description

instance (a ~ (String)) => JavaFieldOf.JFieldOf "group" GDExpressionMetadata a where
    jfieldOf object = object.group

instance (a ~ (String)) => JavaFieldOf.JFieldOf "smallIconFilename" GDExpressionMetadata a where
    jfieldOf object = object.smallIconFilename

instance (a ~ (String)) => JavaFieldOf.JFieldOf "extensionNamespace" GDExpressionMetadata a where
    jfieldOf object = object.extensionNamespace

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "isPrivate" GDExpressionMetadata a where
    jfieldOf object = object.isPrivate

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "parameterMetadataList" GDExpressionMetadata a where
    jfieldOf object = object.parameterMetadataList

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "shown" GDExpressionMetadata a where
    jfieldOf object = object.shown

instance (a ~ (String)) => JavaFieldOf.JFieldOf "helpPath" GDExpressionMetadata a where
    jfieldOf object = object.helpPath

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDExpressionMetadata
newRecord_ = do
    header_ <- newJavaHeader
    stringUtil <- newIORef javaNull
    parameterFactory <- newIORef javaNull
    returnType <- newIORef ""
    fullname <- newIORef ""
    description <- newIORef ""
    group <- newIORef ""
    smallIconFilename <- newIORef ""
    extensionNamespace <- newIORef ""
    isPrivate <- newIORef False
    parameterMetadataList <- newIORef javaNull
    shown <- newIORef False
    helpPath <- newIORef ""
    let this = GDExpressionMetadata header_ stringUtil parameterFactory returnType fullname description group smallIconFilename extensionNamespace isPrivate parameterMetadataList shown helpPath
    jregisterLevel header_ this
    jregisterMethod header_ "addParameter" (\() -> addParameter_impl this)
    jregisterMethod header_ "addCodeOnlyParameter" (\() -> addCodeOnlyParameter_impl this)
    jregisterMethod header_ "setHidden" (\() -> setHidden_impl this)
    pure this

initFields_ :: GDExpressionMetadata -> IO ()
initFields_ this = do
    jset this.stringUtil =<< (StringUtil.getInstance)
    jset this.parameterFactory =<< (GDParameterFactory.getInstance)
    jset this.parameterMetadataList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.helpPath ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
    pure ()

new_7 :: String -> String -> String -> String -> String -> String -> String -> IO GDExpressionMetadata
new_7 returnType extensionNamespace name fullname description group smallicon = do
    this <- newRecord_
    init_7 this returnType extensionNamespace name fullname description group smallicon
    pure this

init_7 :: GDExpressionMetadata -> String -> String -> String -> String -> String -> String -> String -> IO ()
init_7 this returnType extensionNamespace name fullname description group smallicon = do
        initFields_ this
        jset (this).returnType (returnType)
        jset (this).extensionNamespace (extensionNamespace)
        jset (this).fullname (fullname)
        jset (this).description (description)
        jset (this).group (group)
        jset (this).shown (True)
        jset (this).smallIconFilename (smallicon)
        jset (this).isPrivate (False)
        pure ()


addParameter :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Bool -> IO (GDExpressionMetadata)
addParameter object_ a1 a2 a3 a4 = jmethod object_ "addParameter" (\() -> (addParameter_impl (javaCast object_ :: GDExpressionMetadata))) () a1 a2 a3 a4

addParameter_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Bool -> IO (GDExpressionMetadata)
addParameter_super object_ a1 a2 a3 a4 = (addParameter_impl (javaCast object_ :: GDExpressionMetadata)) a1 a2 a3 a4

addParameter_impl :: GDExpressionMetadata -> String -> String -> String -> Bool -> IO (GDExpressionMetadata)
addParameter_impl this type_ description optionalObjectType parameterIsOptional = do
        supplementaryInformation <- jpure ((if (((jio (GDParameterFactory.isObject ((jget (this).parameterFactory)) type_)) || (jio (GDParameterFactory.isBehavior ((jget (this).parameterFactory)) type_)))) then ((if (Prelude.null optionalObjectType) then (jget ((jget (this).stringUtil)).eMPTY_STRING) else ((jget (this).extensionNamespace) ++ optionalObjectType))) else optionalObjectType))
        parameterMetadata <- (GDParameterMetadata.new_5 type_ supplementaryInformation parameterIsOptional description False)
        Control.Monad.void (BasicArrayList.add ((jget (this).parameterMetadataList)) parameterMetadata)
        jpure (this)


addCodeOnlyParameter :: (JavaObjectClass this_) => this_ -> String -> String -> IO (GDExpressionMetadata)
addCodeOnlyParameter object_ a1 a2 = jmethod object_ "addCodeOnlyParameter" (\() -> (addCodeOnlyParameter_impl (javaCast object_ :: GDExpressionMetadata))) () a1 a2

addCodeOnlyParameter_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (GDExpressionMetadata)
addCodeOnlyParameter_super object_ a1 a2 = (addCodeOnlyParameter_impl (javaCast object_ :: GDExpressionMetadata)) a1 a2

addCodeOnlyParameter_impl :: GDExpressionMetadata -> String -> String -> IO (GDExpressionMetadata)
addCodeOnlyParameter_impl this type_ supplementaryInformation = do
        parameterMetadata <- (GDParameterMetadata.new_5 type_ supplementaryInformation False (jget ((jget (this).stringUtil)).eMPTY_STRING) True)
        Control.Monad.void (BasicArrayList.add ((jget (this).parameterMetadataList)) parameterMetadata)
        jpure (this)


setHidden :: (JavaObjectClass this_) => this_ -> IO (GDExpressionMetadata)
setHidden object_ = jmethod object_ "setHidden" (\() -> (setHidden_impl (javaCast object_ :: GDExpressionMetadata))) ()

setHidden_super :: (JavaObjectClass this_) => this_ -> IO (GDExpressionMetadata)
setHidden_super object_ = (setHidden_impl (javaCast object_ :: GDExpressionMetadata))

setHidden_impl :: GDExpressionMetadata -> IO (GDExpressionMetadata)
setHidden_impl this = do
        jset (this).shown (False)
        jpure (this)


