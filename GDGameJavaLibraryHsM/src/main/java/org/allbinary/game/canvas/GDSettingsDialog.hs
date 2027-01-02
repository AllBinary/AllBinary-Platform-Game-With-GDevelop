{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDSettingsDialog where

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
import qualified GDSettingsDialogItem -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified Row -- same package or java.lang
import qualified Values -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified JSONObject -- org.json.me.JSONObject

default (Int, Int64, Double)

data GDSettingsDialog = GDSettingsDialog
    { header_ :: JavaHeader
    , pause :: IORef (Bool)
    , freeze :: IORef (Bool)
    , save :: IORef (Bool)
    , closeOnEscape :: IORef (Bool)
    , title :: IORef (String)
    , storage :: IORef (String)
    , resetLabel :: IORef (String)
    , bounds :: IORef (JavaArray (Int))
    , buttons :: IORef (JavaArray (String))
    , rows :: IORef (ArrayList.ArrayList)
    , categories :: IORef (ArrayList.ArrayList)
    , pageField :: IORef (Int)
    , selection :: IORef (Int)
    , first :: IORef (Int)
    , previousScale :: IORef (Double)
    , lastInput :: IORef (Int64)
    , changedField :: IORef (Int64)
    , movedField :: IORef (Int64)
    , closed :: IORef (Int64)
    , clickedField :: IORef (String)
    }

instance JavaNull GDSettingsDialog where
    javaNull = javaNullRecord "GDSettingsDialog"

instance JavaEquals GDSettingsDialog where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSettingsDialog where
    (==) = jrecordEquals

instance JavaObjectClass GDSettingsDialog where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDSettingsDialog"

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pause" GDSettingsDialog a where
    jfieldOf object = object.pause

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "freeze" GDSettingsDialog a where
    jfieldOf object = object.freeze

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "save" GDSettingsDialog a where
    jfieldOf object = object.save

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "closeOnEscape" GDSettingsDialog a where
    jfieldOf object = object.closeOnEscape

instance (a ~ (String)) => JavaFieldOf.JFieldOf "title" GDSettingsDialog a where
    jfieldOf object = object.title

instance (a ~ (String)) => JavaFieldOf.JFieldOf "storage" GDSettingsDialog a where
    jfieldOf object = object.storage

instance (a ~ (String)) => JavaFieldOf.JFieldOf "resetLabel" GDSettingsDialog a where
    jfieldOf object = object.resetLabel

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "bounds" GDSettingsDialog a where
    jfieldOf object = object.bounds

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "buttons" GDSettingsDialog a where
    jfieldOf object = object.buttons

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "rows" GDSettingsDialog a where
    jfieldOf object = object.rows

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "categories" GDSettingsDialog a where
    jfieldOf object = object.categories

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "pageField" GDSettingsDialog a where
    jfieldOf object = object.pageField

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "selection" GDSettingsDialog a where
    jfieldOf object = object.selection

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "first" GDSettingsDialog a where
    jfieldOf object = object.first

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "previousScale" GDSettingsDialog a where
    jfieldOf object = object.previousScale

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "lastInput" GDSettingsDialog a where
    jfieldOf object = object.lastInput

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "changedField" GDSettingsDialog a where
    jfieldOf object = object.changedField

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "movedField" GDSettingsDialog a where
    jfieldOf object = object.movedField

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "closed" GDSettingsDialog a where
    jfieldOf object = object.closed

instance (a ~ (String)) => JavaFieldOf.JFieldOf "clickedField" GDSettingsDialog a where
    jfieldOf object = object.clickedField

eMPTY :: GDSettingsDialog
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_9 False False False False "" "" "" (jnewArray (0) 0 :: JavaArray (Int)) (jnewArray (0) javaNull)))

sLIDER :: Int
sLIDER = 0

tOGGLE :: Int
tOGGLE = 1

