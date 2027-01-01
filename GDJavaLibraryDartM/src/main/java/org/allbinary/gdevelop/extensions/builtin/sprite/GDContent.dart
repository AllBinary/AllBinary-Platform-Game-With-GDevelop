/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.extensions.builtin.sprite

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONObject.dart';

class GDContent {
    late String tilemapJsonFile;
    late String tilesetJsonFile;
    late String tilemapAtlasImage;
    late String displayMode;
    int layerIndex = 0;
    int levelIndex = 0;
    late num animationSpeedScale;
    late num animationFps;
    late BasicArrayList directionList;

    // Java field initializers run after the base constructor
    void initFieldsGDContent() {
    
    
    
    
    
    
    
    
    this.directionList = BasicArrayListD();
    }
    

    GDContent(JSONObject jsonObject) {
        this.initFieldsGDContent();
        final GDProjectStrings projectStrings = GDProjectStrings.getInstance();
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
        this.animationSpeedScale = jsonObject.getDouble(projectStrings.ANIMATION_SPEED_SCALE);
        this.animationFps = jsonObject.getDouble(projectStrings.ANIMATION_FPS);
    }
}

