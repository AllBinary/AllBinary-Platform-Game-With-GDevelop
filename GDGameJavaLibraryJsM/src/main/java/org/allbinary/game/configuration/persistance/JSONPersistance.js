/*
        *
        *  AllBinary Open License Version 1
        *  Copyright (c) 2011 AllBinary
        *
        *  By agreeing to this license you and any business entity you represent are
        *  legally bound to the AllBinary Open License Version 1 legal agreement.
        *
        *  You may obtain the AllBinary Open License Version 1 legal agreement from
        *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
        *
        *  Created By: Travis Berthelot
*/
import { Integer } from '../../../../../java/lang/Integer.js';
import { ByteArrayInputStream } from '../../../../../java/io/ByteArrayInputStream.js';
//not GWT import const ByteArrayInputStream
import { ByteArrayOutputStream } from '../../../../../java/io/ByteArrayOutputStream.js';
//not GWT import const ByteArrayOutputStream
import { DataInputStream } from '../../../../../java/io/DataInputStream.js';
//not GWT import const DataInputStream
import { DataOutputStream } from '../../../../../java/io/DataOutputStream.js';
//not GWT import const RecordEnumeration
import { RecordStore } from '../../../../../javax/microedition/rms/RecordStore.js';
//not GWT import const RecordStore
import { TsUtil } from '../../../../../org/allbinary/TsUtil.js';
//not GWT import const TsUtil
//not plain js import { StringMaker } 
const StringMaker = globalThis.org.allbinary.logic.string.StringMaker;
import { SmallIntegerSingletonFactory } from '../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.js';
//not GWT import const SmallIntegerSingletonFactory
//not plain js import { StringUtil } 
const StringUtil = globalThis.org.allbinary.logic.string.StringUtil;
//not GWT import const AbeClientInformationInterface
//Current folder imports from return types, extended types, and scope (deduplicated)
import { BasicPersitance } from './BasicPersitance.js';
//sameFolderImports - not GWT import - same folder const BasicPersitance
import { NullRecordFilter } from './NullRecordFilter.js';
//sameFolderImports - not GWT import - same folder const NullRecordFilter
import { NullRecordComparator } from './NullRecordComparator.js';
//sameFolderImports - not GWT import - same folder const NullRecordComparator
function jr$hash(a) { if (a === null || a === undefined)
    jr$null(); if (typeof a === 'string') {
    let h = 0;
    for (let i = 0; i < a.length; i++)
        h = globalThis.Math.imul(31, h) + a.charCodeAt(i) | 0;
    return h;
} return typeof a === 'number' ? a | 0 : typeof a === 'boolean' ? a ? 1231 : 1237 : typeof a.hashCode === 'function' ? a.hashCode() : -1; }
function jr$null() { throw new TypeError('null'); }
export class JSONPersistance extends BasicPersitance {
    static recordName(fullName) {
        if (fullName.length <= 32) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return fullName;
        }
        let suffix = Integer.toHexString(jr$hash(fullName));
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return fullName.substring(0, (31 - suffix.length | 0)) + "_" + suffix;
    }
    constructor(recordId) {
        super(recordId);
        this.tsUtil = TsUtil.getInstance();
        //For kotlin this is before the body of the constructor.
    }
    getRecordId(client) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return JSONPersistance.recordName(super.getRecordId(client));
        ;
    }
    loadAll(...args) {
        if (args.length === 2 && typeof args[1] === 'number')
            return this.loadAll$overload2(args[0], args[1]);
        if (args.length === 1)
            return this.loadAll$overload1(args[0]);
        throw new TypeError('No matching overload: loadAll');
    }
    //@Throws(Exception.constructor)
    loadAll$overload1(abeClientInformation) {
        this.loadAll$overload2(abeClientInformation, 1);
    }
    //@Throws(Exception.constructor)
    loadAll$overload2(abeClientInformation, size) {
        let recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        ;
        let recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
        ;
        this.logUtil.putF(new StringMaker().append(this.persistanceStrings.NUMBER_OF_RECORDS).appendint(recordEnum.numRecords()).toString(), this, this.persistanceStrings.LOAD_ALL);
        let smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        ;
        let stringBuffer = new StringMaker();
        ;
        let byteArrayInputStream;
        ;
        let inputStream;
        ;
        let value;
        ;
        let id = 0;
        ;
        while (recordEnum.hasNextElement()) {
            id = recordEnum.nextRecordId();
            stringBuffer.delete(0, stringBuffer.length());
            this.logUtil.putF(stringBuffer.append(JSONPersistance.JSON_).append(this.persistanceStrings.LOADING_ID).appendint(id).toString(), this, this.persistanceStrings.LOAD_ALL);
            byteArrayInputStream = new ByteArrayInputStream(this.tsUtil.getRecord(recordStore, id));
            inputStream = new DataInputStream(byteArrayInputStream);
            for (let index = 0; index < size; index++) {
                value = inputStream.readUTF();
                this.logUtil.putF(value, this, this.persistanceStrings.LOAD_ALL);
                this.valueList.add(value);
            }
            this.idList.add(smallIntegerSingletonFactory.getAt(id));
        }
        recordStore.closeRecordStore();
    }
    //@Throws(Exception.constructor)
    save(abeClientInformation, stringAsJSON) {
        this.logUtil.putF(new StringMaker().append(JSONPersistance.JSON_).append(this.persistanceStrings.SAVING).append(stringAsJSON).toString(), this, this.commonStrings.SAVE);
        let recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        ;
        let byteArrayOutputStream = new ByteArrayOutputStream();
        ;
        let outputStream = new DataOutputStream(byteArrayOutputStream);
        ;
        outputStream.writeUTF(stringAsJSON);
        let savedGameBytes = byteArrayOutputStream.toByteArray();
        ;
        try {
            let records = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, false);
            ;
            try {
                if (records.hasNextElement()) {
                    recordStore.setRecord(records.nextRecordId(), savedGameBytes, 0, savedGameBytes.length);
                }
                else {
                    recordStore.addRecord(savedGameBytes, 0, savedGameBytes.length);
                }
            }
            finally {
                records.destroy();
            }
        }
        finally {
            recordStore.closeRecordStore();
        }
    }
    getJSONAsString() {
        if (this.valueList.size() > 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.valueList.get(0);
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return StringUtil.getInstance().EMPTY_STRING;
    }
}
JSONPersistance.JSON_ = "JSON ";
