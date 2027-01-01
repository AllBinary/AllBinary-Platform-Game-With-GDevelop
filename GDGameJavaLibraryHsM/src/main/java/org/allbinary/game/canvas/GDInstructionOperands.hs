{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDInstructionOperands where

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
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified PositionFilter -- same package or java.lang
import qualified StringBuilder -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified GDDialogueBox -- same package or java.lang
import qualified GDCharacterSelector -- same package or java.lang
import qualified GDShopDialog -- same package or java.lang
import qualified GDDirectories -- same package or java.lang
import qualified GDFieldPath -- same package or java.lang
import qualified Channel -- same package or java.lang
import qualified Hsl -- same package or java.lang
import qualified GDRecolorizer -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified GDLinkedGrid -- same package or java.lang
import qualified GDWeaponHud -- same package or java.lang
import qualified GDUpgradePicker -- same package or java.lang
import qualified Class -- same package or java.lang
import qualified GDRectanglePath -- same package or java.lang
import qualified GDAbilityBar -- same package or java.lang
import qualified GDMarchingField -- same package or java.lang
import qualified GDLevelSelector -- same package or java.lang
import qualified GDDialogueTree -- same package or java.lang
import qualified GDVoiceRecognition -- same package or java.lang
import qualified GDCurvePath -- same package or java.lang
import qualified Swipe -- same package or java.lang
import qualified GDPanelControls -- same package or java.lang
import qualified GDEventForces -- same package or java.lang
import qualified Values -- same package or java.lang
import qualified WeakHashMap -- same package or java.lang
import qualified GDNoise2D -- same package or java.lang
import qualified GDRelativePointer -- same package or java.lang
import qualified GDSceneSave -- same package or java.lang
import qualified GDPositionTweens -- same package or java.lang
import qualified GDTopDownMotion -- same package or java.lang
import qualified GDPlatformMotion -- same package or java.lang
import qualified GDVideoTimeline -- same package or java.lang
import qualified GameTickTimeDelayHelper -- same package or java.lang
import qualified GDInstanceSelection -- same package or java.lang
import qualified GDTurret -- same package or java.lang
import qualified GDPhysicsWorld -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified Array -- java.lang.reflect.Array
import qualified NumberFormat -- java.text.NumberFormat
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDRichText -- org.allbinary.game.layer.GDRichText
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GDInstructionOperands = GDInstructionOperands
    { header_ :: JavaHeader
    , scene :: IORef (GDSceneGlobals.GDSceneGlobals)
    , game :: IORef (GDGlobals.GDGlobals)
    , state :: IORef (GDInstructionState.GDInstructionState)
    , variables :: IORef (GDInstructionVariables.GDInstructionVariables)
    , util :: IORef (GDUtil.GDUtil)
    , arguments :: IORef (HashMap.HashMap)
    , selection :: IORef (ArrayList.ArrayList)
    , other :: IORef (ArrayList.ArrayList)
    , context :: IORef (JavaArray (GDGameLayer.GDGameLayer))
    , selected :: IORef (Int)
    , nearestNode :: IORef (Int)
    , instanceFilters :: IORef (JavaArray (Int))
    , pointerSource :: IORef (Bool)
    , pointerSelection :: IORef (String)
    , countLayers :: IORef (ArrayList.ArrayList)
    , positionFilters :: IORef (ArrayList.ArrayList)
    , pointOffsetX :: IORef (Int)
    , pointOffsetY :: IORef (Int)
    }

instance JavaNull GDInstructionOperands where
    javaNull = javaNullRecord "GDInstructionOperands"

instance JavaEquals GDInstructionOperands where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDInstructionOperands where
    (==) = jrecordEquals

instance JavaObjectClass GDInstructionOperands where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDInstructionOperands"

instance (a ~ (GDSceneGlobals.GDSceneGlobals)) => JavaFieldOf.JFieldOf "scene" GDInstructionOperands a where
    jfieldOf object = object.scene

instance (a ~ (GDGlobals.GDGlobals)) => JavaFieldOf.JFieldOf "game" GDInstructionOperands a where
    jfieldOf object = object.game

instance (a ~ (GDInstructionState.GDInstructionState)) => JavaFieldOf.JFieldOf "state" GDInstructionOperands a where
    jfieldOf object = object.state

instance (a ~ (GDInstructionVariables.GDInstructionVariables)) => JavaFieldOf.JFieldOf "variables" GDInstructionOperands a where
    jfieldOf object = object.variables

instance (a ~ (GDUtil.GDUtil)) => JavaFieldOf.JFieldOf "util" GDInstructionOperands a where
    jfieldOf object = object.util

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "arguments" GDInstructionOperands a where
    jfieldOf object = object.arguments

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "selection" GDInstructionOperands a where
    jfieldOf object = object.selection

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "other" GDInstructionOperands a where
    jfieldOf object = object.other

instance (a ~ (JavaArray (GDGameLayer.GDGameLayer))) => JavaFieldOf.JFieldOf "context" GDInstructionOperands a where
    jfieldOf object = object.context

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "selected" GDInstructionOperands a where
    jfieldOf object = object.selected

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "nearestNode" GDInstructionOperands a where
    jfieldOf object = object.nearestNode

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "instanceFilters" GDInstructionOperands a where
    jfieldOf object = object.instanceFilters

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "pointerSource" GDInstructionOperands a where
    jfieldOf object = object.pointerSource

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pointerSelection" GDInstructionOperands a where
    jfieldOf object = object.pointerSelection

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "countLayers" GDInstructionOperands a where
    jfieldOf object = object.countLayers

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "positionFilters" GDInstructionOperands a where
    jfieldOf object = object.positionFilters

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "pointOffsetX" GDInstructionOperands a where
    jfieldOf object = object.pointOffsetX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "pointOffsetY" GDInstructionOperands a where
    jfieldOf object = object.pointOffsetY

rANKS_PER_SUIT :: Int
rANKS_PER_SUIT = 13

sUITS :: Int
sUITS = 4

gRID_NEIGHBORS :: String
gRID_NEIGHBORS = "__Minesweeper.Neighbors"

nO_FILTERS :: JavaArray (Int)
nO_FILTERS = (jnewArray (0) 0 :: JavaArray (Int))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDInstructionOperands
newRecord_ = do
    header_ <- newJavaHeader
    scene <- newIORef javaNull
    game <- newIORef javaNull
    state <- newIORef javaNull
    variables <- newIORef javaNull
    util <- newIORef javaNull
    arguments <- newIORef javaNull
    selection <- newIORef javaNull
    other <- newIORef javaNull
    context <- newIORef javaNull
    selected <- newIORef 0
    nearestNode <- newIORef 0
    instanceFilters <- newIORef javaNull
    pointerSource <- newIORef False
    pointerSelection <- newIORef ""
    countLayers <- newIORef javaNull
    positionFilters <- newIORef javaNull
    pointOffsetX <- newIORef 0
    pointOffsetY <- newIORef 0
    let this = GDInstructionOperands header_ scene game state variables util arguments selection other context selected nearestNode instanceFilters pointerSource pointerSelection countLayers positionFilters pointOffsetX pointOffsetY
    jregisterLevel header_ this
    jregisterMethod header_ "cardId" (\() -> cardId_impl this)
    jregisterMethod header_ "setCardId" (\() -> setCardId_impl this)
    jregisterMethod header_ "checkCard" (\() -> checkCard_impl this)
    jregisterMethod header_ "sourceLayer" (\() -> sourceLayer_impl this)
    jregisterMethod header_ "addPositionFilter" (\() -> addPositionFilter_impl this)
    jregisterMethod header_ "pickedCount" (\() -> pickedCount_impl this)
    jregisterMethod header_ "countInstances" (\() -> countInstances_impl this)
    jregisterMethod header_ "collect" (\() -> collect_impl this)
    jregisterMethod header_ "copyGridFields" (\() -> copyGridFields_impl this)
    jregisterMethod header_ "collectScene" (\() -> collectScene_impl this)
    jregisterMethod header_ "owner" (\() -> owner_impl this)
    jregisterMethod header_ "expressionProperty" (\() -> expressionProperty_impl this)
    jregisterMethod header_ "rectangleObjects" (\() -> rectangleObjects_impl this)
    jregisterMethod header_ "scope" (\() -> scope_impl this)
    jregisterMethod header_ "variableText" (\() -> variableText_impl this)
    jregisterMethod header_ "rgbMean" (\() -> rgbMean_impl this)
    jregisterMethod header_ "hslToRgb" (\() -> hslToRgb_impl this)
    jregisterMethod header_ "cameraLayer" (\() -> cameraLayer_impl this)
    jregisterMethod header_ "structurePath" (\() -> structurePath_impl this)
    jregisterMethod header_ "objectText" (\() -> objectText_impl this)
    jregisterMethod header_ "choose" (\() -> choose_impl this)
    jregisterMethod header_ "digits" (\() -> digits_impl this)
    jregisterMethod header_ "text" (\() -> text_impl this)
    jregisterMethod header_ "numericVariable" (\() -> numericVariable_impl this)
    jregisterMethod header_ "behaviorValue" (\() -> behaviorValue_impl this)
    jregisterMethod header_ "groupCenter" (\() -> groupCenter_impl this)
    jregisterMethod header_ "betweenPositions" (\() -> betweenPositions_impl this)
    jregisterMethod header_ "number" (\() -> number_impl this)
    pure this

initFields_ :: GDInstructionOperands -> IO ()
initFields_ this = do
    jset this.util =<< (GDUtil.getInstance)
    jset this.arguments =<< (HashMap.new_)
    jset this.selection =<< (ArrayList.new_)
    jset this.other =<< (ArrayList.new_)
    jset this.context ((jnewArray (0) javaNull))
    jset this.nearestNode ((Prelude.negate 1))
    jset this.instanceFilters (GDInstructionOperands.nO_FILTERS)
    jset this.pointerSelection ("")
    jset this.countLayers =<< (ArrayList.new_)
    jset this.positionFilters =<< (ArrayList.new_)
    pure ()


cardColor :: Double -> IO (String)
cardColor !id = do
        jpure ((if (id <= (Prelude.fromIntegral (jint ((jint (2 * GDInstructionOperands.rANKS_PER_SUIT)) - 1)))) then "Red" else "Black"))


-- throws Exception
cardId :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Double)
cardId object_ a1 a2 = jmethod object_ "cardId" (\() -> (cardId_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2

cardId_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> IO (Double)
cardId_super object_ a1 a2 = (cardId_impl (javaCast object_ :: GDInstructionOperands)) a1 a2

cardId_impl :: GDInstructionOperands -> GDGameLayer.GDGameLayer -> String -> IO (Double)
cardId_impl this layer !behavior = do
    javaCatchReturn $ do
        path <- jpure ((jconcatStrings [("__behavior."), (behavior), (".CardId")]))
        (GDInstructionVariables.has ((jget (this).variables)) (jget (layer).gdObject) path) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (0.0 :: Double)
        (GDInstructionOperands.numericVariable this (jget (layer).gdObject) path)


-- throws Exception
setCardId :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
setCardId object_ a1 a2 a3 = jmethod object_ "setCardId" (\() -> (setCardId_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2 a3

setCardId_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
setCardId_super object_ a1 a2 a3 = (setCardId_impl (javaCast object_ :: GDInstructionOperands)) a1 a2 a3

setCardId_impl :: GDInstructionOperands -> GDGameLayer.GDGameLayer -> String -> Double -> IO (())
setCardId_impl this layer !behavior !id = do
        Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) (jget (layer).gdObject) (jconcatStrings [("__behavior."), (behavior), (".CardId")]) id)
        pure ()


cardNumber :: Double -> String -> IO (Double)
cardNumber !id !member = do
    javaCatchReturn $ do
        when ("Value" == member) $ do
            javaReturn (((let { remainderLeft_ = id; remainderRight_ = (Prelude.fromIntegral GDInstructionOperands.rANKS_PER_SUIT) } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)) :: Double)
        when ("SuiteId" == member) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.floor (id / (Prelude.fromIntegral GDInstructionOperands.rANKS_PER_SUIT)) :: Integer) :: Double) :: Double)
        when ("Id" == member) $ do
            javaReturn (id :: Double)
        javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Unknown card property "), (member)])))


-- throws Exception
checkCard :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> String -> IO (Bool)
checkCard object_ a1 a2 a3 a4 = jmethod object_ "checkCard" (\() -> (checkCard_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2 a3 a4

checkCard_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> String -> IO (Bool)
checkCard_super object_ a1 a2 a3 a4 = (checkCard_impl (javaCast object_ :: GDInstructionOperands)) a1 a2 a3 a4

checkCard_impl :: GDInstructionOperands -> GDGameLayer.GDGameLayer -> String -> String -> String -> IO (Bool)
checkCard_impl this layer !type_ !behavior !expression = do
    javaCatchReturn $ do
        id <- (GDInstructionOperands.cardId this layer behavior)
        when (Data.List.isSuffixOf "::CheckColor" type_) $ do
            hoisted_N66891 <- (GDInstructionOperands.cardColor (id))
            hoisted_N66925 <- (GDInstructionOperands.text this expression)
            javaReturn ((hoisted_N66891 == (hoisted_N66925)) :: Bool)
        hoisted_N66960 <- (GDInstructionOperands.cardNumber (id) (Prelude.drop (jint ((jstringLastIndexOf type_ "::Check") + 7)) type_))
        hoisted_N67043 <- (GDInstructionOperands.number this expression)
        jpure ((hoisted_N66960 == hoisted_N67043))


sourceLayer :: (JavaObjectClass this_) => this_ -> ArrayList.ArrayList -> IO (GDGameLayer.GDGameLayer)
sourceLayer object_ a1 = jmethod object_ "sourceLayer" (\() -> (sourceLayer_impl (javaCast object_ :: GDInstructionOperands))) () a1

sourceLayer_super :: (JavaObjectClass this_) => this_ -> ArrayList.ArrayList -> IO (GDGameLayer.GDGameLayer)
sourceLayer_super object_ a1 = (sourceLayer_impl (javaCast object_ :: GDInstructionOperands)) a1

sourceLayer_impl :: GDInstructionOperands -> ArrayList.ArrayList -> IO (GDGameLayer.GDGameLayer)
sourceLayer_impl this candidates = do
    javaCatchReturn $ do
        readIORef (this).pointerSource >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            jpure (candidates) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \candidate -> javaIteration (pure ()) $ do
                (GDInstructionState.overPointer ((jget (this).state)) (jget candidate) (jio (GDUtil.mouseX_j0 ((jget (this).util)))) (jio (GDUtil.mouseY_j0 ((jget (this).util))))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn ((jget candidate))
        when (((jget (this).nearestNode) >= 0) && (jio (HashMap.containsKey ((jget ((jget (this).state)).nearestByNode)) (jget (this).nearestNode)))) $ do
            nearest <- (fmap (\value_ -> javaCast value_ :: GDGameLayer.GDGameLayer) (HashMap.get ((jget ((jget (this).state)).nearestByNode)) (jget (this).nearestNode)))
            (ArrayList.contains candidates nearest) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (nearest)
        when (((jget (this).selected) < (jio (ArrayList.size ((jget (this).selection))))) && (jio (ArrayList.contains candidates (jio (ArrayList.get ((jget (this).selection)) (jget (this).selected)))))) $ do
            javaReturn =<< (ArrayList.get ((jget (this).selection)) (jget (this).selected))
        jpure ((jget (this).context)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \candidate -> javaIteration (pure ()) $ do
            when (((jget candidate) /= javaNull) && (jio (ArrayList.contains candidates (jget candidate)))) $ do
                javaReturn ((jget candidate))
        (ArrayList.get candidates 0)


addPositionFilter :: (JavaObjectClass this_) => this_ -> String -> Bool -> String -> String -> Bool -> IO (())
addPositionFilter object_ a1 a2 a3 a4 a5 = jmethod object_ "addPositionFilter" (\() -> (addPositionFilter_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2 a3 a4 a5

addPositionFilter_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> String -> String -> Bool -> IO (())
addPositionFilter_super object_ a1 a2 a3 a4 a5 = (addPositionFilter_impl (javaCast object_ :: GDInstructionOperands)) a1 a2 a3 a4 a5

addPositionFilter_impl :: GDInstructionOperands -> String -> Bool -> String -> String -> Bool -> IO (())
addPositionFilter_impl this !target !horizontal !op !threshold !inverted = do
        hoisted_N69114 <- (PositionFilter.new_5 target horizontal op threshold inverted)
        Control.Monad.void (ArrayList.add ((jget (this).positionFilters)) (hoisted_N69114))
        pure ()


-- throws Exception
pickedCount :: (JavaObjectClass this_) => this_ -> String -> ArrayList.ArrayList -> IO (Int)
pickedCount object_ a1 a2 = jmethod object_ "pickedCount" (\() -> (pickedCount_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2

pickedCount_super :: (JavaObjectClass this_) => this_ -> String -> ArrayList.ArrayList -> IO (Int)
pickedCount_super object_ a1 a2 = (pickedCount_impl (javaCast object_ :: GDInstructionOperands)) a1 a2

pickedCount_impl :: GDInstructionOperands -> String -> ArrayList.ArrayList -> IO (Int)
pickedCount_impl this !target candidates = do
    javaCatchReturn $ do
        (ArrayList.isEmpty ((jget (this).positionFilters))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn =<< (ArrayList.size candidates)
        count <- newIORef =<< jpure (0 :: Int)
        jpure (candidates) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \candidate -> javaIteration (pure ()) $ do
            picked <- newIORef =<< jpure (True :: Bool)
            Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).positionFilters)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: PositionFilter.PositionFilter) >>= \filter -> javaIteration (pure ()) $ do
                when ((jget ((jget filter)).target) == target) $ do
                    hoisted_N69489 <- jpure ((jget ((jget filter)).horizontal))
                    position <- jpure ((Prelude.fromIntegral (if hoisted_N69489 then (jio (GDObject.x ((jget ((jget candidate)).gdObject)))) else (jio (GDObject.y ((jget ((jget candidate)).gdObject)))))))
                    readIORef ((jget filter)).inverted >>= \javaGuardValue_ -> when (javaGuardValue_ == (jio (GDInstructionOperands.compare (position) (jget ((jget filter)).op) (jio (GDInstructionOperands.number this (jget ((jget filter)).threshold)))))) $ do
                        jset picked (False)
                        throwIO JavaBreak
            readIORef picked >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                jset count (jint ((jget count) + 1))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget count)) :: Int32) :: Int))


-- throws Exception
countInstances :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Int)
countInstances object_ a1 a2 = jmethod object_ "countInstances" (\() -> (countInstances_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2

countInstances_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Int)
countInstances_super object_ a1 a2 = (countInstances_impl (javaCast object_ :: GDInstructionOperands)) a1 a2

countInstances_impl :: GDInstructionOperands -> String -> Bool -> IO (Int)
countInstances_impl this !target !picked = do
        if picked then do
            Control.Monad.void (GDInstructionOperands.collect this target (jget (this).countLayers))
        else do
            Control.Monad.void (GDInstructionOperands.collectScene this target (jget (this).countLayers))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if picked then (jio (GDInstructionOperands.pickedCount this target (jget (this).countLayers))) else (jio (ArrayList.size ((jget (this).countLayers)))))) :: Int32) :: Int))

new_2 :: GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> IO GDInstructionOperands
new_2 scene game = do
    this <- newRecord_
    init_2 this scene game
    pure this

init_2 :: GDInstructionOperands -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> IO ()
init_2 this scene game = do
        initFields_ this
        jset (this).scene (scene)
        jset (this).game (game)
        jset (this).state ((jget (scene).instructions))
        jset (this).variables ((jget ((jget (this).state)).variables))
        pure ()


