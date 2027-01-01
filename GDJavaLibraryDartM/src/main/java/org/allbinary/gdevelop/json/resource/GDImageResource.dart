/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.json.resource

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/resource/GDResource.dart';

class GDImageResource extends GDResource {
    bool smooth = false;

    // Java field initializers run after the base constructor
    void initFieldsGDImageResource() {
    
    }
    

    GDImageResource(String kind, dynamic jsonObject) : super(kind, jsonObject) {
        this.initFieldsGDImageResource();
        
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.smooth = jsonObject.optBoolean(gdProjectStrings.SMOOTHED, false);
    }
}

