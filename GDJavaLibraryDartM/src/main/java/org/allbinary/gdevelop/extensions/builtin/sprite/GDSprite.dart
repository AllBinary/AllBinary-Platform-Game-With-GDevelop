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
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/sprite/GDPoint.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/sprite/GDPolygon2d.dart';

class GDSprite {
    bool hasCustomCollisionMask = false;
    late String imageAsString;
    late BasicArrayList pointList;
    late GDPoint originPoint;
    late GDPoint centerPoint;
    late BasicArrayList polygon2dList;

    // Java field initializers run after the base constructor
    void initFieldsGDSprite() {
    
    
    this.pointList = BasicArrayListD();
    
    
    this.polygon2dList = BasicArrayListD();
    }
    

    GDSprite(JSONObject jsonObject) {
        this.initFieldsGDSprite();
        final GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.hasCustomCollisionMask = jsonObject.getBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK);
        this.imageAsString = jsonObject.getString(projectStrings.IMAGE);
        final JSONArray jsonArray = jsonObject.getJSONArray(projectStrings.POINTS);
        final int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.pointList.add(GDPoint(jsonArray.getJSONObject(index)));
        }
        this.originPoint = GDPoint(jsonObject.getJSONObject(projectStrings.ORIGIN_POINTS));
        this.centerPoint = GDPoint(jsonObject.getJSONObject(projectStrings.CENTER_POINTS));
        final JSONArray polygon2dJSONArray = jsonObject.getJSONArray(projectStrings.CUSTOM_COLLISION_MASK);
        final int size2 = polygon2dJSONArray.length();
        for (int index = 0; index < size2; index++) {
            this.polygon2dList.add(GDPolygon2d(polygon2dJSONArray.getJSONArray(index)));
        }
    }
}

