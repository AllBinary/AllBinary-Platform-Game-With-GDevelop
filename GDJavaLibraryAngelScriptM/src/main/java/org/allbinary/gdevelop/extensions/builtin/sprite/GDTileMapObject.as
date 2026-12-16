/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

class GDTileMapObject : GDObject
{
    GDContent@ content_GDTileMapObject;
    

    GDTileMapObject@ jinit_GDTileMapObject(string type, JSONObject@ jsonObject)
    {
        this.jinit_GDObject(type, jsonObject);
        GDProjectStrings@ projectStrings = GDProjectStrings::getInstance();
        JSONObject@ contentJSONObject = jsonObject.getJSONObject(projectStrings.CONTENT);
        @this.content_GDTileMapObject = GDContent().jinit_GDContent(contentJSONObject);
        return this;
    }
}

