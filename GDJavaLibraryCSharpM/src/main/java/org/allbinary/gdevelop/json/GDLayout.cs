/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDEvent = org.allbinary.gdevelop.json.@event.GDEvent;
using GDEventFactory = org.allbinary.gdevelop.json.@event.builtin.GDEventFactory;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using BasicColorUtil = org.allbinary.graphics.color.BasicColorUtil;
using CommonStrings = org.allbinary.@string.CommonStrings;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json;

public class GDLayout
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    public readonly string name;
    public readonly BasicColor basicColor;
    public readonly string title = null;
    public readonly bool standardSortMethod;
    public readonly bool stopSoundsOnStartup;
    public readonly bool disableInputWhenNotFocused;
    public readonly BasicArrayList objectList = new BasicArrayListD();
    public readonly BasicArrayList initialInstanceList = new BasicArrayListD();
    public readonly BasicArrayList layerList = new BasicArrayListD();
    private readonly BasicArrayList variableList = new BasicArrayListD();
    public readonly BasicArrayList behaviorContentList = new BasicArrayListD();
    public readonly BasicArrayList eventList = new BasicArrayListD();
    public GDLayout(JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.basicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.R), jsonObject.getInt(gdProjectStrings.G_V), jsonObject.getInt(gdProjectStrings.B), this.name);
        if (jsonObject.has(gdProjectStrings.TITLE)) {
            this.title = jsonObject.getString(gdProjectStrings.TITLE);
        } else {
            this.title = StringUtil.getInstance().EMPTY_STRING;
        }
        this.standardSortMethod = jsonObject.getBoolean(gdProjectStrings.STANDARD_SORT_METHOD);
        this.stopSoundsOnStartup = jsonObject.getBoolean(gdProjectStrings.STOP_SOUNDS_ON_STARTUP);
        this.disableInputWhenNotFocused = jsonObject.getBoolean(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED);
        GDObjectFactory objectFactory = GDObjectFactory.getInstance();
        JSONArray objectJSONArray = jsonObject.getJSONArray(gdProjectStrings.OBJECTS);
        int size = objectJSONArray.length();
        JSONObject nextJSONObject = null;
        for (int index_swtLocal0 = 0; index_swtLocal0 < size; index_swtLocal0++) {
            nextJSONObject = objectJSONArray.getJSONObject(index_swtLocal0);
            this.objectList.add(objectFactory.create(nextJSONObject));
        }
        JSONArray initialInstancesJSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES);
        size = initialInstancesJSONArray.length();
        for (int index_swtLocal1 = 0; index_swtLocal1 < size; index_swtLocal1++) {
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index_swtLocal1);
            this.initialInstanceList.add(new GDInitialInstance(nextJSONObject));
        }
        JSONArray variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.VARIABLES);
        size = variableJSONArray.length();
        for (int index_swtLocal2 = 0; index_swtLocal2 < size; index_swtLocal2++) {
            this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index_swtLocal2)));
        }
        JSONArray layersJSONArray = jsonObject.getJSONArray(gdProjectStrings.LAYERS);
        size = layersJSONArray.length();
        for (int index_swtLocal3 = 0; index_swtLocal3 < size; index_swtLocal3++) {
            nextJSONObject = layersJSONArray.getJSONObject(index_swtLocal3);
            this.layerList.add(new GDLayer(nextJSONObject));
        }
        JSONArray behaviorsJSONArray = jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA);
        size = behaviorsJSONArray.length();
        for (int index_swtLocal4 = 0; index_swtLocal4 < size; index_swtLocal4++) {
            nextJSONObject = behaviorsJSONArray.getJSONObject(index_swtLocal4);
            this.behaviorContentList.add(new GDBehavior(nextJSONObject));
        }
        GDEventFactory eventFactory = GDEventFactory.getInstance();
        JSONArray eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
        size = eventJSONArray.length();
        GDEvent @event = null;
        for (int index_swtLocal5 = 0; index_swtLocal5 < size; index_swtLocal5++) {
            @event = eventFactory.create(eventJSONArray.getJSONObject(index_swtLocal5));
            if (@event != GDEvent.NULL_GDEVENT) {
                this.eventList.add(@event);
            } else {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, new Exception());
            }
        }
    }

}

