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
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/json/JSONObject.dart';

class GDResource {
    late String kind;
    dynamic name;
    late String metadata;
    late String originName;
    late String originIdentifier;
    bool userAdded = false;
    late String fileAsString;

    // Java field initializers run after the base constructor
    void initFieldsGDResource() {
    
    
    
    
    
    
    
    }
    

    GDResource(String kind, JSONObject jsonObject) {
        this.initFieldsGDResource();
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.kind = kind;
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.metadata = jsonObject.getString(gdProjectStrings.METADATA);
        this.userAdded = jsonObject.getBoolean(gdProjectStrings.USER_ADDED);
        if (jsonObject.has(gdProjectStrings.ORIGIN)) {
            final JSONObject originJSONObject = jsonObject.getJSONObject(gdProjectStrings.ORIGIN);
            this.originName = originJSONObject.getString(gdProjectStrings.NAME);
            this.originIdentifier = originJSONObject.getString(gdProjectStrings.IDENTIFIER);
        } else {
            this.originName = StringUtil.getInstance().NULL_STRING;
            this.originIdentifier = StringUtil.getInstance().NULL_STRING;
        }
        this.fileAsString = jsonObject.getString(gdProjectStrings.FILE);
    }
}

