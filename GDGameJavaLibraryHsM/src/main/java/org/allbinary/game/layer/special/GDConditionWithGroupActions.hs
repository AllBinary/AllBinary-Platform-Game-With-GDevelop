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
module GDConditionWithGroupActions where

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
import qualified Any -- same package or java.lang
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data GDConditionWithGroupActions = GDConditionWithGroupActions
    { header_ :: JavaHeader
    , groupWithActionsList :: IORef (BasicArrayList.BasicArrayList)
    , actionForGroupsList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GDConditionWithGroupActions where
    javaNull = javaNullRecord "GDConditionWithGroupActions"

instance JavaEquals GDConditionWithGroupActions where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDConditionWithGroupActions where
    (==) = jrecordEquals

instance JavaObjectClass GDConditionWithGroupActions where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.special.GDConditionWithGroupActions"

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "groupWithActionsList" GDConditionWithGroupActions a where
    jfieldOf object = object.groupWithActionsList

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "actionForGroupsList" GDConditionWithGroupActions a where
    jfieldOf object = object.actionForGroupsList

nULL_GD_CONDITION_WITH_GROUP_ACTIONS :: GDConditionWithGroupActions
{-# NOINLINE nULL_GD_CONDITION_WITH_GROUP_ACTIONS #-}
nULL_GD_CONDITION_WITH_GROUP_ACTIONS = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDConditionWithGroupActions
newRecord_ = do
    header_ <- newJavaHeader
    groupWithActionsList <- newIORef javaNull
    actionForGroupsList <- newIORef javaNull
    let this = GDConditionWithGroupActions header_ groupWithActionsList actionForGroupsList
    jregisterLevel header_ this
    jregisterMethod header_ "append" (\() -> append_impl this)
    pure this

initFields_ :: GDConditionWithGroupActions -> IO ()
initFields_ this = do
    jset this.groupWithActionsList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.actionForGroupsList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_ :: IO GDConditionWithGroupActions
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDConditionWithGroupActions -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


append :: (JavaObjectClass this_) => this_ -> StringMaker.StringMaker -> IO (())
append object_ a1 = jmethod object_ "append" (\() -> (append_impl (javaCast object_ :: GDConditionWithGroupActions))) () a1

append_super :: (JavaObjectClass this_) => this_ -> StringMaker.StringMaker -> IO (())
append_super object_ a1 = (append_impl (javaCast object_ :: GDConditionWithGroupActions)) a1

append_impl :: GDConditionWithGroupActions -> StringMaker.StringMaker -> IO (())
append_impl this stringBuilder = do
        Control.Monad.void (StringMaker.append stringBuilder "GDConditionWithGroupActions: ")
        size <- (BasicArrayList.size ((jget (this).groupWithActionsList)))
        Control.Monad.void (StringMaker.appendint stringBuilder size)
        Control.Monad.void (StringMaker.append stringBuilder (jget ((jio (CommonSeps.getInstance))).sPACE))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (StringMaker.append stringBuilder (jio (Any.toString ((jio (BasicArrayList.get ((jget (this).groupWithActionsList)) index))))))
        pure ()


