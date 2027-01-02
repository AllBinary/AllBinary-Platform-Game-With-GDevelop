{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Values where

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
import qualified GDSettingsDialogItem -- same package or java.lang
import qualified GDSettingsDialog -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified JSONObject -- org.json.me.JSONObject

default (Int, Int64, Double)

data Values = Values
    { header_ :: JavaHeader
    , settings :: IORef (HashMap.HashMap)
    , active :: IORef (String)
    , client :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    }

instance JavaNull Values where
    javaNull = javaNullRecord "Values"

instance JavaEquals Values where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Values where
    (==) = jrecordEquals

instance JavaObjectClass Values where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Values"

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "settings" Values a where
    jfieldOf object = object.settings

instance (a ~ (String)) => JavaFieldOf.JFieldOf "active" Values a where
    jfieldOf object = object.active

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) => JavaFieldOf.JFieldOf "client" Values a where
    jfieldOf object = object.client

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Values
newRecord_ = do
    header_ <- newJavaHeader
    settings <- newIORef javaNull
    active <- newIORef ""
    client <- newIORef javaNull
    let this = Values header_ settings active client
    jregisterLevel header_ this
    jregisterMethod header_ "bind" (\() -> bind_impl this)
    jregisterMethod header_ "clear" (\() -> clear_impl this)
    jregisterMethod header_ "register" (\() -> register_impl this)
    jregisterMethod header_ "write" (\() -> write_impl this)
    jregisterMethod header_ "number" (\() -> number_impl this)
    jregisterMethod header_ "label" (\() -> label_impl this)
    pure this

initFields_ :: Values -> IO ()
initFields_ this = do
    jset this.settings =<< (HashMap.new_)
    jset this.active ("")
    pure ()

new_ :: IO Values
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Values -> IO ()
init_ this = do
    initFields_ this


bind :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
bind object_ a1 = jmethod object_ "bind" (\() -> (bind_impl (javaCast object_ :: Values))) () a1

bind_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
bind_super object_ a1 = (bind_impl (javaCast object_ :: Values)) a1

bind_impl :: Values -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
bind_impl this client = do
        jset (this).client (client)
        pure ()


clear :: (JavaObjectClass this_) => this_ -> IO (())
clear object_ = jmethod object_ "clear" (\() -> (clear_impl (javaCast object_ :: Values))) ()

clear_super :: (JavaObjectClass this_) => this_ -> IO (())
clear_super object_ = (clear_impl (javaCast object_ :: Values))

clear_impl :: Values -> IO (())
clear_impl this = do
        Control.Monad.void (HashMap.clear ((jget (this).settings)))
        jset (this).active (jforceString (""))
        pure ()


-- throws Exception
register :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDSettingsDialog.GDSettingsDialog -> GDSettingsDialogItem.GDSettingsDialogItem -> IO (GDSettingsDialogItem.GDSettingsDialogItem)
register object_ a1 a2 a3 = jmethod object_ "register" (\() -> (register_impl (javaCast object_ :: Values))) () a1 a2 a3

register_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDSettingsDialog.GDSettingsDialog -> GDSettingsDialogItem.GDSettingsDialogItem -> IO (GDSettingsDialogItem.GDSettingsDialogItem)
register_super object_ a1 a2 a3 = (register_impl (javaCast object_ :: Values)) a1 a2 a3

