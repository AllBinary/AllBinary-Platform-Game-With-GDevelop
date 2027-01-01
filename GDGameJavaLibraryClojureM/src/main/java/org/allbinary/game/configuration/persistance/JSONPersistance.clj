;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.game.configuration.persistance

(ns JSONPersistance)

(JR/register 'JSONPersistance 'BasicPersitance '[])

(def jsv_JSON_ (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_JSON_ [] (JR/ensure-init jclinit-state jclinit) @jsv_JSON_)
(defn jstatic_set_JSON_ [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_JSON_ v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_JSON_ "JSON ")
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :tsUtil nil)
    (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
  this)

    
(defn jinit_1 [this p_recordId]
  (let [ l_recordId p_recordId]
        (BasicPersitance/jinit_1 this l_recordId) (jinitfields this))
  this)

(defn jnew_1 [p_recordId ]
  (let [o (JR/alloc 'JSONPersistance)] (jinit_1 o p_recordId) o))

    
(defn jm_getRecordId_1 [this p_client]
  (let [ l_client p_client]
        (JSONPersistance/jm_recordName_1 (JR/invoke-super 'BasicPersitance this :jm_getRecordId_1 l_client))))
(JR/signature 'JSONPersistance :jm_getRecordId_1 "Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;" 'jm_getRecordId_1)

    
(defn jm_recordName_1 [p_fullName]
  (let [this nil l_fullName p_fullName l_suffix (volatile! nil)](JR/method
        (if (<= (JR/slength l_fullName) 32)
            (do
            (JR/jreturn l_fullName)))
        (vreset! l_suffix (java.lang.Integer/toHexString (JR/invoke l_fullName :jm_hashCode_0)))
        (str (JR/s (str (JR/s (JR/invoke l_fullName :jm_substring_2 0 (unchecked-int (unchecked-subtract 31 (JR/slength @l_suffix))))) (JR/s "_"))) (JR/s @l_suffix)))))

    
(defn jm_loadAll_1 [this p_abeClientInformation]
  (let [ l_abeClientInformation p_abeClientInformation]
        (JR/invoke this :jm_loadAll_2 l_abeClientInformation 1)))
(JR/signature 'JSONPersistance :jm_loadAll_1 "Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;" 'jm_loadAll_1)

    
(defn jm_loadAll_2 [this p_abeClientInformation p_size]
  (let [ l_abeClientInformation p_abeClientInformation l_size p_size l_recordStore (volatile! nil) l_recordEnum (volatile! nil) l_smallIntegerSingletonFactory (volatile! nil) l_stringBuffer (volatile! nil) l_byteArrayInputStream (volatile! nil) l_inputStream (volatile! nil) l_value (volatile! nil) l_id (volatile! nil) l_index (volatile! nil)]
        (vreset! l_recordStore (JR/scall 'RecordStore :jm_openRecordStore_2 (JR/invoke this :jm_getRecordId_1 l_abeClientInformation) true))
        (vreset! l_recordEnum (JR/invoke @l_recordStore :jm_enumerateRecords_3 (JR/sget 'NullRecordFilter "NULL_RECORD_FILTER") (JR/sget 'NullRecordComparator "NULL_RECORD_COMPARATOR") true))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/to-string-of (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append_1 (JR/fget (JR/fget this :persistanceStrings) :NUMBER_OF_RECORDS)) :jm_appendint_1 (JR/invoke @l_recordEnum :jm_numRecords_0))) this (JR/fget (JR/fget this :persistanceStrings) :LOAD_ALL))
        (vreset! l_smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
        (vreset! l_stringBuffer (StringMaker/jnew_0))
        (vreset! l_byteArrayInputStream nil)
        (vreset! l_inputStream nil)
        (vreset! l_value nil)
        (vreset! l_id 0)
        (JR/jwhile false false (JR/invoke @l_recordEnum :jm_hasNextElement_0)
            (vreset! l_id (JR/invoke @l_recordEnum :jm_nextRecordId_0))
            (JR/invoke @l_stringBuffer :jm_delete_2 0 (JR/invoke @l_stringBuffer :jm_length_0))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuffer :jm_append_1 (JSONPersistance/jstatic_JSON_)) :jm_append_1 (JR/fget (JR/fget this :persistanceStrings) :LOADING_ID)) :jm_appendint_1 @l_id)) this (JR/fget (JR/fget this :persistanceStrings) :LOAD_ALL))
            (vreset! l_byteArrayInputStream (JR/jvm-new java.io.ByteArrayInputStream (JR/invoke (JR/fget this :tsUtil) :jm_getRecord_2 @l_recordStore @l_id)))
            (vreset! l_inputStream (JR/jvm-new java.io.DataInputStream @l_byteArrayInputStream))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index l_size) (do (JR/vinc l_index 1 :int false))
                (vreset! l_value (JR/invoke @l_inputStream :jm_readUTF_0))
                (JR/invoke (JR/fget this :logUtil) :jm_putF_3 @l_value this (JR/fget (JR/fget this :persistanceStrings) :LOAD_ALL))
                (JR/invoke (JR/fget this :valueList) :jm_add_1 @l_value)))
            (JR/invoke (JR/fget this :idList) :jm_add_1 (JR/invoke @l_smallIntegerSingletonFactory :jm_getAt_1 @l_id)))
        (JR/invoke @l_recordStore :jm_closeRecordStore_0)))
(JR/signature 'JSONPersistance :jm_loadAll_2 "Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;I" 'jm_loadAll_2)

    
(defn jm_save_2 [this p_abeClientInformation p_stringAsJSON]
  (let [ l_abeClientInformation p_abeClientInformation l_stringAsJSON p_stringAsJSON l_recordStore (volatile! nil) l_byteArrayOutputStream (volatile! nil) l_outputStream (volatile! nil) l_savedGameBytes (volatile! nil) l_records (volatile! nil)]
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append_1 (JSONPersistance/jstatic_JSON_)) :jm_append_1 (JR/fget (JR/fget this :persistanceStrings) :SAVING)) :jm_append_1 l_stringAsJSON)) this (JR/fget (JR/fget this :commonStrings) :SAVE))
        (vreset! l_recordStore (JR/scall 'RecordStore :jm_openRecordStore_2 (JR/invoke this :jm_getRecordId_1 l_abeClientInformation) true))
        (vreset! l_byteArrayOutputStream (JR/jvm-new java.io.ByteArrayOutputStream))
        (vreset! l_outputStream (JR/jvm-new java.io.DataOutputStream @l_byteArrayOutputStream))
        (JR/invoke @l_outputStream :jm_writeUTF_1 l_stringAsJSON)
        (vreset! l_savedGameBytes (JR/invoke @l_byteArrayOutputStream :jm_toByteArray_0))
        (try (do
            (vreset! l_records (JR/invoke @l_recordStore :jm_enumerateRecords_3 (JR/sget 'NullRecordFilter "NULL_RECORD_FILTER") (JR/sget 'NullRecordComparator "NULL_RECORD_COMPARATOR") false))
            (try (do
                (if (JR/invoke @l_records :jm_hasNextElement_0)
                    (do
                    (JR/invoke @l_recordStore :jm_setRecord_4 (JR/invoke @l_records :jm_nextRecordId_0) @l_savedGameBytes 0 (JR/alen @l_savedGameBytes)))
                    (do
                    (JR/invoke @l_recordStore :jm_addRecord_3 @l_savedGameBytes 0 (JR/alen @l_savedGameBytes)))))
                (finally
                (JR/invoke @l_records :jm_destroy_0))))
            (finally
            (JR/invoke @l_recordStore :jm_closeRecordStore_0)))))
(JR/signature 'JSONPersistance :jm_save_2 "Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;Ljava/lang/String;" 'jm_save_2)

    
(defn jm_getJSONAsString_0 [this]
  (let [](JR/method
        (if (> (JR/invoke (JR/fget this :valueList) :jm_size_0) 0)
            (do
            (JR/jreturn (JR/invoke (JR/fget this :valueList) :jm_get_1 0))))
        (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))))



