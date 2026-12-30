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
package org.allbinary.game.configuration.persistance;

import jre.io.ByteArrayInputStream;
import jre.io.ByteArrayOutputStream;
import jre.io.DataInputStream;
import jre.io.DataOutputStream;
import javax.microedition.rms.RecordEnumeration;
import javax.microedition.rms.RecordStore;
import org.allbinary.TsUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

class JSONPersistance extends BasicPersitance {
    private final tsUtil : TsUtil;
    private static final JSON_ : String = "JSON ";
    public function new(recordId : String) {
        super(recordId);
        this.tsUtil = TsUtil.getInstance();
    }

    public override function getRecordId(client : AbeClientInformationInterface) : String {
        return JSONPersistance.recordName(super.getRecordId(client));
    }

    public static function recordName(fullName : String) : String {
        if (fullName.length <= 32) {
            return fullName;
        }
        final suffix : String = jre.lang.Integer.toHexString(jre.lang.JavaObject.stringHashCode(fullName));
        return fullName.substring(0, 31 - suffix.length) + "_" + suffix;
    }

    public function loadAll(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.loadAll_AbeClientInformationInterface(args[0]);
            return null;
        }
        if (args.length == 2) {
            this.loadAll_AbeClientInformationInterface_int(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: loadAll");
    }

    // throws Exception
    public function loadAll_AbeClientInformationInterface(abeClientInformation : AbeClientInformationInterface) : Void {
        this.loadAll_AbeClientInformationInterface_int(abeClientInformation, 1);
    }

    // throws Exception
    public function loadAll_AbeClientInformationInterface_int(abeClientInformation : AbeClientInformationInterface, size : Int) : Void {
        final recordStore : RecordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        final recordEnum : RecordEnumeration = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
        this.logUtil.putF(Std.string(new StringMaker().append(this.persistanceStrings.NUMBER_OF_RECORDS).appendint(jre.lang.JavaNumber.toInt(recordEnum.numRecords()))), this, this.persistanceStrings.LOAD_ALL);
        final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        final stringBuffer : StringMaker = new StringMaker();
        var byteArrayInputStream : ByteArrayInputStream = null;
        var inputStream : DataInputStream = null;
        var value : String = null;
        var id : Int = 0;
        while (recordEnum.hasNextElement()) {
            id = recordEnum.nextRecordId();
            stringBuffer.delete(0, stringBuffer.length());
            this.logUtil.putF(Std.string(stringBuffer.append(JSONPersistance.JSON_).append(this.persistanceStrings.LOADING_ID).appendint(id)), this, this.persistanceStrings.LOAD_ALL);
            byteArrayInputStream = new ByteArrayInputStream(this.tsUtil.getRecord(recordStore, id));
            inputStream = new DataInputStream(byteArrayInputStream);
            for (index in 0...size) {
                value = inputStream.readUTF();
                this.logUtil.putF(value, this, this.persistanceStrings.LOAD_ALL);
                this.valueList.add(value);
            }
            this.idList.add(smallIntegerSingletonFactory.getAt(id));
        }
        recordStore.closeRecordStore();
    }

    // throws Exception
    public function save(abeClientInformation : AbeClientInformationInterface, stringAsJSON : String) : Void {
        this.logUtil.putF(Std.string(new StringMaker().append(JSONPersistance.JSON_).append(this.persistanceStrings.SAVING).append(stringAsJSON)), this, this.commonStrings.SAVE);
        final recordStore : RecordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        final byteArrayOutputStream : ByteArrayOutputStream = new ByteArrayOutputStream();
        final outputStream : DataOutputStream = new DataOutputStream(byteArrayOutputStream);
        outputStream.writeUTF((cast stringAsJSON : String));
        final savedGameBytes : haxe.ds.Vector<Int> = byteArrayOutputStream.toByteArray();
        var jfin_N68118 : Int = 0; var jfinExc_N68118 : Dynamic = null;
        do {
            try {
            {
            final records : RecordEnumeration = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, false);
            var jfin_N68242 : Int = 0; var jfinExc_N68242 : Dynamic = null;
            do {
                try {
                {
                if (records.hasNextElement()) {
                    recordStore.setRecord(records.nextRecordId(), savedGameBytes, 0, savedGameBytes.length);
                } else {
                    recordStore.addRecord(savedGameBytes, 0, savedGameBytes.length);
                }
            }
                } catch (jfinx_N68242 : Dynamic) { jfin_N68242 = 1; jfinExc_N68242 = jfinx_N68242; }
            } while (false);
            {
                records.destroy();
            }
            if (jfin_N68242 == 1) throw jfinExc_N68242;
        }
            } catch (jfinx_N68118 : Dynamic) { jfin_N68118 = 1; jfinExc_N68118 = jfinx_N68118; }
        } while (false);
        {
            recordStore.closeRecordStore();
        }
        if (jfin_N68118 == 1) throw jfinExc_N68118;
    }

    public function getJSONAsString() : String {
        if (this.valueList.size() > 0) {
            return (cast this.valueList.get(0) : String);
        }
        return StringUtil.getInstance().EMPTY_STRING;
    }

}

