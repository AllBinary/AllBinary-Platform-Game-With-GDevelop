{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDDialogueTree where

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
import qualified StringBuilder -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified GDInstruction -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified IOException -- java.io.IOException
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified HashSet -- java.util.HashSet
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject

default (Int, Int64, Double)

data GDDialogueTree = GDDialogueTree
    { header_ :: JavaHeader
    , branches :: IORef (HashMap.HashMap)
    , visited :: IORef (HashSet.HashSet)
    , flags :: IORef (HashMap.HashMap)
    , lines :: IORef (ArrayList.ArrayList)
    , choices :: IORef (ArrayList.ArrayList)
    , destinations :: IORef (ArrayList.ArrayList)
    , enabled :: IORef (ArrayList.ArrayList)
    , offsets :: IORef (ArrayList.ArrayList)
    , directives :: IORef (ArrayList.ArrayList)
    , commands :: IORef (HashMap.HashMap)
    , nextDirective :: IORef (Int)
    , kind :: IORef (String)
    , line :: IORef (String)
    , commandField :: IORef (String)
    , parameters :: IORef (String)
    , cursor :: IORef (Int)
    , visible :: IORef (Int)
    , selected :: IORef (Int)
    , changed :: IORef (Int64)
    , called :: IORef (Int64)
    , waitUntil :: IORef (Int64)
    }

instance JavaNull GDDialogueTree where
    javaNull = javaNullRecord "GDDialogueTree"

instance JavaEquals GDDialogueTree where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDDialogueTree where
    (==) = jrecordEquals

instance JavaObjectClass GDDialogueTree where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDDialogueTree"

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "branches" GDDialogueTree a where
    jfieldOf object = object.branches

instance (a ~ (HashSet.HashSet)) => JavaFieldOf.JFieldOf "visited" GDDialogueTree a where
    jfieldOf object = object.visited

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "flags" GDDialogueTree a where
    jfieldOf object = object.flags

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "lines" GDDialogueTree a where
    jfieldOf object = object.lines

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "choices" GDDialogueTree a where
    jfieldOf object = object.choices

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "destinations" GDDialogueTree a where
    jfieldOf object = object.destinations

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "enabled" GDDialogueTree a where
    jfieldOf object = object.enabled

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "offsets" GDDialogueTree a where
    jfieldOf object = object.offsets

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "directives" GDDialogueTree a where
    jfieldOf object = object.directives

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "commands" GDDialogueTree a where
    jfieldOf object = object.commands

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "nextDirective" GDDialogueTree a where
    jfieldOf object = object.nextDirective

instance (a ~ (String)) => JavaFieldOf.JFieldOf "kind" GDDialogueTree a where
    jfieldOf object = object.kind

instance (a ~ (String)) => JavaFieldOf.JFieldOf "line" GDDialogueTree a where
    jfieldOf object = object.line

instance (a ~ (String)) => JavaFieldOf.JFieldOf "commandField" GDDialogueTree a where
    jfieldOf object = object.commandField

instance (a ~ (String)) => JavaFieldOf.JFieldOf "parameters" GDDialogueTree a where
    jfieldOf object = object.parameters

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "cursor" GDDialogueTree a where
    jfieldOf object = object.cursor

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "visible" GDDialogueTree a where
    jfieldOf object = object.visible

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "selected" GDDialogueTree a where
    jfieldOf object = object.selected

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "changed" GDDialogueTree a where
    jfieldOf object = object.changed

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "called" GDDialogueTree a where
    jfieldOf object = object.called

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "waitUntil" GDDialogueTree a where
    jfieldOf object = object.waitUntil

rESOURCES :: HashMap.HashMap
{-# NOINLINE rESOURCES #-}
rESOURCES = unsafePerformIO ((HashMap.new_))

hEX :: String
hEX = "0123456789abcdef"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDDialogueTree
newRecord_ = do
    header_ <- newJavaHeader
    branches <- newIORef javaNull
    visited <- newIORef javaNull
    flags <- newIORef javaNull
    lines <- newIORef javaNull
    choices <- newIORef javaNull
    destinations <- newIORef javaNull
    enabled <- newIORef javaNull
    offsets <- newIORef javaNull
    directives <- newIORef javaNull
    commands <- newIORef javaNull
    nextDirective <- newIORef 0
    kind <- newIORef ""
    line <- newIORef ""
    commandField <- newIORef ""
    parameters <- newIORef ""
    cursor <- newIORef 0
    visible <- newIORef 0
    selected <- newIORef 0
    changed <- newIORef 0
    called <- newIORef 0
    waitUntil <- newIORef 0
    let this = GDDialogueTree header_ branches visited flags lines choices destinations enabled offsets directives commands nextDirective kind line commandField parameters cursor visible selected changed called waitUntil
    jregisterLevel header_ this
    jregisterMethod header_ "load" (\() -> load_impl this)
    jregisterMethod header_ "read" (\() -> read_impl this)
    jregisterMethod header_ "condition" (\() -> condition_impl this)
    jregisterMethod header_ "active" (\() -> active_impl this)
    jregisterMethod header_ "start" (\() -> start_impl this)
    jregisterMethod header_ "command" (\() -> command_impl this)
    jregisterMethod header_ "next" (\() -> next_impl this)
    jregisterMethod header_ "optionCount" (\() -> optionCount_impl this)
    jregisterMethod header_ "option" (\() -> option_impl this)
    jregisterMethod header_ "expression" (\() -> expression_impl this)
    jregisterMethod header_ "select" (\() -> select_impl this)
    jregisterMethod header_ "runDirectives" (\() -> runDirectives_impl this)
    jregisterMethod header_ "saveState" (\() -> saveState_impl this)
    jregisterMethod header_ "loadState" (\() -> loadState_impl this)
    jregisterMethod header_ "execute" (\() -> execute_impl this)
    pure this

initFields_ :: GDDialogueTree -> IO ()
initFields_ this = do
    jset this.branches =<< (HashMap.new_)
    jset this.visited =<< (HashSet.new_)
    jset this.flags =<< (HashMap.new_)
    jset this.lines =<< (ArrayList.new_)
    jset this.choices =<< (ArrayList.new_)
    jset this.destinations =<< (ArrayList.new_)
    jset this.enabled =<< (ArrayList.new_)
    jset this.offsets =<< (ArrayList.new_)
    jset this.directives =<< (ArrayList.new_)
    jset this.commands =<< (HashMap.new_)
    jset this.kind ("")
    jset this.line ("")
    jset this.commandField ("")
    jset this.parameters ("")
    jset this.changed ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.called ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    pure ()

new_ :: IO GDDialogueTree
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDDialogueTree -> IO ()
init_ this = do
    initFields_ this


-- throws IOException
register :: String -> JavaArray (String) -> IO (())
register !name chunks = do
        count <- newIORef =<< jpure (0 :: Int)
        jpure (chunks) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \chunk -> javaIteration (pure ()) $ do
            when ((((Prelude.length (jget chunk)) Data.Bits..&. 1)) /= 0) $ do
                javaThrow ((JavaException "IOException" "Incomplete dialogue data"))
            jset count ((jint ((jget count) + (jidiv (Prelude.length (jget chunk)) 2))))
        bytes <- jpure ((jnewArray ((jget count)) 0 :: JavaArray (Int8)))
        index <- newIORef =<< jpure (0 :: Int)
        jpure (chunks) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \chunk -> javaIteration (pure ()) $ do
            forM_ [0, 0 + (2) .. (Prelude.length (jget chunk)) - 1] $ \i -> javaIteration (pure ()) $ do
                high <- jpure ((jstringIndexOf GDDialogueTree.hEX (Data.Char.chr ((Prelude.fromIntegral (Prelude.fromEnum ((jget chunk) Prelude.!! i))))) 0))
                low <- jpure ((jstringIndexOf GDDialogueTree.hEX (Data.Char.chr ((Prelude.fromIntegral (Prelude.fromEnum ((jget chunk) Prelude.!! (jint (i + 1))))))) 0))
                when ((high < 0) || (low < 0)) $ do
                    javaThrow ((JavaException "IOException" "Invalid dialogue data"))
                hoisted_N66488 <- jpure (bytes)
                hoisted_N66473 <- jpure ((jpostIncrement index (jint . (+ 1))))
                jsetIndex hoisted_N66488 (hoisted_N66473) ((Prelude.fromIntegral (Prelude.fromIntegral ((((jishl high 4)) Data.Bits..|. low)) :: Int8)))
        hoisted_N66728 <- (jnewString (bytes))
        Control.Monad.void (HashMap.put GDDialogueTree.rESOURCES name (hoisted_N66728))
        pure ()


-- throws Exception
load :: (JavaObjectClass this_) => this_ -> String -> IO (())
load object_ a1 = jmethod object_ "load" (\() -> (load_impl (javaCast object_ :: GDDialogueTree))) () a1

load_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
load_super object_ a1 = (load_impl (javaCast object_ :: GDDialogueTree)) a1

load_impl :: GDDialogueTree -> String -> IO (())
load_impl this !file = do
        when (((((Prelude.null file) || (Data.List.isInfixOf ".." file)) || (Data.List.isInfixOf ":" file)) || (Data.List.isInfixOf "/" file)) || (Data.List.isInfixOf "\\" file)) $ do
            javaThrow ((JavaException "IOException" "Expected a local dialogue resource"))
        (HashMap.containsKey GDDialogueTree.rESOURCES file) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaThrow ((JavaException "IOException" (jconcatStrings [("Missing dialogue file "), (file)])))
        hoisted_N68300 <- (HashMap.get GDDialogueTree.rESOURCES file)
        Control.Monad.void (GDDialogueTree.read this (javaCast hoisted_N68300 :: String))
        pure ()


-- throws Exception
read :: (JavaObjectClass this_) => this_ -> String -> IO (())
read object_ a1 = jmethod object_ "read" (\() -> (read_impl (javaCast object_ :: GDDialogueTree))) () a1

read_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
read_super object_ a1 = (read_impl (javaCast object_ :: GDDialogueTree)) a1

read_impl :: GDDialogueTree -> String -> IO (())
read_impl this !data_ = do
        tree <- (JSONArray.new_1 data_)
        Control.Monad.void (HashMap.clear ((jget (this).branches)))
        jset (this).kind (jforceString (""))
        forM_ [0 .. (jio (JSONArray.length tree)) - 1] $ \i -> javaIteration (pure ()) $ do
            node <- (JSONArray.getJSONObject tree i)
            hoisted_N68671 <- (JSONObject.getString node "body")
            Control.Monad.void (HashMap.put ((jget (this).branches)) (jstringTrim (jio (JSONObject.getString node "title"))) (hoisted_N68671))
        pure ()


condition :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
condition object_ a1 = jmethod object_ "condition" (\() -> (condition_impl (javaCast object_ :: GDDialogueTree))) () a1

condition_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
condition_super object_ a1 = (condition_impl (javaCast object_ :: GDDialogueTree)) a1

condition_impl :: GDDialogueTree -> String -> IO (Bool)
condition_impl this !text = do
    javaCatchReturn $ do
        and <- jpure ((jstringIndexOf text " and " 0))
        when (and >= 0) $ do
            hoisted_N68935 <- (GDDialogueTree.condition this (Prelude.take ((and) - (0)) (Prelude.drop (0) text)))
            javaReturn ((hoisted_N68935 && (jio (GDDialogueTree.condition this (Prelude.drop (jint (and + 5)) text)))) :: Bool)
        eq <- jpure ((jstringIndexOf text "==" 0))
        key <- jpure ((jstringTrim (jstringReplace ((if (eq < 0) then text else (Prelude.take ((eq) - (0)) (Prelude.drop (0) text)))) "$" "")))
        expected <- jpure (((eq < 0) || (Prelude.map Data.Char.toLower "true" == Prelude.map Data.Char.toLower (jstringTrim (Prelude.drop (jint (eq + 2)) text)))))
        hoisted_N69405 <- (HashMap.getOrDefault ((jget (this).flags)) key (False))
        jpure ((((javaCast hoisted_N69405 :: Bool)) == expected))


active :: (JavaObjectClass this_) => this_ -> IO (Bool)
active object_ = jmethod object_ "active" (\() -> (active_impl (javaCast object_ :: GDDialogueTree))) ()

active_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
active_super object_ = (active_impl (javaCast object_ :: GDDialogueTree))

active_impl :: GDDialogueTree -> IO (Bool)
active_impl this = do
        hoisted_N69537 <- (ArrayList.isEmpty ((jget (this).enabled)))
        jpure ((hoisted_N69537 || ((javaCast (jio (ArrayList.get ((jget (this).enabled)) (jint ((jio (ArrayList.size ((jget (this).enabled)))) - 1)))) :: Bool))))


start :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (())
start object_ a1 a2 = jmethod object_ "start" (\() -> (start_impl (javaCast object_ :: GDDialogueTree))) () a1 a2

start_super :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (())
start_super object_ a1 a2 = (start_impl (javaCast object_ :: GDDialogueTree)) a1 a2

start_impl :: GDDialogueTree -> String -> Int64 -> IO (())
start_impl this !title !frame = do
    javaCatchReturn $ do
        jset (this).kind (jforceString (""))
        (HashMap.containsKey ((jget (this).branches)) title) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        Control.Monad.void (HashSet.add ((jget (this).visited)) title)
        Control.Monad.void (ArrayList.clear ((jget (this).lines)))
        Control.Monad.void (ArrayList.clear ((jget (this).enabled)))
        Control.Monad.void (ArrayList.clear ((jget (this).choices)))
        Control.Monad.void (ArrayList.clear ((jget (this).destinations)))
        jset (this).cursor (0)
        jset (this).waitUntil ((0 :: Int64))
        jset (this).line (jforceString (""))
        jset (this).visible (0)
        hoisted_N70064 <- (HashMap.get ((jget (this).branches)) title)
        body <- jpure ((javaCast hoisted_N70064 :: String))
        at <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jget at) < (Prelude.length body)) $ javaIteration (do { loop }) $ do
            end <- jpure ((jstringIndexOf body '\n' (jget at)))
            line <- jpure ((jstringTrim (Prelude.take (((if (end < 0) then (Prelude.length body) else end)) - ((jget at))) (Prelude.drop ((jget at)) body))))
            when (Prelude.not (Prelude.null line)) $ do
                Control.Monad.void (ArrayList.add ((jget (this).lines)) line)
            jset at ((if (end < 0) then (Prelude.length body) else (jint (end + 1))))
        Control.Monad.void (GDDialogueTree.next this (frame))
    pure ()


