{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Panel where

import Prelude hiding (until)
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
import qualified GDQuestUI -- same package or java.lang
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

data Panel = Panel
    { header_ :: JavaHeader
    , ui :: IORef (GDQuestUI.GDQuestUI)
    , type_ :: IORef (String)
    , title :: IORef (String)
    , inventory :: IORef (String)
    , width :: IORef (Int)
    , height :: IORef (Int)
    , tasks :: IORef (LinkedHashMap.LinkedHashMap)
    , opened :: IORef (Bool)
    , interactive :: IORef (Bool)
    , closed :: IORef (Int64)
    , used :: IORef (Int64)
    , claimed :: IORef (Int64)
    , sampled :: IORef (Int64)
    , banner :: IORef (String)
    , until :: IORef (Int64)
    , previousScale :: IORef (Double)
    , markerX :: IORef (Int)
    , markerY :: IORef (Int)
    , pointing :: IORef (Bool)
    }

instance JavaNull Panel where
    javaNull = javaNullRecord "Panel"

instance JavaEquals Panel where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Panel where
    (==) = jrecordEquals

instance JavaObjectClass Panel where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Panel"

instance (a ~ (GDQuestUI.GDQuestUI)) => JavaFieldOf.JFieldOf "ui" Panel a where
    jfieldOf object = object.ui

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" Panel a where
    jfieldOf object = object.type_

instance (a ~ (String)) => JavaFieldOf.JFieldOf "title" Panel a where
    jfieldOf object = object.title

instance (a ~ (String)) => JavaFieldOf.JFieldOf "inventory" Panel a where
    jfieldOf object = object.inventory

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "width" Panel a where
    jfieldOf object = object.width

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "height" Panel a where
    jfieldOf object = object.height

instance (a ~ (LinkedHashMap.LinkedHashMap)) => JavaFieldOf.JFieldOf "tasks" Panel a where
    jfieldOf object = object.tasks

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "opened" Panel a where
    jfieldOf object = object.opened

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "interactive" Panel a where
    jfieldOf object = object.interactive

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "closed" Panel a where
    jfieldOf object = object.closed

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "used" Panel a where
    jfieldOf object = object.used

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "claimed" Panel a where
    jfieldOf object = object.claimed

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "sampled" Panel a where
    jfieldOf object = object.sampled

instance (a ~ (String)) => JavaFieldOf.JFieldOf "banner" Panel a where
    jfieldOf object = object.banner

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "until" Panel a where
    jfieldOf object = object.until

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "previousScale" Panel a where
    jfieldOf object = object.previousScale

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "markerX" Panel a where
    jfieldOf object = object.markerX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "markerY" Panel a where
    jfieldOf object = object.markerY

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pointing" Panel a where
    jfieldOf object = object.pointing

eMPTY :: Panel
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_6 (jio (GDQuestUI.new_)) "" "" "" 0 0))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Panel
newRecord_ = do
    header_ <- newJavaHeader
    ui <- newIORef javaNull
    type_ <- newIORef ""
    title <- newIORef ""
    inventory <- newIORef ""
    width <- newIORef 0
    height <- newIORef 0
    tasks <- newIORef javaNull
    opened <- newIORef False
    interactive <- newIORef False
    closed <- newIORef 0
    used <- newIORef 0
    claimed <- newIORef 0
    sampled <- newIORef 0
    banner <- newIORef ""
    until <- newIORef 0
    previousScale <- newIORef 0.0
    markerX <- newIORef 0
    markerY <- newIORef 0
    pointing <- newIORef False
    let this = Panel header_ ui type_ title inventory width height tasks opened interactive closed used claimed sampled banner until previousScale markerX markerY pointing
    jregisterLevel header_ this
    jregisterMethod header_ "show" (\() -> show_impl this)
    jregisterMethod header_ "input" (\() -> input_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: Panel -> IO ()
initFields_ this = do
    jset this.tasks =<< (LinkedHashMap.new_)
    jset this.interactive (True)
    jset this.closed ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.used ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.claimed ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.sampled ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.banner ("")
    jset this.previousScale ((1 :: Double))
    pure ()

new_6 :: GDQuestUI.GDQuestUI -> String -> String -> String -> Int -> Int -> IO Panel
new_6 ui type_ title inventory width height = do
    this <- newRecord_
    init_6 this ui type_ title inventory width height
    pure this

init_6 :: Panel -> GDQuestUI.GDQuestUI -> String -> String -> String -> Int -> Int -> IO ()
init_6 this ui type_ title inventory width height = do
        initFields_ this
        jset (this).ui (ui)
        jset (this).type_ (jforceString (type_))
        jset (this).title (jforceString (title))
        jset (this).inventory (jforceString (inventory))
        jset (this).width (width)
        jset (this).height (height)
        pure ()


show :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Bool -> IO (())
show object_ a1 a2 = jmethod object_ "show" (\() -> (show_impl (javaCast object_ :: Panel))) () a1 a2

show_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Bool -> IO (())
show_super object_ a1 a2 = (show_impl (javaCast object_ :: Panel)) a1 a2

show_impl :: Panel -> GDInstructionState.GDInstructionState -> Bool -> IO (())
show_impl this state !open = do
    javaCatchReturn $ do
        readIORef (this).opened >>= \javaGuardValue_ -> when (javaGuardValue_ == open) $ do
            javaReturn (())
        when ("PauseDialog" == (jget (this).type_)) $ do
            when open $ do
                jset (this).previousScale ((jget (state).timeScale))
            jset (state).timeScale ((if open then (0 :: Double) else (jget (this).previousScale)))
        jset (this).opened (open)
        when (Prelude.not open) $ do
            assignedValue <- (GDInstructionState.frameIndex state)
            jset (this).closed (assignedValue)
    pure ()


-- throws Exception
input :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> IO (())
input object_ a1 a2 = jmethod object_ "input" (\() -> (input_impl (javaCast object_ :: Panel))) () a1 a2

input_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> IO (())
input_super object_ a1 a2 = (input_impl (javaCast object_ :: Panel)) a1 a2

input_impl :: Panel -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> IO (())
input_impl this data_ layer = do
    javaCatchReturn $ do
        state <- jpure ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state))
        frame <- (GDInstructionState.frameIndex state)
        when (frame == (jget (this).sampled)) $ do
            javaReturn (())
        jset (this).sampled (frame)
        when (((jget (this).opened) && (jio (GDInstructionState.justPressed state "Escape"))) && (Prelude.not ("PauseDialog" == (jget (this).type_)))) $ do
            Control.Monad.void (Panel.show this state False)
        when ((Prelude.not (jget (this).opened)) && (Prelude.not ("InventoryBar" == (jget (this).type_)))) $ do
            javaReturn (())
        if ("MissionsDialog" == (jget (this).type_)) then do
            row <- newIORef =<< jpure (0 :: Int)
            (LinkedHashMap.values ((jget (this).tasks))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Task.Task) >>= \task -> javaIteration (pure ()) $ do
                when (((Prelude.not (jget ((jget task)).claimed)) && ((jget ((jget task)).progress) >= (jget ((jget task)).target))) && ((jio (GDInstructionState.titleHit state layer (jarrayFromList [(jget (this).width), (jget (this).height), 12, (jint (54 + (jint ((jget row) * 44)))), (jint ((jget (this).width) - 24)), 40] :: JavaArray Int))) == 0)) $ do
                    jset (this).claimed (frame)
                    jset ((jget task)).claimed (True)
                    hoisted_N69263 <- jpure ((jget (layer).gdObject))
                    Control.Monad.void (GDInstructionVariables.set ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).variables)) (hoisted_N69263) "ClaimedAmount" ((jget ((jget task)).reward)))
                jset row (jint ((jget row) + 1))
        else if ("PauseDialog" == (jget (this).type_)) then do
            (GDInstructionState.titleHit state layer (jarrayFromList [(jget (this).width), (jget (this).height), 0, 50, (jget (this).width), (jint ((jget (this).height) - 50))] :: JavaArray Int)) >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
                Control.Monad.void (Panel.show this state False)
        else readIORef (this).interactive >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            slot <- newIORef =<< jpure (0 :: Int)
            Control.Exception.handle (\JavaBreak -> pure ()) $ (LinkedHashMap.keySet ((jget ((jget (this).ui)).items))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: String) >>= \key -> javaIteration (pure ()) $ do
                hoisted_N67793 <- (LinkedHashMap.get ((jget ((jget (this).ui)).items)) (jget key))
                item <- jpure ((javaCast hoisted_N67793 :: GDQuestUIItem.GDQuestUIItem))
                readIORef (item).count >>= \javaGuardValue_ -> when (javaGuardValue_ < 1) $ do
                    throwIO JavaContinue
                bar <- jpure (("InventoryBar" == (jget (this).type_)))
                x <- jpure ((if bar then (jint ((jget slot) * 84)) else 12))
                y <- jpure ((if bar then 8 else (jint (54 + (jint ((jget slot) * 44))))))
                w <- jpure ((if bar then 80 else (jint ((jget (this).width) - 24))))
                readIORef (item).consumable >>= \javaGuardValue_ -> when (javaGuardValue_ && (((jio (GDInstructionState.justPressed state (jconcatStrings [("Num"), (javaToString ((jint ((jget slot) + 1))))]))) || ((jio (GDInstructionState.titleHit state layer (jarrayFromList [(jget (this).width), (jget (this).height), x, y, w, (if bar then 88 else 40)] :: JavaArray Int))) == 0)))) $ do
                    Control.Monad.void (GDQuestUI.quantity ((jget (this).ui)) data_ (jget (this).inventory) (jget key) (jint ((jget (item).count) - 1)))
                    jset (this).used (frame)
                    throwIO JavaBreak
                jset slot (jint ((jget slot) + 1))
    pure ()


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
process object_ a1 a2 a3 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: Panel))) () a1 a2 a3

