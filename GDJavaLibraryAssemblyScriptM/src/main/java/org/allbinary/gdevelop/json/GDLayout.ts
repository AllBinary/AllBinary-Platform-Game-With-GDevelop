/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.gdevelop.json.event.GDEvent
// import org.allbinary.gdevelop.json.event.builtin.GDEventFactory
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDLayout extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDLayout";
    }
    logUtil: LogUtil | null = null;
    name: string | null = null;
    basicColor: BasicColor | null = null;
    title: string | null = null;
    standardSortMethod: bool = false;
    stopSoundsOnStartup: bool = false;
    disableInputWhenNotFocused: bool = false;
    objectList: BasicArrayList | null = null;
    initialInstanceList: BasicArrayList | null = null;
    layerList: BasicArrayList | null = null;
    variableList: BasicArrayList | null = null;
    behaviorContentList: BasicArrayList | null = null;
    eventList: BasicArrayList | null = null;

    jfields_GDLayout(): void {
    this.logUtil = LogUtil.getInstance();
    
    
    this.title = null;
    
    
    
    this.objectList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.initialInstanceList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.layerList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.variableList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.behaviorContentList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.eventList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDLayout_1(jsonObject: JSONObject | null): GDLayout {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDLayout();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jnp(BasicColorFactory.getInstance()).createInstanceARGB(jnp(BasicColorUtil.getInstance()).ALPHA, jsonObject!.getInt(gdProjectStrings!.R), jsonObject!.getInt(gdProjectStrings!.G_V), jsonObject!.getInt(gdProjectStrings!.B), this.name); if (JThrowable.pending !== null) return this; this.basicColor = jt; }; if (JThrowable.pending !== null) return this;
        if (jsonObject!.has(gdProjectStrings!.TITLE)) { if (JThrowable.pending !== null) return this;
            { const jt = jsonObject!.getString(gdProjectStrings!.TITLE); if (JThrowable.pending !== null) return this; this.title = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            { const jt = jnp(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) return this; this.title = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getBoolean(gdProjectStrings!.STANDARD_SORT_METHOD); if (JThrowable.pending !== null) return this; this.standardSortMethod = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getBoolean(gdProjectStrings!.STOP_SOUNDS_ON_STARTUP); if (JThrowable.pending !== null) return this; this.stopSoundsOnStartup = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getBoolean(gdProjectStrings!.DISABLE_INPUT_WHEN_NOT_FOCUSED); if (JThrowable.pending !== null) return this; this.disableInputWhenNotFocused = jt; }; if (JThrowable.pending !== null) return this;
        let objectFactory: GDObjectFactory | null = GDObjectFactory.getInstance(); if (JThrowable.pending !== null) return this;
        let objectJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.OBJECTS); if (JThrowable.pending !== null) return this;
        let size: i32 = objectJSONArray!.length(); if (JThrowable.pending !== null) return this;
        let nextJSONObject: JSONObject | null = null;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = objectJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            this.objectList!.add(objectFactory!.create(nextJSONObject)); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let initialInstancesJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.INSTANCES); if (JThrowable.pending !== null) return this;
        { const jt = initialInstancesJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = initialInstancesJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            this.initialInstanceList!.add(new GDInitialInstance().jinit_GDInitialInstance_1(nextJSONObject)); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let variableJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.VARIABLES); if (JThrowable.pending !== null) return this;
        { const jt = variableJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            this.variableList!.add(new GDVariable().jinit_GDVariable_1(variableJSONArray!.getJSONObject(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let layersJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.LAYERS); if (JThrowable.pending !== null) return this;
        { const jt = layersJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = layersJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            this.layerList!.add(new GDLayer().jinit_GDLayer_1(nextJSONObject)); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let behaviorsJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.BEHAVIORS_SHARED_DATA); if (JThrowable.pending !== null) return this;
        { const jt = behaviorsJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = behaviorsJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            this.behaviorContentList!.add(new GDBehavior().jinit_GDBehavior_1(nextJSONObject)); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let eventFactory: GDEventFactory | null = GDEventFactory.getInstance(); if (JThrowable.pending !== null) return this;
        let eventJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.EVENTS); if (JThrowable.pending !== null) return this;
        { const jt = eventJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
        let event: GDEvent | null = null;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = eventFactory!.create(eventJSONArray!.getJSONObject(index)); if (JThrowable.pending !== null) return this; event = jt; }; if (JThrowable.pending !== null) return this;
            if (event != GDEvent.NULL_GDEVENT) {
                this.eventList!.add(event); if (JThrowable.pending !== null) return this;
            } else {
                let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return this;
                this.logUtil!.put(commonStrings!.EXCEPTION, this, commonStrings!.CONSTRUCTOR, new JException().jinit_JException_0()); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

