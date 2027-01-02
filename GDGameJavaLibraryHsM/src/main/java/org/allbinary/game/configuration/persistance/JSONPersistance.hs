{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.game.configuration.persistance
module JSONPersistance (module JSONPersistance, module BasicPersitance) where

import BasicPersitance hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getRecordId, getRecordId_super, getRecordId_impl, recordName, recordName_super, recordName_impl, loadAll_j1, loadAll_j1_super, loadAll_j1_impl, loadAll, loadAll_j2, loadAll_j2_super, loadAll_j2_impl, loadAll, save, save_super, save_impl, getJSONAsString, getJSONAsString_super, getJSONAsString_impl, tsUtil, jSON_)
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
import qualified NullRecordFilter -- same package or java.lang
import qualified NullRecordComparator -- same package or java.lang
import qualified LogUtil -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified PersistanceStrings -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified ByteArrayInputStream -- java.io.ByteArrayInputStream
import qualified ByteArrayOutputStream -- java.io.ByteArrayOutputStream
import qualified DataInputStream -- java.io.DataInputStream
import qualified DataOutputStream -- java.io.DataOutputStream
import qualified RecordEnumeration -- javax.microedition.rms.RecordEnumeration
import qualified RecordStore -- javax.microedition.rms.RecordStore
import qualified TsUtil -- org.allbinary.TsUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified BasicPersitance

default (Int, Int64, Double)

