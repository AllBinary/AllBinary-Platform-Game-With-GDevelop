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
module org_allbinary_game_configuration_persistance_JSONPersistance;

import jall;
static import java_io_ByteArrayInputStream;
static import java_io_ByteArrayOutputStream;
static import java_io_DataInputStream;
static import java_io_DataOutputStream;
static import javax_microedition_rms_RecordEnumeration;
static import javax_microedition_rms_RecordStore;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_game_configuration_persistance_BasicPersitance;
static import org_allbinary_game_configuration_persistance_NullRecordFilter;
static import org_allbinary_game_configuration_persistance_NullRecordComparator;

class JSONPersistance : org_allbinary_game_configuration_persistance_BasicPersitance.BasicPersitance
{
    alias ByteArrayInputStream = java_io_ByteArrayInputStream.ByteArrayInputStream;
    alias ByteArrayOutputStream = java_io_ByteArrayOutputStream.ByteArrayOutputStream;
    alias DataInputStream = java_io_DataInputStream.DataInputStream;
    alias DataOutputStream = java_io_DataOutputStream.DataOutputStream;
    alias RecordEnumeration = javax_microedition_rms_RecordEnumeration.RecordEnumeration;
    alias RecordStore = javax_microedition_rms_RecordStore.RecordStore;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias BasicPersitance = org_allbinary_game_configuration_persistance_BasicPersitance.BasicPersitance;
    alias NullRecordFilter = org_allbinary_game_configuration_persistance_NullRecordFilter.NullRecordFilter;
    alias NullRecordComparator = org_allbinary_game_configuration_persistance_NullRecordComparator.NullRecordComparator;
    private TsUtil tsUtil; alias tsUtil_jfield = tsUtil;
    enum string JSON_ = "JSON ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_JSONPersistance()
{
    this.tsUtil = TsUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_configuration_persistance_BasicPersitance.BasicPersitance, "getRecordId") && __traits(getOverloads, org_allbinary_game_configuration_persistance_BasicPersitance.BasicPersitance, "getRecordId").length > 0) alias getRecordId = org_allbinary_game_configuration_persistance_BasicPersitance.BasicPersitance.getRecordId;
    

    this(string recordId)
    {
        super(recordId);
        this.jfields_JSONPersistance();
    }
    

    override string getRecordId(AbeClientInformationInterface client)
    {
        return JSONPersistance.recordName(super.getRecordId(client));
    }
    

    static string recordName(string fullName)
    {
        if (jlength(fullName) <= 32) {
            return fullName;
        }
        string suffix = Integer.toHexString(jstring_hashCode(fullName));
        return jstr(jstring_substring(fullName, 0, 31 - jlength(suffix))) ~ "_" ~ jstr(suffix);
    }
    

    void loadAll(AbeClientInformationInterface abeClientInformation)
    {
        this.loadAll(abeClientInformation, 1);
    }
    

    void loadAll(AbeClientInformationInterface abeClientInformation, int size)
    {
        RecordStore recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
        this.logUtil.putF(jstr(new StringMaker().append(this.persistanceStrings.NUMBER_OF_RECORDS).appendint(recordEnum.numRecords())), this, this.persistanceStrings.LOAD_ALL);
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        StringMaker stringBuffer = new StringMaker();
        ByteArrayInputStream byteArrayInputStream;
        DataInputStream inputStream;
        string value;
        int id;
        while (recordEnum.hasNextElement()) {
            id = recordEnum.nextRecordId();
            stringBuffer.delete_(0, stringBuffer.length());
            this.logUtil.putF(jstr(stringBuffer.append(JSONPersistance.JSON_).append(this.persistanceStrings.LOADING_ID).appendint(id)), this, this.persistanceStrings.LOAD_ALL);
            byteArrayInputStream = new ByteArrayInputStream(this.tsUtil.getRecord(recordStore, id));
            inputStream = new DataInputStream(byteArrayInputStream);
            for (int index = 0; index < size; index++) {
                value = inputStream.readUTF();
                this.logUtil.putF(value, this, this.persistanceStrings.LOAD_ALL);
                this.valueList.add(jbox(value));
            }
            this.idList.add(smallIntegerSingletonFactory.getAt(id));
        }
        recordStore.closeRecordStore();
    }
    

    void save(AbeClientInformationInterface abeClientInformation, string stringAsJSON)
    {
        this.logUtil.putF(jstr(new StringMaker().append(JSONPersistance.JSON_).append(this.persistanceStrings.SAVING).append(stringAsJSON)), this, this.commonStrings.SAVE);
        RecordStore recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        DataOutputStream outputStream = new DataOutputStream(byteArrayOutputStream);
        outputStream.writeUTF(jstringOf(stringAsJSON));
        byte[] savedGameBytes = byteArrayOutputStream.toByteArray();
        { bool jthrown0; void jfinally0() {
            recordStore.closeRecordStore();
        }
        try {
            RecordEnumeration records = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, false);
            { bool jthrown1; void jfinally1() {
                records.destroy();
            }
            try {
                if (records.hasNextElement()) {
                    recordStore.setRecord(records.nextRecordId(), savedGameBytes, 0, cast(int) savedGameBytes.length);
                } else {
                    recordStore.addRecord(savedGameBytes, 0, cast(int) savedGameBytes.length);
                }
            } catch (Throwable jthrowable1) { jthrown1 = true; jfinally1(); throw jthrowable1; } finally { if (!jthrown1) { jfinally1(); } } }
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }
    

    string getJSONAsString()
    {
        if (this.valueList.size() > 0) {
            return jstringOf(this.valueList.get(0));
        }
        return StringUtil.getInstance().EMPTY_STRING;
    }
}

