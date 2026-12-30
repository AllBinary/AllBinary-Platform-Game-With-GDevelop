/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.sprite;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONObject;

class GDContent {
    public final tilemapJsonFile : String;
    public final tilesetJsonFile : String;
    public final tilemapAtlasImage : String;
    public final displayMode : String;
    public final layerIndex : Int;
    public final levelIndex : Int;
    public final animationSpeedScale : Dynamic;
    public final animationFps : Dynamic;
    public final directionList : BasicArrayList = new BasicArrayListD();
    public function new(jsonObject : JSONObject) {
        final projectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.tilemapJsonFile = jsonObject.getString(projectStrings.TILEMAP_JSON_FILE);
        this.tilesetJsonFile = jsonObject.getString(projectStrings.TILESET_JSON_FILE);
        this.tilemapAtlasImage = jsonObject.getString(projectStrings.TILEMAP_ATLAS_IMAGE);
        this.displayMode = jsonObject.getString(projectStrings.DISPLAY_MODE);
        this.layerIndex = jsonObject.getInt(projectStrings.LAYER_INDEX);
        var levelIndex : Int = 0;
        if (jsonObject.has(projectStrings.LEVEL_INDEX)) {
            levelIndex = jsonObject.getInt(projectStrings.LEVEL_INDEX);
        }
        this.levelIndex = levelIndex;
        this.animationSpeedScale = jre.lang.Double.valueOf(jsonObject.getDouble(projectStrings.ANIMATION_SPEED_SCALE));
        this.animationFps = jre.lang.Double.valueOf(jsonObject.getDouble(projectStrings.ANIMATION_FPS));
    }

}

