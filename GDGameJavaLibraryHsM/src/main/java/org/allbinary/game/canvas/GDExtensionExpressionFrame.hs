{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDExtensionExpressionFrame (module GDExtensionExpressionFrame, module GDInstructionOperands) where

import GDInstructionOperands hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, canContinue, canContinue_super, canContinue_impl, repetitions, repetitions_super, repetitions_impl, indexedPath, indexedPath_super, indexedPath_impl, bind, bind_super, bind_impl, layers, layers_super, layers_impl, snapshot, snapshot_super, snapshot_impl, select, select_super, select_impl, collect, collect_super, collect_impl, countInstances, countInstances_super, countInstances_impl, childKeys, childKeys_super, childKeys_impl, bindChild, bindChild_super, bindChild_impl, animateClones, animateClones_super, animateClones_impl, snapPointyGrid, snapPointyGrid_super, snapPointyGrid_impl, setNoiseFrequency, setNoiseFrequency_super, setNoiseFrequency_impl, readNoiseFrequency, readNoiseFrequency_super, readNoiseFrequency_impl, assign_j3, assign_j3_super, assign_j3_impl, assign, assign_j4, assign_j4_super, assign_j4_impl, assign, firstStep, firstStep_super, firstStep_impl, timerSeconds, timerSeconds_super, timerSeconds_impl, dispatch, dispatch_super, dispatch_impl, condition, condition_super, condition_impl, truth, truth_super, truth_impl, overlap, overlap_super, overlap_impl, collides, collides_super, collides_impl, separate, separate_super, separate_impl, target, target_super, target_impl, propertyPath, propertyPath_super, propertyPath_impl, defaultValue, defaultValue_super, defaultValue_impl, fieldPath, fieldPath_super, fieldPath_impl, hasBehaviorField, hasBehaviorField_super, hasBehaviorField_impl, behaviorField, behaviorField_super, behaviorField_impl, text, text_super, text_impl, property, property_super, property_impl, number, number_super, number_impl, paintColor, paintColor_super, paintColor_impl, draw, draw_super, draw_impl, color, color_super, color_impl, action, action_super, action_impl, setResult, setResult_super, setResult_impl, groups, factories, iterationCount, result, returned, hasReturn, receiverDeleted, registry, extension, behaviorType, opacity, outlineOpacity, outlineWidth, fillColor, outlineColor)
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
import qualified GDExtensionObjectList -- same package or java.lang
import qualified StringBuilder -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified GDShadowClones -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified GDExtensionExpression -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified Class -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified GDUtil -- same package or java.lang
import qualified GDEventForces -- same package or java.lang
import qualified GDPositionTweens -- same package or java.lang
import qualified GDTopDownMotion -- same package or java.lang
import qualified GDPlatformMotion -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Array -- java.lang.reflect.Array
import qualified ArrayList -- java.util.ArrayList
import qualified Arrays -- java.util.Arrays
import qualified HashMap -- java.util.HashMap
import qualified Map -- java.util.Map
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDRichText -- org.allbinary.game.layer.GDRichText
import qualified GDPrimitiveDrawing -- org.allbinary.game.layer.GDPrimitiveDrawing
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified GDInstructionOperands

default (Int, Int64, Double)

data GDExtensionExpressionFrame = GDExtensionExpressionFrame
    { header_ :: JavaHeader
    , base :: GDInstructionOperands.GDInstructionOperands
    , groups :: IORef (HashMap.HashMap)
    , factories :: IORef (HashMap.HashMap)
    , iterationCount :: IORef (Int)
    , result :: IORef (Double)
    , returned :: IORef (Any.Any)
    , hasReturn :: IORef (Bool)
    , receiverDeleted :: IORef (Bool)
    , registry :: IORef (Any.Any)
    , extension :: IORef (String)
    , behaviorType :: IORef (String)
    , opacity :: IORef (Int)
    , outlineOpacity :: IORef (Int)
    , outlineWidth :: IORef (Int)
    , fillColor :: IORef (String)
    , outlineColor :: IORef (String)
    }

instance JavaNull GDExtensionExpressionFrame where
    javaNull = javaNullRecord "GDExtensionExpressionFrame"

instance JavaEquals GDExtensionExpressionFrame where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDExtensionExpressionFrame where
    (==) = jrecordEquals

instance JavaObjectClass GDExtensionExpressionFrame where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDExtensionExpressionFrame"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDInstructionOperands.GDInstructionOperands) a => JavaFieldOf.JFieldOf n GDExtensionExpressionFrame a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "groups" GDExtensionExpressionFrame a where
    jfieldOf object = object.groups

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "factories" GDExtensionExpressionFrame a where
    jfieldOf object = object.factories

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "iterationCount" GDExtensionExpressionFrame a where
    jfieldOf object = object.iterationCount

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "result" GDExtensionExpressionFrame a where
    jfieldOf object = object.result

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "returned" GDExtensionExpressionFrame a where
    jfieldOf object = object.returned

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "hasReturn" GDExtensionExpressionFrame a where
    jfieldOf object = object.hasReturn

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "receiverDeleted" GDExtensionExpressionFrame a where
    jfieldOf object = object.receiverDeleted

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "registry" GDExtensionExpressionFrame a where
    jfieldOf object = object.registry

instance (a ~ (String)) => JavaFieldOf.JFieldOf "extension" GDExtensionExpressionFrame a where
    jfieldOf object = object.extension

instance (a ~ (String)) => JavaFieldOf.JFieldOf "behaviorType" GDExtensionExpressionFrame a where
    jfieldOf object = object.behaviorType

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "opacity" GDExtensionExpressionFrame a where
    jfieldOf object = object.opacity

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outlineOpacity" GDExtensionExpressionFrame a where
    jfieldOf object = object.outlineOpacity

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outlineWidth" GDExtensionExpressionFrame a where
    jfieldOf object = object.outlineWidth

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fillColor" GDExtensionExpressionFrame a where
    jfieldOf object = object.fillColor

instance (a ~ (String)) => JavaFieldOf.JFieldOf "outlineColor" GDExtensionExpressionFrame a where
    jfieldOf object = object.outlineColor

newRecord_ :: IO GDExtensionExpressionFrame
newRecord_ = do
    base <- GDInstructionOperands.newRecord_
    let header_ = base.header_
    groups <- newIORef javaNull
    factories <- newIORef javaNull
    iterationCount <- newIORef 0
    result <- newIORef 0.0
    returned <- newIORef javaNull
    hasReturn <- newIORef False
    receiverDeleted <- newIORef False
    registry <- newIORef javaNull
    extension <- newIORef ""
    behaviorType <- newIORef ""
    opacity <- newIORef 0
    outlineOpacity <- newIORef 0
    outlineWidth <- newIORef 0
    fillColor <- newIORef ""
    outlineColor <- newIORef ""
    let this = GDExtensionExpressionFrame header_ base groups factories iterationCount result returned hasReturn receiverDeleted registry extension behaviorType opacity outlineOpacity outlineWidth fillColor outlineColor
    jregisterLevel header_ this
    jregisterMethod header_ "canContinue" (\() -> canContinue_impl this)
    jregisterMethod header_ "repetitions" (\() -> repetitions_impl this)
    jregisterMethod header_ "indexedPath" (\() -> indexedPath_impl this)
    jregisterMethod header_ "bind" (\() -> bind_impl this)
    jregisterMethod header_ "layers" (\() -> layers_impl this)
    jregisterMethod header_ "snapshot" (\() -> snapshot_impl this)
    jregisterMethod header_ "select" (\() -> select_impl this)
    jregisterMethod header_ "collect" (\() -> collect_impl this)
    jregisterMethod header_ "countInstances" (\() -> countInstances_impl this)
    jregisterMethod header_ "childKeys" (\() -> childKeys_impl this)
    jregisterMethod header_ "bindChild" (\() -> bindChild_impl this)
    jregisterMethod header_ "animateClones" (\() -> animateClones_impl this)
    jregisterMethod header_ "snapPointyGrid" (\() -> snapPointyGrid_impl this)
    jregisterMethod header_ "setNoiseFrequency" (\() -> setNoiseFrequency_impl this)
    jregisterMethod header_ "readNoiseFrequency" (\() -> readNoiseFrequency_impl this)
    jregisterMethod header_ "assign" (\() -> assign_j3_impl this)
    jregisterMethod header_ "assign_4" (\() -> assign_j4_impl this)
    jregisterMethod header_ "firstStep" (\() -> firstStep_impl this)
    jregisterMethod header_ "timerSeconds" (\() -> timerSeconds_impl this)
    jregisterMethod header_ "dispatch" (\() -> dispatch_impl this)
    jregisterMethod header_ "condition" (\() -> condition_impl this)
    jregisterMethod header_ "truth" (\() -> truth_impl this)
    jregisterMethod header_ "overlap" (\() -> overlap_impl this)
    jregisterMethod header_ "collides" (\() -> collides_impl this)
    jregisterMethod header_ "separate" (\() -> separate_impl this)
    jregisterMethod header_ "target" (\() -> target_impl this)
    jregisterMethod header_ "propertyPath" (\() -> propertyPath_impl this)
    jregisterMethod header_ "defaultValue" (\() -> defaultValue_impl this)
    jregisterMethod header_ "fieldPath" (\() -> fieldPath_impl this)
    jregisterMethod header_ "hasBehaviorField" (\() -> hasBehaviorField_impl this)
    jregisterMethod header_ "behaviorField" (\() -> behaviorField_impl this)
    jregisterMethod header_ "text" (\() -> text_impl this)
    jregisterMethod header_ "property_1" (\() -> property_impl this)
    jregisterMethod header_ "number" (\() -> number_impl this)
    jregisterMethod header_ "paintColor" (\() -> paintColor_impl this)
    jregisterMethod header_ "draw" (\() -> draw_impl this)
    jregisterMethod header_ "color" (\() -> color_impl this)
    jregisterMethod header_ "action" (\() -> action_impl this)
    jregisterMethod header_ "setResult" (\() -> setResult_impl this)
    pure this

initFields_ :: GDExtensionExpressionFrame -> IO ()
initFields_ this = do
    jset this.groups =<< (HashMap.new_)
    jset this.factories =<< (HashMap.new_)
    jset this.returned ((jtoObject ((0) :: Int)))
    jset this.extension ("")
    jset this.behaviorType ("")
    jset this.opacity (255)
    jset this.outlineOpacity (255)
    jset this.fillColor ("255;255;255")
    jset this.outlineColor ("0;0;0")
    pure ()


canContinue :: (JavaObjectClass this_) => this_ -> IO (Bool)
canContinue object_ = jmethod object_ "canContinue" (\() -> (canContinue_impl (javaCast object_ :: GDExtensionExpressionFrame))) ()

canContinue_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
canContinue_super object_ = (canContinue_impl (javaCast object_ :: GDExtensionExpressionFrame))

canContinue_impl :: GDExtensionExpressionFrame -> IO (Bool)
canContinue_impl this = do
        when ((jpreIncrement (this).iterationCount (jint . (+ 1))) > 1000000) $ do
            javaThrow ((JavaException "IllegalStateException" "Extension loop did not finish"))
        jpure (True)


-- throws Exception
repetitions :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
repetitions object_ a1 = jmethod object_ "repetitions" (\() -> (repetitions_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

repetitions_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
repetitions_super object_ a1 = (repetitions_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

repetitions_impl :: GDExtensionExpressionFrame -> String -> IO (Int)
repetitions_impl this !expression = do
        hoisted_N66190 <- (GDExtensionExpressionFrame.number this expression)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmax (0) (jd2i hoisted_N66190))) :: Int32) :: Int))


-- throws Exception
indexedPath :: (JavaObjectClass this_) => this_ -> String -> IO (String)
indexedPath object_ a1 = jmethod object_ "indexedPath" (\() -> (indexedPath_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

indexedPath_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
indexedPath_super object_ a1 = (indexedPath_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

indexedPath_impl :: GDExtensionExpressionFrame -> String -> IO (String)
indexedPath_impl this !path = do
    javaCatchReturn $ do
        start <- newIORef =<< jpure ((jstringIndexOf path '[' 0) :: Int)
        readIORef start >>= \javaGuardValue_ -> when (javaGuardValue_ < 0) $ do
            javaReturn (path)
        result <- (StringBuilder.new_1 (Prelude.take (((jget start)) - (0)) (Prelude.drop (0) path)))
        fix $ \loop -> pure () >>= \() -> readIORef start >>= \javaGuardValue_ -> when (javaGuardValue_ >= 0) $ javaIteration (loop) $ do
            end <- jpure ((jstringIndexOf path ']' (jint ((jget start) + 1))))
            when (end < 0) $ do
                javaThrow ((JavaException "IllegalArgumentException" path))
            key <- jpure ((Prelude.take ((end) - ((jint ((jget start) + 1)))) (Prelude.drop ((jint ((jget start) + 1))) path)))
            if (Data.List.isInfixOf "GetArgumentAsString(" key) then do
                hoisted_N66989 <- (StringBuilder.append result '.')
                hoisted_N67019 <- (GDExtensionExpressionFrame.text this key)
                Control.Monad.void (StringBuilder.append hoisted_N66989 (hoisted_N67019))
            else if (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) key)) "String") then do
                hoisted_N66896 <- (StringBuilder.append result '.')
                hoisted_N66926 <- (HashMap.get ((jget (this).base.arguments)) key)
                Control.Monad.void (StringBuilder.append hoisted_N66896 (hoisted_N66926))
            else do
                hoisted_N66808 <- (StringBuilder.append result '.')
                hoisted_N66842 <- (GDExtensionExpressionFrame.number this key)
                Control.Monad.void (StringBuilder.append hoisted_N66808 (jd2i hoisted_N66842))
            jset start ((jstringIndexOf path '[' (jint (end + 1))))
            Control.Monad.void (StringBuilder.append result (Prelude.take (((if ((jget start) < 0) then (Prelude.length path) else (jget start))) - ((jint (end + 1)))) (Prelude.drop ((jint (end + 1))) (path))))
        (StringBuilder.toString result)

new_3 :: (JavaObjectClass o3) => GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> o3 -> IO GDExtensionExpressionFrame
new_3 scene game registryObject_ = do
    this <- newRecord_
    init_3 this scene game registryObject_
    pure this

init_3 :: (JavaObjectClass o3) => GDExtensionExpressionFrame -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> o3 -> IO ()
init_3 this scene game registryObject_ = do
        let registry = jtoObject registryObject_
        GDInstructionOperands.init_2 this.base (scene) (game)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).registry (jtoObject (registry))
        pure ()


