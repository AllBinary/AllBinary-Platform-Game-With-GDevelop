{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
module GDBehaviorMetadata where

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
import qualified GDInstructionMetadata -- same package or java.lang
import qualified GDExpressionMetadata -- same package or java.lang
import qualified StringBuilder -- same package or java.lang
import qualified GDMultipleInstructionMetadata -- same package or java.lang
import qualified GDPlatformExtension -- org.allbinary.gdevelop.extensions.GDPlatformExtension
import qualified GDProjectBehavior -- org.allbinary.gdevelop.project.GDProjectBehavior
import qualified GDProjectBehaviorsSharedData -- org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified ABHashMap -- org.allbinary.util.ABHashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data GDBehaviorMetadata = GDBehaviorMetadata
    { header_ :: JavaHeader
    , commonSeps :: IORef (CommonSeps.CommonSeps)
    , parameterFactory :: IORef (GDParameterFactory.GDParameterFactory)
    , extensionNamespace :: IORef (String)
    , aname :: IORef (String)
    , fullname :: IORef (String)
    , defaultName :: IORef (String)
    , description :: IORef (String)
    , group :: IORef (String)
    , icon24x24 :: IORef (String)
    , className :: IORef (String)
    , behavior :: IORef (GDProjectBehavior.GDProjectBehavior)
    , behaviorsSharedData :: IORef (GDProjectBehaviorsSharedData.GDProjectBehaviorsSharedData)
    , conditionInstructionMetadataList :: IORef (BasicArrayList.BasicArrayList)
    , actionInstructionMetadataList :: IORef (BasicArrayList.BasicArrayList)
    , nameToConditionInstructionMetadataMap :: IORef (ABHashMap.ABHashMap)
    , nameToActionInstructionMetadataMap :: IORef (ABHashMap.ABHashMap)
    , nameToExpressionMetadataMap :: IORef (ABHashMap.ABHashMap)
    , nameToStrExpressionMetadataMap :: IORef (ABHashMap.ABHashMap)
    }

instance JavaNull GDBehaviorMetadata where
    javaNull = javaNullRecord "GDBehaviorMetadata"

instance JavaEquals GDBehaviorMetadata where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDBehaviorMetadata where
    (==) = jrecordEquals

instance JavaObjectClass GDBehaviorMetadata where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata"

instance (a ~ (CommonSeps.CommonSeps)) => JavaFieldOf.JFieldOf "commonSeps" GDBehaviorMetadata a where
    jfieldOf object = object.commonSeps

instance (a ~ (GDParameterFactory.GDParameterFactory)) => JavaFieldOf.JFieldOf "parameterFactory" GDBehaviorMetadata a where
    jfieldOf object = object.parameterFactory

instance (a ~ (String)) => JavaFieldOf.JFieldOf "extensionNamespace" GDBehaviorMetadata a where
    jfieldOf object = object.extensionNamespace

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aname" GDBehaviorMetadata a where
    jfieldOf object = object.aname

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fullname" GDBehaviorMetadata a where
    jfieldOf object = object.fullname

instance (a ~ (String)) => JavaFieldOf.JFieldOf "defaultName" GDBehaviorMetadata a where
    jfieldOf object = object.defaultName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "description" GDBehaviorMetadata a where
    jfieldOf object = object.description

instance (a ~ (String)) => JavaFieldOf.JFieldOf "group" GDBehaviorMetadata a where
    jfieldOf object = object.group

instance (a ~ (String)) => JavaFieldOf.JFieldOf "icon24x24" GDBehaviorMetadata a where
    jfieldOf object = object.icon24x24

instance (a ~ (String)) => JavaFieldOf.JFieldOf "className" GDBehaviorMetadata a where
    jfieldOf object = object.className

instance (a ~ (GDProjectBehavior.GDProjectBehavior)) => JavaFieldOf.JFieldOf "behavior" GDBehaviorMetadata a where
    jfieldOf object = object.behavior

instance (a ~ (GDProjectBehaviorsSharedData.GDProjectBehaviorsSharedData)) => JavaFieldOf.JFieldOf "behaviorsSharedData" GDBehaviorMetadata a where
    jfieldOf object = object.behaviorsSharedData

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "conditionInstructionMetadataList" GDBehaviorMetadata a where
    jfieldOf object = object.conditionInstructionMetadataList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "actionInstructionMetadataList" GDBehaviorMetadata a where
    jfieldOf object = object.actionInstructionMetadataList

instance (a ~ (ABHashMap.ABHashMap)) => JavaFieldOf.JFieldOf "nameToConditionInstructionMetadataMap" GDBehaviorMetadata a where
    jfieldOf object = object.nameToConditionInstructionMetadataMap

instance (a ~ (ABHashMap.ABHashMap)) => JavaFieldOf.JFieldOf "nameToActionInstructionMetadataMap" GDBehaviorMetadata a where
    jfieldOf object = object.nameToActionInstructionMetadataMap

instance (a ~ (ABHashMap.ABHashMap)) => JavaFieldOf.JFieldOf "nameToExpressionMetadataMap" GDBehaviorMetadata a where
    jfieldOf object = object.nameToExpressionMetadataMap

instance (a ~ (ABHashMap.ABHashMap)) => JavaFieldOf.JFieldOf "nameToStrExpressionMetadataMap" GDBehaviorMetadata a where
    jfieldOf object = object.nameToStrExpressionMetadataMap

rETURN_ :: String
rETURN_ = "Return "

cOMPARE_ :: String
cOMPARE_ = "Compare "

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDBehaviorMetadata
newRecord_ = do
    header_ <- newJavaHeader
    commonSeps <- newIORef javaNull
    parameterFactory <- newIORef javaNull
    extensionNamespace <- newIORef ""
    aname <- newIORef ""
    fullname <- newIORef ""
    defaultName <- newIORef ""
    description <- newIORef ""
    group <- newIORef ""
    icon24x24 <- newIORef ""
    className <- newIORef ""
    behavior <- newIORef javaNull
    behaviorsSharedData <- newIORef javaNull
    conditionInstructionMetadataList <- newIORef javaNull
    actionInstructionMetadataList <- newIORef javaNull
    nameToConditionInstructionMetadataMap <- newIORef javaNull
    nameToActionInstructionMetadataMap <- newIORef javaNull
    nameToExpressionMetadataMap <- newIORef javaNull
    nameToStrExpressionMetadataMap <- newIORef javaNull
    let this = GDBehaviorMetadata header_ commonSeps parameterFactory extensionNamespace aname fullname defaultName description group icon24x24 className behavior behaviorsSharedData conditionInstructionMetadataList actionInstructionMetadataList nameToConditionInstructionMetadataMap nameToActionInstructionMetadataMap nameToExpressionMetadataMap nameToStrExpressionMetadataMap
    jregisterLevel header_ this
    jregisterMethod header_ "addCondition" (\() -> addCondition_impl this)
    jregisterMethod header_ "addAction" (\() -> addAction_impl this)
    jregisterMethod header_ "addScopedCondition" (\() -> addScopedCondition_impl this)
    jregisterMethod header_ "addScopedAction" (\() -> addScopedAction_impl this)
    jregisterMethod header_ "addExpression" (\() -> addExpression_impl this)
    jregisterMethod header_ "addStrExpression" (\() -> addStrExpression_impl this)
    jregisterMethod header_ "addExpressionAndConditionAndAction" (\() -> addExpressionAndConditionAndAction_impl this)
    jregisterMethod header_ "getName" (\() -> getName_impl this)
    pure this

initFields_ :: GDBehaviorMetadata -> IO ()
initFields_ this = do
    jset this.commonSeps =<< (CommonSeps.getInstance)
    jset this.parameterFactory =<< (GDParameterFactory.getInstance)
    jset this.conditionInstructionMetadataList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.actionInstructionMetadataList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.nameToConditionInstructionMetadataMap =<< (ABHashMap.new_)
    jset this.nameToActionInstructionMetadataMap =<< (ABHashMap.new_)
    jset this.nameToExpressionMetadataMap =<< (ABHashMap.new_)
    jset this.nameToStrExpressionMetadataMap =<< (ABHashMap.new_)
    pure ()

new_10 :: String -> String -> String -> String -> String -> String -> String -> String -> GDProjectBehavior.GDProjectBehavior -> GDProjectBehaviorsSharedData.GDProjectBehaviorsSharedData -> IO GDBehaviorMetadata
new_10 extensionNamespace name fullname defaultName description group icon24x24 className behavior behaviorsSharedData = do
    this <- newRecord_
    init_10 this extensionNamespace name fullname defaultName description group icon24x24 className behavior behaviorsSharedData
    pure this

init_10 :: GDBehaviorMetadata -> String -> String -> String -> String -> String -> String -> String -> String -> GDProjectBehavior.GDProjectBehavior -> GDProjectBehaviorsSharedData.GDProjectBehaviorsSharedData -> IO ()
init_10 this extensionNamespace name fullname defaultName description group icon24x24 className behavior behaviorsSharedData = do
        initFields_ this
        jset (this).extensionNamespace (extensionNamespace)
        jset (this).aname (name)
        jset (this).fullname (fullname)
        jset (this).defaultName (defaultName)
        jset (this).description (description)
        jset (this).group (group)
        jset (this).icon24x24 (icon24x24)
        jset (this).className (className)
        jset (this).behavior (behavior)
        jset (this).behaviorsSharedData (behaviorsSharedData)
        pure ()


addCondition :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addCondition object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "addCondition" (\() -> (addCondition_impl (javaCast object_ :: GDBehaviorMetadata))) () a1 a2 a3 a4 a5 a6 a7

addCondition_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addCondition_super object_ a1 a2 a3 a4 a5 a6 a7 = (addCondition_impl (javaCast object_ :: GDBehaviorMetadata)) a1 a2 a3 a4 a5 a6 a7

addCondition_impl :: GDBehaviorMetadata -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addCondition_impl this name fullname description sentence group icon smallicon = do
        nameWithNamespace <- jpure ((if (Prelude.null (jget (this).extensionNamespace)) then name else ((jget (this).extensionNamespace) ++ name)))
        instructionMetadata <- (GDInstructionMetadata.new_8 (jget (this).extensionNamespace) nameWithNamespace fullname description sentence group icon smallicon)
        Control.Monad.void (BasicArrayList.add ((jget (this).conditionInstructionMetadataList)) instructionMetadata)
        jpure (instructionMetadata)


addAction :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addAction object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "addAction" (\() -> (addAction_impl (javaCast object_ :: GDBehaviorMetadata))) () a1 a2 a3 a4 a5 a6 a7

addAction_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addAction_super object_ a1 a2 a3 a4 a5 a6 a7 = (addAction_impl (javaCast object_ :: GDBehaviorMetadata)) a1 a2 a3 a4 a5 a6 a7

addAction_impl :: GDBehaviorMetadata -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addAction_impl this name fullname description sentence group icon smallicon = do
        nameWithNamespace <- jpure ((if (Prelude.null (jget (this).extensionNamespace)) then name else ((jget (this).extensionNamespace) ++ name)))
        instructionMetadata <- (GDInstructionMetadata.new_8 (jget (this).extensionNamespace) nameWithNamespace fullname description sentence group icon smallicon)
        Control.Monad.void (BasicArrayList.add ((jget (this).actionInstructionMetadataList)) instructionMetadata)
        jpure (instructionMetadata)


addScopedCondition :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addScopedCondition object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "addScopedCondition" (\() -> (addScopedCondition_impl (javaCast object_ :: GDBehaviorMetadata))) () a1 a2 a3 a4 a5 a6 a7

addScopedCondition_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addScopedCondition_super object_ a1 a2 a3 a4 a5 a6 a7 = (addScopedCondition_impl (javaCast object_ :: GDBehaviorMetadata)) a1 a2 a3 a4 a5 a6 a7

addScopedCondition_impl :: GDBehaviorMetadata -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addScopedCondition_impl this name fullname description sentence group icon smallicon = do
        nameWithNamespace <- (StringBuilder.toString ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.new_))) (jio (GDBehaviorMetadata.getName this))))) (jget ((jio (GDPlatformExtension.getInstance))).nAMESPACE_SEP)))) name))))
        instructionMetadata <- (GDInstructionMetadata.new_8 (jget (this).extensionNamespace) nameWithNamespace fullname description sentence group icon smallicon)
        Control.Monad.void (ABHashMap.put ((jget (this).nameToConditionInstructionMetadataMap)) nameWithNamespace instructionMetadata)
        jpure (instructionMetadata)


