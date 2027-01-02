{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDGamepadTesterControl where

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
import qualified GDInstructionState -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage

default (Int, Int64, Double)

data GDGamepadTesterControl = GDGamepadTesterControl
    { header_ :: JavaHeader
    , name :: IORef (String)
    , frame :: IORef (String)
    , button :: IORef (String)
    , x :: IORef (Int)
    , y :: IORef (Int)
    , image :: IORef (GDWorldImage.GDWorldImage)
    }

instance JavaNull GDGamepadTesterControl where
    javaNull = javaNullRecord "GDGamepadTesterControl"

instance JavaEquals GDGamepadTesterControl where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGamepadTesterControl where
    (==) = jrecordEquals

instance JavaObjectClass GDGamepadTesterControl where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGamepadTesterControl"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" GDGamepadTesterControl a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "frame" GDGamepadTesterControl a where
    jfieldOf object = object.frame

instance (a ~ (String)) => JavaFieldOf.JFieldOf "button" GDGamepadTesterControl a where
    jfieldOf object = object.button

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "x" GDGamepadTesterControl a where
    jfieldOf object = object.x

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "y" GDGamepadTesterControl a where
    jfieldOf object = object.y

instance (a ~ (GDWorldImage.GDWorldImage)) => JavaFieldOf.JFieldOf "image" GDGamepadTesterControl a where
    jfieldOf object = object.image

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGamepadTesterControl
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    frame <- newIORef ""
    button <- newIORef ""
    x <- newIORef 0
    y <- newIORef 0
    image <- newIORef javaNull
    let this = GDGamepadTesterControl header_ name frame button x y image
    jregisterLevel header_ this
    pure this

initFields_ :: GDGamepadTesterControl -> IO ()
initFields_ this = do
    pure ()

new_2 :: GDInstructionState.GDInstructionState -> JavaArray (String) -> IO GDGamepadTesterControl
new_2 state spec = do
    this <- newRecord_
    init_2 this state spec
    pure this

init_2 :: GDGamepadTesterControl -> GDInstructionState.GDInstructionState -> JavaArray (String) -> IO ()
init_2 this state spec = do
        initFields_ this
        jset (this).name (jforceString ((jindex spec (0))))
        jset (this).frame (jforceString ((jindex spec (1))))
        hoisted_N66023 <- (GDInstructionState.worldImage state (jindex spec (2)))
        jset (this).image ((jindex hoisted_N66023 (0)))
        hoisted_N66096 <- (jparseDouble (jindex spec (3)))
        jset (this).x ((jd2i hoisted_N66096))
        hoisted_N66170 <- (jparseDouble (jindex spec (4)))
        jset (this).y ((jd2i hoisted_N66170))
        if (Data.List.isSuffixOf "_Button" (jget (this).name)) then do
            jset (this).button (jforceString ((Prelude.take (((jint ((Prelude.length (jget (this).name)) - 7))) - (0)) (Prelude.drop (0) (jget (this).name)))))
        else if ("LeftTrigger" == (jget (this).name)) then do
            jset (this).button (jforceString ("LT"))
        else if ("RightTrigger" == (jget (this).name)) then do
            jset (this).button (jforceString ("RT"))
        else do
            jset (this).button (jforceString ((jget (this).name)))
        pure ()


