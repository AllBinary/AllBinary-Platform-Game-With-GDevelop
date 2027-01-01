/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.graphics.color.BasicColorUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDLayer(param_jsonObject : JSONObject) {

    var name : String = scala.compiletime.uninitialized

    var isVisible : Boolean = scala.compiletime.uninitialized

    var isLightingLayer : Boolean = scala.compiletime.uninitialized

    var followBaseLayerCamera : Boolean = scala.compiletime.uninitialized

    var ambientLightBasicColor : BasicColor = scala.compiletime.uninitialized

    val cameraList : BasicArrayList = new BasicArrayListD()

    val effectsList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        var name : String = null
        if (jsonObject.has(gdProjectStrings.NAME)) {
            name = jsonObject.getString(gdProjectStrings.NAME)
        } else {
            name = Integer.toHexString(this.hashCode())
        }
        this.name = name
        var isVisible : Boolean = false
        if (jsonObject.has(gdProjectStrings.VISIBILITY)) {
            isVisible = jsonObject.getBoolean(gdProjectStrings.VISIBILITY)
        } else {
            isVisible = false
        }
        this.isVisible = isVisible
        var isLightingLayer : Boolean = false
        if (jsonObject.has(gdProjectStrings.IS_LIGHTING_LAYER)) {
            isLightingLayer = jsonObject.getBoolean(gdProjectStrings.IS_LIGHTING_LAYER)
        } else {
            isLightingLayer = false
        }
        this.isLightingLayer = isLightingLayer
        var followBaseLayerCamera : Boolean = false
        if (jsonObject.has(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)) {
            followBaseLayerCamera = jsonObject.getBoolean(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
        } else {
            followBaseLayerCamera = false
        }
        this.followBaseLayerCamera = followBaseLayerCamera
        var ambientLightBasicColor : BasicColor = null
        if (jsonObject.has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R)) {
            ambientLightBasicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), this.name)
        } else {
            ambientLightBasicColor = BasicColorFactory.getInstance().BLACK
        }
        this.ambientLightBasicColor = ambientLightBasicColor
        if (jsonObject.has(gdProjectStrings.CAMERAS)) {
            val camerasJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.CAMERAS)
            var size : Int = camerasJSONArray.length()
            var nextJSONObject : JSONObject = null

            {
                var index : Int = 0
                while (index < size) {
                    nextJSONObject = camerasJSONArray.getJSONObject(index)
                    this.cameraList.add(new GDLayer(nextJSONObject))
                    index += 1
                }
            }
        }
    }

}

object GDLayer {
}