data JSONPersistance = JSONPersistance
    { header_ :: JavaHeader
    , base :: BasicPersitance.BasicPersitance
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull JSONPersistance where
    javaNull = javaNullRecord "JSONPersistance"

instance JavaEquals JSONPersistance where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq JSONPersistance where
    (==) = jrecordEquals

instance JavaObjectClass JSONPersistance where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.configuration.persistance.JSONPersistance"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BasicPersitance.BasicPersitance) a => JavaFieldOf.JFieldOf n JSONPersistance a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (TsUtil.TsUtil)) => JavaFieldOf.JFieldOf "tsUtil" JSONPersistance a where
    jfieldOf object = object.tsUtil

jSON_ :: String
jSON_ = "JSON "

newRecord_ :: IO JSONPersistance
newRecord_ = do
    base <- BasicPersitance.newRecord_
    let header_ = base.header_
    tsUtil <- newIORef javaNull
    let this = JSONPersistance header_ base tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getRecordId" (\() -> getRecordId_impl this)
    jregisterMethod header_ "loadAll" (\() -> loadAll_j1_impl this)
    jregisterMethod header_ "loadAll_2" (\() -> loadAll_j2_impl this)
    jregisterMethod header_ "save" (\() -> save_impl this)
    jregisterMethod header_ "getJSONAsString" (\() -> getJSONAsString_impl this)
    pure this

initFields_ :: JSONPersistance -> IO ()
initFields_ this = do
    jset this.tsUtil =<< (TsUtil.getInstance)
    pure ()

new_1 :: String -> IO JSONPersistance
new_1 recordId = do
    this <- newRecord_
    init_1 this recordId
    pure this

init_1 :: JSONPersistance -> String -> IO ()
init_1 this recordId = do
        BasicPersitance.init_1 this.base (recordId)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


getRecordId :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (String)
getRecordId object_ a1 = jmethod object_ "getRecordId" (\() -> (getRecordId_impl (javaCast object_ :: JSONPersistance))) () a1

getRecordId_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (String)
getRecordId_super object_ a1 = (getRecordId_impl (javaCast object_ :: JSONPersistance)) a1

getRecordId_impl :: JSONPersistance -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (String)
getRecordId_impl this client = do
        hoisted_N66074 <- (BasicPersitance.getRecordId_super this.base client)
        (JSONPersistance.recordName (hoisted_N66074))


recordName :: String -> IO (String)
recordName !fullName = do
    javaCatchReturn $ do
        when ((Prelude.length fullName) <= 32) $ do
            javaReturn (fullName)
        suffix <- jpure ((Numeric.showHex (Prelude.fromIntegral (javaHashCode fullName) :: Data.Word.Word32) ""))
        jpure ((jconcatStrings [((Prelude.take (((jint (31 - (Prelude.length suffix)))) - (0)) (Prelude.drop (0) fullName))), ("_"), (suffix)]))


-- throws Exception
loadAll_j1 :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
loadAll_j1 object_ a1 = jmethod object_ "loadAll" (\() -> (loadAll_j1_impl (javaCast object_ :: JSONPersistance))) () a1

loadAll_j1_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
loadAll_j1_super object_ a1 = (loadAll_j1_impl (javaCast object_ :: JSONPersistance)) a1

loadAll_j1_impl :: JSONPersistance -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
loadAll_j1_impl this abeClientInformation = do
        Control.Monad.void (JSONPersistance.loadAll_j2 this abeClientInformation 1)
        pure ()


-- throws Exception
loadAll_j2 :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> Int -> IO (())
loadAll_j2 object_ a1 a2 = jmethod object_ "loadAll_2" (\() -> (loadAll_j2_impl (javaCast object_ :: JSONPersistance))) () a1 a2

loadAll_j2_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> Int -> IO (())
loadAll_j2_super object_ a1 a2 = (loadAll_j2_impl (javaCast object_ :: JSONPersistance)) a1 a2

loadAll_j2_impl :: JSONPersistance -> AbeClientInformationInterface.AbeClientInformationInterface -> Int -> IO (())
loadAll_j2_impl this abeClientInformation !size = do
        hoisted_N66590 <- (JSONPersistance.getRecordId this abeClientInformation)
        recordStore <- (RecordStore.openRecordStore_j2 (hoisted_N66590) True)
        recordEnum <- (RecordStore.enumerateRecords recordStore (javaCast (jget NullRecordFilter.nULL_RECORD_FILTER)) (javaCast NullRecordComparator.nULL_RECORD_COMPARATOR) True)
        hoisted_N66820 <- jpure ((jget (JavaFieldOf.jfieldOf @"persistanceStrings" (this))))
        hoisted_N66785 <- (StringMaker.append ((jio (StringMaker.new_))) (jget (hoisted_N66820).nUMBER_OF_RECORDS))
        hoisted_N66841 <- (RecordEnumeration.numRecords recordEnum)
        hoisted_N66767 <- (StringMaker.toString ((jio (StringMaker.appendint hoisted_N66785 (hoisted_N66841)))))
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (hoisted_N66767) this (jget ((jget (JavaFieldOf.jfieldOf @"persistanceStrings" (this)))).lOAD_ALL))
        smallIntegerSingletonFactory <- (SmallIntegerSingletonFactory.getInstance)
        stringBuffer <- (StringMaker.new_)
        byteArrayInputStream <- newIORef =<< jpure (javaNull)
        inputStream <- newIORef =<< jpure (javaNull)
        value <- newIORef =<< jpure ("")
        id <- newIORef =<< jpure (0 :: Int)
        fix $ \loop -> pure () >>= \() -> (RecordEnumeration.hasNextElement recordEnum) >>= \javaGuardValue_ -> when javaGuardValue_ $ javaIteration (loop) $ do
            assignedValue <- (RecordEnumeration.nextRecordId recordEnum)
            jset id (assignedValue)
            hoisted_N67178 <- (StringMaker.length stringBuffer)
            Control.Monad.void (StringMaker.delete stringBuffer 0 (hoisted_N67178))
            hoisted_N67228 <- (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append stringBuffer (JSONPersistance.jSON_)))) (jget ((jget (JavaFieldOf.jfieldOf @"persistanceStrings" (this)))).lOADING_ID)))) (jget id)))))
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (hoisted_N67228) this (jget ((jget (JavaFieldOf.jfieldOf @"persistanceStrings" (this)))).lOAD_ALL))
            hoisted_N67410 <- (TsUtil.getRecord ((jget (this).tsUtil)) recordStore (jget id))
            assignedValue <- (ByteArrayInputStream.new_1 (hoisted_N67410))
            jset byteArrayInputStream (assignedValue)
            assignedValue <- (DataInputStream.new_1 (jget byteArrayInputStream))
            jset inputStream (assignedValue)
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                assignedValue <- (DataInputStream.readUTF ((jget inputStream)))
                jset value (assignedValue)
                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget value) this (jget ((jget (JavaFieldOf.jfieldOf @"persistanceStrings" (this)))).lOAD_ALL))
                Control.Monad.void (BasicArrayList.add ((jget (JavaFieldOf.jfieldOf @"valueList" (this)))) (jget value))
            hoisted_N67777 <- (SmallIntegerSingletonFactory.getAt smallIntegerSingletonFactory (jget id))
            Control.Monad.void (BasicArrayList.add ((jget (JavaFieldOf.jfieldOf @"idList" (this)))) (hoisted_N67777))
        Control.Monad.void (RecordStore.closeRecordStore recordStore)
        pure ()

