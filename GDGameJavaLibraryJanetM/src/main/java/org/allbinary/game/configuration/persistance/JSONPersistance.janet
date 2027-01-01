#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../java/io/ByteArrayInputStream :as ByteArrayInputStream)
(import ../../../../../java/io/ByteArrayOutputStream :as ByteArrayOutputStream)
(import ../../../../../java/io/DataInputStream :as DataInputStream)
(import ../../../../../java/io/DataOutputStream :as DataOutputStream)
(defn- RecordStore/jm_openRecordStore [& args] (JR/call jfile "../../../../../javax/microedition/rms/RecordStore" "jm_openRecordStore" args))
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../../../java/lang/Integer :as Integer)
(import ./BasicPersitance :as BasicPersitance)
(defn- NullRecordFilter/jstatic_NULL_RECORD_FILTER [& args] (JR/call jfile "./NullRecordFilter" "jstatic_NULL_RECORD_FILTER" args))
(defn- NullRecordComparator/jstatic_NULL_RECORD_COMPARATOR [& args] (JR/call jfile "./NullRecordComparator" "jstatic_NULL_RECORD_COMPARATOR" args))

# Java class JSONPersistance
(var jproto nil)
(var jcell_JSON_ :jnone)
(var jstatic_JSON_ nil)
(var jsetstatic_JSON_ nil)
(var jnew_1 nil)
(var jm_getRecordId nil)
(var jm_recordName nil)
(var jm_loadAll_1 nil)
(var jm_loadAll_2 nil)
(var jm_save nil)
(var jm_getJSONAsString nil)

(set jstatic_JSON_ (fn jstatic_JSON_ []
  (when (= jcell_JSON_ :jnone) (set jcell_JSON_ "JSON "))
  jcell_JSON_))
(set jsetstatic_JSON_ (fn jsetstatic_JSON_ [value] (set jcell_JSON_ value)))

    
(set jnew_1 (fn jnew_1 [_recordId]
    (var this (JR/constructorTable @{:jclass "JSONPersistance" :jname "org.allbinary.game.configuration.persistance.JSONPersistance" :f_tsUtil nil} jproto))
        (JR/initReceiver this BasicPersitance/jproto BasicPersitance/jnew_1 _recordId)
    (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))
    
(set jm_getRecordId (fn jm_getRecordId [this _client]
        (jm_recordName (JR/invokeFrom BasicPersitance/jproto this :jm_getRecordId _client))))
    
(set jm_recordName (fn jm_recordName [_fullName]
        (if (<= (length _fullName) 32)
            (do
            (break _fullName)))
        (var _suffix (Integer/jm_toHexString (JR/hashCode _fullName)))
        (break (string (string (JR/str (JR/substring _fullName 0 (JR/i32 (- 31 (length _suffix))))) "_") (JR/str _suffix)))))
    
(set jm_loadAll_1 (fn jm_loadAll_1 [this _abeClientInformation]
        (JR/invoke this :jm_loadAll _abeClientInformation 1)))
    
(set jm_loadAll_2 (fn jm_loadAll_2 [this _abeClientInformation _size]
        (var _recordStore (RecordStore/jm_openRecordStore (JR/invoke this :jm_getRecordId _abeClientInformation) true))
        (var _recordEnum (JR/invoke _recordStore :jm_enumerateRecords (NullRecordFilter/jstatic_NULL_RECORD_FILTER) (NullRecordComparator/jstatic_NULL_RECORD_COMPARATOR) true))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_persistanceStrings) :f_NUMBER_OF_RECORDS)) :jm_appendint (JR/invoke _recordEnum :jm_numRecords)) :jm_toString) this ((this :f_persistanceStrings) :f_LOAD_ALL))
        (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
        (var _stringBuffer (StringMaker/jnew_0))
        (var _byteArrayInputStream nil)
        (var _inputStream nil)
        (var _value nil)
        (var _id 0)
        (do
            (while (JR/invoke _recordEnum :jm_hasNextElement)
                (do
            (set _id (JR/invoke _recordEnum :jm_nextRecordId))
            (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringBuffer :jm_append (jstatic_JSON_)) :jm_append ((this :f_persistanceStrings) :f_LOADING_ID)) :jm_appendint _id) :jm_toString) this ((this :f_persistanceStrings) :f_LOAD_ALL))
            (set _byteArrayInputStream (ByteArrayInputStream/jnew_1 (JR/invoke (this :f_tsUtil) :jm_getRecord _recordStore _id)))
            (set _inputStream (DataInputStream/jnew_1 _byteArrayInputStream))
            (do
                (var _index 0)
                (while (< (let [jv _index] jv) _size)
                    (do
                (set _value (JR/invoke _inputStream :jm_readUTF))
                (JR/invoke (this :f_logUtil) :jm_putF _value this ((this :f_persistanceStrings) :f_LOAD_ALL))
                (JR/invoke (this :f_valueList) :jm_add _value))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (JR/invoke (this :f_idList) :jm_add (JR/invoke _smallIntegerSingletonFactory :jm_getAt _id)))))
        (JR/invoke _recordStore :jm_closeRecordStore)))
    
