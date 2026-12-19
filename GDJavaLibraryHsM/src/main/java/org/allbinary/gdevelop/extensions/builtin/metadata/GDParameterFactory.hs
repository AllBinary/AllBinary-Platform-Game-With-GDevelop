{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
module GDParameterFactory where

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

data GDParameterFactory = GDParameterFactory
    { header_ :: JavaHeader
    , oBJECT :: IORef (String)
    , oBJECT_PTR :: IORef (String)
    , oBJECT_LIST :: IORef (String)
    , oBJECT_LIST_WITHOUT_PICKING :: IORef (String)
    , bEHAVIOR :: IORef (String)
    , nUMBER :: IORef (String)
    , eXPRESSION :: IORef (String)
    , cAMERA :: IORef (String)
    , fORCE_MULTIPLIER :: IORef (String)
    , sTRING :: IORef (String)
    , lAYER :: IORef (String)
    , cOLOR :: IORef (String)
    , fILE :: IORef (String)
    , jOY_AXIS :: IORef (String)
    , sTRING_WITH_SELECTOR :: IORef (String)
    , sCENE_NAME :: IORef (String)
    , oBJECT_POINT_NAME :: IORef (String)
    , oBJECT_ANIMATION_NAME :: IORef (String)
    , vARIABLE :: IORef (String)
    , oBJECT_VAR :: IORef (String)
    , gLOBAL_VAR :: IORef (String)
    , sCENE_VAR :: IORef (String)
    , rELATIONAL_OPERATOR :: IORef (String)
    , oPERATOR :: IORef (String)
    , tRUE_OR_FALSE :: IORef (String)
    , yES_OR_NO :: IORef (String)
    }

instance JavaNull GDParameterFactory where
    javaNull = javaNullRecord "GDParameterFactory"

instance JavaEquals GDParameterFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDParameterFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDParameterFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECT" GDParameterFactory a where
    jfieldOf object = object.oBJECT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECT_PTR" GDParameterFactory a where
    jfieldOf object = object.oBJECT_PTR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECT_LIST" GDParameterFactory a where
    jfieldOf object = object.oBJECT_LIST

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECT_LIST_WITHOUT_PICKING" GDParameterFactory a where
    jfieldOf object = object.oBJECT_LIST_WITHOUT_PICKING

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bEHAVIOR" GDParameterFactory a where
    jfieldOf object = object.bEHAVIOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nUMBER" GDParameterFactory a where
    jfieldOf object = object.nUMBER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eXPRESSION" GDParameterFactory a where
    jfieldOf object = object.eXPRESSION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cAMERA" GDParameterFactory a where
    jfieldOf object = object.cAMERA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fORCE_MULTIPLIER" GDParameterFactory a where
    jfieldOf object = object.fORCE_MULTIPLIER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTRING" GDParameterFactory a where
    jfieldOf object = object.sTRING

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lAYER" GDParameterFactory a where
    jfieldOf object = object.lAYER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOLOR" GDParameterFactory a where
    jfieldOf object = object.cOLOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fILE" GDParameterFactory a where
    jfieldOf object = object.fILE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jOY_AXIS" GDParameterFactory a where
    jfieldOf object = object.jOY_AXIS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTRING_WITH_SELECTOR" GDParameterFactory a where
    jfieldOf object = object.sTRING_WITH_SELECTOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sCENE_NAME" GDParameterFactory a where
    jfieldOf object = object.sCENE_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECT_POINT_NAME" GDParameterFactory a where
    jfieldOf object = object.oBJECT_POINT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECT_ANIMATION_NAME" GDParameterFactory a where
    jfieldOf object = object.oBJECT_ANIMATION_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vARIABLE" GDParameterFactory a where
    jfieldOf object = object.vARIABLE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECT_VAR" GDParameterFactory a where
    jfieldOf object = object.oBJECT_VAR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gLOBAL_VAR" GDParameterFactory a where
    jfieldOf object = object.gLOBAL_VAR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sCENE_VAR" GDParameterFactory a where
    jfieldOf object = object.sCENE_VAR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rELATIONAL_OPERATOR" GDParameterFactory a where
    jfieldOf object = object.rELATIONAL_OPERATOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oPERATOR" GDParameterFactory a where
    jfieldOf object = object.oPERATOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tRUE_OR_FALSE" GDParameterFactory a where
    jfieldOf object = object.tRUE_OR_FALSE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "yES_OR_NO" GDParameterFactory a where
    jfieldOf object = object.yES_OR_NO

instance_ :: GDParameterFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDParameterFactory
newRecord_ = do
    header_ <- newJavaHeader
    oBJECT <- newIORef ""
    oBJECT_PTR <- newIORef ""
    oBJECT_LIST <- newIORef ""
    oBJECT_LIST_WITHOUT_PICKING <- newIORef ""
    bEHAVIOR <- newIORef ""
    nUMBER <- newIORef ""
    eXPRESSION <- newIORef ""
    cAMERA <- newIORef ""
    fORCE_MULTIPLIER <- newIORef ""
    sTRING <- newIORef ""
    lAYER <- newIORef ""
    cOLOR <- newIORef ""
    fILE <- newIORef ""
    jOY_AXIS <- newIORef ""
    sTRING_WITH_SELECTOR <- newIORef ""
    sCENE_NAME <- newIORef ""
    oBJECT_POINT_NAME <- newIORef ""
    oBJECT_ANIMATION_NAME <- newIORef ""
    vARIABLE <- newIORef ""
    oBJECT_VAR <- newIORef ""
    gLOBAL_VAR <- newIORef ""
    sCENE_VAR <- newIORef ""
    rELATIONAL_OPERATOR <- newIORef ""
    oPERATOR <- newIORef ""
    tRUE_OR_FALSE <- newIORef ""
    yES_OR_NO <- newIORef ""
    let this = GDParameterFactory header_ oBJECT oBJECT_PTR oBJECT_LIST oBJECT_LIST_WITHOUT_PICKING bEHAVIOR nUMBER eXPRESSION cAMERA fORCE_MULTIPLIER sTRING lAYER cOLOR fILE jOY_AXIS sTRING_WITH_SELECTOR sCENE_NAME oBJECT_POINT_NAME oBJECT_ANIMATION_NAME vARIABLE oBJECT_VAR gLOBAL_VAR sCENE_VAR rELATIONAL_OPERATOR oPERATOR tRUE_OR_FALSE yES_OR_NO
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -> get_impl this)
    jregisterMethod header_ "isObject" (\() -> isObject_impl this)
    jregisterMethod header_ "isBehavior" (\() -> isBehavior_impl this)
    jregisterMethod header_ "isExpression" (\() -> isExpression_impl this)
    pure this

