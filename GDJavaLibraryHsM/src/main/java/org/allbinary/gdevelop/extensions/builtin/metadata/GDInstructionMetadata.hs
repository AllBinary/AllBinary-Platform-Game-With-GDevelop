{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
module GDInstructionMetadata where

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
import qualified GDExtraInformation -- same package or java.lang
import qualified GDParameterMetadata -- same package or java.lang
import qualified StringBuilder -- same package or java.lang
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data GDInstructionMetadata = GDInstructionMetadata
    { header_ :: JavaHeader
    , parameterFactory :: IORef (GDParameterFactory.GDParameterFactory)
    , commonSeps :: IORef (CommonSeps.CommonSeps)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , name :: IORef (String)
    , fullname :: IORef (String)
    , description :: IORef (String)
    , sentence :: IORef (String)
    , group :: IORef (String)
    , icon :: IORef (String)
    , smallIcon :: IORef (String)
    , extensionNamespace :: IORef (String)
    , helpPath :: IORef (String)
    , canHaveSubInstructions :: IORef (Bool)
    , isPrivate :: IORef (Bool)
    , objectInstruction :: IORef (Bool)
    , behaviorInstruction :: IORef (Bool)
    , codeExtraInformation :: IORef (GDExtraInformation.GDExtraInformation)
    , parameterList :: IORef (BasicArrayList.BasicArrayList)
    , hidden :: IORef (Bool)
    , usageComplexity :: IORef (Int)
    }

instance JavaNull GDInstructionMetadata where
    javaNull = javaNullRecord "GDInstructionMetadata"

instance JavaEquals GDInstructionMetadata where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDInstructionMetadata where
    (==) = jrecordEquals

instance JavaObjectClass GDInstructionMetadata where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata"

instance (a ~ (GDParameterFactory.GDParameterFactory)) => JavaFieldOf.JFieldOf "parameterFactory" GDInstructionMetadata a where
    jfieldOf object = object.parameterFactory

instance (a ~ (CommonSeps.CommonSeps)) => JavaFieldOf.JFieldOf "commonSeps" GDInstructionMetadata a where
    jfieldOf object = object.commonSeps

instance (a ~ (StringUtil.StringUtil)) => JavaFieldOf.JFieldOf "stringUtil" GDInstructionMetadata a where
    jfieldOf object = object.stringUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDInstructionMetadata a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fullname" GDInstructionMetadata a where
    jfieldOf object = object.fullname

instance (a ~ (String)) => JavaFieldOf.JFieldOf "description" GDInstructionMetadata a where
    jfieldOf object = object.description

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sentence" GDInstructionMetadata a where
    jfieldOf object = object.sentence

instance (a ~ (String)) => JavaFieldOf.JFieldOf "group" GDInstructionMetadata a where
    jfieldOf object = object.group

instance (a ~ (String)) => JavaFieldOf.JFieldOf "icon" GDInstructionMetadata a where
    jfieldOf object = object.icon

instance (a ~ (String)) => JavaFieldOf.JFieldOf "smallIcon" GDInstructionMetadata a where
    jfieldOf object = object.smallIcon

instance (a ~ (String)) => JavaFieldOf.JFieldOf "extensionNamespace" GDInstructionMetadata a where
    jfieldOf object = object.extensionNamespace

instance (a ~ (String)) => JavaFieldOf.JFieldOf "helpPath" GDInstructionMetadata a where
    jfieldOf object = object.helpPath

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "canHaveSubInstructions" GDInstructionMetadata a where
    jfieldOf object = object.canHaveSubInstructions

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "isPrivate" GDInstructionMetadata a where
    jfieldOf object = object.isPrivate

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "objectInstruction" GDInstructionMetadata a where
    jfieldOf object = object.objectInstruction

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "behaviorInstruction" GDInstructionMetadata a where
    jfieldOf object = object.behaviorInstruction

instance (a ~ (GDExtraInformation.GDExtraInformation)) => JavaFieldOf.JFieldOf "codeExtraInformation" GDInstructionMetadata a where
    jfieldOf object = object.codeExtraInformation

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "parameterList" GDInstructionMetadata a where
    jfieldOf object = object.parameterList

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "hidden" GDInstructionMetadata a where
    jfieldOf object = object.hidden

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "usageComplexity" GDInstructionMetadata a where
    jfieldOf object = object.usageComplexity

_PARAM :: String
_PARAM = "_PARAM"

_OF_PARAM0_ :: String
_OF_PARAM0_ = " of _PARAM0_ "

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDInstructionMetadata
newRecord_ = do
    header_ <- newJavaHeader
    parameterFactory <- newIORef javaNull
    commonSeps <- newIORef javaNull
    stringUtil <- newIORef javaNull
    name <- newIORef ""
    fullname <- newIORef ""
    description <- newIORef ""
    sentence <- newIORef ""
    group <- newIORef ""
    icon <- newIORef ""
    smallIcon <- newIORef ""
    extensionNamespace <- newIORef ""
    helpPath <- newIORef ""
    canHaveSubInstructions <- newIORef False
    isPrivate <- newIORef False
    objectInstruction <- newIORef False
    behaviorInstruction <- newIORef False
    codeExtraInformation <- newIORef javaNull
    parameterList <- newIORef javaNull
    hidden <- newIORef False
    usageComplexity <- newIORef 0
    let this = GDInstructionMetadata header_ parameterFactory commonSeps stringUtil name fullname description sentence group icon smallIcon extensionNamespace helpPath canHaveSubInstructions isPrivate objectInstruction behaviorInstruction codeExtraInformation parameterList hidden usageComplexity
    jregisterLevel header_ this
    jregisterMethod header_ "addParameter" (\() -> addParameter_impl this)
    jregisterMethod header_ "addCodeOnlyParameter" (\() -> addCodeOnlyParameter_impl this)
    jregisterMethod header_ "useStandardRelationalOperatorParameters" (\() -> useStandardRelationalOperatorParameters_impl this)
    jregisterMethod header_ "setParameterLongDescription" (\() -> setParameterLongDescription_impl this)
    jregisterMethod header_ "setDefaultValue" (\() -> setDefaultValue_impl this)
    jregisterMethod header_ "setHidden" (\() -> setHidden_impl this)
    jregisterMethod header_ "useStandardOperatorParameters" (\() -> useStandardOperatorParameters_impl this)
    jregisterMethod header_ "markAsSimple" (\() -> markAsSimple_impl this)
    jregisterMethod header_ "markAsAdvanced" (\() -> markAsAdvanced_impl this)
    jregisterMethod header_ "markAsComplex" (\() -> markAsComplex_impl this)
    pure this

initFields_ :: GDInstructionMetadata -> IO ()
initFields_ this = do
    jset this.parameterFactory =<< (GDParameterFactory.getInstance)
    jset this.commonSeps =<< (CommonSeps.getInstance)
    jset this.stringUtil =<< (StringUtil.getInstance)
    jset this.codeExtraInformation =<< (GDExtraInformation.new_)
    jset this.parameterList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.usageComplexity (5)
    pure ()

new_8 :: String -> String -> String -> String -> String -> String -> String -> String -> IO GDInstructionMetadata
new_8 extensionNamespace name fullname description sentence group icon smallIcon = do
    this <- newRecord_
    init_8 this extensionNamespace name fullname description sentence group icon smallIcon
    pure this

init_8 :: GDInstructionMetadata -> String -> String -> String -> String -> String -> String -> String -> String -> IO ()
init_8 this extensionNamespace name fullname description sentence group icon smallIcon = do
        initFields_ this
        jset (this).extensionNamespace (extensionNamespace)
        jset (this).name (name)
        jset (this).fullname (fullname)
        jset (this).description (description)
        jset (this).sentence (sentence)
        jset (this).group (group)
        jset (this).icon (icon)
        jset (this).smallIcon (smallIcon)
        jset (this).helpPath ((jget ((jget (this).stringUtil)).eMPTY_STRING))
        jset (this).canHaveSubInstructions (False)
        jset (this).hidden (False)
        jset (this).isPrivate (False)
        jset (this).objectInstruction (False)
        jset (this).behaviorInstruction (False)
        pure ()


addParameter :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Bool -> IO (GDInstructionMetadata)
addParameter object_ a1 a2 a3 a4 = jmethod object_ "addParameter" (\() -> (addParameter_impl (javaCast object_ :: GDInstructionMetadata))) () a1 a2 a3 a4

addParameter_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Bool -> IO (GDInstructionMetadata)
addParameter_super object_ a1 a2 a3 a4 = (addParameter_impl (javaCast object_ :: GDInstructionMetadata)) a1 a2 a3 a4

addParameter_impl :: GDInstructionMetadata -> String -> String -> String -> Bool -> IO (GDInstructionMetadata)
addParameter_impl this type_ description optionalObjectType parameterIsOptional = do
        supplementaryInformation <- jpure ((if (((jio (GDParameterFactory.isObject ((jget (this).parameterFactory)) type_)) || (jio (GDParameterFactory.isBehavior ((jget (this).parameterFactory)) type_)))) then ((if (Prelude.null optionalObjectType) then (jget ((jget (this).stringUtil)).eMPTY_STRING) else ((jget (this).extensionNamespace) ++ optionalObjectType))) else optionalObjectType))
        parameterMetadata <- (GDParameterMetadata.new_5 type_ supplementaryInformation parameterIsOptional description False)
        Control.Monad.void (BasicArrayList.add ((jget (this).parameterList)) parameterMetadata)
        jpure (this)


addCodeOnlyParameter :: (JavaObjectClass this_) => this_ -> String -> String -> IO (GDInstructionMetadata)
addCodeOnlyParameter object_ a1 a2 = jmethod object_ "addCodeOnlyParameter" (\() -> (addCodeOnlyParameter_impl (javaCast object_ :: GDInstructionMetadata))) () a1 a2

addCodeOnlyParameter_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (GDInstructionMetadata)
addCodeOnlyParameter_super object_ a1 a2 = (addCodeOnlyParameter_impl (javaCast object_ :: GDInstructionMetadata)) a1 a2

addCodeOnlyParameter_impl :: GDInstructionMetadata -> String -> String -> IO (GDInstructionMetadata)
addCodeOnlyParameter_impl this type_ supplementaryInformation = do
        parameterMetadata <- (GDParameterMetadata.new_5 type_ supplementaryInformation False (jget ((jget (this).stringUtil)).eMPTY_STRING) False)
        Control.Monad.void (BasicArrayList.add ((jget (this).parameterList)) parameterMetadata)
        jpure (this)


useStandardRelationalOperatorParameters :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstructionMetadata)
useStandardRelationalOperatorParameters object_ a1 = jmethod object_ "useStandardRelationalOperatorParameters" (\() -> (useStandardRelationalOperatorParameters_impl (javaCast object_ :: GDInstructionMetadata))) () a1

