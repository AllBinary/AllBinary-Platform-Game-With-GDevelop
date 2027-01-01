/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.json

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDVariable.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDEffect.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDBehavior.dart';

class GDObject {
    late JSONObject jsonObject;
    late String type;
    late String name;
    late String tags;
    late BasicArrayList variableList;
    late BasicArrayList effectsList;
    late BasicArrayList behaviorContentList;

    // Java field initializers run after the base constructor
    void initFieldsGDObject() {
    
    
    
    
    this.variableList = BasicArrayListD();
    this.effectsList = BasicArrayListD();
    this.behaviorContentList = BasicArrayListD();
    }
    

    GDObject(String type, dynamic jsonObject) {
        this.initFieldsGDObject();
        this.jsonObject = jsonObject;
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.type = type;
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        if (jsonObject.has(gdProjectStrings.TAGS)) {
            this.tags = jsonObject.getString(gdProjectStrings.TAGS);
        } else {
            this.tags = StringUtil.getInstance().EMPTY_STRING;
        }
        final JSONArray variableJSONArray = (jsonObject.has(gdProjectStrings.VARIABLES) ? jsonObject.getJSONArray(gdProjectStrings.VARIABLES) : JSONArray());
        int size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.variableList.add(GDVariable(variableJSONArray.getJSONObject(index)));
        }
        if (jsonObject.has(gdProjectStrings.EFFECTS)) {
            final JSONArray effectsJSONArray = jsonObject.getJSONArray(gdProjectStrings.EFFECTS);
            size = effectsJSONArray.length();
            for (int index = 0; index < size; index++) {
                this.effectsList.add(GDEffect(effectsJSONArray.getJSONObject(index)));
            }
        }
        final JSONArray behaviorsJSONArray = (jsonObject.has(gdProjectStrings.BEHAVIORS) ? jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS) : JSONArray());
        size = behaviorsJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.behaviorContentList.add(GDBehavior(behaviorsJSONArray.getJSONObject(index)));
        }
    }
}