process_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
process_super object_ a1 a2 a3 = (process_impl (javaCast object_ :: Panel)) a1 a2 a3

process_impl :: Panel -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
process_impl this data_ layer !op = do
    javaCatchReturn $ do
        state <- jpure ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state))
        Control.Monad.void (Panel.input this data_ layer)
        mission <- newIORef =<< jpure (False :: Bool)
        task <- newIORef =<< jpure (javaNull)
        targets <- newIORef =<< jpure (javaNull)
        case op of
            switchValue | switchValue == "IsOpen" -> do
                javaReturn ((jget (this).opened) :: Bool)
            switchValue | switchValue == "WasClosed" -> do
                hoisted_N69768 <- jpure ((jget (this).closed))
                hoisted_N69782 <- (GDInstructionState.frameIndex state)
                javaReturn ((hoisted_N69768 == hoisted_N69782) :: Bool)
            switchValue | switchValue == "WasItemUsed" -> do
                hoisted_N69829 <- jpure ((jget (this).used))
                hoisted_N69843 <- (GDInstructionState.frameIndex state)
                javaReturn ((hoisted_N69829 == hoisted_N69843) :: Bool)
            switchValue | switchValue == "WasRewardClaimed" -> do
                hoisted_N69890 <- jpure ((jget (this).claimed))
                hoisted_N69904 <- (GDInstructionState.frameIndex state)
                javaReturn ((hoisted_N69890 == hoisted_N69904) :: Bool)
            switchValue | switchValue == "Toggle" -> do
                Control.Monad.void (Panel.show this state (Prelude.not (jget (this).opened)))
                pure ()
            switchValue | switchValue == "Open" -> do
                Control.Monad.void (Panel.show this state True)
                pure ()
            switchValue | switchValue == "Close" -> do
                Control.Monad.void (Panel.show this state False)
                pure ()
            switchValue | switchValue == "SetInteractive" -> do
                hoisted_N70161 <- (GDInstruction.p data_ 1)
                jset (this).interactive ((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (hoisted_N70161)))
                pure ()
            switchValue | switchValue == "StartMission" -> do
                hoisted_N70271 <- (GDInstruction.p data_ 1)
                hoisted_N70250 <- (GDInstruction.text data_ (hoisted_N70271))
                hoisted_N70329 <- (GDInstruction.p data_ 2)
                hoisted_N70308 <- (GDInstruction.text data_ (hoisted_N70329))
                jset (this).banner ((jconcatStrings [(hoisted_N70250), ("  -  "), (hoisted_N70308)]))
                hoisted_N70389 <- jcurrentTimeMillis
                jset (this).until ((hoisted_N70389 + ((4000 :: Int64))))
                pure ()
            switchValue | switchValue == "CompleteMission" -> do
                jset (this).banner (jforceString ("Mission complete!"))
                hoisted_N70501 <- jcurrentTimeMillis
                jset (this).until ((hoisted_N70501 + ((4000 :: Int64))))
                pure ()
            switchValue | switchValue == "AddMission" || switchValue == "AddObjective" -> do
                jset mission ((op == "AddMission"))
                hoisted_N70657 <- (GDInstruction.p data_ 1)
                hoisted_N70636 <- (GDInstruction.text data_ (hoisted_N70657))
                hoisted_N70722 <- (GDInstruction.p data_ 2)
                hoisted_N70701 <- (GDInstruction.text data_ (hoisted_N70722))
                hoisted_N70756 <- (GDInstruction.n data_ (if (jget mission) then 4 else 3))
                hoisted_N70687 <- (Task.new_3 (hoisted_N70701) (jd2i hoisted_N70756) (if (jget mission) then (jd2i (jio (GDInstruction.n data_ 5))) else 0))
                Control.Monad.void (LinkedHashMap.put ((jget (this).tasks)) (hoisted_N70636) (hoisted_N70687))
                pure ()
            switchValue | switchValue == "AddObjectiveProgress" || switchValue == "CompleteObjective" || switchValue == "SetMissionProgress" || switchValue == "AddMissionProgress" -> do
                hoisted_N70991 <- (GDInstruction.p data_ 1)
                hoisted_N70970 <- (GDInstruction.text data_ (hoisted_N70991))
                hoisted_N70945 <- (LinkedHashMap.get ((jget (this).tasks)) (hoisted_N70970))
                jset task ((javaCast hoisted_N70945 :: Task.Task))
                readIORef task >>= \javaGuardValue_ -> when (javaGuardValue_ == javaNull) $ do
                    javaReturn (False :: Bool)
                if (op == "CompleteObjective") then do
                    jset ((jget task)).progress ((jget ((jget task)).target))
                else if (op == "SetMissionProgress") then do
                    hoisted_N71241 <- (GDInstruction.n data_ 2)
                    jset ((jget task)).progress ((jd2i hoisted_N71241))
                else do
                    hoisted_N71169 <- (GDInstruction.n data_ 2)
                    jset ((jget task)).progress ((jint ((jget ((jget task)).progress) + (jd2i hoisted_N71169))))
                pure ()
            switchValue | switchValue == "PointToObject" -> do
                assignedValue <- (ArrayList.new_)
                jset targets (assignedValue)
                hoisted_N71403 <- (GDInstruction.p data_ 2)
                Control.Monad.void (GDInstruction.collect data_ (hoisted_N71403) (jget targets))
                hoisted_N71471 <- (ArrayList.isEmpty ((jget targets)))
                jset (this).pointing ((Prelude.not hoisted_N71471))
                readIORef (this).pointing >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N71559 <- (ArrayList.get ((jget targets)) 0)
                    assignedValue <- (GDObject.centerX ((jget (((javaCast hoisted_N71559 :: GDGameLayer.GDGameLayer))).gdObject)))
                    jset (this).markerX (assignedValue)
                    hoisted_N71645 <- (ArrayList.get ((jget targets)) 0)
                    hoisted_N71623 <- (GDObject.y ((jget (((javaCast hoisted_N71645 :: GDGameLayer.GDGameLayer))).gdObject)))
                    jset (this).markerY ((jint (hoisted_N71623 - 16)))
                pure ()
            switchValue | switchValue == "ClearTarget" -> do
                jset (this).pointing (False)
                pure ()
            _ -> do
                javaReturn (False :: Bool)
        jpure (True)


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: Panel))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: Panel)) a1 a2 a3

