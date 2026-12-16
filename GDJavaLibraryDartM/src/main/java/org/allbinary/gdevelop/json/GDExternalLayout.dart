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
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDInitialInstance.dart';

class GDExternalLayout {
    dynamic name;
    late BasicArrayList initialInstanceList;
    late String associatedLayout;

    // Java field initializers run after the base constructor
    void initFieldsGDExternalLayout() {
    
    this.initialInstanceList = BasicArrayListD();
    
    }
    

    GDExternalLayout(JSONObject jsonObject) {
        this.initFieldsGDExternalLayout();
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        final JSONArray initialInstancesJSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES);
        final int size = initialInstancesJSONArray.length();
        late JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index);
            this.initialInstanceList.add(GDInitialInstance(nextJSONObject));
        }
        this.associatedLayout = jsonObject.getString(gdProjectStrings.ASSOCIATED_LAYOUT);
    }
}

