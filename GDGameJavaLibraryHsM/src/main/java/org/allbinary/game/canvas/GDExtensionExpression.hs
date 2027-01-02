{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDExtensionExpression (module GDExtensionExpression, module GDNode) where

import GDNode hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, processExtensionParams, processExtensionParams_super, processExtensionParams_impl, applyTo, applyTo_super, applyTo_impl, processBehavior, processBehavior_super, processBehavior_impl, contains, contains_super, contains_impl, hasSelection, hasSelection_super, hasSelection_impl, initializeBehavior, initializeBehavior_super, initializeBehavior_impl, stepBehavior, stepBehavior_super, stepBehavior_impl, operatorGetter, operatorGetter_super, operatorGetter_impl, numericParameter, numericParameter_super, numericParameter_impl, evaluate, evaluate_super, evaluate_impl, getReturnValue, getReturnValue_super, getReturnValue_impl, game, registry, names, result)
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
import qualified GDGlobals -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified GDExtensionExpressionFrame -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified Entry -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified GDExtensionObjectList -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified StringBuilder -- same package or java.lang
import qualified GDShadowClones -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified Class -- same package or java.lang
import qualified GDObject -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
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

default (Int, Int64, Double)

data GDExtensionExpression = GDExtensionExpression
    { header_ :: JavaHeader
    , base :: GDNode.GDNode
    , game :: IORef (GDGlobals.GDGlobals)
    , registry :: IORef (Any.Any)
    , names :: IORef (JavaArray (String))
    , result :: IORef (Any.Any)
    }

instance JavaNull GDExtensionExpression where
    javaNull = javaNullRecord "GDExtensionExpression"

instance JavaEquals GDExtensionExpression where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDExtensionExpression where
    (==) = jrecordEquals

instance JavaObjectClass GDExtensionExpression where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDExtensionExpression"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDNode.GDNode) a => JavaFieldOf.JFieldOf n GDExtensionExpression a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDGlobals.GDGlobals)) => JavaFieldOf.JFieldOf "game" GDExtensionExpression a where
    jfieldOf object = object.game

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "registry" GDExtensionExpression a where
    jfieldOf object = object.registry

instance (a ~ (JavaArray (String))) => JavaFieldOf.JFieldOf "names" GDExtensionExpression a where
    jfieldOf object = object.names

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "result" GDExtensionExpression a where
    jfieldOf object = object.result

newRecord_ :: IO GDExtensionExpression
newRecord_ = do
    base <- GDNode.newRecord_
    let header_ = base.header_
    game <- newIORef javaNull
    registry <- newIORef javaNull
    names <- newIORef javaNull
    result <- newIORef javaNull
    let this = GDExtensionExpression header_ base game registry names result
    jregisterLevel header_ this
    jregisterMethod header_ "processExtensionParams" (\() -> processExtensionParams_impl this)
    jregisterMethod header_ "applyTo" (\() -> applyTo_impl this)
    jregisterMethod header_ "processBehavior" (\() -> processBehavior_impl this)
    jregisterMethod header_ "initializeBehavior" (\() -> initializeBehavior_impl this)
    jregisterMethod header_ "stepBehavior" (\() -> stepBehavior_impl this)
    jregisterMethod header_ "operatorGetter" (\() -> operatorGetter_impl this)
    jregisterMethod header_ "numericParameter" (\() -> numericParameter_impl this)
    jregisterMethod header_ "evaluate" (\() -> evaluate_impl this)
    jregisterMethod header_ "getReturnValue" (\() -> getReturnValue_impl this)
    pure this

initFields_ :: GDExtensionExpression -> IO ()
initFields_ this = do
    jset this.result ((jtoObject ((0) :: Int)))
    pure ()

new_4 :: (JavaObjectClass o3) => Int -> GDGlobals.GDGlobals -> o3 -> JavaArray (String) -> IO GDExtensionExpression
new_4 id game registryObject_ names = do
    this <- newRecord_
    init_4 this id game registryObject_ names
    pure this

init_4 :: (JavaObjectClass o3) => GDExtensionExpression -> Int -> GDGlobals.GDGlobals -> o3 -> JavaArray (String) -> IO ()
init_4 this id game registryObject_ names = do
        let registry = jtoObject registryObject_
        GDNode.init_1 this.base (id)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).game (game)
        jset (this).names (names)
        jset (this).registry (jtoObject (registry))
        pure ()