paint_impl :: Panel -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this graphics !x !y = do
    javaCatchReturn $ do
        when ((Data.List.isSuffixOf "Dialog" (jget (this).type_)) && (Prelude.not (jget (this).opened))) $ do
            javaReturn (())
        oldFont <- (Graphics.getFont graphics)
        oldColor <- (Graphics.getColor graphics)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (Graphics.setFont graphics oldFont)
            Control.Monad.void (Graphics.setColor_j1 graphics oldColor)
            ) $ do
            hoisted_N72169 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) 16)
            Control.Monad.void (Graphics.setFont graphics (hoisted_N72169))
            when ((jget (this).type_) == "ObjectiveMarker") $ do
                readIORef (this).pointing >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    Control.Monad.void (GDSettingsDialog.center graphics "V" (jget (this).markerX) (jget (this).markerY))
                javaReturn (())
            when ((jget (this).type_) == "MissionBanner") $ do
                jcurrentTimeMillis >>= \javaGuardValue_ -> when (javaGuardValue_ < (jget (this).until)) $ do
                    Control.Monad.void (GDSettingsDialog.box graphics x y (jget (this).width) 46 0x263e5b)
                    Control.Monad.void (GDSettingsDialog.center graphics (jget (this).banner) (jint (x + (jidiv (jget (this).width) 2))) (jint (y + 23)))
                javaReturn (())
            Control.Monad.void (GDSettingsDialog.box graphics x y (jget (this).width) (jget (this).height) 0x162840)
            Control.Monad.void (GDSettingsDialog.center graphics (jget (this).title) (jint (x + (jidiv (jget (this).width) 2))) (jint (y + 18)))
            if ((jget (this).type_) == "PauseDialog") then do
                Control.Monad.void (GDSettingsDialog.center graphics "Resume" (jint (x + (jidiv (jget (this).width) 2))) (jint (y + (jidiv (jget (this).height) 2))))
            else if (Data.List.isPrefixOf "Inventory" (jget (this).type_)) then do
                slot <- newIORef =<< jpure (0 :: Int)
                (LinkedHashMap.values ((jget ((jget (this).ui)).items))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDQuestUIItem.GDQuestUIItem) >>= \item -> javaIteration (pure ()) $ do
                    readIORef ((jget item)).count >>= \javaGuardValue_ -> when (javaGuardValue_ < 1) $ do
                        throwIO JavaContinue
                    bar <- jpure (((jget (this).type_) == "InventoryBar"))
                    left <- jpure ((if bar then (jint ((jint (x + (jint ((jget slot) * 84)))) + 2)) else (jint (x + 12))))
                    top <- jpure ((if bar then (jint (y + 10)) else (jint ((jint (y + 54)) + (jint ((jget slot) * 44))))))
                    w <- jpure ((if bar then 80 else (jint ((jget (this).width) - 24))))
                    Control.Monad.void (GDSettingsDialog.box graphics left top w (if bar then 86 else 40) (if (jget ((jget item)).equipped) then 0x236e72 else 0x34516c))
                    Control.Monad.void (GDSettingsDialog.center graphics (jget ((jget item)).name) (jint (left + (jidiv w 2))) (jint (top + ((if bar then 26 else 20)))))
                    when bar $ do
                        Control.Monad.void (GDSettingsDialog.center graphics (jconcatStrings [("x"), (javaToString (jget ((jget item)).count))]) (jint (left + (jidiv w 2))) (jint (top + 60)))
                    jset slot (jint ((jget slot) + 1))
            else do
                row <- newIORef =<< jpure (0 :: Int)
                (LinkedHashMap.values ((jget (this).tasks))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Task.Task) >>= \task -> javaIteration (pure ()) $ do
                    progress <- jpure ((jconcatStrings [(javaToString (jmin (jget ((jget task)).progress) (jget ((jget task)).target))), (" / "), (javaToString (jget ((jget task)).target))]))
                    done <- jpure (((jget ((jget task)).progress) >= (jget ((jget task)).target)))
                    claim <- jpure ((((Prelude.not (jget ((jget task)).claimed)) && done) && ((jget ((jget task)).reward) > 0)))
                    Control.Monad.void (GDSettingsDialog.text graphics (jconcatStrings [((jget ((jget task)).title)), ("   "), (((if claim then (jconcatStrings [("Claim "), (javaToString (jget ((jget task)).reward))]) else progress)))]) (jint (x + 15)) (jint (y + ((if (jget (this).opened) then (jint (74 + (jint (44 * (jget row))))) else (jint (45 + (jint (25 * (jget row))))))))) (if done then 0x8ce6aa else 0xe4edf4))
                    jset row (jint ((jget row) + 1))
    pure ()


