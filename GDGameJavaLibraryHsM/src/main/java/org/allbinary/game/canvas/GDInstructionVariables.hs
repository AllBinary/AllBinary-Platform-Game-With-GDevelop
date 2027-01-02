{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDInstructionVariables where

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
import qualified Any -- same package or java.lang
import qualified Class -- same package or java.lang
import qualified GDVariableNames -- same package or java.lang
import qualified GDVariableNameUtil -- same package or java.lang
import qualified Number -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified Array -- java.lang.reflect.Array
import qualified Field -- java.lang.reflect.Field
import qualified Modifier -- java.lang.reflect.Modifier
import qualified ArrayList -- java.util.ArrayList
import qualified Arrays -- java.util.Arrays
import qualified HashMap -- java.util.HashMap
import qualified Map -- java.util.Map
import qualified WeakHashMap -- java.util.WeakHashMap
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDInstructionVariables = GDInstructionVariables
    { header_ :: JavaHeader
    , dynamic :: IORef (WeakHashMap.WeakHashMap)
    , fields :: IORef (HashMap.HashMap)
    , removed :: IORef (Any.Any)
    }

instance JavaNull GDInstructionVariables where
    javaNull = javaNullRecord "GDInstructionVariables"

instance JavaEquals GDInstructionVariables where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDInstructionVariables where
    (==) = jrecordEquals

instance JavaObjectClass GDInstructionVariables where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDInstructionVariables"

instance (a ~ (WeakHashMap.WeakHashMap)) => JavaFieldOf.JFieldOf "dynamic" GDInstructionVariables a where
    jfieldOf object = object.dynamic

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "fields" GDInstructionVariables a where
    jfieldOf object = object.fields

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "removed" GDInstructionVariables a where
    jfieldOf object = object.removed

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDInstructionVariables
newRecord_ = do
    header_ <- newJavaHeader
    dynamic <- newIORef javaNull
    fields <- newIORef javaNull
    removed <- newIORef javaNull
    let this = GDInstructionVariables header_ dynamic fields removed
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "field" (\() -> field_impl this)
    jregisterMethod header_ "get" (\() -> get_impl this)
    jregisterMethod header_ "has" (\() -> has_impl this)
    jregisterMethod header_ "set" (\() -> set_impl this)
    jregisterMethod header_ "putDynamic" (\() -> putDynamic_impl this)
    jregisterMethod header_ "appendAll" (\() -> appendAll_impl this)
    jregisterMethod header_ "reorder" (\() -> reorder_impl this)
    jregisterMethod header_ "pushString" (\() -> pushString_impl this)
    jregisterMethod header_ "removeChild" (\() -> removeChild_impl this)
    jregisterMethod header_ "childKeys" (\() -> childKeys_impl this)
    jregisterMethod header_ "structureKeys" (\() -> structureKeys_impl this)
    jregisterMethod header_ "count" (\() -> count_impl this)
    jregisterMethod header_ "removeAt" (\() -> removeAt_impl this)
    jregisterMethod header_ "resize" (\() -> resize_impl this)
    jregisterMethod header_ "collect" (\() -> collect_impl this)
    jregisterMethod header_ "collectList" (\() -> collectList_impl this)
    pure this

initFields_ :: GDInstructionVariables -> IO ()
initFields_ this = do
    jset this.dynamic =<< (WeakHashMap.new_)
    jset this.fields =<< (HashMap.new_)
    jset this.removed =<< (Any.new_)
    pure ()

new_ :: IO GDInstructionVariables
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDInstructionVariables -> IO ()
init_ this = do
    initFields_ this


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDInstructionVariables))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDInstructionVariables))

reset_impl :: GDInstructionVariables -> IO (())
reset_impl this = do
        Control.Monad.void (WeakHashMap.clear ((jget (this).dynamic)))
        pure ()