cHOICE :: Int
cHOICE = 2

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDSettingsDialog
newRecord_ = do
    header_ <- newJavaHeader
    pause <- newIORef False
    freeze <- newIORef False
    save <- newIORef False
    closeOnEscape <- newIORef False
    title <- newIORef ""
    storage <- newIORef ""
    resetLabel <- newIORef ""
    bounds <- newIORef javaNull
    buttons <- newIORef javaNull
    rows <- newIORef javaNull
    categories <- newIORef javaNull
    pageField <- newIORef 0
    selection <- newIORef 0
    first <- newIORef 0
    previousScale <- newIORef 0.0
    lastInput <- newIORef 0
    changedField <- newIORef 0
    movedField <- newIORef 0
    closed <- newIORef 0
    clickedField <- newIORef ""
    let this = GDSettingsDialog header_ pause freeze save closeOnEscape title storage resetLabel bounds buttons rows categories pageField selection first previousScale lastInput changedField movedField closed clickedField
    jregisterLevel header_ this
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "slider" (\() -> slider_impl this)
    jregisterMethod header_ "toggle" (\() -> toggle_impl this)
    jregisterMethod header_ "choice" (\() -> choice_impl this)
    jregisterMethod header_ "describe" (\() -> describe_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "open" (\() -> open_impl this)
    jregisterMethod header_ "close" (\() -> close_impl this)
    jregisterMethod header_ "page" (\() -> page_impl this)
    jregisterMethod header_ "rowCount" (\() -> rowCount_impl this)
    jregisterMethod header_ "wasClosed" (\() -> wasClosed_impl this)
    jregisterMethod header_ "moved" (\() -> moved_impl this)
    jregisterMethod header_ "changed" (\() -> changed_impl this)
    jregisterMethod header_ "clicked" (\() -> clicked_impl this)
    jregisterMethod header_ "count" (\() -> count_impl this)
    jregisterMethod header_ "row" (\() -> row_impl this)
    jregisterMethod header_ "capacity" (\() -> capacity_impl this)
    jregisterMethod header_ "top" (\() -> top_impl this)
    jregisterMethod header_ "adjust" (\() -> adjust_impl this)
    jregisterMethod header_ "select" (\() -> select_impl this)
    jregisterMethod header_ "input" (\() -> input_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDSettingsDialog -> IO ()
initFields_ this = do
    jset this.rows =<< (ArrayList.new_)
    jset this.categories =<< (ArrayList.new_)
    jset this.previousScale ((1 :: Double))
    jset this.lastInput ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.changedField ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.movedField ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.closed ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.clickedField ("")
    pure ()

new_9 :: Bool -> Bool -> Bool -> Bool -> String -> String -> String -> JavaArray (Int) -> JavaArray (String) -> IO GDSettingsDialog
new_9 pause freeze save closeOnEscape title storage resetLabel bounds buttons = do
    this <- newRecord_
    init_9 this pause freeze save closeOnEscape title storage resetLabel bounds buttons
    pure this

init_9 :: GDSettingsDialog -> Bool -> Bool -> Bool -> Bool -> String -> String -> String -> JavaArray (Int) -> JavaArray (String) -> IO ()
init_9 this pause freeze save closeOnEscape title storage resetLabel bounds buttons = do
        initFields_ this
        jset (this).pause (pause)
        jset (this).freeze (freeze)
        jset (this).save (save)
        jset (this).closeOnEscape (closeOnEscape)
        jset (this).title (jforceString (title))
        jset (this).storage (jforceString (storage))
        jset (this).resetLabel (jforceString (resetLabel))
        jset (this).bounds (bounds)
        jset (this).buttons (buttons)
        pure ()


-- throws Exception
add :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDSettingsDialogItem.GDSettingsDialogItem -> String -> String -> IO (())
add object_ a1 a2 a3 a4 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: GDSettingsDialog))) () a1 a2 a3 a4

add_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDSettingsDialogItem.GDSettingsDialogItem -> String -> String -> IO (())
add_super object_ a1 a2 a3 a4 = (add_impl (javaCast object_ :: GDSettingsDialog)) a1 a2 a3 a4

add_impl :: GDSettingsDialog -> GDInstructionState.GDInstructionState -> GDSettingsDialogItem.GDSettingsDialogItem -> String -> String -> IO (())
add_impl this state item !caption !category = do
    javaCatchReturn $ do
        jpure ((jget (this).rows)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Row.Row) >>= \row -> javaIteration (pure ()) $ do
            when ((jget ((jget ((jget row)).item)).id) == (jget (item).id)) $ do
                javaReturn (())
        shared <- (Values.register ((jget (state).dialogs)) state this item)
        hoisted_N71667 <- (Row.new_3 shared caption category)
        Control.Monad.void (ArrayList.add ((jget (this).rows)) (hoisted_N71667))
        (ArrayList.contains ((jget (this).categories)) category) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (ArrayList.add ((jget (this).categories)) category)
    pure ()


-- throws Exception
slider :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> String -> String -> Double -> Double -> Double -> Double -> String -> String -> IO (())
slider object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = jmethod object_ "slider" (\() -> (slider_impl (javaCast object_ :: GDSettingsDialog))) () a1 a2 a3 a4 a5 a6 a7 a8 a9

slider_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> String -> String -> Double -> Double -> Double -> Double -> String -> String -> IO (())
slider_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = (slider_impl (javaCast object_ :: GDSettingsDialog)) a1 a2 a3 a4 a5 a6 a7 a8 a9

slider_impl :: GDSettingsDialog -> GDInstructionState.GDInstructionState -> String -> String -> Double -> Double -> Double -> Double -> String -> String -> IO (())
slider_impl this state !id !label !low !high !initial !step !suffix !group = do
        hoisted_N71975 <- (GDSettingsDialogItem.new_8 (GDSettingsDialog.sLIDER) id low high step initial (jnewArray (0) javaNull) suffix)
        Control.Monad.void (GDSettingsDialog.add this state (hoisted_N71975) label group)
        pure ()


-- throws Exception
toggle :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> String -> String -> Bool -> String -> IO (())
toggle object_ a1 a2 a3 a4 a5 = jmethod object_ "toggle" (\() -> (toggle_impl (javaCast object_ :: GDSettingsDialog))) () a1 a2 a3 a4 a5

toggle_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> String -> String -> Bool -> String -> IO (())
toggle_super object_ a1 a2 a3 a4 a5 = (toggle_impl (javaCast object_ :: GDSettingsDialog)) a1 a2 a3 a4 a5

