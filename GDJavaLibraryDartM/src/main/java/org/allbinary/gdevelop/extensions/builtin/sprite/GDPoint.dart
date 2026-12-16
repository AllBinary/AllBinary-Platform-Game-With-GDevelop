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
import 'package:allbinary/org/json/JSONObject.dart';

class GDPoint {
    late LogUtil logUtil;
    dynamic name;
    bool automatic = false;
    int x = 0;
    int y = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDPoint() {
    this.logUtil = LogUtil.getInstance();
    
    
    
    
    }
    

    GDPoint(JSONObject jsonObject) {
        this.initFieldsGDPoint();
        final GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(projectStrings.NAME);
        bool automatic = false;
        if (jsonObject.has(projectStrings.AUTOMATIC)) {
            automatic = jsonObject.getBoolean(projectStrings.AUTOMATIC);
        }
        this.automatic = automatic;
        this.x = jsonObject.getInt(projectStrings.X);
        this.y = jsonObject.getInt(projectStrings.Y);
    }
}

