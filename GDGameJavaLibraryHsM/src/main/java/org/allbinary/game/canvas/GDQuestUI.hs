{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDQuestUI where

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
import qualified JavaForEach
import qualified Panel -- same package or java.lang
import qualified Task -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDQuestUIItem -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified GDSettingsDialog -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified LinkedHashMap -- java.util.LinkedHashMap
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer

default (Int, Int64, Double)

data GDQuestUI = GDQuestUI
    { header_ :: JavaHeader
    , items :: IORef (LinkedHashMap.LinkedHashMap)
    , enabled :: IORef (Bool)
    }

instance JavaNull GDQuestUI where
    javaNull = javaNullRecord "GDQuestUI"

instance JavaEquals GDQuestUI where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDQuestUI where
    (==) = jrecordEquals

instance JavaObjectClass GDQuestUI where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDQuestUI"

instance (a ~ (LinkedHashMap.LinkedHashMap)) => JavaFieldOf.JFieldOf "items" GDQuestUI a where
    jfieldOf object = object.items

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "enabled" GDQuestUI a where
    jfieldOf object = object.enabled

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDQuestUI
newRecord_ = do
    header_ <- newJavaHeader
    items <- newIORef javaNull
    enabled <- newIORef False
    let this = GDQuestUI header_ items enabled
    jregisterLevel header_ this
    jregisterMethod header_ "panel" (\() -> panel_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "quantity" (\() -> quantity_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: GDQuestUI -> IO ()
initFields_ this = do
    jset this.items =<< (LinkedHashMap.new_)
    pure ()

new_ :: IO GDQuestUI
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDQuestUI -> IO ()
init_ this = do
    initFields_ this


panel :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Int -> Int -> IO (Panel.Panel)
panel object_ a1 a2 a3 a4 a5 = jmethod object_ "panel" (\() -> (panel_impl (javaCast object_ :: GDQuestUI))) () a1 a2 a3 a4 a5

panel_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Int -> Int -> IO (Panel.Panel)
panel_super object_ a1 a2 a3 a4 a5 = (panel_impl (javaCast object_ :: GDQuestUI)) a1 a2 a3 a4 a5

panel_impl :: GDQuestUI -> String -> String -> String -> Int -> Int -> IO (Panel.Panel)
panel_impl this !type_ !title !inventory !w !h = do
        jset (this).enabled (True)
        (Panel.new_6 this type_ title inventory w h)


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDQuestUI))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDQuestUI))

reset_impl :: GDQuestUI -> IO (())
reset_impl this = do
        Control.Monad.void (LinkedHashMap.clear ((jget (this).items)))
        jset (this).enabled (False)
        pure ()


-- throws Exception
quantity :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> String -> Int -> IO (())
quantity object_ a1 a2 a3 a4 = jmethod object_ "quantity" (\() -> (quantity_impl (javaCast object_ :: GDQuestUI))) () a1 a2 a3 a4

quantity_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> String -> Int -> IO (())
quantity_super object_ a1 a2 a3 a4 = (quantity_impl (javaCast object_ :: GDQuestUI)) a1 a2 a3 a4

quantity_impl :: GDQuestUI -> GDInstruction.GDInstruction -> String -> String -> Int -> IO (())
quantity_impl this data_ !inventory !id !count = do
        (LinkedHashMap.containsKey ((jget (this).items)) id) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N75924 <- (GDQuestUIItem.new_2 id False)
            Control.Monad.void (LinkedHashMap.put ((jget (this).items)) id (hoisted_N75924))
        total <- jpure ((jmax (0) (count)))
        hoisted_N76046 <- (LinkedHashMap.get ((jget (this).items)) id)
        jset (((javaCast hoisted_N76046 :: GDQuestUIItem.GDQuestUIItem))).count (total)
        hoisted_N76139 <- jpure ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).scene))
        Control.Monad.void (GDInstructionVariables.set ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).variables)) (hoisted_N76139) (jconcatStrings [("Inventories."), (inventory), ("."), (id), (".Count")]) (total))
        pure ()


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> IO (Bool)
process object_ a1 a2 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: GDQuestUI))) () a1 a2

process_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> IO (Bool)
process_super object_ a1 a2 = (process_impl (javaCast object_ :: GDQuestUI)) a1 a2

