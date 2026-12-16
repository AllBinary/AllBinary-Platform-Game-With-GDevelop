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
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';

class GDBehavior {
    dynamic name;
    late String type;
    late JSONObject jsonObject;

    // Java field initializers run after the base constructor
    void initFieldsGDBehavior() {
    
    
    
    }
    

    GDBehavior(JSONObject jsonObject) {
        this.initFieldsGDBehavior();
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.type = jsonObject.getString(gdProjectStrings.TYPE);
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.jsonObject = jsonObject;
    }
}