addScopedAction :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addScopedAction object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "addScopedAction" (\() -> (addScopedAction_impl (javaCast object_ :: GDBehaviorMetadata))) () a1 a2 a3 a4 a5 a6 a7

addScopedAction_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addScopedAction_super object_ a1 a2 a3 a4 a5 a6 a7 = (addScopedAction_impl (javaCast object_ :: GDBehaviorMetadata)) a1 a2 a3 a4 a5 a6 a7

addScopedAction_impl :: GDBehaviorMetadata -> String -> String -> String -> String -> String -> String -> String -> IO (GDInstructionMetadata.GDInstructionMetadata)
addScopedAction_impl this name fullname description sentence group icon smallicon = do
        nameWithNamespace <- (StringBuilder.toString ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.new_))) (jio (GDBehaviorMetadata.getName this))))) (jget ((jio (GDPlatformExtension.getInstance))).nAMESPACE_SEP)))) name))))
        instructionMetadata <- (GDInstructionMetadata.new_8 (jget (this).extensionNamespace) nameWithNamespace fullname description sentence group icon smallicon)
        Control.Monad.void (ABHashMap.put ((jget (this).nameToActionInstructionMetadataMap)) nameWithNamespace instructionMetadata)
        jpure (instructionMetadata)


addExpression :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> IO (GDExpressionMetadata.GDExpressionMetadata)
addExpression object_ a1 a2 a3 a4 a5 = jmethod object_ "addExpression" (\() -> (addExpression_impl (javaCast object_ :: GDBehaviorMetadata))) () a1 a2 a3 a4 a5