useStandardRelationalOperatorParameters_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstructionMetadata)
useStandardRelationalOperatorParameters_super object_ a1 = (useStandardRelationalOperatorParameters_impl (javaCast object_ :: GDInstructionMetadata)) a1

useStandardRelationalOperatorParameters_impl :: GDInstructionMetadata -> String -> IO (GDInstructionMetadata)
useStandardRelationalOperatorParameters_impl this type_ = do
        Control.Monad.void (GDExtraInformation.setManipulatedType ((jget (this).codeExtraInformation)) type_)
        Control.Monad.void (GDInstructionMetadata.addParameter this (jget ((jget (this).parameterFactory)).rELATIONAL_OPERATOR) "Sign of the test" (jget ((jio (StringUtil.getInstance))).nULL_STRING) False)
        Control.Monad.void (GDInstructionMetadata.addParameter this (if (type_ == (jget ((jget (this).parameterFactory)).nUMBER)) then (jget ((jget (this).parameterFactory)).eXPRESSION) else type_) "Value to compare" (jget ((jio (StringUtil.getInstance))).nULL_STRING) False)
        operatorParamIndex <- jpure (((jio (BasicArrayList.size ((jget (this).parameterList)))) - 2))
        valueParamIndex <- jpure (((jio (BasicArrayList.size ((jget (this).parameterList)))) - 1))
        readIORef (this).objectInstruction >>= \javaGuardValue_ -> if (javaGuardValue_ || (jget (this).behaviorInstruction)) then do
            stringBuilder <- (StringBuilder.new_)
            Control.Monad.void (StringBuilder.append stringBuilder (jget (this).sentence))
            Control.Monad.void (StringBuilder.append stringBuilder (GDInstructionMetadata._OF_PARAM0_))
            Control.Monad.void (StringBuilder.append stringBuilder (GDInstructionMetadata._PARAM))
            Control.Monad.void (StringBuilder.append stringBuilder operatorParamIndex)
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).uNDERSCORE))
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).sPACE))
            Control.Monad.void (StringBuilder.append stringBuilder (GDInstructionMetadata._PARAM))
            Control.Monad.void (StringBuilder.append stringBuilder valueParamIndex)
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).uNDERSCORE))
            assignedValue <- (StringBuilder.toString stringBuilder)
            jset (this).sentence (assignedValue)
        else do
            stringBuilder <- (StringBuilder.new_)
            Control.Monad.void (StringBuilder.append stringBuilder (jget (this).sentence))
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).sPACE))
            Control.Monad.void (StringBuilder.append stringBuilder (GDInstructionMetadata._PARAM))
            Control.Monad.void (StringBuilder.append stringBuilder operatorParamIndex)
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).uNDERSCORE))
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).sPACE))
            Control.Monad.void (StringBuilder.append stringBuilder (GDInstructionMetadata._PARAM))
            Control.Monad.void (StringBuilder.append stringBuilder valueParamIndex)
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).uNDERSCORE))
            assignedValue <- (StringBuilder.toString stringBuilder)
            jset (this).sentence (assignedValue)
        jpure (this)


