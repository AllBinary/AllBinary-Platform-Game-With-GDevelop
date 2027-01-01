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

class JSONPersistance : BasicPersitance
{
    TsUtil@ tsUtil_JSONPersistance;

    // Java field initializers run after the super constructor
    void jfields_JSONPersistance()
    {
    @this.tsUtil_JSONPersistance = TsUtil::getInstance();
    }
    

    JSONPersistance@ jinit_JSONPersistance(string recordId)
    {
        this.jinit_BasicPersitance(recordId);
        this.jfields_JSONPersistance();
        return this;
    }
    

    string getRecordId(AbeClientInformationInterface@ client)
    {
        return JSONPersistance::recordName(BasicPersitance::getRecordId(client));
    }
    

    void loadAll(AbeClientInformationInterface@ abeClientInformation)
    {
        this.loadAll(abeClientInformation, 1);
    }
    

    void loadAll(AbeClientInformationInterface@ abeClientInformation, int size)
    {
        RecordStore@ recordStore = RecordStore::openRecordStore(this.getRecordId(abeClientInformation), true);
        RecordEnumeration@ recordEnum = recordStore.enumerateRecords(NullRecordFilter::NULL_RECORD_FILTER, NullRecordComparator::NULL_RECORD_COMPARATOR, true);
        auto jo1 = StringMaker().jinit_StringMaker().append(this.persistanceStrings.NUMBER_OF_RECORDS); this.logUtil.putF(jo1.appendint(recordEnum.numRecords()).toString(), this, this.persistanceStrings.LOAD_ALL);
        SmallIntegerSingletonFactory@ smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        ByteArrayInputStream@ byteArrayInputStream;
        DataInputStream@ inputStream;
        string value = "";
        int id = 0;
        while (recordEnum.hasNextElement()) {
            id = recordEnum.nextRecordId();
            stringBuffer.delete(0, stringBuffer.length());
            this.logUtil.putF(stringBuffer.append(JSONPersistance::JSON_).append(this.persistanceStrings.LOADING_ID).appendint(id).toString(), this, this.persistanceStrings.LOAD_ALL);
            @byteArrayInputStream = ByteArrayInputStream().jinit_ByteArrayInputStream(this.tsUtil_JSONPersistance.getRecord(recordStore, id));
            @inputStream = DataInputStream().jinit_DataInputStream(byteArrayInputStream);
            for (int index = 0; index < size; index++) {
                value = inputStream.readUTF();
                this.logUtil.putF(value, this, this.persistanceStrings.LOAD_ALL);
                this.valueList.add(jbox(value));
            }
            this.idList.add(smallIntegerSingletonFactory.getAt(id));
        }
        recordStore.closeRecordStore();
    }
    

    void save(AbeClientInformationInterface@ abeClientInformation, string stringAsJSON)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(JSONPersistance::JSON_).append(this.persistanceStrings.SAVING).append(stringAsJSON).toString(), this, this.commonStrings.SAVE);
        RecordStore@ recordStore = RecordStore::openRecordStore(this.getRecordId(abeClientInformation), true);
        ByteArrayOutputStream@ byteArrayOutputStream = ByteArrayOutputStream().jinit_ByteArrayOutputStream();
        DataOutputStream@ outputStream = DataOutputStream().jinit_DataOutputStream(byteArrayOutputStream);
        outputStream.writeUTF(jstringOf(stringAsJSON));
        int8[]@ savedGameBytes = byteArrayOutputStream.toByteArray();
        {
            Throwable@ jfinally0;
            try {
            RecordEnumeration@ records = recordStore.enumerateRecords(NullRecordFilter::NULL_RECORD_FILTER, NullRecordComparator::NULL_RECORD_COMPARATOR, false);
            {
                Throwable@ jfinally1;
                try {
                if (records.hasNextElement()) {
                    auto jo2 = records.nextRecordId(); recordStore.setRecord(jo2, savedGameBytes, 0, int(savedGameBytes.length()));
                } else {
                    recordStore.addRecord(savedGameBytes, 0, int(savedGameBytes.length()));
                }
                } catch {
                    @jfinally1 = jcatch();
                }
                records.destroy();
                if (jfinally1 !is null) { jthrow(jfinally1); }
            }
            } catch {
                @jfinally0 = jcatch();
            }
            recordStore.closeRecordStore();
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
    }
    

    string getJSONAsString()
    {
        if (this.valueList.size() > 0) {
            return jstringOf(this.valueList.get(0));
        }
        return StringUtil::getInstance().EMPTY_STRING;
    }
}

namespace JSONPersistance
{
    const string JSON_ = "JSON ";
    

    string recordName(string fullName)
    {
        if (int(fullName.length()) <= 32) {
            return fullName;
        }
        string suffix = Integer::toHexString(String::hashCode(fullName));
        return String::substring(fullName, 0, 31 - int(suffix.length())) + "_" + suffix;
    }
}

