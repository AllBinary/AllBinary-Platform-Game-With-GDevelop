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
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/sprite/GDSprite.dart';

class GDDirection {
    late LogUtil logUtil;
    bool looping = false;
    int timeBetweenFrames = 0;
    late BasicArrayList spriteList;

    // Java field initializers run after the base constructor
    void initFieldsGDDirection() {
    this.logUtil = LogUtil.getInstance();
    
    
    this.spriteList = BasicArrayListD();
    }
    

    GDDirection(JSONObject jsonObject) {
        this.initFieldsGDDirection();
        final GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.looping = jsonObject.getBoolean(projectStrings.LOOPING);
        this.timeBetweenFrames = jsonObject.getInt(projectStrings.TIME_BETWEEN_FRAMES);
        final JSONArray jsonArray = jsonObject.getJSONArray(projectStrings.SPRITES);
        final int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.spriteList.add(GDSprite(jsonArray.getJSONObject(index)));
        }
    }
}

