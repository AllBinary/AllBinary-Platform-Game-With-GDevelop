/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.json.event.builtin

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/GDEvent.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/json/JSONObject.dart';

class GDCommentEvent extends GDEvent {
    int r = 0;
    int g = 0;
    int b = 0;
    int textR = 0;
    int textG = 0;
    int textB = 0;
    late String comment1;
    late String comment2;

    // Java field initializers run after the base constructor
    void initFieldsGDCommentEvent() {
    
    
    
    
    
    
    
    
    }
    

    GDCommentEvent(String type, JSONObject jsonObject) : super(type, jsonObject) {
        this.initFieldsGDCommentEvent();
        
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        final JSONObject colorJSONObject = jsonObject.getJSONObject(gdProjectStrings.COLOR);
        this.r = colorJSONObject.getInt(gdProjectStrings.R);
        this.g = colorJSONObject.getInt(gdProjectStrings.G);
        this.b = colorJSONObject.getInt(gdProjectStrings.B);
        this.textR = colorJSONObject.getInt(gdProjectStrings.TEXT_R);
        this.textG = colorJSONObject.getInt(gdProjectStrings.TEXT_G);
        this.textB = colorJSONObject.getInt(gdProjectStrings.TEXT_B);
        this.comment1 = jsonObject.getString(gdProjectStrings.COMMENT);
        if (jsonObject.has(gdProjectStrings.COMMENT2)) {
            this.comment2 = jsonObject.getString(gdProjectStrings.COMMENT2);
        } else {
            this.comment2 = StringUtil.getInstance().NULL_STRING;
        }
    }
}

