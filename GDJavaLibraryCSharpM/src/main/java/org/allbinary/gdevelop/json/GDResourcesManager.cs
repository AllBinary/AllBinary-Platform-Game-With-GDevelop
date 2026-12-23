/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDResourceFactory = org.allbinary.gdevelop.json.resource.GDResourceFactory;
using CommonStrings = org.allbinary.@string.CommonStrings;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json;

public class GDResourcesManager
{
    public static readonly GDResourcesManager NULL_GDRESOURCEMANAGER = new GDResourcesManager(JSONObject.NULL_JSONOBJECT);
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly string RESOURCES = "GDResources: ";
    public readonly BasicArrayList resourceList = new BasicArrayListD();
    public GDResourcesManager(JSONObject jsonObject)
    {
        if (jsonObject == JSONObject.NULL_JSONOBJECT) {
        } else {
            CommonStrings commonStrings = CommonStrings.getInstance();
            GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
            GDResourceFactory resourceFactory = GDResourceFactory.getInstance();
            JSONArray conditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES);
            int size = conditionJSONArray.length();
            JSONObject nextJSONObject = null;
            for (int index = 0; index < size; index++) {
                nextJSONObject = conditionJSONArray.getJSONObject(index);
                this.resourceList.add(resourceFactory.create(nextJSONObject));
            }
            this.logUtil.putF(JavaText.of(this.RESOURCES) + this.resourceList.size(), this, commonStrings.CONSTRUCTOR);
        }
    }

}

