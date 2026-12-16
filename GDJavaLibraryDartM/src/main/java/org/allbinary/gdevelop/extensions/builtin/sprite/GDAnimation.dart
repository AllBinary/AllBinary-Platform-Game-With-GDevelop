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
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/sprite/GDDirection.dart';

class GDAnimation {
    dynamic name;
    bool useMultipleDirections = false;
    late BasicArrayList directionList;

    // Java field initializers run after the base constructor
    void initFieldsGDAnimation() {
    
    
    this.directionList = BasicArrayListD();
    }
    

    GDAnimation(JSONObject jsonObject) {
        this.initFieldsGDAnimation();
        final GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(projectStrings.NAME);
        this.useMultipleDirections = jsonObject.getBoolean(projectStrings.USE_MULTIPLE_DIRECTIONS);
        final JSONArray jsonArray = jsonObject.getJSONArray(projectStrings.DIRECTIONS);
        final int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.directionList.add(GDDirection(jsonArray.getJSONObject(index)));
        }
    }
}

