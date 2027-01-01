/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDProjectStrings = org.allbinary.gdevelop.json.GDProjectStrings;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.extensions.builtin.sprite;

public class GDContent
{
    public readonly string tilemapJsonFile;
    public readonly string tilesetJsonFile;
    public readonly string tilemapAtlasImage;
    public readonly string displayMode;
    public readonly int layerIndex;
    public readonly int levelIndex;
    public readonly object animationSpeedScale;
    public readonly object animationFps;
    public readonly BasicArrayList directionList = new BasicArrayListD();
    public GDContent(JSONObject jsonObject)
    {
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.tilemapJsonFile = jsonObject.getString(projectStrings.TILEMAP_JSON_FILE);
        this.tilesetJsonFile = jsonObject.getString(projectStrings.TILESET_JSON_FILE);
        this.tilemapAtlasImage = jsonObject.getString(projectStrings.TILEMAP_ATLAS_IMAGE);
        this.displayMode = jsonObject.getString(projectStrings.DISPLAY_MODE);
        this.layerIndex = jsonObject.getInt(projectStrings.LAYER_INDEX);
        int levelIndex = 0;
        if (jsonObject.has(projectStrings.LEVEL_INDEX)) {
            levelIndex = jsonObject.getInt(projectStrings.LEVEL_INDEX);
        }
        this.levelIndex = levelIndex;
        this.animationSpeedScale = JavaOps.doubleValueOf(jsonObject.getDouble(projectStrings.ANIMATION_SPEED_SCALE));
        this.animationFps = JavaOps.doubleValueOf(jsonObject.getDouble(projectStrings.ANIMATION_FPS));
    }

}