toggle_impl :: GDSettingsDialog -> GDInstructionState.GDInstructionState -> String -> String -> Bool -> String -> IO (())
toggle_impl this state !id !label !on !group = do
        hoisted_N72372 <- (GDSettingsDialogItem.new_8 (GDSettingsDialog.tOGGLE) id (0 :: Double) (1 :: Double) (1 :: Double) (Prelude.fromIntegral (if on then 1 else 0)) (jnewArray (0) javaNull) "")
        Control.Monad.void (GDSettingsDialog.add this state (hoisted_N72372) label group)
        pure ()


-- throws Exception
choice :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> String -> String -> String -> Int -> String -> IO (())
choice object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "choice" (\() -> (choice_impl (javaCast object_ :: GDSettingsDialog))) () a1 a2 a3 a4 a5 a6

choice_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> String -> String -> String -> Int -> String -> IO (())
choice_super object_ a1 a2 a3 a4 a5 a6 = (choice_impl (javaCast object_ :: GDSettingsDialog)) a1 a2 a3 a4 a5 a6

choice_impl :: GDSettingsDialog -> GDInstructionState.GDInstructionState -> String -> String -> String -> Int -> String -> IO (())
choice_impl this state !id !label !values !initial !group = do
        options <- (pure (jstringSplit values ","))
        hoisted_N72772 <- (GDSettingsDialogItem.new_8 (GDSettingsDialog.cHOICE) id (0 :: Double) (Prelude.fromIntegral (jint ((jlength options) - 1))) (1 :: Double) (Prelude.fromIntegral initial) options "")
        Control.Monad.void (GDSettingsDialog.add this state (hoisted_N72772) label group)
        pure ()


describe :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
describe object_ a1 a2 = jmethod object_ "describe" (\() -> (describe_impl (javaCast object_ :: GDSettingsDialog))) () a1 a2

describe_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
describe_super object_ a1 a2 = (describe_impl (javaCast object_ :: GDSettingsDialog)) a1 a2

describe_impl :: GDSettingsDialog -> String -> String -> IO (())
describe_impl this !id !text = do
        jpure ((jget (this).rows)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Row.Row) >>= \row -> javaIteration (pure ()) $ do
            when ((jget ((jget ((jget row)).item)).id) == id) $ do
                jset ((jget row)).description (jforceString (text))
        pure ()


reset :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
reset object_ a1 = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDSettingsDialog))) () a1

reset_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
reset_super object_ a1 = (reset_impl (javaCast object_ :: GDSettingsDialog)) a1

reset_impl :: GDSettingsDialog -> GDGameLayer.GDGameLayer -> IO (())
reset_impl this layer = do
        Control.Monad.void (ArrayList.clear ((jget (this).rows)))
        Control.Monad.void (ArrayList.clear ((jget (this).categories)))
        jset (this).lastInput ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).closed ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).movedField ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).changedField ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).clickedField (jforceString (""))
        Control.Monad.void (GDGameLayer.setVisible layer False)
        pure ()


open :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
open object_ a1 a2 = jmethod object_ "open" (\() -> (open_impl (javaCast object_ :: GDSettingsDialog))) () a1 a2

open_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
open_super object_ a1 a2 = (open_impl (javaCast object_ :: GDSettingsDialog)) a1 a2

open_impl :: GDSettingsDialog -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
open_impl this state layer = do
        when ((Prelude.not (jio (GDGameLayer.isVisible layer))) && (jget (this).freeze)) $ do
            jset (this).previousScale ((jget (state).timeScale))
            jset (state).timeScale ((0 :: Double))
        readIORef (this).pause >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            jset ((jget (state).dialogs)).active (jforceString ((jget (this).storage)))
        jset (this).pageField (0)
        jset (this).selection (0)
        jset (this).first (0)
        assignedValue <- (GDInstructionState.frameIndex state)
        jset (this).lastInput (assignedValue)
        jset (this).closed ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).clickedField (jforceString (""))
        Control.Monad.void (GDGameLayer.setVisible layer True)
        pure ()


close :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
close object_ a1 a2 = jmethod object_ "close" (\() -> (close_impl (javaCast object_ :: GDSettingsDialog))) () a1 a2

close_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
close_super object_ a1 a2 = (close_impl (javaCast object_ :: GDSettingsDialog)) a1 a2

close_impl :: GDSettingsDialog -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
close_impl this state layer = do
        readIORef (this).freeze >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            jset (state).timeScale ((jget (this).previousScale))
        assignedValue <- (GDInstructionState.frameIndex state)
        jset (this).closed (assignedValue)
        Control.Monad.void (GDGameLayer.setVisible layer False)
        pure ()


page :: (JavaObjectClass this_) => this_ -> IO (Int)
page object_ = jmethod object_ "page" (\() -> (page_impl (javaCast object_ :: GDSettingsDialog))) ()

page_super :: (JavaObjectClass this_) => this_ -> IO (Int)
page_super object_ = (page_impl (javaCast object_ :: GDSettingsDialog))

page_impl :: GDSettingsDialog -> IO (Int)
page_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).pageField)) :: Int32) :: Int))


rowCount :: (JavaObjectClass this_) => this_ -> IO (Int)
rowCount object_ = jmethod object_ "rowCount" (\() -> (rowCount_impl (javaCast object_ :: GDSettingsDialog))) ()

rowCount_super :: (JavaObjectClass this_) => this_ -> IO (Int)
rowCount_super object_ = (rowCount_impl (javaCast object_ :: GDSettingsDialog))

