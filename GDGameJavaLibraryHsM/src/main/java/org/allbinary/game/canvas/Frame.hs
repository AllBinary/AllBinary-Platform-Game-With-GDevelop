{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module Frame (module Frame, module GDInstructionOperands) where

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
import qualified GDObject -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified GDUtil -- same package or java.lang
import qualified GDEventForces -- same package or java.lang
import qualified GDPositionTweens -- same package or java.lang
import qualified GDTopDownMotion -- same package or java.lang
import qualified GDPlatformMotion -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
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

data Frame = Frame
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

instance JavaNull Frame where
    javaNull = javaNullRecord "Frame"

instance JavaEquals Frame where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Frame where
    (==) = jrecordEquals

instance JavaObjectClass Frame where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.Frame"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDInstructionOperands.GDInstructionOperands) a => JavaFieldOf.JFieldOf n Frame a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "groups" Frame a where
    jfieldOf object = object.groups

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "factories" Frame a where
    jfieldOf object = object.factories

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "iterationCount" Frame a where
    jfieldOf object = object.iterationCount

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "result" Frame a where
    jfieldOf object = object.result

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "returned" Frame a where
    jfieldOf object = object.returned

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "hasReturn" Frame a where
    jfieldOf object = object.hasReturn

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "receiverDeleted" Frame a where
    jfieldOf object = object.receiverDeleted

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "registry" Frame a where
    jfieldOf object = object.registry

instance (a ~ (String)) => JavaFieldOf.JFieldOf "extension" Frame a where
    jfieldOf object = object.extension

instance (a ~ (String)) => JavaFieldOf.JFieldOf "behaviorType" Frame a where
    jfieldOf object = object.behaviorType

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "opacity" Frame a where
    jfieldOf object = object.opacity

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outlineOpacity" Frame a where
    jfieldOf object = object.outlineOpacity

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "outlineWidth" Frame a where
    jfieldOf object = object.outlineWidth

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fillColor" Frame a where
    jfieldOf object = object.fillColor

instance (a ~ (String)) => JavaFieldOf.JFieldOf "outlineColor" Frame a where
    jfieldOf object = object.outlineColor

newRecord_ :: IO Frame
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
    let this = Frame header_ base groups factories iterationCount result returned hasReturn receiverDeleted registry extension behaviorType opacity outlineOpacity outlineWidth fillColor outlineColor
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

initFields_ :: Frame -> IO ()
initFields_ this = do
    jset this.groups =<< (HashMap.new_)
    jset this.factories =<< (HashMap.new_)
    jset this.returned (0)
    jset this.extension ("")
    jset this.behaviorType ("")
    jset this.opacity (255)
    jset this.outlineOpacity (255)
    jset this.fillColor ("255;255;255")
    jset this.outlineColor ("0;0;0")
    pure ()


canContinue :: (JavaObjectClass this_) => this_ -> IO (Bool)
canContinue object_ = jmethod object_ "canContinue" (\() -> (canContinue_impl (javaCast object_ :: Frame))) ()

canContinue_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
canContinue_super object_ = (canContinue_impl (javaCast object_ :: Frame))

canContinue_impl :: Frame -> IO (Bool)
canContinue_impl this = do
        when ((jpreIncrement (this).iterationCount (jint . (+ 1))) > 1000000) $ do
            javaThrow ((JavaException "IllegalStateException" "Extension loop did not finish"))
        jpure (True)


-- throws Exception
repetitions :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
repetitions object_ a1 = jmethod object_ "repetitions" (\() -> (repetitions_impl (javaCast object_ :: Frame))) () a1

repetitions_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
repetitions_super object_ a1 = (repetitions_impl (javaCast object_ :: Frame)) a1

repetitions_impl :: Frame -> String -> IO (Int)
repetitions_impl this !expression = do
        hoisted_N66169 <- (Frame.number this expression)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmax (0) (jd2i hoisted_N66169))) :: Int32) :: Int))


-- throws Exception
indexedPath :: (JavaObjectClass this_) => this_ -> String -> IO (String)
indexedPath object_ a1 = jmethod object_ "indexedPath" (\() -> (indexedPath_impl (javaCast object_ :: Frame))) () a1

indexedPath_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
indexedPath_super object_ a1 = (indexedPath_impl (javaCast object_ :: Frame)) a1

indexedPath_impl :: Frame -> String -> IO (String)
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
                hoisted_N66877 <- (StringBuilder.append result '.')
                hoisted_N66902 <- (Frame.text this key)
                Control.Monad.void (StringBuilder.append hoisted_N66877 (hoisted_N66902))
            else if (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) key)) "String") then do
                hoisted_N66801 <- (StringBuilder.append result '.')
                hoisted_N66826 <- (HashMap.get ((jget (this).base.arguments)) key)
                Control.Monad.void (StringBuilder.append hoisted_N66801 (hoisted_N66826))
            else do
                hoisted_N66726 <- (StringBuilder.append result '.')
                hoisted_N66754 <- (Frame.number this key)
                Control.Monad.void (StringBuilder.append hoisted_N66726 (jd2i hoisted_N66754))
            jset start ((jstringIndexOf path '[' (jint (end + 1))))
            Control.Monad.void (jarrayToList (path) >>= \appendChars_ -> StringBuilder.append result (Prelude.take ((if ((jget start) < 0) then (Prelude.length path) else (jget start))) (Prelude.drop ((jint (end + 1))) appendChars_)))
        (StringBuilder.toString result)

new_3 :: (JavaObjectClass o3) => GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> o3 -> IO Frame
new_3 scene game registryObject_ = do
    this <- newRecord_
    init_3 this scene game registryObject_
    pure this

init_3 :: (JavaObjectClass o3) => Frame -> GDSceneGlobals.GDSceneGlobals -> GDGlobals.GDGlobals -> o3 -> IO ()
init_3 this scene game registryObject_ = do
        let registry = jtoObject registryObject_
        GDInstructionOperands.init_2 this.base (scene) (game)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).registry (registry)
        pure ()


bind :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> String -> o2 -> IO (())
bind object_ a1 a2 = jmethod object_ "bind" (\() -> (bind_impl (javaCast object_ :: Frame))) () a1 (jtoObject a2)

bind_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> String -> o2 -> IO (())
bind_super object_ a1 a2 = (bind_impl (javaCast object_ :: Frame)) a1 (jtoObject a2)

bind_impl :: Frame -> String -> JavaObject -> IO (())
bind_impl this !name valueObject_ = do
    let value = jtoObject valueObject_
    javaCatchReturn $ do
        layers <- (ArrayList.new_)
        when (javaInstanceOf value "GDExtensionObjectList") $ do
            factory <- jpure ((javaCast value :: GDExtensionObjectList.GDExtensionObjectList))
            Control.Monad.void (HashMap.put ((jget (this).factories)) name factory)
            Control.Monad.void (Frame.bind this name (jget (factory).instances))
            javaReturn (())
        if (javaInstanceOf value "BasicArrayList") then do
            group <- jpure ((javaCast value :: BasicArrayList.BasicArrayList))
            forM_ [0 .. (jio (BasicArrayList.size group)) - 1] $ \i -> javaIteration (pure ()) $ do
                hoisted_N68106 <- (BasicArrayList.get group i)
                Control.Monad.void (ArrayList.add layers (javaCast hoisted_N68106 :: GDGameLayer.GDGameLayer))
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
            hoisted_N68316 <- (ArrayList.get layers 0)
            Control.Monad.void (Frame.select this name (hoisted_N68316))
    pure ()


layers :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
layers object_ a1 = jmethod object_ "layers" (\() -> (layers_impl (javaCast object_ :: Frame))) () a1

layers_super :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
layers_super object_ a1 = (layers_impl (javaCast object_ :: Frame)) a1

layers_impl :: Frame -> String -> IO (ArrayList.ArrayList)
layers_impl this !name = do
        (HashMap.containsKey ((jget (this).groups)) name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("No object argument "), (name)])))
        (HashMap.get ((jget (this).groups)) name)


snapshot :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
snapshot object_ a1 = jmethod object_ "snapshot" (\() -> (snapshot_impl (javaCast object_ :: Frame))) () a1

snapshot_super :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
snapshot_super object_ a1 = (snapshot_impl (javaCast object_ :: Frame)) a1

snapshot_impl :: Frame -> String -> IO (ArrayList.ArrayList)
snapshot_impl this !name = do
        hoisted_N68616 <- (Frame.layers this name)
        (ArrayList.new_1 (hoisted_N68616))


select :: (JavaObjectClass this_) => this_ -> String -> GDGameLayer.GDGameLayer -> IO (())
select object_ a1 a2 = jmethod object_ "select" (\() -> (select_impl (javaCast object_ :: Frame))) () a1 a2

select_super :: (JavaObjectClass this_) => this_ -> String -> GDGameLayer.GDGameLayer -> IO (())
select_super object_ a1 a2 = (select_impl (javaCast object_ :: Frame)) a1 a2

select_impl :: Frame -> String -> GDGameLayer.GDGameLayer -> IO (())
select_impl this !name layer = do
        Control.Monad.void (HashMap.put ((jget (this).base.arguments)) name layer)
        pure ()


-- throws Exception
collect :: (JavaObjectClass this_) => this_ -> String -> ArrayList.ArrayList -> IO (())
collect object_ a1 a2 = jmethod object_ "collect" (\() -> (collect_impl (javaCast object_ :: Frame))) () a1 a2

collect_super :: (JavaObjectClass this_) => this_ -> String -> ArrayList.ArrayList -> IO (())
collect_super object_ a1 a2 = (collect_impl (javaCast object_ :: Frame)) a1 a2

collect_impl :: Frame -> String -> ArrayList.ArrayList -> IO (())
collect_impl this !name list = do
        (HashMap.containsKey ((jget (this).groups)) name) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            Control.Monad.void (ArrayList.clear list)
            when (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) name)) "GDGameLayer") $ do
                hoisted_N69003 <- (HashMap.get ((jget (this).base.arguments)) name)
                Control.Monad.void (ArrayList.add list (javaCast hoisted_N69003 :: GDGameLayer.GDGameLayer))
        else do
            Control.Monad.void (GDInstructionOperands.collect_super this.base name list)
        pure ()


-- throws Exception
countInstances :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Int)
countInstances object_ a1 a2 = jmethod object_ "countInstances" (\() -> (countInstances_impl (javaCast object_ :: Frame))) () a1 a2

countInstances_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> IO (Int)
countInstances_super object_ a1 a2 = (countInstances_impl (javaCast object_ :: Frame)) a1 a2

countInstances_impl :: Frame -> String -> Bool -> IO (Int)
countInstances_impl this !name !picked = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).groups)) name) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn =<< (ArrayList.size ((jio (HashMap.get ((jget (this).groups)) name))))
        (GDInstructionOperands.countInstances_super this.base name picked)


-- throws Exception
childKeys :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
childKeys object_ a1 = jmethod object_ "childKeys" (\() -> (childKeys_impl (javaCast object_ :: Frame))) () a1

childKeys_super :: (JavaObjectClass this_) => this_ -> String -> IO (ArrayList.ArrayList)
childKeys_super object_ a1 = (childKeys_impl (javaCast object_ :: Frame)) a1

childKeys_impl :: Frame -> String -> IO (ArrayList.ArrayList)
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
bindChild object_ a1 a2 a3 a4 = jmethod object_ "bindChild" (\() -> (bindChild_impl (javaCast object_ :: Frame))) () a1 a2 a3 a4

bindChild_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> IO (())
bindChild_super object_ a1 a2 a3 a4 = (bindChild_impl (javaCast object_ :: Frame)) a1 a2 a3 a4

bindChild_impl :: Frame -> String -> String -> String -> String -> IO (())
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
animateClones object_ = jmethod object_ "animateClones" (\() -> (animateClones_impl (javaCast object_ :: Frame))) ()

animateClones_super :: (JavaObjectClass this_) => this_ -> IO (())
animateClones_super object_ = (animateClones_impl (javaCast object_ :: Frame))

animateClones_impl :: Frame -> IO (())
animateClones_impl this = do
    javaCatchReturn $ do
        source <- (Frame.target this "Object")
        (GDGameLayer.isDestroyed source) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (())
        shadows <- newIORef =<< (fmap (\value_ -> javaCast value_ :: GDShadowClones.GDShadowClones) (HashMap.get ((jget ((jget (this).base.state)).shadows)) source))
        readIORef shadows >>= \javaGuardValue_ -> when (javaGuardValue_ == javaNull) $ do
            assignedValue <- (GDShadowClones.new_1 source)
            jset shadows (assignedValue)
            Control.Monad.void (HashMap.put ((jget ((jget (this).base.state)).shadows)) source (jget shadows))
        hoisted_N70730 <- jpure ((jget (this).base.state))
        hoisted_N70741 <- (HashMap.get ((jget (this).factories)) "Clone")
        hoisted_N70770 <- (Frame.number this "ClonesCount")
        hoisted_N70796 <- (Frame.number this "FramesGap")
        hoisted_N70821 <- (Frame.number this "OpacityStart")
        hoisted_N70844 <- (Frame.number this "OpacityEnd")
        hoisted_N70867 <- (Frame.number this "ScaleEnd")
        hoisted_N70913 <- (Frame.behaviorField this "MatchScaleX")
        hoisted_N70888 <- (equals True (hoisted_N70913))
        hoisted_N70958 <- (Frame.behaviorField this "MatchScaleY")
        hoisted_N70933 <- (equals True (hoisted_N70958))
        hoisted_N71003 <- (Frame.behaviorField this "MatchAngle")
        hoisted_N70978 <- (equals True (hoisted_N71003))
        hoisted_N71048 <- (Frame.behaviorField this "MatchAnimation")
        hoisted_N71023 <- (equals True (hoisted_N71048))
        hoisted_N71093 <- (Frame.behaviorField this "MatchAnimationFrame")
        hoisted_N71068 <- (equals True (hoisted_N71093))
        hoisted_N71138 <- (Frame.behaviorField this "MatchHorizontalFlip")
        hoisted_N71113 <- (equals True (hoisted_N71138))
        hoisted_N71183 <- (Frame.behaviorField this "MatchVerticalFlip")
        hoisted_N71158 <- (equals True (hoisted_N71183))
        Control.Monad.void (GDShadowClones.animate ((jget shadows)) hoisted_N70730 (hoisted_N70741) (jd2i hoisted_N70770) (jd2i hoisted_N70796) (hoisted_N70821) (hoisted_N70844) (hoisted_N70867) (hoisted_N70888) (hoisted_N70933) (hoisted_N70978) (hoisted_N71023) (hoisted_N71068) (hoisted_N71113) (hoisted_N71158))
    pure ()


