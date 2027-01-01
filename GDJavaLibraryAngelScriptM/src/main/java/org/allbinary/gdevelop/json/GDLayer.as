/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDLayer : JObjectBase
{
    string name;
    bool isVisible;
    bool isLightingLayer;
    bool followBaseLayerCamera;
    BasicColor@ ambientLightBasicColor;
    BasicArrayList@ cameraList;
    BasicArrayList@ effectsList;

    // Java field initializers run after the super constructor
    void jfields_GDLayer()
    {
    
    
    
    
    
    @this.cameraList = BasicArrayListD().jinit_BasicArrayListD();
    @this.effectsList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDLayer@ jinit_GDLayer(JSONObject@ jsonObject)
    {
        this.jfields_GDLayer();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        string name = "";
        if (jsonObject.has(gdProjectStrings.NAME)) {
            name = jsonObject.getString(gdProjectStrings.NAME);
        } else {
            name = Integer::toHexString(this.hashCode());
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
        BasicColor@ ambientLightBasicColor;
        if (jsonObject.has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R)) {
            auto jo1 = jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R); auto jo2 = jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G); auto jo3 = jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B); @ambientLightBasicColor = BasicColorFactory::getInstance().createInstanceARGB(BasicColorUtil::getInstance().ALPHA, jo1, jo2, jo3, this.name);
        } else {
            @ambientLightBasicColor = BasicColorFactory::getInstance().BLACK;
        }
        @this.ambientLightBasicColor = ambientLightBasicColor;
        if (jsonObject.has(gdProjectStrings.CAMERAS)) {
            JSONArray@ camerasJSONArray = jsonObject.getJSONArray(gdProjectStrings.CAMERAS);
            int size = camerasJSONArray.length();
            JSONObject@ nextJSONObject;
            for (int index = 0; index < size; index++) {
                @nextJSONObject = camerasJSONArray.getJSONObject(index);
                this.cameraList.add(GDLayer().jinit_GDLayer(nextJSONObject));
            }
        }
        return this;
    }
}

