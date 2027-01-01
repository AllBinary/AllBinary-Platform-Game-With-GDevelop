/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

class GDContent : JObjectBase
{
    string tilemapJsonFile;
    string tilesetJsonFile;
    string tilemapAtlasImage;
    string displayMode;
    int layerIndex;
    int levelIndex;
    Number@ animationSpeedScale;
    Number@ animationFps;
    BasicArrayList@ directionList;

    // Java field initializers run after the super constructor
    void jfields_GDContent()
    {
    
    
    
    
    
    
    
    
    @this.directionList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDContent@ jinit_GDContent(JSONObject@ jsonObject)
    {
        this.jfields_GDContent();
        GDProjectStrings@ projectStrings = GDProjectStrings::getInstance();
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
        @this.animationSpeedScale = Double::valueOf(jsonObject.getDouble(projectStrings.ANIMATION_SPEED_SCALE));
        @this.animationFps = Double::valueOf(jsonObject.getDouble(projectStrings.ANIMATION_FPS));
        return this;
    }
}

