/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDLayout;

import jall;
static import org_allbinary_gdevelop_json_event_GDEvent;
static import org_allbinary_gdevelop_json_event_builtin_GDEventFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_GDObjectFactory;
static import org_allbinary_gdevelop_json_GDInitialInstance;
static import org_allbinary_gdevelop_json_GDVariable;
static import org_allbinary_gdevelop_json_GDLayer;
static import org_allbinary_gdevelop_json_GDBehavior;

class GDLayout : JObjectBase
{
    alias GDEvent = org_allbinary_gdevelop_json_event_GDEvent.GDEvent;
    alias GDEventFactory = org_allbinary_gdevelop_json_event_builtin_GDEventFactory.GDEventFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDObjectFactory = org_allbinary_gdevelop_json_GDObjectFactory.GDObjectFactory;
    alias GDInitialInstance = org_allbinary_gdevelop_json_GDInitialInstance.GDInitialInstance;
    alias GDVariable = org_allbinary_gdevelop_json_GDVariable.GDVariable;
    alias GDLayer = org_allbinary_gdevelop_json_GDLayer.GDLayer;
    alias GDBehavior = org_allbinary_gdevelop_json_GDBehavior.GDBehavior;
    LogUtil logUtil;
    string name;
    BasicColor basicColor;
    string title;
    bool standardSortMethod;
    bool stopSoundsOnStartup;
    bool disableInputWhenNotFocused;
    BasicArrayList objectList;
    BasicArrayList initialInstanceList;
    BasicArrayList layerList;
    private BasicArrayList variableList;
    BasicArrayList behaviorContentList;
    BasicArrayList eventList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDLayout()
{
    this.logUtil = LogUtil.getInstance();
    this.objectList = new BasicArrayListD();
    this.initialInstanceList = new BasicArrayListD();
    this.layerList = new BasicArrayListD();
    this.variableList = new BasicArrayListD();
    this.behaviorContentList = new BasicArrayListD();
    this.eventList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDLayout();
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
        JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            nextJSONObject = objectJSONArray.getJSONObject(index);
            this.objectList.add(objectFactory.create(nextJSONObject));
        }
        JSONArray initialInstancesJSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES);
        size = initialInstancesJSONArray.length();
        for (int index = 0; index < size; index++) {
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index);
            this.initialInstanceList.add(new GDInitialInstance(nextJSONObject));
        }
        JSONArray variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.VARIABLES);
        size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index)));
        }
        JSONArray layersJSONArray = jsonObject.getJSONArray(gdProjectStrings.LAYERS);
        size = layersJSONArray.length();
        for (int index = 0; index < size; index++) {
            nextJSONObject = layersJSONArray.getJSONObject(index);
            this.layerList.add(new GDLayer(nextJSONObject));
        }
        JSONArray behaviorsJSONArray = jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA);
        size = behaviorsJSONArray.length();
        for (int index = 0; index < size; index++) {
            nextJSONObject = behaviorsJSONArray.getJSONObject(index);
            this.behaviorContentList.add(new GDBehavior(nextJSONObject));
        }
        GDEventFactory eventFactory = GDEventFactory.getInstance();
        JSONArray eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
        size = eventJSONArray.length();
        GDEvent event;
        for (int index = 0; index < size; index++) {
            event = eventFactory.create(eventJSONArray.getJSONObject(index));
            if (event !is GDEvent.NULL_GDEVENT) {
                this.eventList.add(event);
            } else {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, new JException());
            }
        }
    }
}