processExtensionParams :: (JavaObjectClass this_) => this_ -> JavaArray (Any.Any) -> JavaArray (Int) -> JavaArray (Int64) -> JavaArray (Float) -> IO (Bool)
processExtensionParams object_ a1 a2 a3 a4 = jmethod object_ "processExtensionParams" (\() -> (processExtensionParams_impl (javaCast object_ :: GDExtensionExpression))) () a1 a2 a3 a4

processExtensionParams_super :: (JavaObjectClass this_) => this_ -> JavaArray (Any.Any) -> JavaArray (Int) -> JavaArray (Int64) -> JavaArray (Float) -> IO (Bool)
processExtensionParams_super object_ a1 a2 a3 a4 = (processExtensionParams_impl (javaCast object_ :: GDExtensionExpression)) a1 a2 a3 a4

processExtensionParams_impl :: GDExtensionExpression -> JavaArray (Any.Any) -> JavaArray (Int) -> JavaArray (Int64) -> JavaArray (Float) -> IO (Bool)
processExtensionParams_impl this objects ints longs floats = do
    javaCatchReturn $ do
        hoisted_N66321 <- (GDSceneGlobals.current)
        frame <- (GDExtensionExpressionFrame.new_3 (hoisted_N66321) (jget (this).game) (jget (this).registry))
        when (((objects /= javaNull) && ((jlength objects) > 0)) && (javaInstanceOf (jindex objects (0)) "HashMap")) $ do
            (HashMap.entrySet (((javaCast (jindex objects (0)) :: HashMap.HashMap)))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: Entry.Entry) >>= \entry -> javaIteration (pure ()) $ do
                when (javaInstanceOf (jio (Entry.getValue ((jget entry)))) "GDGameLayer") $ do
                    hoisted_N66578 <- (Entry.getKey ((jget entry)))
                    hoisted_N66597 <- (Entry.getValue ((jget entry)))
                    Control.Monad.void (GDExtensionExpressionFrame.bind frame (javaToString (hoisted_N66578)) (hoisted_N66597))
        forM_ [1 .. (jlength (jget (this).names)) - 1] $ \i -> javaIteration (pure ()) $ do
            if (((objects /= javaNull) && (i < (jlength objects))) && ((jindex objects (i)) /= javaNull)) then do
                Control.Monad.void (GDExtensionExpressionFrame.bind frame (jindex ((jget (this).names)) (i)) (jindex objects (i)))
            else when ((ints /= javaNull) && (i < (jlength ints))) $ do
                hoisted_N66931 <- jpure ((jindex ((jget (this).names)) (i)))
                Control.Monad.void (GDExtensionExpressionFrame.bind frame (hoisted_N66931) ((jindex ints (i))))
        Control.Exception.handle (\(problem :: JavaException) -> do
            javaThrow ((JavaException "IllegalStateException" (Control.Exception.displayException problem)))
            ) $ do
            when (((objects /= javaNull) && ((jlength objects) > 0)) && (javaInstanceOf (jindex objects (0)) "")) $ do
                jpure ((javaCast (jindex objects (0)) :: JavaArray (JavaArray (String)))) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \entry -> javaIteration (pure ()) $ do
                    Control.Monad.void (GDExtensionExpressionFrame.defaultValue frame (jindex ((jget entry)) (0)) (jindex ((jget entry)) (1)) (jindex ((jget entry)) (2)))
            Control.Monad.void (GDExtensionExpression.evaluate this frame)
            hoisted_N67540 <- jpure ((jget (frame).hasReturn))
            jset (this).result (jtoObject ((if hoisted_N67540 then (javaCast (jget (frame).returned) :: JavaObject) else (javaCast (Prelude.realToFrac (jget (frame).result) :: Double) :: JavaObject))))
            javaReturn (True :: Bool)


-- throws Exception
applyTo :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> JavaArray (JavaArray (String)) -> IO (())
applyTo object_ a1 a2 a3 = jmethod object_ "applyTo" (\() -> (applyTo_impl (javaCast object_ :: GDExtensionExpression))) () a1 a2 a3

