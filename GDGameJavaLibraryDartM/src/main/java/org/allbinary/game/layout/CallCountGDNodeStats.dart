/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layout

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';

class CallCountGDNodeStats {
    late LogUtil logUtil;
    late String TOTAL_CALLS;
    int SIZE = 0;
    late List<List<int>?> totalCalls;

    // Java field initializers run after the base constructor
    void initFieldsCallCountGDNodeStats() {
    this.logUtil = LogUtil.getInstance();
    this.TOTAL_CALLS = "total calls: ";
    this.SIZE = 16;
    this.totalCalls = List<List<int>>.generate(this.SIZE, (_) => List<int>.filled(15000, 0));
    }

    CallCountGDNodeStats() {
        this.initFieldsCallCountGDNodeStats();
    }
    

    void reset() {
        for (int index2 = 0; index2 < this.SIZE; index2++) {
            for (int index = 0; index < 15000; index++) {
                this.totalCalls[index2]![index] = 0;
            }
        }
    }
    

    void push(int index, int name) {
        this.totalCalls[index]![name]++;
    }
    

    void log(dynamic stringBuilder) {
        final CommonStrings commonStrings = CommonStrings.getInstance();
        final CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuilder.delete(0, stringBuilder.length());
        stringBuilder.append(this.TOTAL_CALLS);
        for (int index = 0; index < this.SIZE; index++) {
            for (int index2 = 0; index2 < 15000; index2++) {
                if (this.totalCalls[index]![index2] > 20) {
                    stringBuilder.appendint(index);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(index2);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendlong(this.totalCalls[index]![index2]);
                }
            }
        }
        stringBuilder.append(commonSeps.NEW_LINE);
        if (stringBuilder.length() > jint(this.TOTAL_CALLS.length + 1)) {
            this.logUtil.putF(jToString(stringBuilder), this, commonStrings.PROCESS);
        }
    }
}

