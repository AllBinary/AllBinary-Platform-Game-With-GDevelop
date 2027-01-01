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

using System;
using System.Linq;
using ByteArrayInputStream = java.io.ByteArrayInputStream;
using ByteArrayOutputStream = java.io.ByteArrayOutputStream;
using DataInputStream = java.io.DataInputStream;
using DataOutputStream = java.io.DataOutputStream;
using RecordEnumeration = javax.microedition.rms.RecordEnumeration;
using RecordStore = javax.microedition.rms.RecordStore;
using TsUtil = org.allbinary.TsUtil;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using SmallIntegerSingletonFactory = org.allbinary.logic.math.SmallIntegerSingletonFactory;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using AbeClientInformationInterface = org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

namespace org.allbinary.game.configuration.persistance;

public class JSONPersistance : BasicPersitance
{
    private readonly TsUtil tsUtil = TsUtil.getInstance();
    private const string JSON_ = "JSON ";
    public JSONPersistance(string recordId) : base(recordId)
    {
        // Constructor invocation emitted in the initializer.
    }

    public override string getRecordId(AbeClientInformationInterface client)
    {
        return JSONPersistance.recordName(base.getRecordId(client));
    }

    public static string recordName(string fullName)
    {
        if (fullName.Length <= 32) {
            return fullName;
        }
        string suffix = Convert.ToString((int) (JavaText.hashCode(fullName)), 16);
        return fullName.Substring(0, (31 - suffix.Length) - (0)) + "_" + JavaText.of(suffix);
    }

    // throws Exception
    public virtual void loadAll(AbeClientInformationInterface abeClientInformation)
    {
        this.loadAll(abeClientInformation, 1);
    }

    // throws Exception
    public virtual void loadAll(AbeClientInformationInterface abeClientInformation, int size)
    {
        RecordStore recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
        this.logUtil.putF(new StringMaker().append(this.persistanceStrings.NUMBER_OF_RECORDS).appendint(((int) recordEnum.numRecords())).ToString(), this, this.persistanceStrings.LOAD_ALL);
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        StringMaker stringBuffer = new StringMaker();
        ByteArrayInputStream byteArrayInputStream = null;
        DataInputStream inputStream = null;
        string value = null;
        int id = 0;
        while (recordEnum.hasNextElement()) {
            id = recordEnum.nextRecordId();
            stringBuffer.delete(0, stringBuffer.length());
            this.logUtil.putF(stringBuffer.append(JSONPersistance.JSON_).append(this.persistanceStrings.LOADING_ID).appendint(id).ToString(), this, this.persistanceStrings.LOAD_ALL);
            byteArrayInputStream = new ByteArrayInputStream(this.tsUtil.getRecord(recordStore, id));
            inputStream = new DataInputStream(byteArrayInputStream);
            for (int index = 0; index < size; index++) {
                value = inputStream.readUTF();
                this.logUtil.putF(value, this, this.persistanceStrings.LOAD_ALL);
                this.valueList.add(value);
            }
            this.idList.add(smallIntegerSingletonFactory.getAt(id));
        }
        recordStore.closeRecordStore();
    }

    // throws Exception
    public virtual void save(AbeClientInformationInterface abeClientInformation, string stringAsJSON)
    {
        this.logUtil.putF(new StringMaker().append(JSONPersistance.JSON_).append(this.persistanceStrings.SAVING).append(stringAsJSON).ToString(), this, this.commonStrings.SAVE);
        RecordStore recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        DataOutputStream outputStream = new DataOutputStream(byteArrayOutputStream);
        outputStream.writeUTF(((string) stringAsJSON));
        sbyte[] savedGameBytes = byteArrayOutputStream.toByteArray();
        try {
            RecordEnumeration records = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, false);
            try {
                if (records.hasNextElement()) {
                    recordStore.setRecord(records.nextRecordId(), savedGameBytes, 0, savedGameBytes.Length);
                } else {
                    recordStore.addRecord(savedGameBytes, 0, savedGameBytes.Length);
                }
            } finally {
                records.destroy();
            }
        } finally {
            recordStore.closeRecordStore();
        }
    }

    public virtual string getJSONAsString()
    {
        if (this.valueList.size() > 0) {
            return ((string) this.valueList.get(0));
        }
        return StringUtil.getInstance().EMPTY_STRING;
    }

}