applyTo_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> JavaArray (JavaArray (String)) -> IO (())
applyTo_super object_ a1 a2 a3 = (applyTo_impl (javaCast object_ :: GDExtensionExpression)) a1 a2 a3

applyTo_impl :: GDExtensionExpression -> GDInstruction.GDInstruction -> GDGameLayer.GDGameLayer -> JavaArray (JavaArray (String)) -> IO (())
applyTo_impl this caller layer defaults = do
        args <- jpure ((jnewArray ((jlength (jget (this).names))) javaNull))
        jsetIndex args (0) ((jtoObject defaults))
        jsetIndex args (1) ((jtoObject layer))
        assignedValue <- (fmap jtoObject (GDInstruction.p caller 1))
        jsetIndex args (2) (assignedValue)
        forM_ [3 .. (jlength args) - 1] $ \i -> javaIteration (pure ()) $ do
            argument <- (GDInstruction.p caller (jint (i - 1)))
            (GDExtensionExpression.numericParameter this i) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                hoisted_N68319 <- (GDInstruction.n caller (jint (i - 1)))
                jsetIndex args (i) ((jtoObject (Prelude.realToFrac (hoisted_N68319) :: Double)))
            else do
                jsetIndex args (i) ((jtoObject argument))
        Control.Monad.void (GDExtensionExpression.processExtensionParams this args (jnewArray ((jlength args)) 0 :: JavaArray (Int)) (jnewArray ((jlength args)) 0 :: JavaArray (Int64)) (jnewArray ((jlength args)) 0.0 :: JavaArray (Float)))
        pure ()


-- throws Exception
processBehavior :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> JavaArray (String) -> JavaArray (String) -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> JavaArray (GDExtensionObjectList.GDExtensionObjectList) -> IO (Bool)
processBehavior object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "processBehavior" (\() -> (processBehavior_impl (javaCast object_ :: GDExtensionExpression))) () a1 a2 a3 a4 a5 a6

processBehavior_super :: (JavaObjectClass this_) => this_ -> GDSceneGlobals.GDSceneGlobals -> JavaArray (String) -> JavaArray (String) -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> JavaArray (GDExtensionObjectList.GDExtensionObjectList) -> IO (Bool)
processBehavior_super object_ a1 a2 a3 a4 a5 a6 = (processBehavior_impl (javaCast object_ :: GDExtensionExpression)) a1 a2 a3 a4 a5 a6

