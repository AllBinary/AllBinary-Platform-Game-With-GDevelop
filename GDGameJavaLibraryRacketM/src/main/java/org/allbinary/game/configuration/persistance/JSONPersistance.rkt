#lang racket/base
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

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/ByteArrayInputStream.rkt"
  "../../../../../java/io/ByteArrayOutputStream.rkt"
  "../../../../../java/io/DataInputStream.rkt"
  "../../../../../java/io/DataOutputStream.rkt"
  "../../../../../java/lang/Integer.rkt"
  "./BasicPersitance.rkt")
(lazy-require ["../../../../../javax/microedition/rms/RecordStore.rkt" (RecordStore.jm_openRecordStore_2)])
(lazy-require ["../../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./NullRecordFilter.rkt" (NullRecordFilter.jstatic_NULL_RECORD_FILTER)])
(lazy-require ["./NullRecordComparator.rkt" (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR)])
(provide (all-defined-out))
(provide (all-from-out "./BasicPersitance.rkt"))

(define JSONPersistance%
  (class BasicPersitance%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.persistance.JSONPersistance")
    (field [f_tsUtil JR.null])
    (define/override (jm_getRecordId_1 _client)
    (let ()
      (let/ec jreturn
        (jreturn (JSONPersistance.jm_recordName_1 (super jm_getRecordId_1 _client))))))
    (define/public (jm_loadAll_1 _abeClientInformation)
    (let ()
      (let/ec jreturn
        (JR.send this jm_loadAll_2 _abeClientInformation 1))))
    (define/public (jm_loadAll_2 _abeClientInformation _size)
    (let ([_recordStore JR.null][_recordEnum JR.null][_smallIntegerSingletonFactory JR.null][_stringBuffer JR.null][_byteArrayInputStream JR.null][_inputStream JR.null][_value JR.null][_id JR.null][_index JR.null])
      (let/ec jreturn
        (set! _recordStore (RecordStore.jm_openRecordStore_2 (JR.send this jm_getRecordId_1 _abeClientInformation) #t))
        (set! _recordEnum (JR.send _recordStore jm_enumerateRecords_3 (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) #t))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_NUMBER_OF_RECORDS (JR.get-field f_persistanceStrings this))) jm_appendint_1 (JR.send _recordEnum jm_numRecords_0)) jm_toString_0) this (JR.get-field f_LOAD_ALL (JR.get-field f_persistanceStrings this)))
        (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _byteArrayInputStream JR.null)
        (set! _inputStream JR.null)
        (set! _value JR.null)
        (set! _id 0)
        (let/ec jbreak (let jloop () (when (JR.send _recordEnum jm_hasNextElement_0)
                (let/ec jcontinue
            (set! _id (JR.send _recordEnum jm_nextRecordId_0))
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JSONPersistance.jstatic_JSON_)) jm_append_1 (JR.get-field f_LOADING_ID (JR.get-field f_persistanceStrings this))) jm_appendint_1 _id) jm_toString_0) this (JR.get-field f_LOAD_ALL (JR.get-field f_persistanceStrings this)))
            (set! _byteArrayInputStream (ByteArrayInputStream.jnew_1 (JR.send (JR.get-field f_tsUtil this) jm_getRecord_2 _recordStore _id)))
            (set! _inputStream (DataInputStream.jnew_1 _byteArrayInputStream))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _value (JR.send _inputStream jm_readUTF_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _value this (JR.get-field f_LOAD_ALL (JR.get-field f_persistanceStrings this)))
                (JR.send (JR.get-field f_valueList this) jm_add_1 _value))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send (JR.get-field f_idList this) jm_add_1 (JR.send _smallIntegerSingletonFactory jm_getAt_1 _id))) (jloop))))
        (JR.send _recordStore jm_closeRecordStore_0))))
    (define/public (jm_save_2 _abeClientInformation _stringAsJSON)
    (let ([_recordStore JR.null][_byteArrayOutputStream JR.null][_outputStream JR.null][_savedGameBytes JR.null][_records JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JSONPersistance.jstatic_JSON_)) jm_append_1 (JR.get-field f_SAVING (JR.get-field f_persistanceStrings this))) jm_append_1 _stringAsJSON) jm_toString_0) this (JR.get-field f_SAVE (JR.get-field f_commonStrings this)))
        (set! _recordStore (RecordStore.jm_openRecordStore_2 (JR.send this jm_getRecordId_1 _abeClientInformation) #t))
        (set! _byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
        (set! _outputStream (DataOutputStream.jnew_1 _byteArrayOutputStream))
        (JR.send _outputStream jm_writeUTF_1 _stringAsJSON)
        (set! _savedGameBytes (JR.send _byteArrayOutputStream jm_toByteArray_0))
        (dynamic-wind void (lambda () (begin
            (set! _records (JR.send _recordStore jm_enumerateRecords_3 (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) #f))
            (dynamic-wind void (lambda () (begin
                (if (JR.send _records jm_hasNextElement_0)
                    (begin
                    (JR.send _recordStore jm_setRecord_4 (JR.send _records jm_nextRecordId_0) _savedGameBytes 0 (JR.length _savedGameBytes)))
                    (begin
                    (JR.send _recordStore jm_addRecord_3 _savedGameBytes 0 (JR.length _savedGameBytes))))))
                (lambda ()
                (JR.send _records jm_destroy_0)))))
            (lambda ()
            (JR.send _recordStore jm_closeRecordStore_0))))))
    (define/public (jm_getJSONAsString_0)
    (let ()
      (let/ec jreturn
        (when (> (JR.send (JR.get-field f_valueList this) jm_size_0) 0)
            (begin
            (jreturn (JR.send (JR.get-field f_valueList this) jm_get_1 0))))
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))
(define (JSONPersistance.jclassValue) JSONPersistance%)
(JR.registerType "JSONPersistance" JSONPersistance%)

(JR.registerClass! JSONPersistance% BasicPersitance% #f)

(define JSONPersistance.jcell_JSON_ 'jnone)
(define (JSONPersistance.jstatic_JSON_)
  (when (eq? JSONPersistance.jcell_JSON_ 'jnone) (set! JSONPersistance.jcell_JSON_ "JSON "))
  JSONPersistance.jcell_JSON_)
(define (JSONPersistance.jsetstatic_JSON_ value)
  (JR.clinitChain BasicPersitance%) (set! JSONPersistance.jcell_JSON_ value))

(define (JSONPersistance.jinit_1 this _recordId)
  (BasicPersitance.jinit_1 this _recordId)
    (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (JSONPersistance.jnew_1 _recordId)
  (JR.clinitChain BasicPersitance%)
  (define this (new JSONPersistance% [jclass "JSONPersistance"]))
  (JSONPersistance.jinit_1 this _recordId)
  this)

(define (JSONPersistance.jm_recordName_1 _fullName)
  (JR.clinitChain BasicPersitance%)
    (let ([_suffix JR.null])
      (let/ec jreturn
        (when (<= (string-length _fullName) 32)
            (begin
            (jreturn _fullName)))
        (set! _suffix (Integer.jm_toHexString_1 (JR.hashCode _fullName)))
        (jreturn (JR.concat (JR.concat (JR.substring _fullName 0 (JR.i32 (- 31 (string-length _suffix)))) "_") _suffix)))))