-- throws Exception
snapPointyGrid :: (JavaObjectClass this_) => this_ -> IO (())
snapPointyGrid object_ = jmethod object_ "snapPointyGrid" (\() -> (snapPointyGrid_impl (javaCast object_ :: Frame))) ()

snapPointyGrid_super :: (JavaObjectClass this_) => this_ -> IO (())
snapPointyGrid_super object_ = (snapPointyGrid_impl (javaCast object_ :: Frame))

snapPointyGrid_impl :: Frame -> IO (())
snapPointyGrid_impl this = do
    javaCatchReturn $ do
        width <- (Frame.number this "CellWidth")
        height <- (Frame.number this "CellHeight")
        when ((width <= 0.0) || (height <= 0.0)) $ do
            javaReturn (())
        offsetX <- (Frame.number this "OffsetX")
        offsetY <- (Frame.number this "OffsetY")
        (Frame.layers this "Object") >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \layer -> javaIteration (pure ()) $ do
            hoisted_N71528 <- (GDObject.y ((jget ((jget layer)).gdObject)))
            z <- jpure ((((((Prelude.fromIntegral hoisted_N71528) - offsetY)) * 4.0) / ((3.0 * height))))
            hoisted_N71638 <- (GDObject.x ((jget ((jget layer)).gdObject)))
            x <- jpure ((((((Prelude.fromIntegral hoisted_N71638) - offsetX)) / width) - (0.5 * z)))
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
            px <- jpure ((Prelude.fromInteger (jnumericInteger (jroundd (((((jget column) + ((jget row) * 0.5))) * width) + offsetX)))))
            py <- jpure ((Prelude.fromInteger (jnumericInteger (jroundd ((((jget row) * 0.75) * height) + offsetY)))))
            hoisted_N72590 <- (GDGameLayer.getZP ((jget layer)))
            Control.Monad.void (GDGameLayer.setPosition ((jget layer)) px py (hoisted_N72590))
            Control.Monad.void (GDGameLayer.updateGDObject ((jget layer)) (0 :: Int64))
    pure ()


setNoiseFrequency :: (JavaObjectClass this_) => this_ -> IO (())
setNoiseFrequency object_ = jmethod object_ "setNoiseFrequency" (\() -> (setNoiseFrequency_impl (javaCast object_ :: Frame))) ()

setNoiseFrequency_super :: (JavaObjectClass this_) => this_ -> IO (())
setNoiseFrequency_super object_ = (setNoiseFrequency_impl (javaCast object_ :: Frame))

setNoiseFrequency_impl :: Frame -> IO (())
setNoiseFrequency_impl this = do
        hoisted_N72754 <- jpure ((jget (this).extension))
        hoisted_N72770 <- (HashMap.get ((jget (this).base.arguments)) "Name")
        name <- jpure ((jconcatStrings [(hoisted_N72754), ("/"), (javaToString hoisted_N72770)]))
        hoisted_N72830 <- jpure ((jget (this).base.state))
        hoisted_N72886 <- (HashMap.get ((jget (this).base.arguments)) "Frequency")
        hoisted_N72852 <- (jparseDouble (javaToString (hoisted_N72886)))
        Control.Monad.void (HashMap.put ((jget (hoisted_N72830).noiseFrequencies)) name (hoisted_N72852))
        pure ()


readNoiseFrequency :: (JavaObjectClass this_) => this_ -> IO (())
readNoiseFrequency object_ = jmethod object_ "readNoiseFrequency" (\() -> (readNoiseFrequency_impl (javaCast object_ :: Frame))) ()

readNoiseFrequency_super :: (JavaObjectClass this_) => this_ -> IO (())
readNoiseFrequency_super object_ = (readNoiseFrequency_impl (javaCast object_ :: Frame))

readNoiseFrequency_impl :: Frame -> IO (())
readNoiseFrequency_impl this = do
        hoisted_N72970 <- jpure ((jget (this).extension))
        hoisted_N72986 <- (HashMap.get ((jget (this).base.arguments)) "Name")
        name <- jpure ((jconcatStrings [(hoisted_N72970), ("/"), (javaToString hoisted_N72986)]))
        assignedValue <- (HashMap.getOrDefault ((jget ((jget (this).base.state)).noiseFrequencies)) name (0.0))
        jset (this).result (assignedValue)
        pure ()


-- throws Exception
assign_j3 :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (())
assign_j3 object_ a1 a2 a3 = jmethod object_ "assign" (\() -> (assign_j3_impl (javaCast object_ :: Frame))) () a1 a2 a3

assign_j3_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (())
assign_j3_super object_ a1 a2 a3 = (assign_j3_impl (javaCast object_ :: Frame)) a1 a2 a3

assign_j3_impl :: Frame -> String -> String -> String -> IO (())
assign_j3_impl this !path !op !source = do
        hoisted_N73131 <- jpure ((jget (this).base.scene))
        hoisted_N73142 <- (Frame.indexedPath this path)
        Control.Monad.void (Frame.assign_j4 this hoisted_N73131 (hoisted_N73142) op source)
        pure ()


-- throws Exception
assign_j4 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> String -> String -> IO (())
assign_j4 object_ a1 a2 a3 a4 = jmethod object_ "assign_4" (\() -> (assign_j4_impl (javaCast object_ :: Frame))) () (jtoObject a1) a2 a3 a4

assign_j4_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> String -> String -> IO (())
assign_j4_super object_ a1 a2 a3 a4 = (assign_j4_impl (javaCast object_ :: Frame)) (jtoObject a1) a2 a3 a4

assign_j4_impl :: Frame -> JavaObject -> String -> String -> String -> IO (())
assign_j4_impl this ownerObject_ !path !op !source = do
    let owner = jtoObject ownerObject_
    javaCatchReturn $ do
        right <- (Frame.number this source)
        when ("=" == op) $ do
            Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path right)
            javaReturn (())
        hoisted_N73454 <- (GDInstructionVariables.has ((jget (this).base.variables)) owner path)
        left <- jpure ((if hoisted_N73454 then (jio (Number.doubleValue (((javaCast (jio (GDInstructionVariables.get ((jget (this).base.variables)) owner path)) :: Number.Number))))) else 0))
        case op of
            switchValue | switchValue == "+" -> do
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path (left + right))
                pure ()
            switchValue | switchValue == "-" -> do
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path (left - right))
                pure ()
            switchValue | switchValue == "*" -> do
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path (left * right))
                pure ()
            switchValue | switchValue == "/" -> do
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path (left / right))
                pure ()
            _ -> do
                javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Assignment "), (op)])))
    pure ()

-- The Java overloads of assign by their parameter count
class JArity_Frame_assign f_ where
    assign :: f_
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (String), a3 ~ (String), r_ ~ (())) => JArity_Frame_assign (this_ -> a1 -> a2 -> a3 -> IO r_) where
    assign = assign_j3
instance (JavaObjectClass this_, JavaObjectClass o1, a2 ~ (String), a3 ~ (String), a4 ~ (String), r_ ~ (())) => JArity_Frame_assign (this_ -> o1 -> a2 -> a3 -> a4 -> IO r_) where
    assign = assign_j4


-- throws Exception
firstStep :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
firstStep object_ a1 = jmethod object_ "firstStep" (\() -> (firstStep_impl (javaCast object_ :: Frame))) () a1

firstStep_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
firstStep_super object_ a1 = (firstStep_impl (javaCast object_ :: Frame)) a1

firstStep_impl :: Frame -> String -> IO (Bool)
firstStep_impl this !event = do
    javaCatchReturn $ do
        layer <- (Frame.target this "Object")
        hoisted_N74193 <- (HashMap.get ((jget (this).base.arguments)) "Behavior")
        key <- (Frame.propertyPath this (javaToString (hoisted_N74193)) (jconcatStrings [("firstStep"), (event)]))
        (GDInstructionVariables.has ((jget (this).base.variables)) (jget (layer).gdObject) key) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (False :: Bool)
        Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (jget (layer).gdObject) key (True))
        jpure (True)


-- throws Exception
timerSeconds :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Double)
timerSeconds object_ a1 = jmethod object_ "timerSeconds" (\() -> (timerSeconds_impl (javaCast object_ :: Frame))) () a1

timerSeconds_super :: (JavaObjectClass this_) => this_ -> JavaArray (String) -> IO (Double)
timerSeconds_super object_ a1 = (timerSeconds_impl (javaCast object_ :: Frame)) a1

timerSeconds_impl :: Frame -> JavaArray (String) -> IO (Double)
timerSeconds_impl this params = do
        hoisted_N74494 <- jpure ((jindex params (0)))
        hoisted_N74482 <- (Frame.target this (hoisted_N74494))
        hoisted_N74512 <- (Frame.text this (jindex params (1)))
        (GDInstructionState.objectSeconds ((jget (this).base.state)) (hoisted_N74482) (hoisted_N74512))


-- throws Exception
dispatch :: (JavaObjectClass this_) => this_ -> String -> JavaArray (String) -> IO (Any.Any)
dispatch object_ a1 a2 = jmethod object_ "dispatch" (\() -> (dispatch_impl (javaCast object_ :: Frame))) () a1 a2

dispatch_super :: (JavaObjectClass this_) => this_ -> String -> JavaArray (String) -> IO (Any.Any)
dispatch_super object_ a1 a2 = (dispatch_impl (javaCast object_ :: Frame)) a1 a2

dispatch_impl :: Frame -> String -> JavaArray (String) -> IO (Any.Any)
dispatch_impl this !type_ parameters = do
        function <- (GDGlobals.extensionNode ((jget (this).base.game)) (jconcatStrings [((jstringReplace type_ "::" "__")), ("GDNode")]) (jget (this).registry))
        callerSlot <- jpure (((((javaInstanceOf function "GDExtensionExpression") && ((jstringIndexOf type_ "::" 0) == (jstringLastIndexOf type_ "::"))) && ((jlength parameters) > (jlength (jget (((javaCast function :: GDExtensionExpression.GDExtensionExpression))).names)))) && (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) (jindex parameters (0)))) "GDGameLayer")))
        hoisted_N74977 <- jpure ((jlength parameters))
        start <- jpure ((if ((hoisted_N74977 > 0) && (((Prelude.null (jindex parameters (0))) || callerSlot))) then 1 else 0))
        args <- jpure ((jnewArray ((jint ((jlength parameters) + 1))) javaNull))
        forM_ [start .. (jlength parameters) - 1] $ \i -> javaIteration (pure ()) $ do
            token <- jpure ((jindex parameters (i)))
            dot <- jpure ((jstringIndexOf token '.' 0))
            (HashMap.containsKey ((jget (this).factories)) token) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                assignedValue <- (fmap jtoObject (HashMap.get ((jget (this).factories)) token))
                jsetIndex args ((jint ((jint (i - start)) + 1))) (assignedValue)
            else if ((dot > 0) && (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) (Prelude.take ((dot) - (0)) (Prelude.drop (0) token)))) "Map")) then do
                hoisted_N75984 <- (HashMap.get ((jget (this).base.arguments)) (Prelude.take ((dot) - (0)) (Prelude.drop (0) token)))
                assignedValue <- (fmap jtoObject (GDInstructionVariables.get ((jget (this).base.variables)) (hoisted_N75984) (Prelude.drop (jint (dot + 1)) token)))
                jsetIndex args ((jint ((jint (i - start)) + 1))) (assignedValue)
            else (HashMap.containsKey ((jget (this).base.arguments)) token) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                assignedValue <- (fmap jtoObject (HashMap.get ((jget (this).base.arguments)) token))
                jsetIndex args ((jint ((jint (i - start)) + 1))) (assignedValue)
            else if (((javaInstanceOf function "GDExtensionExpression") && (jio (GDExtensionExpression.numericParameter (((javaCast function :: GDExtensionExpression.GDExtensionExpression))) (jint ((jint (i - start)) + 1))))) && (Prelude.not (Prelude.null token))) then do
                assignedValue <- (fmap jtoObject (Frame.number this token))
                jsetIndex args ((jint ((jint (i - start)) + 1))) (assignedValue)
            else if (Data.List.isInfixOf "::" token) then do
                assignedValue <- (fmap jtoObject (Frame.property this (jstringReplace token "::this.gdUtil." "::")))
                jsetIndex args ((jint ((jint (i - start)) + 1))) (assignedValue)
            else do
                assignedValue <- (fmap jtoObject (Frame.text this token))
                jsetIndex args ((jint ((jint (i - start)) + 1))) (assignedValue)
        when (javaInstanceOf function "GDExtensionExpression") $ do
            action <- jpure ((javaCast function :: GDExtensionExpression.GDExtensionExpression))
            getterName <- (GDExtensionExpression.operatorGetter action)
            when (((Prelude.not (Prelude.null getterName)) && ((jlength args) > 2)) && ((jlength parameters) >= (jint (start + 2)))) $ do
                operator <- jpure ((jindex parameters (start)))
                operand <- (Frame.number this (jindex parameters ((jint (start + 1)))))
                target <- jpure ((jint ((jlength (jget (action).names)) - 1)))
                Control.Monad.void (jarraycopy args 3 args 1 (jint (target - 1)))
                value <- newIORef =<< jpure (operand :: Double)
                when (Prelude.not ("=" == operator)) $ do
                    getter <- (GDGlobals.extensionNode ((jget (this).base.game)) getterName (jget (this).registry))
                    Control.Monad.void (GDNode.processExtensionParams getter args (jnewArray ((jlength args)) 0 :: JavaArray (Int)) (jnewArray ((jlength args)) 0 :: JavaArray (Int64)) (jnewArray ((jlength args)) 0.0 :: JavaArray (Float)))
                    hoisted_N77032 <- (GDNode.getReturnValue getter)
                    previous <- (Number.doubleValue (((javaCast hoisted_N77032 :: Number.Number))))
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
                jsetIndex args (target) ((jtoObject (jget value)))
        Control.Monad.void (GDNode.processExtensionParams function args (jnewArray ((jlength args)) 0 :: JavaArray (Int)) (jnewArray ((jlength args)) 0 :: JavaArray (Int64)) (jnewArray ((jlength args)) 0.0 :: JavaArray (Float)))
        (fmap jtoObject (GDNode.getReturnValue function))