processBehavior_impl :: GDExtensionExpression -> GDSceneGlobals.GDSceneGlobals -> JavaArray (String) -> JavaArray (String) -> Int -> JavaArray (GDGameLayer.GDGameLayer) -> JavaArray (GDExtensionObjectList.GDExtensionObjectList) -> IO (Bool)
processBehavior_impl this scene params types !index picks factories = do
        frame <- (GDExtensionExpressionFrame.new_3 scene (jget (this).game) (jget (this).registry))
        layers <- (ArrayList.new_)
        jset (javaCast (frame) :: GDInstructionOperands.GDInstructionOperands).context (picks)
        Control.Monad.void (GDExtensionExpressionFrame.collect frame (jindex params (0)) layers)
        forM_ [0 .. (jio (ArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N68986 <- (ArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N68986 :: GDGameLayer.GDGameLayer))
            when ((index >= 0) && (i /= index)) $ do
                throwIO JavaContinue
            when ((((jlength picks) > 0) && (Prelude.not (jio (GDExtensionExpression.contains picks layer)))) && (jio (GDExtensionExpression.hasSelection picks layers))) $ do
                throwIO JavaContinue
            args <- jpure ((jnewArray ((jlength (jget (this).names))) javaNull))
            jsetIndex args (1) ((jtoObject layer))
            p <- newIORef =<< jpure (1 :: Int)
            fix $ \loop -> pure () >>= \() -> when (((jget p) < (jlength types)) && ((jget p) < (jlength params))) $ javaIteration (do { jset p (jint ((jget p) + 1)); loop }) $ do
                if ((((jtoObject ("objectListOrEmptyIfJustDeclared") == jtoObject ((jindex types ((jget p))))) || (jtoObject ("objectList") == jtoObject ((jindex types ((jget p))))))) && ((jlength factories) > 0)) then do
                    jsetIndex args ((jint ((jget p) + 1))) ((jtoObject (jindex factories (0))))
                else if (jtoObject ("expression") == jtoObject ((jindex types ((jget p))))) then do
                    hoisted_N69732 <- (GDExtensionExpressionFrame.number frame (jindex params ((jget p))))
                    jsetIndex args ((jint ((jget p) + 1))) ((jtoObject (Prelude.realToFrac (hoisted_N69732) :: Double)))
                else do
                    assignedValue <- (fmap jtoObject (GDExtensionExpressionFrame.text frame (jindex params ((jget p)))))
                    jsetIndex args ((jint ((jget p) + 1))) (assignedValue)
            when ((((jlength args) == (jint ((jlength types) + 2))) && (jtoObject ("Value") == jtoObject ((jindex ((jget (this).names)) ((jint ((jlength (jget (this).names)) - 1))))))) && ((jlength params) > (jlength types))) $ do
                valueIndex <- jpure ((if (jtoObject ("=") == jtoObject ((jindex params ((jint ((jlength types) - 1)))))) then (jlength types) else (jint ((jlength types) + 1))))
                when (valueIndex < (jlength params)) $ do
                    hoisted_N70391 <- jpure ((jlength args))
                    hoisted_N70438 <- (GDExtensionExpressionFrame.number frame (jindex params (valueIndex)))
                    jsetIndex args ((jint (hoisted_N70391 - 1))) ((jtoObject (Prelude.realToFrac (hoisted_N70438) :: Double)))
            Control.Monad.void (GDExtensionExpression.processExtensionParams this args (jnewArray ((jlength args)) 0 :: JavaArray (Int)) (jnewArray ((jlength args)) 0 :: JavaArray (Int64)) (jnewArray ((jlength args)) 0.0 :: JavaArray (Float)))
        jpure (True)


contains :: JavaArray (GDGameLayer.GDGameLayer) -> GDGameLayer.GDGameLayer -> IO (Bool)
contains picks layer = do
    javaCatchReturn $ do
        jpure (picks) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \picked -> javaIteration (pure ()) $ do
            readIORef picked >>= \javaGuardValue_ -> when (javaGuardValue_ == layer) $ do
                javaReturn (True :: Bool)
        jpure (False)


hasSelection :: JavaArray (GDGameLayer.GDGameLayer) -> ArrayList.ArrayList -> IO (Bool)
hasSelection picks layers = do
    javaCatchReturn $ do
        jpure (picks) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \picked -> javaIteration (pure ()) $ do
            (ArrayList.contains layers (jget picked)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                javaReturn (True :: Bool)
        jpure (False)


-- throws Exception
initializeBehavior :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> JavaArray (JavaArray (String)) -> IO (())
initializeBehavior object_ a1 a2 a3 = jmethod object_ "initializeBehavior" (\() -> (initializeBehavior_impl (javaCast object_ :: GDExtensionExpression))) () a1 a2 a3

initializeBehavior_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> JavaArray (JavaArray (String)) -> IO (())
initializeBehavior_super object_ a1 a2 a3 = (initializeBehavior_impl (javaCast object_ :: GDExtensionExpression)) a1 a2 a3

initializeBehavior_impl :: GDExtensionExpression -> BasicArrayList.BasicArrayList -> String -> JavaArray (JavaArray (String)) -> IO (())
initializeBehavior_impl this layers !behavior defaults = do
        hoisted_N71361 <- (GDSceneGlobals.current)
        variables <- jpure ((jget ((jget (hoisted_N71361).instructions)).variables))
        initialized <- jpure ((jconcatStrings [("__behavior."), (behavior), (".__initialized")]))
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N71498 <- (BasicArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N71498 :: GDGameLayer.GDGameLayer))
            (GDInstructionVariables.has variables (jget (layer).gdObject) initialized) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                throwIO JavaContinue
            parameters <- jpure ((jarrayFromList [(jtoObject defaults), (jtoObject layer), (jtoObject behavior)]))
            Control.Monad.void (GDExtensionExpression.processExtensionParams this parameters (jnewArray (3) 0 :: JavaArray (Int)) (jnewArray (3) 0 :: JavaArray (Int64)) (jnewArray (3) 0.0 :: JavaArray (Float)))
            hoisted_N71820 <- jpure ((jget (layer).gdObject))
            Control.Monad.void (GDInstructionVariables.set variables (hoisted_N71820) initialized (True))
        pure ()


stepBehavior :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> JavaArray (JavaArray (String)) -> IO (())
stepBehavior object_ a1 a2 a3 = jmethod object_ "stepBehavior" (\() -> (stepBehavior_impl (javaCast object_ :: GDExtensionExpression))) () a1 a2 a3

stepBehavior_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> String -> JavaArray (JavaArray (String)) -> IO (())
stepBehavior_super object_ a1 a2 a3 = (stepBehavior_impl (javaCast object_ :: GDExtensionExpression)) a1 a2 a3

stepBehavior_impl :: GDExtensionExpression -> BasicArrayList.BasicArrayList -> String -> JavaArray (JavaArray (String)) -> IO (())
stepBehavior_impl this layers !behavior defaults = do
        forM_ [0 .. (jio (BasicArrayList.size layers)) - 1] $ \i -> javaIteration (pure ()) $ do
            hoisted_N72104 <- (BasicArrayList.get layers i)
            layer <- jpure ((javaCast hoisted_N72104 :: GDGameLayer.GDGameLayer))
            (GDInstructionState.enabled ((jget ((jio (GDSceneGlobals.current))).instructions)) layer behavior) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                throwIO JavaContinue
            parameters <- jpure ((jarrayFromList [(jtoObject defaults), (jtoObject layer), (jtoObject behavior)]))
            Control.Monad.void (GDExtensionExpression.processExtensionParams this parameters (jnewArray (3) 0 :: JavaArray (Int)) (jnewArray (3) 0 :: JavaArray (Int64)) (jnewArray (3) 0.0 :: JavaArray (Float)))
        pure ()


operatorGetter :: (JavaObjectClass this_) => this_ -> IO (String)
operatorGetter object_ = jmethod object_ "operatorGetter" (\() -> (operatorGetter_impl (javaCast object_ :: GDExtensionExpression))) ()

operatorGetter_super :: (JavaObjectClass this_) => this_ -> IO (String)
operatorGetter_super object_ = (operatorGetter_impl (javaCast object_ :: GDExtensionExpression))

operatorGetter_impl :: GDExtensionExpression -> IO (String)
operatorGetter_impl this = do
        jpure ("")


numericParameter :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
numericParameter object_ a1 = jmethod object_ "numericParameter" (\() -> (numericParameter_impl (javaCast object_ :: GDExtensionExpression))) () a1

numericParameter_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
numericParameter_super object_ a1 = (numericParameter_impl (javaCast object_ :: GDExtensionExpression)) a1

numericParameter_impl :: GDExtensionExpression -> Int -> IO (Bool)
numericParameter_impl this !position = do
        jpure (False)


-- throws Exception
evaluate :: (JavaObjectClass this_) => this_ -> GDExtensionExpressionFrame.GDExtensionExpressionFrame -> IO (())
evaluate object_ a1 = jmethod object_ "evaluate" (\() -> (evaluate_impl (javaCast object_ :: GDExtensionExpression))) () a1

evaluate_super :: (JavaObjectClass this_) => this_ -> GDExtensionExpressionFrame.GDExtensionExpressionFrame -> IO (())
evaluate_super object_ a1 = (evaluate_impl (javaCast object_ :: GDExtensionExpression)) a1

evaluate_impl :: GDExtensionExpression -> GDExtensionExpressionFrame.GDExtensionExpressionFrame -> IO (())
evaluate_impl this frame = do
        javaThrow ((JavaException "UnsupportedOperationException" "Missing expression body"))
        pure ()


getReturnValue :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getReturnValue object_ = jmethod object_ "getReturnValue" (\() -> (getReturnValue_impl (javaCast object_ :: GDExtensionExpression))) ()

getReturnValue_super :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getReturnValue_super object_ = (getReturnValue_impl (javaCast object_ :: GDExtensionExpression))

getReturnValue_impl :: GDExtensionExpression -> IO (Any.Any)
getReturnValue_impl this = do
        jpure ((jtoObject (jget (this).result)))

-- Java nested class GDExtensionExpressionFrame: move it to its own module GDExtensionExpressionFrame