-- throws Exception
collect :: (JavaObjectClass this_) => this_ -> String -> ArrayList.ArrayList -> IO (())
collect object_ a1 a2 = jmethod object_ "collect" (\() -> (collect_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2

collect_super :: (JavaObjectClass this_) => this_ -> String -> ArrayList.ArrayList -> IO (())
collect_super object_ a1 a2 = (collect_impl (javaCast object_ :: GDInstructionOperands)) a1 a2

collect_impl :: GDInstructionOperands -> String -> ArrayList.ArrayList -> IO (())
collect_impl this !name list = do
        Control.Monad.void (GDInstructionOperands.collectScene this name list)
        when ((Prelude.not (Prelude.null (jget (this).pointerSelection))) && ((jget (this).pointerSelection) == name)) $ do
            forM_ [(jint ((jio (ArrayList.size list)) - 1)), (jint ((jio (ArrayList.size list)) - 1)) + (-1) .. 0] $ \n -> javaIteration (pure ()) $ do
                (GDInstructionState.overPointer ((jget (this).state)) (jio (ArrayList.get list n)) (jio (GDUtil.mouseX_j0 ((jget (this).util)))) (jio (GDUtil.mouseY_j0 ((jget (this).util))))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    Control.Monad.void (ArrayList.remove list n)
        jpure ((jget (this).instanceFilters)) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \node -> javaIteration (pure ()) $ do
            Control.Monad.void (GDInstanceSelection.restrict ((jio (GDInstructionState.picks ((jget (this).state)) (jget node)))) list)
        pure ()


-- throws Exception
copyGridFields :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> JavaArray (JavaArray (String)) -> IO (Bool)
copyGridFields object_ a1 a2 a3 = jmethod object_ "copyGridFields" (\() -> (copyGridFields_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2 a3

copyGridFields_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> JavaArray (JavaArray (String)) -> IO (Bool)
copyGridFields_super object_ a1 a2 a3 = (copyGridFields_impl (javaCast object_ :: GDInstructionOperands)) a1 a2 a3

copyGridFields_impl :: GDInstructionOperands -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> JavaArray (JavaArray (String)) -> IO (Bool)
copyGridFields_impl this source target fields = do
    javaCatchReturn $ do
        when ((((source == javaNull) || (target == javaNull)) || (jio (GDGameLayer.isDestroyed source))) || (jio (GDGameLayer.isDestroyed target))) $ do
            javaReturn (False :: Bool)
        jpure (fields) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \field -> javaIteration (pure ()) $ do
            when (Prelude.not (jtoObject ((jget ((jget (source).gdObject)).name)) == jtoObject ((jindex ((jget field)) (0))))) $ do
                throwIO JavaContinue
            path <- jpure ((jindex ((jget field)) (1)))
            hoisted_N71163 <- jpure ((jget (source).gdObject))
            hoisted_N71143 <- (GDInstructionVariables.has ((jget (this).variables)) (hoisted_N71163) path)
            value <- jpure ((if hoisted_N71143 then (jio (GDInstructionVariables.get ((jget (this).variables)) (jget (source).gdObject) path)) else (jindex ((jget field)) (2))))
            Control.Monad.void (GDInstructionVariables.set ((jget (this).variables)) (jget (target).gdObject) path value)
        jpure (True)


-- throws Exception
collectScene :: (JavaObjectClass this_) => this_ -> String -> ArrayList.ArrayList -> IO (())
collectScene object_ a1 a2 = jmethod object_ "collectScene" (\() -> (collectScene_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2

collectScene_super :: (JavaObjectClass this_) => this_ -> String -> ArrayList.ArrayList -> IO (())
collectScene_super object_ a1 a2 = (collectScene_impl (javaCast object_ :: GDInstructionOperands)) a1 a2

collectScene_impl :: GDInstructionOperands -> String -> ArrayList.ArrayList -> IO (())
collectScene_impl this !name list = do
    javaCatchReturn $ do
        Control.Monad.void (ArrayList.clear list)
        (HashMap.containsKey ((jget ((jget (this).state)).releasedGroups)) name) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            picked <- (fmap (\value_ -> javaCast value_ :: GDGameLayer.GDGameLayer) (HashMap.get ((jget ((jget (this).state)).releasedGroups)) name))
            (GDGameLayer.isDestroyed picked) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                Control.Monad.void (ArrayList.add list picked)
            javaReturn (())
        Control.Monad.void (GDInstructionVariables.collect ((jget (this).variables)) (jget (this).scene) name list)
        (ArrayList.isEmpty list) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDInstructionVariables.collect ((jget (this).variables)) (jget (this).game) name list)
    pure ()


-- throws Exception
owner :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
owner object_ a1 = jmethod object_ "owner" (\() -> (owner_impl (javaCast object_ :: GDInstructionOperands))) () a1

owner_super :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
owner_super object_ a1 = (owner_impl (javaCast object_ :: GDInstructionOperands)) a1

owner_impl :: GDInstructionOperands -> String -> IO (Any.Any)
owner_impl this !path = do
    javaCatchReturn $ do
        dot <- jpure ((jstringIndexOf path '.' 0))
        bracket <- jpure ((jstringIndexOf path '[' 0))
        end <- jpure ((if (bracket < 0) then dot else (if (dot < 0) then bracket else (jmin (dot) (bracket)))))
        root <- jpure ((if (end < 0) then path else (Prelude.take ((end) - (0)) (Prelude.drop (0) path))))
        when ((Prelude.not (jio (GDInstructionVariables.has ((jget (this).variables)) (jget (this).scene) root))) && (jio (GDInstructionVariables.has ((jget (this).variables)) (jget (this).game) root))) $ do
            javaReturn ((jtoObject (jget (this).game)))
        jpure ((jtoObject (jget (this).scene)))


unquote :: String -> IO (String)
unquote !value = do
    javaCatchReturn $ do
        when ((((Prelude.length value) >= 2) && (Data.List.isPrefixOf "\"" value)) && (Data.List.isSuffixOf "\"" value)) $ do
            literal <- jpure ((Prelude.take (((jint ((Prelude.length value) - 1))) - (1)) (Prelude.drop (1) value)))
            when ((jstringIndexOf literal '\\' 0) < 0) $ do
                javaReturn (literal)
            text <- (StringBuilder.new_)
            forM_ [0 .. (Prelude.length literal) - 1] $ \i -> javaIteration (pure ()) $ do
                ch <- jpure ((literal Prelude.!! i))
                if ((ch == '\\') && ((jint (i + 1)) < (Prelude.length literal))) then do
                    hoisted_N72932 <- jpure ((jpreIncrement  (jint . (+ 1))))
                    escaped <- jpure ((literal Prelude.!! (hoisted_N72932)))
                    when ((escaped /= '\\') && (escaped /= '"')) $ do
                        Control.Monad.void (StringBuilder.append text '\\')
                    Control.Monad.void (StringBuilder.append text escaped)
                else do
                    Control.Monad.void (StringBuilder.append text ch)
            javaReturn =<< (StringBuilder.toString text)
        jpure (value)


compare :: Double -> String -> Double -> IO (Bool)
compare !left !op !right = do
    javaCatchReturn $ do
        case op of
            switchValue | switchValue == "=" || switchValue == "==" -> do
                javaReturn ((left == right) :: Bool)
            switchValue | switchValue == "!=" || switchValue == "<>" -> do
                javaReturn ((left /= right) :: Bool)
            switchValue | switchValue == "<" -> do
                javaReturn ((left < right) :: Bool)
            switchValue | switchValue == "<=" -> do
                javaReturn ((left <= right) :: Bool)
            switchValue | switchValue == ">" -> do
                javaReturn ((left > right) :: Bool)
            switchValue | switchValue == ">=" -> do
                javaReturn ((left >= right) :: Bool)
            _ -> do
                javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Comparison "), (op)])))


expressionProperty :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> String -> IO (Double)
expressionProperty object_ a1 a2 = jmethod object_ "expressionProperty" (\() -> (expressionProperty_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2

expressionProperty_super :: (JavaObjectClass this_) => this_ -> GDObject.GDObject -> String -> IO (Double)
expressionProperty_super object_ a1 a2 = (expressionProperty_impl (javaCast object_ :: GDInstructionOperands)) a1 a2

expressionProperty_impl :: GDInstructionOperands -> GDObject.GDObject -> String -> IO (Double)
expressionProperty_impl this anyType !name = do
        (GDInstructionOperands.property anyType name)


halfExtent :: GDObject.GDObject -> Bool -> IO (Double)
halfExtent anyType !horizontal = do
    javaCatchReturn $ do
        width <- jpure ((Prelude.fromIntegral (if horizontal then (jget (anyType).width) else (jget (anyType).height))))
        height <- jpure ((Prelude.fromIntegral (if horizontal then (jget (anyType).height) else (jget (anyType).width))))
        hoisted_N73978 <- (GDObject.angle_j0 anyType)
        angle <- jpure ((jirem (Prelude.fromIntegral (Prelude.fromIntegral hoisted_N73978 :: Int) :: Int) 180))
        when (angle == 0) $ do
            javaReturn ((width * 0.5) :: Double)
        when ((Prelude.abs angle) == 90) $ do
            javaReturn ((height * 0.5) :: Double)
        radians <- jpure ((angle * pi / 180))
        jpure ((((((Prelude.abs (Prelude.cos radians)) * width) + ((Prelude.abs (Prelude.sin radians)) * height))) * 0.5))


edgeCoordinate :: GDGameLayer.GDGameLayer -> String -> IO (Double)
edgeCoordinate layer !side = do
        horizontal <- jpure ((("BoundingBoxLeft" == side) || ("BoundingBoxRight" == side)))
        hoisted_N74507 <- jpure ((jget (layer).gdObject))
        hoisted_N74490 <- (GDInstructionOperands.property (hoisted_N74507) side)
        jpure ((hoisted_N74490 - (Prelude.fromIntegral ((if horizontal then (jio (GDGameLayer.spriteOriginX layer)) else (jio (GDGameLayer.spriteOriginY layer)))))))


movingCenter :: GDGameLayer.GDGameLayer -> Bool -> IO (Double)
movingCenter layer !horizontal = do
    javaCatchReturn $ do
        origin <- jpure ((if horizontal then (jio (GDGameLayer.spriteOriginX layer)) else (jio (GDGameLayer.spriteOriginY layer))))
        when (origin == 0) $ do
            javaReturn =<< (GDInstructionOperands.property (jget (layer).gdObject) (if horizontal then "BoundingBoxCenterX" else "BoundingBoxCenterY"))
        jpure ((((if horizontal then ((Prelude.fromIntegral (jio (GDObject.x ((jget (layer).gdObject))))) + ((Prelude.fromIntegral (jget ((jget (layer).gdObject)).width)) * 0.5)) else ((Prelude.fromIntegral (jio (GDObject.y ((jget (layer).gdObject))))) + ((Prelude.fromIntegral (jget ((jget (layer).gdObject)).height)) * 0.5)))) - (Prelude.fromIntegral origin)))


distanceToClosestEdge :: GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Double)
distanceToClosestEdge center moving = do
    javaCatchReturn $ do
        x <- (GDInstructionOperands.movingCenter moving True)
        y <- (GDInstructionOperands.movingCenter moving False)
        left <- (GDInstructionOperands.edgeCoordinate center "BoundingBoxLeft")
        right <- (GDInstructionOperands.edgeCoordinate center "BoundingBoxRight")
        top <- (GDInstructionOperands.edgeCoordinate center "BoundingBoxTop")
        bottom <- (GDInstructionOperands.edgeCoordinate center "BoundingBoxBottom")
        when ((((x >= left) && (x <= right)) && (y >= top)) && (y <= bottom)) $ do
            javaReturn ((jmin (jmin (x - left) (right - x)) (jmin (y - top) (bottom - y))) :: Double)
        (Math.hypot (x - (jmax (left) (jmin (right) (x)))) (y - (jmax (top) (jmin (bottom) (y)))))


-- throws Exception
rectangleObjects :: (JavaObjectClass this_) => this_ -> String -> IO (())
rectangleObjects object_ a1 = jmethod object_ "rectangleObjects" (\() -> (rectangleObjects_impl (javaCast object_ :: GDInstructionOperands))) () a1

rectangleObjects_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
rectangleObjects_super object_ a1 = (rectangleObjects_impl (javaCast object_ :: GDInstructionOperands)) a1

rectangleObjects_impl :: GDInstructionOperands -> String -> IO (())
rectangleObjects_impl this !name = do
        if (javaInstanceOf (jio (HashMap.get ((jget (this).arguments)) name)) "GDGameLayer") then do
            Control.Monad.void (ArrayList.clear ((jget (this).other)))
            hoisted_N76065 <- (HashMap.get ((jget (this).arguments)) name)
            Control.Monad.void (ArrayList.add ((jget (this).other)) (javaCast hoisted_N76065 :: GDGameLayer.GDGameLayer))
        else do
            Control.Monad.void (GDInstructionOperands.collect this name (jget (this).other))
        pure ()


property :: GDObject.GDObject -> String -> IO (Double)
property anyType !name = do
    javaCatchReturn $ do
        case name of
            switchValue | switchValue == "Opacity" -> do
                javaReturn ((jf2d (jget (anyType).opacity)) :: Double)
            switchValue | switchValue == "CurrentTime" -> do
                javaReturn =<< (GDVideoTimeline.time ((jget (anyType).video)))
            switchValue | switchValue == "Duration" -> do
                javaReturn =<< (GDVideoTimeline.duration ((jget (anyType).video)))
            switchValue | switchValue == "Volume" -> do
                javaReturn =<< (GDVideoTimeline.volume_j0 ((jget (anyType).video)))
            switchValue | switchValue == "PlaybackSpeed" -> do
                javaReturn (1.0 :: Double)
            switchValue | switchValue == "Width" -> do
                javaReturn ((Prelude.fromIntegral (jget (anyType).width)) :: Double)
            switchValue | switchValue == "Height" -> do
                javaReturn ((Prelude.fromIntegral (jget (anyType).height)) :: Double)
            switchValue | switchValue == "X" -> do
                javaReturn =<< (fmap Prelude.fromIntegral (GDObject.x anyType))
            switchValue | switchValue == "Y" -> do
                javaReturn =<< (fmap Prelude.fromIntegral (GDObject.y anyType))
            switchValue | switchValue == "BoundingBoxLeft" -> do
                hoisted_N76547 <- (GDObject.x anyType)
                hoisted_N76567 <- jpure ((jget (anyType).width))
                hoisted_N76589 <- (GDInstructionOperands.halfExtent anyType True)
                javaReturn ((((Prelude.fromIntegral hoisted_N76547) + ((Prelude.fromIntegral hoisted_N76567) * 0.5)) - hoisted_N76589) :: Double)
            switchValue | switchValue == "BoundingBoxTop" -> do
                hoisted_N76649 <- (GDObject.y anyType)
                hoisted_N76669 <- jpure ((jget (anyType).height))
                hoisted_N76691 <- (GDInstructionOperands.halfExtent anyType False)
                javaReturn ((((Prelude.fromIntegral hoisted_N76649) + ((Prelude.fromIntegral hoisted_N76669) * 0.5)) - hoisted_N76691) :: Double)
            switchValue | switchValue == "CenterX" || switchValue == "BoundingBoxCenterX" -> do
                hoisted_N76760 <- (GDObject.x anyType)
                javaReturn (((Prelude.fromIntegral hoisted_N76760) + ((Prelude.fromIntegral (jget (anyType).width)) * ((0.5 - (jget (anyType).maskAnchorX))))) :: Double)
            switchValue | switchValue == "CenterY" || switchValue == "BoundingBoxCenterY" -> do
                hoisted_N76864 <- (GDObject.y anyType)
                javaReturn (((Prelude.fromIntegral hoisted_N76864) + ((Prelude.fromIntegral (jget (anyType).height)) * ((0.5 - (jget (anyType).maskAnchorY))))) :: Double)
            switchValue | switchValue == "BoundingBoxRight" -> do
                hoisted_N76959 <- (GDObject.x anyType)
                hoisted_N76979 <- jpure ((jget (anyType).width))
                hoisted_N77001 <- (GDInstructionOperands.halfExtent anyType True)
                javaReturn ((((Prelude.fromIntegral hoisted_N76959) + ((Prelude.fromIntegral hoisted_N76979) * 0.5)) + hoisted_N77001) :: Double)
            switchValue | switchValue == "BoundingBoxBottom" -> do
                hoisted_N77061 <- (GDObject.y anyType)
                hoisted_N77081 <- jpure ((jget (anyType).height))
                hoisted_N77103 <- (GDInstructionOperands.halfExtent anyType False)
                javaReturn ((((Prelude.fromIntegral hoisted_N77061) + ((Prelude.fromIntegral hoisted_N77081) * 0.5)) + hoisted_N77103) :: Double)
            switchValue | switchValue == "Animation" -> do
                javaReturn ((Prelude.fromIntegral (jget (anyType).animation)) :: Double)
            switchValue | switchValue == "AnimationSpeedScale" -> do
                javaReturn ((jf2d (jget (anyType).timeScale)) :: Double)
            switchValue | switchValue == "SpineObject::Animation" || switchValue == "SpineObject::SpineObject::Animation" -> do
                javaReturn ((jf2d (jget (anyType).animationMixingDuration)) :: Double)
            switchValue | switchValue == "ZOrder" -> do
                javaReturn ((Prelude.fromIntegral (jint ((jget (anyType).zOrder) - (jget (anyType).placementDepthBase)))) :: Double)
            switchValue | switchValue == "Direction" -> do
                javaReturn =<< (fmap Prelude.fromIntegral (GDObject.directionOrAngle anyType))
            switchValue | switchValue == "ScaleX" -> do
                javaReturn ((jf2d (jget (anyType).scaleX)) :: Double)
            switchValue | switchValue == "ScaleY" -> do
                javaReturn ((jf2d (jget (anyType).scaleY)) :: Double)
            switchValue | switchValue == "Angle" -> do
                javaReturn =<< (fmap Prelude.fromIntegral (GDObject.angle_j0 anyType))
            _ -> do
                javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Object property "), (name)])))


operator :: String -> String -> IO (Int)
operator !expression !operators = do
        depth <- newIORef =<< jpure (0 :: Int)
        last <- newIORef =<< jpure ((Prelude.negate 1) :: Int)
        quoted <- newIORef =<< jpure (False :: Bool)
        i <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jget i) < (Prelude.length expression)) $ javaIteration (do { jset i (jint ((jget i) + 1)); loop }) $ do
            ch <- jpure ((expression Prelude.!! (jget i)))
            readIORef quoted >>= \javaGuardValue_ -> when (javaGuardValue_ && (ch == '\\')) $ do
                jset i (jint ((jget i) + 1))
                throwIO JavaContinue
            when (ch == '"') $ do
                jset quoted ((Prelude.not (jget quoted)))
            readIORef quoted >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            when ((ch == '(') || (ch == '[')) $ do
                jset depth (jint ((jget depth) + 1))
            when ((ch == ')') || (ch == ']')) $ do
                jset depth (jint ((jget depth) - 1))
            readIORef depth >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
                javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Unbalanced expression "), (expression)])))
            when (((jget depth) == 0) && ((jstringIndexOf operators ch 0) >= 0)) $ do
                previous <- newIORef =<< jpure ((jint ((jget i) - 1)) :: Int)
                fix $ \loop -> pure () >>= \() -> when (((jget previous) >= 0) && (Data.Char.isSpace (expression Prelude.!! (jget previous)))) $ javaIteration (loop) $ do
                    jset previous (jint ((jget previous) - 1))
                when (((jget previous) < 0) || ((jstringIndexOf "+-*/(" (expression Prelude.!! (jget previous)) 0) >= 0)) $ do
                    throwIO JavaContinue
                when (((((jget previous) > 0) && ((jstringIndexOf "eE" (expression Prelude.!! (jget previous)) 0) >= 0)) && (Data.Char.isDigit (expression Prelude.!! (jint ((jget previous) - 1))))) && (((ch == '+') || (ch == '-')))) $ do
                    throwIO JavaContinue
                jset last ((jget i))
        when (((jget depth) /= 0) || (jget quoted)) $ do
            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Unbalanced expression "), (expression)])))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget last)) :: Int32) :: Int))


term :: String -> IO (String)
term !value = do
    javaCatchReturn $ do
        term <- jpure ((jstringTrim value))
        when (Data.List.isPrefixOf "this.gdUtil." term) $ do
            javaReturn ((Prelude.drop (Prelude.length "this.gdUtil.") term))
        when (Data.List.isPrefixOf "gdUtil." term) $ do
            javaReturn ((Prelude.drop (Prelude.length "gdUtil.") term))
        jpure (term)


path :: String -> IO (String)
path !value = do
    javaCatchReturn $ do
        name <- jpure ((jstringTrim value))
        when (Data.List.isPrefixOf "this.globals." name) $ do
            javaReturn ((Prelude.drop (Prelude.length "this.globals.") name))
        when (Data.List.isPrefixOf "this.gameGlobals." name) $ do
            javaReturn ((Prelude.drop (Prelude.length "this.gameGlobals.") name))
        when (Data.List.isPrefixOf "globals." name) $ do
            javaReturn ((Prelude.drop (Prelude.length "globals.") name))
        when (Data.List.isPrefixOf "gameGlobals." name) $ do
            javaReturn ((Prelude.drop (Prelude.length "gameGlobals.") name))
        when (Data.List.isPrefixOf "this." name) $ do
            javaReturn ((Prelude.drop (Prelude.length "this.") name))
        jpure (name)


-- throws Exception
scope :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
scope object_ a1 = jmethod object_ "scope" (\() -> (scope_impl (javaCast object_ :: GDInstructionOperands))) () a1

scope_super :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
scope_super object_ a1 = (scope_impl (javaCast object_ :: GDInstructionOperands)) a1

scope_impl :: GDInstructionOperands -> String -> IO (Any.Any)
scope_impl this !expression = do
    javaCatchReturn $ do
        when ((Data.List.isPrefixOf "this.gameGlobals." expression) || (Data.List.isPrefixOf "gameGlobals." expression)) $ do
            javaReturn ((jtoObject (jget (this).game)))
        when ((Data.List.isPrefixOf "this." expression) || (Data.List.isPrefixOf "globals." expression)) $ do
            javaReturn ((jtoObject (jget (this).scene)))
        (fmap jtoObject (GDInstructionOperands.owner this expression))


stringValue :: (JavaObjectClass o1) => o1 -> IO (String)
stringValue valueObject_ = do
    let value = jtoObject valueObject_
    javaCatchReturn $ do
        when (javaInstanceOf value "Number") $ do
            number <- jpure ((javaCast value :: Number.Number))
            (Number.doubleValue number) >>= \javaGuardValue_ -> when (javaGuardValue_ == (Prelude.fromIntegral (jio (Number.longValue number)))) $ do
                hoisted_N79954 <- (Number.longValue number)
                javaReturn ((javaToString (hoisted_N79954)))
        jpure ((javaToString value))


-- throws Exception
variableText :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (String)
variableText object_ a1 a2 = jmethod object_ "variableText" (\() -> (variableText_impl (javaCast object_ :: GDInstructionOperands))) () (jtoObject a1) a2

variableText_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (String)
variableText_super object_ a1 a2 = (variableText_impl (javaCast object_ :: GDInstructionOperands)) (jtoObject a1) a2

variableText_impl :: GDInstructionOperands -> JavaObject -> String -> IO (String)
variableText_impl this ownerObject_ !path = do
    let owner = jtoObject ownerObject_
    javaCatchReturn $ do
        open <- jpure ((jstringIndexOf path '[' 0))
        when (((open > 0) && (Data.List.isSuffixOf "]" path)) && (Prelude.not (Data.List.isInfixOf "][" path))) $ do
            base_ <- jpure ((Prelude.take ((open) - (0)) (Prelude.drop (0) path)))
            (GDInstructionVariables.has ((jget (this).variables)) owner base_) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                array <- (GDInstructionVariables.get ((jget (this).variables)) owner base_)
                (Class.isArray ((jio (jobjectGetClass array)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N80442 <- (GDInstructionOperands.number this (Prelude.take (((jint ((Prelude.length path) - 1))) - ((jint (open + 1)))) (Prelude.drop ((jint (open + 1))) path)))
                    index <- jpure ((jd2i hoisted_N80442))
                    when ((index < 0) || (index >= (jio (Array.getLength array)))) $ do
                        javaReturn ("")
                    hoisted_N80635 <- (Array.get array index)
                    javaReturn =<< (GDInstructionOperands.stringValue (hoisted_N80635))
        (GDInstructionVariables.has ((jget (this).variables)) owner path) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ("")
        hoisted_N80764 <- (GDInstructionVariables.get ((jget (this).variables)) owner path)
        (GDInstructionOperands.stringValue (hoisted_N80764))


channel :: Double -> Double -> Double -> Int -> IO (Int)
channel !hue !saturation !lightness !offset = do
        k <- jpure (((let { remainderLeft_ = (((Prelude.fromIntegral offset) + (hue / 30.0))); remainderRight_ = 12.0 } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))
        amplitude <- jpure ((saturation * (jmin (lightness) (1.0 - lightness))))
        factor <- jpure ((Prelude.fromIntegral (jmax (Prelude.fromIntegral ((Prelude.negate 1) :: Int)) (jmin (1) (jmin (k - 3.0) (9.0 - k))))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.fromInteger (jnumericInteger (jroundd (255.0 * ((lightness - (amplitude * factor)))))))) :: Int32) :: Int))


-- throws Exception
rgbMean :: (JavaObjectClass this_) => this_ -> String -> IO (String)
rgbMean object_ a1 = jmethod object_ "rgbMean" (\() -> (rgbMean_impl (javaCast object_ :: GDInstructionOperands))) () a1

rgbMean_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
rgbMean_super object_ a1 = (rgbMean_impl (javaCast object_ :: GDInstructionOperands)) a1

rgbMean_impl :: GDInstructionOperands -> String -> IO (String)
rgbMean_impl this !arguments = do
        last <- (GDInstructionOperands.operator arguments ",")
        first <- (GDInstructionOperands.operator (Prelude.take ((last) - (0)) (Prelude.drop (0) arguments)) ",")
        hoisted_N81558 <- (GDInstructionOperands.text this (Prelude.take ((first) - (0)) (Prelude.drop (0) arguments)))
        low <- (GDRichText.rgb (hoisted_N81558))
        hoisted_N81652 <- (GDInstructionOperands.text this (Prelude.take ((last) - ((jint (first + 1)))) (Prelude.drop ((jint (first + 1))) arguments)))
        high <- (GDRichText.rgb (hoisted_N81652))
        ratio <- (GDInstructionOperands.number this (Prelude.drop (jint (last + 1)) arguments))
        color <- (StringBuilder.new_)
        forM_ [16, 16 + (-8) .. 0] $ \shift -> javaIteration (pure ()) $ do
            when (shift < 16) $ do
                Control.Monad.void (StringBuilder.append color ';')
            a <- jpure ((((jiushr low shift)) Data.Bits..&. 255))
            b <- jpure ((((jiushr high shift)) Data.Bits..&. 255))
            Control.Monad.void (StringBuilder.append color (jmax (0) (jmin (255) (Prelude.fromInteger (jnumericInteger (jroundd ((Prelude.fromIntegral a) + (ratio * (Prelude.fromIntegral ((jint (b - a))))))))))))
        (StringBuilder.toString color)


-- throws Exception
hslToRgb :: (JavaObjectClass this_) => this_ -> String -> IO (String)
hslToRgb object_ a1 = jmethod object_ "hslToRgb" (\() -> (hslToRgb_impl (javaCast object_ :: GDInstructionOperands))) () a1

hslToRgb_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
hslToRgb_super object_ a1 = (hslToRgb_impl (javaCast object_ :: GDInstructionOperands)) a1

hslToRgb_impl :: GDInstructionOperands -> String -> IO (String)
hslToRgb_impl this !arguments = do
        last <- (GDInstructionOperands.operator arguments ",")
        when (last <= 0) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Expected HSL components"))
        first <- (GDInstructionOperands.operator (Prelude.take ((last) - (0)) (Prelude.drop (0) arguments)) ",")
        when ((first <= 0) || ((jio (GDInstructionOperands.operator (Prelude.take ((first) - (0)) (Prelude.drop (0) arguments)) ",")) >= 0)) $ do
            javaThrow ((JavaException "IllegalArgumentException" "Expected three HSL components"))
        hoisted_N82690 <- (GDInstructionOperands.number this (Prelude.take ((first) - (0)) (Prelude.drop (0) arguments)))
        hue <- jpure (((let { remainderLeft_ = ((((let { remainderLeft_ = hoisted_N82690; remainderRight_ = 360.0 } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)) + 360.0)); remainderRight_ = 360.0 } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_)))
        hoisted_N82827 <- (GDInstructionOperands.number this (Prelude.take ((last) - ((jint (first + 1)))) (Prelude.drop ((jint (first + 1))) arguments)))
        saturation <- jpure (((jmax (0) (jmin (100) (hoisted_N82827))) / 100.0))
        hoisted_N82970 <- (GDInstructionOperands.number this (Prelude.drop (jint (last + 1)) arguments))
        lightness <- jpure (((jmax (0) (jmin (100) (hoisted_N82970))) / 100.0))
        hoisted_N83060 <- (GDInstructionOperands.channel (hue) (saturation) (lightness) 0)
        hoisted_N83127 <- (GDInstructionOperands.channel (hue) (saturation) (lightness) 8)
        hoisted_N83195 <- (GDInstructionOperands.channel (hue) (saturation) (lightness) 4)
        jpure ((jconcatStrings [(javaToString hoisted_N83060), (";"), (javaToString hoisted_N83127), (";"), (javaToString hoisted_N83195)]))


-- throws Exception
cameraLayer :: (JavaObjectClass this_) => this_ -> String -> IO (String)
cameraLayer object_ a1 = jmethod object_ "cameraLayer" (\() -> (cameraLayer_impl (javaCast object_ :: GDInstructionOperands))) () a1

cameraLayer_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
cameraLayer_super object_ a1 = (cameraLayer_impl (javaCast object_ :: GDInstructionOperands)) a1

cameraLayer_impl :: GDInstructionOperands -> String -> IO (String)
cameraLayer_impl this !arguments = do
        comma <- (GDInstructionOperands.operator arguments ",")
        (GDInstructionOperands.text this (if (comma < 0) then arguments else (Prelude.take ((comma) - (0)) (Prelude.drop (0) arguments))))


-- throws Exception
structurePath :: (JavaObjectClass this_) => this_ -> String -> IO (String)
structurePath object_ a1 = jmethod object_ "structurePath" (\() -> (structurePath_impl (javaCast object_ :: GDInstructionOperands))) () a1

structurePath_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
structurePath_super object_ a1 = (structurePath_impl (javaCast object_ :: GDInstructionOperands)) a1

structurePath_impl :: GDInstructionOperands -> String -> IO (String)
structurePath_impl this !raw = do
    javaCatchReturn $ do
        path <- (GDInstructionOperands.path raw)
        result <- (StringBuilder.new_)
        start <- newIORef =<< jpure (0 :: Int)
        open <- newIORef =<< jpure ((jstringIndexOf path '[' 0) :: Int)
        fix $ \loop -> pure () >>= \() -> readIORef open >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ javaIteration (loop) $ do
            end <- jpure ((jstringIndexOf path ']' (jget open)))
            when (end == (Prelude.negate 1)) $ do
                javaReturn (path)
            identifier <- jpure ((Prelude.take ((end) - ((jint ((jget open) + 1)))) (Prelude.drop ((jint ((jget open) + 1))) path)))
            base_ <- jpure ((Prelude.take (((jget open)) - (0)) (Prelude.drop (0) path)))
            arrayOwner <- (GDInstructionOperands.owner this base_)
            if ((((jget start) == 0) && (jio (GDInstructionVariables.has ((jget (this).variables)) arrayOwner base_))) && (jio (Class.isArray ((jio (jobjectGetClass (jio (GDInstructionVariables.get ((jget (this).variables)) arrayOwner base_)))))))) then do
                hoisted_N84724 <- (StringBuilder.append ((jio (StringBuilder.append result base_))) '.')
                hoisted_N84771 <- (GDInstructionOperands.number this identifier)
                Control.Monad.void (StringBuilder.append hoisted_N84724 (jd2i hoisted_N84771))
            else if (((jstringIndexOf identifier '.' 0) > 0) && (Prelude.not (Data.List.isPrefixOf "\"" identifier))) then do
                hoisted_N84621 <- (StringBuilder.append ((jio (jarrayToList (path) >>= \appendChars_ -> StringBuilder.append result (Prelude.take ((jget open)) (Prelude.drop ((jget start)) appendChars_))))) '.')
                hoisted_N84681 <- (GDInstructionOperands.text this identifier)
                Control.Monad.void (StringBuilder.append hoisted_N84621 (hoisted_N84681))
            else (HashMap.containsKey ((jget (this).arguments)) identifier) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                hoisted_N84510 <- (StringBuilder.append ((jio (jarrayToList (path) >>= \appendChars_ -> StringBuilder.append result (Prelude.take ((jget open)) (Prelude.drop ((jget start)) appendChars_))))) '.')
                hoisted_N84570 <- (HashMap.get ((jget (this).arguments)) identifier)
                Control.Monad.void (StringBuilder.append hoisted_N84510 (hoisted_N84570))
            else if ((Data.List.isPrefixOf "\"" identifier) || (Data.List.isSuffixOf ")" identifier)) then do
                hoisted_N84407 <- (StringBuilder.append ((jio (jarrayToList (path) >>= \appendChars_ -> StringBuilder.append result (Prelude.take ((jget open)) (Prelude.drop ((jget start)) appendChars_))))) '.')
                hoisted_N84467 <- (GDInstructionOperands.text this identifier)
                Control.Monad.void (StringBuilder.append hoisted_N84407 (hoisted_N84467))
            else do
                Control.Monad.void (StringBuilder.append ((jio (StringBuilder.append ((jio (jarrayToList (path) >>= \appendChars_ -> StringBuilder.append result (Prelude.take ((jget open)) (Prelude.drop ((jget start)) appendChars_))))) '.'))) identifier)
            jset start ((jint (end + 1)))
            jset open ((jstringIndexOf path '[' (jget start)))
        (StringBuilder.toString ((jio (StringBuilder.append result (Prelude.drop (jget start) path)))))


-- throws Exception
objectText :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
objectText object_ a1 a2 = jmethod object_ "objectText" (\() -> (objectText_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2

objectText_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
objectText_super object_ a1 a2 = (objectText_impl (javaCast object_ :: GDInstructionOperands)) a1 a2

objectText_impl :: GDInstructionOperands -> String -> String -> IO (String)
objectText_impl this !name !field = do
    javaCatchReturn $ do
        Control.Monad.void (GDInstructionOperands.collect this name (jget (this).other))
        (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn ("")
        hoisted_N85125 <- (GDInstructionOperands.sourceLayer this (jget (this).other))
        owner <- jpure ((jget (hoisted_N85125).gdObject))
        hoisted_N85173 <- (GDInstructionVariables.has ((jget (this).variables)) owner field)
        jpure ((if hoisted_N85173 then (jio (GDInstructionOperands.variableText this owner field)) else ""))


-- throws Exception
choose :: (JavaObjectClass this_) => this_ -> String -> IO (String)
choose object_ a1 = jmethod object_ "choose" (\() -> (choose_impl (javaCast object_ :: GDInstructionOperands))) () a1

choose_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
choose_super object_ a1 = (choose_impl (javaCast object_ :: GDInstructionOperands)) a1

choose_impl :: GDInstructionOperands -> String -> IO (String)
choose_impl this !argument = do
        choices <- (String.split ((jio (GDInstructionOperands.text this argument))) "," (Prelude.negate 1))
        hoisted_N85430 <- (GDUtil.random ((jget (this).util)) (jint ((jlength choices) - 1)))
        jpure ((jindex choices (hoisted_N85430)))


parseChoice :: String -> IO (Double)
parseChoice !raw = do
    javaCatchReturn $ do
        value <- jpure ((jstringTrim raw))
        index <- newIORef =<< jpure ((if ((Data.List.isPrefixOf "+" value) || (Data.List.isPrefixOf "-" value)) then 1 else 0) :: Int)
        start <- jpure ((jget index))
        fix $ \loop -> pure () >>= \() -> when ((((jget index) < (Prelude.length value)) && ((value Prelude.!! (jget index)) >= '0')) && ((value Prelude.!! (jget index)) <= '9')) $ javaIteration (loop) $ do
            jset index (jint ((jget index) + 1))
        digits <- newIORef =<< jpure ((jint ((jget index) - start)) :: Int)
        when (((jget index) < (Prelude.length value)) && ((value Prelude.!! (jget index)) == '.')) $ do
            jset index (jint ((jget index) + 1))
            fix $ \loop -> pure () >>= \() -> when ((((jget index) < (Prelude.length value)) && ((value Prelude.!! (jget index)) >= '0')) && ((value Prelude.!! (jget index)) <= '9')) $ javaIteration (loop) $ do
                jset index (jint ((jget index) + 1))
                jset digits (jint ((jget digits) + 1))
        readIORef digits >>= \javaGuardValue_ -> when (javaGuardValue_ == 0) $ do
            javaReturn ((0 / 0 :: Double) :: Double)
        when (((jget index) < (Prelude.length value)) && ((((value Prelude.!! (jget index)) == 'E') || ((value Prelude.!! (jget index)) == 'e')))) $ do
            exp <- jpure ((jpostIncrement index (jint . (+ 1))))
            when (((jget index) < (Prelude.length value)) && ((((value Prelude.!! (jget index)) == '-') || ((value Prelude.!! (jget index)) == '+')))) $ do
                jset index (jint ((jget index) + 1))
            after <- jpure ((jget index))
            fix $ \loop -> pure () >>= \() -> when ((((jget index) < (Prelude.length value)) && ((value Prelude.!! (jget index)) >= '0')) && ((value Prelude.!! (jget index)) <= '9')) $ javaIteration (loop) $ do
                jset index (jint ((jget index) + 1))
            readIORef index >>= \javaGuardValue_ -> when (javaGuardValue_ == after) $ do
                jset index (exp)
        (jparseDouble (Prelude.take (((jget index)) - (0)) (Prelude.drop (0) value)))


digits :: (JavaObjectClass this_) => this_ -> Int64 -> Int -> IO (String)
digits object_ a1 a2 = jmethod object_ "digits" (\() -> (digits_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2

digits_super :: (JavaObjectClass this_) => this_ -> Int64 -> Int -> IO (String)
digits_super object_ a1 a2 = (digits_impl (javaCast object_ :: GDInstructionOperands)) a1 a2

digits_impl :: GDInstructionOperands -> Int64 -> Int -> IO (String)
digits_impl this !value !size = do
        text <- jpure ((javaToString value))
        jpure ((if ((Prelude.length text) < size) then (jconcatStrings [((Prelude.take (((jint (size - (Prelude.length text)))) - (0)) (Prelude.drop (0) "000"))), (text)]) else text))


-- throws Exception
text :: (JavaObjectClass this_) => this_ -> String -> IO (String)
text object_ a1 = jmethod object_ "text" (\() -> (text_impl (javaCast object_ :: GDInstructionOperands))) () a1

text_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
text_super object_ a1 = (text_impl (javaCast object_ :: GDInstructionOperands)) a1

text_impl :: GDInstructionOperands -> String -> IO (String)
text_impl this !value = do
    javaCatchReturn $ do
        expression <- (GDInstructionOperands.term value)
        when ((Prelude.null expression) || (expression == "EMPTY_STRING")) $ do
            javaReturn ("")
        plus <- (GDInstructionOperands.operator expression "+")
        when (plus > 0) $ do
            hoisted_N87332 <- (GDInstructionOperands.text this (Prelude.take ((plus) - (0)) (Prelude.drop (0) expression)))
            hoisted_N87377 <- (GDInstructionOperands.text this (Prelude.drop (jint (plus + 1)) expression))
            javaReturn ((jconcatStrings [(hoisted_N87332), (hoisted_N87377)]))
        when (Data.List.isPrefixOf "\"" expression) $ do
            javaReturn =<< (GDInstructionOperands.unquote expression)
        when (Data.List.isSuffixOf ".ClickedButtonId()" expression) $ do
            objectName <- (GDInstructionOperands.path (Prelude.take (((jstringIndexOf expression ".ClickedButtonId()" 0)) - (0)) (Prelude.drop (0) expression)))
            javaReturn =<< (HashMap.getOrDefault ((jget ((jget (this).state)).titleClicks)) objectName "")
        open <- jpure ((jstringIndexOf expression '(' 0))
        when ((open >= 0) && (Data.List.isSuffixOf ")" expression)) $ do
            function <- jpure ((Prelude.take ((open) - (0)) (Prelude.drop (0) expression)))
            arg <- jpure ((jstringTrim (Prelude.take (((jint ((Prelude.length expression) - 1))) - ((jint (open + 1)))) (Prelude.drop ((jint (open + 1))) expression))))
            when (Data.List.isPrefixOf "DialogueTree::" function) $ do
                operation <- (GDInstructionOperands.term (Prelude.drop (Prelude.length "DialogueTree::") function))
                when ("Option" == operation) $ do
                    hoisted_N88113 <- jpure ((jget (this).state))
                    hoisted_N88130 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (GDDialogueTree.option ((jget (hoisted_N88113).dialogue)) (jd2i hoisted_N88130))
                when ("OptionsCount" == operation) $ do
                    hoisted_N88214 <- (GDDialogueTree.optionCount ((jget ((jget (this).state)).dialogue)))
                    javaReturn ((javaToString (hoisted_N88214)))
                hoisted_N88264 <- jpure ((jget (this).state))
                hoisted_N88286 <- (GDInstructionOperands.unquote arg)
                javaReturn =<< (GDDialogueTree.expression ((jget (hoisted_N88264).dialogue)) operation (hoisted_N88286))
            when ((((Data.List.isSuffixOf ".PickedChoice" function) || (Data.List.isSuffixOf ".FocusedChoice" function)) || (Data.List.isSuffixOf ".Speaker" function)) || (Data.List.isSuffixOf ".Portrait" function)) $ do
                Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jstringIndexOf function '.' 0)) - (0)) (Prelude.drop (0) function)) (jget (this).other))
                (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    hoisted_N88566 <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                    box <- jpure ((jget (hoisted_N88566).dialogueBox))
                    when (box /= GDDialogueBox.eMPTY) $ do
                        when (Data.List.isSuffixOf ".PickedChoice" function) $ do
                            hoisted_N88698 <- (GDInstructionState.frameIndex ((jget (this).state)))
                            javaReturn =<< (GDDialogueBox.picked box (hoisted_N88698))
                        when (Data.List.isSuffixOf ".FocusedChoice" function) $ do
                            javaReturn =<< (GDDialogueBox.focusedChoice box)
                        when (Data.List.isSuffixOf ".Speaker" function) $ do
                            javaReturn =<< (GDDialogueBox.speaker box)
                        javaReturn =<< (GDDialogueBox.portrait box)
            when (((Data.List.isSuffixOf ".SelectedItem" function) || (Data.List.isSuffixOf ".LockedItemChoice" function)) || (Data.List.isSuffixOf ".FocusedItem" function)) $ do
                Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jstringIndexOf function '.' 0)) - (0)) (Prelude.drop (0) function)) (jget (this).other))
                (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn ("")
                owner <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                readIORef (owner).characterSelector >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDCharacterSelector.eMPTY) $ do
                    when (Data.List.isSuffixOf ".LockedItemChoice" function) $ do
                        javaReturn =<< (GDCharacterSelector.lockedChoice ((jget (owner).characterSelector)))
                    when (Data.List.isSuffixOf ".FocusedItem" function) $ do
                        javaReturn =<< (GDCharacterSelector.focused ((jget (owner).characterSelector)))
                    javaReturn =<< (GDCharacterSelector.selected ((jget (owner).characterSelector)))
                javaReturn =<< (GDInstructionOperands.variableText this (jget (owner).gdObject) "SelectedItemId")
            when (((Data.List.isSuffixOf ".ItemIcon" function) || (Data.List.isSuffixOf ".EquippedItem" function)) || (Data.List.isSuffixOf ".FailureReason" function)) $ do
                Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jstringIndexOf function '.' 0)) - (0)) (Prelude.drop (0) function)) (jget (this).other))
                (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn ("")
                hoisted_N89588 <- (ArrayList.get ((jget (this).other)) 0)
                shop <- jpure ((jget (hoisted_N89588).shop))
                when (Data.List.isSuffixOf ".FailureReason" function) $ do
                    javaReturn =<< (GDShopDialog.failure shop)
                javaReturn ((if (Data.List.isSuffixOf ".ItemIcon" function) then (jio (GDShopDialog.image shop (jio (GDInstructionOperands.text this arg)))) else (jio (GDShopDialog.equipped shop (jio (GDInstructionOperands.text this arg))))))
            when ((function == "SettingsDialog::ChoiceValue") || (function == "SettingsDialog::this.gdUtil.ChoiceValue")) $ do
                hoisted_N89877 <- jpure ((jget (this).state))
                hoisted_N89891 <- (GDInstructionOperands.text this arg)
                javaReturn =<< (Values.label ((jget (hoisted_N89877).dialogs)) (hoisted_N89891))
            when ((Data.List.isInfixOf ".Swipe::" function) && (Data.List.isSuffixOf "Average4Direction" function)) $ do
                javaReturn =<< (Swipe.average ((jget ((jget (this).state)).objectSwipe)) False)
            when ((Data.List.isInfixOf ".Swipe::" function) && (Data.List.isSuffixOf "Average8Direction" function)) $ do
                javaReturn =<< (Swipe.average ((jget ((jget (this).state)).objectSwipe)) True)
            globalTextPath <- newIORef =<< jpure ("")
            comma <- newIORef =<< jpure (0 :: Int)
            source <- newIORef =<< jpure ("")
            values <- newIORef =<< jpure (javaNull)
            last <- newIORef =<< jpure (0 :: Int)
            first <- newIORef =<< jpure (0 :: Int)
            whole <- newIORef =<< jpure ("")
            find <- newIORef =<< jpure ("")
            replacement <- newIORef =<< jpure ("")
            found <- newIORef =<< jpure (0 :: Int)
            end <- newIORef =<< jpure (0 :: Int)
            split <- newIORef =<< jpure (0 :: Int)
            original <- newIORef =<< jpure ("")
            begin <- newIORef =<< jpure (0 :: Int)
            length <- newIORef =<< jpure (0 :: Int)
            layoutComma <- newIORef =<< jpure (0 :: Int)
            millis <- newIORef =<< jpure (0 :: Int64)
            clock <- newIORef =<< jpure ("")
            Control.Exception.handle (\JavaBreak -> pure ()) $ do
                let switchStart_ = (case function of { switchValue | switchValue == "" -> 0; switchValue | switchValue == "FileSystem.DesktopPath" || switchValue == "FileSystem::DesktopPath" || switchValue == "FileSystem::this.gdUtil.DesktopPath" -> 1; switchValue | switchValue == "FileSystem.DocumentsPath" || switchValue == "FileSystem::DocumentsPath" || switchValue == "FileSystem::this.gdUtil.DocumentsPath" -> 2; switchValue | switchValue == "FileSystem.PathDelimiter" || switchValue == "FileSystem::PathDelimiter" || switchValue == "FileSystem::this.gdUtil.PathDelimiter" -> 3; switchValue | switchValue == "FileSystem.UserHomePath" || switchValue == "FileSystem::UserHomePath" || switchValue == "FileSystem::this.gdUtil.UserHomePath" -> 4; switchValue | switchValue == "FileSystem.DirectoryName" || switchValue == "FileSystem::DirectoryName" || switchValue == "FileSystem::this.gdUtil.DirectoryName" -> 5; switchValue | switchValue == "FileSystem.ExtensionName" || switchValue == "FileSystem::ExtensionName" || switchValue == "FileSystem::this.gdUtil.ExtensionName" -> 6; switchValue | switchValue == "LastPressedKey" -> 7; switchValue | switchValue == "Toolbar::SelectedTool" || switchValue == "Toolbar::this.gdUtil.SelectedTool" -> 8; switchValue | switchValue == "NewLine" -> 9; switchValue | switchValue == "GetArgumentAsString" -> 10; switchValue | switchValue == "VariableString" -> 11; switchValue | switchValue == "GlobalVariableString" -> 12; switchValue | switchValue == "Choose::RandomString" || switchValue == "Choose::this.gdUtil.RandomString" -> 13; switchValue | switchValue == "ArrayTools::Join" || switchValue == "ArrayTools::this.gdUtil.Join" -> 14; switchValue | switchValue == "StrReplaceAll" || switchValue == "StrReplaceOne" -> 15; switchValue | switchValue == "SubStr" -> 16; switchValue | switchValue == "VoiceRecognition::RetrieveStatus" || switchValue == "VoiceRecognition::this.gdUtil.RetrieveStatus" -> 17; switchValue | switchValue == "VoiceRecognition::RetrieveError" || switchValue == "VoiceRecognition::this.gdUtil.RetrieveError" -> 18; switchValue | switchValue == "VoiceRecognition::RetrievetResultText" || switchValue == "VoiceRecognition::this.gdUtil.RetrievetResultText" -> 19; switchValue | switchValue == "Gamepads::this.gdUtil.GamepadType" -> 20; switchValue | switchValue == "Gamepads::this.gdUtil.LastButtonString" -> 21; switchValue | switchValue == "CommonUtils::this.gdUtil.ToLocaleString" -> 22; switchValue | switchValue == "TimeFormatter::ClipTime" || switchValue == "TimeFormatter::this.gdUtil.ClipTime" -> 23; switchValue | switchValue == "TimeFormatter::this.gdUtil.SecondsToHHMMSS000" -> 24; switchValue | switchValue == "PlayerAuthentication::this.gdUtil.Username" -> 25; switchValue | switchValue == "SwipeGesture::Layer" || switchValue == "SwipeGesture::this.gdUtil.Layer" -> 26; switchValue | switchValue == "LargeNumberToString" || switchValue == "ToString" -> 27; switchValue | switchValue == "PlayingCard::Color" || switchValue == "PlayingCard::this.gdUtil.Color" -> 28; switchValue | switchValue == "ColorConversion::HslToRgb" || switchValue == "ColorConversion::this.gdUtil.HslToRgb" -> 29; switchValue | switchValue == "ColorConversion::RgbMean" || switchValue == "ColorConversion::this.gdUtil.RgbMean" -> 30; _ -> 31 }) :: Int
                when (switchStart_ <= 0) $ do
                    javaReturn =<< (GDInstructionOperands.text this arg)
                when (switchStart_ <= 1) $ do
                    javaReturn =<< (GDDirectories.desktopPath ((jio (GDDirectories.getInstance))))
                when (switchStart_ <= 2) $ do
                    javaReturn =<< (GDDirectories.documentsPath ((jio (GDDirectories.getInstance))))
                when (switchStart_ <= 3) $ do
                    hoisted_N90928 <- (FileSystem.pathDelimiter)
                    javaReturn ((javaToString (hoisted_N90928)))
                when (switchStart_ <= 4) $ do
                    javaReturn =<< (FileSystem.userHomePath)
                when (switchStart_ <= 5) $ do
                    hoisted_N91071 <- (GDInstructionOperands.text this arg)
                    javaReturn =<< (FileSystem.directoryName (hoisted_N91071))
                when (switchStart_ <= 6) $ do
                    hoisted_N91158 <- (GDInstructionOperands.text this arg)
                    javaReturn =<< (FileSystem.extensionName (hoisted_N91158))
                when (switchStart_ <= 7) $ do
                    javaReturn =<< (GDInstructionState.lastPressedKey ((jget (this).state)))
                when (switchStart_ <= 8) $ do
                    javaReturn ((jget ((jget (this).state)).selectedTool))
                when (switchStart_ <= 9) $ do
                    javaReturn ("\n")
                when (switchStart_ <= 10) $ do
                    hoisted_N91354 <- (GDInstructionOperands.unquote arg)
                    hoisted_N91334 <- (HashMap.getOrDefault ((jget (this).arguments)) (hoisted_N91354) "")
                    javaReturn =<< (GDInstructionOperands.stringValue (hoisted_N91334))
                when (switchStart_ <= 11) $ do
                    hoisted_N91421 <- (GDInstructionOperands.scope this arg)
                    javaReturn =<< (GDInstructionOperands.variableText this (hoisted_N91421) (if (Data.List.isInfixOf "[" arg) then (jio (GDInstructionOperands.structurePath this arg)) else (jio (GDInstructionOperands.path arg))))
                when (switchStart_ <= 12) $ do
                    jset globalTextPath (jforceString ((if ((Data.List.isInfixOf "][" arg) || (Data.List.isInfixOf "." arg)) then (jio (GDInstructionOperands.structurePath this arg)) else (jio (GDInstructionOperands.path arg)))))
                    (HashMap.containsKey ((jget ((jget (this).game)).implicitStructureStrings)) (jget globalTextPath)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        javaReturn =<< (HashMap.get ((jget ((jget (this).game)).implicitStructureStrings)) (jget globalTextPath))
                    javaReturn =<< (GDInstructionOperands.variableText this (jget (this).game) (jget globalTextPath))
                when (switchStart_ <= 13) $ do
                    javaReturn =<< (GDInstructionOperands.choose this arg)
                when (switchStart_ <= 14) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset comma (assignedValue)
                    jset source (jforceString ((jstringTrim (Prelude.take (((jget comma)) - (0)) (Prelude.drop (0) arg)))))
                    hoisted_N91984 <- (GDInstructionOperands.scope this (jget source))
                    hoisted_N92006 <- (GDInstructionOperands.path (jget source))
                    assignedValue <- (GDInstructionVariables.get ((jget (this).variables)) (hoisted_N91984) (hoisted_N92006))
                    jset values (assignedValue)
                    when (Prelude.not ((javaInstanceOf (jget values) ""))) $ do
                        javaReturn ("")
                    hoisted_N92108 <- (GDInstructionOperands.text this (Prelude.drop (jint ((jget comma) + 1)) arg))
                    javaReturn =<< (String.join (hoisted_N92108) (javaCast (jget values) :: JavaArray (String)))
                when (switchStart_ <= 15) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset last (assignedValue)
                    assignedValue <- (GDInstructionOperands.operator (Prelude.take (((jget last)) - (0)) (Prelude.drop (0) arg)) ",")
                    jset first (assignedValue)
                    assignedValue <- (GDInstructionOperands.text this (Prelude.take (((jget first)) - (0)) (Prelude.drop (0) arg)))
                    jset whole (assignedValue)
                    assignedValue <- (GDInstructionOperands.text this (Prelude.take (((jget last)) - ((jint ((jget first) + 1)))) (Prelude.drop ((jint ((jget first) + 1))) arg)))
                    jset find (assignedValue)
                    assignedValue <- (GDInstructionOperands.text this (Prelude.drop (jint ((jget last) + 1)) arg))
                    jset replacement (assignedValue)
                    when (function == "StrReplaceAll") $ do
                        javaReturn ((jstringReplace (jget whole) (jget find) (jget replacement)))
                    jset found ((jstringIndexOf (jget whole) (jget find) 0))
                    javaReturn ((if ((jget found) < 0) then (jget whole) else (jconcatStrings [((Prelude.take (((jget found)) - (0)) (Prelude.drop (0) (jget whole)))), ((jget replacement)), ((Prelude.drop (jint ((jget found) + (Prelude.length (jget find)))) (jget whole)))])))
                when (switchStart_ <= 16) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset end (assignedValue)
                    assignedValue <- (GDInstructionOperands.operator (Prelude.take (((jget end)) - (0)) (Prelude.drop (0) arg)) ",")
                    jset split (assignedValue)
                    assignedValue <- (GDInstructionOperands.text this (Prelude.take (((jget split)) - (0)) (Prelude.drop (0) arg)))
                    jset original (assignedValue)
                    hoisted_N92986 <- (GDInstructionOperands.number this (Prelude.take (((jget end)) - ((jint ((jget split) + 1)))) (Prelude.drop ((jint ((jget split) + 1))) arg)))
                    jset begin ((jmin (Prelude.length (jget original)) (jmax (0) (jd2i hoisted_N92986))))
                    hoisted_N93087 <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget end) + 1)) arg))
                    jset length ((jmax (0) (jd2i hoisted_N93087)))
                    javaReturn ((Prelude.take (((jint ((jget begin) + (jmin (jget length) (jint ((Prelude.length (jget original)) - (jget begin))))))) - ((jget begin))) (Prelude.drop ((jget begin)) (jget original))))
                when (switchStart_ <= 17) $ do
                    javaReturn =<< (GDVoiceRecognition.status ((jget ((jget (this).state)).voiceRecognition)))
                when (switchStart_ <= 18) $ do
                    javaReturn =<< (GDVoiceRecognition.error ((jget ((jget (this).state)).voiceRecognition)))
                when (switchStart_ <= 19) $ do
                    javaReturn =<< (GDVoiceRecognition.result ((jget ((jget (this).state)).voiceRecognition)))
                when (switchStart_ <= 20) $ do
                    hoisted_N93466 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (GDInstructionState.gamepadType ((jget (this).state)) (jd2i hoisted_N93466))
                when (switchStart_ <= 21) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset layoutComma (assignedValue)
                    hoisted_N93579 <- (GDInstructionOperands.number this (Prelude.take (((jget layoutComma)) - (0)) (Prelude.drop (0) arg)))
                    hoisted_N93629 <- (GDInstructionOperands.text this (Prelude.drop (jint ((jget layoutComma) + 1)) arg))
                    javaReturn =<< (GDInstructionState.lastGamepadButton ((jget (this).state)) (jd2i hoisted_N93579) (hoisted_N93629))
                when (switchStart_ <= 22) $ do
                    hoisted_N93708 <- (NumberFormat.getNumberInstance)
                    hoisted_N93726 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (NumberFormat.format hoisted_N93708 (hoisted_N93726))
                when (switchStart_ <= 23) $ do
                    do
                        hoisted_N93841 <- (GDInstructionOperands.number this arg)
                        seconds <- jpure ((jmax (0) (jroundd (hoisted_N93841))))
                        hoisted_N93905 <- (GDInstructionOperands.digits this (jlrem (jldiv seconds 60) 60) 2)
                        hoisted_N93959 <- (GDInstructionOperands.digits this (jlrem seconds 60) 2)
                        partial <- jpure ((jconcatStrings [(hoisted_N93905), (":"), (hoisted_N93959)]))
                        javaReturn ((if (seconds < 3600) then partial else (jconcatStrings [((jio (GDInstructionOperands.digits this (jldiv seconds 3600) 2))), (":"), (partial)])))
                when (switchStart_ <= 24) $ do
                    hoisted_N94166 <- (GDInstructionOperands.number this arg)
                    assignedValue <- (Math.floorMod (jd2l ((hoisted_N94166 * 1000.0))) (86400000))
                    jset millis (assignedValue)
                    hoisted_N94239 <- (GDInstructionOperands.digits this (jldiv (jget millis) 3600000) 2)
                    hoisted_N94284 <- (GDInstructionOperands.digits this (jlrem (jldiv (jget millis) 60000) 60) 2)
                    hoisted_N94339 <- (GDInstructionOperands.digits this (jlrem (jldiv (jget millis) 1000) 60) 2)
                    hoisted_N94394 <- (GDInstructionOperands.digits this (jlrem (jget millis) 1000) 3)
                    jset clock ((jconcatStrings [(hoisted_N94239), (":"), (hoisted_N94284), (":"), (hoisted_N94339), ("."), (hoisted_N94394)]))
                    javaReturn ((if ((jget millis) < 3600000) then (Prelude.drop 3 (jget clock)) else (jget clock)))
                when (switchStart_ <= 25) $ do
                    javaReturn ("")
                when (switchStart_ <= 26) $ do
                    javaReturn ((jget ((jget ((jget (this).state)).swipe)).layer))
                when (switchStart_ <= 27) $ do
                    hoisted_N94628 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (GDInstructionOperands.stringValue (hoisted_N94628))
                when (switchStart_ <= 28) $ do
                    hoisted_N94704 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (GDInstructionOperands.cardColor (hoisted_N94704))
                when (switchStart_ <= 29) $ do
                    javaReturn =<< (GDInstructionOperands.hslToRgb this arg)
                when (switchStart_ <= 30) $ do
                    javaReturn =<< (GDInstructionOperands.rgbMean this arg)
                when (switchStart_ <= 31) $ do
                    when ((Data.List.isSuffixOf ".VariableString" function) && ((jget (this).selected) < (jio (ArrayList.size ((jget (this).selection)))))) $ do
                        hoisted_N94947 <- (ArrayList.get ((jget (this).selection)) (jget (this).selected))
                        anyType <- jpure ((jget (hoisted_N94947).gdObject))
                        when (function == (jconcatStrings [((jget (anyType).name)), (".VariableString")])) $ do
                            hoisted_N95072 <- (GDInstructionOperands.path arg)
                            javaReturn =<< (GDInstructionOperands.variableText this anyType (hoisted_N95072))
                    when (Data.List.isSuffixOf ".AnimationName" function) $ do
                        Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jint ((Prelude.length function) - (Prelude.length ".AnimationName")))) - (0)) (Prelude.drop (0) function)) (jget (this).other))
                        (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                            javaReturn ("")
                        hoisted_N95287 <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                        anyType <- jpure ((jget (hoisted_N95287).gdObject))
                        javaReturn =<< (GDObject.getAnimationFromIndex anyType (jget (anyType).animation))
                    when (Data.List.isSuffixOf ".ObjectName" function) $ do
                        Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jint ((Prelude.length function) - (Prelude.length ".ObjectName")))) - (0)) (Prelude.drop (0) function)) (jget (this).other))
                        hoisted_N95498 <- (ArrayList.isEmpty ((jget (this).other)))
                        javaReturn ((if hoisted_N95498 then "" else (jget ((jget ((jio (ArrayList.get ((jget (this).other)) 0))).gdObject)).name)))
                    when (Data.List.isSuffixOf ".String" function) $ do
                        Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jint ((Prelude.length function) - (Prelude.length ".String")))) - (0)) (Prelude.drop (0) function)) (jget (this).other))
                        hoisted_N95690 <- (ArrayList.isEmpty ((jget (this).other)))
                        javaReturn ((if hoisted_N95690 then "" else (jio (GDGameLayer.text ((jio (ArrayList.get ((jget (this).other)) 0)))))))
                    when (Data.List.isSuffixOf "GDGameLayer.Text" function) $ do
                        Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jint ((Prelude.length function) - (Prelude.length "GDGameLayer.Text")))) - (0)) (Prelude.drop (0) function)) (jget (this).other))
                        hoisted_N95874 <- (ArrayList.isEmpty ((jget (this).other)))
                        javaReturn ((if hoisted_N95874 then "" else (jio (GDGameLayer.text ((jio (GDInstructionOperands.sourceLayer this (jget (this).other))))))))
                    when (Data.List.isSuffixOf ".VariableString" function) $ do
                        javaReturn =<< (GDInstructionOperands.objectText this (Prelude.take (((jstringIndexOf function '.' 0)) - (0)) (Prelude.drop (0) function)) arg)
                    when ((Data.List.isSuffixOf ".Animation::Name" function) || (Data.List.isSuffixOf ".Animation::this.gdUtil.Name" function)) $ do
                        Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jstringIndexOf function '.' 0)) - (0)) (Prelude.drop (0) function)) (jget (this).other))
                        (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                            javaReturn ("")
                        hoisted_N96238 <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                        animated <- jpure ((jget (hoisted_N96238).gdObject))
                        javaReturn =<< (GDObject.getAnimationFromIndex animated (jget (animated).animation))
                    when (Data.List.isSuffixOf ".AnimationName" function) $ do
                        Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jint ((Prelude.length function) - (Prelude.length ".AnimationName")))) - (0)) (Prelude.drop (0) function)) (jget (this).other))
                        (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                            javaReturn ("")
                        hoisted_N96506 <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                        anyType <- jpure ((jget (hoisted_N96506).gdObject))
                        javaReturn =<< (GDObject.getAnimationFromIndex anyType (jget (anyType).animation))
                    when (Data.List.isSuffixOf ".ObjectName" function) $ do
                        when (Prelude.not (Prelude.null (jget ((jget (this).state)).clickedObject))) $ do
                            javaReturn ((jget ((jget (this).state)).clickedObject))
                        Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jint ((Prelude.length function) - 11))) - (0)) (Prelude.drop (0) function)) (jget (this).other))
                        hoisted_N96775 <- (ArrayList.isEmpty ((jget (this).other)))
                        javaReturn ((if hoisted_N96775 then "" else (jget ((jget ((jio (ArrayList.get ((jget (this).other)) 0))).gdObject)).name)))
                    when (Data.List.isSuffixOf ".Layer" function) $ do
                        name <- jpure ((Prelude.take (((jint ((Prelude.length function) - 6))) - (0)) (Prelude.drop (0) function)))
                        when (javaInstanceOf (jio (HashMap.get ((jget (this).arguments)) name)) "GDGameLayer") $ do
                            hoisted_N97031 <- (HashMap.get ((jget (this).arguments)) name)
                            javaReturn ((jget ((jget (((javaCast hoisted_N97031 :: GDGameLayer.GDGameLayer))).gdObject)).gdLayerName))
                        when (((jget (this).selected) < (jio (ArrayList.size ((jget (this).selection))))) && (name == (jget ((jget ((jio (ArrayList.get ((jget (this).selection)) (jget (this).selected)))).gdObject)).name))) $ do
                            hoisted_N97210 <- (ArrayList.get ((jget (this).selection)) (jget (this).selected))
                            javaReturn ((jget ((jget (hoisted_N97210).gdObject)).gdLayerName))
                        Control.Monad.void (GDInstructionOperands.collect this name (jget (this).other))
                        hoisted_N97292 <- (ArrayList.isEmpty ((jget (this).other)))
                        javaReturn ((if hoisted_N97292 then "" else (jget ((jget ((jio (ArrayList.get ((jget (this).other)) 0))).gdObject)).gdLayerName)))
                    hoisted_N97382 <- (GDInstructionOperands.number this expression)
                    javaReturn =<< (GDInstructionOperands.stringValue (hoisted_N97382))
        (HashMap.containsKey ((jget ((jget (this).state)).eventNumbers)) expression) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N97480 <- (HashMap.get ((jget ((jget (this).state)).eventNumbers)) expression)
            javaReturn =<< (GDInstructionOperands.stringValue (hoisted_N97480))
        (HashMap.containsKey ((jget (this).arguments)) expression) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N97582 <- (HashMap.get ((jget (this).arguments)) expression)
            javaReturn =<< (GDInstructionOperands.stringValue (hoisted_N97582))
        name <- (GDInstructionOperands.path expression)
        separator <- jpure ((jstringIndexOf expression '.' 0))
        when ((((separator > 0) && (Prelude.not (Data.List.isPrefixOf "this." expression))) && (Prelude.not (Data.List.isPrefixOf "globals." expression))) && (Prelude.not (Data.List.isPrefixOf "gameGlobals." expression))) $ do
            Control.Monad.void (GDInstructionOperands.collect this (Prelude.take ((separator) - (0)) (Prelude.drop (0) expression)) (jget (this).other))
            (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N97973 <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                data_ <- jpure ((jget (hoisted_N97973).gdObject))
                property <- jpure ((Prelude.drop (jint (separator + 1)) expression))
                arrayStart <- jpure ((jstringIndexOf property '[' 0))
                when (((arrayStart > 0) && (Data.List.isSuffixOf "]" property)) && (jio (GDInstructionVariables.has ((jget (this).variables)) data_ (Prelude.take ((arrayStart) - (0)) (Prelude.drop (0) property))))) $ do
                    javaReturn =<< (GDInstructionOperands.variableText this data_ property)
                (GDInstructionVariables.has ((jget (this).variables)) data_ property) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn =<< (GDInstructionOperands.variableText this data_ property)
        bracket <- jpure ((jstringIndexOf name '[' 0))
        when (((bracket > 0) && (Data.List.isSuffixOf "]" name)) && (jio (GDInstructionVariables.has ((jget (this).variables)) (jio (GDInstructionOperands.owner this name)) (Prelude.take ((bracket) - (0)) (Prelude.drop (0) name))))) $ do
            hoisted_N98584 <- (GDInstructionOperands.owner this name)
            javaReturn =<< (GDInstructionOperands.variableText this (hoisted_N98584) name)
        close <- jpure ((jstringIndexOf name "]." (jint (bracket + 1))))
        when ((bracket > 0) && (close > bracket)) $ do
            hoisted_N98762 <- (GDInstructionOperands.number this (Prelude.take ((close) - ((jint (bracket + 1)))) (Prelude.drop ((jint (bracket + 1))) name)))
            index <- jpure ((jd2i hoisted_N98762))
            field <- jpure ((jconcatStrings [((Prelude.take (((jint (bracket + 1))) - (0)) (Prelude.drop (0) name))), (javaToString index), ((Prelude.drop close name))]))
            (HashMap.containsKey ((jget ((jget (this).state)).structureStrings)) field) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn =<< (HashMap.get ((jget ((jget (this).state)).structureStrings)) field)
            childPath <- (GDInstructionOperands.structurePath this field)
            childOwner <- (GDInstructionOperands.scope this expression)
            (GDInstructionVariables.has ((jget (this).variables)) childOwner childPath) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn =<< (GDInstructionOperands.variableText this childOwner childPath)
        scope <- (GDInstructionOperands.scope this expression)
        (GDInstructionVariables.has ((jget (this).variables)) scope name) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn =<< (GDInstructionOperands.variableText this scope name)
        field <- jpure ((jstringIndexOf expression '.' 0))
        when ((field > 0) && (jio (Character.isJavaIdentifierStart (expression Prelude.!! 0)))) $ do
            javaReturn =<< (GDInstructionOperands.objectText this (Prelude.take ((field) - (0)) (Prelude.drop (0) expression)) (Prelude.drop (jint (field + 1)) expression))
        jpure (expression)


-- throws Exception
numericVariable :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (Double)
numericVariable object_ a1 a2 = jmethod object_ "numericVariable" (\() -> (numericVariable_impl (javaCast object_ :: GDInstructionOperands))) () (jtoObject a1) a2

numericVariable_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (Double)
numericVariable_super object_ a1 a2 = (numericVariable_impl (javaCast object_ :: GDInstructionOperands)) (jtoObject a1) a2

numericVariable_impl :: GDInstructionOperands -> JavaObject -> String -> IO (Double)
numericVariable_impl this scopeObject_ !path = do
    let scope = jtoObject scopeObject_
    javaCatchReturn $ do
        when (((jtoObject scope) == (jtoObject (jget (this).scene))) && (jio (HashMap.containsKey ((jget ((jget (this).state)).sliderNumbers)) path))) $ do
            javaReturn =<< (HashMap.get ((jget ((jget (this).state)).sliderNumbers)) path)
        (GDInstructionVariables.has ((jget (this).variables)) scope path) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (0.0 :: Double)
        value <- (GDInstructionVariables.get ((jget (this).variables)) scope path)
        when (javaInstanceOf value "Number") $ do
            javaReturn =<< (Number.doubleValue (((javaCast value :: Number.Number))))
        when (javaInstanceOf value "Boolean") $ do
            hoisted_N100025 <- (equals True value)
            javaReturn ((Prelude.fromIntegral (if hoisted_N100025 then 1 else 0)) :: Double)
        literal <- jpure ((jstringTrim (jio (Any.toString value))))
        when (Prelude.null literal) $ do
            javaReturn (0.0 :: Double)
        (jparseDouble literal)


-- throws Exception
behaviorValue :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> IO (Double)
behaviorValue object_ a1 a2 a3 = jmethod object_ "behaviorValue" (\() -> (behaviorValue_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2 a3

behaviorValue_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> String -> String -> IO (Double)
behaviorValue_super object_ a1 a2 a3 = (behaviorValue_impl (javaCast object_ :: GDInstructionOperands)) a1 a2 a3

behaviorValue_impl :: GDInstructionOperands -> GDGameLayer.GDGameLayer -> String -> String -> IO (Double)
behaviorValue_impl this layer !function !argument = do
    javaCatchReturn $ do
        method <- jpure ((jstringReplace function "::this.gdUtil." "::"))
        when (Data.List.isInfixOf ".PlayingCard::" method) $ do
            hoisted_N100392 <- (GDInstructionOperands.cardId this layer "PlayingCard")
            javaReturn =<< (GDInstructionOperands.cardNumber (hoisted_N100392) (Prelude.drop (jint ((jstringLastIndexOf method "::") + 2)) method))
        when (Data.List.isSuffixOf "::AimingAngle" method) $ do
            javaReturn =<< (GDTurret.angle ((jio (GDObject.turret ((jget (layer).gdObject)) (Prelude.take (((jstringIndexOf method "::" 0)) - ((jint ((jstringIndexOf method '.' 0) + 1)))) (Prelude.drop ((jint ((jstringIndexOf method '.' 0) + 1))) method))))))
        when ((Data.List.isSuffixOf ".PathPainter::IntersectionX" method) || (Data.List.isSuffixOf ".PathPainter::IntersectionY" method)) $ do
            (WeakHashMap.containsKey ((jget ((jget (this).state)).fieldPaths)) layer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                path <- (fmap (\value_ -> javaCast value_ :: GDFieldPath.GDFieldPath) (WeakHashMap.get ((jget ((jget (this).state)).fieldPaths)) layer))
                javaReturn ((if (Data.List.isSuffixOf "IntersectionX" method) then (jget (path).hitX) else (jget (path).hitY)) :: Double)
            field <- jpure ((jconcatStrings [("__behavior.PathPainter.MarchingSquare"), ((Prelude.drop (jint ((jstringIndexOf method "::" 0) + 2)) method))]))
            (GDInstructionVariables.has ((jget (this).variables)) (jget (layer).gdObject) field) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn =<< (GDInstructionOperands.numericVariable this (jget (layer).gdObject) field)
        javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Unknown behavior expression "), (function)])))


-- throws Exception
groupCenter :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Double)
groupCenter object_ a1 a2 = jmethod object_ "groupCenter" (\() -> (groupCenter_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2

groupCenter_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Double)
groupCenter_super object_ a1 a2 = (groupCenter_impl (javaCast object_ :: GDInstructionOperands)) a1 a2

groupCenter_impl :: GDInstructionOperands -> String -> Bool -> IO (Double)
groupCenter_impl this !group !horizontal = do
        layers <- (ArrayList.new_)
        Control.Monad.void (GDInstructionOperands.collect this (jstringTrim group) layers)
        min <- newIORef =<< jpure ((1 / 0 :: Double) :: Double)
        max <- newIORef =<< jpure (((-1) / 0 :: Double) :: Double)
        jpure (layers) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            (GDGameLayer.isDestroyed ((jget layer))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            hoisted_N101462 <- (GDInstructionOperands.property (jget ((jget layer)).gdObject) (if horizontal then "BoundingBoxLeft" else "BoundingBoxTop"))
            jset min ((jmin (jget min) (hoisted_N101462)))
            hoisted_N101561 <- (GDInstructionOperands.property (jget ((jget layer)).gdObject) (if horizontal then "BoundingBoxRight" else "BoundingBoxBottom"))
            jset max ((jmax (jget max) (hoisted_N101561)))
        jpure ((if ((jget min) <= (jget max)) then ((((jget min) + (jget max))) * 0.5) else 0))


-- throws Exception
betweenPositions :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Double)
betweenPositions object_ a1 a2 = jmethod object_ "betweenPositions" (\() -> (betweenPositions_impl (javaCast object_ :: GDInstructionOperands))) () a1 a2

betweenPositions_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Double)
betweenPositions_super object_ a1 a2 = (betweenPositions_impl (javaCast object_ :: GDInstructionOperands)) a1 a2

betweenPositions_impl :: GDInstructionOperands -> String -> Bool -> IO (Double)
betweenPositions_impl this !coordinates !distance = do
    javaCatchReturn $ do
        third <- (GDInstructionOperands.operator coordinates ",")
        second <- (GDInstructionOperands.operator (Prelude.take ((third) - (0)) (Prelude.drop (0) coordinates)) ",")
        first <- (GDInstructionOperands.operator (Prelude.take ((second) - (0)) (Prelude.drop (0) coordinates)) ",")
        x1 <- (GDInstructionOperands.number this (Prelude.take ((first) - (0)) (Prelude.drop (0) coordinates)))
        y1 <- (GDInstructionOperands.number this (Prelude.take ((second) - ((jint (first + 1)))) (Prelude.drop ((jint (first + 1))) coordinates)))
        x2 <- (GDInstructionOperands.number this (Prelude.take ((third) - ((jint (second + 1)))) (Prelude.drop ((jint (second + 1))) coordinates)))
        y2 <- (GDInstructionOperands.number this (Prelude.drop (jint (third + 1)) coordinates))
        when distance $ do
            javaReturn =<< (Math.hypot (x2 - x1) (y2 - y1))
        jpure (((atan2 ((y2 - y1)) ((x2 - x1))) * 180 / pi))


-- throws Exception
number :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
number object_ a1 = jmethod object_ "number" (\() -> (number_impl (javaCast object_ :: GDInstructionOperands))) () a1

number_super :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
number_super object_ a1 = (number_impl (javaCast object_ :: GDInstructionOperands)) a1

number_impl :: GDInstructionOperands -> String -> IO (Double)
number_impl this !value = do
    javaCatchReturn $ do
        expression <- (GDInstructionOperands.term value)
        when (Prelude.null expression) $ do
            javaReturn (0.0 :: Double)
        when ((expression == "gameTickTimeDelayHelper.startTime") || (expression == "this.gameTickTimeDelayHelper.startTime")) $ do
            javaReturn ((jget ((jget ((jget (this).util)).globalsGameTickTimeDelayHelper)).startTime) :: Double)
        Control.Exception.handle (\(javaCaught_ :: JavaException) -> if jexceptionIs javaCaught_ "NumberFormatException" then (let notLiteral = javaCaught_ in do
            pure ()
            ) else throwIO javaCaught_) $ do
            javaReturn =<< (jparseDouble expression)
        split <- newIORef =<< (GDInstructionOperands.operator expression "+-")
        readIORef split >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
            assignedValue <- (GDInstructionOperands.operator expression "*/")
            jset split (assignedValue)
        readIORef split >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            left <- (GDInstructionOperands.number this (Prelude.take (((jget split)) - (0)) (Prelude.drop (0) expression)))
            right <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget split) + 1)) expression))
            case (expression Prelude.!! (jget split)) of
                switchValue | switchValue == '+' -> do
                    javaReturn ((left + right) :: Double)
                switchValue | switchValue == '-' -> do
                    javaReturn ((left - right) :: Double)
                switchValue | switchValue == '*' -> do
                    javaReturn ((left * right) :: Double)
                _ -> do
                    javaReturn ((left / right) :: Double)
        when (Data.List.isPrefixOf "-" expression) $ do
            hoisted_N103431 <- (GDInstructionOperands.number this (Prelude.drop 1 expression))
            javaReturn ((Prelude.negate hoisted_N103431) :: Double)
        open <- jpure ((jstringIndexOf expression '(' 0))
        when ((open >= 0) && (Data.List.isSuffixOf ")" expression)) $ do
            function <- jpure ((Prelude.take ((open) - (0)) (Prelude.drop (0) expression)))
            arg <- jpure ((Prelude.take (((jint ((Prelude.length expression) - 1))) - ((jint (open + 1)))) (Prelude.drop ((jint (open + 1))) expression)))
            when (Data.List.isInfixOf ".Swipe::" function) $ do
                javaReturn =<< (Swipe.measure ((jget ((jget (this).state)).objectSwipe)) function)
            when (Data.List.isPrefixOf "SwipeGesture::" function) $ do
                hoisted_N103863 <- jpure ((jget (this).state))
                hoisted_N103885 <- (GDInstructionState.sceneTime ((jget (this).state)))
                javaReturn =<< (Swipe.value ((jget (hoisted_N103863).swipe)) function (hoisted_N103885))
            axes <- newIORef =<< jpure (0 :: Int)
            centerX <- newIORef =<< jpure (0.0 :: Double)
            mouseLayerX <- newIORef =<< jpure ("")
            centerY <- newIORef =<< jpure (0.0 :: Double)
            mouseLayerY <- newIORef =<< jpure ("")
            divider <- newIORef =<< jpure (0 :: Int)
            lhs <- newIORef =<< jpure (0.0 :: Double)
            rhs <- newIORef =<< jpure (0.0 :: Double)
            weight <- newIORef =<< jpure (0 :: Int)
            boundary <- newIORef =<< jpure (0 :: Int)
            from <- newIORef =<< jpure (0.0 :: Double)
            last <- newIORef =<< jpure (0 :: Int)
            first <- newIORef =<< jpure (0 :: Int)
            idExpression <- newIORef =<< jpure ("")
            touchSeparator <- newIORef =<< jpure (0 :: Int)
            touchId <- newIORef =<< jpure (0 :: Int)
            moduloComma <- newIORef =<< jpure (0 :: Int)
            divisor <- newIORef =<< jpure (0.0 :: Double)
            powerComma <- newIORef =<< jpure (0 :: Int)
            pixelComma <- newIORef =<< jpure (0 :: Int)
            px <- newIORef =<< jpure (0 :: Int)
            py <- newIORef =<< jpure (0 :: Int)
            roundSeparator <- newIORef =<< jpure (0 :: Int)
            precision <- newIORef =<< jpure (0.0 :: Double)
            stepSeparator <- newIORef =<< jpure (0 :: Int)
            limitSeparator <- newIORef =<< jpure (0 :: Int)
            floatComma <- newIORef =<< jpure (0 :: Int)
            comma <- newIORef =<< jpure (0 :: Int)
            angleSeparator <- newIORef =<< jpure (0 :: Int)
            axis <- newIORef =<< jpure ("")
            music <- newIORef =<< jpure (javaNull)
            splitAt <- newIORef =<< jpure (0 :: Int)
            sourceName <- newIORef =<< jpure ("")
            items <- newIORef =<< jpure (javaNull)
            sought <- newIORef =<< jpure (0.0 :: Double)
            separator <- newIORef =<< jpure (0 :: Int)
            inventoryName <- newIORef =<< jpure ("")
            itemName <- newIORef =<< jpure ("")
            dot <- newIORef =<< jpure (0 :: Int)
            Control.Exception.handle (\JavaBreak -> pure ()) $ do
                let switchStart_ = (case function of { switchValue | switchValue == "Gamepads::GamepadCount" || switchValue == "Gamepads::this.gdUtil.GamepadCount" -> 0; switchValue | switchValue == "SpriteMultitouchJoystick::StickAngle" || switchValue == "SpriteMultitouchJoystick::this.gdUtil.StickAngle" || switchValue == "SpriteMultitouchJoystick::StickForce" || switchValue == "SpriteMultitouchJoystick::this.gdUtil.StickForce" -> 1; switchValue | switchValue == "Gamepads::StickAngle" || switchValue == "Gamepads::this.gdUtil.StickAngle" || switchValue == "Gamepads::StickForce" || switchValue == "Gamepads::this.gdUtil.StickForce" -> 2; switchValue | switchValue == "Gamepads::LastButtonID" || switchValue == "Gamepads::this.gdUtil.LastButtonID" -> 3; switchValue | switchValue == "Gamepads::AxisValue" || switchValue == "Gamepads::this.gdUtil.AxisValue" -> 4; switchValue | switchValue == "SettingsDialog::NumberValue" || switchValue == "SettingsDialog::this.gdUtil.NumberValue" -> 5; switchValue | switchValue == "StrFind" -> 6; switchValue | switchValue == "StrLength" -> 7; switchValue | switchValue == "DistanceBetweenPositions" -> 8; switchValue | switchValue == "DeviceSensors::OrientationAlpha" || switchValue == "DeviceSensors::this.gdUtil.OrientationAlpha" -> 9; switchValue | switchValue == "DeviceSensors::OrientationBeta" || switchValue == "DeviceSensors::this.gdUtil.OrientationBeta" -> 10; switchValue | switchValue == "DeviceSensors::OrientationGamma" || switchValue == "DeviceSensors::this.gdUtil.OrientationGamma" -> 11; switchValue | switchValue == "SaveState::TimeSinceLastSave" || switchValue == "SaveState::this.gdUtil.TimeSinceLastSave" -> 12; switchValue | switchValue == "SaveState::TimeSinceLastLoad" || switchValue == "SaveState::this.gdUtil.TimeSinceLastLoad" -> 13; switchValue | switchValue == "ToRad" -> 14; switchValue | switchValue == "ToDeg" -> 15; switchValue | switchValue == "cos" -> 16; switchValue | switchValue == "sign" -> 17; switchValue | switchValue == "sin" -> 18; switchValue | switchValue == "atan2" -> 19; switchValue | switchValue == "AngleBetweenPositions" -> 20; switchValue | switchValue == "FindCenterOfObjects::CenterOfObjectsX" || switchValue == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX" || switchValue == "FindCenterOfObjects::CenterOfObjectsY" || switchValue == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY" -> 21; switchValue | switchValue == "DungeonGenerator::RoomID" || switchValue == "DungeonGenerator::this.gdUtil.RoomID" || switchValue == "DungeonGenerator::NeighborCount" || switchValue == "DungeonGenerator::this.gdUtil.NeighborCount" -> 22; switchValue | switchValue == "MinesweeperFunctions::NeighborCount" || switchValue == "MinesweeperFunctions::this.gdUtil.NeighborCount" -> 23; switchValue | switchValue == "Count" -> 24; switchValue | switchValue == "" || switchValue == "Variable" || switchValue == "VariableNumber" -> 25; switchValue | switchValue == "GlobalVariable" -> 26; switchValue | switchValue == "GetArgumentAsNumber" -> 27; switchValue | switchValue == "SceneWindowWidth" || switchValue == "CameraWidth" -> 28; switchValue | switchValue == "ScreenHeight" || switchValue == "SceneWindowHeight" || switchValue == "CameraHeight" -> 29; switchValue | switchValue == "MouseX" || switchValue == "CursorX" -> 30; switchValue | switchValue == "MouseY" || switchValue == "CursorY" -> 31; switchValue | switchValue == "min" || switchValue == "max" -> 32; switchValue | switchValue == "lerp" -> 33; switchValue | switchValue == "clamp" -> 34; switchValue | switchValue == "PinchGesture::CurrentCenterX" || switchValue == "PinchGesture::this.gdUtil.CurrentCenterX" -> 35; switchValue | switchValue == "PinchGesture::CurrentCenterY" || switchValue == "PinchGesture::this.gdUtil.CurrentCenterY" -> 36; switchValue | switchValue == "StartedTouchOrMouseCount" || switchValue == "StartedTouchCount" -> 37; switchValue | switchValue == "StartedTouchOrMouseId" || switchValue == "StartedTouchId" -> 38; switchValue | switchValue == "TouchX" || switchValue == "TouchY" -> 39; switchValue | switchValue == "ToNumber" -> 40; switchValue | switchValue == "sqrt" -> 41; switchValue | switchValue == "mod" -> 42; switchValue | switchValue == "pow" -> 43; switchValue | switchValue == "floor" -> 44; switchValue | switchValue == "ReadPixels::this.gdUtil.ReadPixelRed" || switchValue == "ReadPixels::this.gdUtil.ReadPixelGreen" || switchValue == "ReadPixels::this.gdUtil.ReadPixelBlue" || switchValue == "ReadPixels::this.gdUtil.ReadPixelAlpha" || switchValue == "ReadPixels::ReadPixelRed" || switchValue == "ReadPixels::ReadPixelGreen" || switchValue == "ReadPixels::ReadPixelBlue" || switchValue == "ReadPixels::ReadPixelAlpha" -> 45; switchValue | switchValue == "roundTo" -> 46; switchValue | switchValue == "round" -> 47; switchValue | switchValue == "ceil" -> 48; switchValue | switchValue == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX" || switchValue == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY" || switchValue == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX" || switchValue == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY" -> 49; switchValue | switchValue == "PlayingCard::Value" || switchValue == "PlayingCard::this.gdUtil.Value" || switchValue == "PlayingCard::SuiteId" || switchValue == "PlayingCard::this.gdUtil.SuiteId" -> 50; switchValue | switchValue == "PlayingCard::Count" || switchValue == "PlayingCard::this.gdUtil.Count" -> 51; switchValue | switchValue == "RectangleMovement::DistanceToClosestEdge" || switchValue == "RectangleMovement::this.gdUtil.DistanceToClosestEdge" -> 52; switchValue | switchValue == "PlayingCard::MaxValue" || switchValue == "PlayingCard::this.gdUtil.MaxValue" -> 53; switchValue | switchValue == "CurvedMovement::PathEndX" || switchValue == "CurvedMovement::PathEndY" || switchValue == "CurvedMovement::this.gdUtil.PathEndX" || switchValue == "CurvedMovement::this.gdUtil.PathEndY" -> 54; switchValue | switchValue == "XFromAngleAndDistance" || switchValue == "YFromAngleAndDistance" -> 55; switchValue | switchValue == "Choose::RandomNumber" || switchValue == "Choose::this.gdUtil.RandomNumber" -> 56; switchValue | switchValue == "RandomWithStep" -> 57; switchValue | switchValue == "Noise::Seed" || switchValue == "Noise::this.gdUtil.Seed" -> 58; switchValue | switchValue == "Noise::Simplex2" || switchValue == "Noise::this.gdUtil.Simplex2" -> 59; switchValue | switchValue == "Noise::Noise2d" || switchValue == "Noise::this.gdUtil.Noise2d" -> 60; switchValue | switchValue == "ExtendedMath::Map" || switchValue == "ExtendedMath::this.gdUtil.Map" -> 61; switchValue | switchValue == "RandomFloat" -> 62; switchValue | switchValue == "RandomFloatInRange" -> 63; switchValue | switchValue == "RandomInRange" -> 64; switchValue | switchValue == "Random" -> 65; switchValue | switchValue == "DialogueTree::OptionsCount" || switchValue == "DialogueTree::this.gdUtil.OptionsCount" -> 66; switchValue | switchValue == "AngleDifference" -> 67; switchValue | switchValue == "exp" -> 68; switchValue | switchValue == "abs" -> 69; switchValue | switchValue == "MousePointerLock::MovementX" || switchValue == "MousePointerLock::this.gdUtil.MovementX" || switchValue == "MousePointerLock::MovementY" || switchValue == "MousePointerLock::this.gdUtil.MovementY" -> 70; switchValue | switchValue == "MousePointerLock::TouchSpeedFactor" || switchValue == "MousePointerLock::this.gdUtil.TouchSpeedFactor" -> 71; switchValue | switchValue == "MousePointerLock::TouchX" || switchValue == "MousePointerLock::this.gdUtil.TouchX" || switchValue == "MousePointerLock::TouchY" || switchValue == "MousePointerLock::this.gdUtil.TouchY" -> 72; switchValue | switchValue == "WithThreeJS::this.gdUtil.CameraAngle" -> 73; switchValue | switchValue == "TimerElapsedTime" -> 74; switchValue | switchValue == "Raycaster3D::IntersectionX" || switchValue == "Raycaster3D::this.gdUtil.IntersectionX" -> 75; switchValue | switchValue == "Raycaster3D::IntersectionY" || switchValue == "Raycaster3D::this.gdUtil.IntersectionY" -> 76; switchValue | switchValue == "ColorConversion::Hue" || switchValue == "ColorConversion::this.gdUtil.Hue" -> 77; switchValue | switchValue == "ColorConversion::Saturation" || switchValue == "ColorConversion::this.gdUtil.Saturation" -> 78; switchValue | switchValue == "ColorConversion::Lightness" || switchValue == "ColorConversion::this.gdUtil.Lightness" -> 79; switchValue | switchValue == "LinkTools::CostSum" || switchValue == "LinkTools::this.gdUtil.CostSum" -> 80; switchValue | switchValue == "FPS::FPS" || switchValue == "FPS::PreciseFPS" -> 81; switchValue | switchValue == "TimeDelta" -> 82; switchValue | switchValue == "SoundChannelVolume" || switchValue == "MusicChannelVolume" -> 83; switchValue | switchValue == "MusicChannelPlayingOffset" -> 84; switchValue | switchValue == "TimeFromStart" -> 85; switchValue | switchValue == "TimeScale" -> 86; switchValue | switchValue == "LayerTimeScale" -> 87; switchValue | switchValue == "Time" -> 88; switchValue | switchValue == "CameraZoom" -> 89; switchValue | switchValue == "CameraX" || switchValue == "CameraCenterX" -> 90; switchValue | switchValue == "CameraY" || switchValue == "CameraCenterY" -> 91; switchValue | switchValue == "CameraRotation" || switchValue == "VueRotation" || switchValue == "CameraAngle" -> 92; switchValue | switchValue == "CameraBorderLeft" -> 93; switchValue | switchValue == "CameraBorderTop" -> 94; switchValue | switchValue == "CameraBorderRight" -> 95; switchValue | switchValue == "CameraBorderBottom" -> 96; switchValue | switchValue == "ArrayTools::IndexOf" || switchValue == "ArrayTools::this.gdUtil.IndexOf" -> 97; switchValue | switchValue == "Inventory::Count" || switchValue == "Inventories::ItemCount" || switchValue == "Inventories::this.gdUtil.ItemCount" || switchValue == "Inventories::ItemCapacity" || switchValue == "Inventories::this.gdUtil.ItemCapacity" -> 98; switchValue | switchValue == "SceneInstancesCount" -> 99; switchValue | switchValue == "PickedInstancesCount" -> 100; switchValue | switchValue == "VariableChildCount" -> 101; switchValue | switchValue == "GlobalVariableChildCount" -> 102; _ -> 103 }) :: Int
                when (switchStart_ <= 0) $ do
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionState.gamepadCount ((jget (this).state))))
                when (switchStart_ <= 1) $ do
                    do
                        separator <- newIORef =<< (GDInstructionOperands.operator arg ",")
                        readIORef separator >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
                            javaReturn (0.0 :: Double)
                        hoisted_N105321 <- (GDInstructionOperands.number this (Prelude.take (((jget separator)) - (0)) (Prelude.drop (0) arg)))
                        hoisted_N105371 <- (GDInstructionOperands.text this (Prelude.drop (jint ((jget separator) + 1)) arg))
                        javaReturn =<< (GDInstructionState.touchStick ((jget (this).state)) (jd2i hoisted_N105321) (hoisted_N105371) (Data.List.isSuffixOf "StickAngle" function))
                when (switchStart_ <= 2) $ do
                    do
                        stickComma <- (GDInstructionOperands.operator arg ",")
                        hoisted_N105596 <- (GDInstructionOperands.number this (Prelude.take ((stickComma) - (0)) (Prelude.drop (0) arg)))
                        hoisted_N105646 <- (GDInstructionOperands.text this (Prelude.drop (jint (stickComma + 1)) arg))
                        javaReturn =<< (GDInstructionState.stick_j3 ((jget (this).state)) (jd2i hoisted_N105596) (hoisted_N105646) (Data.List.isSuffixOf "StickAngle" function))
                when (switchStart_ <= 3) $ do
                    hoisted_N105779 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionState.lastButtonId ((jget (this).state)) (jd2i hoisted_N105779)))
                when (switchStart_ <= 4) $ do
                    do
                        lastComma <- (GDInstructionOperands.operator arg ",")
                        firstComma <- (GDInstructionOperands.operator (Prelude.take ((lastComma) - (0)) (Prelude.drop (0) arg)) ",")
                        hoisted_N106014 <- (GDInstructionOperands.number this (Prelude.take ((firstComma) - (0)) (Prelude.drop (0) arg)))
                        hoisted_N106064 <- (GDInstructionOperands.text this (Prelude.take ((lastComma) - ((jint (firstComma + 1)))) (Prelude.drop ((jint (firstComma + 1))) arg)))
                        hoisted_N106122 <- (GDInstructionOperands.text this (Prelude.drop (jint (lastComma + 1)) arg))
                        javaReturn =<< (jf2d (GDInstructionState.axisValue ((jget (this).state)) (jd2i hoisted_N106014) (hoisted_N106064) (hoisted_N106122)))
                when (switchStart_ <= 5) $ do
                    hoisted_N106223 <- jpure ((jget (this).state))
                    hoisted_N106237 <- (GDInstructionOperands.text this arg)
                    javaReturn =<< (Values.number ((jget (hoisted_N106223).dialogs)) (hoisted_N106237))
                when (switchStart_ <= 6) $ do
                    do
                        separator <- newIORef =<< (GDInstructionOperands.operator arg ",")
                        readIORef separator >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
                            javaReturn ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)) :: Double)
                        searched <- (GDInstructionOperands.text this (Prelude.take (((jget separator)) - (0)) (Prelude.drop (0) arg)))
                        hoisted_N106484 <- (GDInstructionOperands.text this (Prelude.drop (jint ((jget separator) + 1)) arg))
                        javaReturn ((Prelude.fromIntegral (jstringIndexOf searched (hoisted_N106484) 0)) :: Double)
                when (switchStart_ <= 7) $ do
                    javaReturn ((Prelude.fromIntegral (Prelude.length (jio (GDInstructionOperands.text this arg)))) :: Double)
                when (switchStart_ <= 8) $ do
                    javaReturn =<< (GDInstructionOperands.betweenPositions this arg True)
                when (switchStart_ <= 9) $ do
                    javaReturn =<< (GDInstructionState.orientationAlpha ((jget (this).state)))
                when (switchStart_ <= 10) $ do
                    javaReturn =<< (GDInstructionState.orientationBeta ((jget (this).state)))
                when (switchStart_ <= 11) $ do
                    javaReturn =<< (GDInstructionState.orientationGamma ((jget (this).state)))
                when (switchStart_ <= 12) $ do
                    hoisted_N106837 <- jpure ((jget (this).state))
                    hoisted_N106855 <- (GDInstructionState.sceneTime ((jget (this).state)))
                    javaReturn =<< (GDSceneSave.elapsed ((jget (hoisted_N106837).saves)) True (hoisted_N106855))
                when (switchStart_ <= 13) $ do
                    hoisted_N106923 <- jpure ((jget (this).state))
                    hoisted_N106941 <- (GDInstructionState.sceneTime ((jget (this).state)))
                    javaReturn =<< (GDSceneSave.elapsed ((jget (hoisted_N106923).saves)) False (hoisted_N106941))
                when (switchStart_ <= 14) $ do
                    hoisted_N106999 <- (GDInstructionOperands.number this arg)
                    javaReturn (((hoisted_N106999) * pi / 180) :: Double)
                when (switchStart_ <= 15) $ do
                    hoisted_N107060 <- (GDInstructionOperands.number this arg)
                    javaReturn (((hoisted_N107060) * 180 / pi) :: Double)
                when (switchStart_ <= 16) $ do
                    hoisted_N107121 <- (GDInstructionOperands.number this arg)
                    javaReturn ((Prelude.cos (hoisted_N107121)) :: Double)
                when (switchStart_ <= 17) $ do
                    hoisted_N107182 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (Math.signum (hoisted_N107182))
                when (switchStart_ <= 18) $ do
                    hoisted_N107243 <- (GDInstructionOperands.number this arg)
                    javaReturn ((Prelude.sin (hoisted_N107243)) :: Double)
                when (switchStart_ <= 19) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset axes (assignedValue)
                    hoisted_N107345 <- (GDInstructionOperands.number this (Prelude.take (((jget axes)) - (0)) (Prelude.drop (0) arg)))
                    hoisted_N107390 <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget axes) + 1)) arg))
                    javaReturn ((atan2 (hoisted_N107345) (hoisted_N107390)) :: Double)
                when (switchStart_ <= 20) $ do
                    javaReturn =<< (GDInstructionOperands.betweenPositions this arg False)
                when (switchStart_ <= 21) $ do
                    do
                        hoisted_N107564 <- (GDInstructionOperands.path arg)
                        Control.Monad.void (GDInstructionOperands.collect this (hoisted_N107564) (jget (this).other))
                        horizontal <- jpure ((Data.List.isSuffixOf "X" function))
                        min <- newIORef =<< jpure ((2147483647 :: Int) :: Int)
                        max <- newIORef =<< jpure (((-2147483648) :: Int) :: Int)
                        jpure ((jget (this).other)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \item -> javaIteration (pure ()) $ do
                            (isDestroyed ((jget item))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                                jset min ((jmin (jget min) (if horizontal then (jio (getXP ((jget item)))) else (jio (getYP ((jget item)))))))
                                jset max ((jmax (jget max) (if horizontal then (jio (getX2 ((jget item)))) else (jio (getY2 ((jget item)))))))
                        readIORef max >>= \javaGuardValue_ -> when (javaGuardValue_ < (jget min)) $ do
                            javaReturn ((Prelude.fromIntegral ((if horizontal then (jint ((jio (GDInstructionState.cameraLeft ((jget (this).state)) "")) + (jidiv (jio (GDUtil.sceneWindowWidth ((jget (this).util)))) 2))) else (jint ((jio (GDInstructionState.cameraTop ((jget (this).state)) "")) + (jidiv (jio (GDUtil.sceneWindowHeight ((jget (this).util)))) 2)))))) :: Double)
                        javaReturn (((((Prelude.fromIntegral (jget max)) + (Prelude.fromIntegral (jget min)))) / 2.0) :: Double)
                when (switchStart_ <= 22) $ do
                    hoisted_N108284 <- (GDInstructionOperands.path arg)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N108284) (jget (this).other))
                    hoisted_N108331 <- (ArrayList.isEmpty ((jget (this).other)))
                    javaReturn ((if hoisted_N108331 then 0 else (jio (GDInstructionOperands.numericVariable this (jget ((jio (GDInstructionOperands.sourceLayer this (jget (this).other)))).gdObject) (if (Data.List.isSuffixOf "RoomID" function) then "__DungeonGenerator.RoomID" else "__DungeonGenerator.Neighbors")))) :: Double)
                when (switchStart_ <= 23) $ do
                    hoisted_N108482 <- (GDInstructionOperands.path arg)
                    Control.Monad.void (GDInstructionOperands.collect this (hoisted_N108482) (jget (this).other))
                    hoisted_N108529 <- (ArrayList.isEmpty ((jget (this).other)))
                    javaReturn ((if hoisted_N108529 then 0 else (jio (GDInstructionOperands.numericVariable this (jget ((jio (GDInstructionOperands.sourceLayer this (jget (this).other)))).gdObject) (GDInstructionOperands.gRID_NEIGHBORS)))) :: Double)
                when (switchStart_ <= 24) $ do
                    hoisted_N108648 <- (GDInstructionOperands.path arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionOperands.countInstances this (hoisted_N108648) True))
                when (switchStart_ <= 25) $ do
                    when ((((Data.List.isInfixOf "][" arg) || (Data.List.isInfixOf "]." arg)) || (Data.List.isInfixOf ".VariableString(" arg)) || (Data.List.isInfixOf "[\"" arg)) $ do
                        hoisted_N108854 <- (GDInstructionOperands.scope this arg)
                        hoisted_N108876 <- (GDInstructionOperands.structurePath this arg)
                        javaReturn =<< (GDInstructionOperands.numericVariable this (hoisted_N108854) (hoisted_N108876))
                    javaReturn =<< (GDInstructionOperands.number this arg)
                when (switchStart_ <= 26) $ do
                    hoisted_N108961 <- jpure ((jget (this).game))
                    hoisted_N108972 <- (GDInstructionOperands.path arg)
                    javaReturn =<< (GDInstructionOperands.numericVariable this hoisted_N108961 (hoisted_N108972))
                when (switchStart_ <= 27) $ do
                    do
                        hoisted_N109075 <- (GDInstructionOperands.unquote arg)
                        argument <- jpure ((jstringTrim (jio (Any.toString ((jio (HashMap.getOrDefault ((jget (this).arguments)) (hoisted_N109075) 0)))))))
                        javaReturn ((if (Prelude.null argument) then 0.0 else (jio (jparseDouble argument))) :: Double)
                when (switchStart_ <= 28) $ do
                    javaReturn =<< (fmap Prelude.fromIntegral (GDUtil.sceneWindowWidth ((jget (this).util))))
                when (switchStart_ <= 29) $ do
                    javaReturn =<< (fmap Prelude.fromIntegral (GDUtil.sceneWindowHeight ((jget (this).util))))
                when (switchStart_ <= 30) $ do
                    hoisted_N109343 <- (GDUtil.sceneWindowWidth ((jget (this).util)))
                    jset centerX (((Prelude.fromIntegral hoisted_N109343) / 2.0))
                    assignedValue <- (GDInstructionOperands.cameraLayer this arg)
                    jset mouseLayerX (assignedValue)
                    hoisted_N109410 <- (GDInstructionState.projectedOrigin ((jget (this).state)) (jget mouseLayerX) True)
                    hoisted_N109464 <- (GDUtil.mouseX_j0 ((jget (this).util)))
                    hoisted_N109493 <- (GDInstructionState.cameraZoom ((jget (this).state)) (jget mouseLayerX))
                    javaReturn ((((Prelude.fromIntegral hoisted_N109410) + (jget centerX)) + ((((Prelude.fromIntegral hoisted_N109464) - (jget centerX))) / hoisted_N109493)) :: Double)
                when (switchStart_ <= 31) $ do
                    hoisted_N109569 <- (GDUtil.sceneWindowHeight ((jget (this).util)))
                    jset centerY (((Prelude.fromIntegral hoisted_N109569) / 2.0))
                    assignedValue <- (GDInstructionOperands.cameraLayer this arg)
                    jset mouseLayerY (assignedValue)
                    hoisted_N109636 <- (GDInstructionState.projectedOrigin ((jget (this).state)) (jget mouseLayerY) False)
                    hoisted_N109690 <- (GDUtil.mouseY_j0 ((jget (this).util)))
                    hoisted_N109719 <- (GDInstructionState.cameraZoom ((jget (this).state)) (jget mouseLayerY))
                    javaReturn ((((Prelude.fromIntegral hoisted_N109636) + (jget centerY)) + ((((Prelude.fromIntegral hoisted_N109690) - (jget centerY))) / hoisted_N109719)) :: Double)
                when (switchStart_ <= 32) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset divider (assignedValue)
                    assignedValue <- (GDInstructionOperands.number this (Prelude.take (((jget divider)) - (0)) (Prelude.drop (0) arg)))
                    jset lhs (assignedValue)
                    assignedValue <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget divider) + 1)) arg))
                    jset rhs (assignedValue)
                    javaReturn ((if ("min" == function) then (jmin (jget lhs) (jget rhs)) else (jmax (jget lhs) (jget rhs))) :: Double)
                when (switchStart_ <= 33) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset weight (assignedValue)
                    assignedValue <- (GDInstructionOperands.operator (Prelude.take (((jget weight)) - (0)) (Prelude.drop (0) arg)) ",")
                    jset boundary (assignedValue)
                    assignedValue <- (GDInstructionOperands.number this (Prelude.take (((jget boundary)) - (0)) (Prelude.drop (0) arg)))
                    jset from (assignedValue)
                    hoisted_N110240 <- (GDInstructionOperands.number this (Prelude.take (((jget weight)) - ((jint ((jget boundary) + 1)))) (Prelude.drop ((jint ((jget boundary) + 1))) arg)))
                    hoisted_N110308 <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget weight) + 1)) arg))
                    javaReturn (((jget from) + (((hoisted_N110240 - (jget from))) * hoisted_N110308)) :: Double)
                when (switchStart_ <= 34) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset last (assignedValue)
                    assignedValue <- (GDInstructionOperands.operator (Prelude.take (((jget last)) - (0)) (Prelude.drop (0) arg)) ",")
                    jset first (assignedValue)
                    hoisted_N110502 <- (GDInstructionOperands.number this (Prelude.take (((jget last)) - ((jint ((jget first) + 1)))) (Prelude.drop ((jint ((jget first) + 1))) arg)))
                    hoisted_N110577 <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget last) + 1)) arg))
                    hoisted_N110627 <- (GDInstructionOperands.number this (Prelude.take (((jget first)) - (0)) (Prelude.drop (0) arg)))
                    javaReturn ((jmax (hoisted_N110502) (jmin (hoisted_N110577) (hoisted_N110627))) :: Double)
                when (switchStart_ <= 35) $ do
                    hoisted_N110733 <- (GDInstructionOperands.text this arg)
                    javaReturn =<< (GDInstructionState.pinchCenter ((jget (this).state)) True (hoisted_N110733))
                when (switchStart_ <= 36) $ do
                    hoisted_N110814 <- (GDInstructionOperands.text this arg)
                    javaReturn =<< (GDInstructionState.pinchCenter ((jget (this).state)) False (hoisted_N110814))
                when (switchStart_ <= 37) $ do
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionState.startedTouches ((jget (this).state))))
                when (switchStart_ <= 38) $ do
                    hoisted_N110946 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionState.startedId ((jget (this).state)) (jd2i hoisted_N110946)))
                when (switchStart_ <= 39) $ do
                    jset idExpression (jforceString (arg))
                    assignedValue <- (GDInstructionOperands.operator (jget idExpression) ",")
                    jset touchSeparator (assignedValue)
                    fix $ \loop -> pure () >>= \() -> readIORef touchSeparator >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ javaIteration (loop) $ do
                        jset idExpression (jforceString ((Prelude.take (((jget touchSeparator)) - (0)) (Prelude.drop (0) (jget idExpression)))))
                        assignedValue <- (GDInstructionOperands.operator (jget idExpression) ",")
                        jset touchSeparator (assignedValue)
                    hoisted_N111201 <- (GDInstructionOperands.number this (jget idExpression))
                    jset touchId ((jd2i hoisted_N111201))
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionState.touchCoordinate ((jget (this).state)) (jget touchId) ("TouchX" == function)))
                when (switchStart_ <= 40) $ do
                    Control.Exception.handle (\(javaCaught_ :: JavaException) -> if jexceptionIs javaCaught_ "NumberFormatException" then (let invalid = javaCaught_ in do
                        javaReturn (0.0 :: Double)
                        ) else throwIO javaCaught_) $ do
                        hoisted_N111329 <- (GDInstructionOperands.text this arg)
                        javaReturn =<< (jparseDouble (hoisted_N111329))
                when (switchStart_ <= 41) $ do
                    hoisted_N111439 <- (GDInstructionOperands.number this arg)
                    javaReturn ((Prelude.sqrt (hoisted_N111439)) :: Double)
                when (switchStart_ <= 42) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset moduloComma (assignedValue)
                    assignedValue <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget moduloComma) + 1)) arg))
                    jset divisor (assignedValue)
                    javaReturn ((if ((jget divisor) == 0.0) then 0 else ((let { remainderLeft_ = (jio (GDInstructionOperands.number this (Prelude.take (((jget moduloComma)) - (0)) (Prelude.drop (0) arg)))); remainderRight_ = (jget divisor) } in remainderLeft_ - Prelude.fromIntegral (Prelude.truncate (remainderLeft_ / remainderRight_) :: Integer) * remainderRight_))) :: Double)
                when (switchStart_ <= 43) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset powerComma (assignedValue)
                    hoisted_N111745 <- (GDInstructionOperands.number this (Prelude.take (((jget powerComma)) - (0)) (Prelude.drop (0) arg)))
                    hoisted_N111790 <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget powerComma) + 1)) arg))
                    javaReturn (((hoisted_N111745) ** (hoisted_N111790)) :: Double)
                when (switchStart_ <= 44) $ do
                    hoisted_N111879 <- (GDInstructionOperands.number this arg)
                    javaReturn ((Prelude.fromIntegral (Prelude.floor (hoisted_N111879) :: Integer) :: Double) :: Double)
                when (switchStart_ <= 45) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset pixelComma (assignedValue)
                    hoisted_N112065 <- (GDInstructionOperands.number this (Prelude.take (((jget pixelComma)) - (0)) (Prelude.drop (0) arg)))
                    jset px ((jd2i hoisted_N112065))
                    hoisted_N112128 <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget pixelComma) + 1)) arg))
                    jset py ((jd2i hoisted_N112128))
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionState.channel_j3 ((jget (this).state)) function (jget px) (jget py)))
                when (switchStart_ <= 46) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset roundSeparator (assignedValue)
                    hoisted_N112321 <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget roundSeparator) + 1)) arg))
                    jset precision (((10) ** (hoisted_N112321)))
                    hoisted_N112405 <- (GDInstructionOperands.number this (Prelude.take (((jget roundSeparator)) - (0)) (Prelude.drop (0) arg)))
                    javaReturn (((Prelude.fromIntegral (Prelude.floor ((hoisted_N112405 * (jget precision)) + 0.5) :: Integer) :: Double) / (jget precision)) :: Double)
                when (switchStart_ <= 47) $ do
                    hoisted_N112516 <- (GDInstructionOperands.number this arg)
                    javaReturn ((Prelude.fromIntegral (Prelude.floor (hoisted_N112516 + 0.5) :: Integer) :: Double) :: Double)
                when (switchStart_ <= 48) $ do
                    hoisted_N112582 <- (GDInstructionOperands.number this arg)
                    javaReturn ((Prelude.fromIntegral (Prelude.ceiling (hoisted_N112582) :: Integer) :: Double) :: Double)
                when (switchStart_ <= 49) $ do
                    javaReturn =<< (GDInstructionOperands.groupCenter this arg (Data.List.isSuffixOf "X" function))
                when (switchStart_ <= 50) $ do
                    hoisted_N112788 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (GDInstructionOperands.cardNumber (hoisted_N112788) (jstringReplace (Prelude.drop (jint ((jstringLastIndexOf function "::") + 2)) function) "this.gdUtil." ""))
                when (switchStart_ <= 51) $ do
                    javaReturn ((Prelude.fromIntegral (jint (GDInstructionOperands.rANKS_PER_SUIT * GDInstructionOperands.sUITS))) :: Double)
                when (switchStart_ <= 52) $ do
                    do
                        edgeSeparator <- (GDInstructionOperands.operator arg ",")
                        when (edgeSeparator < 0) $ do
                            javaReturn (0.0 :: Double)
                        Control.Monad.void (GDInstructionOperands.rectangleObjects this (jstringTrim (Prelude.take ((edgeSeparator) - (0)) (Prelude.drop (0) arg))))
                        (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                            javaReturn (0.0 :: Double)
                        center <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                        Control.Monad.void (GDInstructionOperands.rectangleObjects this (jstringTrim (Prelude.drop (jint (edgeSeparator + 1)) arg)))
                        (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                            javaReturn (0.0 :: Double)
                        hoisted_N113369 <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                        javaReturn =<< (GDInstructionOperands.distanceToClosestEdge center (hoisted_N113369))
                when (switchStart_ <= 53) $ do
                    javaReturn ((Prelude.fromIntegral (jint (GDInstructionOperands.rANKS_PER_SUIT - 1))) :: Double)
                when (switchStart_ <= 54) $ do
                    hoisted_N113529 <- jpure ((jget (this).state))
                    hoisted_N113543 <- (GDInstructionOperands.text this arg)
                    javaReturn =<< (GDCurvePath.endpoint ((jget (hoisted_N113529).curves)) (hoisted_N113543) (Data.List.isSuffixOf "X" function))
                when (switchStart_ <= 55) $ do
                    do
                        splitAt <- newIORef =<< (GDInstructionOperands.operator arg ",")
                        readIORef splitAt >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
                            javaThrow ((JavaException "IllegalArgumentException" "Expected angle and distance"))
                        hoisted_N113772 <- (GDInstructionOperands.number this (Prelude.take (((jget splitAt)) - (0)) (Prelude.drop (0) arg)))
                        radians <- jpure (((hoisted_N113772) * pi / 180))
                        distance <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget splitAt) + 1)) arg))
                        javaReturn ((distance * ((if (Data.List.isPrefixOf "X" function) then (Prelude.cos radians) else (Prelude.sin radians)))) :: Double)
                when (switchStart_ <= 56) $ do
                    hoisted_N114064 <- (GDInstructionOperands.choose this arg)
                    javaReturn =<< (GDInstructionOperands.parseChoice (hoisted_N114064))
                when (switchStart_ <= 57) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset stepSeparator (assignedValue)
                    assignedValue <- (GDInstructionOperands.operator (Prelude.take (((jget stepSeparator)) - (0)) (Prelude.drop (0) arg)) ",")
                    jset limitSeparator (assignedValue)
                    hoisted_N114236 <- (GDInstructionOperands.number this (Prelude.take (((jget limitSeparator)) - (0)) (Prelude.drop (0) arg)))
                    hoisted_N114289 <- (GDInstructionOperands.number this (Prelude.take (((jget stepSeparator)) - ((jint ((jget limitSeparator) + 1)))) (Prelude.drop ((jint ((jget limitSeparator) + 1))) arg)))
                    hoisted_N114355 <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget stepSeparator) + 1)) arg))
                    javaReturn =<< (GDUtil.randomWithStep ((jget (this).util)) (jd2i hoisted_N114236) (jd2i hoisted_N114289) (jd2i hoisted_N114355))
                when (switchStart_ <= 58) $ do
                    javaReturn =<< (fmap Prelude.fromIntegral (GDNoise2D.seed ((jget ((jget (this).state)).noise))))
                when (switchStart_ <= 59) $ do
                    do
                        noiseSeparator <- (GDInstructionOperands.operator arg ",")
                        hoisted_N114597 <- (GDInstructionOperands.number this (Prelude.take ((noiseSeparator) - (0)) (Prelude.drop (0) arg)))
                        hoisted_N114647 <- (GDInstructionOperands.number this (Prelude.drop (jint (noiseSeparator + 1)) arg))
                        javaReturn =<< (GDInstructionState.noise2d ((jget (this).state)) "" (hoisted_N114597) (hoisted_N114647))
                when (switchStart_ <= 60) $ do
                    do
                        noiseSecondComma <- (GDInstructionOperands.operator arg ",")
                        noiseFirstComma <- (GDInstructionOperands.operator (Prelude.take ((noiseSecondComma) - (0)) (Prelude.drop (0) arg)) ",")
                        generator <- (GDInstructionOperands.text this (Prelude.take ((noiseFirstComma) - (0)) (Prelude.drop (0) arg)))
                        hoisted_N114996 <- (GDInstructionOperands.number this (Prelude.take ((noiseSecondComma) - ((jint (noiseFirstComma + 1)))) (Prelude.drop ((jint (noiseFirstComma + 1))) arg)))
                        hoisted_N115059 <- (GDInstructionOperands.number this (Prelude.drop (jint (noiseSecondComma + 1)) arg))
                        javaReturn =<< (GDInstructionState.noise2d ((jget (this).state)) generator (hoisted_N114996) (hoisted_N115059))
                when (switchStart_ <= 61) $ do
                    do
                        numbers <- jpure ((jnewArray (5) 0.0 :: JavaArray (Double)))
                        end <- newIORef =<< jpure ((Prelude.length arg) :: Int)
                        forM_ [4, 4 + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
                            start <- (GDInstructionOperands.operator (Prelude.take (((jget end)) - (0)) (Prelude.drop (0) arg)) ",")
                            assignedValue <- (GDInstructionOperands.number this (Prelude.take (((jget end)) - ((jint (start + 1)))) (Prelude.drop ((jint (start + 1))) arg)))
                            jsetIndex numbers (index) (assignedValue)
                            jset end (start)
                        when ((jindex numbers (2)) == (jindex numbers (1))) $ do
                            javaReturn ((jindex numbers (3)) :: Double)
                        javaReturn (((jindex numbers (3)) + (((((jindex numbers (0)) - (jindex numbers (1)))) * (((jindex numbers (4)) - (jindex numbers (3))))) / (((jindex numbers (2)) - (jindex numbers (1)))))) :: Double)
                when (switchStart_ <= 62) $ do
                    hoisted_N115779 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (jf2d (GDUtil.randomFloat ((jget (this).util)) (hoisted_N115779)))
                when (switchStart_ <= 63) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset floatComma (assignedValue)
                    hoisted_N115887 <- (GDInstructionOperands.number this (Prelude.take (((jget floatComma)) - (0)) (Prelude.drop (0) arg)))
                    hoisted_N115932 <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget floatComma) + 1)) arg))
                    javaReturn =<< (jf2d (GDUtil.randomFloatInRange ((jget (this).util)) (hoisted_N115887) (hoisted_N115932)))
                when (switchStart_ <= 64) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset comma (assignedValue)
                    hoisted_N116068 <- (GDInstructionOperands.number this (Prelude.take (((jget comma)) - (0)) (Prelude.drop (0) arg)))
                    hoisted_N116121 <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget comma) + 1)) arg))
                    javaReturn =<< (fmap Prelude.fromIntegral (GDUtil.randomInRange ((jget (this).util)) (jd2i hoisted_N116068) (jd2i hoisted_N116121)))
                when (switchStart_ <= 65) $ do
                    hoisted_N116221 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDUtil.random ((jget (this).util)) (jd2i hoisted_N116221)))
                when (switchStart_ <= 66) $ do
                    javaReturn =<< (fmap Prelude.fromIntegral (GDDialogueTree.optionCount ((jget ((jget (this).state)).dialogue))))
                when (switchStart_ <= 67) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset angleSeparator (assignedValue)
                    hoisted_N116392 <- (GDInstructionOperands.number this (Prelude.take (((jget angleSeparator)) - (0)) (Prelude.drop (0) arg)))
                    hoisted_N116437 <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget angleSeparator) + 1)) arg))
                    javaReturn =<< (Math.iEEEremainder (hoisted_N116392 - hoisted_N116437) (360.0))
                when (switchStart_ <= 68) $ do
                    hoisted_N116531 <- (GDInstructionOperands.number this arg)
                    javaReturn ((Prelude.exp (hoisted_N116531)) :: Double)
                when (switchStart_ <= 69) $ do
                    hoisted_N116592 <- (GDInstructionOperands.number this arg)
                    javaReturn ((Prelude.abs (hoisted_N116592)) :: Double)
                when (switchStart_ <= 70) $ do
                    hoisted_N116689 <- jpure ((jget (this).state))
                    hoisted_N116703 <- (GDUtil.mouseX_j0 ((jget (this).util)))
                    hoisted_N116722 <- (GDUtil.mouseY_j0 ((jget (this).util)))
                    Control.Monad.void (GDRelativePointer.hover ((jget (hoisted_N116689).relativePointer)) (hoisted_N116703) (hoisted_N116722))
                    javaReturn ((if (Data.List.isSuffixOf "MovementX" function) then (jget ((jget ((jget (this).state)).relativePointer)).dx) else (jget ((jget ((jget (this).state)).relativePointer)).dy)) :: Double)
                when (switchStart_ <= 71) $ do
                    javaReturn ((jget ((jget ((jget (this).state)).relativePointer)).touchSpeed) :: Double)
                when (switchStart_ <= 72) $ do
                    hoisted_N116970 <- (GDInstructionOperands.number this arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionState.touchCoordinate ((jget (this).state)) (jd2i hoisted_N116970) (Data.List.isSuffixOf "TouchX" function)))
                when (switchStart_ <= 73) $ do
                    assignedValue <- (GDInstructionOperands.text this arg)
                    jset axis (assignedValue)
                    when ("X" == (jget axis)) $ do
                        hoisted_N117109 <- (Math.iEEEremainder (jget ((jget (this).state)).cameraPitch) 360)
                        javaReturn ((Prelude.negate hoisted_N117109) :: Double)
                    when ("Y" == (jget axis)) $ do
                        javaReturn =<< (Math.iEEEremainder (jget ((jget (this).state)).cameraYaw) 360)
                    javaThrow ((JavaException "UnsupportedOperationException" (jconcatStrings [("Camera axis "), ((jget axis))])))
                when (switchStart_ <= 74) $ do
                    hoisted_N117311 <- (GDInstructionOperands.text this arg)
                    javaReturn =<< (GDInstructionState.timerSeconds ((jget (this).state)) (hoisted_N117311))
                when (switchStart_ <= 75) $ do
                    javaReturn ((jget ((jget (this).state)).intersectionX) :: Double)
                when (switchStart_ <= 76) $ do
                    javaReturn ((jget ((jget (this).state)).intersectionY) :: Double)
                when (switchStart_ <= 77) $ do
                    hoisted_N117521 <- (GDInstructionOperands.text this arg)
                    hoisted_N117504 <- (GDInstruction.tintColor (hoisted_N117521))
                    hoisted_N117483 <- (Hsl.new_1 (hoisted_N117504))
                    javaReturn (((jget (hoisted_N117483).hue) * 360) :: Double)
                when (switchStart_ <= 78) $ do
                    hoisted_N117635 <- (GDInstructionOperands.text this arg)
                    hoisted_N117618 <- (GDInstruction.tintColor (hoisted_N117635))
                    hoisted_N117597 <- (Hsl.new_1 (hoisted_N117618))
                    javaReturn (((jget (hoisted_N117597).saturation) * 100) :: Double)
                when (switchStart_ <= 79) $ do
                    hoisted_N117749 <- (GDInstructionOperands.text this arg)
                    hoisted_N117732 <- (GDInstruction.tintColor (hoisted_N117749))
                    hoisted_N117711 <- (Hsl.new_1 (hoisted_N117732))
                    javaReturn (((jget (hoisted_N117711).lightness) * 100) :: Double)
                when (switchStart_ <= 80) $ do
                    Control.Monad.void (GDInstructionOperands.collect this (jstringTrim arg) (jget (this).other))
                    (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                        javaReturn (0.0 :: Double)
                    hoisted_N117916 <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                    javaReturn =<< (GDInstructionOperands.numericVariable this (jget (hoisted_N117916).gdObject) (GDLinkedGrid.dISTANCE))
                when (switchStart_ <= 81) $ do
                    javaReturn =<< (GDInstructionState.frameRate ((jget (this).state)))
                when (switchStart_ <= 82) $ do
                    javaReturn =<< (GDUtil.timeDelta ((jget (this).util)))
                when (switchStart_ <= 83) $ do
                    do
                        hoisted_N118185 <- (GDInstructionOperands.number this arg)
                        volumeChannel <- (fmap (\value_ -> javaCast value_ :: Channel.Channel) (get (((if ("SoundChannelVolume" == function) then (jget ((jget (this).game)).soundChannels) else (jget ((jget (this).game)).musicChannels)))) (jd2i hoisted_N118185)))
                        javaReturn ((if (volumeChannel == javaNull) then 0 else ((jget (volumeChannel).volume) + (jget (volumeChannel).volumeFraction))) :: Double)
                when (switchStart_ <= 84) $ do
                    hoisted_N118345 <- jpure ((jget (this).game))
                    hoisted_N118362 <- (GDInstructionOperands.number this arg)
                    assignedValue <- (HashMap.get ((jget (hoisted_N118345).musicChannels)) (jd2i hoisted_N118362))
                    jset music (assignedValue)
                    javaReturn ((if ((jget music) == javaNull) then 0 else ((jio (getMediaTime ((jget ((jget music)).player)))) / 1000000.0)) :: Double)
                when (switchStart_ <= 85) $ do
                    hoisted_N118475 <- (GDInstructionState.sceneTime ((jget (this).state)))
                    javaReturn (((Prelude.fromIntegral hoisted_N118475) * 0.001) :: Double)
                when (switchStart_ <= 86) $ do
                    javaReturn ((jget ((jget (this).state)).timeScale) :: Double)
                when (switchStart_ <= 87) $ do
                    hoisted_N118572 <- jpure ((jget (this).state))
                    hoisted_N118586 <- (GDInstructionOperands.text this arg)
                    javaReturn =<< (HashMap.getOrDefault ((jget (hoisted_N118572).layerTimeScale)) (hoisted_N118586) (1.0))
                when (switchStart_ <= 88) $ do
                    hoisted_N118654 <- (GDInstructionOperands.text this arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDUtil.time ((jget (this).util)) (hoisted_N118654)))
                when (switchStart_ <= 89) $ do
                    hoisted_N118718 <- (GDInstructionOperands.cameraLayer this arg)
                    javaReturn =<< (GDInstructionState.cameraZoom ((jget (this).state)) (hoisted_N118718))
                when (switchStart_ <= 90) $ do
                    hoisted_N118799 <- (GDInstructionOperands.cameraLayer this arg)
                    hoisted_N118779 <- (GDInstructionState.cameraLeft ((jget (this).state)) (hoisted_N118799))
                    hoisted_N118827 <- (GDUtil.sceneWindowWidth ((jget (this).util)))
                    javaReturn (((Prelude.fromIntegral hoisted_N118779) + ((Prelude.fromIntegral hoisted_N118827) / 2.0)) :: Double)
                when (switchStart_ <= 91) $ do
                    hoisted_N118909 <- (GDInstructionOperands.cameraLayer this arg)
                    hoisted_N118889 <- (GDInstructionState.cameraTop ((jget (this).state)) (hoisted_N118909))
                    hoisted_N118937 <- (GDUtil.sceneWindowHeight ((jget (this).util)))
                    javaReturn (((Prelude.fromIntegral hoisted_N118889) + ((Prelude.fromIntegral hoisted_N118937) / 2.0)) :: Double)
                when (switchStart_ <= 92) $ do
                    hoisted_N119022 <- jpure ((jget (this).state))
                    hoisted_N119036 <- (GDInstructionOperands.cameraLayer this arg)
                    javaReturn =<< (HashMap.getOrDefault ((jget (hoisted_N119022).cameraAngles)) (hoisted_N119036) (0.0))
                when (switchStart_ <= 93) $ do
                    hoisted_N119104 <- (GDInstructionOperands.cameraLayer this arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionState.cameraLeft ((jget (this).state)) (hoisted_N119104)))
                when (switchStart_ <= 94) $ do
                    hoisted_N119168 <- (GDInstructionOperands.cameraLayer this arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionState.cameraTop ((jget (this).state)) (hoisted_N119168)))
                when (switchStart_ <= 95) $ do
                    hoisted_N119236 <- (GDInstructionOperands.cameraLayer this arg)
                    hoisted_N119216 <- (GDInstructionState.cameraLeft ((jget (this).state)) (hoisted_N119236))
                    hoisted_N119260 <- (GDUtil.sceneWindowWidth ((jget (this).util)))
                    javaReturn ((Prelude.fromIntegral (jint (hoisted_N119216 + hoisted_N119260))) :: Double)
                when (switchStart_ <= 96) $ do
                    hoisted_N119324 <- (GDInstructionOperands.cameraLayer this arg)
                    hoisted_N119304 <- (GDInstructionState.cameraTop ((jget (this).state)) (hoisted_N119324))
                    hoisted_N119348 <- (GDUtil.sceneWindowHeight ((jget (this).util)))
                    javaReturn ((Prelude.fromIntegral (jint (hoisted_N119304 + hoisted_N119348))) :: Double)
                when (switchStart_ <= 97) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset splitAt (assignedValue)
                    readIORef splitAt >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
                        javaReturn ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)) :: Double)
                    assignedValue <- (GDInstructionOperands.path (jstringTrim (Prelude.take (((jget splitAt)) - (0)) (Prelude.drop (0) arg))))
                    jset sourceName (assignedValue)
                    hoisted_N119578 <- (GDInstructionOperands.scope this (jget sourceName))
                    assignedValue <- (GDInstructionVariables.get ((jget (this).variables)) (hoisted_N119578) (jget sourceName))
                    jset items (assignedValue)
                    (Class.isArray ((jio (jobjectGetClass (jget items))))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        javaReturn ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)) :: Double)
                    assignedValue <- (GDInstructionOperands.number this (Prelude.drop (jint ((jget splitAt) + 1)) arg))
                    jset sought (assignedValue)
                    forM_ [0 .. (jio (Array.getLength (jget items))) - 1] $ \at -> javaIteration (pure ()) $ do
                        item <- newIORef =<< (Array.get (jget items) at)
                        when ((javaInstanceOf (jget item) "Number") && ((jio (Number.doubleValue (((javaCast (jget item) :: Number.Number))))) == (jget sought))) $ do
                            javaReturn ((Prelude.fromIntegral at) :: Double)
                    javaReturn ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)) :: Double)
                when (switchStart_ <= 98) $ do
                    assignedValue <- (GDInstructionOperands.operator arg ",")
                    jset separator (assignedValue)
                    readIORef separator >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
                        javaReturn (0.0 :: Double)
                    assignedValue <- (GDInstructionOperands.text this (Prelude.take (((jget separator)) - (0)) (Prelude.drop (0) arg)))
                    jset inventoryName (assignedValue)
                    assignedValue <- (GDInstructionOperands.text this (Prelude.drop (jint ((jget separator) + 1)) arg))
                    jset itemName (assignedValue)
                    when (Prelude.null (jget itemName)) $ do
                        javaReturn (0.0 :: Double)
                    hoisted_N120301 <- jpure ((jget (this).scene))
                    javaReturn =<< (GDInstructionOperands.numericVariable this hoisted_N120301 (jconcatStrings [("Inventories."), ((jget inventoryName)), ("."), ((jget itemName)), (((if (Data.List.isSuffixOf "ItemCapacity" function) then ".Capacity" else ".Count")))]))
                when (switchStart_ <= 99) $ do
                    hoisted_N120429 <- (GDInstructionOperands.path arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionOperands.countInstances this (hoisted_N120429) False))
                when (switchStart_ <= 100) $ do
                    hoisted_N120494 <- (GDInstructionOperands.path arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionOperands.countInstances this (hoisted_N120494) True))
                when (switchStart_ <= 101) $ do
                    hoisted_N120567 <- (GDInstructionOperands.scope this arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionVariables.count ((jget (this).variables)) (hoisted_N120567) (if (Data.List.isInfixOf "][" arg) then (jio (GDInstructionOperands.structurePath this arg)) else (jio (GDInstructionOperands.path arg)))))
                when (switchStart_ <= 102) $ do
                    hoisted_N120707 <- jpure ((jget (this).game))
                    hoisted_N120718 <- (GDInstructionOperands.path arg)
                    javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionVariables.count ((jget (this).variables)) hoisted_N120707 (hoisted_N120718)))
                when (switchStart_ <= 103) $ do
                    jset dot ((jstringIndexOf function '.' 0))
                    readIORef dot >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
                        name <- jpure ((Prelude.take (((jget dot)) - (0)) (Prelude.drop (0) function)))
                        method <- jpure ((Prelude.drop (jint ((jget dot) + 1)) function))
                        layer <- newIORef =<< jpure (javaNull)
                        if (((jget (this).selected) < (jio (ArrayList.size ((jget (this).selection))))) && (name == (jget ((jget ((jio (ArrayList.get ((jget (this).selection)) (jget (this).selected)))).gdObject)).name))) then do
                            assignedValue <- (fmap javaCast (ArrayList.get ((jget (this).selection)) (jget (this).selected)))
                            jset layer (assignedValue)
                        else do
                            Control.Monad.void (GDInstructionOperands.collect this name (jget (this).other))
                            (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                                javaReturn (0.0 :: Double)
                            assignedValue <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                            jset layer (assignedValue)
                        behaviorSeparator <- jpure ((jstringIndexOf method "::" 0))
                        readIORef ((jget layer)).dialogueBox >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDDialogueBox.eMPTY) $ do
                            when (method == "LineCount") $ do
                                javaReturn =<< (fmap Prelude.fromIntegral (GDDialogueBox.lineCount ((jget ((jget layer)).dialogueBox))))
                            when (method == "CurrentLineIndex") $ do
                                javaReturn =<< (fmap Prelude.fromIntegral (GDDialogueBox.lineIndex ((jget ((jget layer)).dialogueBox))))
                        when (((jget ((jget layer)).weaponHud) /= GDWeaponHud.eMPTY) && (method == "ActiveSlot")) $ do
                            javaReturn =<< (fmap Prelude.fromIntegral (GDWeaponHud.selected ((jget ((jget layer)).weaponHud))))
                        when (Data.List.isPrefixOf "FireBullet::" method) $ do
                            stat <- (GDInstructionOperands.term (Prelude.drop (Prelude.length "FireBullet::") method))
                            when (stat == "ReloadTimeLeft") $ do
                                hoisted_N121792 <- jpure ((jget ((jget layer)).gdObject))
                                hoisted_N121780 <- (GDInstructionOperands.numericVariable this (hoisted_N121792) "__behavior.FireBullet.ReloadDuration")
                                hoisted_N121814 <- (GDInstructionState.readObjectTimer ((jget (this).state)) (jget layer) "__FireBullet.ReloadingTimer")
                                javaReturn ((jmax (0) (hoisted_N121780 - hoisted_N121814)) :: Double)
                            when ((((stat == "ShotsPerReload") || (stat == "ShotsBeforeNextReload")) || (stat == "AmmoQuantity")) || (stat == "ReloadDuration")) $ do
                                javaReturn =<< (GDInstructionOperands.numericVariable this (jget ((jget layer)).gdObject) (jconcatStrings [("__behavior.FireBullet."), (stat)]))
                        readIORef ((jget layer)).upgradePicker >>= \javaGuardValue_ -> when (javaGuardValue_ /= GDUpgradePicker.eMPTY) $ do
                            when ((method == "RerollCount") || (method == "this.gdUtil.RerollCount")) $ do
                                javaReturn ((Prelude.fromIntegral (jget ((jget ((jget layer)).upgradePicker)).rerolls)) :: Double)
                            when ((method == "CardCount") || (method == "this.gdUtil.CardCount")) $ do
                                javaReturn =<< (fmap Prelude.fromIntegral (GDUpgradePicker.count ((jget ((jget layer)).upgradePicker))))
                        when (Data.List.isPrefixOf "PlayingCard::" method) $ do
                            javaReturn =<< (GDInstructionOperands.behaviorValue this (jget layer) function arg)
                        when (((behaviorSeparator > 0) && (Data.List.isSuffixOf "Id" method)) && (Prelude.null arg)) $ do
                            behavior <- jpure ((Prelude.take (((jint (behaviorSeparator + 2))) - (0)) (Prelude.drop (0) method)))
                            property <- (GDInstructionOperands.term (Prelude.drop (jint (behaviorSeparator + 2)) method))
                            javaReturn =<< (GDInstructionOperands.numericVariable this (jget ((jget layer)).gdObject) (jconcatStrings [(behavior), (property)]))
                        when ((method == "TweenBehavior::Progress") || (method == "TweenBehavior::this.gdUtil.Progress")) $ do
                            hoisted_N122706 <- jpure ((jget (this).state))
                            hoisted_N122728 <- (GDInstructionOperands.text this arg)
                            hoisted_N122750 <- (GDInstructionState.sceneTime ((jget (this).state)))
                            javaReturn =<< (GDPositionTweens.progress ((jget (hoisted_N122706).tweens)) (jget layer) (hoisted_N122728) (hoisted_N122750))
                        when ((("JoystickAngle" == method) || ("JoystickForce" == method)) || ("StickAngle" == method)) $ do
                            javaReturn =<< (GDInstructionState.joystick ((jget (this).state)) (jget layer) (Prelude.not ("JoystickForce" == method)))
                        when (("StickForce" == method) && (javaInstanceOf (jget ((jget layer)).gdObject) "SoftJoystickInterface")) $ do
                            javaReturn =<< (GDInstructionState.joystick ((jget (this).state)) (jget layer) False)
                        when ((method == "PlatformerObject::MaxSpeed") || (method == "PlatformerObject::this.gdUtil.MaxSpeed")) $ do
                            javaReturn =<< (GDPlatformMotion.maximumSpeed ((jget ((jget (this).state)).platforms)) (jget layer))
                        when (Data.List.isPrefixOf "PlatformerObject::" method) $ do
                            setting <- jpure ((jstringReplace (Prelude.drop (jint (behaviorSeparator + 2)) method) "this.gdUtil." ""))
                            case setting of
                                switchValue | switchValue == "Gravity" -> do
                                    javaReturn =<< (GDPlatformMotion.gravity_j1 ((jget ((jget (this).state)).platforms)) (jget layer))
                                switchValue | switchValue == "MaxFallingSpeed" -> do
                                    javaReturn =<< (GDPlatformMotion.maxFall_j1 ((jget ((jget (this).state)).platforms)) (jget layer))
                                switchValue | switchValue == "JumpSustainTime" -> do
                                    javaReturn =<< (GDPlatformMotion.sustain_j1 ((jget ((jget (this).state)).platforms)) (jget layer))
                                switchValue | switchValue == "JumpSpeed" -> do
                                    javaReturn =<< (GDPlatformMotion.jumpSpeed_j1 ((jget ((jget (this).state)).platforms)) (jget layer))
                                _ -> pure ()
                        when (Data.List.isPrefixOf "PlatformerEvaluator::" method) $ do
                            measurement <- jpure ((jstringReplace (Prelude.drop (jint (behaviorSeparator + 2)) method) "this.gdUtil." ""))
                            jumpSeparator <- (GDInstructionOperands.operator arg ",")
                            when ((measurement == "JumpPeakY") || (measurement == "JumpPeakTime")) $ do
                                hoisted_N123763 <- jpure ((jget (this).state))
                                hoisted_N123797 <- (GDInstructionOperands.number this arg)
                                javaReturn =<< (GDPlatformMotion.evaluateJump ((jget (hoisted_N123763).platforms)) (jget layer) measurement 0 (hoisted_N123797))
                            when ((jumpSeparator >= 0) && ((((measurement == "JumpY") || (measurement == "JumpUpTime")) || (measurement == "JumpDownTime")))) $ do
                                hoisted_N123955 <- jpure ((jget (this).state))
                                hoisted_N123985 <- (GDInstructionOperands.number this (Prelude.take ((jumpSeparator) - (0)) (Prelude.drop (0) arg)))
                                hoisted_N124030 <- (GDInstructionOperands.number this (Prelude.drop (jint (jumpSeparator + 1)) arg))
                                javaReturn =<< (GDPlatformMotion.evaluateJump ((jget (hoisted_N123955).platforms)) (jget layer) measurement (hoisted_N123985) (hoisted_N124030))
                        when ((Data.List.isSuffixOf "::CurrentSpeed" method) || (Data.List.isSuffixOf "::this.gdUtil.CurrentSpeed" method)) $ do
                            javaReturn =<< (GDPlatformMotion.horizontalSpeed ((jget ((jget (this).state)).platforms)) (jget layer))
                        when ((Data.List.isPrefixOf "Physics2::" method) || (Data.List.isPrefixOf "Physics2Behavior::" method)) $ do
                            property <- jpure ((jstringReplace (Prelude.drop (jint ((jstringIndexOf method "::" 0) + 2)) method) "this.gdUtil." ""))
                            when (property == "TimeScale") $ do
                                javaReturn =<< (GDPhysicsWorld.timeScale_j0 ((jio (GDInstructionState.physics ((jget (this).state))))))
                            when ((Data.List.isInfixOf "Joint" property) && (Prelude.not (property == "JointReactionForce"))) $ do
                                hoisted_N124495 <- (GDInstructionState.physics ((jget (this).state)))
                                hoisted_N124527 <- (GDInstructionOperands.number this arg)
                                javaReturn =<< (GDPhysicsWorld.jointValue hoisted_N124495 property (jd2i hoisted_N124527))
                            when (property == "Mass") $ do
                                javaReturn =<< (GDPhysicsWorld.mass ((jio (GDInstructionState.physics ((jget (this).state))))) (jget layer))
                            when (property == "MassCenterX") $ do
                                javaReturn =<< (GDPhysicsWorld.massCenter ((jio (GDInstructionState.physics ((jget (this).state))))) (jget layer) True)
                            when (property == "MassCenterY") $ do
                                javaReturn =<< (GDPhysicsWorld.massCenter ((jio (GDInstructionState.physics ((jget (this).state))))) (jget layer) False)
                            when (property == "LinearVelocityAngle") $ do
                                (GDPhysicsWorld.ready ((jio (GDInstructionState.physics ((jget (this).state)))))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                                    javaReturn (0.0 :: Double)
                                hoisted_N124915 <- (GDPhysicsWorld.velocity_j2 ((jio (GDInstructionState.physics ((jget (this).state))))) (jget layer) False)
                                hoisted_N124957 <- (GDPhysicsWorld.velocity_j2 ((jio (GDInstructionState.physics ((jget (this).state))))) (jget layer) True)
                                javaReturn (((atan2 (hoisted_N124915) (hoisted_N124957)) * 180 / pi) :: Double)
                            when ((property == "LinearVelocity") || (property == "LinearVelocityLength")) $ do
                                (GDPhysicsWorld.ready ((jio (GDInstructionState.physics ((jget (this).state)))))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                                    javaReturn (0.0 :: Double)
                                hoisted_N125137 <- (GDPhysicsWorld.velocity_j2 ((jio (GDInstructionState.physics ((jget (this).state))))) (jget layer) True)
                                hoisted_N125179 <- (GDPhysicsWorld.velocity_j2 ((jio (GDInstructionState.physics ((jget (this).state))))) (jget layer) False)
                                javaReturn =<< (Math.hypot (hoisted_N125137) (hoisted_N125179))
                            when ((property == "LinearVelocityX") || (property == "LinearVelocityY")) $ do
                                (GDPhysicsWorld.ready ((jio (GDInstructionState.physics ((jget (this).state)))))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                                    hoisted_N125331 <- (GDInstructionState.physics ((jget (this).state)))
                                    javaReturn =<< (GDPhysicsWorld.velocity_j2 hoisted_N125331 (jget layer) (Data.List.isSuffixOf "X" property))
                        when ((Data.List.isSuffixOf "::JointReactionForce" method) || (Data.List.isSuffixOf "::this.gdUtil.JointReactionForce" method)) $ do
                            hoisted_N125464 <- (GDInstructionState.physics ((jget (this).state)))
                            hoisted_N125488 <- (GDInstructionOperands.number this arg)
                            javaReturn =<< (GDPhysicsWorld.reactionForce hoisted_N125464 (jd2i hoisted_N125488))
                        when (Data.List.isPrefixOf "RectangleMovement::" method) $ do
                            javaReturn =<< (GDRectanglePath.value ((jget ((jget layer)).rectanglePath)) (jstringReplace (Prelude.drop (jint ((jstringLastIndexOf method ':') + 1)) method) "this.gdUtil." ""))
                        when ((Data.List.isPrefixOf "SpeedPathMovement::" method) && (Data.List.isSuffixOf "MovementAngle" method)) $ do
                            javaReturn =<< (GDCurvePath.angle ((jget ((jget (this).state)).curves)) (jget layer))
                        when ((Data.List.isPrefixOf "SpeedPathMovement::" method) && (Data.List.isSuffixOf "Speed" method)) $ do
                            javaReturn =<< (GDCurvePath.speed ((jget ((jget (this).state)).curves)) (jget layer))
                        when (("TopDownMovement::Angle" == method) || ("TopDownMovement::this.gdUtil.Angle" == method)) $ do
                            javaReturn =<< (GDTopDownMotion.angle ((jget ((jget (this).state)).topDown)) (jget layer))
                        when ((method == "Territory::Completion") || (method == "Territory::this.gdUtil.Completion")) $ do
                            javaReturn =<< (fmap Prelude.fromIntegral (GDMarchingField.completion ((jget ((jget layer)).field))))
                        when (Data.List.isPrefixOf "MarchingSquaresBehavior::" method) $ do
                            fieldMethod <- (GDInstructionOperands.term (Prelude.drop (jint ((jstringIndexOf method "::" 0) + 2)) method))
                            when ("CellWidth" == fieldMethod) $ do
                                javaReturn =<< (GDMarchingField.cellWidth ((jget ((jget layer)).field)))
                            when ("CellHeight" == fieldMethod) $ do
                                javaReturn =<< (GDMarchingField.cellHeight ((jget ((jget layer)).field)))
                            when ("ContourThreshold" == fieldMethod) $ do
                                javaReturn =<< (GDMarchingField.threshold ((jget ((jget layer)).field)))
                            when ("DimensionX" == fieldMethod) $ do
                                javaReturn =<< (fmap Prelude.fromIntegral (GDMarchingField.columns ((jget ((jget layer)).field))))
                            when ("DimensionY" == fieldMethod) $ do
                                javaReturn =<< (fmap Prelude.fromIntegral (GDMarchingField.rows ((jget ((jget layer)).field))))
                            when (("AreaLeft" == fieldMethod) || ("AreaTop" == fieldMethod)) $ do
                                javaReturn (0.0 :: Double)
                            when ("AreaRight" == fieldMethod) $ do
                                javaReturn =<< (fmap Prelude.fromIntegral (GDMarchingField.width ((jget ((jget layer)).field))))
                            when ("AreaBottom" == fieldMethod) $ do
                                javaReturn =<< (fmap Prelude.fromIntegral (GDMarchingField.height ((jget ((jget layer)).field))))
                            when ((("NormalX" == fieldMethod) || ("NormalY" == fieldMethod)) || ("NormalZ" == fieldMethod)) $ do
                                normalSeparator <- (GDInstructionOperands.operator arg ",")
                                hoisted_N126873 <- (GDInstructionOperands.number this (Prelude.take ((normalSeparator) - (0)) (Prelude.drop (0) arg)))
                                hoisted_N126918 <- (GDInstructionOperands.number this (Prelude.drop (jint (normalSeparator + 1)) arg))
                                javaReturn =<< (GDMarchingField.normal ((jget ((jget layer)).field)) (hoisted_N126873) (hoisted_N126918) ((Prelude.fromIntegral (Prelude.fromEnum (fieldMethod Prelude.!! 6))) - (Prelude.fromIntegral (Prelude.fromEnum ('X' :: Char)))))
                            when ("FieldValue" == fieldMethod) $ do
                                pointComma <- (GDInstructionOperands.operator arg ",")
                                hoisted_N127126 <- (GDInstructionOperands.number this (Prelude.take ((pointComma) - (0)) (Prelude.drop (0) arg)))
                                hoisted_N127171 <- (GDInstructionOperands.number this (Prelude.drop (jint (pointComma + 1)) arg))
                                javaReturn =<< (GDMarchingField.valueAt ((jget ((jget layer)).field)) (hoisted_N127126) (hoisted_N127171))
                        when (((Data.List.isInfixOf "::" method) && (Prelude.not (Data.List.isPrefixOf "DraggableSliderControl::" method))) && (Prelude.not (Data.List.isPrefixOf "Physics2::this.gdUtil.LinearVelocity" method))) $ do
                            javaReturn =<< (GDInstructionOperands.behaviorValue this (jget layer) function arg)
                        when ((method == "Charges") || (method == "this.gdUtil.Charges")) $ do
                            hoisted_N127459 <- (GDInstructionOperands.text this arg)
                            javaReturn =<< (fmap Prelude.fromIntegral (GDAbilityBar.charges ((jget ((jget layer)).abilities)) (hoisted_N127459)))
                        when (method == "ForceLength") $ do
                            javaReturn =<< (GDEventForces.speed ((jget ((jget (this).state)).eventForces)) (jget layer))
                        when ((method == "ForceX") || (method == "ForceY")) $ do
                            hoisted_N127639 <- jpure ((jget (this).state))
                            hoisted_N127684 <- (GDInstructionState.frameIndex ((jget (this).state)))
                            javaReturn =<< (GDEventForces.component ((jget (hoisted_N127639).eventForces)) (jget layer) (method == "ForceX") (hoisted_N127684))
                        when (method == "ForceAngle") $ do
                            javaReturn =<< (GDEventForces.angle ((jget ((jget (this).state)).eventForces)) (jget layer))
                        when (method == "ObjectTimerElapsedTime") $ do
                            hoisted_N127847 <- (GDInstructionOperands.text this arg)
                            javaReturn =<< (GDInstructionState.readObjectTimer ((jget (this).state)) (jget layer) (hoisted_N127847))
                        when (method == "AngleToObject") $ do
                            Control.Monad.void (GDInstructionOperands.collect this (jstringTrim arg) (jget (this).other))
                            (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                                javaReturn (0.0 :: Double)
                            hoisted_N128014 <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                            center <- jpure ((jget (hoisted_N128014).gdObject))
                            hoisted_N128097 <- (GDObject.centerY center)
                            hoisted_N128113 <- (GDObject.centerY ((jget ((jget layer)).gdObject)))
                            hoisted_N128142 <- (GDObject.centerX center)
                            hoisted_N128158 <- (GDObject.centerX ((jget ((jget layer)).gdObject)))
                            javaReturn (((atan2 ((jint (hoisted_N128097 - hoisted_N128113))) ((jint (hoisted_N128142 - hoisted_N128158)))) * 180 / pi) :: Double)
                        when (method == "AngleToPosition") $ do
                            angleSeparatorForPoint <- (GDInstructionOperands.operator arg ",")
                            hoisted_N128324 <- (GDInstructionOperands.number this (Prelude.drop (jint (angleSeparatorForPoint + 1)) arg))
                            hoisted_N128374 <- (GDObject.centerY ((jget ((jget layer)).gdObject)))
                            hoisted_N128403 <- (GDInstructionOperands.number this (Prelude.take ((angleSeparatorForPoint) - (0)) (Prelude.drop (0) arg)))
                            hoisted_N128448 <- (GDObject.centerX ((jget ((jget layer)).gdObject)))
                            javaReturn (((atan2 ((hoisted_N128324 - (Prelude.fromIntegral hoisted_N128374))) ((hoisted_N128403 - (Prelude.fromIntegral hoisted_N128448)))) * 180 / pi) :: Double)
                        when (method == "VariableChildCount") $ do
                            hoisted_N128535 <- jpure ((jget ((jget layer)).gdObject))
                            hoisted_N128551 <- (GDInstructionOperands.path arg)
                            javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionVariables.count ((jget (this).variables)) (hoisted_N128535) (hoisted_N128551)))
                        when (method == "Sprite") $ do
                            javaReturn =<< (IndexedAnimation.getFrame ((jio (GDGameLayer.getIndexedAnimationInterface ((jget layer))))))
                        when (method == "XOffset") $ do
                            javaReturn ((jget ((jget layer)).textureOffsetX) :: Double)
                        when (method == "YOffset") $ do
                            javaReturn ((jget ((jget layer)).textureOffsetY) :: Double)
                        when (method == "ClaimedReward") $ do
                            javaReturn =<< (GDInstructionOperands.numericVariable this (jget ((jget layer)).gdObject) "ClaimedAmount")
                        when (method == "ActiveSlot") $ do
                            javaReturn =<< (GDInstructionOperands.numericVariable this (jget ((jget layer)).gdObject) "ActiveSlotNum")
                        when (method == "Variable") $ do
                            javaReturn =<< (GDInstructionOperands.numericVariable this (jget ((jget layer)).gdObject) arg)
                        when ("Physics2::this.gdUtil.LinearVelocityX" == method) $ do
                            javaReturn =<< (fmap Prelude.fromIntegral (GDGameLayer.isMovingX ((jget layer))))
                        when ("Physics2::this.gdUtil.LinearVelocityY" == method) $ do
                            javaReturn =<< (fmap Prelude.fromIntegral (GDGameLayer.isMovingY ((jget layer))))
                        when ("DistanceToPosition" == method) $ do
                            distanceComma <- (GDInstructionOperands.operator arg ",")
                            hoisted_N129198 <- (GDInstructionOperands.number this (Prelude.take ((distanceComma) - (0)) (Prelude.drop (0) arg)))
                            hoisted_N129243 <- (GDObject.centerX ((jget ((jget layer)).gdObject)))
                            hoisted_N129272 <- (GDInstructionOperands.number this (Prelude.drop (jint (distanceComma + 1)) arg))
                            hoisted_N129322 <- (GDObject.centerY ((jget ((jget layer)).gdObject)))
                            javaReturn =<< (Math.hypot (hoisted_N129198 - (Prelude.fromIntegral hoisted_N129243)) (hoisted_N129272 - (Prelude.fromIntegral hoisted_N129322)))
                        when ("Distance" == method) $ do
                            Control.Monad.void (GDInstructionOperands.collect this arg (jget (this).other))
                            (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                                javaReturn (0.0 :: Double)
                            hoisted_N129484 <- (ArrayList.get ((jget (this).other)) 0)
                            target <- jpure ((jget (hoisted_N129484).gdObject))
                            hoisted_N129551 <- (GDObject.centerX target)
                            hoisted_N129567 <- (GDObject.centerX ((jget ((jget layer)).gdObject)))
                            hoisted_N129596 <- (GDObject.centerY target)
                            hoisted_N129612 <- (GDObject.centerY ((jget ((jget layer)).gdObject)))
                            javaReturn =<< (Math.hypot (jint (hoisted_N129551 - hoisted_N129567)) (jint (hoisted_N129596 - hoisted_N129612)))
                        when ("ChosenLevel" == method) $ do
                            javaReturn ((Prelude.fromIntegral (jget ((jget ((jget layer)).selector)).chosen)) :: Double)
                        when ("ItemLevel" == method) $ do
                            hoisted_N129764 <- (GDInstructionOperands.text this arg)
                            javaReturn =<< (fmap Prelude.fromIntegral (GDShopDialog.level ((jget ((jget layer)).shop)) (hoisted_N129764)))
                        when ("Money" == method) $ do
                            hoisted_N129851 <- (GDInstructionOperands.text this arg)
                            javaReturn =<< (fmap Prelude.fromIntegral (GDShopDialog.money_j1 ((jget ((jget layer)).shop)) (hoisted_N129851)))
                        when (("Scale::Value" == method) || ("Scale::this.gdUtil.Value" == method)) $ do
                            javaReturn ((jf2d (jget ((jget ((jget layer)).gdObject)).scaleX)) :: Double)
                        when (("Value" == method) || ("this.gdUtil.Value" == method)) $ do
                            javaReturn =<< (GDPanelControls.get ((jget ((jget (this).state)).panelControls)) (jget layer))
                        when (("DraggableSliderControl::this.gdUtil.Value" == method) || ("DraggableSliderControl::Value" == method)) $ do
                            javaReturn =<< (WeakHashMap.getOrDefault ((jget ((jget (this).state)).sliderValues)) (jget layer) (0.0))
                        when ((((("PointX" == method) || ("PointY" == method))) && (jio (GDInstructionState.hasPhysics ((jget (this).state))))) && (jio (GDPhysicsWorld.hasAnchor ((jio (GDInstructionState.physics ((jget (this).state))))) (jget layer) (jio (GDInstructionOperands.path (jio (GDInstructionOperands.unquote arg))))))) $ do
                            hoisted_N130367 <- (GDInstructionState.physics ((jget (this).state)))
                            hoisted_N130413 <- (GDInstructionOperands.unquote arg)
                            hoisted_N130396 <- (GDInstructionOperands.path (hoisted_N130413))
                            javaReturn =<< (GDPhysicsWorld.anchorValue hoisted_N130367 (jget layer) (hoisted_N130396) ("PointX" == method))
                        when (("PointX" == method) || ("PointY" == method)) $ do
                            horizontal <- jpure (("PointX" == method))
                            hoisted_N130618 <- (GDInstructionOperands.unquote arg)
                            point <- (GDInstructionOperands.path (hoisted_N130618))
                            (GDInstructionState.hasOffsetOrigin ((jget (this).state)) (jget ((jget layer)).gdObject) point) >>= \javaGuardValue_ -> when (javaGuardValue_ && (Prelude.not (jio (GDPlatformMotion.usesLayerBounds ((jget ((jget (this).state)).platforms)) (jget layer))))) $ do
                                javaReturn =<< (fmap Prelude.fromIntegral (GDInstructionState.spriteWorldPoint ((jget (this).state)) (jget ((jget layer)).gdObject) point horizontal))
                            coordinate <- (GDInstructionState.pointOffset ((jget (this).state)) (jget layer) point (if horizontal then 0 else 1) (if horizontal then (jget (this).pointOffsetX) else (jget (this).pointOffsetY)))
                            scale <- jpure ((if horizontal then (jget ((jget ((jget layer)).gdObject)).scaleX) else (jget ((jget ((jget layer)).gdObject)).scaleY)))
                            offset <- jpure ((jroundf ((Prelude.abs scale) * (Prelude.fromIntegral coordinate))))
                            dimension <- jpure ((if horizontal then (jget ((jget ((jget layer)).gdObject)).width) else (jget ((jget ((jget layer)).gdObject)).height)))
                            javaReturn ((((if horizontal then (jio (GDGameLayer.getXP ((jget layer)))) else (jio (GDGameLayer.getYP ((jget layer)))))) + ((if (scale < 0.0) then (jint (dimension - offset)) else offset))) :: Double)
                        javaReturn =<< (GDInstructionOperands.expressionProperty this (jget ((jget layer)).gdObject) method)
            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Unsupported numeric expression "), (expression)])))
        (HashMap.containsKey ((jget (this).arguments)) expression) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N131477 <- (Any.toString ((jio (HashMap.get ((jget (this).arguments)) expression))))
            javaReturn =<< (jparseDouble (hoisted_N131477))
        (HashMap.containsKey ((jget ((jget (this).state)).eventNumbers)) expression) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn =<< (HashMap.get ((jget ((jget (this).state)).eventNumbers)) expression)
        arrayStart <- jpure ((jstringIndexOf expression '[' 0))
        arrayEnd <- jpure ((jstringIndexOf expression "]." (jint (arrayStart + 1))))
        when (((arrayStart > 0) && (arrayEnd > arrayStart)) && (Prelude.not (jio (HashMap.isEmpty ((jget ((jget (this).state)).structureStrings)))))) $ do
            arrayName <- (GDInstructionOperands.path (Prelude.take ((arrayStart) - (0)) (Prelude.drop (0) expression)))
            hoisted_N131928 <- (GDInstructionOperands.number this (Prelude.take ((arrayEnd) - ((jint (arrayStart + 1)))) (Prelude.drop ((jint (arrayStart + 1))) expression)))
            item <- newIORef =<< jpure ((jd2i hoisted_N131928) :: Int)
            key <- jpure ((jconcatStrings [(arrayName), (javaToString '['), (javaToString (jget item)), ((Prelude.drop arrayEnd expression))]))
            (HashMap.containsKey ((jget ((jget (this).state)).structureStrings)) key) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                valueText <- (HashMap.get ((jget ((jget (this).state)).structureStrings)) key)
                javaReturn ((if (Prelude.null valueText) then 0 else (jio (jparseDouble valueText))) :: Double)
        dot <- newIORef =<< jpure ((jstringIndexOf expression '.' 0) :: Int)
        when (((jget dot) > 0) && (Prelude.not (Data.List.isPrefixOf "this." expression))) $ do
            Control.Monad.void (GDInstructionOperands.collect this (Prelude.take (((jget dot)) - (0)) (Prelude.drop (0) expression)) (jget (this).other))
            (ArrayList.isEmpty ((jget (this).other))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N132506 <- (GDInstructionOperands.sourceLayer this (jget (this).other))
                owner <- jpure ((jget (hoisted_N132506).gdObject))
                path <- jpure ((Prelude.drop (jint ((jget dot) + 1)) expression))
                bracket <- jpure ((jstringIndexOf path '[' 0))
                when ((bracket > 0) && (Data.List.isSuffixOf "]" path)) $ do
                    fieldName <- jpure ((Prelude.take ((bracket) - (0)) (Prelude.drop (0) path)))
                    (GDInstructionVariables.has ((jget (this).variables)) owner fieldName) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        javaReturn (0.0 :: Double)
                    array <- (GDInstructionVariables.get ((jget (this).variables)) owner fieldName)
                    hoisted_N132944 <- (GDInstructionOperands.number this (Prelude.take (((jint ((Prelude.length path) - 1))) - ((jint (bracket + 1)))) (Prelude.drop ((jint (bracket + 1))) path)))
                    index <- newIORef =<< jpure ((jd2i hoisted_N132944) :: Int)
                    when (((Prelude.not (jio (Class.isArray ((jio (jobjectGetClass array)))))) || ((jget index) < 0)) || ((jget index) >= (jio (Array.getLength array)))) $ do
                        javaReturn (0.0 :: Double)
                    hoisted_N133171 <- (Array.toString ((jio (Array.get array (jget index)))))
                    javaReturn =<< (jparseDouble (hoisted_N133171))
                javaReturn =<< (GDInstructionOperands.numericVariable this owner path)
        bracketStart <- jpure ((jstringIndexOf expression '[' 0))
        when ((bracketStart > 0) && (Data.List.isSuffixOf "]" expression)) $ do
            container <- jpure ((Prelude.take ((bracketStart) - (0)) (Prelude.drop (0) expression)))
            parent <- (GDInstructionOperands.scope this container)
            field <- (GDInstructionOperands.path container)
            (GDInstructionVariables.has ((jget (this).variables)) parent field) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                javaReturn (0.0 :: Double)
            values <- (GDInstructionVariables.get ((jget (this).variables)) parent field)
            when ((Prelude.not (jio (Class.isArray ((jio (jobjectGetClass values)))))) && (Data.List.isInfixOf "." (Prelude.drop bracketStart expression))) $ do
                hoisted_N133789 <- (GDInstructionOperands.structurePath this expression)
                javaReturn =<< (GDInstructionOperands.numericVariable this parent (hoisted_N133789))
            nested <- jpure ((jstringIndexOf expression "][" (jint (bracketStart + 1))))
            when ((nested > 0) && (javaInstanceOf values "")) $ do
                hoisted_N133968 <- (GDInstructionOperands.number this (Prelude.take ((nested) - ((jint (bracketStart + 1)))) (Prelude.drop ((jint (bracketStart + 1))) expression)))
                row <- jpure ((jd2i hoisted_N133968))
                hoisted_N134064 <- (GDInstructionOperands.number this (Prelude.take (((jint ((Prelude.length expression) - 1))) - ((jint (nested + 2)))) (Prelude.drop ((jint (nested + 2))) expression)))
                col <- jpure ((jd2i hoisted_N134064))
                rows <- jpure ((javaCast values :: JavaArray (JavaArray (String))))
                when ((((row < 0) || (row >= (jlength rows))) || (col < 0)) || (col >= (jlength (jindex rows (row))))) $ do
                    javaReturn (0.0 :: Double)
                javaReturn =<< (jparseDouble (jindex ((jindex rows (row))) (col)))
            hoisted_N134447 <- (GDInstructionOperands.number this (Prelude.take (((jint ((Prelude.length expression) - 1))) - ((jint (bracketStart + 1)))) (Prelude.drop ((jint (bracketStart + 1))) expression)))
            index <- newIORef =<< jpure ((jd2i hoisted_N134447) :: Int)
            when (((Prelude.not (jio (Class.isArray ((jio (jobjectGetClass values)))))) || ((jget index) < 0)) || ((jget index) >= (jio (Array.getLength values)))) $ do
                javaReturn (0.0 :: Double)
            entry <- (Array.get values (jget index))
            when (entry == javaNull) $ do
                javaReturn (0.0 :: Double)
            when (javaInstanceOf entry "Number") $ do
                javaReturn =<< (Number.doubleValue (((javaCast entry :: Number.Number))))
            hoisted_N134845 <- (Any.toString entry)
            javaReturn =<< (jparseDouble (hoisted_N134845))
        hoisted_N134882 <- (GDInstructionOperands.scope this expression)
        hoisted_N134904 <- (GDInstructionOperands.path expression)
        (GDInstructionOperands.numericVariable this (hoisted_N134882) (hoisted_N134904))

-- Java nested class PositionFilter: move it to its own module PositionFilter