rowCount_impl :: GDSettingsDialog -> IO (Int)
rowCount_impl this = do
        (ArrayList.size ((jget (this).rows)))


wasClosed :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
wasClosed object_ a1 = jmethod object_ "wasClosed" (\() -> (wasClosed_impl (javaCast object_ :: GDSettingsDialog))) () a1

wasClosed_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
wasClosed_super object_ a1 = (wasClosed_impl (javaCast object_ :: GDSettingsDialog)) a1

wasClosed_impl :: GDSettingsDialog -> Int64 -> IO (Bool)
wasClosed_impl this !frame = do
        jpure (((jget (this).closed) == frame))


moved :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
moved object_ a1 = jmethod object_ "moved" (\() -> (moved_impl (javaCast object_ :: GDSettingsDialog))) () a1

moved_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
moved_super object_ a1 = (moved_impl (javaCast object_ :: GDSettingsDialog)) a1

moved_impl :: GDSettingsDialog -> Int64 -> IO (Bool)
moved_impl this !frame = do
        jpure (((jget (this).movedField) == frame))


changed :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
changed object_ a1 = jmethod object_ "changed" (\() -> (changed_impl (javaCast object_ :: GDSettingsDialog))) () a1

changed_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
changed_super object_ a1 = (changed_impl (javaCast object_ :: GDSettingsDialog)) a1

changed_impl :: GDSettingsDialog -> Int64 -> IO (Bool)
changed_impl this !frame = do
        jpure (((jget (this).changedField) == frame))


clicked :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
clicked object_ a1 = jmethod object_ "clicked" (\() -> (clicked_impl (javaCast object_ :: GDSettingsDialog))) () a1

clicked_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
clicked_super object_ a1 = (clicked_impl (javaCast object_ :: GDSettingsDialog)) a1

clicked_impl :: GDSettingsDialog -> String -> IO (Bool)
clicked_impl this !name = do
        jpure (((Prelude.not (Prelude.null name)) && (Prelude.map Data.Char.toLower (jget (this).clickedField) == Prelude.map Data.Char.toLower name)))


count :: (JavaObjectClass this_) => this_ -> IO (Int)
count object_ = jmethod object_ "count" (\() -> (count_impl (javaCast object_ :: GDSettingsDialog))) ()

count_super :: (JavaObjectClass this_) => this_ -> IO (Int)
count_super object_ = (count_impl (javaCast object_ :: GDSettingsDialog))

count_impl :: GDSettingsDialog -> IO (Int)
count_impl this = do
    javaCatchReturn $ do
        readIORef (this).pause >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength (jget (this).buttons))) :: Int32) :: Int) :: Int)
        (ArrayList.isEmpty ((jget (this).categories))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        count <- newIORef =<< jpure (0 :: Int)
        hoisted_N75043 <- (ArrayList.get ((jget (this).categories)) (jget (this).pageField))
        category <- jpure ((javaCast hoisted_N75043 :: String))
        jpure ((jget (this).rows)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Row.Row) >>= \row -> javaIteration (pure ()) $ do
            when ((jget ((jget row)).category) == category) $ do
                jset count (jint ((jget count) + 1))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget count)) :: Int32) :: Int))


row :: (JavaObjectClass this_) => this_ -> Int -> IO (Row.Row)
row object_ a1 = jmethod object_ "row" (\() -> (row_impl (javaCast object_ :: GDSettingsDialog))) () a1

row_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Row.Row)
row_super object_ a1 = (row_impl (javaCast object_ :: GDSettingsDialog)) a1

row_impl :: GDSettingsDialog -> Int -> IO (Row.Row)
row_impl this !index = do
    javaCatchReturn $ do
        hoisted_N75296 <- (ArrayList.get ((jget (this).categories)) (jget (this).pageField))
        category <- jpure ((javaCast hoisted_N75296 :: String))
        current <- newIORef =<< jpure (0 :: Int)
        jpure ((jget (this).rows)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Row.Row) >>= \row -> javaIteration (pure ()) $ do
            when (((jget ((jget row)).category) == category) && ((jpostIncrement current (jint . (+ 1))) == index)) $ do
                javaReturn ((jget row))
        javaThrow ((JavaException "IndexOutOfBoundsException" (jconcatStrings [("Settings row "), (javaToString index)])))


capacity :: (JavaObjectClass this_) => this_ -> IO (Int)
capacity object_ = jmethod object_ "capacity" (\() -> (capacity_impl (javaCast object_ :: GDSettingsDialog))) ()

capacity_super :: (JavaObjectClass this_) => this_ -> IO (Int)
capacity_super object_ = (capacity_impl (javaCast object_ :: GDSettingsDialog))

capacity_impl :: GDSettingsDialog -> IO (Int)
capacity_impl this = do
    javaCatchReturn $ do
        readIORef (this).pause >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral ((jlength (jget (this).buttons))) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmax (1) (jidiv ((jint ((jindex ((jget (this).bounds)) (22)) + (jindex ((jget (this).bounds)) (2))))) ((jint ((jindex ((jget (this).bounds)) (6)) + (jindex ((jget (this).bounds)) (2)))))))) :: Int32) :: Int))


top :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
top object_ a1 = jmethod object_ "top" (\() -> (top_impl (javaCast object_ :: GDSettingsDialog))) () a1

