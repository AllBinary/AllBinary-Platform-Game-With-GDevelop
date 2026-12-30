/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.gdevelop.json.event.GDEvent;
import org.allbinary.gdevelop.json.event.builtin.GDEventFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDLayout {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public final name : String;
    public final basicColor : BasicColor;
    public final title : String = null;
    public final standardSortMethod : Bool;
    public final stopSoundsOnStartup : Bool;
    public final disableInputWhenNotFocused : Bool;
    public final objectList : BasicArrayList = new BasicArrayListD();
    public final initialInstanceList : BasicArrayList = new BasicArrayListD();
    public final layerList : BasicArrayList = new BasicArrayListD();
    private final variableList : BasicArrayList = new BasicArrayListD();
    public final behaviorContentList : BasicArrayList = new BasicArrayListD();
    public final eventList : BasicArrayList = new BasicArrayListD();
    public function new(jsonObject : JSONObject) {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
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
        final objectFactory : GDObjectFactory = GDObjectFactory.getInstance();
        final objectJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.OBJECTS);
        var size : Int = objectJSONArray.length();
        var nextJSONObject : JSONObject = null;
        for (index in 0...size) {
            nextJSONObject = objectJSONArray.getJSONObject(index);
            this.objectList.add(objectFactory.create(nextJSONObject));
        }
        final initialInstancesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES);
        size = initialInstancesJSONArray.length();
        for (index in 0...size) {
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index);
            this.initialInstanceList.add(new GDInitialInstance(nextJSONObject));
        }
        final variableJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.VARIABLES);
        size = variableJSONArray.length();
        for (index in 0...size) {
            this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index)));
        }
        final layersJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.LAYERS);
        size = layersJSONArray.length();
        for (index in 0...size) {
            nextJSONObject = layersJSONArray.getJSONObject(index);
            this.layerList.add(new GDLayer(nextJSONObject));
        }
        final behaviorsJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA);
        size = behaviorsJSONArray.length();
        for (index in 0...size) {
            nextJSONObject = behaviorsJSONArray.getJSONObject(index);
            this.behaviorContentList.add(new GDBehavior(nextJSONObject));
        }
        final eventFactory : GDEventFactory = GDEventFactory.getInstance();
        final eventJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
        size = eventJSONArray.length();
        var event : GDEvent = null;
        for (index in 0...size) {
            event = eventFactory.create(eventJSONArray.getJSONObject(index));
            if (event != GDEvent.NULL_GDEVENT) {
                this.eventList.add(event);
            } else {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, new jre.lang.JavaException());
            }
        }
    }

}

