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
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';

class GDResourceFolder {
    static const String RESOURCES = "Resources: ";
    late LogUtil logUtil;
    late String name;
    late BasicArrayList resourceList;

    // Java field initializers run after the base constructor
    void initFieldsGDResourceFolder() {
    this.logUtil = LogUtil.getInstance();
    
    this.resourceList = BasicArrayListD();
    }
    

    GDResourceFolder(JSONObject jsonObject) {
        this.initFieldsGDResourceFolder();
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        final JSONArray jsonArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES);
        final int size = jsonArray.length();
        late JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            nextJSONObject = jsonArray.getJSONObject(index);
            this.resourceList.add(nextJSONObject.getString(gdProjectStrings.NAME));
        }
        final CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(jstr(GDResourceFolder.RESOURCES) + jstr(this.resourceList.size()), this, commonStrings.CONSTRUCTOR);
    }
}