field :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (Field.Field)
field object_ a1 a2 = jmethod object_ "field" (\() -> (field_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2

field_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (Field.Field)
field_super object_ a1 a2 = (field_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2

field_impl :: GDInstructionVariables -> JavaObject -> String -> IO (Field.Field)
field_impl this ownerObject_ !key = do
    let owner = jtoObject ownerObject_
    javaCatchReturn $ do
        type_ <- (jobjectGetClass owner)
        (HashMap.containsKey ((jget (this).fields)) type_) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            names <- (HashMap.new_)
            (Class.getFields type_) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \field -> javaIteration (pure ()) $ do
                (Modifier.isStatic (jio (Field.getModifiers ((jget field))))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    hoisted_N66383 <- (Field.getName ((jget field)))
                    hoisted_N66362 <- (HashMap.get names (hoisted_N66383))
                    previous <- jpure ((javaCast hoisted_N66362 :: Field.Field))
                    when ((previous == javaNull) || (jio (Class.isAssignableFrom ((jio (Field.getDeclaringClass previous))) (jio (Field.getDeclaringClass ((jget field))))))) $ do
                        hoisted_N66540 <- (Field.getName ((jget field)))
                        Control.Monad.void (HashMap.put names (hoisted_N66540) (jget field))
            Control.Monad.void (HashMap.put ((jget (this).fields)) type_ names)
        when ((Prelude.not (Prelude.null key)) && (Data.Char.isDigit (key Prelude.!! 0))) $ do
            hoisted_N66793 <- (HashMap.get ((jget (this).fields)) type_)
            hoisted_N66780 <- (HashMap.get (((javaCast hoisted_N66793 :: HashMap.HashMap))) (jconcatStrings [("_"), (key)]))
            javaReturn ((javaCast hoisted_N66780 :: Field.Field))
        hoisted_N66891 <- (HashMap.get ((jget (this).fields)) type_)
        hoisted_N66878 <- (HashMap.get (((javaCast hoisted_N66891 :: HashMap.HashMap))) key)
        jpure ((javaCast hoisted_N66878 :: Field.Field))


-- throws Exception
get :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (Any.Any)
get object_ a1 a2 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2

get_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (Any.Any)
get_super object_ a1 a2 = (get_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2

get_impl :: GDInstructionVariables -> JavaObject -> String -> IO (Any.Any)
get_impl this ownerObject_ !path = do
    let owner = jtoObject ownerObject_
    javaCatchReturn $ do
        when ((owner == javaNull) || (owner == (jget (this).removed))) $ do
            javaReturn ((jtoObject (jget (this).removed)))
        dot <- jpure ((jstringIndexOf path '.' 0))
        when (dot > 0) $ do
            hoisted_N67232 <- (GDInstructionVariables.get this owner (Prelude.take ((dot) - (0)) (Prelude.drop (0) path)))
            javaReturn =<< (fmap jtoObject (GDInstructionVariables.get this (hoisted_N67232) (Prelude.drop (jint (dot + 1)) path)))
        when (((jio (Class.isArray ((jio (jobjectGetClass owner))))) && (Prelude.not (Prelude.null path))) && (Data.Char.isDigit (path Prelude.!! 0))) $ do
            index <- (jparseInt path)
            when ((index >= 0) && (index < (jio (Array.getLength owner)))) $ do
                javaReturn =<< (fmap jtoObject (Array.get owner index))
        when (((((javaInstanceOf owner "ArrayList") || (javaInstanceOf owner "BasicArrayList"))) && (Prelude.not (Prelude.null path))) && (Data.Char.isDigit (path Prelude.!! 0))) $ do
            index <- (jparseInt path)
            when (javaInstanceOf owner "ArrayList") $ do
                list <- jpure ((javaCast owner :: ArrayList.ArrayList))
                hoisted_N67986 <- (ArrayList.size list)
                javaReturn ((jtoObject (if (index < hoisted_N67986) then (jio (ArrayList.get list index)) else (jget (this).removed))))
            list <- jpure ((javaCast owner :: BasicArrayList.BasicArrayList))
            hoisted_N68137 <- (BasicArrayList.size list)
            javaReturn ((jtoObject (if (index < hoisted_N68137) then (jio (BasicArrayList.get list index)) else (jget (this).removed))))
        when (javaInstanceOf owner "Map") $ do
            javaReturn =<< (fmap jtoObject (Map.get (((javaCast owner :: Map.Map))) path))
        (WeakHashMap.containsKey ((jget (this).dynamic)) owner) >>= \javaGuardValue_ -> when (javaGuardValue_ && (jio (HashMap.containsKey (((javaCast (jio (WeakHashMap.get ((jget (this).dynamic)) owner)) :: HashMap.HashMap))) path))) $ do
            hoisted_N68446 <- (WeakHashMap.get ((jget (this).dynamic)) owner)
            javaReturn =<< (fmap jtoObject (HashMap.get (((javaCast hoisted_N68446 :: HashMap.HashMap))) path))
        field <- (GDInstructionVariables.field this owner path)
        when (field == javaNull) $ do
            when (javaInstanceOf owner "GDVariableNames") $ do
                value <- (GDVariableNames.getVariableByName (((javaCast owner :: GDVariableNames.GDVariableNames))) path)
                when (value /= (jget ((jio (GDVariableNameUtil.getInstance))).nOT_FOUND)) $ do
                    javaReturn ((jtoObject value))
            javaReturn ((jtoObject (jget (this).removed)))
        (fmap jtoObject (Field.get field owner))


-- throws Exception
has :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (Bool)
has object_ a1 a2 = jmethod object_ "has" (\() -> (has_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2

has_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (Bool)
has_super object_ a1 a2 = (has_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2

has_impl :: GDInstructionVariables -> JavaObject -> String -> IO (Bool)
has_impl this ownerObject_ !path = do
    let owner = jtoObject ownerObject_
    javaCatchReturn $ do
        when ((jstringIndexOf path '.' 0) > 0) $ do
            dot <- jpure ((jstringIndexOf path '.' 0))
            hoisted_N69054 <- (GDInstructionVariables.has this owner (Prelude.take ((dot) - (0)) (Prelude.drop (0) path)))
            javaReturn ((hoisted_N69054 && (jio (GDInstructionVariables.has this (jio (GDInstructionVariables.get this owner (Prelude.take ((dot) - (0)) (Prelude.drop (0) path)))) (Prelude.drop (jint (dot + 1)) path)))) :: Bool)
        value <- (GDInstructionVariables.get this owner path)
        jpure (((value /= (jget (this).removed)) && (value /= javaNull)))


convert :: (JavaObjectClass o2) => Class.Class -> o2 -> IO (Any.Any)
convert type_ valueObject_ = do
    let value = jtoObject valueObject_
    javaCatchReturn $ do
        when (type_ == (JavaClass "java.lang.String")) $ do
            javaReturn =<< (fmap jtoObject (Any.toString value))
        when (javaInstanceOf value "Number") $ do
            number <- jpure ((javaCast value :: Number.Number))
            when (type_ == (JavaClass "int")) $ do
                hoisted_N69672 <- (Number.intValue number)
                javaReturn ((jtoObject ((hoisted_N69672))))
            when (type_ == (JavaClass "long")) $ do
                hoisted_N69751 <- (Number.longValue number)
                javaReturn ((jtoObject (Prelude.fromIntegral (hoisted_N69751) :: Int64)))
            when (type_ == (JavaClass "float")) $ do
                hoisted_N69830 <- (Number.floatValue number)
                javaReturn ((jtoObject (Prelude.realToFrac (hoisted_N69830) :: Float)))
            when (type_ == (JavaClass "double")) $ do
                hoisted_N69909 <- (Number.doubleValue number)
                javaReturn ((jtoObject (Prelude.realToFrac (hoisted_N69909) :: Double)))
            when (type_ == (JavaClass "short")) $ do
                hoisted_N69988 <- (Number.shortValue number)
                javaReturn ((jtoObject ((hoisted_N69988))))
        jpure ((jtoObject value))


-- throws Exception
set :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o3) => this_ -> o1 -> String -> o3 -> IO (())
set object_ a1 a2 a3 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2 (jtoObject a3)

set_super :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o3) => this_ -> o1 -> String -> o3 -> IO (())
set_super object_ a1 a2 a3 = (set_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2 (jtoObject a3)

set_impl :: GDInstructionVariables -> JavaObject -> String -> JavaObject -> IO (())
set_impl this ownerObject_ !path valueObject_ = do
    let owner = jtoObject ownerObject_
    let value = jtoObject valueObject_
    javaCatchReturn $ do
        when (Prelude.null path) $ do
            javaReturn (())
        dot <- jpure ((jstringIndexOf path '.' 0))
        when (dot > 0) $ do
            name <- jpure ((Prelude.take ((dot) - (0)) (Prelude.drop (0) path)))
            (GDInstructionVariables.has this owner name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N70396 <- (HashMap.new_)
                Control.Monad.void (GDInstructionVariables.set this owner name (hoisted_N70396))
            hoisted_N70452 <- (GDInstructionVariables.get this owner name)
            Control.Monad.void (GDInstructionVariables.set this (hoisted_N70452) (Prelude.drop (jint (dot + 1)) path) value)
            javaReturn (())
        when (((jio (Class.isArray ((jio (jobjectGetClass owner))))) && (Data.Char.isDigit (path Prelude.!! 0))) && (value /= (jget (this).removed))) $ do
            index <- (jparseInt path)
            when ((index >= 0) && (index < (jio (Array.getLength owner)))) $ do
                hoisted_N70877 <- (Class.getComponentType ((jio (jobjectGetClass owner))))
                hoisted_N70858 <- (GDInstructionVariables.convert (hoisted_N70877) value)
                Control.Monad.void (Array.set owner index (hoisted_N70858))
                javaReturn (())
        when (javaInstanceOf owner "Map") $ do
            values <- jpure ((javaCast owner :: Map.Map))
            if (value == (jget (this).removed)) then do
                Control.Monad.void (Map.remove values path)
            else do
                Control.Monad.void (Map.put values path value)
            javaReturn (())
        field <- (GDInstructionVariables.field this owner path)
        when ((((field == javaNull) && (value /= (jget (this).removed))) && (javaInstanceOf owner "GDVariableNames")) && (jio (GDVariableNames.setVariableByName (((javaCast owner :: GDVariableNames.GDVariableNames))) path value))) $ do
            javaReturn (())
        if (((((field /= javaNull) && (value /= (jget (this).removed))) && (Prelude.not (jio (Modifier.isFinal (jio (Field.getModifiers field)))))) && (((Prelude.not (jio (Class.isPrimitive ((jio (Field.getType field)))))) || (Prelude.not ((javaInstanceOf value "String")))))) && (((Prelude.not (jio (Class.isArray ((jio (jobjectGetClass value)))))) || (jio (Class.isAssignableFrom ((jio (Field.getType field))) (jio (jobjectGetClass value))))))) then do
            hoisted_N71854 <- (Field.getType field)
            hoisted_N71835 <- (GDInstructionVariables.convert (hoisted_N71854) value)
            Control.Monad.void (Field.set field owner (hoisted_N71835))
            (WeakHashMap.containsKey ((jget (this).dynamic)) owner) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                hoisted_N71952 <- (WeakHashMap.get ((jget (this).dynamic)) owner)
                Control.Monad.void (HashMap.remove (((javaCast hoisted_N71952 :: HashMap.HashMap))) path)
        else do
            Control.Monad.void (GDInstructionVariables.putDynamic this owner path value)
    pure ()


putDynamic :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o3) => this_ -> o1 -> String -> o3 -> IO (())
putDynamic object_ a1 a2 a3 = jmethod object_ "putDynamic" (\() -> (putDynamic_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2 (jtoObject a3)

putDynamic_super :: (JavaObjectClass this_, JavaObjectClass o1, JavaObjectClass o3) => this_ -> o1 -> String -> o3 -> IO (())
putDynamic_super object_ a1 a2 a3 = (putDynamic_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2 (jtoObject a3)

putDynamic_impl :: GDInstructionVariables -> JavaObject -> String -> JavaObject -> IO (())
putDynamic_impl this ownerObject_ !path valueObject_ = do
        let owner = jtoObject ownerObject_
        let value = jtoObject valueObject_
        (WeakHashMap.containsKey ((jget (this).dynamic)) owner) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            hoisted_N72229 <- (HashMap.new_)
            Control.Monad.void (WeakHashMap.put ((jget (this).dynamic)) owner (hoisted_N72229))
        hoisted_N72285 <- (WeakHashMap.get ((jget (this).dynamic)) owner)
        Control.Monad.void (HashMap.put (((javaCast hoisted_N72285 :: HashMap.HashMap))) path value)
        pure ()


-- throws Exception
appendAll :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> String -> IO (())
appendAll object_ a1 a2 a3 = jmethod object_ "appendAll" (\() -> (appendAll_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2 a3

appendAll_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> String -> IO (())
appendAll_super object_ a1 a2 a3 = (appendAll_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2 a3

appendAll_impl :: GDInstructionVariables -> JavaObject -> String -> String -> IO (())
appendAll_impl this ownerObject_ !source !name = do
    let owner = jtoObject ownerObject_
    javaCatchReturn $ do
        array <- (GDInstructionVariables.get this owner source)
        target <- (GDInstructionVariables.get this owner name)
        when ((javaInstanceOf array "") && (javaInstanceOf target "")) $ do
            rows <- jpure ((javaCast array :: JavaArray (JavaArray (String))))
            previous <- jpure ((javaCast target :: JavaArray (JavaArray (String))))
            joined <- jpure ((jnewArray ((jint ((jlength previous) + (jlength rows)))) javaNull))
            Control.Monad.void (jarraycopy previous 0 joined 0 (jlength previous))
            forM_ [0 .. (jlength rows) - 1] $ \index -> javaIteration (pure ()) $ do
                hoisted_N73038 <- jpure ((jlength previous))
                hoisted_N73080 <- (Arrays.copyOf (javaCast (jindex rows (index)) :: JavaArray (JavaObject)) (jlength (jindex rows (index))))
                jsetIndex joined ((jint (hoisted_N73038 + index))) ((javaCast hoisted_N73080 :: JavaArray (String)))
            Control.Monad.void (GDInstructionVariables.set this owner name joined)
            javaReturn (())
        start <- (Array.getLength target)
        size <- (Array.getLength array)
        hoisted_N73473 <- (Class.getComponentType ((jio (jobjectGetClass target))))
        result <- (Array.newInstance (hoisted_N73473) (jint (start + size)))
        Control.Monad.void (jarraycopy target 0 result 0 start)
        forM_ [0 .. size - 1] $ \i -> javaIteration (pure ()) $ do
            value <- (Array.get array i)
            if (javaInstanceOf value "") then do
                hoisted_N73853 <- (Arrays.copyOf (javaCast ((javaCast value :: JavaArray (String))) :: JavaArray (JavaObject)) (jlength ((javaCast value :: JavaArray (String)))))
                Control.Monad.void (Array.set result (jint (start + i)) (hoisted_N73853))
            else do
                Control.Monad.void (Array.set result (jint (start + i)) value)
        Control.Monad.void (GDInstructionVariables.set this owner name result)
    pure ()


-- throws Exception
reorder :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> Bool -> IO (())
reorder object_ a1 a2 a3 = jmethod object_ "reorder" (\() -> (reorder_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2 a3

reorder_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> Bool -> IO (())
reorder_super object_ a1 a2 a3 = (reorder_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2 a3

reorder_impl :: GDInstructionVariables -> JavaObject -> String -> Bool -> IO (())
reorder_impl this ownerObject_ !name !shuffle = do
        let owner = jtoObject ownerObject_
        array <- (GDInstructionVariables.get this owner name)
        forM_ [(jint ((jio (Array.getLength array)) - 1)), (jint ((jio (Array.getLength array)) - 1)) + (-1) .. 0 + 1] $ \i -> javaIteration (pure ()) $ do
            if shuffle then do
                hoisted_N74828 <- jrandom
                pick <- jpure ((jd2i ((hoisted_N74828 * ((Prelude.fromIntegral ((jint (i + 1)))))))))
                value <- (Array.get array i)
                hoisted_N75009 <- (Array.get array pick)
                Control.Monad.void (Array.set array i (hoisted_N75009))
                Control.Monad.void (Array.set array pick value)
            else do
                minimum <- newIORef =<< jpure (i :: Int)
                forM_ [0 .. i - 1] $ \j -> javaIteration (pure ()) $ do
                    (jparseDouble (jio (Any.toString ((jio (Array.get array j)))))) >>= \javaGuardValue_ -> when (javaGuardValue_ < (jio (jparseDouble (jio (Any.toString ((jio (Array.get array (jget minimum))))))))) $ do
                        jset minimum (j)
                value <- (Array.get array i)
                hoisted_N74695 <- (Array.get array (jget minimum))
                Control.Monad.void (Array.set array i (hoisted_N74695))
                Control.Monad.void (Array.set array (jget minimum) value)
        pure ()


-- throws Exception
pushString :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> String -> IO (())
pushString object_ a1 a2 a3 = jmethod object_ "pushString" (\() -> (pushString_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2 a3

pushString_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> String -> IO (())
pushString_super object_ a1 a2 a3 = (pushString_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2 a3

pushString_impl :: GDInstructionVariables -> JavaObject -> String -> String -> IO (())
pushString_impl this ownerObject_ !path !value = do
        let owner = jtoObject ownerObject_
        current <- (GDInstructionVariables.get this owner path)
        size <- jpure ((if ((current /= javaNull) && (jio (Class.isArray ((jio (jobjectGetClass current)))))) then (jio (Array.getLength current)) else 0))
        result <- jpure ((jnewArray ((jint (size + 1))) javaNull))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            hoisted_N75648 <- (Array.get current index)
            jsetIndex result (index) (jforceString ((javaToString (hoisted_N75648))))
        jsetIndex result (size) (jforceString (value))
        Control.Monad.void (GDInstructionVariables.set this owner path result)
        pure ()


-- throws Exception
removeChild :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> String -> IO (())
removeChild object_ a1 a2 a3 = jmethod object_ "removeChild" (\() -> (removeChild_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2 a3

removeChild_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> String -> IO (())
removeChild_super object_ a1 a2 a3 = (removeChild_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2 a3

removeChild_impl :: GDInstructionVariables -> JavaObject -> String -> String -> IO (())
removeChild_impl this ownerObject_ !path !child = do
        let owner = jtoObject ownerObject_
        (GDInstructionVariables.has this owner path) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N76026 <- (GDInstructionVariables.get this owner path)
            Control.Monad.void (GDInstructionVariables.set this (hoisted_N76026) child (jget (this).removed))
        pure ()


-- throws Exception
childKeys :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (JavaArray (String))
childKeys object_ a1 a2 = jmethod object_ "childKeys" (\() -> (childKeys_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2

childKeys_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (JavaArray (String))
childKeys_super object_ a1 a2 = (childKeys_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2

childKeys_impl :: GDInstructionVariables -> JavaObject -> String -> IO (JavaArray (String))
childKeys_impl this ownerObject_ !path = do
    let owner = jtoObject ownerObject_
    javaCatchReturn $ do
        (GDInstructionVariables.has this owner path) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ((jnewArray (0) javaNull :: JavaArray (String)))
        value <- (GDInstructionVariables.get this owner path)
        when (javaInstanceOf value "Map") $ do
            names <- (ArrayList.new_)
            (Map.keySet (((javaCast value :: Map.Map)))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef element_ >>= \key -> javaIteration (pure ()) $ do
                Control.Monad.void (ArrayList.add names (javaToString (jget key)))
            hoisted_N76603 <- (ArrayList.toArray names (javaCast (jnewArray (0) javaNull :: JavaArray (String)) :: JavaArray (JavaObject)))
            javaReturn ((javaCast ((javaCast hoisted_N76603 :: JavaArray (String))) :: JavaArray (String)))
        when (((jio (Class.isArray ((jio (jobjectGetClass value))))) || (javaInstanceOf value "ArrayList")) || (javaInstanceOf value "BasicArrayList")) $ do
            hoisted_N76810 <- (GDInstructionVariables.count this owner path)
            indices <- jpure ((jnewArray (hoisted_N76810) javaNull))
            forM_ [0 .. (jlength indices) - 1] $ \index -> javaIteration (pure ()) $ do
                jsetIndex indices (index) (jforceString ((javaToString index)))
            javaReturn (indices)
        when (((javaInstanceOf value "String") || (javaInstanceOf value "Boolean")) || (javaInstanceOf value "Number")) $ do
            javaReturn ((jnewArray (0) javaNull :: JavaArray (String)))
        names <- (ArrayList.new_)
        (Class.getFields ((jio (jobjectGetClass value)))) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \field -> javaIteration (pure ()) $ do
            (Modifier.isStatic (jio (Field.getModifiers ((jget field))))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                hoisted_N77312 <- (Field.getName ((jget field)))
                Control.Monad.void (ArrayList.add names (hoisted_N77312))
        hoisted_N77434 <- (ArrayList.toArray names (javaCast (jnewArray (0) javaNull :: JavaArray (String)) :: JavaArray (JavaObject)))
        (GDInstructionVariables.structureKeys this value (javaCast ((javaCast hoisted_N77434 :: JavaArray (String))) :: JavaArray (String)))


-- throws Exception
structureKeys :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> JavaArray (String) -> IO (JavaArray (String))
structureKeys object_ a1 a2 = jmethod object_ "structureKeys" (\() -> (structureKeys_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2

structureKeys_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> JavaArray (String) -> IO (JavaArray (String))
structureKeys_super object_ a1 a2 = (structureKeys_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2

structureKeys_impl :: GDInstructionVariables -> JavaObject -> JavaArray (String) -> IO (JavaArray (String))
structureKeys_impl this structureObject_ declared = do
        let structure = jtoObject structureObject_
        names <- (ArrayList.new_)
        jpure (declared) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \name -> javaIteration (pure ()) $ do
            (GDInstructionVariables.has this structure (jget name)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (ArrayList.add names (jget name))
        (WeakHashMap.containsKey ((jget (this).dynamic)) structure) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            (HashMap.keySet (((javaCast (jio (WeakHashMap.get ((jget (this).dynamic)) structure)) :: HashMap.HashMap)))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: String) >>= \name -> javaIteration (pure ()) $ do
                when ((Prelude.not (jio (ArrayList.contains names (jget name)))) && (jio (GDInstructionVariables.has this structure (jget name)))) $ do
                    Control.Monad.void (ArrayList.add names (jget name))
        hoisted_N78080 <- (ArrayList.toArray names (javaCast (jnewArray (0) javaNull :: JavaArray (String)) :: JavaArray (JavaObject)))
        jpure ((javaCast ((javaCast hoisted_N78080 :: JavaArray (String))) :: JavaArray (String)))


-- throws Exception
count :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (Int)
count object_ a1 a2 = jmethod object_ "count" (\() -> (count_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2

count_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> IO (Int)
count_super object_ a1 a2 = (count_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2

count_impl :: GDInstructionVariables -> JavaObject -> String -> IO (Int)
count_impl this ownerObject_ !name = do
    let owner = jtoObject ownerObject_
    javaCatchReturn $ do
        (GDInstructionVariables.has this owner name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        value <- (GDInstructionVariables.get this owner name)
        (Class.isArray ((jio (jobjectGetClass value)))) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            javaReturn =<< (Array.getLength value)
        when (javaInstanceOf value "Map") $ do
            javaReturn =<< (Map.size (((javaCast value :: Map.Map))))
        when (javaInstanceOf value "ArrayList") $ do
            javaReturn =<< (ArrayList.size (((javaCast value :: ArrayList.ArrayList))))
        when (javaInstanceOf value "BasicArrayList") $ do
            javaReturn =<< (BasicArrayList.size (((javaCast value :: BasicArrayList.BasicArrayList))))
        when (((javaInstanceOf value "Number") || (javaInstanceOf value "String")) || (javaInstanceOf value "Boolean")) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        count <- newIORef =<< jpure (0 :: Int)
        (Class.getDeclaredFields ((jio (jobjectGetClass value)))) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \field -> javaIteration (pure ()) $ do
            when (((jio (Modifier.isPublic (jio (Field.getModifiers ((jget field)))))) && (Prelude.not (jio (Modifier.isStatic (jio (Field.getModifiers ((jget field)))))))) && (jio (GDInstructionVariables.has this value (jio (Field.getName ((jget field))))))) $ do
                jset count (jint ((jget count) + 1))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget count)) :: Int32) :: Int))


-- throws Exception
removeAt :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> Int -> IO (())
removeAt object_ a1 a2 a3 = jmethod object_ "removeAt" (\() -> (removeAt_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2 a3

removeAt_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> Int -> IO (())
removeAt_super object_ a1 a2 a3 = (removeAt_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2 a3

removeAt_impl :: GDInstructionVariables -> JavaObject -> String -> Int -> IO (())
removeAt_impl this ownerObject_ !path !index = do
    let owner = jtoObject ownerObject_
    javaCatchReturn $ do
        (GDInstructionVariables.has this owner path) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        current <- (GDInstructionVariables.get this owner path)
        when (((Prelude.not (jio (Class.isArray ((jio (jobjectGetClass current)))))) && (Prelude.not ((javaInstanceOf current "BasicArrayList")))) && (Prelude.not ((javaInstanceOf current "ArrayList")))) $ do
            javaReturn (())
        size <- (GDInstructionVariables.count this owner path)
        position <- jpure ((if (index < 0) then (jmax (0) (jint (size + index))) else index))
        when (position >= size) $ do
            javaReturn (())
        when (javaInstanceOf current "ArrayList") $ do
            Control.Monad.void (ArrayList.remove (((javaCast current :: ArrayList.ArrayList))) position)
            javaReturn (())
        Control.Monad.void (GDInstructionVariables.resize this owner path position (0 :: Double) False)
    pure ()


-- throws Exception
resize :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> Int -> Double -> Bool -> IO (())
resize object_ a1 a2 a3 a4 a5 = jmethod object_ "resize" (\() -> (resize_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2 a3 a4 a5

resize_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> Int -> Double -> Bool -> IO (())
resize_super object_ a1 a2 a3 a4 a5 = (resize_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2 a3 a4 a5

resize_impl :: GDInstructionVariables -> JavaObject -> String -> Int -> Double -> Bool -> IO (())
resize_impl this ownerObject_ !name !index !number !push = do
    let owner = jtoObject ownerObject_
    javaCatchReturn $ do
        (GDInstructionVariables.has this owner name) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            when push $ do
                Control.Monad.void (GDInstructionVariables.set this owner name (jarrayFromList [number] :: JavaArray Double))
            javaReturn (())
        array <- (GDInstructionVariables.get this owner name)
        size <- (GDInstructionVariables.count this owner name)
        when ((Prelude.not push) && (((index < 0) || (index >= size)))) $ do
            javaReturn (())
        when (javaInstanceOf array "BasicArrayList") $ do
            list <- jpure ((javaCast array :: BasicArrayList.BasicArrayList))
            if push then do
                Control.Monad.void (BasicArrayList.add list (Prelude.realToFrac number :: Double))
            else do
                Control.Monad.void (BasicArrayList.remove list (index))
            javaReturn (())
        type_ <- (Class.getComponentType ((jio (jobjectGetClass array))))
        when (type_ == javaNull) $ do
            javaThrow ((JavaException "IllegalArgumentException" (jconcatStrings [("Expected array "), (name)])))
        result <- (Array.newInstance type_ (if push then (jint (size + 1)) else (jint (size - 1))))
        if push then do
            Control.Monad.void (jarraycopy array 0 result 0 size)
            hoisted_N81070 <- (GDInstructionVariables.convert type_ (Prelude.realToFrac number :: Double))
            Control.Monad.void (Array.set result size (hoisted_N81070))
        else do
            Control.Monad.void (jarraycopy array 0 result 0 index)
            Control.Monad.void (jarraycopy array (jint (index + 1)) result index (jint ((jint (size - index)) - 1)))
        Control.Monad.void (GDInstructionVariables.set this owner name result)
    pure ()


-- throws Exception
collect :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> ArrayList.ArrayList -> IO (())
collect object_ a1 a2 a3 = jmethod object_ "collect" (\() -> (collect_impl (javaCast object_ :: GDInstructionVariables))) () (jtoObject a1) a2 a3

collect_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> String -> ArrayList.ArrayList -> IO (())
collect_super object_ a1 a2 a3 = (collect_impl (javaCast object_ :: GDInstructionVariables)) (jtoObject a1) a2 a3

collect_impl :: GDInstructionVariables -> JavaObject -> String -> ArrayList.ArrayList -> IO (())
collect_impl this ownerObject_ !anyType layers = do
        let owner = jtoObject ownerObject_
        list <- jpure ((jconcatStrings [(anyType), ("GDGameLayerList")]))
        (GDInstructionVariables.has this owner list) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            hoisted_N81845 <- (GDInstructionVariables.get this owner list)
            Control.Monad.void (GDInstructionVariables.collectList this (javaCast hoisted_N81845 :: BasicArrayList.BasicArrayList) layers)
        else (GDInstructionVariables.has this owner (jconcatStrings [(list), ("OfList")])) >>= \javaGuardValue_ -> if javaGuardValue_ then do
            hoisted_N81742 <- (GDInstructionVariables.get this owner (jconcatStrings [(list), ("OfList")]))
            Control.Monad.void (GDInstructionVariables.collectList this (javaCast hoisted_N81742 :: BasicArrayList.BasicArrayList) layers)
        else when (javaInstanceOf owner "GDSceneGlobals") $ do
            state <- jpure ((jget (((javaCast owner :: GDSceneGlobals.GDSceneGlobals))).instructions))
            (HashMap.containsKey ((jget (state).layerListMap)) anyType) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                hoisted_N81647 <- (HashMap.get ((jget (state).layerListMap)) anyType)
                Control.Monad.void (GDInstructionVariables.collectList this (javaCast hoisted_N81647 :: BasicArrayList.BasicArrayList) layers)
        pure ()


collectList :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> ArrayList.ArrayList -> IO (())
collectList object_ a1 a2 = jmethod object_ "collectList" (\() -> (collectList_impl (javaCast object_ :: GDInstructionVariables))) () a1 a2

collectList_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> ArrayList.ArrayList -> IO (())
collectList_super object_ a1 a2 = (collectList_impl (javaCast object_ :: GDInstructionVariables)) a1 a2

collectList_impl :: GDInstructionVariables -> BasicArrayList.BasicArrayList -> ArrayList.ArrayList -> IO (())
collectList_impl this list layers = do
        forM_ [0 .. (jio (BasicArrayList.size list)) - 1] $ \index -> javaIteration (pure ()) $ do
            element <- (BasicArrayList.get list index)
            if (javaInstanceOf element "GDGameLayer") then do
                Control.Monad.void (ArrayList.add layers (javaCast element :: GDGameLayer.GDGameLayer))
            else when (javaInstanceOf element "BasicArrayList") $ do
                Control.Monad.void (GDInstructionVariables.collectList this (javaCast element :: BasicArrayList.BasicArrayList) layers)
        pure ()