-- throws Exception
condition :: (JavaObjectClass this_) => this_ -> String -> Bool -> JavaArray (String) -> IO (Bool)
condition object_ a1 a2 a3 = jmethod object_ "condition" (\() -> (condition_impl (javaCast object_ :: Frame))) () a1 a2 a3

condition_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> JavaArray (String) -> IO (Bool)
condition_super object_ a1 a2 a3 = (condition_impl (javaCast object_ :: Frame)) a1 a2 a3

condition_impl :: Frame -> String -> Bool -> JavaArray (String) -> IO (Bool)
condition_impl this !type_ !inverted parameters = do
    javaCatchReturn $ do
        readIORef (this).receiverDeleted >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn (False :: Bool)
        when (Data.List.isPrefixOf "PlayingCard::PlayingCard::Check" type_) $ do
            hoisted_N77746 <- jpure ((jindex parameters (0)))
            hoisted_N77734 <- (Frame.target this (hoisted_N77746))
            hoisted_N77789 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (jindex parameters (1)) (jindex parameters (1)))
            hoisted_N77722 <- (GDInstructionOperands.checkCard this (hoisted_N77734) type_ (javaToString (hoisted_N77789)) (jindex parameters (2)))
            javaReturn ((inverted /= hoisted_N77722) :: Bool)
        when ("GlobalVolume" == type_) $ do
            hoisted_N77933 <- (GDGlobals.masterVolume ((jget (this).base.game)))
            hoisted_N77955 <- jpure ((jindex parameters (1)))
            hoisted_N77973 <- (Frame.number this (jindex parameters (2)))
            hoisted_N77914 <- (GDInstructionOperands.compare (hoisted_N77933) (hoisted_N77955) (hoisted_N77973))
            javaReturn ((inverted /= hoisted_N77914) :: Bool)
        when (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == type_) || ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == type_)) $ do
            hoisted_N78119 <- jpure ((jindex parameters (0)))
            hoisted_N78107 <- (Frame.target this (hoisted_N78119))
            hoisted_N78087 <- (GDInstructionState.justSwitched ((jget (this).base.state)) (hoisted_N78107) (Data.List.isSuffixOf "BeenChecked" type_))
            javaReturn ((inverted /= hoisted_N78087) :: Bool)
        when ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == type_) $ do
            button <- (Frame.target this (jindex parameters (0)))
            hoisted_N78284 <- (GDGameLayer.isVisible button)
            javaReturn ((inverted /= ((hoisted_N78284 && (jio (GDInstructionState.hovered ((jget (this).base.state)) button (jio (GDUtil.mouseX_j0 ((jget (this).base.util)))) (jio (GDUtil.mouseY_j0 ((jget (this).base.util))))))))) :: Bool)
        when ("ObjectTimer" == type_) $ do
            hoisted_N78428 <- (Frame.timerSeconds this parameters)
            hoisted_N78450 <- (Frame.number this (jindex parameters (2)))
            javaReturn ((inverted /= ((hoisted_N78428 > hoisted_N78450))) :: Bool)
        when ("CompareObjectTimer" == type_) $ do
            hoisted_N78552 <- (Frame.timerSeconds this parameters)
            hoisted_N78577 <- jpure ((jindex parameters (2)))
            hoisted_N78595 <- (Frame.number this (jindex parameters (3)))
            hoisted_N78533 <- (GDInstructionOperands.compare (hoisted_N78552) (hoisted_N78577) (hoisted_N78595))
            javaReturn ((inverted /= hoisted_N78533) :: Bool)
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
                hoisted_N79022 <- jpure ((jget (this).base.game))
                hoisted_N79045 <- jpure ((jindex parameters (0)))
                hoisted_N79033 <- (Frame.indexedPath this (hoisted_N79045))
                hoisted_N79010 <- (GDInstructionOperands.numericVariable this hoisted_N79022 (hoisted_N79033))
                hoisted_N79068 <- jpure ((jindex parameters (1)))
                hoisted_N79086 <- (Frame.number this (jindex parameters (2)))
                hoisted_N78991 <- (GDInstructionOperands.compare (hoisted_N79010) (hoisted_N79068) (hoisted_N79086))
                javaReturn ((inverted /= hoisted_N78991) :: Bool)
            switchValue | switchValue == "NumberVariable" || switchValue == "BuiltinCommonInstructions::CompareNumbers" -> do
                hoisted_N79198 <- jpure ((jindex parameters (0)))
                hoisted_N79186 <- (Frame.number this (hoisted_N79198))
                hoisted_N79219 <- jpure ((jindex parameters (1)))
                hoisted_N79237 <- (Frame.number this (jindex parameters (2)))
                hoisted_N79167 <- (GDInstructionOperands.compare (hoisted_N79186) (hoisted_N79219) (hoisted_N79237))
                javaReturn ((inverted /= hoisted_N79167) :: Bool)
            switchValue | switchValue == "BehaviorActivated" -> do
                hoisted_N79337 <- jpure ((jindex parameters (0)))
                hoisted_N79325 <- (Frame.target this (hoisted_N79337))
                hoisted_N79372 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (jindex parameters (1)) (jindex parameters (1)))
                hoisted_N79305 <- (GDInstructionState.enabled ((jget (this).base.state)) (hoisted_N79325) (javaToString (hoisted_N79372)))
                javaReturn ((inverted /= hoisted_N79305) :: Bool)
            switchValue | switchValue == "Speed" || switchValue == "Vitesse" -> do
                hoisted_N79509 <- jpure ((jget (this).base.state))
                hoisted_N79535 <- jpure ((jindex parameters (0)))
                hoisted_N79523 <- (Frame.target this (hoisted_N79535))
                hoisted_N79495 <- (GDEventForces.speed ((jget (hoisted_N79509).eventForces)) (hoisted_N79523))
                hoisted_N79558 <- jpure ((jindex parameters (1)))
                hoisted_N79576 <- (Frame.number this (jindex parameters (2)))
                hoisted_N79476 <- (GDInstructionOperands.compare (hoisted_N79495) (hoisted_N79558) (hoisted_N79576))
                javaReturn ((inverted /= hoisted_N79476) :: Bool)
            switchValue | switchValue == "MouseButtonPressed" -> do
                hoisted_N79644 <- (GDInstructionState.pointerDown_j0 ((jget (this).base.state)))
                javaReturn ((inverted /= hoisted_N79644) :: Bool)
            switchValue | switchValue == "IsCursorOnObject" -> do
                hoisted_N79728 <- jpure ((jindex parameters (0)))
                hoisted_N79716 <- (Frame.target this (hoisted_N79728))
                hoisted_N79746 <- (GDUtil.mouseX_j0 ((jget (this).base.util)))
                hoisted_N79765 <- (GDUtil.mouseY_j0 ((jget (this).base.util)))
                hoisted_N79696 <- (GDInstructionState.hovered ((jget (this).base.state)) (hoisted_N79716) (hoisted_N79746) (hoisted_N79765))
                javaReturn ((inverted /= hoisted_N79696) :: Bool)
            switchValue | switchValue == "CompareObjectText" || switchValue == "TextObject::String" -> do
                hoisted_N79877 <- jpure ((jindex parameters (0)))
                hoisted_N79858 <- (GDGameLayer.text ((jio (Frame.target this (hoisted_N79877)))))
                hoisted_N79898 <- (Frame.text this (jindex parameters (2)))
                hoisted_N79832 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare hoisted_N79858 (hoisted_N79898)) - 1)) (jindex parameters (1)) (0 :: Double))
                javaReturn ((inverted /= hoisted_N79832) :: Bool)
            switchValue | switchValue == "VarObjet" -> do
                assignedValue <- (Frame.target this (jindex parameters (0)))
                jset layer (assignedValue)
                assignedValue <- (Frame.indexedPath this (jindex parameters (1)))
                jset path (assignedValue)
                hoisted_N80091 <- jpure ((jget ((jget layer)).gdObject))
                hoisted_N80071 <- (GDInstructionVariables.has ((jget (this).base.variables)) (hoisted_N80091) (jget path))
                jset current ((if hoisted_N80071 then (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget ((jget layer)).gdObject) (jget path))) else 0))
                jset numericText (jforceString ((jstringTrim (javaToString (jget current)))))
                jset number ((if (Prelude.null (jget numericText)) then 0 else (jio (jparseDouble (jget numericText)))))
                hoisted_N80319 <- jpure ((jindex parameters (2)))
                hoisted_N80337 <- (Frame.number this (jindex parameters (3)))
                hoisted_N80289 <- (GDInstructionOperands.compare (jget number) (hoisted_N80319) (hoisted_N80337))
                javaReturn ((inverted /= hoisted_N80289) :: Bool)
            switchValue | switchValue == "VariableChildExists2" -> do
                (HashMap.containsKey ((jget (this).base.arguments)) (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N80491 <- jpure ((jindex parameters (0)))
                    hoisted_N80471 <- (HashMap.get ((jget (this).base.arguments)) (hoisted_N80491))
                    hoisted_N80509 <- (Frame.text this (jindex parameters (1)))
                    hoisted_N80451 <- (GDInstructionVariables.has ((jget (this).base.variables)) (hoisted_N80471) (hoisted_N80509))
                    javaReturn ((inverted /= hoisted_N80451) :: Bool)
                pure ()
            switchValue | switchValue == "BooleanVariable" -> do
                when (Data.List.isInfixOf "[" (jindex parameters (0))) $ do
                    hoisted_N80671 <- jpure ((jget (this).base.scene))
                    hoisted_N80694 <- jpure ((jindex parameters (0)))
                    hoisted_N80682 <- (Frame.indexedPath this (hoisted_N80694))
                    hoisted_N80651 <- (GDInstructionVariables.get ((jget (this).base.variables)) hoisted_N80671 (hoisted_N80682))
                    hoisted_N80626 <- (equals True (hoisted_N80651))
                    hoisted_N80716 <- (Frame.truth this (jindex parameters (1)))
                    javaReturn ((inverted /= ((hoisted_N80626 == hoisted_N80716))) :: Bool)
                (HashMap.containsKey ((jget (this).base.arguments)) (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N80870 <- jpure ((jindex parameters (0)))
                    hoisted_N80850 <- (HashMap.get ((jget (this).base.arguments)) (hoisted_N80870))
                    hoisted_N80821 <- (Frame.truth this (javaToString (hoisted_N80850)))
                    hoisted_N80892 <- (Frame.truth this (jindex parameters (1)))
                    javaReturn ((inverted /= ((hoisted_N80821 == hoisted_N80892))) :: Bool)
                (Frame.hasBehaviorField this (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N81026 <- jpure ((jindex parameters (0)))
                    hoisted_N81014 <- (Frame.behaviorField this (hoisted_N81026))
                    hoisted_N80989 <- (equals True (hoisted_N81014))
                    hoisted_N81046 <- (Frame.truth this (jindex parameters (1)))
                    javaReturn ((inverted /= ((hoisted_N80989 == hoisted_N81046))) :: Bool)
                pure ()
            switchValue | switchValue == "StringVariable" -> do
                (HashMap.containsKey ((jget (this).base.arguments)) (jindex parameters (0))) >>= \javaGuardValue_ -> when (javaGuardValue_ || (jio (Frame.hasBehaviorField this (jindex parameters (0))))) $ do
                    hoisted_N81224 <- jpure ((jindex parameters (0)))
                    hoisted_N81204 <- (HashMap.containsKey ((jget (this).base.arguments)) (hoisted_N81224))
                    source <- jpure ((if hoisted_N81204 then (jio (HashMap.get ((jget (this).base.arguments)) (jindex parameters (0)))) else (jio (Frame.behaviorField this (jindex parameters (0))))))
                    hoisted_N81397 <- (Frame.text this (jindex parameters (2)))
                    hoisted_N81342 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare (javaToString source) (hoisted_N81397)) - 1)) (jindex parameters (1)) (0 :: Double))
                    javaReturn ((inverted /= hoisted_N81342) :: Bool)
                pure ()
            switchValue | switchValue == "CompareArgumentAsString" -> do
                hoisted_N81530 <- (Frame.text this (jindex parameters (0)))
                hoisted_N81510 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (hoisted_N81530) "")
                jset argument (jforceString ((javaToString (hoisted_N81510))))
                hoisted_N81619 <- (Frame.text this (jindex parameters (2)))
                hoisted_N81583 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare (jget argument) (hoisted_N81619)) - 1)) (jindex parameters (1)) (0 :: Double))
                javaReturn ((inverted /= hoisted_N81583) :: Bool)
            switchValue | switchValue == "TiledSpriteObject::Opacity" -> do
                hoisted_N81759 <- jpure ((jindex parameters (0)))
                hoisted_N81747 <- (Frame.target this (hoisted_N81759))
                hoisted_N81733 <- jpure ((jget ((jget (hoisted_N81747).gdObject)).opacity))
                hoisted_N81782 <- jpure ((jindex parameters (1)))
                hoisted_N81800 <- (Frame.number this (jindex parameters (2)))
                hoisted_N81714 <- (GDInstructionOperands.compare (jf2d hoisted_N81733) (hoisted_N81782) (hoisted_N81800))
                javaReturn ((inverted /= hoisted_N81714) :: Bool)
            switchValue | switchValue == "SceneVariableAsBoolean" -> do
                hoisted_N81920 <- jpure ((jget (this).base.scene))
                hoisted_N81931 <- jpure ((jindex parameters (0)))
                hoisted_N81900 <- (GDInstructionVariables.get ((jget (this).base.variables)) hoisted_N81920 (hoisted_N81931))
                hoisted_N81875 <- (equals True (hoisted_N81900))
                hoisted_N81951 <- (Frame.truth this (jindex parameters (1)))
                javaReturn ((inverted /= ((hoisted_N81875 == hoisted_N81951))) :: Bool)
            switchValue | switchValue == "DepartScene" -> do
                javaReturn ((inverted /= (jget ((jget (this).base.state)).sceneStarted)) :: Bool)
            switchValue | switchValue == "KeyFromTextPressed" -> do
                hoisted_N82088 <- (Frame.text this (jindex parameters (1)))
                hoisted_N82068 <- (GDInstructionState.held ((jget (this).base.state)) (hoisted_N82088))
                javaReturn ((inverted /= hoisted_N82068) :: Bool)
            switchValue | switchValue == "KeyFromTextReleased" -> do
                hoisted_N82173 <- (Frame.text this (jindex parameters (1)))
                hoisted_N82153 <- (GDInstructionState.justReleased ((jget (this).base.state)) (hoisted_N82173))
                javaReturn ((inverted /= hoisted_N82153) :: Bool)
            switchValue | switchValue == "CollisionNP" -> do
                hoisted_N82238 <- (Frame.collides this (jindex parameters (0)) (jindex parameters (1)))
                javaReturn ((inverted /= hoisted_N82238) :: Bool)
            switchValue | switchValue == "FlippableCapability::FlippableBehavior::FlippedY" || switchValue == "FlippedY" -> do
                hoisted_N82351 <- (Frame.target this (jindex parameters (0)))
                javaReturn ((inverted /= (((jget ((jget (hoisted_N82351).gdObject)).scaleY) < 0.0))) :: Bool)
            switchValue | switchValue == "FlippableCapability::FlippableBehavior::FlippedX" || switchValue == "FlippedX" -> do
                hoisted_N82456 <- (Frame.target this (jindex parameters (0)))
                javaReturn ((inverted /= (((jget ((jget (hoisted_N82456).gdObject)).scaleX) < 0.0))) :: Bool)
            switchValue | switchValue == "Distance" -> do
                hoisted_N82542 <- jpure ((jindex parameters (0)))
                hoisted_N82526 <- (Frame.number this (jconcatStrings [(hoisted_N82542), (".CenterX()")]))
                hoisted_N82565 <- (Frame.number this (jconcatStrings [((jindex parameters (1))), (".CenterX()")]))
                jset dx ((hoisted_N82526 - hoisted_N82565))
                hoisted_N82635 <- jpure ((jindex parameters (0)))
                hoisted_N82619 <- (Frame.number this (jconcatStrings [(hoisted_N82635), (".CenterY()")]))
                hoisted_N82658 <- (Frame.number this (jconcatStrings [((jindex parameters (1))), (".CenterY()")]))
                jset dy ((hoisted_N82619 - hoisted_N82658))
                hoisted_N82720 <- (Math.hypot (jget dx) (jget dy))
                hoisted_N82755 <- (Frame.number this (jindex parameters (2)))
                javaReturn ((inverted /= ((hoisted_N82720 <= hoisted_N82755))) :: Bool)
            switchValue | switchValue == "ObjectVariableAsBoolean" -> do
                hoisted_N82842 <- (Frame.target this (jindex parameters (0)))
                assignedValue <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget (hoisted_N82842).gdObject) (jindex parameters (1)))
                jset flag (assignedValue)
                hoisted_N82913 <- (equals True (jget flag))
                hoisted_N82948 <- (Frame.truth this (jindex parameters (2)))
                javaReturn ((inverted /= ((hoisted_N82913 == hoisted_N82948))) :: Bool)
            switchValue | switchValue == "PosX" || switchValue == "PosY" -> do
                hoisted_N83045 <- jpure ((jindex parameters (0)))
                assignedValue <- (Frame.number this (jconcatStrings [(hoisted_N83045), ("."), ((Prelude.drop 3 type_)), ("()")]))
                jset position (assignedValue)
                hoisted_N83142 <- jpure ((jindex parameters (1)))
                hoisted_N83160 <- (Frame.number this (jindex parameters (2)))
                hoisted_N83112 <- (GDInstructionOperands.compare (jget position) (hoisted_N83142) (hoisted_N83160))
                javaReturn ((inverted /= hoisted_N83112) :: Bool)
            switchValue | switchValue == "BoundingBoxCenterX" || switchValue == "BoundingBoxLeft" || switchValue == "BoundingBoxRight" || switchValue == "BoundingBoxCenterY" || switchValue == "BoundingBoxTop" || switchValue == "BoundingBoxBottom" -> do
                hoisted_N83348 <- jpure ((jindex parameters (0)))
                hoisted_N83336 <- (Frame.target this (hoisted_N83348))
                hoisted_N83329 <- jpure ((jget (hoisted_N83336).gdObject))
                hoisted_N83312 <- (GDInstructionOperands.property (hoisted_N83329) type_)
                hoisted_N83380 <- jpure ((jindex parameters (1)))
                hoisted_N83398 <- (Frame.number this (jindex parameters (2)))
                hoisted_N83293 <- (GDInstructionOperands.compare (hoisted_N83312) (hoisted_N83380) (hoisted_N83398))
                javaReturn ((inverted /= hoisted_N83293) :: Bool)
            switchValue | switchValue == "PickedInstancesCount" -> do
                hoisted_N83504 <- jpure ((jindex parameters (0)))
                hoisted_N83485 <- (ArrayList.size ((jio (Frame.layers this (hoisted_N83504)))))
                hoisted_N83526 <- jpure ((jindex parameters (1)))
                hoisted_N83544 <- (Frame.number this (jindex parameters (2)))
                hoisted_N83466 <- (GDInstructionOperands.compare (Prelude.fromIntegral hoisted_N83485) (hoisted_N83526) (hoisted_N83544))
                javaReturn ((inverted /= hoisted_N83466) :: Bool)
            switchValue | switchValue == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" -> do
                hoisted_N83626 <- jpure ((jget ((jget (this).base.scene)).instructions))
                hoisted_N83648 <- (Frame.target this (jindex parameters (0)))
                hoisted_N83612 <- (GDPlatformMotion.moving ((jget (hoisted_N83626).platforms)) (hoisted_N83648))
                javaReturn ((inverted /= hoisted_N83612) :: Bool)
            switchValue | switchValue == "PlatformBehavior::CanJump" -> do
                hoisted_N83727 <- jpure ((jget (this).base.state))
                hoisted_N83741 <- (Frame.target this (jindex parameters (0)))
                hoisted_N83713 <- (GDPlatformMotion.canJump ((jget (hoisted_N83727).platforms)) (hoisted_N83741))
                javaReturn ((inverted /= hoisted_N83713) :: Bool)
            switchValue | switchValue == "PlatformBehavior::IsJumping" -> do
                hoisted_N83820 <- jpure ((jget (this).base.state))
                hoisted_N83834 <- (Frame.target this (jindex parameters (0)))
                hoisted_N83806 <- (GDPlatformMotion.jumping ((jget (hoisted_N83820).platforms)) (hoisted_N83834))
                javaReturn ((inverted /= hoisted_N83806) :: Bool)
            switchValue | switchValue == "GetArgumentAsBoolean" -> do
                hoisted_N83948 <- (GDInstructionOperands.unquote (jindex parameters (0)))
                hoisted_N83928 <- (HashMap.get ((jget (this).base.arguments)) (hoisted_N83948))
                hoisted_N83899 <- (Frame.truth this (javaToString (hoisted_N83928)))
                javaReturn ((inverted /= hoisted_N83899) :: Bool)
            _ -> do
                pure ()
        when (type_ == "LayerVisible") $ do
            layer <- newIORef =<< (Frame.target this "Object")
            hoisted_N84112 <- (GDGameLayer.isVisible ((jget layer)))
            javaReturn ((inverted /= ((hoisted_N84112 && ((jget ((jget ((jget layer)).gdObject)).gdLayerName) == (jio (Frame.text this (jindex parameters (1)))))))) :: Bool)
        when (type_ == "Visible") $ do
            hoisted_N84246 <- (GDGameLayer.isVisible ((jio (Frame.target this (jindex parameters (0))))))
            javaReturn ((inverted /= hoisted_N84246) :: Bool)
        when ((type_ == "SourisX") || (type_ == "SourisY")) $ do
            layer <- newIORef =<< (Frame.text this (jindex parameters (3)))
            coordinate <- jpure ((Prelude.fromIntegral (if (type_ == "SourisX") then (jint ((jio (GDUtil.mouseX_j0 ((jget (this).base.util)))) + (jio (GDInstructionState.cameraLeft ((jget (this).base.state)) (jget layer))))) else (jint ((jio (GDUtil.mouseY_j0 ((jget (this).base.util)))) + (jio (GDInstructionState.cameraTop ((jget (this).base.state)) (jget layer))))))))
            hoisted_N84622 <- jpure ((jindex parameters (1)))
            hoisted_N84640 <- (Frame.number this (jindex parameters (2)))
            hoisted_N84592 <- (GDInstructionOperands.compare (coordinate) (hoisted_N84622) (hoisted_N84640))
            javaReturn ((inverted /= hoisted_N84592) :: Bool)
        when (type_ == "SourisBouton") $ do
            javaReturn ((inverted /= (jget ((jget (this).base.state)).touchStarted)) :: Bool)
        when (type_ == "Egal") $ do
            hoisted_N84827 <- jpure ((jindex parameters (0)))
            hoisted_N84815 <- (Frame.number this (hoisted_N84827))
            hoisted_N84848 <- jpure ((jindex parameters (1)))
            hoisted_N84866 <- (Frame.number this (jindex parameters (2)))
            hoisted_N84796 <- (GDInstructionOperands.compare (hoisted_N84815) (hoisted_N84848) (hoisted_N84866))
            javaReturn ((inverted /= hoisted_N84796) :: Bool)
        property <- jpure ((jstringLastIndexOf type_ "::Property"))
        when (property > 0) $ do
            hoisted_N85051 <- jpure ((jindex parameters (1)))
            hoisted_N85031 <- (HashMap.get ((jget (this).base.arguments)) (hoisted_N85051))
            name <- (Frame.propertyPath this (javaToString (hoisted_N85031)) (Prelude.drop (jint (property + 10)) type_))
            hoisted_N85170 <- (Frame.target this (jindex parameters (0)))
            value <- (GDInstructionVariables.get ((jget (this).base.variables)) (jget (hoisted_N85170).gdObject) name)
            when ((jlength parameters) == 2) $ do
                hoisted_N85275 <- (equals True value)
                javaReturn ((inverted /= hoisted_N85275) :: Bool)
            when (javaInstanceOf value "String") $ do
                hoisted_N85410 <- (Frame.text this (jindex parameters (3)))
                hoisted_N85358 <- (GDInstructionOperands.compare (Prelude.fromIntegral (Prelude.fromEnum (Prelude.compare ((javaCast value :: String)) (hoisted_N85410)) - 1)) (jindex parameters (2)) (0 :: Double))
                javaReturn ((inverted /= hoisted_N85358) :: Bool)
            hoisted_N85511 <- (Number.doubleValue (((javaCast value :: Number.Number))))
            hoisted_N85546 <- jpure ((jindex parameters (2)))
            hoisted_N85564 <- (Frame.number this (jindex parameters (3)))
            hoisted_N85492 <- (GDInstructionOperands.compare (hoisted_N85511) (hoisted_N85546) (hoisted_N85564))
            javaReturn ((inverted /= hoisted_N85492) :: Bool)
        when (Data.List.isPrefixOf (jconcatStrings [((jget (this).extension)), ("::")]) type_) $ do
            hoisted_N85691 <- (Frame.dispatch this type_ parameters)
            hoisted_N85666 <- (equals True (hoisted_N85691))
            javaReturn ((inverted /= hoisted_N85666) :: Bool)
        when ("VarScene" == type_) $ do
            when (Data.List.isSuffixOf "]" (jindex parameters (0))) $ do
                hoisted_N85844 <- jpure ((jindex parameters (0)))
                hoisted_N85832 <- (Frame.number this (hoisted_N85844))
                hoisted_N85865 <- jpure ((jindex parameters (1)))
                hoisted_N85883 <- (Frame.number this (jindex parameters (2)))
                hoisted_N85813 <- (GDInstructionOperands.compare (hoisted_N85832) (hoisted_N85865) (hoisted_N85883))
                javaReturn ((inverted /= hoisted_N85813) :: Bool)
            path <- newIORef =<< (Frame.indexedPath this (jindex parameters (0)))
            hoisted_N86028 <- jpure ((jget (this).base.scene))
            hoisted_N86008 <- (GDInstructionVariables.has ((jget (this).base.variables)) hoisted_N86028 (jget path))
            left <- jpure ((if hoisted_N86008 then (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.scene) (jget path))) else 0))
            hoisted_N86145 <- (Number.doubleValue (((javaCast left :: Number.Number))))
            hoisted_N86180 <- jpure ((jindex parameters (1)))
            hoisted_N86198 <- (Frame.number this (jindex parameters (2)))
            hoisted_N86126 <- (GDInstructionOperands.compare (hoisted_N86145) (hoisted_N86180) (hoisted_N86198))
            javaReturn ((inverted /= hoisted_N86126) :: Bool)
        when ("Angle" == type_) $ do
            hoisted_N86290 <- (HashMap.get ((jget (this).base.arguments)) (jindex parameters (0)))
            layer <- newIORef =<< jpure ((javaCast hoisted_N86290 :: GDGameLayer.GDGameLayer))
            hoisted_N86387 <- (GDObject.angle_j0 ((jget ((jget layer)).gdObject)))
            hoisted_N86414 <- jpure ((jindex parameters (1)))
            hoisted_N86432 <- (Frame.number this (jindex parameters (2)))
            hoisted_N86368 <- (GDInstructionOperands.compare (Prelude.fromIntegral hoisted_N86387) (hoisted_N86414) (hoisted_N86432))
            javaReturn ((inverted /= hoisted_N86368) :: Bool)
        instruction <- (GDInstruction.new_6 (jget (this).base.scene) (jget (this).base.game) (jnewArray (0) javaNull) type_ inverted parameters)
        Control.Monad.void (HashMap.putAll ((jget (javaCast (instruction) :: GDInstructionOperands.GDInstructionOperands).arguments)) (jget (this).base.arguments))
        (GDInstruction.execute_j0 instruction)