addExpression_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> IO (GDExpressionMetadata.GDExpressionMetadata)
addExpression_super object_ a1 a2 a3 a4 a5 = (addExpression_impl (javaCast object_ :: GDBehaviorMetadata)) a1 a2 a3 a4 a5

addExpression_impl :: GDBehaviorMetadata -> String -> String -> String -> String -> String -> IO (GDExpressionMetadata.GDExpressionMetadata)
addExpression_impl this name fullname description group smallicon = do
        expressionMetadata <- (GDExpressionMetadata.new_7 (jget ((jget (this).parameterFactory)).nUMBER) (jget (this).extensionNamespace) name fullname description group smallicon)
        Control.Monad.void (ABHashMap.put ((jget (this).nameToExpressionMetadataMap)) name expressionMetadata)
        jpure (expressionMetadata)


addStrExpression :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> IO (GDExpressionMetadata.GDExpressionMetadata)
addStrExpression object_ a1 a2 a3 a4 a5 = jmethod object_ "addStrExpression" (\() -> (addStrExpression_impl (javaCast object_ :: GDBehaviorMetadata))) () a1 a2 a3 a4 a5

addStrExpression_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> IO (GDExpressionMetadata.GDExpressionMetadata)
addStrExpression_super object_ a1 a2 a3 a4 a5 = (addStrExpression_impl (javaCast object_ :: GDBehaviorMetadata)) a1 a2 a3 a4 a5