command :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (())
command object_ a1 a2 = jmethod object_ "command" (\() -> (command_impl (javaCast object_ :: GDDialogueTree))) () a1 a2

command_super :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (())
command_super object_ a1 a2 = (command_impl (javaCast object_ :: GDDialogueTree)) a1 a2

command_impl :: GDDialogueTree -> String -> Int64 -> IO (())
command_impl this !token !frame = do
        space <- jpure ((jstringIndexOf token ' ' 0))
        name <- jpure ((if (space < 0) then token else (Prelude.take ((space) - (0)) (Prelude.drop (0) token))))
        arguments <- jpure ((if (space < 0) then "" else (jstringTrim (Prelude.drop (jint (space + 1)) token))))
        if ("if" == name) then do
            hoisted_N72118 <- (GDDialogueTree.active this)
            Control.Monad.void (ArrayList.add ((jget (this).enabled)) ((hoisted_N72118 && (jio (GDDialogueTree.condition this arguments)))))
        else if (("else" == name) && (Prelude.not (jio (ArrayList.isEmpty ((jget (this).enabled)))))) then do
            hoisted_N71935 <- (ArrayList.size ((jget (this).enabled)))
            hoisted_N71903 <- (ArrayList.remove ((jget (this).enabled)) (jint (hoisted_N71935 - 1)))
            prior <- jpure (((javaCast hoisted_N71903 :: Bool)))
            hoisted_N72031 <- (GDDialogueTree.active this)
            Control.Monad.void (ArrayList.add ((jget (this).enabled)) ((hoisted_N72031 && (Prelude.not prior))))
        else if (("endif" == name) && (Prelude.not (jio (ArrayList.isEmpty ((jget (this).enabled)))))) then do
            hoisted_N71833 <- (ArrayList.size ((jget (this).enabled)))
            Control.Monad.void (ArrayList.remove ((jget (this).enabled)) (jint (hoisted_N71833 - 1)))
        else (GDDialogueTree.active this) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            separator <- jpure ((jstringIndexOf arguments " to " 0))
            if (("set" == name) && (separator > 0)) then do
                Control.Monad.void (HashMap.put ((jget (this).flags)) (jstringTrim (jstringReplace (Prelude.take ((separator) - (0)) (Prelude.drop (0) arguments)) "$" "")) (Prelude.map Data.Char.toLower (jstringTrim (Prelude.drop (jint (separator + 4)) arguments)) == "true"))
            else if ("wait" == name) then do
                hoisted_N71541 <- jcurrentTimeMillis
                hoisted_N71562 <- (jparseInt arguments)
                jset (this).waitUntil ((hoisted_N71541 + ((Prelude.fromIntegral hoisted_N71562))))
            else do
                readIORef (this).called >>= \javaGuardValue_ -> when (javaGuardValue_ /= frame) $ do
                    Control.Monad.void (HashMap.clear ((jget (this).commands)))
                Control.Monad.void (HashMap.put ((jget (this).commands)) name arguments)
                jset (this).commandField (jforceString (name))
                jset (this).parameters (jforceString (arguments))
                jset (this).called (frame)
        pure ()