top_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
top_super object_ a1 = (top_impl (javaCast object_ :: GDSettingsDialog)) a1

top_impl :: GDSettingsDialog -> Int -> IO (Int)
top_impl this !index = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint ((jindex ((jget (this).bounds)) (4)) + (jint (((jint (index - (jget (this).first)))) * ((jint ((jindex ((jget (this).bounds)) (6)) + (jindex ((jget (this).bounds)) (2)))))))))) :: Int32) :: Int))


contains :: JavaArray (Int) -> Int -> Int -> Int -> IO (Bool)
contains bounds !offset !x !y = do
        jpure (((((x >= (jindex bounds (offset))) && (y >= (jindex bounds ((jint (offset + 1)))))) && (x < (jint ((jindex bounds (offset)) + (jindex bounds ((jint (offset + 2)))))))) && (y < (jint ((jindex bounds ((jint (offset + 1)))) + (jindex bounds ((jint (offset + 3)))))))))


-- throws Exception
adjust :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDSettingsDialogItem.GDSettingsDialogItem -> Double -> IO (())
adjust object_ a1 a2 a3 = jmethod object_ "adjust" (\() -> (adjust_impl (javaCast object_ :: GDSettingsDialog))) () a1 a2 a3

adjust_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDSettingsDialogItem.GDSettingsDialogItem -> Double -> IO (())
adjust_super object_ a1 a2 a3 = (adjust_impl (javaCast object_ :: GDSettingsDialog)) a1 a2 a3

adjust_impl :: GDSettingsDialog -> GDInstructionState.GDInstructionState -> GDSettingsDialogItem.GDSettingsDialogItem -> Double -> IO (())
adjust_impl this state item !desired = do
        previous <- jpure ((jget (item).value))
        Control.Monad.void (GDSettingsDialogItem.assign item desired)
        when (previous /= (jget (item).value)) $ do
            assignedValue <- (GDInstructionState.frameIndex state)
            jset (this).changedField (assignedValue)
            Control.Monad.void (Values.write ((jget (state).dialogs)) state this item)
        pure ()


select :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Int -> IO (())
select object_ a1 a2 = jmethod object_ "select" (\() -> (select_impl (javaCast object_ :: GDSettingsDialog))) () a1 a2

select_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> Int -> IO (())
select_super object_ a1 a2 = (select_impl (javaCast object_ :: GDSettingsDialog)) a1 a2

select_impl :: GDSettingsDialog -> GDInstructionState.GDInstructionState -> Int -> IO (())
select_impl this state !index = do
        readIORef (this).selection >>= \javaGuardValue_ -> when (javaGuardValue_ /= index) $ do
            assignedValue <- (GDInstructionState.frameIndex state)
            jset (this).movedField (assignedValue)
        jset (this).selection (index)
        jset (this).first ((jmax (0) (jmin (jget (this).first) (index))))
        when (index >= (jint ((jget (this).first) + (jio (GDSettingsDialog.capacity this))))) $ do
            hoisted_N77125 <- (GDSettingsDialog.capacity this)
            jset (this).first ((jint ((jint (index - hoisted_N77125)) + 1)))
        pure ()


-- throws Exception
input :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input object_ a1 a2 = jmethod object_ "input" (\() -> (input_impl (javaCast object_ :: GDSettingsDialog))) () a1 a2

input_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input_super object_ a1 a2 = (input_impl (javaCast object_ :: GDSettingsDialog)) a1 a2

