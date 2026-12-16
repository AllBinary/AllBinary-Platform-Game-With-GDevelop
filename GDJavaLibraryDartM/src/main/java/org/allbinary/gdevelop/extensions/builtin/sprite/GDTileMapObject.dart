/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.extensions.builtin.sprite

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/sprite/GDContent.dart';

class GDTileMapObject extends GDObject {
    dynamic content;

    // Java field initializers run after the base constructor
    void initFieldsGDTileMapObject() {
    
    }
    

    GDTileMapObject(String type, JSONObject jsonObject) : super(type, jsonObject) {
        this.initFieldsGDTileMapObject();
        
        final GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        final JSONObject contentJSONObject = jsonObject.getJSONObject(projectStrings.CONTENT);
        this.content = GDContent(contentJSONObject);
    }
}

