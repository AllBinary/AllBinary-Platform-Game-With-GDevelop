/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_sprite_GDDirection;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_extensions_builtin_sprite_GDSprite;

class GDDirection : JObjectBase
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDSprite = org_allbinary_gdevelop_extensions_builtin_sprite_GDSprite.GDSprite;
    LogUtil logUtil;
    bool looping;
    int timeBetweenFrames;
    BasicArrayList spriteList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDDirection()
{
    this.logUtil = LogUtil.getInstance();
    this.spriteList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDDirection();
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.looping = jsonObject.getBoolean(projectStrings.LOOPING);
        this.timeBetweenFrames = jsonObject.getInt(projectStrings.TIME_BETWEEN_FRAMES);
        JSONArray jsonArray = jsonObject.getJSONArray(projectStrings.SPRITES);
        int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.spriteList.add(new GDSprite(jsonArray.getJSONObject(index)));
        }
    }
}

