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
import 'package:allbinary/org/allbinary/gdevelop/json/event/GDEvent.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/GDInstruction.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDEventFactory.dart';

class GDStandardEvent extends GDEvent {
    late BasicArrayList conditionList;
    late BasicArrayList actionList;
    late BasicArrayList eventList;

    // Java field initializers run after the base constructor
    void initFieldsGDStandardEvent() {
    this.conditionList = BasicArrayListD();
    this.actionList = BasicArrayListD();
    this.eventList = BasicArrayListD();
    }
    

    GDStandardEvent(String type, JSONObject jsonObject) : super(type, jsonObject) {
        this.initFieldsGDStandardEvent();
        
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        final GDEventFactory eventFactory = GDEventFactory.getInstance();
        final JSONArray conditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.CONDITIIONS);
        int size = conditionJSONArray.length();
        late JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            nextJSONObject = conditionJSONArray.getJSONObject(index);
            this.conditionList.add(GDInstruction(nextJSONObject));
        }
        final JSONArray actionJSONArray = jsonObject.getJSONArray(gdProjectStrings.ACTIONS);
        size = actionJSONArray.length();
        for (int index = 0; index < size; index++) {
            nextJSONObject = actionJSONArray.getJSONObject(index);
            this.actionList.add(GDInstruction(nextJSONObject));
        }
        if (jsonObject.has(gdProjectStrings.EVENTS)) {
            final JSONArray eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
            size = eventJSONArray.length();
            for (int index = 0; index < size; index++) {
                nextJSONObject = eventJSONArray.getJSONObject(index);
                this.eventList.add(eventFactory.create(nextJSONObject));
            }
        }
    }
}