input_impl :: GDSettingsDialog -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input_impl this state layer = do
    javaCatchReturn $ do
        frame <- (GDInstructionState.frameIndex state)
        readIORef (this).lastInput >>= \javaGuardValue_ -> when (javaGuardValue_ == frame) $ do
            javaReturn (())
        jset (this).lastInput (frame)
        jset (this).clickedField (jforceString (""))
        (GDGameLayer.isVisible layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        px <- (GDInstructionState.dialogCoordinate state layer True)
        py <- (GDInstructionState.dialogCoordinate state layer False)
        when ((((jget (this).closeOnEscape) && (jio (GDInstructionState.justPressed state "Escape")))) || (((Prelude.not (jget (this).pause)) && (jio (GDSettingsDialog.contains (jget (this).bounds) 11 px py))))) $ do
            Control.Monad.void (GDSettingsDialog.close this state layer)
            javaReturn (())
        readIORef (this).pause >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            (GDSettingsDialog.contains (jget (this).bounds) 15 px py) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                jpure ((jget (this).rows)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Row.Row) >>= \row -> javaIteration (pure ()) $ do
                    Control.Monad.void (GDSettingsDialog.adjust this state (jget ((jget row)).item) (jget ((jget ((jget row)).item)).initial))
                javaReturn (())
            when (((((jio (ArrayList.size ((jget (this).categories)))) > 1) && (py >= (jindex ((jget (this).bounds)) (8)))) && (py < (jint ((jindex ((jget (this).bounds)) (8)) + (jindex ((jget (this).bounds)) (10)))))) && (px >= (jindex ((jget (this).bounds)) (7)))) $ do
                requested <- jpure ((jidiv ((jint (px - (jindex ((jget (this).bounds)) (7))))) ((jint ((jindex ((jget (this).bounds)) (9)) + (jindex ((jget (this).bounds)) (2)))))))
                when ((requested < (jio (ArrayList.size ((jget (this).categories))))) && (requested /= (jget (this).pageField))) $ do
                    jset (this).pageField (requested)
                    jset (this).first (0)
                    jset (this).selection (0)
                    jset (this).movedField (frame)
                javaReturn (())
        count <- (GDSettingsDialog.count this)
        when (count == 0) $ do
            javaReturn (())
        (GDInstructionState.justPressed state "Up") >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (GDInstructionState.justPressed state "w"))) $ do
            Control.Monad.void (GDSettingsDialog.select this state (jirem ((jint ((jint ((jget (this).selection) + count)) - 1))) count))
        (GDInstructionState.justPressed state "Down") >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (GDInstructionState.justPressed state "s"))) $ do
            Control.Monad.void (GDSettingsDialog.select this state (jirem ((jint ((jget (this).selection) + 1))) count))
        left <- jpure ((jindex ((jget (this).bounds)) (3)))
        width <- jpure ((jindex ((jget (this).bounds)) (5)))
        hit <- newIORef =<< jpure (False :: Bool)
        when ((px >= left) && (px < (jint (left + width)))) $ do
            Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [(jget (this).first) .. (jmin (count) (jint ((jget (this).first) + (jio (GDSettingsDialog.capacity this))))) - 1] $ \i -> javaIteration (pure ()) $ do
                when ((py >= (jio (GDSettingsDialog.top this i))) && (py < (jint ((jio (GDSettingsDialog.top this i)) + (jindex ((jget (this).bounds)) (6)))))) $ do
                    Control.Monad.void (GDSettingsDialog.select this state i)
                    jset hit (True)
                    throwIO JavaBreak
        hoisted_N79565 <- (GDInstructionState.justPressed state "Return")
        confirm <- jpure ((hoisted_N79565 || (jio (GDInstructionState.justPressed state "Space"))))
        readIORef (this).pause >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            readIORef hit >>= \javaGuardValue_ -> when (javaGuardValue_ || confirm) $ do
                jset (this).clickedField ((jindex ((jget (this).buttons)) ((jget (this).selection))))
                Control.Monad.void (GDSettingsDialog.close this state layer)
            javaReturn (())
        hoisted_N79825 <- (GDInstructionState.justPressed state "Left")
        previous <- jpure ((hoisted_N79825 || (jio (GDInstructionState.justPressed state "a"))))
        hoisted_N79917 <- (GDInstructionState.justPressed state "Right")
        next <- jpure ((hoisted_N79917 || (jio (GDInstructionState.justPressed state "d"))))
        when ((((Prelude.not (jget hit)) && (Prelude.not previous)) && (Prelude.not next)) && (Prelude.not confirm)) $ do
            javaReturn (())
        hoisted_N80105 <- (GDSettingsDialog.row this (jget (this).selection))
        item <- jpure ((jget (hoisted_N80105).item))
        readIORef (item).kind >>= \javaGuardValue_ -> if (javaGuardValue_ == GDSettingsDialog.tOGGLE) then do
            Control.Monad.void (GDSettingsDialog.adjust this state item (Prelude.fromIntegral (if ((jget (item).value) >= 0.5) then 0 else 1)))
        else readIORef (item).kind >>= \javaGuardValue_ -> if (javaGuardValue_ == GDSettingsDialog.cHOICE) then do
            step <- jpure ((if (previous || ((jget hit) && (px < (jint (left + (jidiv (jint (width * 3)) 5)))))) then (Prelude.negate 1) else 1))
            size <- jpure ((jlength (jget (item).choices)))
            when (size > 0) $ do
                Control.Monad.void (GDSettingsDialog.adjust this state item (Prelude.fromIntegral (jirem ((jint ((jint ((jd2i (jget (item).value)) + size)) + step))) size)))
        else readIORef hit >>= \javaGuardValue_ -> if javaGuardValue_ then do
            sliderLeft <- jpure ((jint (left + (jidiv width 2))))
            fraction <- jpure ((((Prelude.fromIntegral ((jint (px - sliderLeft))))) / (Prelude.fromIntegral (jmax (1) (jint ((jidiv width 2) - 100))))))
            hoisted_N80664 <- jpure ((jget (item).low))
            hoisted_N80697 <- jpure ((jget (item).high))
            hoisted_N80716 <- jpure ((jget (item).low))
            Control.Monad.void (GDSettingsDialog.adjust this state item (hoisted_N80664 + (((hoisted_N80697 - hoisted_N80716)) * (jmax (0 :: Double) (jmin (1 :: Double) (fraction))))))
        else when (Prelude.not confirm) $ do
            Control.Monad.void (GDSettingsDialog.adjust this state item ((jget (item).value) + ((if previous then (Prelude.negate (jget (item).step)) else (jget (item).step)))))
    pure ()


