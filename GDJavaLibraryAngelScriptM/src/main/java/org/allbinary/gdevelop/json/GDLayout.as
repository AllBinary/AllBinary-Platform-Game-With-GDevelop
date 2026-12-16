/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDLayout : JObjectBase
{
    LogUtil@ logUtil;
    string name;
    BasicColor@ basicColor;
    string title;
    bool standardSortMethod;
    bool stopSoundsOnStartup;
    bool disableInputWhenNotFocused;
    BasicArrayList@ objectList;
    BasicArrayList@ initialInstanceList;
    BasicArrayList@ layerList;
    BasicArrayList@ variableList_GDLayout;
    BasicArrayList@ behaviorContentList;
    BasicArrayList@ eventList;

    // Java field initializers run after the super constructor
    void jfields_GDLayout()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    
    
    
    
    @this.objectList = BasicArrayListD().jinit_BasicArrayListD();
    @this.initialInstanceList = BasicArrayListD().jinit_BasicArrayListD();
    @this.layerList = BasicArrayListD().jinit_BasicArrayListD();
    @this.variableList_GDLayout = BasicArrayListD().jinit_BasicArrayListD();
    @this.behaviorContentList = BasicArrayListD().jinit_BasicArrayListD();
    @this.eventList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDLayout@ jinit_GDLayout(JSONObject@ jsonObject)
    {
        this.jfields_GDLayout();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        @this.basicColor = BasicColorFactory::getInstance().createInstanceARGB(BasicColorUtil::getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.R), jsonObject.getInt(gdProjectStrings.G_V), jsonObject.getInt(gdProjectStrings.B), this.name);
        if (jsonObject.has(gdProjectStrings.TITLE)) {
            this.title = jsonObject.getString(gdProjectStrings.TITLE);
        } else {
            this.title = StringUtil::getInstance().EMPTY_STRING;
        }
        this.standardSortMethod = jsonObject.getBoolean(gdProjectStrings.STANDARD_SORT_METHOD);
        this.stopSoundsOnStartup = jsonObject.getBoolean(gdProjectStrings.STOP_SOUNDS_ON_STARTUP);
        this.disableInputWhenNotFocused = jsonObject.getBoolean(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED);
        GDObjectFactory@ objectFactory = GDObjectFactory::getInstance();
        JSONArray@ objectJSONArray = jsonObject.getJSONArray(gdProjectStrings.OBJECTS);
        int size = objectJSONArray.length();
        JSONObject@ nextJSONObject;
        for (int index = 0; index < size; index++) {
            @nextJSONObject = objectJSONArray.getJSONObject(index);
            this.objectList.add(objectFactory.create(nextJSONObject));
        }
        JSONArray@ initialInstancesJSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES);
        size = initialInstancesJSONArray.length();
        for (int index = 0; index < size; index++) {
            @nextJSONObject = initialInstancesJSONArray.getJSONObject(index);
            this.initialInstanceList.add(GDInitialInstance().jinit_GDInitialInstance(nextJSONObject));
        }
        JSONArray@ variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.VARIABLES);
        size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.variableList_GDLayout.add(GDVariable().jinit_GDVariable(variableJSONArray.getJSONObject(index)));
        }
        JSONArray@ layersJSONArray = jsonObject.getJSONArray(gdProjectStrings.LAYERS);
        size = layersJSONArray.length();
        for (int index = 0; index < size; index++) {
            @nextJSONObject = layersJSONArray.getJSONObject(index);
            this.layerList.add(GDLayer().jinit_GDLayer(nextJSONObject));
        }
        JSONArray@ behaviorsJSONArray = jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA);
        size = behaviorsJSONArray.length();
        for (int index = 0; index < size; index++) {
            @nextJSONObject = behaviorsJSONArray.getJSONObject(index);
            this.behaviorContentList.add(GDBehavior().jinit_GDBehavior(nextJSONObject));
        }
        GDEventFactory@ eventFactory = GDEventFactory::getInstance();
        JSONArray@ eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
        size = eventJSONArray.length();
        GDEvent@ event;
        for (int index = 0; index < size; index++) {
            @event = eventFactory.create(eventJSONArray.getJSONObject(index));
            if (event !is GDEvent::NULL_GDEVENT) {
                this.eventList.add(event);
            } else {
                CommonStrings@ commonStrings = CommonStrings::getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, Exception().jinit_Exception());
            }
        }
        return this;
    }
}