process_impl :: GDQuestUI -> GDInstruction.GDInstruction -> String -> IO (Bool)
process_impl this data_ !instruction = do
    javaCatchReturn $ do
        when ("InventoryUI::DefineItem" == instruction) $ do
            hoisted_N76467 <- (GDInstruction.p data_ 1)
            hoisted_N76446 <- (GDInstruction.text data_ (hoisted_N76467))
            hoisted_N76532 <- (GDInstruction.p data_ 2)
            hoisted_N76511 <- (GDInstruction.text data_ (hoisted_N76532))
            hoisted_N76599 <- (GDInstruction.p data_ 5)
            hoisted_N76578 <- (GDInstruction.text data_ (hoisted_N76599))
            hoisted_N76497 <- (GDQuestUIItem.new_2 (hoisted_N76511) ("Consumable" == (hoisted_N76578)))
            Control.Monad.void (LinkedHashMap.put ((jget (this).items)) (hoisted_N76446) (hoisted_N76497))
            javaReturn (True :: Bool)
        when ("Inventories::SetItemCount" == instruction) $ do
            hoisted_N76732 <- (GDInstruction.p data_ 3)
            hoisted_N76711 <- (GDInstruction.text data_ (hoisted_N76732))
            hoisted_N76783 <- (GDInstruction.p data_ 4)
            hoisted_N76762 <- (GDInstruction.text data_ (hoisted_N76783))
            hoisted_N76817 <- (GDInstruction.n data_ 2)
            Control.Monad.void (GDQuestUI.quantity this data_ (hoisted_N76711) (hoisted_N76762) (jd2i hoisted_N76817))
            javaReturn (True :: Bool)
        when (("InventoryUI::AddItems" == instruction) || ("Inventories::RemoveItem" == instruction)) $ do
            hoisted_N76973 <- (GDInstruction.p data_ 2)
            id <- (GDInstruction.text data_ (hoisted_N76973))
            hoisted_N77041 <- (LinkedHashMap.containsKey ((jget (this).items)) id)
            current <- jpure ((if hoisted_N77041 then (jget (((javaCast (jio (LinkedHashMap.get ((jget (this).items)) id)) :: GDQuestUIItem.GDQuestUIItem))).count) else 0))
            hoisted_N77207 <- (GDInstruction.p data_ 1)
            hoisted_N77186 <- (GDInstruction.text data_ (hoisted_N77207))
            Control.Monad.void (GDQuestUI.quantity this data_ (hoisted_N77186) id (jint (current + ((if (Data.List.isSuffixOf "RemoveItem" instruction) then (Prelude.negate 1) else (jd2i (jio (GDInstruction.n data_ 3))))))))
            javaReturn (True :: Bool)
        when ("Inventories::SetIsItemEquipped" == instruction) $ do
            hoisted_N77465 <- (GDInstruction.p data_ 2)
            hoisted_N77444 <- (GDInstruction.text data_ (hoisted_N77465))
            hoisted_N77418 <- (LinkedHashMap.get ((jget (this).items)) (hoisted_N77444))
            item <- jpure ((javaCast hoisted_N77418 :: GDQuestUIItem.GDQuestUIItem))
            when (item == javaNull) $ do
                javaReturn (False :: Bool)
            hoisted_N77604 <- (GDInstruction.p data_ 3)
            jset (item).equipped ((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (hoisted_N77604)))
            javaReturn (True :: Bool)
        hoisted_N77670 <- (GDInstruction.p data_ 0)
        Control.Monad.void (GDInstruction.collect data_ (hoisted_N77670) (jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection))
        accepted <- newIORef =<< jpure (False :: Bool)
        operation <- jpure ((Prelude.drop (jint ((jstringLastIndexOf instruction "::") + 2)) instruction))
        jpure ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            readIORef ((jget layer)).questPanel >>= \javaGuardValue_ -> when (javaGuardValue_ /= Panel.eMPTY) $ do
                assignedValue <- (Panel.process ((jget ((jget layer)).questPanel)) data_ (jget layer) operation)
                jset accepted (((jget accepted) || assignedValue))
        jpure ((jget accepted))

-- Java nested class Task: move it to its own module Task
-- Java nested class GDQuestUIItem: move it to its own module GDQuestUIItem
-- Java nested class Panel: move it to its own module Panel

