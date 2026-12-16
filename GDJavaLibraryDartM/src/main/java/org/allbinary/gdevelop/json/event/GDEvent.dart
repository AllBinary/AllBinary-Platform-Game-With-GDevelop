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
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/json/JSONObject.dart';

class GDEvent {
    static final GDEvent NULL_GDEVENT = GDEvent(StringUtil.getInstance().NULL_STRING, JSONObject.NULL_JSONOBJECT);
    late String type;

    // Java field initializers run after the base constructor
    void initFieldsGDEvent() {
    
    }
    

    GDEvent(String type, JSONObject jsonObject) {
        this.initFieldsGDEvent();
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.type = type;
    }
}

