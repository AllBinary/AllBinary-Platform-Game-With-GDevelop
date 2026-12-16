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

class CallStackGDNodeStats {
    late LogUtil logUtil;
    int SIZE = 0;
    late List<List<int>?> callStack;
    int total = 0;

    // Java field initializers run after the base constructor
    void initFieldsCallStackGDNodeStats() {
    this.logUtil = LogUtil.getInstance();
    this.SIZE = 16;
    this.callStack = List<List<int>>.generate(this.SIZE, (_) => List<int>.filled(6000, 0));
    this.total = 0;
    }

    CallStackGDNodeStats() {
        this.initFieldsCallStackGDNodeStats();
    }
    

    void reset() {
        for (int index2 = 0; index2 < this.SIZE; index2++) {
            for (int index = 0; index < this.total; index++) {
                this.callStack[index2]![index] = 0;
            }
        }
        this.total = 0;
    }
    

    void push(int index, int name) {
        this.callStack[index]![this.total++] = name;
    }
    

    void log(dynamic stringBuilder, dynamic anyType) {
        final CommonStrings commonStrings = CommonStrings.getInstance();
        final CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuilder.delete(0, stringBuilder.length());
        for (int index2 = 0; index2 < this.total; index2++) {
            for (int index = 0; index < this.SIZE; index++) {
                if (this.callStack[index]![index2] != 0) {
                    stringBuilder.appendint(index2);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(index);
                    stringBuilder.append(commonSeps.COLON);
                    stringBuilder.appendint(this.callStack[index]![index2]);
                    stringBuilder.append(commonSeps.SEMICOLON);
                    if (stringBuilder.length() > 256) {
                        this.logUtil.putF(stringBuilder.toString(), anyType, commonStrings.PROCESS);
                        stringBuilder.delete(0, stringBuilder.length());
                    }
                }
            }
        }
        if (stringBuilder.length() > 0) {
            this.logUtil.putF(stringBuilder.toString(), anyType, commonStrings.PROCESS);
        }
    }
}

