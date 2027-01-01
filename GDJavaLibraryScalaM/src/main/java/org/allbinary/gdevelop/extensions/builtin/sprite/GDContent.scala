/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.sprite

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDContent(param_jsonObject : JSONObject) {

    var tilemapJsonFile : String = scala.compiletime.uninitialized

    var tilesetJsonFile : String = scala.compiletime.uninitialized

    var tilemapAtlasImage : String = scala.compiletime.uninitialized

    var displayMode : String = scala.compiletime.uninitialized

    var layerIndex : Int = scala.compiletime.uninitialized

    var levelIndex : Int = scala.compiletime.uninitialized

    var animationSpeedScale : Number = scala.compiletime.uninitialized

    var animationFps : Number = scala.compiletime.uninitialized

    val directionList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.tilemapJsonFile = jsonObject.getString(projectStrings.TILEMAP_JSON_FILE)
        this.tilesetJsonFile = jsonObject.getString(projectStrings.TILESET_JSON_FILE)
        this.tilemapAtlasImage = jsonObject.getString(projectStrings.TILEMAP_ATLAS_IMAGE)
        this.displayMode = jsonObject.getString(projectStrings.DISPLAY_MODE)
        this.layerIndex = jsonObject.getInt(projectStrings.LAYER_INDEX)
        var levelIndex : Int = 0
        if (jsonObject.has(projectStrings.LEVEL_INDEX)) {
            levelIndex = jsonObject.getInt(projectStrings.LEVEL_INDEX)
        }
        this.levelIndex = levelIndex
        this.animationSpeedScale = _root_.java.lang.Double.valueOf(jsonObject.getDouble(projectStrings.ANIMATION_SPEED_SCALE))
        this.animationFps = _root_.java.lang.Double.valueOf(jsonObject.getDouble(projectStrings.ANIMATION_FPS))
    }

}

object GDContent {
}


