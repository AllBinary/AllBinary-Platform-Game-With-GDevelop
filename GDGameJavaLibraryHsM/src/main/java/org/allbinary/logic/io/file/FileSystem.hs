{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file
module FileSystem where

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
import qualified AbFileSystem -- same package or java.lang
import qualified FilePathData -- same package or java.lang
import qualified GDScreenshot -- org.allbinary.game.layout.GDScreenshot
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbPathData -- org.allbinary.logic.io.path.AbPathData
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified SystemProperties -- org.allbinary.logic.system.os.SystemProperties
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data FileSystem = FileSystem
    { header_ :: JavaHeader
    }

instance JavaNull FileSystem where
    javaNull = javaNullRecord "FileSystem"

instance JavaEquals FileSystem where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq FileSystem where
    (==) = jrecordEquals

instance JavaObjectClass FileSystem where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.io.file.FileSystem"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO FileSystem
newRecord_ = do
    header_ <- newJavaHeader
    let this = FileSystem header_
    jregisterLevel header_ this
    pure this

initFields_ :: FileSystem -> IO ()
initFields_ this = do
    pure ()

new_ :: IO FileSystem
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: FileSystem -> IO ()
init_ this = do
    initFields_ this


pathExists :: String -> IO (Bool)
pathExists !path = do
        (AbFileSystem.isDirectoryOrFile ((jio (AbFileSystem.getInstance))) path)


loadStringFromFileSync :: String -> IO (String)
loadStringFromFileSync !path = do
        logUtil <- (LogUtil.getInstance)
        commonStrings <- (CommonStrings.getInstance)
        Control.Monad.void (LogUtil.putF logUtil path commonStrings (jget (commonStrings).pROCESS))
        (AbFileSystem.readAsString_j1 ((jio (AbFileSystem.getInstance))) path)


directoryName :: String -> IO (String)
directoryName !currentDirPath = do
        name <- (AbPathData.removeNameFromPath ((jio (AbPathData.getInstance))) currentDirPath)
        jpure (name)


readDirectory :: String -> JavaArray (String) -> IO (JavaArray (String))
readDirectory !currentDirPath fileList = do
    fileList <- newIORef fileList
    javaCatchReturn $ do
        pAGE_SIZE <- jpure (15)
        logUtil <- (LogUtil.getInstance)
        commonStrings <- (CommonStrings.getInstance)
        stringUtil <- (StringUtil.getInstance)
        path <- (FileSystem.fixPath currentDirPath)
        realFilePathAsStringArray <- (AbFileSystem.getFilesAsStringArrayForPath ((jio (AbFileSystem.getInstance))) path)
        when (realFilePathAsStringArray == javaNull) $ do
            javaReturn ((jnewArray (pAGE_SIZE) javaNull :: JavaArray (String)))
        totalPages <- jpure ((jint (((jidiv (jlength realFilePathAsStringArray) pAGE_SIZE)) + 1)))
        jset fileList ((jnewArray ((jint (totalPages * pAGE_SIZE))) javaNull))
        size <- jpure ((jlength realFilePathAsStringArray))
        hoisted_N66926 <- (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.new_))) "FileSystem::ReadDirectory - total files: "))) size))))
        Control.Monad.void (LogUtil.putF logUtil (hoisted_N66926) currentDirPath (jget (commonStrings).pROCESS))
        remainingPageSize <- jpure ((jint ((jlength (jget fileList)) - (jlength realFilePathAsStringArray))))
        forM_ [size .. remainingPageSize - 1] $ \index -> javaIteration (pure ()) $ do
            jsetIndex ((jget fileList)) (index) (jforceString ((jget (stringUtil).eMPTY_STRING)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jsetIndex ((jget fileList)) (index) (jforceString ((jindex realFilePathAsStringArray (index))))
        jpure ((jget fileList))


fixPath :: String -> IO (String)
fixPath !path = do
    javaCatchReturn $ do
        when (Data.List.isSuffixOf (jget ((jio (CommonSeps.getInstance))).cOLON) path) $ do
            hoisted_N67497 <- (FilePathData.getInstance)
            javaReturn ((jconcatStrings [(path), (javaToString (jget (hoisted_N67497).sEPARATORCHAR))]))
        jpure (path)


desktopPath :: IO (String)
desktopPath = do
        (GDScreenshot.desktopPath ((jio (GDScreenshot.getInstance))))


userHomePath :: IO (String)
userHomePath = do
        (SystemProperties.getUserHomePath ((jio (SystemProperties.getInstance))))


pathDelimiter :: IO (Char)
pathDelimiter = do
        hoisted_N67734 <- (FilePathData.getInstance)
        sEPARATOR <- jpure ((jget (hoisted_N67734).sEPARATORCHAR))
        jpure (sEPARATOR)


extensionName :: String -> IO (String)
extensionName !fullPath = do
    javaCatchReturn $ do
        pathData <- (AbPathData.getInstance)
        name <- (AbPathData.getNameFromPath pathData fullPath)
        if (Data.List.isPrefixOf (jget (pathData).eXTENSION_SEP) name) then do
            hoisted_N68023 <- (StringUtil.getInstance)
            javaReturn ((jget (hoisted_N68023).eMPTY_STRING))
        else do
            javaReturn =<< (AbPathData.getExtensionWithDot pathData name)


main :: JavaArray (String) -> IO (())
main args = do
        pure ()