-- The Java overloads of loadAll by their parameter count
class JArity_JSONPersistance_loadAll f_ where
    loadAll :: f_
instance (JavaObjectClass this_, a1 ~ (AbeClientInformationInterface.AbeClientInformationInterface), r_ ~ (())) => JArity_JSONPersistance_loadAll (this_ -> a1 -> IO r_) where
    loadAll = loadAll_j1
instance (JavaObjectClass this_, a1 ~ (AbeClientInformationInterface.AbeClientInformationInterface), a2 ~ (Int), r_ ~ (())) => JArity_JSONPersistance_loadAll (this_ -> a1 -> a2 -> IO r_) where
    loadAll = loadAll_j2


-- throws Exception
save :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> String -> IO (())
save object_ a1 a2 = jmethod object_ "save" (\() -> (save_impl (javaCast object_ :: JSONPersistance))) () a1 a2

save_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> String -> IO (())
save_super object_ a1 a2 = (save_impl (javaCast object_ :: JSONPersistance)) a1 a2

save_impl :: JSONPersistance -> AbeClientInformationInterface.AbeClientInformationInterface -> String -> IO (())
save_impl this abeClientInformation !stringAsJSON = do
        hoisted_N67960 <- (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (JSONPersistance.jSON_)))) (jget ((jget (JavaFieldOf.jfieldOf @"persistanceStrings" (this)))).sAVING)))) stringAsJSON))))
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (hoisted_N67960) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sAVE))
        hoisted_N68150 <- (JSONPersistance.getRecordId this abeClientInformation)
        recordStore <- (RecordStore.openRecordStore_j2 (hoisted_N68150) True)
        byteArrayOutputStream <- (ByteArrayOutputStream.new_)
        outputStream <- (DataOutputStream.new_1 byteArrayOutputStream)
        Control.Monad.void (DataOutputStream.writeUTF outputStream (javaCast stringAsJSON :: String))
        savedGameBytes <- (ByteArrayOutputStream.toByteArray byteArrayOutputStream)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (RecordStore.closeRecordStore recordStore)
            ) $ do
            records <- (RecordStore.enumerateRecords recordStore (javaCast (jget NullRecordFilter.nULL_RECORD_FILTER)) (javaCast NullRecordComparator.nULL_RECORD_COMPARATOR) False)
            (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
                Control.Monad.void (RecordEnumeration.destroy records)
                ) $ do
                (RecordEnumeration.hasNextElement records) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                    hoisted_N68712 <- (RecordEnumeration.nextRecordId records)
                    Control.Monad.void (RecordStore.setRecord recordStore (hoisted_N68712) savedGameBytes 0 (jlength savedGameBytes))
                else do
                    Control.Monad.void (RecordStore.addRecord recordStore savedGameBytes 0 (jlength savedGameBytes))
        pure ()


getJSONAsString :: (JavaObjectClass this_) => this_ -> IO (String)
getJSONAsString object_ = jmethod object_ "getJSONAsString" (\() -> (getJSONAsString_impl (javaCast object_ :: JSONPersistance))) ()

getJSONAsString_super :: (JavaObjectClass this_) => this_ -> IO (String)
getJSONAsString_super object_ = (getJSONAsString_impl (javaCast object_ :: JSONPersistance))

getJSONAsString_impl :: JSONPersistance -> IO (String)
getJSONAsString_impl this = do
    javaCatchReturn $ do
        (BasicArrayList.size ((jget (JavaFieldOf.jfieldOf @"valueList" (this))))) >>= \javaGuardValue_ -> when (javaGuardValue_ > 0) $ do
            hoisted_N68925 <- (BasicArrayList.get ((jget (JavaFieldOf.jfieldOf @"valueList" (this)))) 0)
            javaReturn ((javaCast hoisted_N68925 :: String))
        hoisted_N68985 <- (StringUtil.getInstance)
        jpure ((jget (hoisted_N68985).eMPTY_STRING))


