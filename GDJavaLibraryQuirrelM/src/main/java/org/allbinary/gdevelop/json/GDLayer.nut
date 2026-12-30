/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDLayer <- class(::JObject) {
    static jclassname = "GDLayer";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    name = null;
    isVisible = false;
    isLightingLayer = false;
    followBaseLayerCamera = false;
    ambientLightBasicColor = null;
    cameraList = null;
    effectsList = null;

    function initFields_GDLayer() {
        ;
        ;
        ;
        ;
        ;
        this.cameraList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.effectsList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDLayer_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDLayer();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        local name = null;
        if (jsonObject.has_1(gdProjectStrings.NAME)) {
            name = jsonObject.getString_1(gdProjectStrings.NAME);
        } else {
            name = ::Integer.toHexString_1(this.hashCode_0());
        }
        this.name = name;
        local isVisible = false;
        if (jsonObject.has_1(gdProjectStrings.VISIBILITY)) {
            isVisible = jsonObject.getBoolean_1(gdProjectStrings.VISIBILITY);
        } else {
            isVisible = false;
        }
        this.isVisible = isVisible;
        local isLightingLayer = false;
        if (jsonObject.has_1(gdProjectStrings.IS_LIGHTING_LAYER)) {
            isLightingLayer = jsonObject.getBoolean_1(gdProjectStrings.IS_LIGHTING_LAYER);
        } else {
            isLightingLayer = false;
        }
        this.isLightingLayer = isLightingLayer;
        local followBaseLayerCamera = false;
        if (jsonObject.has_1(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)) {
            followBaseLayerCamera = jsonObject.getBoolean_1(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA);
        } else {
            followBaseLayerCamera = false;
        }
        this.followBaseLayerCamera = followBaseLayerCamera;
        local ambientLightBasicColor = null;
        if (jsonObject.has_1(gdProjectStrings.AMBIENT_LIGHT_COLOR_R)) {
            ambientLightBasicColor = ::BasicColorFactory.getInstance_0().createInstanceARGB_5(::BasicColorUtil.getInstance_0().ALPHA, jsonObject.getInt_1(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.getInt_1(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.getInt_1(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), this.name);
        } else {
            ambientLightBasicColor = ::BasicColorFactory.getInstance_0().BLACK;
        }
        this.ambientLightBasicColor = ambientLightBasicColor;
        if (jsonObject.has_1(gdProjectStrings.CAMERAS)) {
            local camerasJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.CAMERAS);
            local size = ::jcall(camerasJSONArray, "length_0");
            local nextJSONObject = null;
            for (local index = 0; (index < size); index++) {
                nextJSONObject = camerasJSONArray.getJSONObject_1(index);
                this.cameraList.add_1(::GDLayer().jinit_GDLayer_1(nextJSONObject));
            }
        }
        return this;
    }
}