setParameterLongDescription :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstructionMetadata)
setParameterLongDescription object_ a1 = jmethod object_ "setParameterLongDescription" (\() -> (setParameterLongDescription_impl (javaCast object_ :: GDInstructionMetadata))) () a1

setParameterLongDescription_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstructionMetadata)
setParameterLongDescription_super object_ a1 = (setParameterLongDescription_impl (javaCast object_ :: GDInstructionMetadata)) a1

setParameterLongDescription_impl :: GDInstructionMetadata -> String -> IO (GDInstructionMetadata)
setParameterLongDescription_impl this longDescription = do
        (BasicArrayList.size ((jget (this).parameterList))) >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            gdParameterMetadata <- jpure ((javaCast (jio (BasicArrayList.get ((jget (this).parameterList)) ((jio (BasicArrayList.size ((jget (this).parameterList)))) - 1))) :: GDParameterMetadata.GDParameterMetadata))
            Control.Monad.void (GDParameterMetadata.setLongDescription gdParameterMetadata longDescription)
        jpure (this)


setDefaultValue :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstructionMetadata)
setDefaultValue object_ a1 = jmethod object_ "setDefaultValue" (\() -> (setDefaultValue_impl (javaCast object_ :: GDInstructionMetadata))) () a1

setDefaultValue_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstructionMetadata)
setDefaultValue_super object_ a1 = (setDefaultValue_impl (javaCast object_ :: GDInstructionMetadata)) a1

