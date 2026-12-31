;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.configuration.persistance

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass JSONPersistance (BasicPersitance)
  ((f_tsUtil :initform nil)))

(defvar JSONPersistance.jcell_JSON_ :jnone)
(defun JSONPersistance.jstatic_JSON_ ()
  (when (eq JSONPersistance.jcell_JSON_ :jnone) (setf JSONPersistance.jcell_JSON_ "JSON "))
  JSONPersistance.jcell_JSON_)
(defun (setf JSONPersistance.jstatic_JSON_) (value) (setf JSONPersistance.jcell_JSON_ value))

    
(defun JSONPersistance.jnew_1 (_recordId)
  (declare (ignorable _recordId))
  (let ((this (make-instance 'JSONPersistance)))
    (JSONPersistance.jinit_1 this _recordId)
    this))

(defun JSONPersistance.jinit_1 (this _recordId)
  (declare (ignorable this _recordId))
  (let ()
    (block jreturn
        (progn (JR.superInit "BasicPersitance" 1 this _recordId)
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_getRecordId_1) (defgeneric jm_getRecordId_1 (this p1)))
(defmethod jm_getRecordId_1 ((this JSONPersistance) _client)
  (declare (ignorable this _client))
  (let ()
    (block jreturn
        (return-from jreturn (JSONPersistance.jm_recordName_1 (JR.superCall (quote BasicPersitance) (function jm_getRecordId_1) this _client))))))

    
(defun JSONPersistance.jm_recordName_1 (_fullName)
  (declare (ignorable _fullName))
  (let (_suffix)
  (declare (ignorable _suffix))
    (block jreturn
        (if (<= (length _fullName) 32)
            (progn
            (return-from jreturn _fullName)))
        (setf _suffix (Integer.jm_toHexString_1 (JR.hashCode _fullName)))
        (return-from jreturn (JR.concat (JR.concat (JR.substring _fullName 0 (JR.i32 (- 31 (length _suffix)))) "_") _suffix)))))

    
(unless (fboundp 'jm_loadAll_1) (defgeneric jm_loadAll_1 (this p1)))
(defmethod jm_loadAll_1 ((this JSONPersistance) _abeClientInformation)
  (declare (ignorable this _abeClientInformation))
  (let ()
    (block jreturn
        (jm_loadAll_2 this _abeClientInformation 1))))

    
(unless (fboundp 'jm_loadAll_2) (defgeneric jm_loadAll_2 (this p1 p2)))
(defmethod jm_loadAll_2 ((this JSONPersistance) _abeClientInformation _size)
  (declare (ignorable this _abeClientInformation _size))
  (let (_recordStore _recordEnum _smallIntegerSingletonFactory _stringBuffer _byteArrayInputStream _inputStream _value _id _index)
  (declare (ignorable _recordStore _recordEnum _smallIntegerSingletonFactory _stringBuffer _byteArrayInputStream _inputStream _value _id _index))
    (block jreturn
        (setf _recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this _abeClientInformation) t))
        (setf _recordEnum (jm_enumerateRecords_3 _recordStore (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) t))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_NUMBER_OF_RECORDS)) (jm_numRecords_0 _recordEnum))) this (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOAD_ALL))
        (setf _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf _stringBuffer (StringMaker.jnew_0))
        (setf _byteArrayInputStream nil)
        (setf _inputStream nil)
        (setf _value nil)
        (setf _id 0)
        (block jbreak (loop while (jm_hasNextElement_0 _recordEnum) do
                (block jcontinue
            (setf _id (jm_nextRecordId_0 _recordEnum))
            (jm_delete_2 _stringBuffer 0 (jm_length_0 _stringBuffer))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuffer (JSONPersistance.jstatic_JSON_)) (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOADING_ID)) _id)) this (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOAD_ALL))
            (setf _byteArrayInputStream (ByteArrayInputStream.jnew_1 (jm_getRecord_2 (JR.lexicalField this 'f_tsUtil) _recordStore _id)))
            (setf _inputStream (DataInputStream.jnew_1 _byteArrayInputStream))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _value (jm_readUTF_0 _inputStream))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) _value this (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_LOAD_ALL))
                (jm_add_1 (JR.lexicalField this 'f_valueList) _value))
                    (setf _index (JR.i32 (+ _index 1))))))
            (jm_add_1 (JR.lexicalField this 'f_idList) (jm_getAt_1 _smallIntegerSingletonFactory _id)))))
        (jm_closeRecordStore_0 _recordStore))))

    
(unless (fboundp 'jm_save_2) (defgeneric jm_save_2 (this p1 p2)))
(defmethod jm_save_2 ((this JSONPersistance) _abeClientInformation _stringAsJSON)
  (declare (ignorable this _abeClientInformation _stringAsJSON))
  (let (_recordStore _byteArrayOutputStream _outputStream _savedGameBytes _records)
  (declare (ignorable _recordStore _byteArrayOutputStream _outputStream _savedGameBytes _records))
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JSONPersistance.jstatic_JSON_)) (slot-value (JR.lexicalField this 'f_persistanceStrings) 'f_SAVING)) _stringAsJSON)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE))
        (setf _recordStore (RecordStore.jm_openRecordStore_2 (jm_getRecordId_1 this _abeClientInformation) t))
        (setf _byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
        (setf _outputStream (DataOutputStream.jnew_1 _byteArrayOutputStream))
        (jm_writeUTF_1 _outputStream _stringAsJSON)
        (setf _savedGameBytes (jm_toByteArray_0 _byteArrayOutputStream))
        (unwind-protect (progn
            (setf _records (jm_enumerateRecords_3 _recordStore (NullRecordFilter.jstatic_NULL_RECORD_FILTER) (NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR) nil))
            (unwind-protect (progn
                (if (jm_hasNextElement_0 _records)
                    (progn
                    (jm_setRecord_4 _recordStore (jm_nextRecordId_0 _records) _savedGameBytes 0 (length _savedGameBytes)))
                    (progn
                    (jm_addRecord_3 _recordStore _savedGameBytes 0 (length _savedGameBytes)))))
                (progn
                (jm_destroy_0 _records))))
            (progn
            (jm_closeRecordStore_0 _recordStore))))))

    
(unless (fboundp 'jm_getJSONAsString_0) (defgeneric jm_getJSONAsString_0 (this)))
(defmethod jm_getJSONAsString_0 ((this JSONPersistance))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (> (jm_size_0 (JR.lexicalField this 'f_valueList)) 0)
            (progn
            (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_valueList) 0))))
        (return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))
(JR.inheritStatics "JSONPersistance" "BasicPersitance")


(JR.classPackage "JSONPersistance" "org.allbinary.game.configuration.persistance")

