/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.sprite;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONObject;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDContent {
    public final String tilemapJsonFile;

    public final String tilesetJsonFile;

    public final String tilemapAtlasImage;

    public final String displayMode;

    public final int layerIndex;

    public final int levelIndex;

    public final Number animationSpeedScale;

    public final Number animationFps;

    public final BasicArrayList directionList = new BasicArrayListD();

    public GDContent(final JSONObject jsonObject) {
        final GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.@tilemapJsonFile = jsonObject.getString(projectStrings.@TILEMAP_JSON_FILE);
        this.@tilesetJsonFile = jsonObject.getString(projectStrings.@TILESET_JSON_FILE);
        this.@tilemapAtlasImage = jsonObject.getString(projectStrings.@TILEMAP_ATLAS_IMAGE);
        this.@displayMode = jsonObject.getString(projectStrings.@DISPLAY_MODE);
        this.@layerIndex = jsonObject.getInt(projectStrings.@LAYER_INDEX);
        int levelIndex = 0;
        if (jsonObject.has(projectStrings.@LEVEL_INDEX)) {
            levelIndex = jsonObject.getInt(projectStrings.@LEVEL_INDEX);
        }
        this.@levelIndex = levelIndex;
        this.@animationSpeedScale = Double.valueOf(jsonObject.getDouble(projectStrings.@ANIMATION_SPEED_SCALE));
        this.@animationFps = Double.valueOf(jsonObject.getDouble(projectStrings.@ANIMATION_FPS));
    }

}


