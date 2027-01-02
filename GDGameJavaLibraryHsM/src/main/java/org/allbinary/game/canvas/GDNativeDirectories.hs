{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDNativeDirectories (module GDNativeDirectories, module GDDirectories) where

import GDDirectories hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, installConfigured, installConfigured_super, installConfigured_impl, existing, existing_super, existing_impl, desktopPath, desktopPath_super, desktopPath_impl, documentsPath, documentsPath_super, documentsPath_impl, validLeaf, validLeaf_super, validLeaf_impl, makeDirectory, makeDirectory_super, makeDirectory_impl, desktop, documents)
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
import qualified File -- java.io.File
import qualified IOException -- java.io.IOException
import qualified AbFileSystem -- org.allbinary.logic.io.file.AbFileSystem
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified GDDirectories

default (Int, Int64, Double)

data GDNativeDirectories = GDNativeDirectories
    { header_ :: JavaHeader
    , base :: GDDirectories.GDDirectories
    , desktop :: IORef (File.File)
    , documents :: IORef (File.File)
    }

instance JavaNull GDNativeDirectories where
    javaNull = javaNullRecord "GDNativeDirectories"

instance JavaEquals GDNativeDirectories where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDNativeDirectories where
    (==) = jrecordEquals

instance JavaObjectClass GDNativeDirectories where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDNativeDirectories"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDDirectories.GDDirectories) a => JavaFieldOf.JFieldOf n GDNativeDirectories a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (File.File)) => JavaFieldOf.JFieldOf "desktop" GDNativeDirectories a where
    jfieldOf object = object.desktop

instance (a ~ (File.File)) => JavaFieldOf.JFieldOf "documents" GDNativeDirectories a where
    jfieldOf object = object.documents

newRecord_ :: IO GDNativeDirectories
newRecord_ = do
    base <- GDDirectories.newRecord_
    let header_ = base.header_
    desktop <- newIORef javaNull
    documents <- newIORef javaNull
    let this = GDNativeDirectories header_ base desktop documents
    jregisterLevel header_ this
    jregisterMethod header_ "desktopPath" (\() -> desktopPath_impl this)
    jregisterMethod header_ "documentsPath" (\() -> documentsPath_impl this)
    jregisterMethod header_ "makeDirectory" (\() -> makeDirectory_impl this)
    pure this

initFields_ :: GDNativeDirectories -> IO ()
initFields_ this = do
    pure ()


installConfigured :: IO (())
installConfigured = do
    javaCatchReturn $ do
        root <- (System.getProperty "allbinary.gd.directoryRoot" "")
        when (Prelude.null root) $ do
            javaReturn (())
        Control.Exception.handle (\(javaCaught_ :: JavaException) -> if jexceptionIs javaCaught_ "IOException" || jexceptionIs javaCaught_ "SecurityException" then (let invalidRoot = javaCaught_ in do
            hoisted_N65989 <- (GDDirectories.new_)
            Control.Monad.void (GDDirectories.install (hoisted_N65989))
            ) else throwIO javaCaught_) $ do
            hoisted_N65925 <- (File.new_1 root)
            hoisted_N65910 <- (new_1 (hoisted_N65925))
            Control.Monad.void (GDDirectories.install (javaCast hoisted_N65910))
    pure ()

new_1 :: File.File -> IO GDNativeDirectories
new_1 root = do
    this <- newRecord_
    init_1 this root
    pure this

init_1 :: GDNativeDirectories -> File.File -> IO ()
init_1 this root = do
        GDDirectories.init_ this.base
        initFields_ this
        approved <- (GDNativeDirectories.existing root)
        hoisted_N66188 <- (File.new_2 approved "Desktop")
        assignedValue <- (GDNativeDirectories.existing (hoisted_N66188))
        jset (this).desktop (assignedValue)
        hoisted_N66269 <- (File.new_2 approved "Documents")
        assignedValue <- (GDNativeDirectories.existing (hoisted_N66269))
        jset (this).documents (assignedValue)
        pure ()


-- throws IOException
existing :: File.File -> IO (File.File)
existing directory = do
        when ((((Prelude.not (jio (File.isAbsolute directory))) || ((jio (File.getParentFile directory)) == javaNull)) || (Prelude.not (jio (AbFileSystem.isDirectory ((jio (AbFileSystem.getInstance))) (jio (File.getPath directory)))))) || (Prelude.not (jio (File.equals directory (jio (File.getCanonicalFile directory)))))) $ do
            javaThrow ((JavaException "IOException" "Expected an existing, canonical directory"))
        jpure (directory)


desktopPath :: (JavaObjectClass this_) => this_ -> IO (String)
desktopPath object_ = jmethod object_ "desktopPath" (\() -> (desktopPath_impl (javaCast object_ :: GDNativeDirectories))) ()

desktopPath_super :: (JavaObjectClass this_) => this_ -> IO (String)
desktopPath_super object_ = (desktopPath_impl (javaCast object_ :: GDNativeDirectories))

