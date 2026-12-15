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
using StringUtil = org.allbinary.logic.@string.StringUtil;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.resource;

public class GDResource
{
    public readonly string kind;
    public readonly string name;
    public readonly string metadata;
    public readonly string originName = null;
    public readonly string originIdentifier = null;
    public readonly bool userAdded;
    public readonly string fileAsString;
    public GDResource(string kind, JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.kind = kind;
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.metadata = jsonObject.getString(gdProjectStrings.METADATA);
        this.userAdded = jsonObject.getBoolean(gdProjectStrings.USER_ADDED);
        if (jsonObject.has(gdProjectStrings.ORIGIN)) {
            JSONObject originJSONObject = jsonObject.getJSONObject(gdProjectStrings.ORIGIN);
            this.originName = originJSONObject.getString(gdProjectStrings.NAME);
            this.originIdentifier = originJSONObject.getString(gdProjectStrings.IDENTIFIER);
        } else {
            this.originName = StringUtil.getInstance().NULL_STRING;
            this.originIdentifier = StringUtil.getInstance().NULL_STRING;
        }
        this.fileAsString = jsonObject.getString(gdProjectStrings.FILE);
    }

}

