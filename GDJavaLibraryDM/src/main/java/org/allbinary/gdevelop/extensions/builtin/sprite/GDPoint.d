/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_sprite_GDPoint;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_json_JSONObject;

class GDPoint : JObjectBase
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias JSONObject = org_json_JSONObject.JSONObject;
    LogUtil logUtil;
    string name;
    bool automatic;
    int x;
    int y;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPoint()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDPoint();
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(projectStrings.NAME);
        bool automatic = false;
        if (jsonObject.has(projectStrings.AUTOMATIC)) {
            automatic = jsonObject.getBoolean(projectStrings.AUTOMATIC);
        }
        this.automatic = automatic;
        this.x = jsonObject.getInt(projectStrings.X);
        this.y = jsonObject.getInt(projectStrings.Y);
    }
}

