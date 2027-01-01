{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDCharacterSelector where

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
import qualified GDCharacterSelectorCard -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified GDSettingsDialog -- same package or java.lang
import qualified Image -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage

default (Int, Int64, Double)

data GDCharacterSelector = GDCharacterSelector
    { header_ :: JavaHeader
    , cards :: IORef (ArrayList.ArrayList)
    , labels :: IORef (JavaArray (String))
    , bounds :: IORef (JavaArray (Int))
    , animations :: IORef (JavaArray (JavaArray (String)))
    , focusedField :: IORef (Int)
    , selectedField :: IORef (String)
    , lockedChoiceField :: IORef (String)
    , selectedFrame :: IORef (Int64)
    , lockedFrame :: IORef (Int64)
    , inputFrame :: IORef (Int64)
    }

instance JavaNull GDCharacterSelector where
    javaNull = javaNullRecord "GDCharacterSelector"

instance JavaEquals GDCharacterSelector where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDCharacterSelector where
    (==) = jrecordEquals

instance JavaObjectClass GDCharacterSelector where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDCharacterSelector"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "cards" GDCharacterSelector a where
    jfieldOf object = object.cards

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "labels" GDCharacterSelector a where
    jfieldOf object = object.labels

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "bounds" GDCharacterSelector a where
    jfieldOf object = object.bounds

instance (a ~ (JavaArray (JavaArray (String)))) => JavaFieldOf.JFieldOf "animations" GDCharacterSelector a where
    jfieldOf object = object.animations

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "focusedField" GDCharacterSelector a where
    jfieldOf object = object.focusedField

instance (a ~ (String)) => JavaFieldOf.JFieldOf "selectedField" GDCharacterSelector a where
    jfieldOf object = object.selectedField

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lockedChoiceField" GDCharacterSelector a where
    jfieldOf object = object.lockedChoiceField

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "selectedFrame" GDCharacterSelector a where
    jfieldOf object = object.selectedFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "lockedFrame" GDCharacterSelector a where
    jfieldOf object = object.lockedFrame

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "inputFrame" GDCharacterSelector a where
    jfieldOf object = object.inputFrame

eMPTY :: GDCharacterSelector
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_3 (jnewArray (0) javaNull) (jnewArray (0) 0 :: JavaArray (Int)) (jnewArray (0) javaNull)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDCharacterSelector
newRecord_ = do
    header_ <- newJavaHeader
    cards <- newIORef javaNull
    labels <- newIORef javaNull
    bounds <- newIORef javaNull
    animations <- newIORef javaNull
    focusedField <- newIORef 0
    selectedField <- newIORef ""
    lockedChoiceField <- newIORef ""
    selectedFrame <- newIORef 0
    lockedFrame <- newIORef 0
    inputFrame <- newIORef 0
    let this = GDCharacterSelector header_ cards labels bounds animations focusedField selectedField lockedChoiceField selectedFrame lockedFrame inputFrame
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "find" (\() -> find_impl this)
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "confirm" (\() -> confirm_impl this)
    jregisterMethod header_ "input" (\() -> input_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "selected" (\() -> selected_impl this)
    jregisterMethod header_ "lockedChoice" (\() -> lockedChoice_impl this)
    jregisterMethod header_ "focused" (\() -> focused_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDCharacterSelector -> IO ()
initFields_ this = do
    jset this.cards =<< (ArrayList.new_)
    jset this.selectedField ("")
    jset this.lockedChoiceField ("")
    jset this.selectedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.lockedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.inputFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    pure ()

new_3 :: JavaArray (String) -> JavaArray (Int) -> JavaArray (JavaArray (String)) -> IO GDCharacterSelector
new_3 labels bounds animations = do
    this <- newRecord_
    init_3 this labels bounds animations
    pure this

init_3 :: GDCharacterSelector -> JavaArray (String) -> JavaArray (Int) -> JavaArray (JavaArray (String)) -> IO ()
init_3 this labels bounds animations = do
        initFields_ this
        jset (this).labels (labels)
        jset (this).bounds (bounds)
        jset (this).animations (animations)
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDCharacterSelector))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDCharacterSelector))

reset_impl :: GDCharacterSelector -> IO (())
reset_impl this = do
        Control.Monad.void (ArrayList.clear ((jget (this).cards)))
        jset (this).focusedField (0)
        jset (this).selectedField (jforceString (""))
        jset (this).lockedChoiceField (jforceString (""))
        jset (this).selectedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).lockedFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).inputFrame ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        pure ()