bind :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> String -> o2 -> IO (())
bind object_ a1 a2 = jmethod object_ "bind" (\() -> (bind_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 (jtoObject a2)

bind_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> String -> o2 -> IO (())
bind_super object_ a1 a2 = (bind_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 (jtoObject a2)

bind_impl :: GDExtensionExpressionFrame -> String -> JavaObject -> IO (())
bind_impl this !name valueObject_ = do
    let value = jtoObject valueObject_
    javaCatchReturn $ do
        layers <- (ArrayList.new_)
        when (javaInstanceOf value "GDExtensionObjectList") $ do
            factory <- jpure ((javaCast value :: GDExtensionObjectList.GDExtensionObjectList))
            Control.Monad.void (HashMap.put ((jget (this).factories)) name factory)
            Control.Monad.void (GDExtensionExpressionFrame.bind this name (jget (factory).instances))
            javaReturn (())
        if (javaInstanceOf value "BasicArrayList") then do
            group <- jpure ((javaCast value :: BasicArrayList.BasicArrayList))
            forM_ [0 .. (jio (BasicArrayList.size group)) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N68371 <- (BasicArrayList.get group i)
                Control.Monad.void (ArrayList.add layers (javaCast hoisted_N68371 :: GDGameLayer.GDGameLayer))
        else if (javaInstanceOf value "") then do
            jpure ((javaCast value :: JavaArray (GDGameLayer.GDGameLayer))) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \layer -> javaIteration (pure ()) $ do
                readIORef layer >>= \javaGuardValue_ -> when (javaGuardValue_ /= javaNull) $ do
                    Control.Monad.void (ArrayList.add layers (jget layer))
        else if (javaInstanceOf value "GDGameLayer") then do
            Control.Monad.void (ArrayList.add layers (javaCast value :: GDGameLayer.GDGameLayer))
        else do
            Control.Monad.void (HashMap.put ((jget (this).base.arguments)) name value)
            javaReturn (())
        Control.Monad.void (HashMap.put ((jget (this).groups)) name layers)
        (ArrayList.isEmpty layers) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N68614 <- (ArrayList.get layers 0)
            Control.Monad.void (GDExtensionExpressionFrame.select this name (javaCast hoisted_N68614 :: GDGameLayer.GDGameLayer))
    pure ()


layers :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
layers object_ a1 = jmethod object_ "layers" (\() -> (layers_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

layers_super :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
layers_super object_ a1 = (layers_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

layers_impl :: GDExtensionExpressionFrame -> String -> IO (ArrayList.ArrayList)
layers_impl this !name = do
        (HashMap.containsKey ((jget (this).groups)) name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("No object argument "), (name)])))
        hoisted_N68825 <- (HashMap.get ((jget (this).groups)) name)
        jpure ((javaCast hoisted_N68825 :: ArrayList.ArrayList))


snapshot :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
snapshot object_ a1 = jmethod object_ "snapshot" (\() -> (snapshot_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

snapshot_super :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
snapshot_super object_ a1 = (snapshot_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

snapshot_impl :: GDExtensionExpressionFrame -> String -> IO (ArrayList.ArrayList)
snapshot_impl this !name = do
        hoisted_N68957 <- (GDExtensionExpressionFrame.layers this name)
        (ArrayList.new_ >>= \copy_ -> ArrayList.addAll copy_ (hoisted_N68957) >> pure copy_)


select :: (JavaObjectClass this_) => this_ -> String -> GDGameLayer.GDGameLayer -> IO (())
select object_ a1 a2 = jmethod object_ "select" (\() -> (select_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2

select_super :: (JavaObjectClass this_) => this_ -> String -> GDGameLayer.GDGameLayer -> IO (())
select_super object_ a1 a2 = (select_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2

select_impl :: GDExtensionExpressionFrame -> String -> GDGameLayer.GDGameLayer -> IO (())
select_impl this !name layer = do
        Control.Monad.void (HashMap.put ((jget (this).base.arguments)) name layer)
        pure ()


-- throws Exception
collect :: (JavaObjectClass this_) => this_ -> String -> ArrayList.ArrayList -> IO (())
collect object_ a1 a2 = jmethod object_ "collect" (\() -> (collect_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2

collect_super :: (JavaObjectClass this_) => this_ -> String -> ArrayList.ArrayList -> IO (())
collect_super object_ a1 a2 = (collect_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2

collect_impl :: GDExtensionExpressionFrame -> String -> ArrayList.ArrayList -> IO (())
collect_impl this !name list = do
        (HashMap.containsKey ((jget (this).groups)) name) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            Control.Monad.void (ArrayList.clear list)
            when (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) name)) "GDGameLayer") $ do
                hoisted_N69392 <- (HashMap.get ((jget (this).base.arguments)) name)
                Control.Monad.void (ArrayList.add list (javaCast hoisted_N69392 :: GDGameLayer.GDGameLayer))
        else do
            Control.Monad.void (GDInstructionOperands.collect_super this.base name list)
        pure ()


-- throws Exception
countInstances :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Int)
countInstances object_ a1 a2 = jmethod object_ "countInstances" (\() -> (countInstances_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2

countInstances_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Int)
countInstances_super object_ a1 a2 = (countInstances_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2

countInstances_impl :: GDExtensionExpressionFrame -> String -> Bool -> IO (Int)
countInstances_impl this !name !picked = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).groups)) name) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N69611 <- (HashMap.get ((jget (this).groups)) name)
            javaReturn =<< (ArrayList.size (((javaCast hoisted_N69611 :: ArrayList.ArrayList))))
        (GDInstructionOperands.countInstances_super this.base name picked)


-- throws Exception
childKeys :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
childKeys object_ a1 = jmethod object_ "childKeys" (\() -> (childKeys_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

childKeys_super :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
childKeys_super object_ a1 = (childKeys_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

childKeys_impl :: GDExtensionExpressionFrame -> String -> IO (ArrayList.ArrayList)
childKeys_impl this !source = do
        keys <- (ArrayList.new_)
        container <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) source)
        if (javaInstanceOf container "Map") then do
            (Map.keySet (((javaCast container :: Map.Map)))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef element_ >>= \key -> javaIteration (pure ()) $ do
                Control.Monad.void (ArrayList.add keys (javaToString (jget key)))
        else (Class.isArray ((jio (jobjectGetClass container)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            forM_ [0 .. (jio (Array.getLength container)) - 1] $ \i -> javaIteration (pure ()) $ do
                Control.Monad.void (ArrayList.add keys (javaToString i))
        jpure (keys)


-- throws Exception
bindChild :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> IO (())
bindChild object_ a1 a2 a3 a4 = jmethod object_ "bindChild" (\() -> (bindChild_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2 a3 a4

bindChild_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> IO (())
bindChild_super object_ a1 a2 a3 a4 = (bindChild_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2 a3 a4

bindChild_impl :: GDExtensionExpressionFrame -> String -> String -> String -> String -> IO (())
bindChild_impl this !source !key !keyName !valueName = do
        container <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) source)
        child <- jpure ((if (javaInstanceOf container "Map") then (jio (Map.get (((javaCast container :: Map.Map))) key)) else (jio (Array.get container (jio (jparseInt key))))))
        when (Prelude.not (Prelude.null keyName)) $ do
            Control.Monad.void (HashMap.put ((jget (this).base.arguments)) keyName key)
        when (Prelude.not (Prelude.null valueName)) $ do
            Control.Monad.void (HashMap.put ((jget (this).base.arguments)) valueName child)
        pure ()


-- throws Exception
animateClones :: (JavaObjectClass this_) => this_ -> IO (())
animateClones object_ = jmethod object_ "animateClones" (\() -> (animateClones_impl (javaCast object_ :: GDExtensionExpressionFrame))) ()

animateClones_super :: (JavaObjectClass this_) => this_ -> IO (())
animateClones_super object_ = (animateClones_impl (javaCast object_ :: GDExtensionExpressionFrame))

animateClones_impl :: GDExtensionExpressionFrame -> IO (())
animateClones_impl this = do
    javaCatchReturn $ do
        source <- (GDExtensionExpressionFrame.target this "Object")
        (GDGameLayer.isDestroyed source) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        hoisted_N71099 <- (HashMap.get ((jget ((jget (this).base.state)).shadows)) source)
        shadows <- newIORef =<< jpure ((javaCast hoisted_N71099 :: GDShadowClones.GDShadowClones))
        readIORef shadows >>= \javaGuardValue_ -> when (javaGuardValue_ == javaNull) $ do
            assignedValue <- (GDShadowClones.new_1 source)
            jset shadows (assignedValue)
            Control.Monad.void (HashMap.put ((jget ((jget (this).base.state)).shadows)) source (jget shadows))
        hoisted_N71335 <- jpure ((jget (this).base.state))
        hoisted_N71353 <- (HashMap.get ((jget (this).factories)) "Clone")
        hoisted_N71396 <- (GDExtensionExpressionFrame.number this "ClonesCount")
        hoisted_N71427 <- (GDExtensionExpressionFrame.number this "FramesGap")
        hoisted_N71456 <- (GDExtensionExpressionFrame.number this "OpacityStart")
        hoisted_N71483 <- (GDExtensionExpressionFrame.number this "OpacityEnd")
        hoisted_N71510 <- (GDExtensionExpressionFrame.number this "ScaleEnd")
        hoisted_N71563 <- (GDExtensionExpressionFrame.behaviorField this "MatchScaleX")
        hoisted_N71616 <- (GDExtensionExpressionFrame.behaviorField this "MatchScaleY")
        hoisted_N71669 <- (GDExtensionExpressionFrame.behaviorField this "MatchAngle")
        hoisted_N71722 <- (GDExtensionExpressionFrame.behaviorField this "MatchAnimation")
        hoisted_N71775 <- (GDExtensionExpressionFrame.behaviorField this "MatchAnimationFrame")
        hoisted_N71828 <- (GDExtensionExpressionFrame.behaviorField this "MatchHorizontalFlip")
        hoisted_N71881 <- (GDExtensionExpressionFrame.behaviorField this "MatchVerticalFlip")
        Control.Monad.void (GDShadowClones.animate ((jget shadows)) hoisted_N71335 (javaCast hoisted_N71353 :: GDExtensionObjectList.GDExtensionObjectList) (jd2i hoisted_N71396) (jd2i hoisted_N71427) (hoisted_N71456) (hoisted_N71483) (hoisted_N71510) (jtoObject (True) == jtoObject ((hoisted_N71563))) (jtoObject (True) == jtoObject ((hoisted_N71616))) (jtoObject (True) == jtoObject ((hoisted_N71669))) (jtoObject (True) == jtoObject ((hoisted_N71722))) (jtoObject (True) == jtoObject ((hoisted_N71775))) (jtoObject (True) == jtoObject ((hoisted_N71828))) (jtoObject (True) == jtoObject ((hoisted_N71881))))
    pure ()


-- throws Exception
snapPointyGrid :: (JavaObjectClass this_) => this_ -> IO (())
snapPointyGrid object_ = jmethod object_ "snapPointyGrid" (\() -> (snapPointyGrid_impl (javaCast object_ :: GDExtensionExpressionFrame))) ()

snapPointyGrid_super :: (JavaObjectClass this_) => this_ -> IO (())
snapPointyGrid_super object_ = (snapPointyGrid_impl (javaCast object_ :: GDExtensionExpressionFrame))

snapPointyGrid_impl :: GDExtensionExpressionFrame -> IO (())
snapPointyGrid_impl this = do
    javaCatchReturn $ do
        width <- (GDExtensionExpressionFrame.number this "CellWidth")
        height <- (GDExtensionExpressionFrame.number this "CellHeight")
        when ((width <= ((0 :: Double))) || (height <= ((0 :: Double)))) $ do
            javaReturn (())
        offsetX <- (GDExtensionExpressionFrame.number this "OffsetX")
        offsetY <- (GDExtensionExpressionFrame.number this "OffsetY")
        (GDExtensionExpressionFrame.layers this "Object") >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            hoisted_N72276 <- (GDObject.y ((jget ((jget layer)).gdObject)))
            z <- jpure (((((((Prelude.fromIntegral hoisted_N72276)) - offsetY)) * ((4 :: Double))) / ((((3 :: Double)) * height))))
            hoisted_N72423 <- (GDObject.x ((jget ((jget layer)).gdObject)))
            x <- jpure (((((((Prelude.fromIntegral hoisted_N72423)) - offsetX)) / width) - (0.5 * z)))
            y <- jpure (((Prelude.negate x) - z))
            column <- newIORef =<< jpure ((Prelude.fromIntegral (Prelude.floor (x + 0.5) :: Integer) :: Double) :: Double)
            row <- newIORef =<< jpure ((Prelude.fromIntegral (Prelude.floor (z + 0.5) :: Integer) :: Double) :: Double)
            diagonal <- jpure ((Prelude.fromIntegral (Prelude.floor (y + 0.5) :: Integer) :: Double))
            dx <- jpure ((Prelude.abs ((jget column) - x)))
            dy <- jpure ((Prelude.abs (diagonal - y)))
            dz <- jpure ((Prelude.abs ((jget row) - z)))
            if ((dx > dy) && (dx > dz)) then do
                jset column (((Prelude.negate diagonal) - (jget row)))
            else when (dy <= dz) $ do
                jset row (((Prelude.negate (jget column)) - diagonal))
            px <- jpure ((jint (Prelude.fromIntegral (jroundd (((((jget column) + ((jget row) * 0.5))) * width) + offsetX)))))
            py <- jpure ((jint (Prelude.fromIntegral (jroundd ((((jget row) * 0.75) * height) + offsetY)))))
            hoisted_N73464 <- (GDGameLayer.getZP ((jget layer)))
            Control.Monad.void (GDGameLayer.setPosition ((jget layer)) px py (hoisted_N73464))
            Control.Monad.void (GDGameLayer.updateGDObject ((jget layer)) (0 :: Int64))
    pure ()


setNoiseFrequency :: (JavaObjectClass this_) => this_ -> IO (())
setNoiseFrequency object_ = jmethod object_ "setNoiseFrequency" (\() -> (setNoiseFrequency_impl (javaCast object_ :: GDExtensionExpressionFrame))) ()

setNoiseFrequency_super :: (JavaObjectClass this_) => this_ -> IO (())
setNoiseFrequency_super object_ = (setNoiseFrequency_impl (javaCast object_ :: GDExtensionExpressionFrame))

setNoiseFrequency_impl :: GDExtensionExpressionFrame -> IO (())
setNoiseFrequency_impl this = do
        hoisted_N73643 <- jpure ((jget (this).extension))
        hoisted_N73665 <- (HashMap.get ((jget (this).base.arguments)) "Name")
        name <- jpure ((jconcatStrings [(hoisted_N73643), ("/"), (javaToString hoisted_N73665)]))
        hoisted_N73740 <- jpure ((jget (this).base.state))
        hoisted_N73817 <- (HashMap.get ((jget (this).base.arguments)) "Frequency")
        hoisted_N73780 <- (jparseDouble (javaToString (hoisted_N73817)))
        Control.Monad.void (HashMap.put ((jget (hoisted_N73740).noiseFrequencies)) name (Prelude.realToFrac (hoisted_N73780) :: Double))
        pure ()


readNoiseFrequency :: (JavaObjectClass this_) => this_ -> IO (())
readNoiseFrequency object_ = jmethod object_ "readNoiseFrequency" (\() -> (readNoiseFrequency_impl (javaCast object_ :: GDExtensionExpressionFrame))) ()

readNoiseFrequency_super :: (JavaObjectClass this_) => this_ -> IO (())
readNoiseFrequency_super object_ = (readNoiseFrequency_impl (javaCast object_ :: GDExtensionExpressionFrame))

readNoiseFrequency_impl :: GDExtensionExpressionFrame -> IO (())
readNoiseFrequency_impl this = do
        hoisted_N73914 <- jpure ((jget (this).extension))
        hoisted_N73936 <- (HashMap.get ((jget (this).base.arguments)) "Name")
        name <- jpure ((jconcatStrings [(hoisted_N73914), ("/"), (javaToString hoisted_N73936)]))
        hoisted_N74039 <- jpure ((jget (this).base.state))
        hoisted_N74020 <- (HashMap.getOrDefault ((jget (hoisted_N74039).noiseFrequencies)) name (Prelude.realToFrac (0.0) :: Double))
        jset (this).result (((javaCast hoisted_N74020 :: Double)))
        pure ()


-- throws Exception
assign_j3 :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (())
assign_j3 object_ a1 a2 a3 = jmethod object_ "assign" (\() -> (assign_j3_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2 a3

assign_j3_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (())
assign_j3_super object_ a1 a2 a3 = (assign_j3_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2 a3

assign_j3_impl :: GDExtensionExpressionFrame -> String -> String -> String -> IO (())
assign_j3_impl this !path !op !source = do
        hoisted_N74134 <- jpure ((jget (this).base.scene))
        hoisted_N74150 <- (GDExtensionExpressionFrame.indexedPath this path)
        Control.Monad.void (GDExtensionExpressionFrame.assign_j4 this hoisted_N74134 (hoisted_N74150) op source)
        pure ()


-- throws Exception
assign_j4 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> String -> String -> IO (())
assign_j4 object_ a1 a2 a3 a4 = jmethod object_ "assign_4" (\() -> (assign_j4_impl (javaCast object_ :: GDExtensionExpressionFrame))) () (jtoObject a1) a2 a3 a4

assign_j4_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> String -> String -> IO (())
assign_j4_super object_ a1 a2 a3 a4 = (assign_j4_impl (javaCast object_ :: GDExtensionExpressionFrame)) (jtoObject a1) a2 a3 a4

assign_j4_impl :: GDExtensionExpressionFrame -> JavaObject -> String -> String -> String -> IO (())
assign_j4_impl this ownerObject_ !path !op !source = do
    let owner = jtoObject ownerObject_
    javaCatchReturn $ do
        right <- (GDExtensionExpressionFrame.number this source)
        when ("=" == op) $ do
            Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path (Prelude.realToFrac right :: Double))
            javaReturn (())
        hoisted_N74502 <- (GDInstructionVariables.has ((jget (this).base.variables)) owner path)
        left <- jpure ((if hoisted_N74502 then (jio (Number.doubleValue (((javaCast (jio (GDInstructionVariables.get ((jget (this).base.variables)) owner path)) :: Number.Number))))) else (0 :: Double)))
        case op of
            switchValue | switchValue == "+" -> do
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path (Prelude.realToFrac (left + right) :: Double))
                pure ()
            switchValue | switchValue == "-" -> do
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path (Prelude.realToFrac (left - right) :: Double))
                pure ()
            switchValue | switchValue == "*" -> do
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path (Prelude.realToFrac (left * right) :: Double))
                pure ()
            switchValue | switchValue == "/" -> do
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path (Prelude.realToFrac (left / right) :: Double))
                pure ()
            _ -> do
                javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Assignment "), (op)])))
    pure ()

-- The Java overloads of assign by their parameter count
class JArity_GDExtensionExpressionFrame_assign f_ where
    assign :: f_
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (String), a3 ~ (String), r_ ~ (())) => JArity_GDExtensionExpressionFrame_assign (this_ -> a1 -> a2 -> a3 -> IO r_) where
    assign = assign_j3
instance (JavaObjectClass this_, JavaObjectClass o1, a2 ~ (String), a3 ~ (String), a4 ~ (String), r_ ~ (())) => JArity_GDExtensionExpressionFrame_assign (this_ -> o1 -> a2 -> a3 -> a4 -> IO r_) where
    assign = assign_j4


-- throws Exception
firstStep :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
firstStep object_ a1 = jmethod object_ "firstStep" (\() -> (firstStep_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

firstStep_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
firstStep_super object_ a1 = (firstStep_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

firstStep_impl :: GDExtensionExpressionFrame -> String -> IO (Bool)
firstStep_impl this !event = do
    javaCatchReturn $ do
        layer <- (GDExtensionExpressionFrame.target this "Object")
        hoisted_N75393 <- (HashMap.get ((jget (this).base.arguments)) "Behavior")
        key <- (GDExtensionExpressionFrame.propertyPath this (javaToString (hoisted_N75393)) (jconcatStrings [("firstStep"), (event)]))
        (GDInstructionVariables.has ((jget (this).base.variables)) (jget (layer).gdObject) key) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (False :: Bool)
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (jget (layer).gdObject) key (True))
        jpure (True)


-- throws Exception
timerSeconds :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Double)
timerSeconds object_ a1 = jmethod object_ "timerSeconds" (\() -> (timerSeconds_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

timerSeconds_super :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Double)
timerSeconds_super object_ a1 = (timerSeconds_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

timerSeconds_impl :: GDExtensionExpressionFrame -> JavaArray (String) -> IO (Double)
timerSeconds_impl this params = do
        hoisted_N75747 <- jpure ((jindex params (0)))
        hoisted_N75732 <- (GDExtensionExpressionFrame.target this (hoisted_N75747))
        hoisted_N75770 <- (GDExtensionExpressionFrame.text this (jindex params (1)))
        (GDInstructionState.objectSeconds ((jget (this).base.state)) (hoisted_N75732) (hoisted_N75770))


-- throws Exception
dispatch :: (JavaObjectClass this_) => this_ -> String -> JavaArray (String) -> IO (Any.Any)
dispatch object_ a1 a2 = jmethod object_ "dispatch" (\() -> (dispatch_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2

dispatch_super :: (JavaObjectClass this_) => this_ -> String -> JavaArray (String) -> IO (Any.Any)
dispatch_super object_ a1 a2 = (dispatch_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2

dispatch_impl :: GDExtensionExpressionFrame -> String -> JavaArray (String) -> IO (Any.Any)
dispatch_impl this !type_ parameters = do
        function <- (GDGlobals.extensionNode ((jget (this).base.game)) (jconcatStrings [((jstringReplace type_ "::" "__")), ("GDNode")]) (jget (this).registry))
        callerSlot <- jpure (((((javaInstanceOf function "GDExtensionExpression") && ((jstringIndexOf type_ "::" 0) == (jstringLastIndexOf type_ "::"))) && ((jlength parameters) > (jlength (jget (((javaCast function :: GDExtensionExpression.GDExtensionExpression))).names)))) && (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) (jindex parameters (0)))) "GDGameLayer")))
        hoisted_N76313 <- jpure ((jlength parameters))
        start <- jpure ((if ((hoisted_N76313 > 0) && (((Prelude.null (jindex parameters (0))) || callerSlot))) then 1 else 0))
        args <- jpure ((jnewArray ((jint ((jlength parameters) + 1))) javaNull))
        forM_ [start .. (jlength parameters) - 1] $ \i -> javaIteration (pure ()) $ do
            token <- jpure ((jindex parameters (i)))
            dot <- jpure ((jstringIndexOf token '.' 0))
            (HashMap.containsKey ((jget (this).factories)) token) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                assignedValue <- (fmap jtoObject (HashMap.get ((jget (this).factories)) token))
                jsetIndex args ((jint ((jint (i - start)) + 1))) (assignedValue)
            else if ((dot > 0) && (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) (Prelude.take ((dot) - (0)) (Prelude.drop (0) token)))) "Map")) then do
                hoisted_N77512 <- (HashMap.get ((jget (this).base.arguments)) (Prelude.take ((dot) - (0)) (Prelude.drop (0) token)))
                assignedValue <- (fmap jtoObject (GDInstructionVariables.get ((jget (this).base.variables)) (hoisted_N77512) (Prelude.drop (jint (dot + 1)) token)))
                jsetIndex args ((jint ((jint (i - start)) + 1))) (assignedValue)
            else (HashMap.containsKey ((jget (this).base.arguments)) token) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                assignedValue <- (fmap jtoObject (HashMap.get ((jget (this).base.arguments)) token))
                jsetIndex args ((jint ((jint (i - start)) + 1))) (assignedValue)
            else if (((javaInstanceOf function "GDExtensionExpression") && (jio (GDExtensionExpression.numericParameter (((javaCast function :: GDExtensionExpression.GDExtensionExpression))) (jint ((jint (i - start)) + 1))))) && (Prelude.not (Prelude.null token))) then do
                hoisted_N77280 <- (GDExtensionExpressionFrame.number this token)
                jsetIndex args ((jint ((jint (i - start)) + 1))) ((jtoObject (Prelude.realToFrac (hoisted_N77280) :: Double)))
            else if (Data.List.isInfixOf "::" token) then do
                assignedValue <- (fmap jtoObject (GDExtensionExpressionFrame.property this (jstringReplace token "::this.gdUtil." "::")))
                jsetIndex args ((jint ((jint (i - start)) + 1))) (assignedValue)
            else do
                assignedValue <- (fmap jtoObject (GDExtensionExpressionFrame.text this token))
                jsetIndex args ((jint ((jint (i - start)) + 1))) (assignedValue)
        when (javaInstanceOf function "GDExtensionExpression") $ do
            action <- jpure ((javaCast function :: GDExtensionExpression.GDExtensionExpression))
            getterName <- (GDExtensionExpression.operatorGetter action)
            when (((Prelude.not (Prelude.null getterName)) && ((jlength args) > 2)) && ((jlength parameters) >= (jint (start + 2)))) $ do
                operator <- jpure ((jindex parameters (start)))
                operand <- (GDExtensionExpressionFrame.number this (jindex parameters ((jint (start + 1)))))
                target <- jpure ((jint ((jlength (jget (action).names)) - 1)))
                Control.Monad.void (jarraycopy args 3 args 1 (jint (target - 1)))
                value <- newIORef =<< jpure (operand :: Double)
                when (Prelude.not ("=" == operator)) $ do
                    getter <- (GDGlobals.extensionNode ((jget (this).base.game)) getterName (jget (this).registry))
                    Control.Monad.void (GDNode.processExtensionParams getter args (jnewArray ((jlength args)) 0 :: JavaArray (Int)) (jnewArray ((jlength args)) 0 :: JavaArray (Int64)) (jnewArray ((jlength args)) 0.0 :: JavaArray (Float)))
                    hoisted_N78713 <- (GDNode.getReturnValue getter)
                    previous <- (Number.doubleValue (((javaCast hoisted_N78713 :: Number.Number))))
                    case operator of
                        switchValue | switchValue == "+" -> do
                            jset value ((previous + operand))
                            pure ()
                        switchValue | switchValue == "-" -> do
                            jset value ((previous - operand))
                            pure ()
                        switchValue | switchValue == "*" -> do
                            jset value ((previous * operand))
                            pure ()
                        switchValue | switchValue == "/" -> do
                            jset value ((previous / operand))
                            pure ()
                        _ -> do
                            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Unsupported operator "), (operator)])))
                jsetIndex args (target) ((jtoObject (Prelude.realToFrac (jget value) :: Double)))
        Control.Monad.void (GDNode.processExtensionParams function args (jnewArray ((jlength args)) 0 :: JavaArray (Int)) (jnewArray ((jlength args)) 0 :: JavaArray (Int64)) (jnewArray ((jlength args)) 0.0 :: JavaArray (Float)))
        (fmap jtoObject (GDNode.getReturnValue function))


-- throws Exception
condition :: (JavaObjectClass this_) => this_ -> String -> Bool -> JavaArray (String) -> IO (Bool)
condition object_ a1 a2 a3 = jmethod object_ "condition" (\() -> (condition_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2 a3

condition_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> JavaArray (String) -> IO (Bool)
condition_super object_ a1 a2 a3 = (condition_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2 a3

condition_impl :: GDExtensionExpressionFrame -> String -> Bool -> JavaArray (String) -> IO (Bool)
condition_impl this !type_ !inverted parameters = do
    javaCatchReturn $ do
        readIORef (this).receiverDeleted >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (False :: Bool)
        when (Data.List.isPrefixOf "PlayingCard::PlayingCard::Check" type_) $ do
            hoisted_N79529 <- jpure ((jindex parameters (0)))
            hoisted_N79514 <- (GDExtensionExpressionFrame.target this (hoisted_N79529))
            hoisted_N79581 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (jindex parameters (1)) (jindex parameters (1)))
            hoisted_N79500 <- (GDInstructionOperands.checkCard this (hoisted_N79514) type_ (javaToString (hoisted_N79581)) (jindex parameters (2)))
            javaReturn ((inverted /= hoisted_N79500) :: Bool)
        when ("GlobalVolume" == type_) $ do
            hoisted_N79755 <- (GDGlobals.masterVolume ((jget (this).base.game)))
            hoisted_N79783 <- jpure ((jindex parameters (1)))
            hoisted_N79806 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
            hoisted_N79735 <- (GDInstructionOperands.compare (hoisted_N79755) (hoisted_N79783) (hoisted_N79806))
            javaReturn ((inverted /= hoisted_N79735) :: Bool)
        when (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == type_) || ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == type_)) $ do
            hoisted_N79981 <- jpure ((jindex parameters (0)))
            hoisted_N79966 <- (GDExtensionExpressionFrame.target this (hoisted_N79981))
            hoisted_N79940 <- (GDInstructionState.justSwitched ((jget (this).base.state)) (hoisted_N79966) (Data.List.isSuffixOf "BeenChecked" type_))
            javaReturn ((inverted /= hoisted_N79940) :: Bool)
        when ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == type_) $ do
            button <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
            hoisted_N80173 <- (GDGameLayer.isVisible button)
            javaReturn ((inverted /= ((hoisted_N80173 && (jio (GDInstructionState.hovered ((jget (this).base.state)) button (jio (GDUtil.mouseX_j0 ((jget (this).base.util)))) (jio (GDUtil.mouseY_j0 ((jget (this).base.util))))))))) :: Bool)
        when ("ObjectTimer" == type_) $ do
            hoisted_N80349 <- (GDExtensionExpressionFrame.timerSeconds this parameters)
            hoisted_N80375 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
            javaReturn ((inverted /= ((hoisted_N80349 > hoisted_N80375))) :: Bool)
        when ("CompareObjectTimer" == type_) $ do
            hoisted_N80492 <- (GDExtensionExpressionFrame.timerSeconds this parameters)
            hoisted_N80521 <- jpure ((jindex parameters (2)))
            hoisted_N80544 <- (GDExtensionExpressionFrame.number this (jindex parameters (3)))
            hoisted_N80472 <- (GDInstructionOperands.compare (hoisted_N80492) (hoisted_N80521) (hoisted_N80544))
            javaReturn ((inverted /= hoisted_N80472) :: Bool)
        layer <- newIORef =<< jpure (javaNull)
        path <- newIORef =<< jpure ("")
        current <- newIORef =<< jpure (javaNull)
        numericText <- newIORef =<< jpure ("")
        number <- newIORef =<< jpure (0.0 :: Double)
        argument <- newIORef =<< jpure ("")
        dx <- newIORef =<< jpure (0.0 :: Double)
        dy <- newIORef =<< jpure (0.0 :: Double)
        flag <- newIORef =<< jpure (javaNull)
        position <- newIORef =<< jpure (0.0 :: Double)
        case type_ of
            switchValue | switchValue == "VarGlobal" -> do
                hoisted_N80987 <- jpure ((jget (this).base.game))
                hoisted_N81018 <- jpure ((jindex parameters (0)))
                hoisted_N81003 <- (GDExtensionExpressionFrame.indexedPath this (hoisted_N81018))
                hoisted_N80973 <- (GDInstructionOperands.numericVariable this hoisted_N80987 (hoisted_N81003))
                hoisted_N81046 <- jpure ((jindex parameters (1)))
                hoisted_N81069 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                hoisted_N80953 <- (GDInstructionOperands.compare (hoisted_N80973) (hoisted_N81046) (hoisted_N81069))
                javaReturn ((inverted /= hoisted_N80953) :: Bool)
            switchValue | switchValue == "NumberVariable" || switchValue == "BuiltinCommonInstructions::CompareNumbers" -> do
                hoisted_N81197 <- jpure ((jindex parameters (0)))
                hoisted_N81183 <- (GDExtensionExpressionFrame.number this (hoisted_N81197))
                hoisted_N81223 <- jpure ((jindex parameters (1)))
                hoisted_N81246 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                hoisted_N81163 <- (GDInstructionOperands.compare (hoisted_N81183) (hoisted_N81223) (hoisted_N81246))
                javaReturn ((inverted /= hoisted_N81163) :: Bool)
            switchValue | switchValue == "BehaviorActivated" -> do
                hoisted_N81366 <- jpure ((jindex parameters (0)))
                hoisted_N81351 <- (GDExtensionExpressionFrame.target this (hoisted_N81366))
                hoisted_N81408 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (jindex parameters (1)) (jindex parameters (1)))
                hoisted_N81325 <- (GDInstructionState.enabled ((jget (this).base.state)) (hoisted_N81351) (javaToString (hoisted_N81408)))
                javaReturn ((inverted /= hoisted_N81325) :: Bool)
            switchValue | switchValue == "Speed" || switchValue == "Vitesse" -> do
                hoisted_N81573 <- jpure ((jget (this).base.state))
                hoisted_N81607 <- jpure ((jindex parameters (0)))
                hoisted_N81592 <- (GDExtensionExpressionFrame.target this (hoisted_N81607))
                hoisted_N81555 <- (GDEventForces.speed ((jget (hoisted_N81573).eventForces)) (hoisted_N81592))
                hoisted_N81635 <- jpure ((jindex parameters (1)))
                hoisted_N81658 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                hoisted_N81535 <- (GDInstructionOperands.compare (hoisted_N81555) (hoisted_N81635) (hoisted_N81658))
                javaReturn ((inverted /= hoisted_N81535) :: Bool)
            switchValue | switchValue == "MouseButtonPressed" -> do
                hoisted_N81737 <- (GDInstructionState.pointerDown_j0 ((jget (this).base.state)))
                javaReturn ((inverted /= hoisted_N81737) :: Bool)
            switchValue | switchValue == "IsCursorOnObject" -> do
                hoisted_N81840 <- jpure ((jindex parameters (0)))
                hoisted_N81825 <- (GDExtensionExpressionFrame.target this (hoisted_N81840))
                hoisted_N81863 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
                hoisted_N81888 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
                hoisted_N81799 <- (GDInstructionState.hovered ((jget (this).base.state)) (hoisted_N81825) (hoisted_N81863) (hoisted_N81888))
                javaReturn ((inverted /= hoisted_N81799) :: Bool)
            switchValue | switchValue == "CompareObjectText" || switchValue == "TextObject::String" -> do
                hoisted_N82019 <- jpure ((jindex parameters (0)))
                hoisted_N81995 <- (GDGameLayer.text ((jio (GDExtensionExpressionFrame.target this (hoisted_N82019)))))
                hoisted_N82045 <- (GDExtensionExpressionFrame.text this (jindex parameters (2)))
                hoisted_N81967 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare hoisted_N81995 (hoisted_N82045)) - 1)) (jindex parameters (1)) (0 :: Double))
                javaReturn ((inverted /= hoisted_N81967) :: Bool)
            switchValue | switchValue == "VarObjet" -> do
                assignedValue <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                jset layer (assignedValue)
                assignedValue <- (GDExtensionExpressionFrame.indexedPath this (jindex parameters (1)))
                jset path (assignedValue)
                hoisted_N82278 <- jpure ((jget ((jget layer)).gdObject))
                hoisted_N82252 <- (GDInstructionVariables.has ((jget (this).base.variables)) (hoisted_N82278) (jget path))
                jset current ((if hoisted_N82252 then (javaCast (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget ((jget layer)).gdObject) (jget path))) :: JavaObject) else (javaCast (0) :: JavaObject)))
                jset numericText (jforceString ((jstringTrim (javaToString (jget current)))))
                jset number ((if (Prelude.null (jget numericText)) then (0 :: Double) else (jio (jparseDouble (jget numericText)))))
                hoisted_N82576 <- jpure ((jindex parameters (2)))
                hoisted_N82599 <- (GDExtensionExpressionFrame.number this (jindex parameters (3)))
                hoisted_N82544 <- (GDInstructionOperands.compare (jget number) (hoisted_N82576) (hoisted_N82599))
                javaReturn ((inverted /= hoisted_N82544) :: Bool)
            switchValue | switchValue == "VariableChildExists2" -> do
                (HashMap.containsKey ((jget (this).base.arguments)) (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N82788 <- jpure ((jindex parameters (0)))
                    hoisted_N82761 <- (HashMap.get ((jget (this).base.arguments)) (hoisted_N82788))
                    hoisted_N82811 <- (GDExtensionExpressionFrame.text this (jindex parameters (1)))
                    hoisted_N82735 <- (GDInstructionVariables.has ((jget (this).base.variables)) (hoisted_N82761) (hoisted_N82811))
                    javaReturn ((inverted /= hoisted_N82735) :: Bool)
                pure ()
            switchValue | switchValue == "BooleanVariable" -> do
                when (Data.List.isInfixOf "[" (jindex parameters (0))) $ do
                    hoisted_N83005 <- jpure ((jget (this).base.scene))
                    hoisted_N83036 <- jpure ((jindex parameters (0)))
                    hoisted_N83021 <- (GDExtensionExpressionFrame.indexedPath this (hoisted_N83036))
                    hoisted_N82978 <- (GDInstructionVariables.get ((jget (this).base.variables)) hoisted_N83005 (hoisted_N83021))
                    hoisted_N83063 <- (GDExtensionExpressionFrame.truth this (jindex parameters (1)))
                    javaReturn ((inverted /= (((jtoObject (True) == jtoObject ((hoisted_N82978))) == hoisted_N83063))) :: Bool)
                (HashMap.containsKey ((jget (this).base.arguments)) (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N83250 <- jpure ((jindex parameters (0)))
                    hoisted_N83223 <- (HashMap.get ((jget (this).base.arguments)) (hoisted_N83250))
                    hoisted_N83190 <- (GDExtensionExpressionFrame.truth this (javaToString (hoisted_N83223)))
                    hoisted_N83277 <- (GDExtensionExpressionFrame.truth this (jindex parameters (1)))
                    javaReturn ((inverted /= ((hoisted_N83190 == hoisted_N83277))) :: Bool)
                (GDExtensionExpressionFrame.hasBehaviorField this (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N83435 <- jpure ((jindex parameters (0)))
                    hoisted_N83420 <- (GDExtensionExpressionFrame.behaviorField this (hoisted_N83435))
                    hoisted_N83460 <- (GDExtensionExpressionFrame.truth this (jindex parameters (1)))
                    javaReturn ((inverted /= (((jtoObject (True) == jtoObject ((hoisted_N83420))) == hoisted_N83460))) :: Bool)
                pure ()
            switchValue | switchValue == "StringVariable" -> do
                (HashMap.containsKey ((jget (this).base.arguments)) (jindex parameters (0))) >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (GDExtensionExpressionFrame.hasBehaviorField this (jindex parameters (0))))) $ do
                    hoisted_N83674 <- jpure ((jindex parameters (0)))
                    hoisted_N83648 <- (HashMap.containsKey ((jget (this).base.arguments)) (hoisted_N83674))
                    source <- jpure ((if hoisted_N83648 then (jio (HashMap.get ((jget (this).base.arguments)) (jindex parameters (0)))) else (jio (GDExtensionExpressionFrame.behaviorField this (jindex parameters (0))))))
                    hoisted_N83880 <- (GDExtensionExpressionFrame.text this (jindex parameters (2)))
                    hoisted_N83819 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare (javaToString source) (hoisted_N83880)) - 1)) (jindex parameters (1)) (0 :: Double))
                    javaReturn ((inverted /= hoisted_N83819) :: Bool)
                pure ()
            switchValue | switchValue == "CompareArgumentAsString" -> do
                hoisted_N84038 <- (GDExtensionExpressionFrame.text this (jindex parameters (0)))
                hoisted_N84011 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (hoisted_N84038) "")
                jset argument (jforceString ((javaToString (hoisted_N84011))))
                hoisted_N84143 <- (GDExtensionExpressionFrame.text this (jindex parameters (2)))
                hoisted_N84103 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare (jget argument) (hoisted_N84143)) - 1)) (jindex parameters (1)) (0 :: Double))
                javaReturn ((inverted /= hoisted_N84103) :: Bool)
            switchValue | switchValue == "TiledSpriteObject::Opacity" -> do
                hoisted_N84310 <- jpure ((jindex parameters (0)))
                hoisted_N84295 <- (GDExtensionExpressionFrame.target this (hoisted_N84310))
                hoisted_N84276 <- jpure ((jget ((jget (hoisted_N84295).gdObject)).opacity))
                hoisted_N84338 <- jpure ((jindex parameters (1)))
                hoisted_N84361 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                hoisted_N84256 <- (GDInstructionOperands.compare (jf2d hoisted_N84276) (hoisted_N84338) (hoisted_N84361))
                javaReturn ((inverted /= hoisted_N84256) :: Bool)
            switchValue | switchValue == "SceneVariableAsBoolean" -> do
                hoisted_N84504 <- jpure ((jget (this).base.scene))
                hoisted_N84520 <- jpure ((jindex parameters (0)))
                hoisted_N84477 <- (GDInstructionVariables.get ((jget (this).base.variables)) hoisted_N84504 (hoisted_N84520))
                hoisted_N84545 <- (GDExtensionExpressionFrame.truth this (jindex parameters (1)))
                javaReturn ((inverted /= (((jtoObject (True) == jtoObject ((hoisted_N84477))) == hoisted_N84545))) :: Bool)
            switchValue | switchValue == "DepartScene" -> do
                javaReturn ((inverted /= (jget ((jget (this).base.state)).sceneStarted)) :: Bool)
            switchValue | switchValue == "KeyFromTextPressed" -> do
                hoisted_N84710 <- (GDExtensionExpressionFrame.text this (jindex parameters (1)))
                hoisted_N84684 <- (GDInstructionState.held ((jget (this).base.state)) (hoisted_N84710))
                javaReturn ((inverted /= hoisted_N84684) :: Bool)
            switchValue | switchValue == "KeyFromTextReleased" -> do
                hoisted_N84813 <- (GDExtensionExpressionFrame.text this (jindex parameters (1)))
                hoisted_N84787 <- (GDInstructionState.justReleased ((jget (this).base.state)) (hoisted_N84813))
                javaReturn ((inverted /= hoisted_N84787) :: Bool)
            switchValue | switchValue == "CollisionNP" -> do
                hoisted_N84890 <- (GDExtensionExpressionFrame.collides this (jindex parameters (0)) (jindex parameters (1)))
                javaReturn ((inverted /= hoisted_N84890) :: Bool)
            switchValue | switchValue == "FlippableCapability::FlippableBehavior::FlippedY" || switchValue == "FlippedY" -> do
                hoisted_N85028 <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                javaReturn ((inverted /= (((jget ((jget (hoisted_N85028).gdObject)).scaleY) < ((0 :: Float))))) :: Bool)
            switchValue | switchValue == "FlippableCapability::FlippableBehavior::FlippedX" || switchValue == "FlippedX" -> do
                hoisted_N85162 <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                javaReturn ((inverted /= (((jget ((jget (hoisted_N85162).gdObject)).scaleX) < ((0 :: Float))))) :: Bool)
            switchValue | switchValue == "Distance" -> do
                hoisted_N85271 <- jpure ((jindex parameters (0)))
                hoisted_N85251 <- (GDExtensionExpressionFrame.number this (jconcatStrings [(hoisted_N85271), (".CenterX()")]))
                hoisted_N85301 <- (GDExtensionExpressionFrame.number this (jconcatStrings [((jindex parameters (1))), (".CenterX()")]))
                jset dx ((hoisted_N85251 - hoisted_N85301))
                hoisted_N85387 <- jpure ((jindex parameters (0)))
                hoisted_N85367 <- (GDExtensionExpressionFrame.number this (jconcatStrings [(hoisted_N85387), (".CenterY()")]))
                hoisted_N85417 <- (GDExtensionExpressionFrame.number this (jconcatStrings [((jindex parameters (1))), (".CenterY()")]))
                jset dy ((hoisted_N85367 - hoisted_N85417))
                hoisted_N85532 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                javaReturn ((inverted /= (((jhypot (jget dx) (jget dy)) <= hoisted_N85532))) :: Bool)
            switchValue | switchValue == "ObjectVariableAsBoolean" -> do
                hoisted_N85638 <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                assignedValue <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget (hoisted_N85638).gdObject) (jindex parameters (1)))
                jset flag (assignedValue)
                hoisted_N85766 <- (GDExtensionExpressionFrame.truth this (jindex parameters (2)))
                javaReturn ((inverted /= (((jtoObject (True) == jtoObject ((jget flag))) == hoisted_N85766))) :: Bool)
            switchValue | switchValue == "PosX" || switchValue == "PosY" -> do
                hoisted_N85882 <- jpure ((jindex parameters (0)))
                assignedValue <- (GDExtensionExpressionFrame.number this (jconcatStrings [(hoisted_N85882), ("."), ((Prelude.drop 3 type_)), ("()")]))
                jset position (assignedValue)
                hoisted_N85997 <- jpure ((jindex parameters (1)))
                hoisted_N86020 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                hoisted_N85965 <- (GDInstructionOperands.compare (jget position) (hoisted_N85997) (hoisted_N86020))
                javaReturn ((inverted /= hoisted_N85965) :: Bool)
            switchValue | switchValue == "BoundingBoxCenterX" || switchValue == "BoundingBoxLeft" || switchValue == "BoundingBoxRight" || switchValue == "BoundingBoxCenterY" || switchValue == "BoundingBoxTop" || switchValue == "BoundingBoxBottom" -> do
                hoisted_N86237 <- jpure ((jindex parameters (0)))
                hoisted_N86222 <- (GDExtensionExpressionFrame.target this (hoisted_N86237))
                hoisted_N86212 <- jpure ((jget (hoisted_N86222).gdObject))
                hoisted_N86194 <- (GDInstructionOperands.property (hoisted_N86212) type_)
                hoisted_N86276 <- jpure ((jindex parameters (1)))
                hoisted_N86299 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                hoisted_N86174 <- (GDInstructionOperands.compare (hoisted_N86194) (hoisted_N86276) (hoisted_N86299))
                javaReturn ((inverted /= hoisted_N86174) :: Bool)
            switchValue | switchValue == "PickedInstancesCount" -> do
                hoisted_N86421 <- jpure ((jindex parameters (0)))
                hoisted_N86398 <- (ArrayList.size ((jio (GDExtensionExpressionFrame.layers this (hoisted_N86421)))))
                hoisted_N86448 <- jpure ((jindex parameters (1)))
                hoisted_N86471 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                hoisted_N86378 <- (GDInstructionOperands.compare (Prelude.fromIntegral hoisted_N86398) (hoisted_N86448) (hoisted_N86471))
                javaReturn ((inverted /= hoisted_N86378) :: Bool)
            switchValue | switchValue == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" -> do
                hoisted_N86568 <- jpure ((jget ((jget (this).base.scene)).instructions))
                hoisted_N86598 <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                hoisted_N86550 <- (GDPlatformMotion.moving ((jget (hoisted_N86568).platforms)) (hoisted_N86598))
                javaReturn ((inverted /= hoisted_N86550) :: Bool)
            switchValue | switchValue == "PlatformBehavior::CanJump" -> do
                hoisted_N86693 <- jpure ((jget (this).base.state))
                hoisted_N86712 <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                hoisted_N86675 <- (GDPlatformMotion.canJump ((jget (hoisted_N86693).platforms)) (hoisted_N86712))
                javaReturn ((inverted /= hoisted_N86675) :: Bool)
            switchValue | switchValue == "PlatformBehavior::IsJumping" -> do
                hoisted_N86807 <- jpure ((jget (this).base.state))
                hoisted_N86826 <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                hoisted_N86789 <- (GDPlatformMotion.jumping ((jget (hoisted_N86807).platforms)) (hoisted_N86826))
                javaReturn ((inverted /= hoisted_N86789) :: Bool)
            switchValue | switchValue == "GetArgumentAsBoolean" -> do
                hoisted_N86963 <- (GDInstructionOperands.unquote (jindex parameters (0)))
                hoisted_N86936 <- (HashMap.get ((jget (this).base.arguments)) (hoisted_N86963))
                hoisted_N86903 <- (GDExtensionExpressionFrame.truth this (javaToString (hoisted_N86936)))
                javaReturn ((inverted /= hoisted_N86903) :: Bool)
            _ -> do
                pure ()
        when (type_ == "LayerVisible") $ do
            layer <- newIORef =<< (GDExtensionExpressionFrame.target this "Object")
            hoisted_N87148 <- (GDGameLayer.isVisible ((jget layer)))
            javaReturn ((inverted /= ((hoisted_N87148 && ((jget ((jget ((jget layer)).gdObject)).gdLayerName) == (jio (GDExtensionExpressionFrame.text this (jindex parameters (1)))))))) :: Bool)
        when (type_ == "Visible") $ do
            hoisted_N87309 <- (GDGameLayer.isVisible ((jio (GDExtensionExpressionFrame.target this (jindex parameters (0))))))
            javaReturn ((inverted /= hoisted_N87309) :: Bool)
        when ((type_ == "SourisX") || (type_ == "SourisY")) $ do
            layer <- newIORef =<< (GDExtensionExpressionFrame.text this (jindex parameters (3)))
            coordinate <- jpure ((Prelude.fromIntegral (if (type_ == "SourisX") then (jint ((jio (GDUtil.mouseX_j0 ((jget (this).base.util)))) + (jio (GDInstructionState.cameraLeft ((jget (this).base.state)) (jget layer))))) else (jint ((jio (GDUtil.mouseY_j0 ((jget (this).base.util)))) + (jio (GDInstructionState.cameraTop ((jget (this).base.state)) (jget layer))))))))
            hoisted_N87758 <- jpure ((jindex parameters (1)))
            hoisted_N87781 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
            hoisted_N87726 <- (GDInstructionOperands.compare (coordinate) (hoisted_N87758) (hoisted_N87781))
            javaReturn ((inverted /= hoisted_N87726) :: Bool)
        when (type_ == "SourisBouton") $ do
            javaReturn ((inverted /= (jget ((jget (this).base.state)).touchStarted)) :: Bool)
        when (type_ == "Egal") $ do
            hoisted_N87999 <- jpure ((jindex parameters (0)))
            hoisted_N87985 <- (GDExtensionExpressionFrame.number this (hoisted_N87999))
            hoisted_N88025 <- jpure ((jindex parameters (1)))
            hoisted_N88048 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
            hoisted_N87965 <- (GDInstructionOperands.compare (hoisted_N87985) (hoisted_N88025) (hoisted_N88048))
            javaReturn ((inverted /= hoisted_N87965) :: Bool)
        property <- jpure ((jstringLastIndexOf type_ "::Property"))
        when (property > 0) $ do
            hoisted_N88260 <- jpure ((jindex parameters (1)))
            hoisted_N88233 <- (HashMap.get ((jget (this).base.arguments)) (hoisted_N88260))
            name <- (GDExtensionExpressionFrame.propertyPath this (javaToString (hoisted_N88233)) (Prelude.drop (jint (property + 10)) type_))
            hoisted_N88401 <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
            value <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget (hoisted_N88401).gdObject) name)
            when ((jlength parameters) == 2) $ do
                javaReturn ((inverted /= (jtoObject (True) == jtoObject (value))) :: Bool)
            when (javaInstanceOf value "String") $ do
                hoisted_N88676 <- (GDExtensionExpressionFrame.text this (jindex parameters (3)))
                hoisted_N88616 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare ((javaCast value :: String)) (hoisted_N88676)) - 1)) (jindex parameters (2)) (0 :: Double))
                javaReturn ((inverted /= hoisted_N88616) :: Bool)
            hoisted_N88794 <- (Number.doubleValue (((javaCast value :: Number.Number))))
            hoisted_N88836 <- jpure ((jindex parameters (2)))
            hoisted_N88859 <- (GDExtensionExpressionFrame.number this (jindex parameters (3)))
            hoisted_N88774 <- (GDInstructionOperands.compare (hoisted_N88794) (hoisted_N88836) (hoisted_N88859))
            javaReturn ((inverted /= hoisted_N88774) :: Bool)
        when (Data.List.isPrefixOf (jconcatStrings [((jget (this).extension)), ("::")]) type_) $ do
            hoisted_N89009 <- (GDExtensionExpressionFrame.dispatch this type_ parameters)
            javaReturn ((inverted /= (jtoObject (True) == jtoObject ((hoisted_N89009)))) :: Bool)
        when ("VarScene" == type_) $ do
            when (Data.List.isSuffixOf "]" (jindex parameters (0))) $ do
                hoisted_N89187 <- jpure ((jindex parameters (0)))
                hoisted_N89173 <- (GDExtensionExpressionFrame.number this (hoisted_N89187))
                hoisted_N89213 <- jpure ((jindex parameters (1)))
                hoisted_N89236 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                hoisted_N89153 <- (GDInstructionOperands.compare (hoisted_N89173) (hoisted_N89213) (hoisted_N89236))
                javaReturn ((inverted /= hoisted_N89153) :: Bool)
            path <- newIORef =<< (GDExtensionExpressionFrame.indexedPath this (jindex parameters (0)))
            hoisted_N89404 <- jpure ((jget (this).base.scene))
            hoisted_N89378 <- (GDInstructionVariables.has ((jget (this).base.variables)) hoisted_N89404 (jget path))
            left <- jpure ((if hoisted_N89378 then (javaCast (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) (jget path))) :: JavaObject) else (javaCast (0) :: JavaObject)))
            hoisted_N89571 <- (Number.doubleValue (((javaCast left :: Number.Number))))
            hoisted_N89613 <- jpure ((jindex parameters (1)))
            hoisted_N89636 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
            hoisted_N89551 <- (GDInstructionOperands.compare (hoisted_N89571) (hoisted_N89613) (hoisted_N89636))
            javaReturn ((inverted /= hoisted_N89551) :: Bool)
        when ("Angle" == type_) $ do
            hoisted_N89742 <- (HashMap.get ((jget (this).base.arguments)) (jindex parameters (0)))
            layer <- newIORef =<< jpure ((javaCast hoisted_N89742 :: GDGameLayer.GDGameLayer))
            hoisted_N89854 <- (GDObject.angle_j0 ((jget ((jget layer)).gdObject)))
            hoisted_N89887 <- jpure ((jindex parameters (1)))
            hoisted_N89910 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
            hoisted_N89834 <- (GDInstructionOperands.compare (Prelude.fromIntegral hoisted_N89854) (hoisted_N89887) (hoisted_N89910))
            javaReturn ((inverted /= hoisted_N89834) :: Bool)
        instruction <- (GDInstruction.new_6 (jget (this).base.scene) (jget (this).base.game) (jnewArray (0) javaNull) type_ inverted parameters)
        Control.Monad.void (HashMap.putAll ((jget (javaCast (instruction) :: GDInstructionOperands.GDInstructionOperands).arguments)) (jget (this).base.arguments))
        (GDInstruction.execute_j0 instruction)


