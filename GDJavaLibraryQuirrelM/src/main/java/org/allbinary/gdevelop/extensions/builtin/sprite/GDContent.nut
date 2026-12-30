/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

::GDContent <- class(::JObject) {
    static jclassname = "GDContent";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.sprite";
    static jinterfaces = " ";
    tilemapJsonFile = null;
    tilesetJsonFile = null;
    tilemapAtlasImage = null;
    displayMode = null;
    layerIndex = 0;
    levelIndex = 0;
    animationSpeedScale = null;
    animationFps = null;
    directionList = null;

    function initFields_GDContent() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.directionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDContent_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDContent();
        local projectStrings = ::GDProjectStrings.getInstance_0();
        this.tilemapJsonFile = jsonObject.getString_1(projectStrings.TILEMAP_JSON_FILE);
        this.tilesetJsonFile = jsonObject.getString_1(projectStrings.TILESET_JSON_FILE);
        this.tilemapAtlasImage = jsonObject.getString_1(projectStrings.TILEMAP_ATLAS_IMAGE);
        this.displayMode = jsonObject.getString_1(projectStrings.DISPLAY_MODE);
        this.layerIndex = jsonObject.getInt_1(projectStrings.LAYER_INDEX);
        local levelIndex = 0;
        if (jsonObject.has_1(projectStrings.LEVEL_INDEX)) {
            levelIndex = jsonObject.getInt_1(projectStrings.LEVEL_INDEX);
        }
        this.levelIndex = levelIndex;
        this.animationSpeedScale = ::Double.valueOf_1(jsonObject.getDouble_1(projectStrings.ANIMATION_SPEED_SCALE));
        this.animationFps = ::Double.valueOf_1(jsonObject.getDouble_1(projectStrings.ANIMATION_FPS));
        return this;
    }
}