setDefaultValue_impl :: GDInstructionMetadata -> String -> IO (GDInstructionMetadata)
setDefaultValue_impl this defaultValue = do
        (BasicArrayList.size ((jget (this).parameterList))) >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            gdParameterMetadata <- jpure ((javaCast (jio (BasicArrayList.get ((jget (this).parameterList)) ((jio (BasicArrayList.size ((jget (this).parameterList)))) - 1))) :: GDParameterMetadata.GDParameterMetadata))
            Control.Monad.void (GDParameterMetadata.setDefaultValue gdParameterMetadata defaultValue)
        jpure (this)


setHidden :: (JavaObjectClass this_) => this_ -> IO (GDInstructionMetadata)
setHidden object_ = jmethod object_ "setHidden" (\() -> (setHidden_impl (javaCast object_ :: GDInstructionMetadata))) ()

setHidden_super :: (JavaObjectClass this_) => this_ -> IO (GDInstructionMetadata)
setHidden_super object_ = (setHidden_impl (javaCast object_ :: GDInstructionMetadata))

setHidden_impl :: GDInstructionMetadata -> IO (GDInstructionMetadata)
setHidden_impl this = do
        jset (this).hidden (True)
        jpure (this)


useStandardOperatorParameters :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstructionMetadata)
useStandardOperatorParameters object_ a1 = jmethod object_ "useStandardOperatorParameters" (\() -> (useStandardOperatorParameters_impl (javaCast object_ :: GDInstructionMetadata))) () a1

useStandardOperatorParameters_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDInstructionMetadata)
useStandardOperatorParameters_super object_ a1 = (useStandardOperatorParameters_impl (javaCast object_ :: GDInstructionMetadata)) a1