truth :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
truth object_ a1 = jmethod object_ "truth" (\() -> (truth_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

truth_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
truth_super object_ a1 = (truth_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

truth_impl :: GDExtensionExpressionFrame -> String -> IO (Bool)
truth_impl this !value = do
        jpure ((((Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower value) || (Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower value)) || ("1" == value)))


overlap :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
overlap object_ a1 a2 = jmethod object_ "overlap" (\() -> (overlap_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2

overlap_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
overlap_super object_ a1 a2 = (overlap_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2

overlap_impl :: GDExtensionExpressionFrame -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
overlap_impl this a b = do
        jpure ((((((a /= b) && ((jio (GDObject.x ((jget (a).gdObject)))) < (jio (GDObject.x2 ((jget (b).gdObject)))))) && ((jio (GDObject.x2 ((jget (a).gdObject)))) > (jio (GDObject.x ((jget (b).gdObject)))))) && ((jio (GDObject.y ((jget (a).gdObject)))) < (jio (GDObject.y2 ((jget (b).gdObject)))))) && ((jio (GDObject.y2 ((jget (a).gdObject)))) > (jio (GDObject.y ((jget (b).gdObject)))))))


collides :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
collides object_ a1 a2 = jmethod object_ "collides" (\() -> (collides_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2

collides_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
collides_super object_ a1 a2 = (collides_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2

collides_impl :: GDExtensionExpressionFrame -> String -> String -> IO (Bool)
collides_impl this !first !second = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).base.arguments)) first) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        a <- (GDExtensionExpressionFrame.target this first)
        (GDExtensionExpressionFrame.layers this second) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \b -> javaIteration (pure ()) $ do
            (GDExtensionExpressionFrame.overlap this a (jget b)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (True :: Bool)
        jpure (False)


separate :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
separate object_ a1 a2 = jmethod object_ "separate" (\() -> (separate_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2

separate_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
separate_super object_ a1 a2 = (separate_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2

separate_impl :: GDExtensionExpressionFrame -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
separate_impl this a b = do
    javaCatchReturn $ do
        (GDExtensionExpressionFrame.overlap this a b) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        hoisted_N91245 <- (GDObject.x ((jget (b).gdObject)))
        hoisted_N91275 <- (GDObject.x2 ((jget (a).gdObject)))
        left <- jpure ((jint (hoisted_N91245 - hoisted_N91275)))
        hoisted_N91341 <- (GDObject.x2 ((jget (b).gdObject)))
        hoisted_N91371 <- (GDObject.x ((jget (a).gdObject)))
        right <- jpure ((jint (hoisted_N91341 - hoisted_N91371)))
        hoisted_N91437 <- (GDObject.y ((jget (b).gdObject)))
        hoisted_N91467 <- (GDObject.y2 ((jget (a).gdObject)))
        top <- jpure ((jint (hoisted_N91437 - hoisted_N91467)))
        hoisted_N91533 <- (GDObject.y2 ((jget (b).gdObject)))
        hoisted_N91563 <- (GDObject.y ((jget (a).gdObject)))
        bottom <- jpure ((jint (hoisted_N91533 - hoisted_N91563)))
        dx <- jpure ((if ((Prelude.abs left) < (Prelude.abs right)) then left else right))
        dy <- jpure ((if ((Prelude.abs top) < (Prelude.abs bottom)) then top else bottom))
        horizontal <- jpure (((Prelude.abs dx) < (Prelude.abs dy)))
        hoisted_N91961 <- (GDObject.x ((jget (a).gdObject)))
        hoisted_N92030 <- (GDObject.y ((jget (a).gdObject)))
        hoisted_N92094 <- (GDGameLayer.getZP a)
        Control.Monad.void (GDGameLayer.setPosition a (jint (hoisted_N91961 + ((if horizontal then dx else 0)))) (jint (hoisted_N92030 + ((if horizontal then 0 else dy)))) (hoisted_N92094))
        Control.Monad.void (GDGameLayer.updateGDObject a (0 :: Int64))
    pure ()


target :: (JavaObjectClass this_) => this_ -> String -> IO (GDGameLayer.GDGameLayer)
target object_ a1 = jmethod object_ "target" (\() -> (target_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

target_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDGameLayer.GDGameLayer)
target_super object_ a1 = (target_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

target_impl :: GDExtensionExpressionFrame -> String -> IO (GDGameLayer.GDGameLayer)
target_impl this !name = do
        value <- (HashMap.get ((jget (this).base.arguments)) name)
        when (Prelude.not ((javaInstanceOf value "GDGameLayer"))) $ do
            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Missing object "), (name)])))
        jpure ((javaCast value :: GDGameLayer.GDGameLayer))


propertyPath :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
propertyPath object_ a1 a2 = jmethod object_ "propertyPath" (\() -> (propertyPath_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2

propertyPath_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
propertyPath_super object_ a1 a2 = (propertyPath_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2

propertyPath_impl :: GDExtensionExpressionFrame -> String -> String -> IO (String)
propertyPath_impl this !behavior !property = do
        jpure ((jconcatStrings [("__behavior."), (behavior), ("."), (property)]))


-- throws Exception
defaultValue :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (())
defaultValue object_ a1 a2 a3 = jmethod object_ "defaultValue" (\() -> (defaultValue_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2 a3

defaultValue_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (())
defaultValue_super object_ a1 a2 a3 = (defaultValue_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2 a3

defaultValue_impl :: GDExtensionExpressionFrame -> String -> String -> String -> IO (())
defaultValue_impl this !key !type_ !value = do
        hoisted_N92903 <- (HashMap.get ((jget (this).base.arguments)) "Behavior")
        path <- (GDExtensionExpressionFrame.propertyPath this (javaToString (hoisted_N92903)) key)
        owner <- (GDExtensionExpressionFrame.target this "Object")
        (GDInstructionVariables.has ((jget (this).base.variables)) (jget (owner).gdObject) path) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            initial <- newIORef =<< jpure (javaNull)
            if (type_ == "Number") then do
                jset initial ((jtoObject (Prelude.realToFrac (if (Prelude.null value) then 0.0 else (jio (jparseDouble (jstringReplace value ',' '.')))) :: Double)))
            else if (type_ == "Boolean") then do
                jset initial ((jtoObject (Prelude.map Data.Char.toLower value == "true")))
            else do
                jset initial ((jtoObject value))
            Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (jget (owner).gdObject) path (jget initial))
        pure ()


fieldPath :: (JavaObjectClass this_) => this_ -> String -> IO (String)
fieldPath object_ a1 = jmethod object_ "fieldPath" (\() -> (fieldPath_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

fieldPath_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
fieldPath_super object_ a1 = (fieldPath_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

fieldPath_impl :: GDExtensionExpressionFrame -> String -> IO (String)
fieldPath_impl this !key = do
        hoisted_N93641 <- (HashMap.get ((jget (this).base.arguments)) "Behavior")
        (GDExtensionExpressionFrame.propertyPath this (javaToString (hoisted_N93641)) key)


-- throws Exception
hasBehaviorField :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
hasBehaviorField object_ a1 = jmethod object_ "hasBehaviorField" (\() -> (hasBehaviorField_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

hasBehaviorField_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
hasBehaviorField_super object_ a1 = (hasBehaviorField_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

hasBehaviorField_impl :: GDExtensionExpressionFrame -> String -> IO (Bool)
hasBehaviorField_impl this !key = do
        hoisted_N93761 <- (HashMap.containsKey ((jget (this).base.arguments)) "Behavior")
        jpure (((hoisted_N93761 && (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) "Object")) "GDGameLayer")) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget ((jio (GDExtensionExpressionFrame.target this "Object"))).gdObject) (jio (GDExtensionExpressionFrame.fieldPath this key))))))


-- throws Exception
behaviorField :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
behaviorField object_ a1 = jmethod object_ "behaviorField" (\() -> (behaviorField_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

behaviorField_super :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
behaviorField_super object_ a1 = (behaviorField_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

behaviorField_impl :: GDExtensionExpressionFrame -> String -> IO (Any.Any)
behaviorField_impl this !key = do
        hoisted_N94039 <- (GDExtensionExpressionFrame.target this "Object")
        hoisted_N94029 <- jpure ((jget (hoisted_N94039).gdObject))
        hoisted_N94063 <- (GDExtensionExpressionFrame.fieldPath this key)
        (fmap jtoObject (GDInstructionVariables.get ((jget (this).base.variables)) (hoisted_N94029) (hoisted_N94063)))


-- throws Exception
text :: (JavaObjectClass this_) => this_ -> String -> IO (String)
text object_ a1 = jmethod object_ "text" (\() -> (text_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

text_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
text_super object_ a1 = (text_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

text_impl :: GDExtensionExpressionFrame -> String -> IO (String)
text_impl this !value = do
    javaCatchReturn $ do
        expression <- jpure ((jstringTrim value))
        when ((Prelude.not (jio (HashMap.containsKey ((jget (this).base.arguments)) expression))) && (jio (GDExtensionExpressionFrame.hasBehaviorField this expression))) $ do
            field <- (GDExtensionExpressionFrame.behaviorField this expression)
            when (javaInstanceOf field "String") $ do
                javaReturn ((javaCast field :: String))
        dot <- jpure ((jstringIndexOf expression '.' 0))
        separator <- jpure ((jstringIndexOf expression "::" 0))
        when (((((((dot > 0) && (separator > dot)) && (Data.List.isSuffixOf "()" expression)) && ((jstringIndexOf expression '(' 0) == (jint ((Prelude.length expression) - 2)))) && (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) (Prelude.take ((dot) - (0)) (Prelude.drop (0) expression)))) "GDGameLayer")) && ((jstringIndexOf expression ' ' 0) < 0)) && ((jstringIndexOf expression '+' 0) < 0)) $ do
            hoisted_N94896 <- (GDExtensionExpressionFrame.property this (jstringReplace expression "::this.gdUtil." "::"))
            javaReturn ((javaToString (hoisted_N94896)))
        (GDInstructionOperands.text_super this.base value)


-- throws Exception
property :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
property object_ a1 = jmethod object_ "property_1" (\() -> (property_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

property_super :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
property_super object_ a1 = (property_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

property_impl :: GDExtensionExpressionFrame -> String -> IO (Any.Any)
property_impl this !expression = do
    javaCatchReturn $ do
        dot <- jpure ((jstringIndexOf expression '.' 0))
        marker <- jpure ((jstringIndexOf expression "::" 0))
        name <- jpure ((Prelude.take ((marker) - ((jint (dot + 1)))) (Prelude.drop ((jint (dot + 1))) expression)))
        hoisted_N95296 <- (HashMap.getOrDefault ((jget (this).base.arguments)) name name)
        behavior <- jpure ((javaToString (hoisted_N95296)))
        owner <- (GDExtensionExpressionFrame.target this (Prelude.take ((dot) - (0)) (Prelude.drop (0) expression)))
        member <- jpure ((Prelude.take (((jint ((Prelude.length expression) - 2))) - ((jint (marker + 2)))) (Prelude.drop ((jint (marker + 2))) expression)))
        when (("PlayingCard" == behavior) || ((("Behavior" == name) && ("PlayingCard" == (jget (this).behaviorType))))) $ do
            when ((("Value" == member) || ("SuiteId" == member)) || ("Id" == member)) $ do
                hoisted_N95810 <- (GDInstructionOperands.cardId this owner behavior)
                hoisted_N95790 <- (GDInstructionOperands.cardNumber (hoisted_N95810) member)
                javaReturn ((jtoObject (Prelude.realToFrac (hoisted_N95790) :: Double)))
        when (member == "MaxSpeed") $ do
            hoisted_N95918 <- (GDPlatformMotion.maximumSpeed ((jget ((jget (this).base.state)).platforms)) owner)
            javaReturn ((jtoObject (Prelude.realToFrac (hoisted_N95918) :: Double)))
        when (Data.List.isPrefixOf "Property" member) $ do
            hoisted_N96037 <- jpure ((jget (owner).gdObject))
            hoisted_N96058 <- (GDExtensionExpressionFrame.propertyPath this behavior (Prelude.drop 8 member))
            javaReturn =<< (fmap jtoObject (GDInstructionVariables.get ((jget (this).base.variables)) (hoisted_N96037) (hoisted_N96058)))
        type_ <- jpure ((if (("Behavior" == name) && (Prelude.not (Prelude.null (jget (this).behaviorType)))) then (jget (this).behaviorType) else behavior))
        node <- (GDGlobals.extensionNode ((jget (this).base.game)) (jconcatStrings [((jget (this).extension)), ("__"), (type_), ("__"), (member), ("GDNode")]) (jget (this).registry))
        Control.Monad.void (GDNode.processExtensionParams node (jarrayFromList [(jtoObject this), (jtoObject owner), (jtoObject behavior)]) (jnewArray (3) 0 :: JavaArray (Int)) (jnewArray (3) 0 :: JavaArray (Int64)) (jnewArray (3) 0.0 :: JavaArray (Float)))
        (fmap jtoObject (GDNode.getReturnValue node))


-- throws Exception
number :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
number object_ a1 = jmethod object_ "number" (\() -> (number_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

number_super :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
number_super object_ a1 = (number_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

number_impl :: GDExtensionExpressionFrame -> String -> IO (Double)
number_impl this !source = do
    javaCatchReturn $ do
        expression <- jpure ((jstringReplace (jstringReplace (jstringTrim source) "::this.gdUtil." "::") "this.gdUtil." ""))
        when (Data.List.isPrefixOf "PlayingCard::" expression) $ do
            javaReturn =<< (GDInstructionOperands.number_super this.base expression)
        (GDExtensionExpressionFrame.hasBehaviorField this expression) >>= \javaGuardValue_ -> when (javaGuardValue_ && (javaInstanceOf (jio (GDExtensionExpressionFrame.behaviorField this expression)) "Number")) $ do
            hoisted_N96927 <- (GDExtensionExpressionFrame.behaviorField this expression)
            javaReturn =<< (Number.doubleValue (((javaCast hoisted_N96927 :: Number.Number))))
        when (Data.List.isPrefixOf "Inventories[" expression) $ do
            hoisted_N97023 <- (GDInstructionOperands.structurePath this expression)
            javaReturn =<< (GDInstructionOperands.number_super this.base (hoisted_N97023))
        when ((Data.List.isPrefixOf "round(" expression) && (Data.List.isSuffixOf ")" expression)) $ do
            hoisted_N97149 <- (GDExtensionExpressionFrame.number this (Prelude.take (((jint ((Prelude.length expression) - 1))) - (6)) (Prelude.drop (6) expression)))
            javaReturn ((Prelude.fromIntegral (jroundd (hoisted_N97149))) :: Double)
        when ((Data.List.isPrefixOf "RandomFloatInRange(" expression) && (Data.List.isSuffixOf ")" expression)) $ do
            args <- jpure ((Prelude.take (((jint ((Prelude.length expression) - 1))) - (19)) (Prelude.drop (19) expression)))
            split <- (GDInstructionOperands.operator args ",")
            hoisted_N97491 <- (GDExtensionExpressionFrame.number this (Prelude.take ((split) - (0)) (Prelude.drop (0) args)))
            hoisted_N97544 <- (GDExtensionExpressionFrame.number this (Prelude.drop (jint (split + 1)) args))
            hoisted_N97465 <- (GDUtil.randomFloatInRange ((jget (this).base.util)) (hoisted_N97491) (hoisted_N97544))
            javaReturn ((jf2d hoisted_N97465) :: Double)
        when ((Data.List.isPrefixOf "max(" expression) && (Data.List.isSuffixOf ")" expression)) $ do
            args <- jpure ((Prelude.take (((jint ((Prelude.length expression) - 1))) - (4)) (Prelude.drop (4) expression)))
            split <- (GDInstructionOperands.operator args ",")
            hoisted_N97861 <- (GDExtensionExpressionFrame.number this (Prelude.take ((split) - (0)) (Prelude.drop (0) args)))
            hoisted_N97914 <- (GDExtensionExpressionFrame.number this (Prelude.drop (jint (split + 1)) args))
            javaReturn ((jmax (hoisted_N97861) (hoisted_N97914)) :: Double)
        dot <- jpure ((jstringIndexOf expression '.' 0))
        when (((((((((dot > 0) && ((jstringIndexOf expression "::" 0) > dot)) && (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) (Prelude.take ((dot) - (0)) (Prelude.drop (0) expression)))) "GDGameLayer")) && (Data.List.isSuffixOf "()" expression)) && ((jstringIndexOf expression '(' 0) == (jint ((Prelude.length expression) - 2)))) && ((jstringIndexOf expression '*' 0) < 0)) && ((jstringIndexOf expression '/' 0) < 0)) && ((jstringIndexOf expression '+' 0) < 0)) && ((jstringIndexOf expression '-' 0) < 0)) $ do
            hoisted_N98502 <- (GDExtensionExpressionFrame.property this expression)
            javaReturn =<< (Number.doubleValue (((javaCast hoisted_N98502 :: Number.Number))))
        (GDInstructionOperands.number_super this.base expression)


paintColor :: (JavaObjectClass this_) => this_ -> GDPrimitiveDrawing.GDPrimitiveDrawing -> String -> Int -> IO (())
paintColor object_ a1 a2 a3 = jmethod object_ "paintColor" (\() -> (paintColor_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2 a3

paintColor_super :: (JavaObjectClass this_) => this_ -> GDPrimitiveDrawing.GDPrimitiveDrawing -> String -> Int -> IO (())
paintColor_super object_ a1 a2 a3 = (paintColor_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2 a3

paintColor_impl :: GDExtensionExpressionFrame -> GDPrimitiveDrawing.GDPrimitiveDrawing -> String -> Int -> IO (())
paintColor_impl this drawing !color !alpha = do
        first <- jpure ((jstringIndexOf color ';' 0))
        last <- jpure ((jstringLastIndexOf color ';'))
        hoisted_N98790 <- (jparseInt (Prelude.take ((first) - (0)) (Prelude.drop (0) color)))
        hoisted_N98858 <- (jparseInt (Prelude.take ((last) - ((jint (first + 1)))) (Prelude.drop ((jint (first + 1))) color)))
        hoisted_N98937 <- (jparseInt (Prelude.drop (jint (last + 1)) color))
        rgb <- jpure ((jint ((jint ((jint (hoisted_N98790 * 65536)) + (jint (hoisted_N98858 * 256)))) + hoisted_N98937)))
        hoisted_N99035 <- (BasicColorFactory.createInstanceA ((jio (BasicColorFactory.getInstance))) (jishl alpha 24) rgb)
        Control.Monad.void (GDPrimitiveDrawing.addFillColor drawing (hoisted_N99035))
        pure ()


-- throws Exception
draw :: (JavaObjectClass this_) => this_ -> String -> JavaArray (String) -> IO (())
draw object_ a1 a2 = jmethod object_ "draw" (\() -> (draw_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2

draw_super :: (JavaObjectClass this_) => this_ -> String -> JavaArray (String) -> IO (())
draw_super object_ a1 a2 = (draw_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2

draw_impl :: GDExtensionExpressionFrame -> String -> JavaArray (String) -> IO (())
draw_impl this !kind args = do
    javaCatchReturn $ do
        hoisted_N99227 <- (GDExtensionExpressionFrame.target this (jindex args (0)))
        drawing <- jpure ((javaCast (jget (hoisted_N99227).primitiveDrawing) :: GDPrimitiveDrawing.GDPrimitiveDrawing))
        x <- newIORef =<< jpure (0 :: Int)
        y <- newIORef =<< jpure (0 :: Int)
        right <- newIORef =<< jpure (0 :: Int)
        bottom <- newIORef =<< jpure (0 :: Int)
        border <- newIORef =<< jpure (0 :: Int)
        cx <- newIORef =<< jpure (0 :: Int)
        cy <- newIORef =<< jpure (0 :: Int)
        radius <- newIORef =<< jpure (0 :: Int)
        case kind of
            switchValue | switchValue == "FillOpacity" -> do
                hoisted_N99580 <- (GDExtensionExpressionFrame.number this (jindex args (2)))
                jset (this).opacity ((jd2i hoisted_N99580))
                javaReturn (())
            switchValue | switchValue == "OutlineOpacity" -> do
                hoisted_N99671 <- (GDExtensionExpressionFrame.number this (jindex args (2)))
                jset (this).outlineOpacity ((jd2i hoisted_N99671))
                javaReturn (())
            switchValue | switchValue == "OutlineSize" -> do
                hoisted_N99762 <- (GDExtensionExpressionFrame.number this (jindex args (2)))
                jset (this).outlineWidth ((jd2i hoisted_N99762))
                javaReturn (())
            switchValue | switchValue == "FillColor" -> do
                assignedValue <- (GDExtensionExpressionFrame.color this (jindex args (1)))
                jset (this).fillColor (assignedValue)
                javaReturn (())
            switchValue | switchValue == "OutlineColor" -> do
                assignedValue <- (GDExtensionExpressionFrame.color this (jindex args (1)))
                jset (this).outlineColor (assignedValue)
                javaReturn (())
            switchValue | switchValue == "Rectangle" -> do
                hoisted_N100011 <- (GDExtensionExpressionFrame.number this (jindex args (1)))
                jset x ((jd2i hoisted_N100011))
                hoisted_N100067 <- (GDExtensionExpressionFrame.number this (jindex args (2)))
                jset y ((jd2i hoisted_N100067))
                hoisted_N100123 <- (GDExtensionExpressionFrame.number this (jindex args (3)))
                jset right ((jd2i hoisted_N100123))
                hoisted_N100179 <- (GDExtensionExpressionFrame.number this (jindex args (4)))
                jset bottom ((jd2i hoisted_N100179))
                jset border ((jget (this).outlineWidth))
                readIORef border >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
                    Control.Monad.void (GDExtensionExpressionFrame.paintColor this drawing (jget (this).outlineColor) (jget (this).outlineOpacity))
                    Control.Monad.void (GDPrimitiveDrawing.addFillRectangle drawing (jget x) (jget y) (jget right) (jget bottom))
                Control.Monad.void (GDExtensionExpressionFrame.paintColor this drawing (jget (this).fillColor) (jget (this).opacity))
                Control.Monad.void (GDPrimitiveDrawing.addFillRectangle drawing (jint ((jget x) + (jget border))) (jint ((jget y) + (jget border))) (jint ((jget right) - (jget border))) (jint ((jget bottom) - (jget border))))
                javaReturn (())
            switchValue | switchValue == "Circle" -> do
                hoisted_N100609 <- (GDExtensionExpressionFrame.number this (jindex args (1)))
                jset cx ((jd2i hoisted_N100609))
                hoisted_N100665 <- (GDExtensionExpressionFrame.number this (jindex args (2)))
                jset cy ((jd2i hoisted_N100665))
                hoisted_N100721 <- (GDExtensionExpressionFrame.number this (jindex args (3)))
                jset radius ((jd2i hoisted_N100721))
                Control.Monad.void (GDExtensionExpressionFrame.paintColor this drawing (jget (this).fillColor) (jget (this).opacity))
                forM_ [(jint (Prelude.negate (jget radius))) .. (jget radius)] $ \row -> javaIteration (pure ()) $ do
                    chord <- jpure ((jd2i (Prelude.sqrt (((Prelude.fromIntegral (jget radius)) * ((Prelude.fromIntegral (jget radius)))) - ((Prelude.fromIntegral row) * ((Prelude.fromIntegral row)))))))
                    Control.Monad.void (GDPrimitiveDrawing.addFillRectangle drawing (jint ((jget cx) - chord)) (jint ((jget cy) + row)) (jint ((jint ((jget cx) + chord)) + 1)) (jint ((jint ((jget cy) + row)) + 1)))
                javaReturn (())
            _ -> do
                javaThrow ((JavaException "UnsupportedOperationException" (jconcatStrings [("Primitive drawing "), (kind)])))
    pure ()


-- throws Exception
color :: (JavaObjectClass this_) => this_ -> String -> IO (String)
color object_ a1 = jmethod object_ "color" (\() -> (color_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

color_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
color_super object_ a1 = (color_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

color_impl :: GDExtensionExpressionFrame -> String -> IO (String)
color_impl this !arg = do
        jpure ((if (Data.List.isInfixOf "::" arg) then (javaToString (jio (GDExtensionExpressionFrame.property this (jstringReplace arg "::this.gdUtil." "::")))) else (jio (GDExtensionExpressionFrame.text this arg))))


-- throws Exception
action :: (JavaObjectClass this_) => this_ -> String -> Bool -> JavaArray (String) -> IO (())
action object_ a1 a2 a3 = jmethod object_ "action" (\() -> (action_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1 a2 a3

action_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> JavaArray (String) -> IO (())
action_super object_ a1 a2 a3 = (action_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1 a2 a3

action_impl :: GDExtensionExpressionFrame -> String -> Bool -> JavaArray (String) -> IO (())
action_impl this !type_ !inverted parameters = do
    javaCatchReturn $ do
        readIORef (this).receiverDeleted >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        outline <- newIORef =<< jpure (javaNull)
        shadow <- newIORef =<< jpure (javaNull)
        label <- newIORef =<< jpure (javaNull)
        content <- newIORef =<< jpure ("")
        eventAction <- newIORef =<< jpure ("")
        actionArgs <- newIORef =<< jpure (javaNull)
        action <- newIORef =<< jpure (javaNull)
        turning <- newIORef =<< jpure (javaNull)
        difference <- newIORef =<< jpure (0.0 :: Double)
        speedLimit <- newIORef =<< jpure (0.0 :: Double)
        maxTurn <- newIORef =<< jpure (0.0 :: Double)
        rotated <- newIORef =<< jpure (javaNull)
        aimed <- newIORef =<< jpure (javaNull)
        dx <- newIORef =<< jpure (0.0 :: Double)
        dy <- newIORef =<< jpure (0.0 :: Double)
        direction <- newIORef =<< jpure (0.0 :: Double)
        operation <- newIORef =<< jpure ("")
        copyOut <- newIORef =<< jpure (False :: Bool)
        operands <- newIORef =<< jpure (javaNull)
        instruction <- newIORef =<< jpure (javaNull)
        effect <- newIORef =<< jpure (javaNull)
        name <- newIORef =<< jpure ("")
        created <- newIORef =<< jpure (javaNull)
        target <- newIORef =<< jpure (javaNull)
        size <- newIORef =<< jpure (0 :: Int)
        ownerLayer <- newIORef =<< jpure (javaNull)
        fieldName <- newIORef =<< jpure ("")
        prefix <- newIORef =<< jpure ("")
        Control.Exception.handle (\JavaBreak -> pure ()) $ do
            let switchStart_ = (case type_ of { switchValue | switchValue == "PlayingCard::PlayingCard::SetCardId" -> 0; switchValue | switchValue == "Tween::TweenBehavior::AddObjectWidthTween2" || switchValue == "Tween::TweenBehavior::AddObjectHeightTween2" -> 1; switchValue | switchValue == "TextObject::ChangeColor" -> 2; switchValue | switchValue == "TextObject::ShowShadow" -> 3; switchValue | switchValue == "TextObject::SetOutline" -> 4; switchValue | switchValue == "TextObject::SetShadow" -> 5; switchValue | switchValue == "TextObject::Text::SetFontSize" -> 6; switchValue | switchValue == "TextObject::String" -> 7; switchValue | switchValue == "TiledSpriteObject::Opacity" || switchValue == "SetX" || switchValue == "SetY" -> 8; switchValue | switchValue == "RotateTowardAngle" -> 9; switchValue | switchValue == "SetAngle" -> 10; switchValue | switchValue == "AddForceTowardPosition" || switchValue == "RotateTowardPosition" -> 11; switchValue | switchValue == "AddForceAL" -> 12; switchValue | switchValue == "ClearForces" || switchValue == "Arreter" -> 13; switchValue | switchValue == "SetNumberVariable" -> 14; switchValue | switchValue == "SetBooleanVariable" -> 15; switchValue | switchValue == "SetStringVariable" -> 16; switchValue | switchValue == "PlaySound" -> 17; switchValue | switchValue == "SceneVariablePushNumber" || switchValue == "SceneVariableRemoveAt" || switchValue == "GlobalVariableRemoveAt" || switchValue == "GlobalVariablePushString" || switchValue == "PushStringToObjectVariable" || switchValue == "CopyVariableToArgument" || switchValue == "CopyVariableToArgument2" || switchValue == "CopyArgumentToVariable" || switchValue == "CopyArgumentToVariable2" || switchValue == "SetZOrder" || switchValue == "VariableRemoveChild" -> 18; switchValue | switchValue == "ResetTimer" -> 19; switchValue | switchValue == "RemoveTimer" -> 20; switchValue | switchValue == "ModVarGlobal" -> 21; switchValue | switchValue == "ModVarGlobalTxt" -> 22; switchValue | switchValue == "SetGlobalVariableAsBoolean" -> 23; switchValue | switchValue == "ResetObjectTimer" -> 24; switchValue | switchValue == "RemoveObjectTimer" -> 25; switchValue | switchValue == "SetReturnBoolean" -> 26; switchValue | switchValue == "SetReturnString" -> 27; switchValue | switchValue == "EnableEffect" || switchValue == "SetEffectStringParameter" -> 28; switchValue | switchValue == "SetSceneVariableAsBoolean" -> 29; switchValue | switchValue == "Create" -> 30; switchValue | switchValue == "ChangeWidth" || switchValue == "ChangeHeight" -> 31; switchValue | switchValue == "Delete" -> 32; switchValue | switchValue == "TopDownMovementBehavior::SimulateLeftKey" || switchValue == "TopDownMovementBehavior::SimulateRightKey" || switchValue == "TopDownMovementBehavior::SimulateUpKey" || switchValue == "TopDownMovementBehavior::SimulateDownKey" -> 33; switchValue | switchValue == "PlatformBehavior::SimulateRightKey" || switchValue == "PlatformBehavior::SimulateLeftKey" -> 34; switchValue | switchValue == "PlatformBehavior::MaxSpeed" -> 35; switchValue | switchValue == "PlatformBehavior::IgnoreDefaultControls" -> 36; switchValue | switchValue == "PlatformBehavior::ChangePlatformType" -> 37; switchValue | switchValue == "SetBooleanObjectVariable" || switchValue == "SetObjectVariableAsBoolean" -> 38; switchValue | switchValue == "SeparateFromObjects" -> 39; switchValue | switchValue == "SetStringObjectVariable" -> 40; switchValue | switchValue == "SetNumberObjectVariable" || switchValue == "ModVarObjet" -> 41; _ -> 42 }) :: Int
            when (switchStart_ <= 0) $ do
                hoisted_N102549 <- jpure ((jindex parameters (0)))
                hoisted_N102534 <- (GDExtensionExpressionFrame.target this (hoisted_N102549))
                hoisted_N102618 <- jpure ((jindex parameters (1)))
                hoisted_N102639 <- jpure ((jindex parameters (1)))
                hoisted_N102591 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (hoisted_N102618) (hoisted_N102639))
                hoisted_N102664 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                Control.Monad.void (GDInstructionOperands.setCardId this (hoisted_N102534) (javaToString (hoisted_N102591)) (hoisted_N102664))
                javaReturn (())
            when (switchStart_ <= 1) $ do
                hoisted_N102760 <- jpure ((jget (this).base.state))
                hoisted_N102794 <- jpure ((jindex parameters (0)))
                hoisted_N102779 <- (GDExtensionExpressionFrame.target this (hoisted_N102794))
                hoisted_N102832 <- jpure ((jindex parameters (2)))
                hoisted_N102817 <- (GDExtensionExpressionFrame.text this (hoisted_N102832))
                hoisted_N102897 <- jpure ((jindex parameters (3)))
                hoisted_N102883 <- (GDExtensionExpressionFrame.number this (hoisted_N102897))
                hoisted_N102935 <- jpure ((jindex parameters (4)))
                hoisted_N102920 <- (GDExtensionExpressionFrame.text this (hoisted_N102935))
                hoisted_N102958 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N103022 <- jpure ((jindex parameters (5)))
                hoisted_N103008 <- (GDExtensionExpressionFrame.number this (hoisted_N103022))
                hoisted_N103052 <- (GDExtensionExpressionFrame.truth this (jindex parameters (6)))
                Control.Monad.void (GDPositionTweens.startSize ((jget (hoisted_N102760).tweens)) (hoisted_N102779) (hoisted_N102817) (Data.List.isSuffixOf "WidthTween2" type_) (hoisted_N102883) (hoisted_N102920) (hoisted_N102958) (jd2l ((((1000 :: Double)) * hoisted_N103008))) (hoisted_N103052))
                javaReturn (())
            when (switchStart_ <= 2) $ do
                hoisted_N103154 <- jpure ((jindex parameters (0)))
                hoisted_N103130 <- (GDGameLayer.textStyle ((jio (GDExtensionExpressionFrame.target this (hoisted_N103154)))))
                hoisted_N103197 <- (GDExtensionExpressionFrame.text this (jindex parameters (1)))
                assignedValue <- (GDRichText.rgb (hoisted_N103197))
                jset (hoisted_N103130).color (assignedValue)
                javaReturn (())
            when (switchStart_ <= 3) $ do
                hoisted_N103301 <- jpure ((jindex parameters (0)))
                hoisted_N103277 <- (GDGameLayer.textStyle ((jio (GDExtensionExpressionFrame.target this (hoisted_N103301)))))
                hoisted_N103347 <- jpure ((jindex parameters (1)))
                jset (hoisted_N103277).shadow (((jtoObject ("yes") == jtoObject ((hoisted_N103347))) || (Prelude.map Data.Char.toLower (jindex parameters (1)) == "true")))
                javaReturn (())
            when (switchStart_ <= 4) $ do
                assignedValue <- (GDGameLayer.textStyle ((jio (GDExtensionExpressionFrame.target this (jindex parameters (0))))))
                jset outline (assignedValue)
                hoisted_N103539 <- (GDExtensionExpressionFrame.text this (jindex parameters (1)))
                assignedValue <- (GDRichText.rgb (hoisted_N103539))
                jset ((jget outline)).outline (assignedValue)
                hoisted_N103613 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                jset ((jget outline)).outlineWidth ((jd2i hoisted_N103613))
                javaReturn (())
            when (switchStart_ <= 5) $ do
                assignedValue <- (GDGameLayer.textStyle ((jio (GDExtensionExpressionFrame.target this (jindex parameters (0))))))
                jset shadow (assignedValue)
                hoisted_N103782 <- (GDExtensionExpressionFrame.text this (jindex parameters (1)))
                assignedValue <- (GDRichText.rgb (hoisted_N103782))
                jset ((jget shadow)).shadowColor (assignedValue)
                hoisted_N103856 <- (GDExtensionExpressionFrame.number this (jindex parameters (3)))
                jset ((jget shadow)).distance ((jd2i hoisted_N103856))
                assignedValue <- (GDExtensionExpressionFrame.number this (jindex parameters (4)))
                jset ((jget shadow)).direction (assignedValue)
                javaReturn (())
            when (switchStart_ <= 6) $ do
                hoisted_N104029 <- jpure ((jindex parameters (0)))
                hoisted_N104005 <- (GDGameLayer.textStyle ((jio (GDExtensionExpressionFrame.target this (hoisted_N104029)))))
                hoisted_N104081 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                jset (hoisted_N104005).size ((jmax (1) (jd2i hoisted_N104081)))
                javaReturn (())
            when (switchStart_ <= 7) $ do
                assignedValue <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                jset label (assignedValue)
                assignedValue <- (GDExtensionExpressionFrame.text this (jindex parameters (2)))
                jset content (assignedValue)
                hoisted_N104287 <- jpure ((jindex parameters (1)))
                Control.Monad.void (GDGameLayer.setText ((jget label)) (if (jtoObject ("+") == jtoObject ((hoisted_N104287))) then (jconcatStrings [((jio (GDGameLayer.text ((jget label))))), ((jget content))]) else (jget content)))
                javaReturn (())
            when (switchStart_ <= 8) $ do
                jset eventAction (jforceString ((if (type_ == "SetX") then "MettreX" else (if (type_ == "SetY") then "MettreY" else (if (type_ == "TiledSpriteObject::Opacity") then "Opacity" else type_)))))
                hoisted_N104564 <- (Arrays.copyOf (javaCast parameters :: JavaArray (JavaObject)) (jlength parameters))
                jset actionArgs ((javaCast hoisted_N104564 :: JavaArray (String)))
                when ((type_ == "SetX") || (type_ == "SetY")) $ do
                    hoisted_N104749 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                    jsetIndex ((jget actionArgs)) (2) (jforceString ((javaToString (hoisted_N104749))))
                assignedValue <- (GDInstruction.new_6 (jget (this).base.scene) (jget (this).base.game) (jnewArray (0) javaNull) (jget eventAction) False (jget actionArgs))
                jset action (assignedValue)
                Control.Monad.void (HashMap.putAll ((jget (javaCast ((jget action)) :: GDInstructionOperands.GDInstructionOperands).arguments)) (jget (this).base.arguments))
                Control.Monad.void (GDInstruction.execute_j0 ((jget action)))
                javaReturn (())
            when (switchStart_ <= 9) $ do
                assignedValue <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                jset turning (assignedValue)
                hoisted_N105095 <- jpure ((jindex parameters (1)))
                hoisted_N105081 <- (GDExtensionExpressionFrame.number this (hoisted_N105095))
                hoisted_N105122 <- (GDObject.angle_j0 ((jget ((jget turning)).gdObject)))
                jset difference ((jieeeRemainder (hoisted_N105081 - ((Prelude.fromIntegral hoisted_N105122))) (360.0)))
                hoisted_N105191 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                jset speedLimit ((Prelude.abs (hoisted_N105191)))
                jset maxTurn ((if ((jget speedLimit) == ((0 :: Double))) then (180 :: Double) else ((jget speedLimit) * (jio (GDUtil.timeDelta ((jget (this).base.util)))))))
                hoisted_N105342 <- jpure ((jget (this).base.state))
                Control.Monad.void (GDEventForces.rotate ((jget (hoisted_N105342).eventForces)) (jget turning) (jmax (Prelude.negate (jget maxTurn)) (jmin (jget maxTurn) (jget difference))))
                javaReturn (())
            when (switchStart_ <= 10) $ do
                assignedValue <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                jset rotated (assignedValue)
                hoisted_N105571 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                Control.Monad.void (GDObject.setAngle_j2 ((jget ((jget rotated)).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral (jroundd (hoisted_N105571)) :: Int16)) (jget rotated))
                javaReturn (())
            when (switchStart_ <= 11) $ do
                assignedValue <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                jset aimed (assignedValue)
                hoisted_N105741 <- jpure ((jindex parameters (1)))
                hoisted_N105727 <- (GDExtensionExpressionFrame.number this (hoisted_N105741))
                hoisted_N105768 <- (GDObject.centerX ((jget ((jget aimed)).gdObject)))
                jset dx ((hoisted_N105727 - ((Prelude.fromIntegral hoisted_N105768))))
                hoisted_N105831 <- jpure ((jindex parameters (2)))
                hoisted_N105817 <- (GDExtensionExpressionFrame.number this (hoisted_N105831))
                hoisted_N105858 <- (GDObject.centerY ((jget ((jget aimed)).gdObject)))
                jset dy ((hoisted_N105817 - ((Prelude.fromIntegral hoisted_N105858))))
                when (((jget dx) == ((0 :: Double))) && ((jget dy) == ((0 :: Double)))) $ do
                    javaReturn (())
                jset direction (((Prelude.atan2 ((jget dy)) ((jget dx))) * 180 / pi))
                if ("AddForceTowardPosition" == type_) then do
                    hoisted_N106608 <- jpure ((jget (this).base.state))
                    hoisted_N106646 <- (GDExtensionExpressionFrame.number this (jindex parameters (3)))
                    Control.Monad.void (GDEventForces.add ((jget (hoisted_N106608).eventForces)) (jget aimed) (jget direction) (hoisted_N106646))
                else do
                    hoisted_N106090 <- (GDObject.angle_j0 ((jget ((jget aimed)).gdObject)))
                    current <- jpure ((Prelude.fromIntegral hoisted_N106090))
                    hoisted_N106171 <- (GDExtensionExpressionFrame.number this (jindex parameters (3)))
                    speed <- jpure ((Prelude.abs (hoisted_N106171)))
                    limit <- jpure ((if (speed == ((0 :: Double))) then (180 :: Double) else (speed * (jio (GDUtil.timeDelta ((jget (this).base.util)))))))
                    turn <- jpure ((jieeeRemainder ((jget direction) - current) (360 :: Double)))
                    Control.Monad.void (GDObject.setAngle_j2 ((jget ((jget aimed)).gdObject)) (Prelude.fromIntegral (Prelude.fromIntegral (jroundd (current + (jmax (Prelude.negate limit) (jmin (limit) (turn))))) :: Int16)) (jget aimed))
                javaReturn (())
            when (switchStart_ <= 12) $ do
                hoisted_N106730 <- jpure ((jget (this).base.state))
                hoisted_N106764 <- jpure ((jindex parameters (0)))
                hoisted_N106749 <- (GDExtensionExpressionFrame.target this (hoisted_N106764))
                hoisted_N106801 <- jpure ((jindex parameters (1)))
                hoisted_N106787 <- (GDExtensionExpressionFrame.number this (hoisted_N106801))
                hoisted_N106824 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                Control.Monad.void (GDEventForces.add ((jget (hoisted_N106730).eventForces)) (hoisted_N106749) (hoisted_N106787) (hoisted_N106824))
                javaReturn (())
            when (switchStart_ <= 13) $ do
                hoisted_N106920 <- jpure ((jget (this).base.state))
                hoisted_N106939 <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                Control.Monad.void (GDEventForces.stop ((jget (hoisted_N106920).eventForces)) (hoisted_N106939))
                javaReturn (())
            when (switchStart_ <= 14) $ do
                (GDExtensionExpressionFrame.hasBehaviorField this (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N107072 <- (GDExtensionExpressionFrame.target this "Object")
                    hoisted_N107062 <- jpure ((jget (hoisted_N107072).gdObject))
                    hoisted_N107096 <- (GDExtensionExpressionFrame.fieldPath this (jindex parameters (0)))
                    Control.Monad.void (GDExtensionExpressionFrame.assign_j4 this (hoisted_N107062) (hoisted_N107096) (jindex parameters (1)) (jindex parameters (2)))
                    javaReturn (())
                Control.Monad.void (GDExtensionExpressionFrame.assign_j3 this (jindex parameters (0)) (jindex parameters (1)) (jindex parameters (2)))
                javaReturn (())
            when (switchStart_ <= 15) $ do
                (GDExtensionExpressionFrame.hasBehaviorField this (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N107371 <- (GDExtensionExpressionFrame.target this "Object")
                    hoisted_N107361 <- jpure ((jget (hoisted_N107371).gdObject))
                    hoisted_N107410 <- jpure ((jindex parameters (0)))
                    hoisted_N107395 <- (GDExtensionExpressionFrame.fieldPath this (hoisted_N107410))
                    hoisted_N107444 <- (GDExtensionExpressionFrame.truth this (jindex parameters (1)))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N107361) (hoisted_N107395) ((hoisted_N107444)))
                    javaReturn (())
                throwIO JavaBreak
            when (switchStart_ <= 16) $ do
                when ((Prelude.not (jio (GDExtensionExpressionFrame.hasBehaviorField this (jindex parameters (0))))) && (jtoObject ("=") == jtoObject ((jindex parameters (1))))) $ do
                    hoisted_N107635 <- jpure ((jget (this).base.scene))
                    hoisted_N107666 <- jpure ((jindex parameters (0)))
                    hoisted_N107651 <- (GDExtensionExpressionFrame.indexedPath this (hoisted_N107666))
                    hoisted_N107689 <- (GDExtensionExpressionFrame.text this (jindex parameters (2)))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N107635 (hoisted_N107651) (hoisted_N107689))
                    javaReturn (())
                (GDExtensionExpressionFrame.hasBehaviorField this (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N107820 <- jpure ((jindex parameters (1)))
                    prefix <- newIORef =<< jpure ((if (jtoObject ("+") == jtoObject ((hoisted_N107820))) then (javaToString (jio (GDExtensionExpressionFrame.behaviorField this (jindex parameters (0))))) else ""))
                    hoisted_N107963 <- (GDExtensionExpressionFrame.target this "Object")
                    hoisted_N107953 <- jpure ((jget (hoisted_N107963).gdObject))
                    hoisted_N108002 <- jpure ((jindex parameters (0)))
                    hoisted_N107987 <- (GDExtensionExpressionFrame.fieldPath this (hoisted_N108002))
                    hoisted_N108041 <- (GDExtensionExpressionFrame.text this (jindex parameters (2)))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N107953) (hoisted_N107987) (jconcatStrings [((jget prefix)), (hoisted_N108041)]))
                    javaReturn (())
                throwIO JavaBreak
            when (switchStart_ <= 17) $ do
                Control.Monad.void (GDGlobals.playExtensionSound_j1 ((jget (this).base.game)) (jindex parameters (1)))
                javaReturn (())
            when (switchStart_ <= 18) $ do
                jset operation (jforceString ((if ("CopyArgumentToVariable" == type_) then "CopyArgumentToVariable2" else type_)))
                jset copyOut (((type_ == "CopyVariableToArgument") || (type_ == "CopyVariableToArgument2")))
                jset operands ((if (jget copyOut) then (jarrayFromList [(jindex parameters (0)), (jio (GDExtensionExpressionFrame.indexedPath this (jindex parameters (1))))]) else parameters))
                assignedValue <- (GDInstruction.new_6 (jget (this).base.scene) (jget (this).base.game) (jnewArray (0) javaNull) (jget operation) False (jget operands))
                jset instruction (assignedValue)
                Control.Monad.void (HashMap.putAll ((jget (javaCast ((jget instruction)) :: GDInstructionOperands.GDInstructionOperands).arguments)) (jget (this).base.arguments))
                Control.Monad.void (GDInstruction.execute_j0 ((jget instruction)))
                javaReturn (())
            when (switchStart_ <= 19) $ do
                hoisted_N108823 <- (GDExtensionExpressionFrame.text this (jindex parameters (1)))
                Control.Monad.void (GDInstructionState.resetTimer ((jget (this).base.state)) (hoisted_N108823))
                javaReturn (())
            when (switchStart_ <= 20) $ do
                hoisted_N108913 <- (GDExtensionExpressionFrame.text this (jindex parameters (1)))
                Control.Monad.void (GDInstructionState.removeTimer ((jget (this).base.state)) (hoisted_N108913))
                javaReturn (())
            when (switchStart_ <= 21) $ do
                hoisted_N108991 <- jpure ((jget (this).base.game))
                hoisted_N109007 <- (GDExtensionExpressionFrame.indexedPath this (jindex parameters (0)))
                Control.Monad.void (GDExtensionExpressionFrame.assign_j4 this hoisted_N108991 (hoisted_N109007) (jindex parameters (1)) (jindex parameters (2)))
                javaReturn (())
            when (switchStart_ <= 22) $ do
                do
                    path <- (GDExtensionExpressionFrame.indexedPath this (jindex parameters (0)))
                    hoisted_N109232 <- jpure ((jindex parameters (1)))
                    before <- jpure ((if ((jtoObject ("+") == jtoObject ((hoisted_N109232))) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget (this).base.game) path))) then (jio (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.game) path))))) else ""))
                    hoisted_N109426 <- jpure ((jget (this).base.game))
                    hoisted_N109468 <- (GDExtensionExpressionFrame.text this (jindex parameters (2)))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N109426 path (jconcatStrings [(before), (hoisted_N109468)]))
                    javaReturn (())
            when (switchStart_ <= 23) $ do
                hoisted_N109561 <- jpure ((jget (this).base.game))
                hoisted_N109592 <- jpure ((jindex parameters (0)))
                hoisted_N109577 <- (GDExtensionExpressionFrame.indexedPath this (hoisted_N109592))
                hoisted_N109626 <- (GDExtensionExpressionFrame.truth this (jindex parameters (1)))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N109561 (hoisted_N109577) ((hoisted_N109626)))
                javaReturn (())
            when (switchStart_ <= 24) $ do
                hoisted_N109730 <- jpure ((jindex parameters (0)))
                hoisted_N109715 <- (GDExtensionExpressionFrame.target this (hoisted_N109730))
                hoisted_N109753 <- (GDExtensionExpressionFrame.text this (jindex parameters (1)))
                Control.Monad.void (GDInstructionState.resetObjectTimer ((jget (this).base.state)) (hoisted_N109715) (hoisted_N109753))
                javaReturn (())
            when (switchStart_ <= 25) $ do
                hoisted_N109858 <- jpure ((jindex parameters (0)))
                hoisted_N109843 <- (GDExtensionExpressionFrame.target this (hoisted_N109858))
                hoisted_N109881 <- (GDExtensionExpressionFrame.text this (jindex parameters (1)))
                Control.Monad.void (GDInstructionState.removeObjectTimer ((jget (this).base.state)) (hoisted_N109843) (hoisted_N109881))
                javaReturn (())
            when (switchStart_ <= 26) $ do
                hoisted_N109978 <- (GDExtensionExpressionFrame.truth this (jindex parameters (0)))
                jset (this).returned (jtoObject (((hoisted_N109978))))
                jset (this).hasReturn (True)
                javaReturn (())
            when (switchStart_ <= 27) $ do
                assignedValue <- (GDExtensionExpressionFrame.text this (jindex parameters (0)))
                jset (this).returned (jtoObject (assignedValue))
                jset (this).hasReturn (True)
                javaReturn (())
            when (switchStart_ <= 28) $ do
                assignedValue <- (GDInstruction.new_6 (jget (this).base.scene) (jget (this).base.game) (jnewArray (0) javaNull) type_ False parameters)
                jset effect (assignedValue)
                Control.Monad.void (HashMap.putAll ((jget (javaCast ((jget effect)) :: GDInstructionOperands.GDInstructionOperands).arguments)) (jget (this).base.arguments))
                Control.Monad.void (GDInstruction.execute_j0 ((jget effect)))
                javaReturn (())
            when (switchStart_ <= 29) $ do
                hoisted_N110431 <- jpure ((jget (this).base.scene))
                hoisted_N110462 <- jpure ((jindex parameters (0)))
                hoisted_N110447 <- (GDExtensionExpressionFrame.indexedPath this (hoisted_N110462))
                hoisted_N110496 <- (GDExtensionExpressionFrame.truth this (jindex parameters (1)))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N110431 (hoisted_N110447) ((hoisted_N110496)))
                javaReturn (())
            when (switchStart_ <= 30) $ do
                jset name (jforceString ((jindex parameters (1))))
                (HashMap.containsKey ((jget (this).factories)) (jget name)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("No creation binding for "), ((jget name))])))
                hoisted_N110709 <- (HashMap.get ((jget (this).factories)) (jget name))
                hoisted_N110754 <- jpure ((jget (this).base.state))
                hoisted_N110788 <- jpure ((jindex parameters (2)))
                hoisted_N110774 <- (GDExtensionExpressionFrame.number this (hoisted_N110788))
                hoisted_N110834 <- jpure ((jindex parameters (3)))
                hoisted_N110820 <- (GDExtensionExpressionFrame.number this (hoisted_N110834))
                hoisted_N110862 <- (GDExtensionExpressionFrame.text this (jindex parameters (4)))
                assignedValue <- (GDExtensionObjectList.create (((javaCast hoisted_N110709 :: GDExtensionObjectList.GDExtensionObjectList))) hoisted_N110754 (jd2i hoisted_N110774) (jd2i hoisted_N110820) (hoisted_N110862))
                jset created (assignedValue)
                Control.Monad.void (ArrayList.add ((jio (GDExtensionExpressionFrame.layers this (jget name)))) (jget created))
                Control.Monad.void (GDExtensionExpressionFrame.select this (jget name) (jget created))
                javaReturn (())
            when (switchStart_ <= 31) $ do
                assignedValue <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                jset target (assignedValue)
                hoisted_N111093 <- (GDExtensionExpressionFrame.number this (jindex parameters (2)))
                jset size ((jd2i hoisted_N111093))
                when (Prelude.not (jtoObject ("=") == jtoObject ((jindex parameters (1))))) $ do
                    javaThrow ((JavaException "UnsupportedOperationException" (jconcatStrings [(type_), (" "), ((jindex parameters (1)))])))
                Control.Monad.void (GDObject.updateSize ((jget ((jget target)).gdObject)) (if (type_ == "ChangeWidth") then (jget size) else (jget ((jget ((jget target)).gdObject)).width)) (if (type_ == "ChangeHeight") then (jget size) else (jget ((jget ((jget target)).gdObject)).height)))
                Control.Monad.void (GDGameLayer.updateSize ((jget target)))
                javaReturn (())
            when (switchStart_ <= 32) $ do
                (GDExtensionExpressionFrame.layers this (jindex parameters (0))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \anyType -> javaIteration (pure ()) $ do
                    (GDGameLayer.isDestroyed ((jget anyType))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        Control.Monad.void (GDGameLayer.setDestroyed ((jget anyType)) True)
                Control.Monad.void (ArrayList.clear ((jio (GDExtensionExpressionFrame.layers this (jindex parameters (0))))))
                when ((jtoObject ("Object") == jtoObject ((jindex parameters (0)))) && (jio (HashMap.containsKey ((jget (this).base.arguments)) "Behavior"))) $ do
                    jset (this).receiverDeleted (True)
                Control.Monad.void (HashMap.remove ((jget (this).base.arguments)) (jindex parameters (0)))
                javaReturn (())
            when (switchStart_ <= 33) $ do
                hoisted_N111943 <- jpure ((jget (this).base.state))
                hoisted_N111977 <- jpure ((jindex parameters (0)))
                hoisted_N111962 <- (GDExtensionExpressionFrame.target this (hoisted_N111977))
                Control.Monad.void (GDTopDownMotion.control ((jget (hoisted_N111943).topDown)) (hoisted_N111962) (Prelude.take (((jint ((Prelude.length type_) - 3))) - ((jint ((jstringIndexOf type_ "::Simulate" 0) + 10)))) (Prelude.drop ((jint ((jstringIndexOf type_ "::Simulate" 0) + 10))) type_)))
                javaReturn (())
            when (switchStart_ <= 34) $ do
                hoisted_N112151 <- jpure ((jget (this).base.state))
                hoisted_N112185 <- jpure ((jindex parameters (0)))
                hoisted_N112170 <- (GDExtensionExpressionFrame.target this (hoisted_N112185))
                Control.Monad.void (GDPlatformMotion.control ((jget (hoisted_N112151).platforms)) (hoisted_N112170) (if (Data.List.isSuffixOf "RightKey" type_) then "Right" else "Left"))
                javaReturn (())
            when (switchStart_ <= 35) $ do
                hoisted_N112298 <- jpure ((jget (this).base.state))
                hoisted_N112332 <- jpure ((jindex parameters (0)))
                hoisted_N112317 <- (GDExtensionExpressionFrame.target this (hoisted_N112332))
                hoisted_N112355 <- (GDExtensionExpressionFrame.number this (jindex parameters (3)))
                Control.Monad.void (GDPlatformMotion.setMaximumSpeed ((jget (hoisted_N112298).platforms)) (hoisted_N112317) (hoisted_N112355))
                javaReturn (())
            when (switchStart_ <= 36) $ do
                hoisted_N112436 <- jpure ((jget (this).base.state))
                hoisted_N112470 <- jpure ((jindex parameters (0)))
                hoisted_N112455 <- (GDExtensionExpressionFrame.target this (hoisted_N112470))
                hoisted_N112493 <- (GDExtensionExpressionFrame.truth this (jindex parameters (2)))
                Control.Monad.void (GDPlatformMotion.ignoreControls ((jget (hoisted_N112436).platforms)) (hoisted_N112455) (hoisted_N112493))
                javaReturn (())
            when (switchStart_ <= 37) $ do
                hoisted_N112574 <- jpure ((jget (this).base.state))
                hoisted_N112608 <- jpure ((jindex parameters (0)))
                hoisted_N112593 <- (GDExtensionExpressionFrame.target this (hoisted_N112608))
                hoisted_N112647 <- (GDExtensionExpressionFrame.text this (jindex parameters (2)))
                Control.Monad.void (GDPlatformMotion.jumpThrough ((jget (hoisted_N112574).platforms)) (hoisted_N112593) ("Jumpthru" == (hoisted_N112647)))
                javaReturn (())
            when (switchStart_ <= 38) $ do
                hoisted_N112779 <- jpure ((jindex parameters (0)))
                hoisted_N112764 <- (GDExtensionExpressionFrame.target this (hoisted_N112779))
                hoisted_N112754 <- jpure ((jget (hoisted_N112764).gdObject))
                hoisted_N112803 <- jpure ((jindex parameters (1)))
                hoisted_N112835 <- (GDExtensionExpressionFrame.truth this (jindex parameters (2)))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N112754) (hoisted_N112803) ((hoisted_N112835)))
                javaReturn (())
            when (switchStart_ <= 39) $ do
                (GDExtensionExpressionFrame.layers this (jindex parameters (1))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \other -> javaIteration (pure ()) $ do
                    hoisted_N112920 <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                    Control.Monad.void (GDExtensionExpressionFrame.separate this (hoisted_N112920) (jget other))
                javaReturn (())
            when (switchStart_ <= 40) $ do
                assignedValue <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                jset ownerLayer (assignedValue)
                assignedValue <- (GDExtensionExpressionFrame.indexedPath this (jindex parameters (1)))
                jset fieldName (assignedValue)
                hoisted_N113195 <- jpure ((jindex parameters (2)))
                jset prefix (jforceString ((if ((jtoObject ("+") == jtoObject ((hoisted_N113195))) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget ((jget ownerLayer)).gdObject) (jget fieldName)))) then (javaToString (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget ((jget ownerLayer)).gdObject) (jget fieldName)))) else "")))
                hoisted_N113394 <- jpure ((jget ((jget ownerLayer)).gdObject))
                hoisted_N113441 <- (GDExtensionExpressionFrame.text this (jindex parameters (3)))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N113394) (jget fieldName) (jconcatStrings [((jget prefix)), (hoisted_N113441)]))
                javaReturn (())
            when (switchStart_ <= 41) $ do
                hoisted_N113545 <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                Control.Monad.void (GDExtensionExpressionFrame.assign_j4 this (jget (hoisted_N113545).gdObject) (jindex parameters (1)) (jindex parameters (2)) (jindex parameters (3)))
                javaReturn (())
            when (switchStart_ <= 42) $ do
                throwIO JavaBreak
        when (Data.List.isPrefixOf "PrimitiveDrawing::" type_) $ do
            Control.Monad.void (GDExtensionExpressionFrame.draw this (Prelude.drop (Prelude.length "PrimitiveDrawing::") type_) parameters)
            javaReturn (())
        when ((((type_ == "Montre") || (type_ == "Cache")) || (type_ == "Show")) || (type_ == "Hide")) $ do
            hoisted_N113941 <- jpure ((jindex parameters (0)))
            hoisted_N113926 <- (GDExtensionExpressionFrame.target this (hoisted_N113941))
            Control.Monad.void (GDGameLayer.setVisible hoisted_N113926 ((type_ == "Montre") || (type_ == "Show")))
            javaReturn (())
        separator <- jpure ((jstringLastIndexOf type_ "::"))
        when (separator > 0) $ do
            member <- jpure ((Prelude.drop (jint (separator + 2)) type_))
            when ((Data.List.isPrefixOf "SetProperty" member) && ((jlength parameters) == 3)) $ do
                hoisted_N114309 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (jindex parameters (1)) (jindex parameters (1)))
                behavior <- jpure ((javaToString (hoisted_N114309)))
                path <- (GDExtensionExpressionFrame.propertyPath this behavior (Prelude.drop (Prelude.length "SetProperty") member))
                hoisted_N114550 <- jpure ((jindex parameters (0)))
                hoisted_N114535 <- (GDExtensionExpressionFrame.target this (hoisted_N114550))
                hoisted_N114525 <- jpure ((jget (hoisted_N114535).gdObject))
                hoisted_N114595 <- (GDExtensionExpressionFrame.truth this (jindex parameters (2)))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N114525) path ((hoisted_N114595)))
                javaReturn (())
            when ((Data.List.isPrefixOf "SetProperty" member) && ((jlength parameters) == 4)) $ do
                hoisted_N114750 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (jindex parameters (1)) (jindex parameters (1)))
                behavior <- jpure ((javaToString (hoisted_N114750)))
                path <- (GDExtensionExpressionFrame.propertyPath this behavior (Prelude.drop (Prelude.length "SetProperty") member))
                hoisted_N114966 <- (GDExtensionExpressionFrame.target this (jindex parameters (0)))
                owner <- jpure ((jget (hoisted_N114966).gdObject))
                if (javaInstanceOf (jio (GDInstructionVariables.get ((jget (this).base.variables)) owner path)) "String") then do
                    hoisted_N115227 <- (GDExtensionExpressionFrame.text this (jindex parameters (3)))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path (hoisted_N115227))
                else do
                    Control.Monad.void (GDExtensionExpressionFrame.assign_j4 this owner path (jindex parameters (2)) (jindex parameters (3)))
                javaReturn (())
            when (((jlength parameters) >= 4) && ((jindex parameters (2)) == "=")) $ do
                node <- (GDGlobals.extensionNode ((jget (this).base.game)) (jconcatStrings [((jstringReplace type_ "::" "__")), ("GDNode")]) (jget (this).registry))
                hoisted_N115530 <- jpure ((jindex parameters (0)))
                hoisted_N115515 <- (GDExtensionExpressionFrame.target this (hoisted_N115530))
                hoisted_N115553 <- jpure ((jindex parameters (1)))
                hoisted_N115593 <- (GDExtensionExpressionFrame.number this (jindex parameters (3)))
                objects <- jpure ((jarrayFromList [(jtoObject this), (jtoObject hoisted_N115515), (jtoObject hoisted_N115553), (jtoObject (Prelude.realToFrac (hoisted_N115593) :: Double))]))
                Control.Monad.void (GDNode.processExtensionParams node objects (jnewArray (4) 0 :: JavaArray (Int)) (jnewArray (4) 0 :: JavaArray (Int64)) (jnewArray (4) 0.0 :: JavaArray (Float)))
                javaReturn (())
        when (Data.List.isPrefixOf (jconcatStrings [((jget (this).extension)), ("::")]) type_) $ do
            Control.Monad.void (GDExtensionExpressionFrame.dispatch this type_ parameters)
            javaReturn (())
        javaThrow ((JavaException "UnsupportedOperationException" (jconcatStrings [("Extension action "), (type_)])))
    pure ()


-- throws Exception
setResult :: (JavaObjectClass this_) => this_ -> String -> IO (())
setResult object_ a1 = jmethod object_ "setResult" (\() -> (setResult_impl (javaCast object_ :: GDExtensionExpressionFrame))) () a1

setResult_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setResult_super object_ a1 = (setResult_impl (javaCast object_ :: GDExtensionExpressionFrame)) a1

setResult_impl :: GDExtensionExpressionFrame -> String -> IO (())
setResult_impl this !expression = do
        assignedValue <- (GDExtensionExpressionFrame.number this expression)
        jset (this).result (assignedValue)
        pure ()