register_impl :: Values -> GDInstructionState.GDInstructionState -> GDSettingsDialog.GDSettingsDialog -> GDSettingsDialogItem.GDSettingsDialogItem -> IO (GDSettingsDialogItem.GDSettingsDialogItem)
register_impl this state dialog item = do
    javaCatchReturn $ do
        jset (this).active (jforceString ((jget (dialog).storage)))
        key <- jpure ((jconcatStrings [((jget (this).active)), ("/"), ((jget (item).id))]))
        (HashMap.containsKey ((jget (this).settings)) key) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N66254 <- (HashMap.get ((jget (this).settings)) key)
            javaReturn ((javaCast hoisted_N66254 :: GDSettingsDialogItem.GDSettingsDialogItem))
        readIORef (dialog).save >>= \javaGuardValue_ -> when (javaGuardValue_ && (Prelude.not (Prelude.null (jget (this).active)))) $ do
            record <- (GDInstructionState.load state (jget (this).active) (jget (this).client) True)
            (JSONObject.has record (jget (item).id)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                entry <- (JSONObject.get record (jget (item).id))
                number <- jpure ((if (javaInstanceOf entry "JSONObject") then (jio (JSONObject.get (((javaCast entry :: JSONObject.JSONObject))) "value")) else entry))
                hoisted_N66749 <- (Any.toString number)
                hoisted_N66731 <- (jparseDouble (hoisted_N66749))
                Control.Monad.void (GDSettingsDialogItem.assign item (hoisted_N66731))
        Control.Monad.void (HashMap.put ((jget (this).settings)) key item)
        jpure (item)


-- throws Exception
write :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDSettingsDialog.GDSettingsDialog -> GDSettingsDialogItem.GDSettingsDialogItem -> IO (())
write object_ a1 a2 a3 = jmethod object_ "write" (\() -> (write_impl (javaCast object_ :: Values))) () a1 a2 a3

write_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDSettingsDialog.GDSettingsDialog -> GDSettingsDialogItem.GDSettingsDialogItem -> IO (())
write_super object_ a1 a2 a3 = (write_impl (javaCast object_ :: Values)) a1 a2 a3

write_impl :: Values -> GDInstructionState.GDInstructionState -> GDSettingsDialog.GDSettingsDialog -> GDSettingsDialogItem.GDSettingsDialogItem -> IO (())
write_impl this state dialog item = do
        jset (this).active (jforceString ((jget (dialog).storage)))
        readIORef (dialog).save >>= \javaGuardValue_ -> when (javaGuardValue_ && (Prelude.not (Prelude.null (jget (this).active)))) $ do
            hoisted_N67093 <- jpure ((jget (this).active))
            hoisted_N67129 <- jpure ((jget (this).active))
            hoisted_N67144 <- jpure ((jget (this).client))
            hoisted_N67108 <- (GDInstructionState.load state hoisted_N67129 hoisted_N67144 False)
            hoisted_N67166 <- jpure ((jget (item).id))
            Control.Monad.void (GDInstructionState.storeValue state hoisted_N67093 (hoisted_N67108) (hoisted_N67166) (Prelude.realToFrac (jget (item).value) :: Double) (jget (this).client))
        pure ()


number :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
number object_ a1 = jmethod object_ "number" (\() -> (number_impl (javaCast object_ :: Values))) () a1

number_super :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
number_super object_ a1 = (number_impl (javaCast object_ :: Values)) a1

number_impl :: Values -> String -> IO (Double)
number_impl this !id = do
        key <- jpure ((jconcatStrings [((jget (this).active)), ("/"), (id)]))
        hoisted_N67434 <- (HashMap.containsKey ((jget (this).settings)) key)
        jpure ((if hoisted_N67434 then (jget (((javaCast (jio (HashMap.get ((jget (this).settings)) key)) :: GDSettingsDialogItem.GDSettingsDialogItem))).value) else (0 :: Double)))


label :: (JavaObjectClass this_) => this_ -> String -> IO (String)
label object_ a1 = jmethod object_ "label" (\() -> (label_impl (javaCast object_ :: Values))) () a1

label_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
label_super object_ a1 = (label_impl (javaCast object_ :: Values)) a1

label_impl :: Values -> String -> IO (String)
label_impl this !id = do
        key <- jpure ((jconcatStrings [((jget (this).active)), ("/"), (id)]))
        hoisted_N67684 <- (HashMap.containsKey ((jget (this).settings)) key)
        jpure ((if hoisted_N67684 then (jio (GDSettingsDialogItem.label (((javaCast (jio (HashMap.get ((jget (this).settings)) key)) :: GDSettingsDialogItem.GDSettingsDialogItem))))) else ""))