next :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
next object_ a1 = jmethod object_ "next" (\() -> (next_impl (javaCast object_ :: GDDialogueTree))) () a1

next_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
next_super object_ a1 = (next_impl (javaCast object_ :: GDDialogueTree)) a1

next_impl :: GDDialogueTree -> Int64 -> IO (())
next_impl this !frame = do
    javaCatchReturn $ do
        jset (this).kind (jforceString (""))
        Control.Monad.void (ArrayList.clear ((jget (this).choices)))
        Control.Monad.void (ArrayList.clear ((jget (this).destinations)))
        fix $ \loop -> pure () >>= \() -> readIORef (this).cursor >>= \javaGuardValue_ -> when (javaGuardValue_ < (jio (ArrayList.size ((jget (this).lines))))) $ javaIteration (loop) $ do
            hoisted_N72375 <- jpure ((jpostIncrement (this).cursor (jint . (+ 1))))
            hoisted_N72348 <- (ArrayList.get ((jget (this).lines)) (hoisted_N72375))
            value <- newIORef =<< jpure ((javaCast hoisted_N72348 :: String))
            fix $ \loop -> pure () >>= \() -> when ((Data.List.isPrefixOf "<<" (jget value)) && (Data.List.isInfixOf ">>" (jget value))) $ javaIteration (loop) $ do
                end <- jpure ((jstringIndexOf (jget value) ">>" 0))
                Control.Monad.void (GDDialogueTree.command this (jstringTrim (Prelude.take ((end) - (2)) (Prelude.drop (2) (jget value)))) (frame))
                jset value (jforceString ((jstringTrim (Prelude.drop (jint (end + 2)) (jget value)))))
            when ((Prelude.not (jio (GDDialogueTree.active this))) || (Prelude.null (jget value))) $ do
                throwIO JavaContinue
            option <- jpure ((jstringIndexOf (jget value) "[[" 0))
            when (option > 0) $ do
                hoisted_N72878 <- jpure ((jget (this).cursor))
                Control.Monad.void (ArrayList.add_2 ((jget (this).lines)) hoisted_N72878 (Prelude.drop option (jget value)))
                jset value (jforceString ((jstringTrim (Prelude.take ((option) - (0)) (Prelude.drop (0) (jget value))))))
            when ((Data.List.isPrefixOf "[[" (jget value)) && (Data.List.isInfixOf "]]" (jget value))) $ do
                fix $ \loop -> pure () >>= \() -> when ((Data.List.isPrefixOf "[[" (jget value)) && (Data.List.isInfixOf "]]" (jget value))) $ javaIteration (loop) $ do
                    close <- jpure ((jstringIndexOf (jget value) "]]" 0))
                    item <- jpure ((jstringTrim (Prelude.take ((close) - (2)) (Prelude.drop (2) (jget value)))))
                    bar <- jpure ((jstringIndexOf item '|' 0))
                    Control.Monad.void (ArrayList.add ((jget (this).choices)) (if (bar < 0) then item else (jstringTrim (Prelude.take ((bar) - (0)) (Prelude.drop (0) item)))))
                    Control.Monad.void (ArrayList.add ((jget (this).destinations)) (jstringTrim (Prelude.drop (jint (bar + 1)) item)))
                    jset value (jforceString ((jstringTrim (Prelude.drop (jint (close + 2)) (jget value)))))
                when (((jget (this).cursor) < (jio (ArrayList.size ((jget (this).lines))))) && (Data.List.isPrefixOf "[[" ((javaCast (jio (ArrayList.get ((jget (this).lines)) (jget (this).cursor))) :: String)))) $ do
                    throwIO JavaContinue
                jset (this).kind (jforceString ("options"))
                jset (this).selected (0)
                jset (this).changed (frame)
                javaReturn (())
            jset (this).kind (jforceString ("text"))
            Control.Monad.void (ArrayList.clear ((jget (this).offsets)))
            Control.Monad.void (ArrayList.clear ((jget (this).directives)))
            jset (this).nextDirective (0)
            content <- (StringBuilder.new_)
            start <- newIORef =<< jpure (0 :: Int)
            Control.Exception.handle (\JavaBreak -> pure ()) $ fix $ \loop -> pure () >>= \() -> readIORef start >>= \javaGuardValue_ -> when (javaGuardValue_ < (Prelude.length (jget value))) $ javaIteration (loop) $ do
                open <- jpure ((jstringIndexOf (jget value) "<<" (jget start)))
                close <- jpure ((if (open < 0) then (Prelude.negate 1) else (jstringIndexOf (jget value) ">>" (jint (open + 2)))))
                when (close < 0) $ do
                    Control.Monad.void (StringBuilder.append content (Prelude.drop (jget start) (jget value)))
                    throwIO JavaBreak
                Control.Monad.void (StringBuilder.append content (Prelude.take ((open) - ((jget start))) (Prelude.drop ((jget start)) (jget value))))
                hoisted_N74446 <- (StringBuilder.length content)
                Control.Monad.void (ArrayList.add ((jget (this).offsets)) ((hoisted_N74446)))
                Control.Monad.void (ArrayList.add ((jget (this).directives)) (jstringTrim (Prelude.take ((close) - ((jint (open + 2)))) (Prelude.drop ((jint (open + 2))) (jget value)))))
                jset start ((jint (close + 2)))
            assignedValue <- (StringBuilder.toString content)
            jset (this).line (assignedValue)
            jset (this).visible (0)
            javaReturn (())
    pure ()


