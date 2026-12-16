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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.configuration.persistance

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/io/ByteArrayInputStream.dart';
import 'package:allbinary/java/io/ByteArrayOutputStream.dart';
import 'package:allbinary/java/io/DataInputStream.dart';
import 'package:allbinary/java/io/DataOutputStream.dart';
import 'package:allbinary/javax/microedition/rms/RecordEnumeration.dart';
import 'package:allbinary/javax/microedition/rms/RecordStore.dart';
import 'package:allbinary/org/allbinary/TsUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/allbinary/game/configuration/persistance/BasicPersitance.dart';
import 'package:allbinary/org/allbinary/game/configuration/persistance/NullRecordFilter.dart';
import 'package:allbinary/org/allbinary/game/configuration/persistance/NullRecordComparator.dart';

class JSONPersistance extends BasicPersitance {
    static const String JSON_ = "JSON ";
    late TsUtil tsUtil;

    // Java field initializers run after the base constructor
    void initFieldsJSONPersistance() {
    this.tsUtil = TsUtil.getInstance();
    }
    

    JSONPersistance(String recordId) : super(recordId) {
        this.initFieldsJSONPersistance();
        
    }
    

    void loadAll([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<AbeClientInformationInterface>(p0)) {
            this.loadAll$1(p0);
            return;
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<AbeClientInformationInterface>(p0) && p1 is int) {
            this.loadAll$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'loadAll');
    }

    void loadAll$1(dynamic abeClientInformation) {
        this.loadAll(abeClientInformation, 1);
    }
    

    void loadAll$2(dynamic abeClientInformation, int size) {
        final RecordStore recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        final RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
        this.logUtil.putF(StringMaker().append(this.persistanceStrings.NUMBER_OF_RECORDS).appendint(recordEnum.numRecords()).toString(), this, this.persistanceStrings.LOAD_ALL);
        final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        final StringMaker stringBuffer = StringMaker();
        late ByteArrayInputStream byteArrayInputStream;
        late DataInputStream inputStream;
        late String value;
        int id = 0;
        while (recordEnum.hasNextElement()) {
            id = recordEnum.nextRecordId();
            stringBuffer.delete(0, stringBuffer.length());
            this.logUtil.putF(stringBuffer.append(JSONPersistance.JSON_).append(this.persistanceStrings.LOADING_ID).appendint(id).toString(), this, this.persistanceStrings.LOAD_ALL);
            byteArrayInputStream = ByteArrayInputStream(this.tsUtil.getRecord(recordStore, id));
            inputStream = DataInputStream(byteArrayInputStream);
            for (int index = 0; index < size; index++) {
                value = inputStream.readUTF();
                this.logUtil.putF(value, this, this.persistanceStrings.LOAD_ALL);
                this.valueList.add(value);
            }
            this.idList.add(smallIntegerSingletonFactory.getAt(id));
        }
        recordStore.closeRecordStore();
    }
    

    void save(dynamic abeClientInformation, String stringAsJSON) {
        this.logUtil.putF(StringMaker().append(JSONPersistance.JSON_).append(this.persistanceStrings.SAVING).append(stringAsJSON).toString(), this, this.commonStrings.SAVE);
        final RecordStore recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        final ByteArrayOutputStream byteArrayOutputStream = ByteArrayOutputStream();
        final DataOutputStream outputStream = DataOutputStream(byteArrayOutputStream);
        outputStream.writeUTF(((stringAsJSON as dynamic) as String));
        final List<int> savedGameBytes = byteArrayOutputStream.toByteArray();
        recordStore.addRecord(savedGameBytes, 0, savedGameBytes.length);
        recordStore.closeRecordStore();
    }
    

    String getJSONAsString() {
        if (this.valueList.size() > 0) {
            return jJavaCast<String>(this.valueList.get(0));
        }
        return StringUtil.getInstance().EMPTY_STRING;
    }
}