desktopPath_impl :: GDNativeDirectories -> IO (String)
desktopPath_impl this = do
        (File.getPath ((jget (this).desktop)))


documentsPath :: (JavaObjectClass this_) => this_ -> IO (String)
documentsPath object_ = jmethod object_ "documentsPath" (\() -> (documentsPath_impl (javaCast object_ :: GDNativeDirectories))) ()

documentsPath_super :: (JavaObjectClass this_) => this_ -> IO (String)
documentsPath_super object_ = (documentsPath_impl (javaCast object_ :: GDNativeDirectories))

documentsPath_impl :: GDNativeDirectories -> IO (String)
documentsPath_impl this = do
        (File.getPath ((jget (this).documents)))


validLeaf :: String -> IO (Bool)
validLeaf !name = do
    javaCatchReturn $ do
        when ((((Prelude.null name) || ((Prelude.length name) > 255)) || (Prelude.not (name == (jstringTrim name)))) || (Data.List.isSuffixOf "." name)) $ do
            javaReturn (False :: Bool)
        forM_ [0 .. (Prelude.length name) - 1] $ \index -> javaIteration (pure ()) $ do
            c <- jpure ((name Prelude.!! index))
            when (((((Prelude.not (Data.Char.isAlphaNum c)) && (((Prelude.fromIntegral (Prelude.fromEnum c))) /= (Prelude.fromIntegral (Prelude.fromEnum (' ' :: Char))))) && (((Prelude.fromIntegral (Prelude.fromEnum c))) /= (Prelude.fromIntegral (Prelude.fromEnum ('_' :: Char))))) && (((Prelude.fromIntegral (Prelude.fromEnum c))) /= (Prelude.fromIntegral (Prelude.fromEnum ('-' :: Char))))) && (((Prelude.fromIntegral (Prelude.fromEnum c))) /= (Prelude.fromIntegral (Prelude.fromEnum ('.' :: Char))))) $ do
                javaReturn (False :: Bool)
        dot <- jpure ((jstringIndexOf name '.' 0))
        base_ <- jpure ((jstringTrim ((if (dot < 0) then name else (Prelude.take ((dot) - (0)) (Prelude.drop (0) name))))))
        when (((((Prelude.null base_) || (Prelude.map Data.Char.toLower base_ == Prelude.map Data.Char.toLower "con")) || (Prelude.map Data.Char.toLower base_ == Prelude.map Data.Char.toLower "prn")) || (Prelude.map Data.Char.toLower base_ == Prelude.map Data.Char.toLower "aux")) || (Prelude.map Data.Char.toLower base_ == Prelude.map Data.Char.toLower "nul")) $ do
            javaReturn (False :: Bool)
        jpure (((((Prelude.length base_) /= 4) || (Prelude.not (Data.Char.isDigit (base_ Prelude.!! 3)))) || (((Prelude.not (jstringRegionMatches base_ True 0 "com" 0 3)) && (Prelude.not (jstringRegionMatches base_ True 0 "lpt" 0 3))))))


makeDirectory :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
makeDirectory object_ a1 = jmethod object_ "makeDirectory" (\() -> (makeDirectory_impl (javaCast object_ :: GDNativeDirectories))) () a1

makeDirectory_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
makeDirectory_super object_ a1 = (makeDirectory_impl (javaCast object_ :: GDNativeDirectories)) a1

makeDirectory_impl :: GDNativeDirectories -> String -> IO (Bool)
makeDirectory_impl this !path = do
    javaCatchReturn $ do
        Control.Exception.handle (\(javaCaught_ :: JavaException) -> if jexceptionIs javaCaught_ "IOException" || jexceptionIs javaCaught_ "SecurityException" then (let invalidDirectory = javaCaught_ in do
            javaReturn (False :: Bool)
            ) else throwIO javaCaught_) $ do
            parent <- newIORef =<< jpure (javaNull)
            if (Data.List.isPrefixOf (jconcatStrings [((jio (GDNativeDirectories.desktopPath this))), (javaToString (jio (FileSystem.pathDelimiter)))]) path) then do
                jset parent ((jget (this).desktop))
            else if (Data.List.isPrefixOf (jconcatStrings [((jio (GDNativeDirectories.documentsPath this))), (javaToString (jio (FileSystem.pathDelimiter)))]) path) then do
                jset parent ((jget (this).documents))
            else do
                javaReturn (False :: Bool)
            leaf <- jpure ((Prelude.drop (jint ((Prelude.length (jio (File.getPath ((jget parent))))) + 1)) path))
            (GDNativeDirectories.validLeaf leaf) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                javaReturn (False :: Bool)
            hoisted_N68401 <- (GDNativeDirectories.existing (jget parent))
            child <- (File.new_2 (hoisted_N68401) leaf)
            when ((Prelude.not (jio (File.equals child (jio (File.getCanonicalFile child))))) || (jio (AbFileSystem.isDirectoryOrFile ((jio (AbFileSystem.getInstance))) (jio (File.getPath child))))) $ do
                javaReturn (False :: Bool)
            javaReturn =<< (File.mkdir child)


