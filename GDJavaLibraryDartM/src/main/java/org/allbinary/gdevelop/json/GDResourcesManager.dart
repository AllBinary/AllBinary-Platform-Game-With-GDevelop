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
import 'package:allbinary/org/allbinary/gdevelop/json/resource/GDResourceFactory.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';

class GDResourcesManager {
    static final GDResourcesManager NULL_GDRESOURCEMANAGER = GDResourcesManager(JSONObject.NULL_JSONOBJECT);
    late LogUtil logUtil;
    dynamic RESOURCES;
    late BasicArrayList resourceList;

    // Java field initializers run after the base constructor
    void initFieldsGDResourcesManager() {
    this.logUtil = LogUtil.getInstance();
    this.RESOURCES = "GDResources: ";
    this.resourceList = BasicArrayListD();
    }
    

    GDResourcesManager(JSONObject jsonObject) {
        this.initFieldsGDResourcesManager();
        if (jsame(jsonObject, JSONObject.NULL_JSONOBJECT)) {
        } else {
            final CommonStrings commonStrings = CommonStrings.getInstance();
            final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
            final GDResourceFactory resourceFactory = GDResourceFactory.getInstance();
            final JSONArray conditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES);
            int size = conditionJSONArray.length();
            late JSONObject nextJSONObject;
            for (int index = 0; index < size; index++) {
                nextJSONObject = conditionJSONArray.getJSONObject(index);
                this.resourceList.add(resourceFactory.create(nextJSONObject));
            }
            this.logUtil.putF(jstr(this.RESOURCES) + jstr(this.resourceList.size()), this, commonStrings.CONSTRUCTOR);
        }
    }
}