optionCount :: (JavaObjectClass this_) => this_ -> IO (Int)
optionCount object_ = jmethod object_ "optionCount" (\() -> (optionCount_impl (javaCast object_ :: GDDialogueTree))) ()

optionCount_super :: (JavaObjectClass this_) => this_ -> IO (Int)
optionCount_super object_ = (optionCount_impl (javaCast object_ :: GDDialogueTree))

optionCount_impl :: GDDialogueTree -> IO (Int)
optionCount_impl this = do
        (ArrayList.size ((jget (this).choices)))


option :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
option object_ a1 = jmethod object_ "option" (\() -> (option_impl (javaCast object_ :: GDDialogueTree))) () a1

option_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
option_super object_ a1 = (option_impl (javaCast object_ :: GDDialogueTree)) a1

option_impl :: GDDialogueTree -> Int -> IO (String)
option_impl this !index = do
        jpure ((if ((index >= 0) && (index < (jio (ArrayList.size ((jget (this).choices)))))) then ((javaCast (jio (ArrayList.get ((jget (this).choices)) index)) :: String)) else ""))


expression :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
expression object_ a1 a2 = jmethod object_ "expression" (\() -> (expression_impl (javaCast object_ :: GDDialogueTree))) () a1 a2

expression_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (String)
expression_super object_ a1 a2 = (expression_impl (javaCast object_ :: GDDialogueTree)) a1 a2

