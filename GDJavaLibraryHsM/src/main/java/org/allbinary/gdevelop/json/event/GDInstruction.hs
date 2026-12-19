{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event
module GDInstruction where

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
import qualified GDExpression -- same package or java.lang
import qualified GDProjectStrings -- org.allbinary.gdevelop.json.GDProjectStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified JSONArray -- org.json.JSONArray
import qualified JSONObject -- org.json.JSONObject

default (Int, Int64, Double)

data GDInstruction = GDInstruction
    { header_ :: JavaHeader
    , typeValue :: IORef (String)
    , parametersExpressionList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDInstruction where
    javaNull = javaNullRecord "GDInstruction"

instance JavaEquals GDInstruction where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDInstruction where
    (==) = jrecordEquals

instance JavaObjectClass GDInstruction where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.event.GDInstruction"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "typeValue" GDInstruction a where
    jfieldOf object = object.typeValue

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "parametersExpressionList" GDInstruction a where
    jfieldOf object = object.parametersExpressionList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDInstruction
newRecord_ = do
    header_ <- newJavaHeader
    typeValue <- newIORef ""
    parametersExpressionList <- newIORef javaNull
    let this = GDInstruction header_ typeValue parametersExpressionList
    jregisterLevel header_ this
    pure this

initFields_ :: GDInstruction -> IO ()
initFields_ this = do
    jset this.parametersExpressionList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: JSONObject.JSONObject -> IO GDInstruction
new_1 jsonObject = do
    this <- newRecord_
    init_1 this jsonObject
    pure this

init_1 :: GDInstruction -> JSONObject.JSONObject -> IO ()
init_1 this jsonObject = do
        initFields_ this
        gdProjectStrings <- (GDProjectStrings.getInstance)
        typeJSONObject <- (JSONObject.getJSONObject jsonObject (jget (gdProjectStrings).tYPE))
        assignedValue <- (JSONObject.getString typeJSONObject (jget (gdProjectStrings).vALUE))
        jset (this).typeValue (assignedValue)
        expressionJSONArray <- (JSONObject.getJSONArray jsonObject (jget (gdProjectStrings).pARAMETERS))
        size <- (JSONArray.length expressionJSONArray)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.add ((jget (this).parametersExpressionList)) (jio (GDExpression.new_1 (jio (JSONArray.getString expressionJSONArray index)))))
        pure ()


