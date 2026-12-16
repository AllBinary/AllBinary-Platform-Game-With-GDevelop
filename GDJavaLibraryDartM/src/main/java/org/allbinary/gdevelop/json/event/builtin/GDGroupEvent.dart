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
import 'package:allbinary/org/allbinary/gdevelop/json/event/GDExpression.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDEventFactory.dart';

class GDGroupEvent extends GDEvent {
    dynamic name;
    late String source;
    int creationTime = 0;
    int colorR = 0;
    int colorG = 0;
    int colorB = 0;
    late BasicArrayList parametersExpressionList;
    late BasicArrayList eventList;

    // Java field initializers run after the base constructor
    void initFieldsGDGroupEvent() {
    
    
    
    
    
    
    this.parametersExpressionList = BasicArrayListD();
    this.eventList = BasicArrayListD();
    }
    

    GDGroupEvent(String type, JSONObject jsonObject) : super(type, jsonObject) {
        this.initFieldsGDGroupEvent();
        
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        final GDEventFactory eventFactory = GDEventFactory.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.source = jsonObject.getString(gdProjectStrings.SOURCE);
        this.creationTime = jsonObject.getInt(gdProjectStrings.CREATION_TIME);
        this.colorR = jsonObject.getInt(gdProjectStrings.COLOR_R);
        this.colorG = jsonObject.getInt(gdProjectStrings.COLOR_G);
        this.colorB = jsonObject.getInt(gdProjectStrings.COLOR_B);
        final JSONArray expressionJSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS);
        int size = expressionJSONArray.length();
        late JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            this.parametersExpressionList.add(GDExpression(expressionJSONArray.getString(index)));
        }
        final JSONArray eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
        size = eventJSONArray.length();
        for (int index = 0; index < size; index++) {
            nextJSONObject = eventJSONArray.getJSONObject(index);
            this.eventList.add(eventFactory.create(nextJSONObject));
        }
    }
}