expression_impl :: GDDialogueTree -> String -> String -> IO (String)
expression_impl this !function !argument = do
    javaCatchReturn $ do
        parts <- newIORef =<< jpure (javaNull)
        index <- newIORef =<< jpure (0 :: Int)
        text <- newIORef =<< jpure (javaNull)
        case function of
            switchValue | switchValue == "LineText" -> do
                javaReturn ((jget (this).line))
            switchValue | switchValue == "ClippedLineText" -> do
                javaReturn ((Prelude.take (((jget (this).visible)) - (0)) (Prelude.drop (0) (jget (this).line))))
            switchValue | switchValue == "CommandParameter" -> do
                when ("-1" == argument) $ do
                    javaReturn ((jget (this).commandField))
                assignedValue <- (pure (jstringSplit (jget (this).parameters) " "))
                jset parts (assignedValue)
                assignedValue <- (jparseInt argument)
                jset index (assignedValue)
                javaReturn ((if (((jget index) >= 0) && ((jget index) < (jlength (jget parts)))) then (jindex ((jget parts)) ((jget index))) else ""))
            switchValue | switchValue == "VerticalOptionsList" -> do
                assignedValue <- (StringBuilder.new_)
                jset text (assignedValue)
                forM_ [0 .. (jio (ArrayList.size ((jget (this).choices)))) - 1] $ \i -> javaIteration (pure ()) $ do
                    when (i > 0) $ do
                        Control.Monad.void (StringBuilder.append ((jget text)) '\n')
                    hoisted_N75684 <- jpure ((jget (this).selected))
                    hoisted_N75644 <- (StringBuilder.append ((jget text)) (if (i == hoisted_N75684) then argument else " "))
                    hoisted_N75723 <- (ArrayList.get ((jget (this).choices)) i)
                    Control.Monad.void (StringBuilder.append hoisted_N75644 (javaCast hoisted_N75723 :: String))
                javaReturn =<< (StringBuilder.toString ((jget text)))
            _ -> do
                javaReturn ("")


