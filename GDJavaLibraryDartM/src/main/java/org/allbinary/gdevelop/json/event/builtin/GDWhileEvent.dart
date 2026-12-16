/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.json.event.builtin

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/GDInstruction.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.dart';

class GDWhileEvent extends GDStandardEvent {
    late BasicArrayList whileConditionInstructionList;
    bool infiniteLoopWarning = false;
    bool justCreatedByTheUser = false;

    // Java field initializers run after the base constructor
    void initFieldsGDWhileEvent() {
    this.whileConditionInstructionList = BasicArrayListD();
    
    
    }
    

    GDWhileEvent(String type, JSONObject jsonObject) : super(type, jsonObject) {
        this.initFieldsGDWhileEvent();
        
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.justCreatedByTheUser = false;
        this.infiniteLoopWarning = jsonObject.getBoolean(gdProjectStrings.INFINITE_LOOP_WARNING);
        final JSONArray whileConditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.WHILE_CONDITIONS);
        int size = whileConditionJSONArray.length();
        late JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            nextJSONObject = whileConditionJSONArray.getJSONObject(index);
            this.whileConditionInstructionList.add(GDInstruction(nextJSONObject));
        }
    }
}