addStrExpression_impl :: GDBehaviorMetadata -> String -> String -> String -> String -> String -> IO (GDExpressionMetadata.GDExpressionMetadata)
addStrExpression_impl this name fullname description group smallicon = do
        expressionMetadata <- (GDExpressionMetadata.new_7 (jget ((jget (this).parameterFactory)).sTRING) (jget (this).extensionNamespace) name fullname description group smallicon)
        Control.Monad.void (ABHashMap.put ((jget (this).nameToStrExpressionMetadataMap)) name expressionMetadata)
        jpure (expressionMetadata)


addExpressionAndConditionAndAction :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (GDMultipleInstructionMetadata.GDMultipleInstructionMetadata)
addExpressionAndConditionAndAction object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "addExpressionAndConditionAndAction" (\() -> (addExpressionAndConditionAndAction_impl (javaCast object_ :: GDBehaviorMetadata))) () a1 a2 a3 a4 a5 a6 a7

addExpressionAndConditionAndAction_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> String -> String -> String -> IO (GDMultipleInstructionMetadata.GDMultipleInstructionMetadata)
addExpressionAndConditionAndAction_super object_ a1 a2 a3 a4 a5 a6 a7 = (addExpressionAndConditionAndAction_impl (javaCast object_ :: GDBehaviorMetadata)) a1 a2 a3 a4 a5 a6 a7

