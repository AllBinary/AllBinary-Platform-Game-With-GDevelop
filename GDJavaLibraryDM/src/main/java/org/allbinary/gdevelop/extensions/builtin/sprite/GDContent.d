/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_sprite_GDContent;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONObject;

class GDContent : JObjectBase
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONObject = org_json_JSONObject.JSONObject;
    string tilemapJsonFile; alias tilemapJsonFile_jfield = tilemapJsonFile;
    string tilesetJsonFile; alias tilesetJsonFile_jfield = tilesetJsonFile;
    string tilemapAtlasImage; alias tilemapAtlasImage_jfield = tilemapAtlasImage;
    string displayMode; alias displayMode_jfield = displayMode;
    int layerIndex; alias layerIndex_jfield = layerIndex;
    int levelIndex; alias levelIndex_jfield = levelIndex;
    Number animationSpeedScale; alias animationSpeedScale_jfield = animationSpeedScale;
    Number animationFps; alias animationFps_jfield = animationFps;
    BasicArrayList directionList; alias directionList_jfield = directionList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDContent()
{
    this.directionList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDContent();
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
        this.animationSpeedScale = Double.valueOf(jsonObject.getDouble(projectStrings.ANIMATION_SPEED_SCALE));
        this.animationFps = Double.valueOf(jsonObject.getDouble(projectStrings.ANIMATION_FPS));
    }
}

