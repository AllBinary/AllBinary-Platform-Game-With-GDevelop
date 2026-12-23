/*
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
package org.allbinary.game.configuration.persistance;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;

import javax.microedition.rms.RecordEnumeration;
import javax.microedition.rms.RecordStore;

import org.allbinary.TsUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

public class JSONPersistance extends BasicPersitance
{
    
    private final TsUtil tsUtil = TsUtil.getInstance();

    private static final String JSON_ = "JSON ";

    public JSONPersistance(final String recordId)
    {
        super(recordId);
    }
        
    @Override
    public String getRecordId(final AbeClientInformationInterface client) {
        return JSONPersistance.recordName(super.getRecordId(client));
    }

    // MIDP stores have a 32-character limit. MicroEmulator opens by the supplied
    // name but writes by the shortened name inside its store. Bound both up front.
    static String recordName(final String fullName) {
        if (fullName.length() <= 32) {
            return fullName;
        }
        final String suffix = Integer.toHexString(fullName.hashCode());
        return fullName.substring(0, 31 - suffix.length()) + "_" + suffix;
    }

    public void loadAll(final AbeClientInformationInterface abeClientInformation) throws Exception
    {
        this.loadAll(abeClientInformation, 1);
    }
    
    public void loadAll(final AbeClientInformationInterface abeClientInformation, int size) throws Exception
    {
        final RecordStore recordStore = RecordStore.openRecordStore(
                this.getRecordId(abeClientInformation), true);

        final RecordEnumeration recordEnum = 
            recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR,true);
        
        this.logUtil.putF(new StringMaker().append(this.persistanceStrings.NUMBER_OF_RECORDS).appendint(recordEnum.numRecords()).toString(), this, this.persistanceStrings.LOAD_ALL);
        
        final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        final StringMaker stringBuffer = new StringMaker();
        
        ByteArrayInputStream byteArrayInputStream;
        DataInputStream inputStream;        
        String value;
        int id;
        while (recordEnum.hasNextElement())
        {
            id = recordEnum.nextRecordId();

            stringBuffer.delete(0, stringBuffer.length());
            this.logUtil.putF(stringBuffer.append(JSONPersistance.JSON_).append(this.persistanceStrings.LOADING_ID).appendint(id).toString(), this, this.persistanceStrings.LOAD_ALL);
            
            byteArrayInputStream = 
                new ByteArrayInputStream(this.tsUtil.getRecord(recordStore, id));
            inputStream = new DataInputStream(byteArrayInputStream);

            for (int index = 0; index < size; index++)
            {
                value = inputStream.readUTF();
                this.logUtil.putF(value, this, this.persistanceStrings.LOAD_ALL);
                this.valueList.add(value);
            }

            this.idList.add(smallIntegerSingletonFactory.getAt(id));
        }

        recordStore.closeRecordStore();
    }
    
    public void save(final AbeClientInformationInterface abeClientInformation, final String stringAsJSON) throws Exception
    {
        this.logUtil.putF(new StringMaker().append(JSONPersistance.JSON_).append(this.persistanceStrings.SAVING).append(stringAsJSON).toString(), this, this.commonStrings.SAVE);
        
        final RecordStore recordStore = RecordStore.openRecordStore(
                this.getRecordId(abeClientInformation), true);

        final ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        final DataOutputStream outputStream = new DataOutputStream(
                byteArrayOutputStream);

        outputStream.writeUTF((String) stringAsJSON);

        //final byte[] savedGameBytes = byteArrayOutputStream.toString().getBytes();
        final byte[] savedGameBytes = byteArrayOutputStream.toByteArray();

        // Reads return the first record, so update it in place when the storage already exists.
        try {
            final RecordEnumeration records = recordStore.enumerateRecords(
                    NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, false);
            try {
                if (records.hasNextElement()) {
                    recordStore.setRecord(records.nextRecordId(), savedGameBytes, 0, savedGameBytes.length);
                } else {
                    recordStore.addRecord(savedGameBytes, 0, savedGameBytes.length);
                }
            } finally {
                records.destroy();
            }
        } finally {
            recordStore.closeRecordStore();
        }
    }

    public String getJSONAsString() {
        if(this.valueList.size() > 0) {
            return (String) this.valueList.get(0);
        }
        return StringUtil.getInstance().EMPTY_STRING;
    }
}