addExpressionAndConditionAndAction_impl :: GDBehaviorMetadata -> String -> String -> String -> String -> String -> String -> String -> IO (GDMultipleInstructionMetadata.GDMultipleInstructionMetadata)
addExpressionAndConditionAndAction_impl this type_ name fullname descriptionSubject sentenceName group icon = do
        expression <- jpure ((if ((type_ == (jget ((jget (this).parameterFactory)).nUMBER))) then (jio (GDBehaviorMetadata.addExpression this name fullname (jio (StringBuilder.toString ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.new_))) (GDBehaviorMetadata.rETURN_)))) descriptionSubject))) (jget ((jget (this).commonSeps)).pERIOD)))))) group icon)) else (jio (GDBehaviorMetadata.addStrExpression this name fullname (jio (StringBuilder.toString ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.new_))) (GDBehaviorMetadata.rETURN_)))) descriptionSubject))) (jget ((jget (this).commonSeps)).pERIOD)))))) group icon))))
        conditionInstructionMetadata <- (GDBehaviorMetadata.addScopedCondition this name fullname (jio (StringBuilder.toString ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.new_))) (GDBehaviorMetadata.cOMPARE_)))) descriptionSubject))) (jget ((jget (this).commonSeps)).pERIOD)))))) sentenceName group icon icon)
        actionInstructionMetadata <- (GDBehaviorMetadata.addScopedAction this ("Set" ++ name) fullname (jio (StringBuilder.toString ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.append ((jio (StringBuilder.new_))) (GDBehaviorMetadata.cOMPARE_)))) descriptionSubject))) (jget ((jget (this).commonSeps)).pERIOD)))))) sentenceName group icon icon)
        (GDMultipleInstructionMetadata.new_3 expression conditionInstructionMetadata actionInstructionMetadata)


getName :: (JavaObjectClass this_) => this_ -> IO (String)
getName object_ = jmethod object_ "getName" (\() -> (getName_impl (javaCast object_ :: GDBehaviorMetadata))) ()

getName_super :: (JavaObjectClass this_) => this_ -> IO (String)
getName_super object_ = (getName_impl (javaCast object_ :: GDBehaviorMetadata))

getName_impl :: GDBehaviorMetadata -> IO (String)
getName_impl this = do
        jpure ((jget ((jget (this).behavior)).type_))