select :: (JavaObjectClass this_) => this_ -> Int -> Int64 -> IO (())
select object_ a1 a2 = jmethod object_ "select" (\() -> (select_impl (javaCast object_ :: GDDialogueTree))) () a1 a2

select_super :: (JavaObjectClass this_) => this_ -> Int -> Int64 -> IO (())
select_super object_ a1 a2 = (select_impl (javaCast object_ :: GDDialogueTree)) a1 a2

select_impl :: GDDialogueTree -> Int -> Int64 -> IO (())
select_impl this !index !frame = do
    javaCatchReturn $ do
        count <- (ArrayList.size ((jget (this).choices)))
        when (count == 0) $ do
            javaReturn (())
        next <- jpure ((jirem ((jint (((jirem index count)) + count))) count))
        readIORef (this).selected >>= \javaGuardValue_ -> when (javaGuardValue_ /= next) $ do
            jset (this).selected (next)
            jset (this).changed (frame)
    pure ()


runDirectives :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
runDirectives object_ a1 = jmethod object_ "runDirectives" (\() -> (runDirectives_impl (javaCast object_ :: GDDialogueTree))) () a1

runDirectives_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
runDirectives_super object_ a1 = (runDirectives_impl (javaCast object_ :: GDDialogueTree)) a1

runDirectives_impl :: GDDialogueTree -> Int64 -> IO (())
runDirectives_impl this !frame = do
        fix $ \loop -> pure () >>= \() -> when (((jget (this).nextDirective) < (jio (ArrayList.size ((jget (this).offsets))))) && (((javaCast (jio (ArrayList.get ((jget (this).offsets)) (jget (this).nextDirective))) :: Int)) <= (jget (this).visible))) $ javaIteration (loop) $ do
            hoisted_N76392 <- jpure ((jpostIncrement (this).nextDirective (jint . (+ 1))))
            hoisted_N76365 <- (ArrayList.get ((jget (this).directives)) (hoisted_N76392))
            Control.Monad.void (GDDialogueTree.command this (javaCast hoisted_N76365 :: String) (frame))
        pure ()


-- throws Exception
saveState :: (JavaObjectClass this_) => this_ -> IO (String)
saveState object_ = jmethod object_ "saveState" (\() -> (saveState_impl (javaCast object_ :: GDDialogueTree))) ()

saveState_super :: (JavaObjectClass this_) => this_ -> IO (String)
saveState_super object_ = (saveState_impl (javaCast object_ :: GDDialogueTree))

saveState_impl :: GDDialogueTree -> IO (String)
saveState_impl this = do
        data_ <- (JSONObject.new_)
        variables <- (JSONObject.new_)
        seen <- (JSONObject.new_)
        (HashMap.keySet ((jget (this).flags))) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: String) >>= \name -> javaIteration (pure ()) $ do
            hoisted_N76809 <- (HashMap.get ((jget (this).flags)) (jget name))
            Control.Monad.void (JSONObject.put variables (jget name) (javaCast hoisted_N76809 :: Bool))
        jpure ((jget (this).visited)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: String) >>= \name -> javaIteration (pure ()) $ do
            Control.Monad.void (JSONObject.put seen (jget name) True)
        Control.Monad.void (JSONObject.put data_ "variables" variables)
        Control.Monad.void (JSONObject.put data_ "visited" seen)
        (JSONObject.toString_j0 data_)


-- throws Exception
loadState :: (JavaObjectClass this_) => this_ -> String -> IO (())
loadState object_ a1 = jmethod object_ "loadState" (\() -> (loadState_impl (javaCast object_ :: GDDialogueTree))) () a1

loadState_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
loadState_super object_ a1 = (loadState_impl (javaCast object_ :: GDDialogueTree)) a1

