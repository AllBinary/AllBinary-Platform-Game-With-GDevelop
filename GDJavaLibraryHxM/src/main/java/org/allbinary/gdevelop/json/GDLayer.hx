/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDLayer {
    public final name : String;
    public final isVisible : Bool;
    public final isLightingLayer : Bool;
    public final followBaseLayerCamera : Bool;
    public final ambientLightBasicColor : BasicColor;
    public final cameraList : BasicArrayList = new BasicArrayListD();
    public final effectsList : BasicArrayList = new BasicArrayListD();
    public function new(jsonObject : JSONObject) {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        var name : String = null;
        if (jsonObject.has(gdProjectStrings.NAME)) {
            name = jsonObject.getString(gdProjectStrings.NAME);
        } else {
            name = jre.lang.Integer.toHexString(jre.lang.JavaObject.hashCode(this));
        }
        this.name = name;
        var isVisible : Bool = false;
        if (jsonObject.has(gdProjectStrings.VISIBILITY)) {
            isVisible = jsonObject.getBoolean(gdProjectStrings.VISIBILITY);
        } else {
            isVisible = false;
        }
        this.isVisible = isVisible;
        var isLightingLayer : Bool = false;
        if (jsonObject.has(gdProjectStrings.IS_LIGHTING_LAYER)) {
            isLightingLayer = jsonObject.getBoolean(gdProjectStrings.IS_LIGHTING_LAYER);
        } else {
            isLightingLayer = false;
        }
        this.isLightingLayer = isLightingLayer;
        var followBaseLayerCamera : Bool = false;
        if (jsonObject.has(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)) {
            followBaseLayerCamera = jsonObject.getBoolean(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA);
        } else {
            followBaseLayerCamera = false;
        }
        this.followBaseLayerCamera = followBaseLayerCamera;
        var ambientLightBasicColor : BasicColor = null;
        if (jsonObject.has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R)) {
            ambientLightBasicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), this.name);
        } else {
            ambientLightBasicColor = BasicColorFactory.getInstance().BLACK;
        }
        this.ambientLightBasicColor = ambientLightBasicColor;
        if (jsonObject.has(gdProjectStrings.CAMERAS)) {
            final camerasJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.CAMERAS);
            var size : Int = camerasJSONArray.length();
            var nextJSONObject : JSONObject = null;
            for (index in 0...size) {
                nextJSONObject = camerasJSONArray.getJSONObject(index);
                this.cameraList.add(new GDLayer(nextJSONObject));
            }
        }
    }

}

