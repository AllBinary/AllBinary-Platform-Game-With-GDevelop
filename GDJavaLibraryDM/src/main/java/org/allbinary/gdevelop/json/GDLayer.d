/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDLayer;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;

class GDLayer : JObjectBase
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    string name; alias name_jfield = name;
    bool isVisible; alias isVisible_jfield = isVisible;
    bool isLightingLayer; alias isLightingLayer_jfield = isLightingLayer;
    bool followBaseLayerCamera; alias followBaseLayerCamera_jfield = followBaseLayerCamera;
    BasicColor ambientLightBasicColor; alias ambientLightBasicColor_jfield = ambientLightBasicColor;
    BasicArrayList cameraList; alias cameraList_jfield = cameraList;
    BasicArrayList effectsList; alias effectsList_jfield = effectsList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDLayer()
{
    this.cameraList = new BasicArrayListD();
    this.effectsList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDLayer();
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        string name;
        if (jsonObject.has(gdProjectStrings.NAME)) {
            name = jsonObject.getString(gdProjectStrings.NAME);
        } else {
            name = Integer.toHexString(this.hashCode());
        }
        this.name = name;
        bool isVisible;
        if (jsonObject.has(gdProjectStrings.VISIBILITY)) {
            isVisible = jsonObject.getBoolean(gdProjectStrings.VISIBILITY);
        } else {
            isVisible = false;
        }
        this.isVisible = isVisible;
        bool isLightingLayer;
        if (jsonObject.has(gdProjectStrings.IS_LIGHTING_LAYER)) {
            isLightingLayer = jsonObject.getBoolean(gdProjectStrings.IS_LIGHTING_LAYER);
        } else {
            isLightingLayer = false;
        }
        this.isLightingLayer = isLightingLayer;
        bool followBaseLayerCamera;
        if (jsonObject.has(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)) {
            followBaseLayerCamera = jsonObject.getBoolean(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA);
        } else {
            followBaseLayerCamera = false;
        }
        this.followBaseLayerCamera = followBaseLayerCamera;
        BasicColor ambientLightBasicColor;
        if (jsonObject.has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R)) {
            ambientLightBasicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), this.name);
        } else {
            ambientLightBasicColor = BasicColorFactory.getInstance().BLACK;
        }
        this.ambientLightBasicColor = ambientLightBasicColor;
        if (jsonObject.has(gdProjectStrings.CAMERAS)) {
            JSONArray camerasJSONArray = jsonObject.getJSONArray(gdProjectStrings.CAMERAS);
            int size = camerasJSONArray.length();
            JSONObject nextJSONObject;
            for (int index = 0; index < size; index++) {
                nextJSONObject = camerasJSONArray.getJSONObject(index);
                this.cameraList.add(new GDLayer(nextJSONObject));
            }
        }
    }
}