loadState_impl :: GDDialogueTree -> String -> IO (())
loadState_impl this !value = do
    javaCatchReturn $ do
        when (Prelude.null value) $ do
            javaReturn (())
        data_ <- (JSONObject.new_1 value)
        variables <- (JSONObject.getJSONObject data_ "variables")
        seen <- (JSONObject.getJSONObject data_ "visited")
        Control.Monad.void (HashMap.clear ((jget (this).flags)))
        Control.Monad.void (HashSet.clear ((jget (this).visited)))
        (JSONObject.keysAsArray variables) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \key -> javaIteration (pure ()) $ do
            hoisted_N77483 <- (Any.toString ((jget key)))
            hoisted_N77552 <- (Any.toString ((jget key)))
            hoisted_N77522 <- (Any.toString ((jio (JSONObject.get variables (hoisted_N77552)))))
            Control.Monad.void (HashMap.put ((jget (this).flags)) (hoisted_N77483) (Prelude.map Data.Char.toLower (hoisted_N77522) == "true"))
        (JSONObject.keysAsArray seen) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \key -> javaIteration (pure ()) $ do
            when (Prelude.map Data.Char.toLower (jio (Any.toString ((jio (JSONObject.get seen (jio (Any.toString ((jget key))))))))) == "true") $ do
                hoisted_N77752 <- (Any.toString ((jget key)))
                Control.Monad.void (HashSet.add ((jget (this).visited)) (hoisted_N77752))
    pure ()


-- throws Exception
execute :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> Int64 -> IO (Bool)
execute object_ a1 a2 a3 = jmethod object_ "execute" (\() -> (execute_impl (javaCast object_ :: GDDialogueTree))) () a1 a2 a3

execute_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> Int64 -> IO (Bool)
execute_super object_ a1 a2 a3 = (execute_impl (javaCast object_ :: GDDialogueTree)) a1 a2 a3

