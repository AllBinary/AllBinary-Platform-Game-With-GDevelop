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
import 'package:allbinary/org/allbinary/util/ABHashMap.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDTypeFactory.dart';

class GDVariable {
    dynamic type;
    late String string;
    double value = 0.0;
    bool boolValue = false;
    late ABHashMap childVariableMap;
    late BasicArrayList childVariableList;

    // Java field initializers run after the base constructor
    void initFieldsGDVariable() {
    
    
    
    
    this.childVariableMap = ABHashMap();
    this.childVariableList = BasicArrayListD();
    }
    

    GDVariable(JSONObject jsonObject) {
        this.initFieldsGDVariable();
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        final GDTypeFactory typeFactory = GDTypeFactory.getInstance();
        this.type = typeFactory.get(jsonObject.getString(gdProjectStrings.TYPE));
        late String string;
        double value = 0.0;
        bool boolValue = false;
        if (typeFactory.isPrimitive(this.type)) {
            if (this.type == typeFactory.STRING) {
                string = jsonObject.getString(gdProjectStrings.VALUE);
                value = 0.0;
                boolValue = false;
            } else if (this.type == typeFactory.NUMBER) {
                string = StringUtil.getInstance().EMPTY_STRING;
                value = jsonObject.getDouble(gdProjectStrings.VALUE);
                boolValue = false;
            } else if (this.type == typeFactory.BOOLEAN) {
                string = StringUtil.getInstance().EMPTY_STRING;
                value = 0.0;
                boolValue = jsonObject.getBoolean(gdProjectStrings.VALUE);
            } else {
                string = StringUtil.getInstance().EMPTY_STRING;
                value = 0.0;
                boolValue = false;
            }
        } else {
            string = StringUtil.getInstance().EMPTY_STRING;
            value = 0.0;
            boolValue = false;
            if (jsonObject.has(gdProjectStrings.CHILDREN)) {
                final JSONArray variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.CHILDREN);
                final int size = variableJSONArray.length();
                late JSONObject childJSONObject;
                for (int index = 0; index < size; index++) {
                    childJSONObject = variableJSONArray.getJSONObject(index);
                    if (this.type == typeFactory.STRUCTURE) {
                        this.childVariableMap.put(childJSONObject.getString(gdProjectStrings.NAME), GDVariable(childJSONObject));
                    } else if (this.type == typeFactory.ARRAY) {
                        this.childVariableList.add(GDVariable(childJSONObject));
                    }
                }
            }
        }
        this.string = string;
        this.value = value;
        this.boolValue = boolValue;
    }
}