find :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
find object_ a1 = jmethod object_ "find" (\() -> (find_impl (javaCast object_ :: GDCharacterSelector))) () a1

find_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
find_super object_ a1 = (find_impl (javaCast object_ :: GDCharacterSelector)) a1

find_impl :: GDCharacterSelector -> String -> IO (Int)
find_impl this !id = do
    javaCatchReturn $ do
        forM_ [0 .. (jio (ArrayList.size ((jget (this).cards)))) - 1] $ \index -> javaIteration (pure ()) $ do
            when (id == (jget ((jio (ArrayList.get ((jget (this).cards)) index))).id)) $ do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (index) :: Int32) :: Int) :: Int)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.negate 1)) :: Int32) :: Int))


-- throws Exception
add :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDCharacterSelectorCard.GDCharacterSelectorCard -> IO (())
add object_ a1 a2 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: GDCharacterSelector))) () a1 a2

add_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDCharacterSelectorCard.GDCharacterSelectorCard -> IO (())
add_super object_ a1 a2 = (add_impl (javaCast object_ :: GDCharacterSelector)) a1 a2

add_impl :: GDCharacterSelector -> GDInstructionState.GDInstructionState -> GDCharacterSelectorCard.GDCharacterSelectorCard -> IO (())
add_impl this state card = do
        Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).animations)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \frames -> javaIteration (pure ()) $ do
            when (((jlength (jget frames)) > 1) && ((jindex ((jget frames)) (0)) == (jget (card).animation))) $ do
                jset (card).images ((jnewArray ((jint ((jlength (jget frames)) - 1))) javaNull))
                forM_ [1 .. (jlength (jget frames)) - 1] $ \i -> javaIteration (pure ()) $ do
                    hoisted_N67558 <- jpure ((jget (card).images))
                    hoisted_N67582 <- (GDInstructionState.worldImage state (jindex ((jget frames)) (i)))
                    jsetIndex hoisted_N67558 ((jint (i - 1))) ((jindex hoisted_N67582 (0)))
                throwIO JavaBreak
        index <- (GDCharacterSelector.find this (jget (card).id))
        if (index < 0) then do
            Control.Monad.void (ArrayList.add ((jget (this).cards)) card)
        else do
            Control.Monad.void (ArrayList.set ((jget (this).cards)) index card)
        pure ()


confirm :: (JavaObjectClass this_) => this_ -> GDCharacterSelectorCard.GDCharacterSelectorCard -> Int64 -> IO (())
confirm object_ a1 a2 = jmethod object_ "confirm" (\() -> (confirm_impl (javaCast object_ :: GDCharacterSelector))) () a1 a2

confirm_super :: (JavaObjectClass this_) => this_ -> GDCharacterSelectorCard.GDCharacterSelectorCard -> Int64 -> IO (())
confirm_super object_ a1 a2 = (confirm_impl (javaCast object_ :: GDCharacterSelector)) a1 a2

confirm_impl :: GDCharacterSelector -> GDCharacterSelectorCard.GDCharacterSelectorCard -> Int64 -> IO (())
confirm_impl this card !frame = do
        readIORef (card).locked >>= \javaGuardValue_ -> if javaGuardValue_ then do
            jset (this).lockedChoiceField (jforceString ((jget (card).id)))
            jset (this).lockedFrame (frame)
        else do
            jset (this).selectedField (jforceString ((jget (card).id)))
            jset (this).selectedFrame (frame)
        pure ()


input :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input object_ a1 a2 = jmethod object_ "input" (\() -> (input_impl (javaCast object_ :: GDCharacterSelector))) () a1 a2

input_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input_super object_ a1 a2 = (input_impl (javaCast object_ :: GDCharacterSelector)) a1 a2