truth :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
truth object_ a1 = jmethod object_ "truth" (\() -> (truth_impl (javaCast object_ :: Frame))) () a1

truth_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
truth_super object_ a1 = (truth_impl (javaCast object_ :: Frame)) a1

truth_impl :: Frame -> String -> IO (Bool)
truth_impl this !value = do
        jpure ((((Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower value) || (Prelude.map Data.Char.toLower "yes" == Prelude.map Data.Char.toLower value)) || ("1" == value)))


overlap :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
overlap object_ a1 a2 = jmethod object_ "overlap" (\() -> (overlap_impl (javaCast object_ :: Frame))) () a1 a2

overlap_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
overlap_super object_ a1 a2 = (overlap_impl (javaCast object_ :: Frame)) a1 a2

overlap_impl :: Frame -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (Bool)
overlap_impl this a b = do
        jpure ((((((a /= b) && ((jio (GDObject.x ((jget (a).gdObject)))) < (jio (GDObject.x2 ((jget (b).gdObject)))))) && ((jio (GDObject.x2 ((jget (a).gdObject)))) > (jio (GDObject.x ((jget (b).gdObject)))))) && ((jio (GDObject.y ((jget (a).gdObject)))) < (jio (GDObject.y2 ((jget (b).gdObject)))))) && ((jio (GDObject.y2 ((jget (a).gdObject)))) > (jio (GDObject.y ((jget (b).gdObject)))))))