useStandardOperatorParameters_impl :: GDInstructionMetadata -> String -> IO (GDInstructionMetadata)
useStandardOperatorParameters_impl this type_ = do
        Control.Monad.void (GDExtraInformation.setManipulatedType ((jget (this).codeExtraInformation)) type_)
        Control.Monad.void (GDInstructionMetadata.addParameter this (jget ((jget (this).parameterFactory)).oPERATOR) "Modification's sign" (jget ((jio (StringUtil.getInstance))).nULL_STRING) False)
        Control.Monad.void (GDInstructionMetadata.addParameter this (if (type_ == (jget ((jget (this).parameterFactory)).nUMBER)) then (jget ((jget (this).parameterFactory)).eXPRESSION) else type_) "Value" (jget ((jio (StringUtil.getInstance))).nULL_STRING) False)
        operatorParamIndex <- jpure (((jio (BasicArrayList.size ((jget (this).parameterList)))) - 2))
        valueParamIndex <- jpure (((jio (BasicArrayList.size ((jget (this).parameterList)))) - 1))
        readIORef (this).objectInstruction >>= \javaGuardValue_ -> if (javaGuardValue_ || (jget (this).behaviorInstruction)) then do
            stringBuilder <- (StringBuilder.new_)
            Control.Monad.void (StringBuilder.append stringBuilder "Change ")
            Control.Monad.void (StringBuilder.append stringBuilder (jget (this).sentence))
            Control.Monad.void (StringBuilder.append stringBuilder " of _PARAM0_: ")
            Control.Monad.void (StringBuilder.append stringBuilder (GDInstructionMetadata._PARAM))
            Control.Monad.void (StringBuilder.append stringBuilder operatorParamIndex)
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).uNDERSCORE))
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).sPACE))
            Control.Monad.void (StringBuilder.append stringBuilder (GDInstructionMetadata._PARAM))
            Control.Monad.void (StringBuilder.append stringBuilder valueParamIndex)
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).uNDERSCORE))
            assignedValue <- (StringBuilder.toString stringBuilder)
            jset (this).sentence (assignedValue)
        else do
            stringBuilder <- (StringBuilder.new_)
            Control.Monad.void (StringBuilder.append stringBuilder "Change ")
            Control.Monad.void (StringBuilder.append stringBuilder (jget (this).sentence))
            Control.Monad.void (StringBuilder.append stringBuilder ": ")
            Control.Monad.void (StringBuilder.append stringBuilder (GDInstructionMetadata._PARAM))
            Control.Monad.void (StringBuilder.append stringBuilder operatorParamIndex)
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).uNDERSCORE))
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).sPACE))
            Control.Monad.void (StringBuilder.append stringBuilder (GDInstructionMetadata._PARAM))
            Control.Monad.void (StringBuilder.append stringBuilder valueParamIndex)
            Control.Monad.void (StringBuilder.append stringBuilder (jget ((jget (this).commonSeps)).uNDERSCORE))
            assignedValue <- (StringBuilder.toString stringBuilder)
            jset (this).sentence (assignedValue)
        jpure (this)


markAsSimple :: (JavaObjectClass this_) => this_ -> IO (GDInstructionMetadata)
markAsSimple object_ = jmethod object_ "markAsSimple" (\() -> (markAsSimple_impl (javaCast object_ :: GDInstructionMetadata))) ()

markAsSimple_super :: (JavaObjectClass this_) => this_ -> IO (GDInstructionMetadata)
markAsSimple_super object_ = (markAsSimple_impl (javaCast object_ :: GDInstructionMetadata))

markAsSimple_impl :: GDInstructionMetadata -> IO (GDInstructionMetadata)
markAsSimple_impl this = do
        jset (this).usageComplexity (2)
        jpure (this)


markAsAdvanced :: (JavaObjectClass this_) => this_ -> IO (GDInstructionMetadata)
markAsAdvanced object_ = jmethod object_ "markAsAdvanced" (\() -> (markAsAdvanced_impl (javaCast object_ :: GDInstructionMetadata))) ()

markAsAdvanced_super :: (JavaObjectClass this_) => this_ -> IO (GDInstructionMetadata)
markAsAdvanced_super object_ = (markAsAdvanced_impl (javaCast object_ :: GDInstructionMetadata))

markAsAdvanced_impl :: GDInstructionMetadata -> IO (GDInstructionMetadata)
markAsAdvanced_impl this = do
        jset (this).usageComplexity (7)
        jpure (this)


markAsComplex :: (JavaObjectClass this_) => this_ -> IO (GDInstructionMetadata)
markAsComplex object_ = jmethod object_ "markAsComplex" (\() -> (markAsComplex_impl (javaCast object_ :: GDInstructionMetadata))) ()

markAsComplex_super :: (JavaObjectClass this_) => this_ -> IO (GDInstructionMetadata)
markAsComplex_super object_ = (markAsComplex_impl (javaCast object_ :: GDInstructionMetadata))

markAsComplex_impl :: GDInstructionMetadata -> IO (GDInstructionMetadata)
markAsComplex_impl this = do
        jset (this).usageComplexity (9)
        jpure (this)


