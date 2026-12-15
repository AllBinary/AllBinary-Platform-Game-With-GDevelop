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
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.extensions.builtin.sprite;

public class GDDirection
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    public readonly bool looping;
    public readonly int timeBetweenFrames;
    public readonly BasicArrayList spriteList = new BasicArrayListD();
    public GDDirection(JSONObject jsonObject)
    {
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