input_impl :: GDCharacterSelector -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input_impl this state layer = do
    javaCatchReturn $ do
        frame <- (GDInstructionState.frameIndex state)
        when ((((jget (this).inputFrame) == frame) || (jio (ArrayList.isEmpty ((jget (this).cards))))) || (Prelude.not (jio (GDGameLayer.isVisible layer)))) $ do
            javaReturn (())
        jset (this).inputFrame (frame)
        hit <- (GDInstructionState.titleHit state layer (jget (this).bounds))
        if (((hit == 0) || (jio (GDInstructionState.justPressed state "Left"))) || (jio (GDInstructionState.justPressed state "a"))) then do
            hoisted_N68741 <- jpure ((jget (this).focusedField))
            hoisted_N68752 <- (ArrayList.size ((jget (this).cards)))
            hoisted_N68778 <- (ArrayList.size ((jget (this).cards)))
            jset (this).focusedField ((jirem ((jint ((jint (hoisted_N68741 + hoisted_N68752)) - 1))) hoisted_N68778))
        else when (((hit == 1) || (jio (GDInstructionState.justPressed state "Right"))) || (jio (GDInstructionState.justPressed state "d"))) $ do
            hoisted_N68661 <- jpure ((jget (this).focusedField))
            hoisted_N68678 <- (ArrayList.size ((jget (this).cards)))
            jset (this).focusedField ((jirem ((jint (hoisted_N68661 + 1))) hoisted_N68678))
        when ((((hit == 2) || (jio (GDInstructionState.justPressed state "Return"))) || (jio (GDInstructionState.justPressed state "Space"))) || (jio (GDInstructionState.justPressed state "NumpadReturn"))) $ do
            hoisted_N68927 <- (ArrayList.get ((jget (this).cards)) (jget (this).focusedField))
            Control.Monad.void (GDCharacterSelector.confirm this (hoisted_N68927) (frame))
    pure ()


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
process object_ a1 a2 a3 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: GDCharacterSelector))) () a1 a2 a3

process_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
process_super object_ a1 a2 a3 = (process_impl (javaCast object_ :: GDCharacterSelector)) a1 a2 a3

process_impl :: GDCharacterSelector -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> String -> IO (Bool)
process_impl this data_ layer !operation = do
    javaCatchReturn $ do
        frame <- (GDInstructionState.frameIndex ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)))
        when (("WasItemSelected" == operation) || ("WasLockedItemChosen" == operation)) $ do
            Control.Monad.void (GDCharacterSelector.input this (jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state) layer)
            javaReturn ((if ("WasItemSelected" == operation) then ((jget (this).selectedFrame) == frame) else ((jget (this).lockedFrame) == frame)) :: Bool)
        hoisted_N69327 <- (GDInstruction.p data_ 1)
        id <- (GDInstruction.text data_ (hoisted_N69327))
        when ("AddItem" == operation) $ do
            hoisted_N69414 <- jpure ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state))
            hoisted_N69468 <- (GDInstruction.p data_ 2)
            hoisted_N69451 <- (GDInstruction.text data_ (hoisted_N69468))
            hoisted_N69510 <- (GDInstruction.p data_ 3)
            hoisted_N69493 <- (GDInstruction.text data_ (hoisted_N69510))
            hoisted_N69552 <- (GDInstruction.p data_ 4)
            hoisted_N69535 <- (GDInstruction.text data_ (hoisted_N69552))
            hoisted_N69430 <- (GDCharacterSelectorCard.new_4 id (hoisted_N69451) (hoisted_N69493) (hoisted_N69535))
            Control.Monad.void (GDCharacterSelector.add this (hoisted_N69414) (hoisted_N69430))
            javaReturn (True :: Bool)
        index <- (GDCharacterSelector.find this id)
        when (index < 0) $ do
            javaReturn (False :: Bool)
        card <- (fmap (\value_ -> javaCast value_ :: GDCharacterSelectorCard.GDCharacterSelectorCard) (ArrayList.get ((jget (this).cards)) index))
        case operation of
            switchValue | switchValue == "SetItemStats" -> do
                forM_ [0 .. (jlength (jget (card).stats)) - 1] $ \i -> javaIteration (pure ()) $ do
                    hoisted_N69798 <- jpure ((jget (card).stats))
                    hoisted_N69877 <- (GDInstruction.n data_ (jint (i + 2)))
                    jsetIndex hoisted_N69798 (i) ((jmax (0) (jmin (100) (Prelude.fromInteger (jnumericInteger (jroundd (hoisted_N69877)))))))
                pure ()
            switchValue | switchValue == "LockItem" -> do
                hoisted_N70067 <- (GDInstruction.p data_ 2)
                jset (card).locked (((Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower (hoisted_N70067)) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower (jio (GDInstruction.p data_ 2)))))
                hoisted_N70159 <- (GDInstruction.n data_ 3)
                jset (card).price ((jd2i hoisted_N70159))
                pure ()
            switchValue | switchValue == "SelectItem" -> do
                jset (this).selectedField (jforceString (id))
                jset (this).focusedField (index)
                pure ()
            switchValue | switchValue == "FocusItem" -> do
                jset (this).focusedField (index)
                pure ()
            switchValue | switchValue == "ChooseItem" -> do
                Control.Monad.void (GDCharacterSelector.confirm this card (frame))
                pure ()
            switchValue | switchValue == "IsItemLocked" -> do
                javaReturn ((jget (card).locked) :: Bool)
            _ -> do
                javaReturn (False :: Bool)
        jpure (True)


