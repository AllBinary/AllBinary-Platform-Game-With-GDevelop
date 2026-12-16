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
import 'package:allbinary/org/allbinary/gdevelop/json/event/GDExpression.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.dart';

class GDForEachEvent extends GDStandardEvent {
    late GDExpression objectsToPickExpression;
    bool objectsToPickSelected = false;

    // Java field initializers run after the base constructor
    void initFieldsGDForEachEvent() {
    
    
    }
    

    GDForEachEvent(String type, JSONObject jsonObject) : super(type, jsonObject) {
        this.initFieldsGDForEachEvent();
        
        this.objectsToPickExpression = GDExpression(StringUtil.getInstance().EMPTY_STRING);
        this.objectsToPickSelected = false;
    }
}

