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
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDEditorSettings.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';

class GDIdeLayout {
    late GDEditorSettings editorSettings;
    late JSONArray objectsGroups;

    // Java field initializers run after the base constructor
    void initFieldsGDIdeLayout() {
    
    
    }
    

    GDIdeLayout(JSONObject jsonObject) {
        this.initFieldsGDIdeLayout();
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.editorSettings = GDEditorSettings(jsonObject.getJSONObject(gdProjectStrings.EDITOR_SETTINGS));
        this.objectsGroups = jsonObject.getJSONArray(gdProjectStrings.OBJECT_GROUPS);
    }
}