selected :: (JavaObjectClass this_) => this_ -> IO (String)
selected object_ = jmethod object_ "selected" (\() -> (selected_impl (javaCast object_ :: GDCharacterSelector))) ()

selected_super :: (JavaObjectClass this_) => this_ -> IO (String)
selected_super object_ = (selected_impl (javaCast object_ :: GDCharacterSelector))

selected_impl :: GDCharacterSelector -> IO (String)
selected_impl this = do
        jpure ((jget (this).selectedField))


lockedChoice :: (JavaObjectClass this_) => this_ -> IO (String)
lockedChoice object_ = jmethod object_ "lockedChoice" (\() -> (lockedChoice_impl (javaCast object_ :: GDCharacterSelector))) ()

lockedChoice_super :: (JavaObjectClass this_) => this_ -> IO (String)
lockedChoice_super object_ = (lockedChoice_impl (javaCast object_ :: GDCharacterSelector))

lockedChoice_impl :: GDCharacterSelector -> IO (String)
lockedChoice_impl this = do
        jpure ((jget (this).lockedChoiceField))


focused :: (JavaObjectClass this_) => this_ -> IO (String)
focused object_ = jmethod object_ "focused" (\() -> (focused_impl (javaCast object_ :: GDCharacterSelector))) ()

focused_super :: (JavaObjectClass this_) => this_ -> IO (String)
focused_super object_ = (focused_impl (javaCast object_ :: GDCharacterSelector))

focused_impl :: GDCharacterSelector -> IO (String)
focused_impl this = do
        hoisted_N70624 <- (ArrayList.isEmpty ((jget (this).cards)))
        jpure ((if hoisted_N70624 then "" else (jget ((jio (ArrayList.get ((jget (this).cards)) (jget (this).focusedField)))).id)))


button :: Graphics.Graphics -> JavaArray (Int) -> Int -> Int -> Int -> String -> IO (())
button g bounds !index !x !y !label = do
        start <- jpure ((jint (2 + (jint (index * 4)))))
        left <- jpure ((jint (x + (jindex bounds (start)))))
        top <- jpure ((jint (y + (jindex bounds ((jint (start + 1)))))))
        width <- jpure ((jindex bounds ((jint (start + 2)))))
        height <- jpure ((jindex bounds ((jint (start + 3)))))
        Control.Monad.void (GDSettingsDialog.box g left top width height 0x3967a0)
        Control.Monad.void (GDSettingsDialog.center g label (jint (left + (jidiv width 2))) (jint (top + (jidiv height 2))))
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDCharacterSelector))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDCharacterSelector)) a1 a2 a3