collides :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
collides object_ a1 a2 = jmethod object_ "collides" (\() -> (collides_impl (javaCast object_ :: Frame))) () a1 a2

collides_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
collides_super object_ a1 a2 = (collides_impl (javaCast object_ :: Frame)) a1 a2

collides_impl :: Frame -> String -> String -> IO (Bool)
collides_impl this !first !second = do
    javaCatchReturn $ do
        (HashMap.containsKey ((jget (this).base.arguments)) first) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (False :: Bool)
        a <- (Frame.target this first)
        (Frame.layers this second) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \b -> javaIteration (pure ()) $ do
            (Frame.overlap this a (jget b)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (True :: Bool)
        jpure (False)


separate :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
separate object_ a1 a2 = jmethod object_ "separate" (\() -> (separate_impl (javaCast object_ :: Frame))) () a1 a2

separate_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
separate_super object_ a1 a2 = (separate_impl (javaCast object_ :: Frame)) a1 a2

separate_impl :: Frame -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> IO (())
separate_impl this a b = do
    javaCatchReturn $ do
        (Frame.overlap this a b) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        hoisted_N87613 <- (GDObject.x ((jget (b).gdObject)))
        hoisted_N87637 <- (GDObject.x2 ((jget (a).gdObject)))
        left <- jpure ((jint (hoisted_N87613 - hoisted_N87637)))
        hoisted_N87696 <- (GDObject.x2 ((jget (b).gdObject)))
        hoisted_N87720 <- (GDObject.x ((jget (a).gdObject)))
        right <- jpure ((jint (hoisted_N87696 - hoisted_N87720)))
        hoisted_N87779 <- (GDObject.y ((jget (b).gdObject)))
        hoisted_N87803 <- (GDObject.y2 ((jget (a).gdObject)))
        top <- jpure ((jint (hoisted_N87779 - hoisted_N87803)))
        hoisted_N87862 <- (GDObject.y2 ((jget (b).gdObject)))
        hoisted_N87886 <- (GDObject.y ((jget (a).gdObject)))
        bottom <- jpure ((jint (hoisted_N87862 - hoisted_N87886)))
        dx <- jpure ((if ((Prelude.abs left) < (Prelude.abs right)) then left else right))
        dy <- jpure ((if ((Prelude.abs top) < (Prelude.abs bottom)) then top else bottom))
        horizontal <- jpure (((Prelude.abs dx) < (Prelude.abs dy)))
        hoisted_N88254 <- (GDObject.x ((jget (a).gdObject)))
        hoisted_N88311 <- (GDObject.y ((jget (a).gdObject)))
        hoisted_N88364 <- (GDGameLayer.getZP a)
        Control.Monad.void (GDGameLayer.setPosition a (jint (hoisted_N88254 + ((if horizontal then dx else 0)))) (jint (hoisted_N88311 + ((if horizontal then 0 else dy)))) (hoisted_N88364))
        Control.Monad.void (GDGameLayer.updateGDObject a (0 :: Int64))
    pure ()


target :: (JavaObjectClass this_) => this_ -> String -> IO (GDGameLayer.GDGameLayer)
target object_ a1 = jmethod object_ "target" (\() -> (target_impl (javaCast object_ :: Frame))) () a1

target_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDGameLayer.GDGameLayer)
target_super object_ a1 = (target_impl (javaCast object_ :: Frame)) a1

target_impl :: Frame -> String -> IO (GDGameLayer.GDGameLayer)
target_impl this !name = do
        value <- (HashMap.get ((jget (this).base.arguments)) name)
        when (Prelude.not ((javaInstanceOf value "GDGameLayer"))) $ do
            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Missing object "), (name)])))
        jpure ((javaCast value :: GDGameLayer.GDGameLayer))


propertyPath :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
propertyPath object_ a1 a2 = jmethod object_ "propertyPath" (\() -> (propertyPath_impl (javaCast object_ :: Frame))) () a1 a2

propertyPath_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
propertyPath_super object_ a1 a2 = (propertyPath_impl (javaCast object_ :: Frame)) a1 a2

propertyPath_impl :: Frame -> String -> String -> IO (String)
propertyPath_impl this !behavior !property = do
        jpure ((jconcatStrings [("__behavior."), (behavior), ("."), (property)]))


-- throws Exception
defaultValue :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (())
defaultValue object_ a1 a2 a3 = jmethod object_ "defaultValue" (\() -> (defaultValue_impl (javaCast object_ :: Frame))) () a1 a2 a3

defaultValue_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (())
defaultValue_super object_ a1 a2 a3 = (defaultValue_impl (javaCast object_ :: Frame)) a1 a2 a3

defaultValue_impl :: Frame -> String -> String -> String -> IO (())
defaultValue_impl this !key !type_ !value = do
        hoisted_N89105 <- (HashMap.get ((jget (this).base.arguments)) "Behavior")
        path <- (Frame.propertyPath this (javaToString (hoisted_N89105)) key)
        owner <- (Frame.target this "Object")
        (GDInstructionVariables.has ((jget (this).base.variables)) (jget (owner).gdObject) path) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            initial <- newIORef =<< jpure (javaNull)
            if (type_ == "Number") then do
                jset initial ((if (Prelude.null value) then 0.0 else (jio (jparseDouble (jstringReplace value ',' '.')))))
            else if (type_ == "Boolean") then do
                jset initial ((jtoObject (Prelude.map Data.Char.toLower value == "true")))
            else do
                jset initial ((jtoObject value))
            Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (jget (owner).gdObject) path (jget initial))
        pure ()


fieldPath :: (JavaObjectClass this_) => this_ -> String -> IO (String)
fieldPath object_ a1 = jmethod object_ "fieldPath" (\() -> (fieldPath_impl (javaCast object_ :: Frame))) () a1

fieldPath_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
fieldPath_super object_ a1 = (fieldPath_impl (javaCast object_ :: Frame)) a1

fieldPath_impl :: Frame -> String -> IO (String)
fieldPath_impl this !key = do
        hoisted_N89743 <- (HashMap.get ((jget (this).base.arguments)) "Behavior")
        (Frame.propertyPath this (javaToString (hoisted_N89743)) key)


-- throws Exception
hasBehaviorField :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
hasBehaviorField object_ a1 = jmethod object_ "hasBehaviorField" (\() -> (hasBehaviorField_impl (javaCast object_ :: Frame))) () a1

hasBehaviorField_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
hasBehaviorField_super object_ a1 = (hasBehaviorField_impl (javaCast object_ :: Frame)) a1

hasBehaviorField_impl :: Frame -> String -> IO (Bool)
hasBehaviorField_impl this !key = do
        hoisted_N89850 <- (HashMap.containsKey ((jget (this).base.arguments)) "Behavior")
        jpure (((hoisted_N89850 && (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) "Object")) "GDGameLayer")) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget ((jio (Frame.target this "Object"))).gdObject) (jio (Frame.fieldPath this key))))))


-- throws Exception
behaviorField :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
behaviorField object_ a1 = jmethod object_ "behaviorField" (\() -> (behaviorField_impl (javaCast object_ :: Frame))) () a1

behaviorField_super :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
behaviorField_super object_ a1 = (behaviorField_impl (javaCast object_ :: Frame)) a1

behaviorField_impl :: Frame -> String -> IO (Any.Any)
behaviorField_impl this !key = do
        hoisted_N90081 <- (Frame.target this "Object")
        hoisted_N90074 <- jpure ((jget (hoisted_N90081).gdObject))
        hoisted_N90100 <- (Frame.fieldPath this key)
        (fmap jtoObject (GDInstructionVariables.get ((jget (this).base.variables)) (hoisted_N90074) (hoisted_N90100)))


-- throws Exception
text :: (JavaObjectClass this_) => this_ -> String -> IO (String)
text object_ a1 = jmethod object_ "text" (\() -> (text_impl (javaCast object_ :: Frame))) () a1

text_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
text_super object_ a1 = (text_impl (javaCast object_ :: Frame)) a1

text_impl :: Frame -> String -> IO (String)
text_impl this !value = do
    javaCatchReturn $ do
        expression <- jpure ((jstringTrim value))
        when ((Prelude.not (jio (HashMap.containsKey ((jget (this).base.arguments)) expression))) && (jio (Frame.hasBehaviorField this expression))) $ do
            field <- (Frame.behaviorField this expression)
            when (javaInstanceOf field "String") $ do
                javaReturn ((javaCast field :: String))
        dot <- jpure ((jstringIndexOf expression '.' 0))
        separator <- jpure ((jstringIndexOf expression "::" 0))
        when (((((((dot > 0) && (separator > dot)) && (Data.List.isSuffixOf "()" expression)) && ((jstringIndexOf expression '(' 0) == (jint ((Prelude.length expression) - 2)))) && (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) (Prelude.take ((dot) - (0)) (Prelude.drop (0) expression)))) "GDGameLayer")) && ((jstringIndexOf expression ' ' 0) < 0)) && ((jstringIndexOf expression '+' 0) < 0)) $ do
            hoisted_N90834 <- (Frame.property this (jstringReplace expression "::this.gdUtil." "::"))
            javaReturn ((javaToString (hoisted_N90834)))
        (GDInstructionOperands.text_super this.base value)


-- throws Exception
property :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
property object_ a1 = jmethod object_ "property_1" (\() -> (property_impl (javaCast object_ :: Frame))) () a1

property_super :: (JavaObjectClass this_) => this_ -> String -> IO (Any.Any)
property_super object_ a1 = (property_impl (javaCast object_ :: Frame)) a1

property_impl :: Frame -> String -> IO (Any.Any)
property_impl this !expression = do
    javaCatchReturn $ do
        dot <- jpure ((jstringIndexOf expression '.' 0))
        marker <- jpure ((jstringIndexOf expression "::" 0))
        name <- jpure ((Prelude.take ((marker) - ((jint (dot + 1)))) (Prelude.drop ((jint (dot + 1))) expression)))
        hoisted_N91198 <- (HashMap.getOrDefault ((jget (this).base.arguments)) name name)
        behavior <- jpure ((javaToString (hoisted_N91198)))
        owner <- (Frame.target this (Prelude.take ((dot) - (0)) (Prelude.drop (0) expression)))
        member <- jpure ((Prelude.take (((jint ((Prelude.length expression) - 2))) - ((jint (marker + 2)))) (Prelude.drop ((jint (marker + 2))) expression)))
        when (("PlayingCard" == behavior) || ((("Behavior" == name) && ("PlayingCard" == (jget (this).behaviorType))))) $ do
            when ((("Value" == member) || ("SuiteId" == member)) || ("Id" == member)) $ do
                hoisted_N91631 <- (GDInstructionOperands.cardId this owner behavior)
                javaReturn =<< (fmap jtoObject (fmap jtoObject (GDInstructionOperands.cardNumber (hoisted_N91631) member)))
        when (member == "MaxSpeed") $ do
            javaReturn =<< (fmap jtoObject (fmap jtoObject (GDPlatformMotion.maximumSpeed ((jget ((jget (this).base.state)).platforms)) owner)))
        when (Data.List.isPrefixOf "Property" member) $ do
            hoisted_N91811 <- jpure ((jget (owner).gdObject))
            hoisted_N91827 <- (Frame.propertyPath this behavior (Prelude.drop 8 member))
            javaReturn =<< (fmap jtoObject (GDInstructionVariables.get ((jget (this).base.variables)) (hoisted_N91811) (hoisted_N91827)))
        type_ <- jpure ((if (("Behavior" == name) && (Prelude.not (Prelude.null (jget (this).behaviorType)))) then (jget (this).behaviorType) else behavior))
        node <- (GDGlobals.extensionNode ((jget (this).base.game)) (jconcatStrings [((jget (this).extension)), ("__"), (type_), ("__"), (member), ("GDNode")]) (jget (this).registry))
        Control.Monad.void (GDNode.processExtensionParams node (jarrayFromList [(jtoObject this), (jtoObject owner), (jtoObject behavior)]) (jnewArray (3) 0 :: JavaArray (Int)) (jnewArray (3) 0 :: JavaArray (Int64)) (jnewArray (3) 0.0 :: JavaArray (Float)))
        (fmap jtoObject (GDNode.getReturnValue node))


-- throws Exception
number :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
number object_ a1 = jmethod object_ "number" (\() -> (number_impl (javaCast object_ :: Frame))) () a1

number_super :: (JavaObjectClass this_) => this_ -> String -> IO (Double)
number_super object_ a1 = (number_impl (javaCast object_ :: Frame)) a1

