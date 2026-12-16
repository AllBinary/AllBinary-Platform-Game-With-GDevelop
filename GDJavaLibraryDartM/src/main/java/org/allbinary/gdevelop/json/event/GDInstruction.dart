/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.json.event

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/GDExpression.dart';

class GDInstruction {
    late String typeValue;
    late BasicArrayList parametersExpressionList;

    // Java field initializers run after the base constructor
    void initFieldsGDInstruction() {
    
    this.parametersExpressionList = BasicArrayListD();
    }
    

    GDInstruction(JSONObject jsonObject) {
        this.initFieldsGDInstruction();
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        final JSONObject typeJSONObject = jsonObject.getJSONObject(gdProjectStrings.TYPE);
        this.typeValue = typeJSONObject.getString(gdProjectStrings.VALUE);
        final JSONArray expressionJSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS);
        int size = expressionJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.parametersExpressionList.add(GDExpression(expressionJSONArray.getString(index)));
        }
    }
}

