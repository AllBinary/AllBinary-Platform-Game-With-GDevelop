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
// import java.io.ByteArrayInputStream
// import java.io.ByteArrayOutputStream
// import java.io.DataInputStream
// import java.io.DataOutputStream
// import javax.microedition.rms.RecordEnumeration
// import javax.microedition.rms.RecordStore
// import org.allbinary.TsUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

@global export class JSONPersistance extends BasicPersitance {

    jclassName(): string {
        return "org.allbinary.game.configuration.persistance.JSONPersistance";
    }
    @lazy static readonly JSON_: string | null = "JSON ";
    tsUtil: TsUtil | null = null;

    jfields_JSONPersistance(): void {
    this.tsUtil = TsUtil.getInstance();
    }
    

    jinit_JSONPersistance_1(recordId: string | null): JSONPersistance {
        if (JThrowable.pending !== null) return this;
        super.jinit_BasicPersitance_1(recordId);
        this.jfields_JSONPersistance();
        return this;
    }
    

    getRecordId(client: AbeClientInformationInterface | null): string | null {
        if (JThrowable.pending !== null) return null;
        return JSONPersistance.recordName(super.getRecordId(client));
    }
    

    static recordName(fullName: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        if (JString.length0(fullName) <= 32) { if (JThrowable.pending !== null) return null;
            return fullName;
        } if (JThrowable.pending !== null) return null;
        let suffix: string | null = JInteger.toHexString(JString.hashCode0(fullName)); if (JThrowable.pending !== null) return null;
        return jstr(jstr(JString.substring2(fullName, 0, 31 - JString.length0(suffix))) + jstr("_")) + jstr(suffix);
    }
    

    loadAll_1(abeClientInformation: AbeClientInformationInterface | null): void {
        if (JThrowable.pending !== null) return;
        this.loadAll_2(abeClientInformation, 1); if (JThrowable.pending !== null) return;
    }
    

    loadAll_2(abeClientInformation: AbeClientInformationInterface | null, size: i32): void {
        if (JThrowable.pending !== null) return;
        let recordStore: RecordStore | null = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true); if (JThrowable.pending !== null) return;
        let recordEnum: RecordEnumeration | null = recordStore!.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true); if (JThrowable.pending !== null) return;
        this.logUtil!.putF(JObject.jtoString(jnp(new StringMaker().jinit_StringMaker_0()!.append(this.persistanceStrings!.NUMBER_OF_RECORDS)).appendint(recordEnum!.numRecords())), this, this.persistanceStrings!.LOAD_ALL); if (JThrowable.pending !== null) return;
        let smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = SmallIntegerSingletonFactory.getInstance(); if (JThrowable.pending !== null) return;
        let stringBuffer: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) return;
        let byteArrayInputStream: JByteArrayInputStream | null = null;
        let inputStream: JDataInputStream | null = null;
        let value: string | null = null;
        let id: i32 = 0;
        while ((recordEnum!.hasNextElement()) && JThrowable.pending === null) {
            { const jt = recordEnum!.nextRecordId(); if (JThrowable.pending !== null) return; id = jt; }; if (JThrowable.pending !== null) return;
            stringBuffer!.delete_(0, stringBuffer!.length()); if (JThrowable.pending !== null) return;
            this.logUtil!.putF(JObject.jtoString(jnp(jnp(stringBuffer!.append(JSONPersistance.JSON_)).append(this.persistanceStrings!.LOADING_ID)).appendint(id)), this, this.persistanceStrings!.LOAD_ALL); if (JThrowable.pending !== null) return;
            { const jt = new JByteArrayInputStream().jinit_JByteArrayInputStream_1(this.tsUtil!.getRecord(recordStore, id)); if (JThrowable.pending !== null) return; byteArrayInputStream = jt; }; if (JThrowable.pending !== null) return;
            { const jt = new JDataInputStream().jinit_JDataInputStream_1(byteArrayInputStream); if (JThrowable.pending !== null) return; inputStream = jt; }; if (JThrowable.pending !== null) return;
            for (let index: i32 = 0; index < size; index++) {
                { const jt = inputStream!.readUTF(); if (JThrowable.pending !== null) return; value = jt; }; if (JThrowable.pending !== null) return;
                this.logUtil!.putF(value, this, this.persistanceStrings!.LOAD_ALL); if (JThrowable.pending !== null) return;
                this.valueList!.add(value); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.idList!.add(smallIntegerSingletonFactory!.getAt(id)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        recordStore!.closeRecordStore(); if (JThrowable.pending !== null) return;
    }
    

    save(abeClientInformation: AbeClientInformationInterface | null, stringAsJSON: string | null): void {
        if (JThrowable.pending !== null) return;
        this.logUtil!.putF(JObject.jtoString(jnp(jnp(new StringMaker().jinit_StringMaker_0()!.append(JSONPersistance.JSON_)).append(this.persistanceStrings!.SAVING)).append(stringAsJSON)), this, this.commonStrings!.SAVE); if (JThrowable.pending !== null) return;
        let recordStore: RecordStore | null = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true); if (JThrowable.pending !== null) return;
        let byteArrayOutputStream: JByteArrayOutputStream | null = new JByteArrayOutputStream().jinit_JByteArrayOutputStream_0(); if (JThrowable.pending !== null) return;
        let outputStream: JDataOutputStream | null = new JDataOutputStream().jinit_JDataOutputStream_1(byteArrayOutputStream); if (JThrowable.pending !== null) return;
        outputStream!.writeUTF(changetype<string | null>(stringAsJSON)); if (JThrowable.pending !== null) return;
        let savedGameBytes: StaticArray<i8> | null = byteArrayOutputStream!.toByteArray(); if (JThrowable.pending !== null) return;
        { do {
            let records: RecordEnumeration | null = recordStore!.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, false); if (JThrowable.pending !== null) break;
            { do {
                if (records!.hasNextElement()) { if (JThrowable.pending !== null) break;
                    recordStore!.setRecord(records!.nextRecordId(), savedGameBytes, 0, savedGameBytes!.length); if (JThrowable.pending !== null) break;
                } else { if (JThrowable.pending !== null) break;
                    recordStore!.addRecord(savedGameBytes, 0, savedGameBytes!.length); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } while (false);
            { const jfin_N68525 = JThrowable.take();
                records!.destroy(); if (JThrowable.pending !== null) break; if (JThrowable.pending === null) JThrowable.pending = jfin_N68525;
            } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; } } if (JThrowable.pending !== null) break; }
        } while (false);
        { const jfin_N68401 = JThrowable.take();
            recordStore!.closeRecordStore(); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N68401;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
    

    getJSONAsString(): string | null {
        if (JThrowable.pending !== null) return null;
        if (this.valueList!.size() > 0) { if (JThrowable.pending !== null) return null;
            return changetype<string | null>(this.valueList!.get(0));
        } if (JThrowable.pending !== null) return null;
        return jnp(StringUtil.getInstance()).EMPTY_STRING;
    }
}

