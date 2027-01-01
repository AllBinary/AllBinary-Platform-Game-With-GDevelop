/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./BasicPersitance" for BasicPersitance

class JSONPersistance is BasicPersitance {
  javaClassName { "org.allbinary.game.configuration.persistance.JSONPersistance" }

    static JSON_ { "JSON " }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_JSONPersistance() {
    _tsUtil = null
  }
  initFields_JSONPersistance() {
        _tsUtil = TsUtil.getInstance()
  }
    
    construct new(recordId) {
    initZeroes_JSONPersistance()
        super(recordId)
        initFields_JSONPersistance()
    }
    

    getRecordId(client) {
        return JSONPersistance.recordName(super.getRecordId(client))
    }
    

    static recordName(fullName) {
        if ((JR.length(fullName) <= 32)) {
            return fullName
        }
        var suffix = Integer.toHexString(JR.hashCode(fullName))
        return JR.str(JR.str(JR.substring(fullName, 0, JR.i32(31 - JR.length(suffix)))) + "_") + JR.str(suffix)
    }
    

    loadAll(abeClientInformation) {
        this.loadAll(abeClientInformation, 1)
    }
    

    loadAll(abeClientInformation, size) {
        var recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true)
        var recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
        this.logUtil.putF(JR.objectString(StringMaker.new().append(this.persistanceStrings.NUMBER_OF_RECORDS).appendint(recordEnum.numRecords())), this, this.persistanceStrings.LOAD_ALL)
        var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        var stringBuffer = StringMaker.new()
        var byteArrayInputStream = null
        var inputStream = null
        var value = null
        var id = 0
        while (recordEnum.hasNextElement()) {
            id = recordEnum.nextRecordId()
            stringBuffer.delete(0, JR.length(stringBuffer))
            this.logUtil.putF(JR.objectString(stringBuffer.append(JSONPersistance.JSON_).append(this.persistanceStrings.LOADING_ID).appendint(id)), this, this.persistanceStrings.LOAD_ALL)
            byteArrayInputStream = ByteArrayInputStream.new(_tsUtil.getRecord(recordStore, id))
            inputStream = DataInputStream.new(byteArrayInputStream)
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                value = inputStream.readUTF()
                this.logUtil.putF(value, this, this.persistanceStrings.LOAD_ALL)
                this.valueList.add(value)
                }
            }
            this.idList.add(smallIntegerSingletonFactory.getAt(id))
        }
        recordStore.closeRecordStore()
    }
    

    save(abeClientInformation, stringAsJSON) {
        this.logUtil.putF(JR.objectString(StringMaker.new().append(JSONPersistance.JSON_).append(this.persistanceStrings.SAVING).append(stringAsJSON)), this, this.commonStrings.SAVE)
        var recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true)
        var byteArrayOutputStream = ByteArrayOutputStream.new()
        var outputStream = DataOutputStream.new(byteArrayOutputStream)
        outputStream.writeUTF(stringAsJSON)
        var savedGameBytes = byteArrayOutputStream.toByteArray()
        var jerror0 = Fiber.new {
            var records = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, false)
            var jerror1 = Fiber.new {
                if (records.hasNextElement()) {
                    recordStore.setRecord(records.nextRecordId(), savedGameBytes, 0, savedGameBytes.count)
                } else {
                    recordStore.addRecord(savedGameBytes, 0, savedGameBytes.count)
                }
            }.try()
            if (true) {
                records.destroy()
            }
            if (jerror1 != null) Fiber.abort(jerror1)
        }.try()
        if (true) {
            recordStore.closeRecordStore()
        }
        if (jerror0 != null) Fiber.abort(jerror0)
    }
    

    getJSONAsString() {
        if ((this.valueList.size() > 0)) {
            return this.valueList.get(0)
        }
        return StringUtil.getInstance().EMPTY_STRING
    }
}

import "../../../../../java/io/ByteArrayInputStream" for ByteArrayInputStream
import "../../../../../java/io/ByteArrayOutputStream" for ByteArrayOutputStream
import "../../../../../java/io/DataInputStream" for DataInputStream
import "../../../../../java/io/DataOutputStream" for DataOutputStream
import "../../../../../javax/microedition/rms/RecordStore" for RecordStore
import "../../../../../org/allbinary/TsUtil" for TsUtil
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../java/lang/Integer" for Integer
import "./NullRecordFilter" for NullRecordFilter
import "./NullRecordComparator" for NullRecordComparator