initFields_ :: GDParameterFactory -> IO ()
initFields_ this = do
    jset this.oBJECT ("anyType")
    jset this.oBJECT_PTR ("objectPtr")
    jset this.oBJECT_LIST ("objectList")
    jset this.oBJECT_LIST_WITHOUT_PICKING ("objectListWithoutPicking")
    jset this.bEHAVIOR ("behavior")
    jset this.nUMBER ("number")
    jset this.eXPRESSION ("expression")
    jset this.cAMERA ("camera")
    jset this.fORCE_MULTIPLIER ("forceMultiplier")
    jset this.sTRING ("string")
    jset this.lAYER ("layer")
    jset this.cOLOR ("color")
    jset this.fILE ("file")
    jset this.jOY_AXIS ("joyaxis")
    jset this.sTRING_WITH_SELECTOR ("stringWithSelector")
    jset this.sCENE_NAME ("sceneName")
    jset this.oBJECT_POINT_NAME ("objectPointName")
    jset this.oBJECT_ANIMATION_NAME ("objectAnimationName")
    jset this.vARIABLE ("variable")
    jset this.oBJECT_VAR ("objectvar")
    jset this.gLOBAL_VAR ("globalvar")
    jset this.sCENE_VAR ("scenevar")
    jset this.rELATIONAL_OPERATOR ("relationalOperator")
    jset this.oPERATOR ("operator")
    jset this.tRUE_OR_FALSE ("trueorfale")
    jset this.yES_OR_NO ("yesorno")
    pure ()

new_ :: IO GDParameterFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDParameterFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDParameterFactory)
getInstance = do
        jpure (GDParameterFactory.instance_)


get :: (JavaObjectClass this_) => this_ -> String -> IO (String)
get object_ a1 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: GDParameterFactory))) () a1

get_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
get_super object_ a1 = (get_impl (javaCast object_ :: GDParameterFactory)) a1

