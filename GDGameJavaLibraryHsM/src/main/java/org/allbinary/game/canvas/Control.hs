{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Control where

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
import qualified ArrayList -- java.util.ArrayList
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage

default (Int, Int64, Double)

data Control = Control
    { header_ :: JavaHeader
    , name :: IORef (String)
    , frame :: IORef (String)
    , button :: IORef (String)
    , x :: IORef (Int)
    , y :: IORef (Int)
    , image :: IORef (GDWorldImage.GDWorldImage)
    }

instance JavaNull Control where
    javaNull = javaNullRecord "Control"

instance JavaEquals Control where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Control where
    (==) = jrecordEquals

instance JavaObjectClass Control where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Control"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" Control a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "frame" Control a where
    jfieldOf object = object.frame

instance (a ~ (String)) => JavaFieldOf.JFieldOf "button" Control a where
    jfieldOf object = object.button

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "x" Control a where
    jfieldOf object = object.x

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "y" Control a where
    jfieldOf object = object.y

instance (a ~ (GDWorldImage.GDWorldImage)) => JavaFieldOf.JFieldOf "image" Control a where
    jfieldOf object = object.image

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Control
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    frame <- newIORef ""
    button <- newIORef ""
    x <- newIORef 0
    y <- newIORef 0
    image <- newIORef javaNull
    let this = Control header_ name frame button x y image
    jregisterLevel header_ this
    pure this

initFields_ :: Control -> IO ()
initFields_ this = do
    pure ()

new_2 :: GDInstructionState.GDInstructionState -> JavaArray (String) -> IO Control
new_2 state spec = do
    this <- newRecord_
    init_2 this state spec
    pure this

init_2 :: Control -> GDInstructionState.GDInstructionState -> JavaArray (String) -> IO ()
init_2 this state spec = do
        initFields_ this
        jset (this).name (jforceString ((jindex spec (0))))
        jset (this).frame (jforceString ((jindex spec (1))))
        hoisted_N65986 <- (GDInstructionState.worldImage state (jindex spec (2)))
        jset (this).image ((jindex hoisted_N65986 (0)))
        hoisted_N66045 <- (jparseDouble (jindex spec (3)))
        jset (this).x ((Prelude.fromInteger (jnumericInteger hoisted_N66045)))
        hoisted_N66108 <- (jparseDouble (jindex spec (4)))
        jset (this).y ((Prelude.fromInteger (jnumericInteger hoisted_N66108)))
        if (Data.List.isSuffixOf "_Button" (jget (this).name)) then do
            jset (this).button (jforceString ((Prelude.take (((jint ((Prelude.length (jget (this).name)) - 7))) - (0)) (Prelude.drop (0) (jget (this).name)))))
        else if ("LeftTrigger" == (jget (this).name)) then do
            jset (this).button (jforceString ("LT"))
        else if ("RightTrigger" == (jget (this).name)) then do
            jset (this).button (jforceString ("RT"))
        else do
            jset (this).button (jforceString ((jget (this).name)))
        pure ()