number_impl :: Frame -> String -> IO (Double)
number_impl this !source = do
    javaCatchReturn $ do
        expression <- jpure ((jstringReplace (jstringReplace (jstringTrim source) "::this.gdUtil." "::") "this.gdUtil." ""))
        when (Data.List.isPrefixOf "PlayingCard::" expression) $ do
            javaReturn =<< (GDInstructionOperands.number_super this.base expression)
        (Frame.hasBehaviorField this expression) >>= \javaGuardValue_ -> when (javaGuardValue_ && (javaInstanceOf (jio (Frame.behaviorField this expression)) "Number")) $ do
            hoisted_N92563 <- (Frame.behaviorField this expression)
            javaReturn =<< (Number.doubleValue (((javaCast hoisted_N92563 :: Number.Number))))
        when (Data.List.isPrefixOf "Inventories[" expression) $ do
            hoisted_N92646 <- (GDInstructionOperands.structurePath this expression)
            javaReturn =<< (GDInstructionOperands.number_super this.base (hoisted_N92646))
        when ((Data.List.isPrefixOf "round(" expression) && (Data.List.isSuffixOf ")" expression)) $ do
            hoisted_N92753 <- (Frame.number this (Prelude.take (((jint ((Prelude.length expression) - 1))) - (6)) (Prelude.drop (6) expression)))
            javaReturn ((jroundd (hoisted_N92753)) :: Double)
        when ((Data.List.isPrefixOf "RandomFloatInRange(" expression) && (Data.List.isSuffixOf ")" expression)) $ do
            args <- jpure ((Prelude.take (((jint ((Prelude.length expression) - 1))) - (19)) (Prelude.drop (19) expression)))
            split <- (GDInstructionOperands.operator args ",")
            hoisted_N93046 <- (Frame.number this (Prelude.take ((split) - (0)) (Prelude.drop (0) args)))
            hoisted_N93091 <- (Frame.number this (Prelude.drop (jint (split + 1)) args))
            javaReturn =<< (jf2d (GDUtil.randomFloatInRange ((jget (this).base.util)) (hoisted_N93046) (hoisted_N93091)))
        when ((Data.List.isPrefixOf "max(" expression) && (Data.List.isSuffixOf ")" expression)) $ do
            args <- jpure ((Prelude.take (((jint ((Prelude.length expression) - 1))) - (4)) (Prelude.drop (4) expression)))
            split <- (GDInstructionOperands.operator args ",")
            hoisted_N93369 <- (Frame.number this (Prelude.take ((split) - (0)) (Prelude.drop (0) args)))
            hoisted_N93414 <- (Frame.number this (Prelude.drop (jint (split + 1)) args))
            javaReturn ((jmax (hoisted_N93369) (hoisted_N93414)) :: Double)
        dot <- jpure ((jstringIndexOf expression '.' 0))
        when (((((((((dot > 0) && ((jstringIndexOf expression "::" 0) > dot)) && (javaInstanceOf (jio (HashMap.get ((jget (this).base.arguments)) (Prelude.take ((dot) - (0)) (Prelude.drop (0) expression)))) "GDGameLayer")) && (Data.List.isSuffixOf "()" expression)) && ((jstringIndexOf expression '(' 0) == (jint ((Prelude.length expression) - 2)))) && ((jstringIndexOf expression '*' 0) < 0)) && ((jstringIndexOf expression '/' 0) < 0)) && ((jstringIndexOf expression '+' 0) < 0)) && ((jstringIndexOf expression '-' 0) < 0)) $ do
            hoisted_N93913 <- (Frame.property this expression)
            javaReturn =<< (Number.doubleValue (((javaCast hoisted_N93913 :: Number.Number))))
        (GDInstructionOperands.number_super this.base expression)


paintColor :: (JavaObjectClass this_) => this_ -> GDPrimitiveDrawing.GDPrimitiveDrawing -> String -> Int -> IO (())
paintColor object_ a1 a2 a3 = jmethod object_ "paintColor" (\() -> (paintColor_impl (javaCast object_ :: Frame))) () a1 a2 a3

paintColor_super :: (JavaObjectClass this_) => this_ -> GDPrimitiveDrawing.GDPrimitiveDrawing -> String -> Int -> IO (())
paintColor_super object_ a1 a2 a3 = (paintColor_impl (javaCast object_ :: Frame)) a1 a2 a3

paintColor_impl :: Frame -> GDPrimitiveDrawing.GDPrimitiveDrawing -> String -> Int -> IO (())
paintColor_impl this drawing !color !alpha = do
        first <- jpure ((jstringIndexOf color ';' 0))
        last <- jpure ((jstringLastIndexOf color ';'))
        hoisted_N94180 <- (jparseInt (Prelude.take ((first) - (0)) (Prelude.drop (0) color)))
        hoisted_N94239 <- (jparseInt (Prelude.take ((last) - ((jint (first + 1)))) (Prelude.drop ((jint (first + 1))) color)))
        hoisted_N94308 <- (jparseInt (Prelude.drop (jint (last + 1)) color))
        rgb <- jpure ((((hoisted_N94180 * 65536) + (hoisted_N94239 * 256)) + hoisted_N94308))
        hoisted_N94396 <- (BasicColorFactory.createInstanceA ((jio (BasicColorFactory.getInstance))) (jishl alpha 24) rgb)
        Control.Monad.void (GDPrimitiveDrawing.addFillColor drawing (hoisted_N94396))
        pure ()


-- throws Exception
draw :: (JavaObjectClass this_) => this_ -> String -> JavaArray (String) -> IO (())
draw object_ a1 a2 = jmethod object_ "draw" (\() -> (draw_impl (javaCast object_ :: Frame))) () a1 a2

draw_super :: (JavaObjectClass this_) => this_ -> String -> JavaArray (String) -> IO (())
draw_super object_ a1 a2 = (draw_impl (javaCast object_ :: Frame)) a1 a2

draw_impl :: Frame -> String -> JavaArray (String) -> IO (())
draw_impl this !kind args = do
    javaCatchReturn $ do
        hoisted_N94575 <- (Frame.target this (jindex args (0)))
        drawing <- jpure ((javaCast (jget (hoisted_N94575).primitiveDrawing) :: GDPrimitiveDrawing.GDPrimitiveDrawing))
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
                hoisted_N94911 <- (Frame.number this (jindex args (2)))
                jset (this).opacity ((jd2i hoisted_N94911))
                javaReturn (())
            switchValue | switchValue == "OutlineOpacity" -> do
                hoisted_N94988 <- (Frame.number this (jindex args (2)))
                jset (this).outlineOpacity ((jd2i hoisted_N94988))
                javaReturn (())
            switchValue | switchValue == "OutlineSize" -> do
                hoisted_N95065 <- (Frame.number this (jindex args (2)))
                jset (this).outlineWidth ((jd2i hoisted_N95065))
                javaReturn (())
            switchValue | switchValue == "FillColor" -> do
                assignedValue <- (Frame.color this (jindex args (1)))
                jset (this).fillColor (assignedValue)
                javaReturn (())
            switchValue | switchValue == "OutlineColor" -> do
                assignedValue <- (Frame.color this (jindex args (1)))
                jset (this).outlineColor (assignedValue)
                javaReturn (())
            switchValue | switchValue == "Rectangle" -> do
                hoisted_N95272 <- (Frame.number this (jindex args (1)))
                jset x ((jd2i hoisted_N95272))
                hoisted_N95320 <- (Frame.number this (jindex args (2)))
                jset y ((jd2i hoisted_N95320))
                hoisted_N95368 <- (Frame.number this (jindex args (3)))
                jset right ((jd2i hoisted_N95368))
                hoisted_N95416 <- (Frame.number this (jindex args (4)))
                jset bottom ((jd2i hoisted_N95416))
                jset border ((jget (this).outlineWidth))
                readIORef border >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
                    Control.Monad.void (Frame.paintColor this drawing (jget (this).outlineColor) (jget (this).outlineOpacity))
                    Control.Monad.void (GDPrimitiveDrawing.addFillRectangle drawing (jget x) (jget y) (jget right) (jget bottom))
                Control.Monad.void (Frame.paintColor this drawing (jget (this).fillColor) (jget (this).opacity))
                Control.Monad.void (GDPrimitiveDrawing.addFillRectangle drawing (jint ((jget x) + (jget border))) (jint ((jget y) + (jget border))) (jint ((jget right) - (jget border))) (jint ((jget bottom) - (jget border))))
                javaReturn (())
            switchValue | switchValue == "Circle" -> do
                hoisted_N95790 <- (Frame.number this (jindex args (1)))
                jset cx ((jd2i hoisted_N95790))
                hoisted_N95838 <- (Frame.number this (jindex args (2)))
                jset cy ((jd2i hoisted_N95838))
                hoisted_N95886 <- (Frame.number this (jindex args (3)))
                jset radius ((jd2i hoisted_N95886))
                Control.Monad.void (Frame.paintColor this drawing (jget (this).fillColor) (jget (this).opacity))
                forM_ [(jint (Prelude.negate (jget radius))) .. (jget radius)] $ \row -> javaIteration (pure ()) $ do
                    chord <- jpure ((jd2i (Prelude.sqrt (((Prelude.fromIntegral (jget radius)) * (Prelude.fromIntegral (jget radius))) - ((Prelude.fromIntegral row) * (Prelude.fromIntegral row))))))
                    Control.Monad.void (GDPrimitiveDrawing.addFillRectangle drawing (jint ((jget cx) - chord)) (jint ((jget cy) + row)) (jint ((jint ((jget cx) + chord)) + 1)) (jint ((jint ((jget cy) + row)) + 1)))
                javaReturn (())
            _ -> do
                javaThrow ((JavaException "UnsupportedOperationException" (jconcatStrings [("Primitive drawing "), (kind)])))
    pure ()


-- throws Exception
color :: (JavaObjectClass this_) => this_ -> String -> IO (String)
color object_ a1 = jmethod object_ "color" (\() -> (color_impl (javaCast object_ :: Frame))) () a1

color_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
color_super object_ a1 = (color_impl (javaCast object_ :: Frame)) a1

color_impl :: Frame -> String -> IO (String)
color_impl this !arg = do
        jpure ((if (Data.List.isInfixOf "::" arg) then (javaToString (jio (Frame.property this (jstringReplace arg "::this.gdUtil." "::")))) else (jio (Frame.text this arg))))


-- throws Exception
action :: (JavaObjectClass this_) => this_ -> String -> Bool -> JavaArray (String) -> IO (())
action object_ a1 a2 a3 = jmethod object_ "action" (\() -> (action_impl (javaCast object_ :: Frame))) () a1 a2 a3

action_super :: (JavaObjectClass this_) => this_ -> String -> Bool -> JavaArray (String) -> IO (())
action_super object_ a1 a2 a3 = (action_impl (javaCast object_ :: Frame)) a1 a2 a3