get_impl :: GDParameterFactory -> String -> IO (String)
get_impl this parameterType = do
    javaCatchReturn $ do
        if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).oBJECT)) - 1) == 0) then do
            javaReturn ((jget (this).oBJECT))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).oBJECT_PTR)) - 1) == 0) then do
            javaReturn ((jget (this).oBJECT_PTR))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).oBJECT_LIST)) - 1) == 0) then do
            javaReturn ((jget (this).oBJECT_LIST))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).oBJECT_LIST_WITHOUT_PICKING)) - 1) == 0) then do
            javaReturn ((jget (this).oBJECT_LIST_WITHOUT_PICKING))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).bEHAVIOR)) - 1) == 0) then do
            javaReturn ((jget (this).bEHAVIOR))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).nUMBER)) - 1) == 0) then do
            javaReturn ((jget (this).nUMBER))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).eXPRESSION)) - 1) == 0) then do
            javaReturn ((jget (this).eXPRESSION))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).cAMERA)) - 1) == 0) then do
            javaReturn ((jget (this).cAMERA))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).fORCE_MULTIPLIER)) - 1) == 0) then do
            javaReturn ((jget (this).fORCE_MULTIPLIER))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).sTRING)) - 1) == 0) then do
            javaReturn ((jget (this).sTRING))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).lAYER)) - 1) == 0) then do
            javaReturn ((jget (this).lAYER))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).cOLOR)) - 1) == 0) then do
            javaReturn ((jget (this).cOLOR))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).fILE)) - 1) == 0) then do
            javaReturn ((jget (this).fILE))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).jOY_AXIS)) - 1) == 0) then do
            javaReturn ((jget (this).jOY_AXIS))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).sTRING_WITH_SELECTOR)) - 1) == 0) then do
            javaReturn ((jget (this).sTRING_WITH_SELECTOR))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).sCENE_NAME)) - 1) == 0) then do
            javaReturn ((jget (this).sCENE_NAME))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).oBJECT_POINT_NAME)) - 1) == 0) then do
            javaReturn ((jget (this).oBJECT_POINT_NAME))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).oBJECT_ANIMATION_NAME)) - 1) == 0) then do
            javaReturn ((jget (this).oBJECT_ANIMATION_NAME))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).vARIABLE)) - 1) == 0) then do
            javaReturn ((jget (this).vARIABLE))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).oBJECT_VAR)) - 1) == 0) then do
            javaReturn ((jget (this).oBJECT_VAR))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).gLOBAL_VAR)) - 1) == 0) then do
            javaReturn ((jget (this).gLOBAL_VAR))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).sCENE_VAR)) - 1) == 0) then do
            javaReturn ((jget (this).sCENE_VAR))
        else if ((Prelude.fromEnum (Prelude.compare parameterType (jget (this).rELATIONAL_OPERATOR)) - 1) == 0) then do
            javaReturn ((jget (this).rELATIONAL_OPERATOR))
        else do
            javaThrow ((JavaException "RuntimeException" ""))


isObject :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
isObject object_ a1 = jmethod object_ "isObject" (\() -> (isObject_impl (javaCast object_ :: GDParameterFactory))) () a1

isObject_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
isObject_super object_ a1 = (isObject_impl (javaCast object_ :: GDParameterFactory)) a1

isObject_impl :: GDParameterFactory -> String -> IO (Bool)
isObject_impl this parameterType = do
        jpure (((((parameterType == (jget (this).oBJECT)) || (parameterType == (jget (this).oBJECT_PTR))) || (parameterType == (jget (this).oBJECT_LIST))) || (parameterType == (jget (this).oBJECT_LIST_WITHOUT_PICKING))))


isBehavior :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
isBehavior object_ a1 = jmethod object_ "isBehavior" (\() -> (isBehavior_impl (javaCast object_ :: GDParameterFactory))) () a1

isBehavior_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
isBehavior_super object_ a1 = (isBehavior_impl (javaCast object_ :: GDParameterFactory)) a1

isBehavior_impl :: GDParameterFactory -> String -> IO (Bool)
isBehavior_impl this parameterType = do
        jpure ((parameterType == (jget (this).bEHAVIOR)))


isExpression :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
isExpression object_ a1 a2 = jmethod object_ "isExpression" (\() -> (isExpression_impl (javaCast object_ :: GDParameterFactory))) () a1 a2

isExpression_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
isExpression_super object_ a1 a2 = (isExpression_impl (javaCast object_ :: GDParameterFactory)) a1 a2

isExpression_impl :: GDParameterFactory -> String -> String -> IO (Bool)
isExpression_impl this type_ parameterType = do
    javaCatchReturn $ do
        if (type_ == (jget (this).nUMBER)) then do
            javaReturn ((((parameterType == (jget (this).eXPRESSION)) || (parameterType == (jget (this).cAMERA))) || (parameterType == (jget (this).fORCE_MULTIPLIER))) :: Bool)
        else if (type_ == "string") then do
            javaReturn ((((((((((parameterType == (jget (this).sTRING)) || (parameterType == (jget (this).lAYER))) || (parameterType == (jget (this).cOLOR))) || (parameterType == (jget (this).fILE))) || (parameterType == (jget (this).jOY_AXIS))) || (parameterType == (jget (this).sTRING_WITH_SELECTOR))) || (parameterType == (jget (this).sCENE_NAME))) || (parameterType == (jget (this).oBJECT_POINT_NAME))) || (parameterType == (jget (this).oBJECT_ANIMATION_NAME))) :: Bool)
        else when (type_ == (jget (this).vARIABLE)) $ do
            javaReturn ((((parameterType == (jget (this).oBJECT_VAR)) || (parameterType == (jget (this).gLOBAL_VAR))) || (parameterType == (jget (this).sCENE_VAR))) :: Bool)
        jpure (False)