paint_impl :: GDCharacterSelector -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this g !x !y = do
    javaCatchReturn $ do
        (ArrayList.isEmpty ((jget (this).cards))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        original <- (Graphics.getFont g)
        color <- (Graphics.getColor g)
        flip Control.Exception.finally (do
            Control.Monad.void (Graphics.setFont g original)
            Control.Monad.void (Graphics.setColor g color)
            ) $ do
            center <- jpure ((jint (x + (jidiv (jindex ((jget (this).bounds)) (0)) 2))))
            Control.Monad.void (GDSettingsDialog.box g x y (jindex ((jget (this).bounds)) (0)) (jindex ((jget (this).bounds)) (1)) 0x14263e)
            hoisted_N71739 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) 32)
            Control.Monad.void (Graphics.setFont g (hoisted_N71739))
            Control.Monad.void (GDSettingsDialog.center g (jindex ((jget (this).labels)) (0)) center (jint (y + 66)))
            forM_ [(Prelude.negate 1) .. 1] $ \delta -> javaIteration (pure ()) $ do
                when ((Prelude.abs delta) >= (jio (ArrayList.size ((jget (this).cards))))) $ do
                    throwIO JavaContinue
                hoisted_N72004 <- jpure ((jget (this).focusedField))
                hoisted_N72024 <- (ArrayList.size ((jget (this).cards)))
                hoisted_N71983 <- (Math.floorMod (jint (hoisted_N72004 + delta)) (hoisted_N72024))
                card <- (fmap (\value_ -> javaCast value_ :: GDCharacterSelectorCard.GDCharacterSelectorCard) (ArrayList.get ((jget (this).cards)) (hoisted_N71983)))
                mid <- jpure ((jint (center + (jint (delta * 258)))))
                top <- jpure ((jint ((jint (y + 128)) + (jint (28 * (Prelude.abs delta))))))
                width <- jpure ((if (delta == 0) then 268 else 190))
                height <- jpure ((if (delta == 0) then 362 else 304))
                Control.Monad.void (GDSettingsDialog.box g (jint ((jint (mid - (jidiv width 2))) - 3)) (jint (top - 3)) (jint (width + 6)) (jint (height + 6)) (if (delta == 0) then 0xe9c064 else 0x344869))
                Control.Monad.void (GDSettingsDialog.box g (jint (mid - (jidiv width 2))) top width height 0x223957)
                when ((jlength (jget (card).images)) > 0) $ do
                    hoisted_N72700 <- jpure ((jget (card).images))
                    hoisted_N72647 <- jcurrentTimeMillis
                    image <- jpure ((jindex hoisted_N72700 ((jint (Prelude.fromIntegral ((jlrem ((jldiv hoisted_N72647 120)) (Prelude.fromIntegral (jlength (jget (card).images))))))))))
                    size <- jpure ((if (delta == 0) then 128 else 92))
                    imageWidth <- (Image.getWidth ((jio (GDWorldImage.getSource image))))
                    imageHeight <- (Image.getHeight ((jio (GDWorldImage.getSource image))))
                    largest <- jpure ((jmax (1) (jmax (imageWidth) (imageHeight))))
                    w <- jpure ((jidiv (jint (imageWidth * size)) largest))
                    h <- jpure ((jidiv (jint (imageHeight * size)) largest))
                    Control.Monad.void (GDWorldImage.draw_j6 image g (jint (mid - (jidiv w 2))) (jint ((jint (top + 20)) + (jidiv ((jint (size - h))) 2))) 0 w h)
                hoisted_N73276 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) 21)
                Control.Monad.void (Graphics.setFont g (hoisted_N73276))
                Control.Monad.void (GDSettingsDialog.center g (jget (card).name) mid (jint ((jint (top + height)) - 176)))
                hoisted_N73439 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_PLAIN) 15)
                Control.Monad.void (Graphics.setFont g (hoisted_N73439))
                Control.Monad.void (GDSettingsDialog.center g (jget (card).description) mid (jint ((jint (top + height)) - 148)))
                forM_ [0 .. (jlength (jget (card).stats)) - 1] $ \i -> javaIteration (pure ()) $ do
                    row <- jpure ((jint ((jint ((jint (top + height)) - 112)) + (jint (27 * i)))))
                    start <- jpure ((jint ((jint (mid - (jidiv width 2))) + 82)))
                    Control.Monad.void (GDSettingsDialog.center g (jindex ((jget (this).labels)) ((jint (i + 1)))) (jint ((jint (mid - (jidiv width 2))) + 44)) row)
                    Control.Monad.void (GDSettingsDialog.box g start (jint (row - 5)) (jint (width - 100)) 10 0x14263e)
                    Control.Monad.void (GDSettingsDialog.box g start (jint (row - 5)) (jidiv (jint (((jint (width - 100))) * (jindex ((jget (card).stats)) (i)))) 100) 10 0x50d6bc)
                readIORef (card).locked >>= \javaGuardValue_ -> when (javaGuardValue_ || ((jget (this).selectedField) == (jget (card).id))) $ do
                    Control.Monad.void (GDSettingsDialog.center g (if (jget (card).locked) then (jconcatStrings [(javaToString (jindex ((jget (this).labels)) (6))), (" "), (javaToString (jget (card).price))]) else (jindex ((jget (this).labels)) (5))) mid (jint ((jint (top + height)) - 24)))
            hoisted_N74455 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) 23)
            Control.Monad.void (Graphics.setFont g (hoisted_N74455))
            Control.Monad.void (GDCharacterSelector.button g (jget (this).bounds) 0 x y "<")
            Control.Monad.void (GDCharacterSelector.button g (jget (this).bounds) 1 x y ">")
            hoisted_N74673 <- jpure ((jget (this).bounds))
            hoisted_N74714 <- (ArrayList.get ((jget (this).cards)) (jget (this).focusedField))
            Control.Monad.void (GDCharacterSelector.button g hoisted_N74673 2 x y (if (jget (hoisted_N74714).locked) then (jindex ((jget (this).labels)) (6)) else (jindex ((jget (this).labels)) (4))))
    pure ()

-- Java nested class GDCharacterSelectorCard: move it to its own module GDCharacterSelectorCard

