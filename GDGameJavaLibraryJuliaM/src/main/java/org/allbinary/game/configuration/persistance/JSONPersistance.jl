#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
# java-import java.io.ByteArrayInputStream
# java-import java.io.ByteArrayOutputStream
# java-import java.io.DataInputStream
# java-import java.io.DataOutputStream
# java-import javax.microedition.rms.RecordEnumeration
# java-import javax.microedition.rms.RecordStore
# java-import org.allbinary.TsUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

# extends BasicPersitance: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct JSONPersistance <: JObject
    tsUtil_pJSONPersistance::Any
    JSONPersistance() = new(nothing)
end

const JSONPersistance_JSON_Value = Ref{Any}(nothing)
const JSONPersistance_JSON_Set = Ref(false)
function staticGet_JSON_(::Type{JSONPersistance})
    if !JSONPersistance_JSON_Set[]
        JSONPersistance_JSON_Set[] = true
        JSONPersistance_JSON_Value[] = "JSON "
    end
    JSONPersistance_JSON_Value[]
end
function staticSet_JSON_(::Type{JSONPersistance}, value)
    JSONPersistance_JSON_Set[] = true
    JSONPersistance_JSON_Value[] = value
end

function initFieldsJSONPersistance(this::JSONPersistance)
    this.tsUtil_pJSONPersistance = AllBinary.getInstance(TsUtil)
    nothing
end


function initJSONPersistance(this::JSONPersistance, recordId)
        jInitBase(:BasicPersitance, this, recordId)
        initFieldsJSONPersistance(this)
        nothing
end

function newJSONPersistance(recordId)
    initializeJavaClass(JSONPersistance)
    this = JSONPersistance()
    initJSONPersistance(this, recordId)
    this
end


function getRecordId(this::JSONPersistance, client::jOverloadType(:AbeClientInformationInterface))
        return AllBinary.recordName(JSONPersistance, jSuperInvoke(AllBinary.getRecordId, BasicPersitance, this, client))
end


function recordName(::Type{JSONPersistance}, fullName)
        if jLength(fullName) <= (32 % Int32)
            return fullName
        end
        local suffix = AllBinary.toHexString(Integer, jHashCode(fullName))
        return jstr(jstr(jSubstring(fullName, (0 % Int32), (31 % Int32) - jLength(suffix))) * jstr("_")) * jstr(suffix)
end


function loadAll(this::JSONPersistance, abeClientInformation::jOverloadType(:AbeClientInformationInterface))
        AllBinary.loadAll(this, abeClientInformation, (1 % Int32))
        nothing
end


function loadAll(this::JSONPersistance, abeClientInformation::jOverloadType(:AbeClientInformationInterface), size)
        local recordStore = AllBinary.openRecordStore(RecordStore, AllBinary.getRecordId(this, abeClientInformation), true)
        local recordEnum = AllBinary.enumerateRecords(recordStore, staticGet_NULL_RECORD_FILTER(NullRecordFilter), staticGet_NULL_RECORD_COMPARATOR(NullRecordComparator), true)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), this.persistanceStrings.NUMBER_OF_RECORDS), jNarrow(Int32, AllBinary.numRecords(recordEnum)))), this, this.persistanceStrings.LOAD_ALL)
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        local stringBuffer = AllBinary.newStringMaker()
        local byteArrayInputStream = nothing
        local inputStream = nothing
        local value = nothing
        local id::Int32 = Int32(0)
        while AllBinary.hasNextElement(recordEnum)
            id = AllBinary.nextRecordId(recordEnum)
            AllBinary.delete(stringBuffer, (0 % Int32), AllBinary.length(stringBuffer))
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.append(stringBuffer, staticGet_JSON_(JSONPersistance)), this.persistanceStrings.LOADING_ID), id)), this, this.persistanceStrings.LOAD_ALL)
            byteArrayInputStream = AllBinary.newByteArrayInputStream(AllBinary.getRecord(this.tsUtil_pJSONPersistance, recordStore, id))
            inputStream = AllBinary.newDataInputStream(byteArrayInputStream)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                value = AllBinary.readUTF(inputStream)
                AllBinary.putF(this.logUtil, value, this, this.persistanceStrings.LOAD_ALL)
                AllBinary.add(this.valueList, value)
                    index += Int32(1)
                end
            end
            AllBinary.add(this.idList, AllBinary.getAt(smallIntegerSingletonFactory, id))
        end
        AllBinary.closeRecordStore(recordStore)
        nothing
end


function save(this::JSONPersistance, abeClientInformation::jOverloadType(:AbeClientInformationInterface), stringAsJSON)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), staticGet_JSON_(JSONPersistance)), this.persistanceStrings.SAVING), stringAsJSON)), this, this.commonStrings.SAVE)
        local recordStore = AllBinary.openRecordStore(RecordStore, AllBinary.getRecordId(this, abeClientInformation), true)
        local byteArrayOutputStream = AllBinary.newByteArrayOutputStream()
        local outputStream = AllBinary.newDataOutputStream(byteArrayOutputStream)
        AllBinary.writeUTF(outputStream, (stringAsJSON))
        local savedGameBytes = jArrayLocal(Int8, AllBinary.toByteArray(byteArrayOutputStream))
        try
            local records = AllBinary.enumerateRecords(recordStore, staticGet_NULL_RECORD_FILTER(NullRecordFilter), staticGet_NULL_RECORD_COMPARATOR(NullRecordComparator), false)
            try
                if AllBinary.hasNextElement(records)
                    AllBinary.setRecord(recordStore, AllBinary.nextRecordId(records), savedGameBytes, (0 % Int32), jArrayLength(savedGameBytes))
                else
                    AllBinary.addRecord(recordStore, savedGameBytes, (0 % Int32), jArrayLength(savedGameBytes))
                end
            finally
                AllBinary.destroy(records)
            end
        finally
            AllBinary.closeRecordStore(recordStore)
        end
        nothing
end


function getJSONAsString(this::JSONPersistance)
        if AllBinary.size(this.valueList) > (0 % Int32)
            return (AllBinary.get(this.valueList, (0 % Int32)))
        end
        return AllBinary.getInstance(StringUtil).EMPTY_STRING
end

