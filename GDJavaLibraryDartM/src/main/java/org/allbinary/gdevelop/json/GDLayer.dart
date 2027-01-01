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
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';

class GDLayer {
    late String name;
    bool isVisible = false;
    bool isLightingLayer = false;
    bool followBaseLayerCamera = false;
    late BasicColor ambientLightBasicColor;
    late BasicArrayList cameraList;
    late BasicArrayList effectsList;

    // Java field initializers run after the base constructor
    void initFieldsGDLayer() {
    
    
    
    
    
    this.cameraList = BasicArrayListD();
    this.effectsList = BasicArrayListD();
    }
    

    GDLayer(JSONObject jsonObject) {
        this.initFieldsGDLayer();
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        late String name;
        if (jsonObject.has(gdProjectStrings.NAME)) {
            name = jsonObject.getString(gdProjectStrings.NAME);
        } else {
            name = Integer.toHexString(this.hashCode);
        }
        this.name = name;
        bool isVisible = false;
        if (jsonObject.has(gdProjectStrings.VISIBILITY)) {
            isVisible = jsonObject.getBoolean(gdProjectStrings.VISIBILITY);
        } else {
            isVisible = false;
        }
        this.isVisible = isVisible;
        bool isLightingLayer = false;
        if (jsonObject.has(gdProjectStrings.IS_LIGHTING_LAYER)) {
            isLightingLayer = jsonObject.getBoolean(gdProjectStrings.IS_LIGHTING_LAYER);
        } else {
            isLightingLayer = false;
        }
        this.isLightingLayer = isLightingLayer;
        bool followBaseLayerCamera = false;
        if (jsonObject.has(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)) {
            followBaseLayerCamera = jsonObject.getBoolean(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA);
        } else {
            followBaseLayerCamera = false;
        }
        this.followBaseLayerCamera = followBaseLayerCamera;
        late BasicColor ambientLightBasicColor;
        if (jsonObject.has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R)) {
            ambientLightBasicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), this.name);
        } else {
            ambientLightBasicColor = BasicColorFactory.getInstance().BLACK;
        }
        this.ambientLightBasicColor = ambientLightBasicColor;
        if (jsonObject.has(gdProjectStrings.CAMERAS)) {
            final JSONArray camerasJSONArray = jsonObject.getJSONArray(gdProjectStrings.CAMERAS);
            int size = camerasJSONArray.length();
            late JSONObject nextJSONObject;
            for (int index = 0; index < size; index++) {
                nextJSONObject = camerasJSONArray.getJSONObject(index);
                this.cameraList.add(GDLayer(nextJSONObject));
            }
        }
    }
}

