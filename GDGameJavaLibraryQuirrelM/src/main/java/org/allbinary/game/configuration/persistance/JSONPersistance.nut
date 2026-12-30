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

::JSONPersistance <- class(::BasicPersitance) {
    static jclassname = "JSONPersistance";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " ";
    tsUtil = null;

    function initFields_JSONPersistance() {
        this.tsUtil = ::TsUtil.getInstance_0();
    }
    function staticGet_JSON_() {
        if (!("JSONPersistance.JSON_" in ::jstatic)) {
            ::jstatic["JSONPersistance.JSON_"] <- null;
            ::jstatic["JSONPersistance.JSON_"] <- "JSON ";
        }
        return ::jstatic["JSONPersistance.JSON_"];
    }
    function staticSet_JSON_(value) {
        ::jstatic["JSONPersistance.JSON_"] <- value;
        return value;
    };
    

    function jinit_JSONPersistance_1(recordId) {
        ::BasicPersitance.jinit_BasicPersitance_1.call(this, recordId);
        this.initFields_JSONPersistance();
        return this;
    }
    

    function getRecordId_1(client) {
        return ::JSONPersistance.recordName_1(::BasicPersitance.getRecordId_1.call(this, client));
    }
    

    function recordName_1(fullName) {
        if ((::jcall(fullName, "length_0") <= 32)) {
            return fullName;
        }
        local suffix = ::Integer.toHexString_1(::jcall(fullName, "hashCode_0"));
        return ((::jcall(fullName, "substring_2", 0, ::jint(31 - ::jcall(suffix, "length_0"))) + "_") + suffix);
    }
    

    function loadAll_1(abeClientInformation) {
        this.loadAll_2(abeClientInformation, 1);
    }
    

    function loadAll_2(abeClientInformation, size) {
        local recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(abeClientInformation), true);
        local recordEnum = recordStore.enumerateRecords_3(::NullRecordFilter.staticGet_NULL_RECORD_FILTER(), ::NullRecordComparator.staticGet_NULL_RECORD_COMPARATOR(), true);
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.persistanceStrings.NUMBER_OF_RECORDS).appendint_1(::jint(recordEnum.numRecords_0())), "toString_0"), this, this.persistanceStrings.LOAD_ALL);
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local byteArrayInputStream = null;
        local inputStream = null;
        local value = null;
        local id = 0;
        while (recordEnum.hasNextElement_0()) {
            id = recordEnum.nextRecordId_0();
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            this.logUtil.putF_3(::jcall(stringBuffer.append_1(::JSONPersistance.staticGet_JSON_()).append_1(this.persistanceStrings.LOADING_ID).appendint_1(id), "toString_0"), this, this.persistanceStrings.LOAD_ALL);
            byteArrayInputStream = ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(this.tsUtil.getRecord_2(recordStore, id));
            inputStream = ::DataInputStream().jinit_DataInputStream_1(byteArrayInputStream);
            for (local index = 0; (index < size); index++) {
                value = inputStream.readUTF_0();
                this.logUtil.putF_3(value, this, this.persistanceStrings.LOAD_ALL);
                this.valueList.add_1(value);
            }
            this.idList.add_1(smallIntegerSingletonFactory.getAt_1(id));
        }
        recordStore.closeRecordStore_0();
    }
    

    function save_2(abeClientInformation, stringAsJSON) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::JSONPersistance.staticGet_JSON_()).append_1(this.persistanceStrings.SAVING).append_1(stringAsJSON), "toString_0"), this, this.commonStrings.SAVE);
        local recordStore = ::RecordStore.openRecordStore_2(this.getRecordId_1(abeClientInformation), true);
        local byteArrayOutputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
        local outputStream = ::DataOutputStream().jinit_DataOutputStream_1(byteArrayOutputStream);
        outputStream.writeUTF_1(stringAsJSON);
        local savedGameBytes = byteArrayOutputStream.toByteArray_0();
        local jthrown0 = null;
        try {
            try {
            local records = recordStore.enumerateRecords_3(::NullRecordFilter.staticGet_NULL_RECORD_FILTER(), ::NullRecordComparator.staticGet_NULL_RECORD_COMPARATOR(), false);
            local jthrown1 = null;
            try {
                try {
                if (records.hasNextElement_0()) {
                    recordStore.setRecord_4(records.nextRecordId_0(), savedGameBytes, 0, savedGameBytes.len());
                } else {
                    recordStore.addRecord_3(savedGameBytes, 0, savedGameBytes.len());
                }
            } catch (jcaught1) {
                throw jcaught1;
            }
            } catch (jfinally1) {
                jthrown1 = jfinally1;
            }
                records.destroy_0();
            if (jthrown1 != null) throw jthrown1;
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            recordStore.closeRecordStore_0();
        if (jthrown0 != null) throw jthrown0;
    }
    

    function getJSONAsString_0() {
        if ((this.valueList.size_0() > 0)) {
            return this.valueList.get_1(0);
        }
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
}