(set jm_save (fn jm_save [this _abeClientInformation _stringAsJSON]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (jstatic_JSON_)) :jm_append ((this :f_persistanceStrings) :f_SAVING)) :jm_append _stringAsJSON) :jm_toString) this ((this :f_commonStrings) :f_SAVE))
        (var _recordStore (RecordStore/jm_openRecordStore (JR/invoke this :jm_getRecordId _abeClientInformation) true))
        (var _byteArrayOutputStream (ByteArrayOutputStream/jnew_0))
        (var _outputStream (DataOutputStream/jnew_1 _byteArrayOutputStream))
        (JR/invoke _outputStream :jm_writeUTF _stringAsJSON)
        (var _savedGameBytes (JR/invoke _byteArrayOutputStream :jm_toByteArray))
        (defer (do
            (JR/invoke _recordStore :jm_closeRecordStore))
            (try
            (do
            (var _records (JR/invoke _recordStore :jm_enumerateRecords (NullRecordFilter/jstatic_NULL_RECORD_FILTER) (NullRecordComparator/jstatic_NULL_RECORD_COMPARATOR) false))
            (defer (do
                (JR/invoke _records :jm_destroy))
                (try
                (do
                (if (JR/invoke _records :jm_hasNextElement)
                    (do
                    (JR/invoke _recordStore :jm_setRecord (JR/invoke _records :jm_nextRecordId) _savedGameBytes 0 (length _savedGameBytes)))
                    (do
                    (JR/invoke _recordStore :jm_addRecord _savedGameBytes 0 (length _savedGameBytes)))))
                ([jerror jfiber] (propagate jerror jfiber)))))
            ([jerror jfiber] (propagate jerror jfiber))))))
    
(set jm_getJSONAsString (fn jm_getJSONAsString [this]
        (if (> (JR/invoke (this :f_valueList) :jm_size) 0)
            (do
            (break (JR/invoke (this :f_valueList) :jm_get 0))))
        (break ((StringUtil/jm_getInstance) :f_EMPTY_STRING))))

(set jproto (table/setproto @{:java-type "JSONPersistance" :java-interfaces [] :jm_getRecordId jm_getRecordId :types_jm_getRecordId_1 ["Any" "AbeClientInformationInterface" ]  :jm_getRecordId_1 jm_getRecordId :jm_loadAll_1 jm_loadAll_1 :types_jm_loadAll_1 ["Any" "AbeClientInformationInterface" ]  :jm_loadAll_2 jm_loadAll_2 :types_jm_loadAll_2 ["Any" "AbeClientInformationInterface" "INT" ]  :jm_save jm_save :types_jm_save_2 ["Any" "AbeClientInformationInterface" "String" ]  :jm_save_2 jm_save :jm_getJSONAsString jm_getJSONAsString :jm_getJSONAsString_0 jm_getJSONAsString} BasicPersitance/jproto))