box :: Graphics.Graphics -> Int -> Int -> Int -> Int -> Int -> IO (())
box g !left !top !w !h !color = do
    javaCatchReturn $ do
        when ((w <= 0) || (h <= 0)) $ do
            javaReturn (())
        Control.Monad.void (Graphics.setColor_j1 g ((0xff000000 - 0x100000000) Data.Bits..|. color))
        when ((w < 12) || (h < 12)) $ do
            Control.Monad.void (Graphics.fillRect g left top w h)
            javaReturn (())
        Control.Monad.void (Graphics.fillRect g left (jint (top + 4)) w (jint (h - 8)))
        Control.Monad.void (Graphics.fillRect g (jint (left + 1)) (jint (top + 2)) (jint (w - 2)) 2)
        Control.Monad.void (Graphics.fillRect g (jint (left + 1)) (jint ((jint (top + h)) - 4)) (jint (w - 2)) 2)
        Control.Monad.void (Graphics.fillRect g (jint (left + 2)) (jint (top + 1)) (jint (w - 4)) 1)
        Control.Monad.void (Graphics.fillRect g (jint (left + 2)) (jint ((jint (top + h)) - 2)) (jint (w - 4)) 1)
        Control.Monad.void (Graphics.fillRect g (jint (left + 4)) top (jint (w - 8)) 1)
        Control.Monad.void (Graphics.fillRect g (jint (left + 4)) (jint ((jint (top + h)) - 1)) (jint (w - 8)) 1)
    pure ()


text :: Graphics.Graphics -> String -> Int -> Int -> Int -> IO (())
text g !label !left !middle !color = do
        Control.Monad.void (Graphics.setColor_j1 g ((0xff000000 - 0x100000000) Data.Bits..|. color))
        hoisted_N82507 <- (Font.getHeight ((jio (Graphics.getFont g))))
        Control.Monad.void (Graphics.drawString g label left (jint (middle - (jidiv hoisted_N82507 2))) (Graphics.tOP Data.Bits..|. Graphics.lEFT))
        pure ()


center :: Graphics.Graphics -> String -> Int -> Int -> IO (())
center g !label !x !middle = do
        hoisted_N82781 <- (Font.stringWidth ((jio (Graphics.getFont g))) label)
        Control.Monad.void (GDSettingsDialog.text g label (jint (x - (jidiv hoisted_N82781 2))) middle 0xffffff)
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDSettingsDialog))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDSettingsDialog)) a1 a2 a3

