{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDPhysicsContacts where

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
import qualified Contact -- same package or java.lang
import qualified IdentityHashMap -- java.util.IdentityHashMap
import qualified Body -- org.jbox2d.dynamics.Body
import qualified ContactEdge -- org.jbox2d.dynamics.contacts.ContactEdge

default (Int, Int64, Double)

data GDPhysicsContacts = GDPhysicsContacts
    { header_ :: JavaHeader
    , previous :: IORef (IdentityHashMap.IdentityHashMap)
    , current :: IORef (IdentityHashMap.IdentityHashMap)
    }

instance JavaNull GDPhysicsContacts where
    javaNull = javaNullRecord "GDPhysicsContacts"

instance JavaEquals GDPhysicsContacts where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDPhysicsContacts where
    (==) = jrecordEquals

instance JavaObjectClass GDPhysicsContacts where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDPhysicsContacts"

instance (a ~ (IdentityHashMap.IdentityHashMap)) => JavaFieldOf.JFieldOf "previous" GDPhysicsContacts a where
    jfieldOf object = object.previous

instance (a ~ (IdentityHashMap.IdentityHashMap)) => JavaFieldOf.JFieldOf "current" GDPhysicsContacts a where
    jfieldOf object = object.current

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDPhysicsContacts
newRecord_ = do
    header_ <- newJavaHeader
    previous <- newIORef javaNull
    current <- newIORef javaNull
    let this = GDPhysicsContacts header_ previous current
    jregisterLevel header_ this
    jregisterMethod header_ "begin" (\() -> begin_impl this)
    jregisterMethod header_ "sample" (\() -> sample_impl this)
    jregisterMethod header_ "touching" (\() -> touching_impl this)
    pure this

initFields_ :: GDPhysicsContacts -> IO ()
initFields_ this = do
    jset this.previous =<< (IdentityHashMap.new_)
    jset this.current =<< (IdentityHashMap.new_)
    pure ()

new_ :: IO GDPhysicsContacts
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDPhysicsContacts -> IO ()
init_ this = do
    initFields_ this


begin :: (JavaObjectClass this_) => this_ -> Body.Body -> IO (())
begin object_ a1 = jmethod object_ "begin" (\() -> (begin_impl (javaCast object_ :: GDPhysicsContacts))) () a1

begin_super :: (JavaObjectClass this_) => this_ -> Body.Body -> IO (())
begin_super object_ a1 = (begin_impl (javaCast object_ :: GDPhysicsContacts)) a1

begin_impl :: GDPhysicsContacts -> Body.Body -> IO (())
begin_impl this body = do
        Control.Monad.void (IdentityHashMap.clear ((jget (this).previous)))
        edge <- newIORef =<< (Body.getContactList body)
        fix $ \loop -> pure () >>= \() -> when ((jget edge) /= javaNull) $ javaIteration (do { jset edge ((jget ((jget edge)).next)); loop }) $ do
            (Contact.isTouching ((jget ((jget edge)).contact))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (IdentityHashMap.put ((jget (this).previous)) (jget ((jget edge)).other) (True))
        Control.Monad.void (IdentityHashMap.clear ((jget (this).current)))
        pure ()


sample :: (JavaObjectClass this_) => this_ -> Body.Body -> IO (())
sample object_ a1 = jmethod object_ "sample" (\() -> (sample_impl (javaCast object_ :: GDPhysicsContacts))) () a1

sample_super :: (JavaObjectClass this_) => this_ -> Body.Body -> IO (())
sample_super object_ a1 = (sample_impl (javaCast object_ :: GDPhysicsContacts)) a1

sample_impl :: GDPhysicsContacts -> Body.Body -> IO (())
sample_impl this body = do
        edge <- newIORef =<< (Body.getContactList body)
        fix $ \loop -> pure () >>= \() -> when ((jget edge) /= javaNull) $ javaIteration (do { jset edge ((jget ((jget edge)).next)); loop }) $ do
            (Contact.isTouching ((jget ((jget edge)).contact))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (IdentityHashMap.put ((jget (this).current)) (jget ((jget edge)).other) (True))
        pure ()


touching :: (JavaObjectClass this_) => this_ -> Body.Body -> Bool -> IO (Bool)
touching object_ a1 a2 = jmethod object_ "touching" (\() -> (touching_impl (javaCast object_ :: GDPhysicsContacts))) () a1 a2

touching_super :: (JavaObjectClass this_) => this_ -> Body.Body -> Bool -> IO (Bool)
touching_super object_ a1 a2 = (touching_impl (javaCast object_ :: GDPhysicsContacts)) a1 a2

touching_impl :: GDPhysicsContacts -> Body.Body -> Bool -> IO (Bool)
touching_impl this other !started = do
        hoisted_N66365 <- (IdentityHashMap.containsKey ((jget (this).current)) other)
        jpure ((hoisted_N66365 && (((Prelude.not started) || (Prelude.not (jio (IdentityHashMap.containsKey ((jget (this).previous)) other)))))))


