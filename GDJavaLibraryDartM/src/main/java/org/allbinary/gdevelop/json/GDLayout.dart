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
import 'package:allbinary/org/allbinary/gdevelop/json/event/GDEvent.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/event/builtin/GDEventFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDObjectFactory.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDInitialInstance.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDVariable.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDLayer.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDBehavior.dart';

class GDLayout {
    late LogUtil logUtil;
    dynamic name;
    late BasicColor basicColor;
    late String title;
    bool standardSortMethod = false;
    bool stopSoundsOnStartup = false;
    bool disableInputWhenNotFocused = false;
    late BasicArrayList objectList;
    late BasicArrayList initialInstanceList;
    late BasicArrayList layerList;
    late BasicArrayList variableList;
    late BasicArrayList behaviorContentList;
    late BasicArrayList eventList;

    // Java field initializers run after the base constructor
    void initFieldsGDLayout() {
    this.logUtil = LogUtil.getInstance();
    
    
    
    
    
    
    this.objectList = BasicArrayListD();
    this.initialInstanceList = BasicArrayListD();
    this.layerList = BasicArrayListD();
    this.variableList = BasicArrayListD();
    this.behaviorContentList = BasicArrayListD();
    this.eventList = BasicArrayListD();
    }
    

    GDLayout(JSONObject jsonObject) {
        this.initFieldsGDLayout();
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.basicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.R), jsonObject.getInt(gdProjectStrings.G_V), jsonObject.getInt(gdProjectStrings.B), this.name);
        if (jsonObject.has(gdProjectStrings.TITLE)) {
            this.title = jsonObject.getString(gdProjectStrings.TITLE);
        } else {
            this.title = StringUtil.getInstance().EMPTY_STRING;
        }
        this.standardSortMethod = jsonObject.getBoolean(gdProjectStrings.STANDARD_SORT_METHOD);
        this.stopSoundsOnStartup = jsonObject.getBoolean(gdProjectStrings.STOP_SOUNDS_ON_STARTUP);
        this.disableInputWhenNotFocused = jsonObject.getBoolean(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED);
        final GDObjectFactory objectFactory = GDObjectFactory.getInstance();
        final JSONArray objectJSONArray = jsonObject.getJSONArray(gdProjectStrings.OBJECTS);
        int size = objectJSONArray.length();
        late JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            nextJSONObject = objectJSONArray.getJSONObject(index);
            this.objectList.add(objectFactory.create(nextJSONObject));
        }
        final JSONArray initialInstancesJSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES);
        size = initialInstancesJSONArray.length();
        for (int index = 0; index < size; index++) {
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index);
            this.initialInstanceList.add(GDInitialInstance(nextJSONObject));
        }
        final JSONArray variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.VARIABLES);
        size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.variableList.add(GDVariable(variableJSONArray.getJSONObject(index)));
        }
        final JSONArray layersJSONArray = jsonObject.getJSONArray(gdProjectStrings.LAYERS);
        size = layersJSONArray.length();
        for (int index = 0; index < size; index++) {
            nextJSONObject = layersJSONArray.getJSONObject(index);
            this.layerList.add(GDLayer(nextJSONObject));
        }
        final JSONArray behaviorsJSONArray = jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA);
        size = behaviorsJSONArray.length();
        for (int index = 0; index < size; index++) {
            nextJSONObject = behaviorsJSONArray.getJSONObject(index);
            this.behaviorContentList.add(GDBehavior(nextJSONObject));
        }
        final GDEventFactory eventFactory = GDEventFactory.getInstance();
        final JSONArray eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
        size = eventJSONArray.length();
        late GDEvent event;
        for (int index = 0; index < size; index++) {
            event = eventFactory.create(eventJSONArray.getJSONObject(index));
            if (event != GDEvent.NULL_GDEVENT) {
                this.eventList.add(event);
            } else {
                final CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, JException('Exception', ''));
            }
        }
    }
}

