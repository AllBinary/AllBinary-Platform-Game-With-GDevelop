/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using BasicColorUtil = org.allbinary.graphics.color.BasicColorUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json;

public class GDLayer
{
    public readonly string name;
    public readonly bool isVisible;
    public readonly bool isLightingLayer;
    public readonly bool followBaseLayerCamera;
    public readonly BasicColor ambientLightBasicColor;
    public readonly BasicArrayList cameraList = new BasicArrayListD();
    public readonly BasicArrayList effectsList = new BasicArrayListD();
    public GDLayer(JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        string name = null;
        if (jsonObject.has(gdProjectStrings.NAME)) {
            name = jsonObject.getString(gdProjectStrings.NAME);
        } else {
            name = Convert.ToString((int) (this.GetHashCode()), 16);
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
        BasicColor ambientLightBasicColor = null;
        if (jsonObject.has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R)) {
            ambientLightBasicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), this.name);
        } else {
            ambientLightBasicColor = BasicColorFactory.getInstance().BLACK;
        }
        this.ambientLightBasicColor = ambientLightBasicColor;
        if (jsonObject.has(gdProjectStrings.CAMERAS)) {
            JSONArray camerasJSONArray = jsonObject.getJSONArray(gdProjectStrings.CAMERAS);
            int size = camerasJSONArray.length();
            JSONObject nextJSONObject = null;
            for (int index = 0; index < size; index++) {
                nextJSONObject = camerasJSONArray.getJSONObject(index);
                this.cameraList.add(new GDLayer(nextJSONObject));
            }
        }
    }

}

