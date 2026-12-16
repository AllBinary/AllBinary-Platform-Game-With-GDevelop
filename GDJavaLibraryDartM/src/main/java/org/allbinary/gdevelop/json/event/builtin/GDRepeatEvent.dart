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
import 'package:allbinary/org/allbinary/gdevelop/json/event/GDExpression.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.dart';

class GDRepeatEvent extends GDStandardEvent {
    late GDExpression repeatNumberExpression;
    bool repeatNumberExpressionSelected = false;

    // Java field initializers run after the base constructor
    void initFieldsGDRepeatEvent() {
    
    this.repeatNumberExpressionSelected = false;
    }
    

    GDRepeatEvent(String type, JSONObject jsonObject) : super(type, jsonObject) {
        this.initFieldsGDRepeatEvent();
        
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.repeatNumberExpression = GDExpression(jsonObject.getString(gdProjectStrings.REPEAT_EXPRESSION));
    }
}