paint_impl :: GDSettingsDialog -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this graphics !x !y = do
        original <- (Graphics.getFont graphics)
        color <- (Graphics.getColor graphics)
        width <- jpure ((jindex ((jget (this).bounds)) (0)))
        height <- jpure ((jindex ((jget (this).bounds)) (1)))
        accent <- jpure ((if (jget (this).pause) then 0x9959ba else 0x316eaf))
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (Graphics.setFont graphics original)
            Control.Monad.void (Graphics.setColor_j1 graphics color)
            ) $ do
            Control.Monad.void (GDSettingsDialog.box graphics (jint (x + 16)) (jint (y + 16)) (jint (width - 32)) (jint (height - 32)) 0x172640)
            hoisted_N83462 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) 30)
            Control.Monad.void (Graphics.setFont graphics (hoisted_N83462))
            Control.Monad.void (GDSettingsDialog.center graphics (jget (this).title) (jint (x + (jidiv width 2))) (jint (y + 58)))
            hoisted_N83651 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) 22)
            Control.Monad.void (Graphics.setFont graphics (hoisted_N83651))
            readIORef (this).pause >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (GDSettingsDialog.box graphics (jint (x + (jindex ((jget (this).bounds)) (11)))) (jint (y + (jindex ((jget (this).bounds)) (12)))) (jindex ((jget (this).bounds)) (13)) (jindex ((jget (this).bounds)) (14)) 0x953a64)
                Control.Monad.void (GDSettingsDialog.center graphics "X" (jint ((jint (x + (jindex ((jget (this).bounds)) (11)))) + (jidiv (jindex ((jget (this).bounds)) (13)) 2))) (jint ((jint (y + (jindex ((jget (this).bounds)) (12)))) + (jidiv (jindex ((jget (this).bounds)) (14)) 2))))
                (ArrayList.size ((jget (this).categories))) >>= \javaGuardValue_ -> when (javaGuardValue_ > 1) $ do
                    forM_ [0 .. (jio (ArrayList.size ((jget (this).categories)))) - 1] $ \i -> javaIteration (pure ()) $ do
                        left <- jpure ((jint ((jint (x + (jindex ((jget (this).bounds)) (7)))) + (jint (i * ((jint ((jindex ((jget (this).bounds)) (9)) + (jindex ((jget (this).bounds)) (2))))))))))
                        Control.Monad.void (GDSettingsDialog.box graphics left (jint (y + (jindex ((jget (this).bounds)) (8)))) (jindex ((jget (this).bounds)) (9)) (jindex ((jget (this).bounds)) (10)) (if (i == (jget (this).pageField)) then accent else 0x324763))
                        hoisted_N84545 <- (ArrayList.get ((jget (this).categories)) i)
                        Control.Monad.void (GDSettingsDialog.center graphics (javaCast hoisted_N84545 :: String) (jint (left + (jidiv (jindex ((jget (this).bounds)) (9)) 2))) (jint ((jint (y + (jindex ((jget (this).bounds)) (8)))) + (jidiv (jindex ((jget (this).bounds)) (10)) 2))))
                Control.Monad.void (GDSettingsDialog.box graphics (jint (x + (jindex ((jget (this).bounds)) (15)))) (jint (y + (jindex ((jget (this).bounds)) (16)))) (jindex ((jget (this).bounds)) (17)) (jindex ((jget (this).bounds)) (18)) 0x804666)
                Control.Monad.void (GDSettingsDialog.center graphics (jget (this).resetLabel) (jint ((jint (x + (jindex ((jget (this).bounds)) (15)))) + (jidiv (jindex ((jget (this).bounds)) (17)) 2))) (jint ((jint (y + (jindex ((jget (this).bounds)) (16)))) + (jidiv (jindex ((jget (this).bounds)) (18)) 2))))
                when ((((jio (GDSettingsDialog.count this)) > 0) && (Prelude.not (Prelude.null (jget ((jio (GDSettingsDialog.row this (jget (this).selection)))).description)))) && (width > 700)) $ do
                    hoisted_N85352 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_PLAIN) 18)
                    Control.Monad.void (Graphics.setFont graphics (hoisted_N85352))
                    hoisted_N85455 <- (GDSettingsDialog.row this (jget (this).selection))
                    Control.Monad.void (GDSettingsDialog.text graphics (jget (hoisted_N85455).description) (jint ((jint ((jint (x + (jindex ((jget (this).bounds)) (15)))) + (jindex ((jget (this).bounds)) (17)))) + 14)) (jint ((jint (y + (jindex ((jget (this).bounds)) (16)))) + (jidiv (jindex ((jget (this).bounds)) (18)) 2))) 0xbbcde4)
                    hoisted_N85686 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) 22)
                    Control.Monad.void (Graphics.setFont graphics (hoisted_N85686))
            left <- jpure ((jint (x + (jindex ((jget (this).bounds)) (3)))))
            w <- jpure ((jindex ((jget (this).bounds)) (5)))
            h <- jpure ((jindex ((jget (this).bounds)) (6)))
            forM_ [(jget (this).first) .. (jmin (jio (GDSettingsDialog.count this)) (jint ((jget (this).first) + (jio (GDSettingsDialog.capacity this))))) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N85978 <- (GDSettingsDialog.top this i)
                top <- jpure ((jint (y + hoisted_N85978)))
                middle <- jpure ((jint (top + (jidiv h 2))))
                Control.Monad.void (GDSettingsDialog.box graphics left top w h (if (i == (jget (this).selection)) then accent else 0x2a415e))
                readIORef (this).pause >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    Control.Monad.void (GDSettingsDialog.center graphics (jindex ((jget (this).buttons)) (i)) (jint (left + (jidiv w 2))) middle)
                else do
                    row <- (GDSettingsDialog.row this i)
                    item <- jpure ((jget (row).item))
                    Control.Monad.void (GDSettingsDialog.text graphics (jget (row).caption) (jint (left + 16)) middle 0xffffff)
                    readIORef (item).kind >>= \javaGuardValue_ -> if (javaGuardValue_ == GDSettingsDialog.sLIDER) then do
                        track <- jpure ((jint (left + (jidiv w 2))))
                        range <- jpure ((jint ((jidiv w 2) - 100)))
                        hoisted_N87121 <- jpure ((jget (item).value))
                        hoisted_N87140 <- jpure ((jget (item).low))
                        fill <- jpure ((jint (Prelude.fromIntegral (jroundd ((((Prelude.fromIntegral range)) * ((hoisted_N87121 - hoisted_N87140))) / (jmax (0.000001) ((jget (item).high) - (jget (item).low))))))))
                        Control.Monad.void (GDSettingsDialog.box graphics track (jint (middle - 4)) range 8 0x101c2b)
                        when (fill > 0) $ do
                            Control.Monad.void (GDSettingsDialog.box graphics track (jint (middle - 4)) fill 8 0x88d9ed)
                        Control.Monad.void (Graphics.setColor_j1 graphics (0xffffffff - 0x100000000))
                        Control.Monad.void (Graphics.fillArc graphics (jint ((jint (track + fill)) - 8)) (jint (middle - 8)) 16 16 0 360)
                        hoisted_N87604 <- (GDSettingsDialogItem.label item)
                        Control.Monad.void (GDSettingsDialog.center graphics (hoisted_N87604) (jint ((jint (left + w)) - 51)) middle)
                    else readIORef (item).kind >>= \javaGuardValue_ -> if (javaGuardValue_ == GDSettingsDialog.tOGGLE) then do
                        Control.Monad.void (GDSettingsDialog.box graphics (jint ((jint (left + w)) - 108)) (jint (top + 14)) 90 (jint (h - 28)) (if ((jget (item).value) >= 0.5) then 0x267958 else 0x536079))
                        hoisted_N86846 <- (GDSettingsDialogItem.label item)
                        Control.Monad.void (GDSettingsDialog.center graphics (hoisted_N86846) (jint ((jint (left + w)) - 63)) middle)
                    else do
                        hoisted_N86566 <- (GDSettingsDialogItem.label item)
                        Control.Monad.void (GDSettingsDialog.center graphics (jconcatStrings [("<  "), (hoisted_N86566), ("  >")]) (jint (left + (jidiv (jint (3 * w)) 4))) middle)
        pure ()

-- Java nested class Values: move it to its own module Values
-- Java nested class GDSettingsDialogItem: move it to its own module GDSettingsDialogItem
-- Java nested class Row: move it to its own module Row