execute_impl :: GDDialogueTree -> GDInstruction.GDInstruction -> String -> Int64 -> IO (Bool)
execute_impl this instruction !type_ !frame = do
    javaCatchReturn $ do
        requested <- newIORef =<< jpure ("")
        path <- newIORef =<< jpure ("")
        owner <- newIORef =<< jpure (javaNull)
        case type_ of
            switchValue | switchValue == "KeyPressed" -> do
                hoisted_N78058 <- (GDInstruction.p instruction 1)
                javaReturn =<< (GDInstructionState.held ((jget (javaCast (instruction) :: GDInstructionOperands.GDInstructionOperands).state)) (hoisted_N78058))
            switchValue | switchValue == "KeyReleased" -> do
                hoisted_N78141 <- (GDInstruction.p instruction 1)
                javaReturn =<< (GDInstructionState.justReleased ((jget (javaCast (instruction) :: GDInstructionOperands.GDInstructionOperands).state)) (hoisted_N78141))
            switchValue | switchValue == "LoadDialogueFromJsonFile" -> do
                hoisted_N78207 <- (GDInstruction.p instruction 1)
                Control.Monad.void (GDDialogueTree.load this (hoisted_N78207))
                pure ()
            switchValue | switchValue == "StartDialogueFromBranch" -> do
                hoisted_N78297 <- (GDInstruction.p instruction 0)
                hoisted_N78276 <- (GDInstruction.text instruction (hoisted_N78297))
                Control.Monad.void (GDDialogueTree.start this (hoisted_N78276) (frame))
                pure ()
            switchValue | switchValue == "IsDialogueRunning" -> do
                javaReturn ((Prelude.not (Prelude.null (jget (this).kind))) :: Bool)
            switchValue | switchValue == "IsDialogueLineType" -> do
                hoisted_N78468 <- (GDInstruction.p instruction 0)
                hoisted_N78447 <- (GDInstruction.text instruction (hoisted_N78468))
                javaReturn (((jget (this).kind) == (hoisted_N78447)) :: Bool)
            switchValue | switchValue == "IsCommandCalled" -> do
                hoisted_N78550 <- (GDInstruction.p instruction 0)
                assignedValue <- (GDInstruction.text instruction (hoisted_N78550))
                jset requested (assignedValue)
                when (((jget (this).called) /= frame) || (Prelude.not (jio (HashMap.containsKey ((jget (this).commands)) (jget requested))))) $ do
                    javaReturn (False :: Bool)
                jset (this).commandField (jforceString ((jget requested)))
                hoisted_N78744 <- (HashMap.get ((jget (this).commands)) (jget requested))
                jset (this).parameters ((javaCast hoisted_N78744 :: String))
                javaReturn (True :: Bool)
            switchValue | switchValue == "GoToNextLine" -> do
                Control.Monad.void (GDDialogueTree.next this (frame))
                pure ()
            switchValue | switchValue == "HasClippedTextScrollingCompleted" -> do
                hoisted_N78880 <- jpure ((jget (this).visible))
                javaReturn ((hoisted_N78880 >= (Prelude.length (jget (this).line))) :: Bool)
            switchValue | switchValue == "CompleteClippedTextScrolling" -> do
                jset (this).visible ((Prelude.length (jget (this).line)))
                Control.Monad.void (GDDialogueTree.runDirectives this (frame))
                pure ()
            switchValue | switchValue == "ScrollClippedText" -> do
                when (((jget (this).visible) < (Prelude.length (jget (this).line))) && ((jio jcurrentTimeMillis) >= (jget (this).waitUntil))) $ do
                    hoisted_N79187 <- jpure ((jpostIncrement (this).visible (jint . (+ 1))))
                    first <- jpure (((jget (this).line) Prelude.!! (hoisted_N79187)))
                    when (((((Prelude.fromIntegral (Prelude.fromEnum first))) >= 0xd800) && (((Prelude.fromIntegral (Prelude.fromEnum first))) <= 0xdbff)) && ((jget (this).visible) < (Prelude.length (jget (this).line)))) $ do
                        jset (this).visible (jint ((jget (this).visible) + 1))
                    Control.Monad.void (GDDialogueTree.runDirectives this (frame))
                pure ()
            switchValue | switchValue == "SelectPreviousOption" -> do
                Control.Monad.void (GDDialogueTree.select this (jint ((jget (this).selected) - 1)) (frame))
                pure ()
            switchValue | switchValue == "SelectNextOption" -> do
                Control.Monad.void (GDDialogueTree.select this (jint ((jget (this).selected) + 1)) (frame))
                pure ()
            switchValue | switchValue == "SelectOption" -> do
                hoisted_N79611 <- (GDInstruction.n instruction 0)
                Control.Monad.void (GDDialogueTree.select this (jd2i hoisted_N79611) (frame))
                pure ()
            switchValue | switchValue == "ConfirmSelectOption" -> do
                (ArrayList.isEmpty ((jget (this).destinations))) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    hoisted_N79739 <- (ArrayList.get ((jget (this).destinations)) (jget (this).selected))
                    Control.Monad.void (GDDialogueTree.start this (javaCast hoisted_N79739 :: String) (frame))
                pure ()
            switchValue | switchValue == "HasSelectedOptionChanged" -> do
                javaReturn ((frame == (jget (this).changed)) :: Bool)
            switchValue | switchValue == "WasBranchVisited" -> do
                hoisted_N79931 <- (GDInstruction.p instruction 0)
                hoisted_N79910 <- (GDInstruction.text instruction (hoisted_N79931))
                javaReturn =<< (HashSet.contains ((jget (this).visited)) (hoisted_N79910))
            switchValue | switchValue == "SetBooleanVariable" -> do
                hoisted_N80034 <- (GDInstruction.p instruction 0)
                hoisted_N80013 <- (GDInstruction.text instruction (hoisted_N80034))
                hoisted_N80083 <- (GDInstruction.p instruction 1)
                Control.Monad.void (HashMap.put ((jget (this).flags)) (hoisted_N80013) (Prelude.map Data.Char.toLower (hoisted_N80083) == "true"))
                pure ()
            switchValue | switchValue == "CompareDialogueStateBooleanVariable" -> do
                hoisted_N80203 <- (GDInstruction.p instruction 0)
                hoisted_N80182 <- (GDInstruction.text instruction (hoisted_N80203))
                hoisted_N80155 <- (HashMap.getOrDefault ((jget (this).flags)) (hoisted_N80182) (False))
                hoisted_N80274 <- (GDInstruction.p instruction 1)
                javaReturn ((((javaCast hoisted_N80155 :: Bool)) == (Prelude.map Data.Char.toLower (hoisted_N80274) == "true")) :: Bool)
            switchValue | switchValue == "SaveState" -> do
                hoisted_N80378 <- (GDInstruction.p instruction 0)
                hoisted_N80357 <- (GDInstruction.owner instruction (hoisted_N80378))
                hoisted_N80408 <- (GDInstruction.p instruction 0)
                hoisted_N80436 <- (GDDialogueTree.saveState this)
                Control.Monad.void (GDInstructionVariables.set ((jget (javaCast (instruction) :: GDInstructionOperands.GDInstructionOperands).variables)) (hoisted_N80357) (hoisted_N80408) (hoisted_N80436))
                pure ()
            switchValue | switchValue == "LoadState" -> do
                assignedValue <- (GDInstruction.p instruction 0)
                jset path (assignedValue)
                assignedValue <- (GDInstruction.owner instruction (jget path))
                jset owner (assignedValue)
                (GDInstructionVariables.has ((jget (javaCast (instruction) :: GDInstructionOperands.GDInstructionOperands).variables)) (jget owner) (jget path)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    hoisted_N80634 <- (Any.toString ((jio (GDInstructionVariables.get ((jget (javaCast (instruction) :: GDInstructionOperands.GDInstructionOperands).variables)) (jget owner) (jget path)))))
                    Control.Monad.void (GDDialogueTree.loadState this (hoisted_N80634))
                pure ()
            switchValue | switchValue == "ClearState" -> do
                Control.Monad.void (HashMap.clear ((jget (this).flags)))
                Control.Monad.void (HashSet.clear ((jget (this).visited)))
                pure ()
            _ -> do
                javaReturn (False :: Bool)
        jpure (True)