action_impl :: Frame -> String -> Bool -> JavaArray (String) -> IO (())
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
                hoisted_N97603 <- jpure ((jindex parameters (0)))
                hoisted_N97591 <- (Frame.target this (hoisted_N97603))
                hoisted_N97658 <- jpure ((jindex parameters (1)))
                hoisted_N97674 <- jpure ((jindex parameters (1)))
                hoisted_N97638 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (hoisted_N97658) (hoisted_N97674))
                hoisted_N97694 <- (Frame.number this (jindex parameters (2)))
                Control.Monad.void (GDInstructionOperands.setCardId this (hoisted_N97591) (javaToString (hoisted_N97638)) (hoisted_N97694))
                javaReturn (())
            when (switchStart_ <= 1) $ do
                hoisted_N97776 <- jpure ((jget (this).base.state))
                hoisted_N97802 <- jpure ((jindex parameters (0)))
                hoisted_N97790 <- (Frame.target this (hoisted_N97802))
                hoisted_N97832 <- jpure ((jindex parameters (2)))
                hoisted_N97820 <- (Frame.text this (hoisted_N97832))
                hoisted_N97885 <- jpure ((jindex parameters (3)))
                hoisted_N97873 <- (Frame.number this (hoisted_N97885))
                hoisted_N97915 <- jpure ((jindex parameters (4)))
                hoisted_N97903 <- (Frame.text this (hoisted_N97915))
                hoisted_N97933 <- (GDInstructionState.sceneTime ((jget (this).base.state)))
                hoisted_N97978 <- jpure ((jindex parameters (5)))
                hoisted_N97966 <- (Frame.number this (hoisted_N97978))
                hoisted_N98003 <- (Frame.truth this (jindex parameters (6)))
                Control.Monad.void (GDPositionTweens.startSize ((jget (hoisted_N97776).tweens)) (hoisted_N97790) (hoisted_N97820) (Data.List.isSuffixOf "WidthTween2" type_) (hoisted_N97873) (hoisted_N97903) (hoisted_N97933) (jd2l ((1000.0 * hoisted_N97966))) (hoisted_N98003))
                javaReturn (())
            when (switchStart_ <= 2) $ do
                hoisted_N98088 <- jpure ((jindex parameters (0)))
                hoisted_N98069 <- (GDGameLayer.textStyle ((jio (Frame.target this (hoisted_N98088)))))
                hoisted_N98125 <- (Frame.text this (jindex parameters (1)))
                assignedValue <- (GDRichText.rgb (hoisted_N98125))
                jset (hoisted_N98069).color (assignedValue)
                javaReturn (())
            when (switchStart_ <= 3) $ do
                hoisted_N98211 <- jpure ((jindex parameters (0)))
                hoisted_N98192 <- (GDGameLayer.textStyle ((jio (Frame.target this (hoisted_N98211)))))
                hoisted_N98248 <- jpure ((jindex parameters (1)))
                jset (hoisted_N98192).shadow (((jtoObject ("yes") == jtoObject ((hoisted_N98248))) || (Prelude.map Data.Char.toLower (jindex parameters (1)) == "true")))
                javaReturn (())
            when (switchStart_ <= 4) $ do
                assignedValue <- (GDGameLayer.textStyle ((jio (Frame.target this (jindex parameters (0))))))
                jset outline (assignedValue)
                hoisted_N98411 <- (Frame.text this (jindex parameters (1)))
                assignedValue <- (GDRichText.rgb (hoisted_N98411))
                jset ((jget outline)).outline (assignedValue)
                hoisted_N98471 <- (Frame.number this (jindex parameters (2)))
                jset ((jget outline)).outlineWidth ((jd2i hoisted_N98471))
                javaReturn (())
            when (switchStart_ <= 5) $ do
                assignedValue <- (GDGameLayer.textStyle ((jio (Frame.target this (jindex parameters (0))))))
                jset shadow (assignedValue)
                hoisted_N98615 <- (Frame.text this (jindex parameters (1)))
                assignedValue <- (GDRichText.rgb (hoisted_N98615))
                jset ((jget shadow)).shadowColor (assignedValue)
                hoisted_N98675 <- (Frame.number this (jindex parameters (3)))
                jset ((jget shadow)).distance ((jd2i hoisted_N98675))
                assignedValue <- (Frame.number this (jindex parameters (4)))
                jset ((jget shadow)).direction (assignedValue)
                javaReturn (())
            when (switchStart_ <= 6) $ do
                hoisted_N98819 <- jpure ((jindex parameters (0)))
                hoisted_N98800 <- (GDGameLayer.textStyle ((jio (Frame.target this (hoisted_N98819)))))
                hoisted_N98863 <- (Frame.number this (jindex parameters (2)))
                jset (hoisted_N98800).size ((jmax (1) (jd2i hoisted_N98863)))
                javaReturn (())
            when (switchStart_ <= 7) $ do
                assignedValue <- (Frame.target this (jindex parameters (0)))
                jset label (assignedValue)
                assignedValue <- (Frame.text this (jindex parameters (2)))
                jset content (assignedValue)
                hoisted_N99037 <- jpure ((jindex parameters (1)))
                Control.Monad.void (GDGameLayer.setText ((jget label)) (if (jtoObject ("+") == jtoObject ((hoisted_N99037))) then (jconcatStrings [((jio (GDGameLayer.text ((jget label))))), ((jget content))]) else (jget content)))
                javaReturn (())
            when (switchStart_ <= 8) $ do
                jset eventAction (jforceString ((if (type_ == "SetX") then "MettreX" else (if (type_ == "SetY") then "MettreY" else (if (type_ == "TiledSpriteObject::Opacity") then "Opacity" else type_)))))
                assignedValue <- (Arrays.copyOf parameters (jlength parameters))
                jset actionArgs (assignedValue)
                when ((type_ == "SetX") || (type_ == "SetY")) $ do
                    hoisted_N99404 <- (Frame.number this (jindex parameters (2)))
                    jsetIndex ((jget actionArgs)) (2) (jforceString ((javaToString (hoisted_N99404))))
                assignedValue <- (GDInstruction.new_6 (jget (this).base.scene) (jget (this).base.game) (jnewArray (0) javaNull) (jget eventAction) False (jget actionArgs))
                jset action (assignedValue)
                Control.Monad.void (HashMap.putAll ((jget (javaCast ((jget action)) :: GDInstructionOperands.GDInstructionOperands).arguments)) (jget (this).base.arguments))
                Control.Monad.void (GDInstruction.execute_j0 ((jget action)))
                javaReturn (())
            when (switchStart_ <= 9) $ do
                assignedValue <- (Frame.target this (jindex parameters (0)))
                jset turning (assignedValue)
                hoisted_N99695 <- jpure ((jindex parameters (1)))
                hoisted_N99683 <- (Frame.number this (hoisted_N99695))
                hoisted_N99713 <- (GDObject.angle_j0 ((jget ((jget turning)).gdObject)))
                assignedValue <- (Math.iEEEremainder (hoisted_N99683 - (Prelude.fromIntegral hoisted_N99713)) (360.0))
                jset difference (assignedValue)
                hoisted_N99771 <- (Frame.number this (jindex parameters (2)))
                jset speedLimit ((Prelude.abs (hoisted_N99771)))
                jset maxTurn ((if ((jget speedLimit) == 0.0) then 180 else ((jget speedLimit) * (jio (GDUtil.timeDelta ((jget (this).base.util)))))))
                hoisted_N99887 <- jpure ((jget (this).base.state))
                Control.Monad.void (GDEventForces.rotate ((jget (hoisted_N99887).eventForces)) (jget turning) (jmax (Prelude.negate (jget maxTurn)) (jmin (jget maxTurn) (jget difference))))
                javaReturn (())
            when (switchStart_ <= 10) $ do
                assignedValue <- (Frame.target this (jindex parameters (0)))
                jset rotated (assignedValue)
                hoisted_N100086 <- (Frame.number this (jindex parameters (2)))
                Control.Monad.void (GDObject.setAngle_j2 ((jget ((jget rotated)).gdObject)) (Prelude.fromInteger (jnumericInteger (jroundd (hoisted_N100086)))) (jget rotated))
                javaReturn (())
            when (switchStart_ <= 11) $ do
                assignedValue <- (Frame.target this (jindex parameters (0)))
                jset aimed (assignedValue)
                hoisted_N100232 <- jpure ((jindex parameters (1)))
                hoisted_N100220 <- (Frame.number this (hoisted_N100232))
                hoisted_N100250 <- (GDObject.centerX ((jget ((jget aimed)).gdObject)))
                jset dx ((hoisted_N100220 - (Prelude.fromIntegral hoisted_N100250)))
                hoisted_N100301 <- jpure ((jindex parameters (2)))
                hoisted_N100289 <- (Frame.number this (hoisted_N100301))
                hoisted_N100319 <- (GDObject.centerY ((jget ((jget aimed)).gdObject)))
                jset dy ((hoisted_N100289 - (Prelude.fromIntegral hoisted_N100319)))
                when (((jget dx) == 0.0) && ((jget dy) == 0.0)) $ do
                    javaReturn (())
                jset direction (((atan2 ((jget dy)) ((jget dx))) * 180 / pi))
                if ("AddForceTowardPosition" == type_) then do
                    hoisted_N100956 <- jpure ((jget (this).base.state))
                    hoisted_N100986 <- (Frame.number this (jindex parameters (3)))
                    Control.Monad.void (GDEventForces.add ((jget (hoisted_N100956).eventForces)) (jget aimed) (jget direction) (hoisted_N100986))
                else do
                    current <- (fmap Prelude.fromIntegral (GDObject.angle_j0 ((jget ((jget aimed)).gdObject))))
                    hoisted_N100581 <- (Frame.number this (jindex parameters (3)))
                    speed <- jpure ((Prelude.abs (hoisted_N100581)))
                    limit <- jpure ((if (speed == 0.0) then 180 else (speed * (jio (GDUtil.timeDelta ((jget (this).base.util)))))))
                    turn <- (Math.iEEEremainder ((jget direction) - current) 360)
                    Control.Monad.void (GDObject.setAngle_j2 ((jget ((jget aimed)).gdObject)) (Prelude.fromInteger (jnumericInteger (jroundd (current + (jmax (Prelude.negate limit) (jmin (limit) (turn))))))) (jget aimed))
                javaReturn (())
            when (switchStart_ <= 12) $ do
                hoisted_N101058 <- jpure ((jget (this).base.state))
                hoisted_N101084 <- jpure ((jindex parameters (0)))
                hoisted_N101072 <- (Frame.target this (hoisted_N101084))
                hoisted_N101114 <- jpure ((jindex parameters (1)))
                hoisted_N101102 <- (Frame.number this (hoisted_N101114))
                hoisted_N101132 <- (Frame.number this (jindex parameters (2)))
                Control.Monad.void (GDEventForces.add ((jget (hoisted_N101058).eventForces)) (hoisted_N101072) (hoisted_N101102) (hoisted_N101132))
                javaReturn (())
            when (switchStart_ <= 13) $ do
                hoisted_N101214 <- jpure ((jget (this).base.state))
                hoisted_N101228 <- (Frame.target this (jindex parameters (0)))
                Control.Monad.void (GDEventForces.stop ((jget (hoisted_N101214).eventForces)) (hoisted_N101228))
                javaReturn (())
            when (switchStart_ <= 14) $ do
                (Frame.hasBehaviorField this (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N101340 <- (Frame.target this "Object")
                    hoisted_N101333 <- jpure ((jget (hoisted_N101340).gdObject))
                    hoisted_N101359 <- (Frame.fieldPath this (jindex parameters (0)))
                    Control.Monad.void (Frame.assign_j4 this (hoisted_N101333) (hoisted_N101359) (jindex parameters (1)) (jindex parameters (2)))
                    javaReturn (())
                Control.Monad.void (Frame.assign_j3 this (jindex parameters (0)) (jindex parameters (1)) (jindex parameters (2)))
                javaReturn (())
            when (switchStart_ <= 15) $ do
                (Frame.hasBehaviorField this (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N101583 <- (Frame.target this "Object")
                    hoisted_N101576 <- jpure ((jget (hoisted_N101583).gdObject))
                    hoisted_N101614 <- jpure ((jindex parameters (0)))
                    hoisted_N101602 <- (Frame.fieldPath this (hoisted_N101614))
                    hoisted_N101632 <- (Frame.truth this (jindex parameters (1)))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N101576) (hoisted_N101602) (hoisted_N101632))
                    javaReturn (())
                throwIO JavaBreak
            when (switchStart_ <= 16) $ do
                when ((Prelude.not (jio (Frame.hasBehaviorField this (jindex parameters (0))))) && (jtoObject ("=") == jtoObject ((jindex parameters (1))))) $ do
                    hoisted_N101792 <- jpure ((jget (this).base.scene))
                    hoisted_N101815 <- jpure ((jindex parameters (0)))
                    hoisted_N101803 <- (Frame.indexedPath this (hoisted_N101815))
                    hoisted_N101833 <- (Frame.text this (jindex parameters (2)))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N101792 (hoisted_N101803) (hoisted_N101833))
                    javaReturn (())
                (Frame.hasBehaviorField this (jindex parameters (0))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N101944 <- jpure ((jindex parameters (1)))
                    prefix <- newIORef =<< jpure ((if (jtoObject ("+") == jtoObject ((hoisted_N101944))) then (javaToString (jio (Frame.behaviorField this (jindex parameters (0))))) else ""))
                    hoisted_N102062 <- (Frame.target this "Object")
                    hoisted_N102055 <- jpure ((jget (hoisted_N102062).gdObject))
                    hoisted_N102093 <- jpure ((jindex parameters (0)))
                    hoisted_N102081 <- (Frame.fieldPath this (hoisted_N102093))
                    hoisted_N102123 <- (Frame.text this (jindex parameters (2)))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N102055) (hoisted_N102081) (jconcatStrings [((jget prefix)), (hoisted_N102123)]))
                    javaReturn (())
                throwIO JavaBreak
            when (switchStart_ <= 17) $ do
                Control.Monad.void (GDGlobals.playExtensionSound_j1 ((jget (this).base.game)) (jindex parameters (1)))
                javaReturn (())
            when (switchStart_ <= 18) $ do
                jset operation (jforceString ((if ("CopyArgumentToVariable" == type_) then "CopyArgumentToVariable2" else type_)))
                jset copyOut (((type_ == "CopyVariableToArgument") || (type_ == "CopyVariableToArgument2")))
                jset operands ((if (jget copyOut) then (jarrayFromList [(jindex parameters (0)), (jio (Frame.indexedPath this (jindex parameters (1))))]) else parameters))
                assignedValue <- (GDInstruction.new_6 (jget (this).base.scene) (jget (this).base.game) (jnewArray (0) javaNull) (jget operation) False (jget operands))
                jset instruction (assignedValue)
                Control.Monad.void (HashMap.putAll ((jget (javaCast ((jget instruction)) :: GDInstructionOperands.GDInstructionOperands).arguments)) (jget (this).base.arguments))
                Control.Monad.void (GDInstruction.execute_j0 ((jget instruction)))
                javaReturn (())
            when (switchStart_ <= 19) $ do
                hoisted_N102778 <- (Frame.text this (jindex parameters (1)))
                Control.Monad.void (GDInstructionState.resetTimer ((jget (this).base.state)) (hoisted_N102778))
                javaReturn (())
            when (switchStart_ <= 20) $ do
                hoisted_N102853 <- (Frame.text this (jindex parameters (1)))
                Control.Monad.void (GDInstructionState.removeTimer ((jget (this).base.state)) (hoisted_N102853))
                javaReturn (())
            when (switchStart_ <= 21) $ do
                hoisted_N102920 <- jpure ((jget (this).base.game))
                hoisted_N102931 <- (Frame.indexedPath this (jindex parameters (0)))
                Control.Monad.void (Frame.assign_j4 this hoisted_N102920 (hoisted_N102931) (jindex parameters (1)) (jindex parameters (2)))
                javaReturn (())
            when (switchStart_ <= 22) $ do
                do
                    path <- (Frame.indexedPath this (jindex parameters (0)))
                    hoisted_N103122 <- jpure ((jindex parameters (1)))
                    before <- jpure ((if ((jtoObject ("+") == jtoObject ((hoisted_N103122))) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget (this).base.game) path))) then (jio (Any.toString ((jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget (this).base.game) path))))) else ""))
                    hoisted_N103275 <- jpure ((jget (this).base.game))
                    hoisted_N103306 <- (Frame.text this (jindex parameters (2)))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N103275 path (jconcatStrings [(before), (hoisted_N103306)]))
                    javaReturn (())
            when (switchStart_ <= 23) $ do
                hoisted_N103384 <- jpure ((jget (this).base.game))
                hoisted_N103407 <- jpure ((jindex parameters (0)))
                hoisted_N103395 <- (Frame.indexedPath this (hoisted_N103407))
                hoisted_N103425 <- (Frame.truth this (jindex parameters (1)))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N103384 (hoisted_N103395) (hoisted_N103425))
                javaReturn (())
            when (switchStart_ <= 24) $ do
                hoisted_N103512 <- jpure ((jindex parameters (0)))
                hoisted_N103500 <- (Frame.target this (hoisted_N103512))
                hoisted_N103530 <- (Frame.text this (jindex parameters (1)))
                Control.Monad.void (GDInstructionState.resetObjectTimer ((jget (this).base.state)) (hoisted_N103500) (hoisted_N103530))
                javaReturn (())
            when (switchStart_ <= 25) $ do
                hoisted_N103617 <- jpure ((jindex parameters (0)))
                hoisted_N103605 <- (Frame.target this (hoisted_N103617))
                hoisted_N103635 <- (Frame.text this (jindex parameters (1)))
                Control.Monad.void (GDInstructionState.removeObjectTimer ((jget (this).base.state)) (hoisted_N103605) (hoisted_N103635))
                javaReturn (())
            when (switchStart_ <= 26) $ do
                assignedValue <- (Frame.truth this (jindex parameters (0)))
                jset (this).returned (assignedValue)
                jset (this).hasReturn (True)
                javaReturn (())
            when (switchStart_ <= 27) $ do
                assignedValue <- (Frame.text this (jindex parameters (0)))
                jset (this).returned (assignedValue)
                jset (this).hasReturn (True)
                javaReturn (())
            when (switchStart_ <= 28) $ do
                assignedValue <- (GDInstruction.new_6 (jget (this).base.scene) (jget (this).base.game) (jnewArray (0) javaNull) type_ False parameters)
                jset effect (assignedValue)
                Control.Monad.void (HashMap.putAll ((jget (javaCast ((jget effect)) :: GDInstructionOperands.GDInstructionOperands).arguments)) (jget (this).base.arguments))
                Control.Monad.void (GDInstruction.execute_j0 ((jget effect)))
                javaReturn (())
            when (switchStart_ <= 29) $ do
                hoisted_N104080 <- jpure ((jget (this).base.scene))
                hoisted_N104103 <- jpure ((jindex parameters (0)))
                hoisted_N104091 <- (Frame.indexedPath this (hoisted_N104103))
                hoisted_N104121 <- (Frame.truth this (jindex parameters (1)))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) hoisted_N104080 (hoisted_N104091) (hoisted_N104121))
                javaReturn (())
            when (switchStart_ <= 30) $ do
                jset name (jforceString ((jindex parameters (1))))
                (HashMap.containsKey ((jget (this).factories)) (jget name)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("No creation binding for "), ((jget name))])))
                hoisted_N104298 <- (HashMap.get ((jget (this).factories)) (jget name))
                hoisted_N104330 <- jpure ((jget (this).base.state))
                hoisted_N104356 <- jpure ((jindex parameters (2)))
                hoisted_N104344 <- (Frame.number this (hoisted_N104356))
                hoisted_N104394 <- jpure ((jindex parameters (3)))
                hoisted_N104382 <- (Frame.number this (hoisted_N104394))
                hoisted_N104417 <- (Frame.text this (jindex parameters (4)))
                assignedValue <- (GDExtensionObjectList.create hoisted_N104298 hoisted_N104330 (jd2i hoisted_N104344) (jd2i hoisted_N104382) (hoisted_N104417))
                jset created (assignedValue)
                Control.Monad.void (ArrayList.add ((jio (Frame.layers this (jget name)))) (jget created))
                Control.Monad.void (Frame.select this (jget name) (jget created))
                javaReturn (())
            when (switchStart_ <= 31) $ do
                assignedValue <- (Frame.target this (jindex parameters (0)))
                jset target (assignedValue)
                hoisted_N104613 <- (Frame.number this (jindex parameters (2)))
                jset size ((jd2i hoisted_N104613))
                when (Prelude.not (jtoObject ("=") == jtoObject ((jindex parameters (1))))) $ do
                    javaThrow ((JavaException "UnsupportedOperationException" (jconcatStrings [(type_), (" "), ((jindex parameters (1)))])))
                Control.Monad.void (GDObject.updateSize ((jget ((jget target)).gdObject)) (if (type_ == "ChangeWidth") then (jget size) else (jget ((jget ((jget target)).gdObject)).width)) (if (type_ == "ChangeHeight") then (jget size) else (jget ((jget ((jget target)).gdObject)).height)))
                Control.Monad.void (GDGameLayer.updateSize ((jget target)))
                javaReturn (())
            when (switchStart_ <= 32) $ do
                (Frame.layers this (jindex parameters (0))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \anyType -> javaIteration (pure ()) $ do
                    (GDGameLayer.isDestroyed ((jget anyType))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                        Control.Monad.void (GDGameLayer.setDestroyed ((jget anyType)) True)
                Control.Monad.void (ArrayList.clear ((jio (Frame.layers this (jindex parameters (0))))))
                when ((jtoObject ("Object") == jtoObject ((jindex parameters (0)))) && (jio (HashMap.containsKey ((jget (this).base.arguments)) "Behavior"))) $ do
                    jset (this).receiverDeleted (True)
                Control.Monad.void (HashMap.remove ((jget (this).base.arguments)) (jindex parameters (0)))
                javaReturn (())
            when (switchStart_ <= 33) $ do
                hoisted_N105326 <- jpure ((jget (this).base.state))
                hoisted_N105352 <- jpure ((jindex parameters (0)))
                hoisted_N105340 <- (Frame.target this (hoisted_N105352))
                Control.Monad.void (GDTopDownMotion.control ((jget (hoisted_N105326).topDown)) (hoisted_N105340) (Prelude.take (((jint ((Prelude.length type_) - 3))) - ((jint ((jstringIndexOf type_ "::Simulate" 0) + 10)))) (Prelude.drop ((jint ((jstringIndexOf type_ "::Simulate" 0) + 10))) type_)))
                javaReturn (())
            when (switchStart_ <= 34) $ do
                hoisted_N105498 <- jpure ((jget (this).base.state))
                hoisted_N105524 <- jpure ((jindex parameters (0)))
                hoisted_N105512 <- (Frame.target this (hoisted_N105524))
                Control.Monad.void (GDPlatformMotion.control ((jget (hoisted_N105498).platforms)) (hoisted_N105512) (if (Data.List.isSuffixOf "RightKey" type_) then "Right" else "Left"))
                javaReturn (())
            when (switchStart_ <= 35) $ do
                hoisted_N105616 <- jpure ((jget (this).base.state))
                hoisted_N105642 <- jpure ((jindex parameters (0)))
                hoisted_N105630 <- (Frame.target this (hoisted_N105642))
                hoisted_N105660 <- (Frame.number this (jindex parameters (3)))
                Control.Monad.void (GDPlatformMotion.setMaximumSpeed ((jget (hoisted_N105616).platforms)) (hoisted_N105630) (hoisted_N105660))
                javaReturn (())
            when (switchStart_ <= 36) $ do
                hoisted_N105729 <- jpure ((jget (this).base.state))
                hoisted_N105755 <- jpure ((jindex parameters (0)))
                hoisted_N105743 <- (Frame.target this (hoisted_N105755))
                hoisted_N105773 <- (Frame.truth this (jindex parameters (2)))
                Control.Monad.void (GDPlatformMotion.ignoreControls ((jget (hoisted_N105729).platforms)) (hoisted_N105743) (hoisted_N105773))
                javaReturn (())
            when (switchStart_ <= 37) $ do
                hoisted_N105842 <- jpure ((jget (this).base.state))
                hoisted_N105868 <- jpure ((jindex parameters (0)))
                hoisted_N105856 <- (Frame.target this (hoisted_N105868))
                hoisted_N105899 <- (Frame.text this (jindex parameters (2)))
                Control.Monad.void (GDPlatformMotion.jumpThrough ((jget (hoisted_N105842).platforms)) (hoisted_N105856) ("Jumpthru" == (hoisted_N105899)))
                javaReturn (())
            when (switchStart_ <= 38) $ do
                hoisted_N106008 <- jpure ((jindex parameters (0)))
                hoisted_N105996 <- (Frame.target this (hoisted_N106008))
                hoisted_N105989 <- jpure ((jget (hoisted_N105996).gdObject))
                hoisted_N106027 <- jpure ((jindex parameters (1)))
                hoisted_N106043 <- (Frame.truth this (jindex parameters (2)))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N105989) (hoisted_N106027) (hoisted_N106043))
                javaReturn (())
            when (switchStart_ <= 39) $ do
                (Frame.layers this (jindex parameters (1))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \other -> javaIteration (pure ()) $ do
                    hoisted_N106118 <- (Frame.target this (jindex parameters (0)))
                    Control.Monad.void (Frame.separate this (hoisted_N106118) (jget other))
                javaReturn (())
            when (switchStart_ <= 40) $ do
                assignedValue <- (Frame.target this (jindex parameters (0)))
                jset ownerLayer (assignedValue)
                assignedValue <- (Frame.indexedPath this (jindex parameters (1)))
                jset fieldName (assignedValue)
                hoisted_N106351 <- jpure ((jindex parameters (2)))
                jset prefix (jforceString ((if ((jtoObject ("+") == jtoObject ((hoisted_N106351))) && (jio (GDInstructionVariables.has ((jget (this).base.variables)) (jget ((jget ownerLayer)).gdObject) (jget fieldName)))) then (javaToString (jio (GDInstructionVariables.get ((jget (this).base.variables)) (jget ((jget ownerLayer)).gdObject) (jget fieldName)))) else "")))
                hoisted_N106509 <- jpure ((jget ((jget ownerLayer)).gdObject))
                hoisted_N106545 <- (Frame.text this (jindex parameters (3)))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N106509) (jget fieldName) (jconcatStrings [((jget prefix)), (hoisted_N106545)]))
                javaReturn (())
            when (switchStart_ <= 41) $ do
                hoisted_N106633 <- (Frame.target this (jindex parameters (0)))
                Control.Monad.void (Frame.assign_j4 this (jget (hoisted_N106633).gdObject) (jindex parameters (1)) (jindex parameters (2)) (jindex parameters (3)))
                javaReturn (())
            when (switchStart_ <= 42) $ do
                throwIO JavaBreak
        when (Data.List.isPrefixOf "PrimitiveDrawing::" type_) $ do
            Control.Monad.void (Frame.draw this (Prelude.drop (Prelude.length "PrimitiveDrawing::") type_) parameters)
            javaReturn (())
        when ((((type_ == "Montre") || (type_ == "Cache")) || (type_ == "Show")) || (type_ == "Hide")) $ do
            hoisted_N106965 <- jpure ((jindex parameters (0)))
            hoisted_N106953 <- (Frame.target this (hoisted_N106965))
            Control.Monad.void (GDGameLayer.setVisible hoisted_N106953 ((type_ == "Montre") || (type_ == "Show")))
            javaReturn (())
        separator <- jpure ((jstringLastIndexOf type_ "::"))
        when (separator > 0) $ do
            member <- jpure ((Prelude.drop (jint (separator + 2)) type_))
            when ((Data.List.isPrefixOf "SetProperty" member) && ((jlength parameters) == 3)) $ do
                hoisted_N107289 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (jindex parameters (1)) (jindex parameters (1)))
                behavior <- jpure ((javaToString (hoisted_N107289)))
                path <- (Frame.propertyPath this behavior (Prelude.drop (Prelude.length "SetProperty") member))
                hoisted_N107490 <- jpure ((jindex parameters (0)))
                hoisted_N107478 <- (Frame.target this (hoisted_N107490))
                hoisted_N107471 <- jpure ((jget (hoisted_N107478).gdObject))
                hoisted_N107517 <- (Frame.truth this (jindex parameters (2)))
                Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) (hoisted_N107471) path (hoisted_N107517))
                javaReturn (())
            when ((Data.List.isPrefixOf "SetProperty" member) && ((jlength parameters) == 4)) $ do
                hoisted_N107652 <- (HashMap.getOrDefault ((jget (this).base.arguments)) (jindex parameters (1)) (jindex parameters (1)))
                behavior <- jpure ((javaToString (hoisted_N107652)))
                path <- (Frame.propertyPath this behavior (Prelude.drop (Prelude.length "SetProperty") member))
                hoisted_N107836 <- (Frame.target this (jindex parameters (0)))
                owner <- jpure ((jget (hoisted_N107836).gdObject))
                if (javaInstanceOf (jio (GDInstructionVariables.get ((jget (this).base.variables)) owner path)) "String") then do
                    hoisted_N108053 <- (Frame.text this (jindex parameters (3)))
                    Control.Monad.void (GDInstructionVariables.set ((jget (this).base.variables)) owner path (hoisted_N108053))
                else do
                    Control.Monad.void (Frame.assign_j4 this owner path (jindex parameters (2)) (jindex parameters (3)))
                javaReturn (())
            when (((jlength parameters) >= 4) && ((jindex parameters (2)) == "=")) $ do
                node <- (GDGlobals.extensionNode ((jget (this).base.game)) (jconcatStrings [((jstringReplace type_ "::" "__")), ("GDNode")]) (jget (this).registry))
                hoisted_N108305 <- jpure ((jindex parameters (0)))
                hoisted_N108293 <- (Frame.target this (hoisted_N108305))
                hoisted_N108323 <- jpure ((jindex parameters (1)))
                hoisted_N108356 <- (Frame.number this (jindex parameters (3)))
                objects <- jpure ((jarrayFromList [(jtoObject this), (jtoObject hoisted_N108293), (jtoObject hoisted_N108323), (jtoObject (Prelude.realToFrac (hoisted_N108356) :: Double))]))
                Control.Monad.void (GDNode.processExtensionParams node objects (jnewArray (4) 0 :: JavaArray (Int)) (jnewArray (4) 0 :: JavaArray (Int64)) (jnewArray (4) 0.0 :: JavaArray (Float)))
                javaReturn (())
        when (Data.List.isPrefixOf (jconcatStrings [((jget (this).extension)), ("::")]) type_) $ do
            Control.Monad.void (Frame.dispatch this type_ parameters)
            javaReturn (())
        javaThrow ((JavaException "UnsupportedOperationException" (jconcatStrings [("Extension action "), (type_)])))
    pure ()


-- throws Exception
setResult :: (JavaObjectClass this_) => this_ -> String -> IO (())
setResult object_ a1 = jmethod object_ "setResult" (\() -> (setResult_impl (javaCast object_ :: Frame))) () a1

setResult_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setResult_super object_ a1 = (setResult_impl (javaCast object_ :: Frame)) a1

setResult_impl :: Frame -> String -> IO (())
setResult_impl this !expression = do
        assignedValue <- (Frame.number this expression)
        jset (this).result (assignedValue)
        pure ()


