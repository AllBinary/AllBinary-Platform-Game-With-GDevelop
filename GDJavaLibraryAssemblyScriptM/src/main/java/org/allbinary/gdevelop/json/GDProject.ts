/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.RectangleFactory
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONException
// import org.json.JSONObject

@global export class GDProject extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDProject";
    }
    logUtil: LogUtil | null = null;
    LOAD: string | null = null;
    OBJECTS: string | null = null;
    VARIABLES: string | null = null;
    LAYOUTS: string | null = null;
    EXTERNAL_LAYOUT: string | null = null;
    gdIde: GDIde | null = null;
    packageName: string | null = null;
    name: string | null = null;
    version: string | null = null;
    gameResolutionSize: Rectangle | null = null;
    maxFPS: i32 = 0;
    minFPS: i32 = 0;
    verticalSyncActivatedByDefault: bool = false;
    scaleMode: string | null = null;
    adaptGameResolutionAtRuntime: bool = false;
    sizeOnStartupMode: string | null = null;
    projectUuid: string | null = null;
    resourcesManager: GDResourcesManager | null = null;
    objectList: BasicArrayList | null = null;
    variableList: BasicArrayList | null = null;
    layoutList: BasicArrayList | null = null;
    externalLayoutList: BasicArrayList | null = null;

    jfields_GDProject(): void {
    this.logUtil = LogUtil.getInstance();
    this.LOAD = "load";
    this.OBJECTS = "GDObjects: ";
    this.VARIABLES = "GDVariables: ";
    this.LAYOUTS = "GDLayouts: ";
    this.EXTERNAL_LAYOUT = "GDExternalLayouts: ";
    this.gdIde = new GDIde().jinit_GDIde_0();
    this.packageName = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.name = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.version = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.gameResolutionSize = RectangleFactory.SINGLETON;
    this.maxFPS = 0;
    this.minFPS = 0;
    this.verticalSyncActivatedByDefault = false;
    this.scaleMode = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.adaptGameResolutionAtRuntime = false;
    this.sizeOnStartupMode = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.projectUuid = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.resourcesManager = GDResourcesManager.NULL_GDRESOURCEMANAGER;
    this.objectList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.variableList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.layoutList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.externalLayoutList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }

    jinit_GDProject_0(): GDProject {
        super.jinit_JObject_0();
        this.jfields_GDProject();
        return this;
    }
    

    load(gameAsConfiguration: JSONObject | null): void {
        if (JThrowable.pending !== null) return;
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return;
        this.gdIde!.load(gameAsConfiguration); if (JThrowable.pending !== null) return;
        let properties: JSONObject | null = gameAsConfiguration!.getJSONObject(gdProjectStrings!.PROPERTIES); if (JThrowable.pending !== null) return;
        { const jt = properties!.getString(gdProjectStrings!.PACKAGE_NAME); if (JThrowable.pending !== null) return; this.packageName = jt; }; if (JThrowable.pending !== null) return;
        { const jt = properties!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return; this.name = jt; }; if (JThrowable.pending !== null) return;
        { const jt = properties!.getString(gdProjectStrings!.VERSION); if (JThrowable.pending !== null) return; this.version = jt; }; if (JThrowable.pending !== null) return;
        let width: i32 = properties!.getInt(gdProjectStrings!.WINDOW_WIDTH); if (JThrowable.pending !== null) return;
        let height: i32 = properties!.getInt(gdProjectStrings!.WINDOW_HEIGHT); if (JThrowable.pending !== null) return;
        { const jt = new Rectangle().jinit_Rectangle_3(jnp(PointFactory.getInstance()).ZERO_ZERO, width, height); if (JThrowable.pending !== null) return; this.gameResolutionSize = jt; }; if (JThrowable.pending !== null) return;
        { const jt = properties!.getInt(gdProjectStrings!.MAX_FPS); if (JThrowable.pending !== null) return; this.maxFPS = jt; }; if (JThrowable.pending !== null) return;
        { const jt = properties!.getInt(gdProjectStrings!.MIN_FPS); if (JThrowable.pending !== null) return; this.minFPS = jt; }; if (JThrowable.pending !== null) return;
        { const jt = properties!.getBoolean(gdProjectStrings!.VERTICAL_SYNC); if (JThrowable.pending !== null) return; this.verticalSyncActivatedByDefault = jt; }; if (JThrowable.pending !== null) return;
        { const jt = properties!.getString(gdProjectStrings!.SCALE_MODE); if (JThrowable.pending !== null) return; this.scaleMode = jt; }; if (JThrowable.pending !== null) return;
        { const jt = properties!.has(gdProjectStrings!.ADAPT_GAME_RESOLUTION_AT_RUNTIME) && properties!.getBoolean(gdProjectStrings!.ADAPT_GAME_RESOLUTION_AT_RUNTIME); if (JThrowable.pending !== null) return; this.adaptGameResolutionAtRuntime = jt; }; if (JThrowable.pending !== null) return;
        { const jt = properties!.getString(gdProjectStrings!.SIZE_ON_STARTUP_MODE); if (JThrowable.pending !== null) return; this.sizeOnStartupMode = jt; }; if (JThrowable.pending !== null) return;
        { const jt = (properties!.has(gdProjectStrings!.PROJECT_UUID) ? properties!.getString(gdProjectStrings!.PROJECT_UUID) : jnp(StringUtil.getInstance()).EMPTY_STRING); if (JThrowable.pending !== null) return; this.projectUuid = jt; }; if (JThrowable.pending !== null) return;
        let resourceJSONObject: JSONObject | null = gameAsConfiguration!.getJSONObject(gdProjectStrings!.RESOURCES); if (JThrowable.pending !== null) return;
        { const jt = new GDResourcesManager().jinit_GDResourcesManager_1(resourceJSONObject); if (JThrowable.pending !== null) return; this.resourcesManager = jt; }; if (JThrowable.pending !== null) return;
        let objectFactory: GDObjectFactory | null = GDObjectFactory.getInstance(); if (JThrowable.pending !== null) return;
        let objectJSONArray: JSONArray | null = gameAsConfiguration!.getJSONArray(gdProjectStrings!.OBJECTS); if (JThrowable.pending !== null) return;
        let size: i32 = objectJSONArray!.length(); if (JThrowable.pending !== null) return;
        let objectJSONObject: JSONObject | null = null;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = objectJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return; objectJSONObject = jt; }; if (JThrowable.pending !== null) return;
            this.objectList!.add(objectFactory!.create(objectJSONObject)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.logUtil!.putF(jstr(this.OBJECTS) + jstr(this.objectList!.size()), this, this.LOAD); if (JThrowable.pending !== null) return;
        let variableJSONArray: JSONArray | null = gameAsConfiguration!.getJSONArray(gdProjectStrings!.VARIABLES); if (JThrowable.pending !== null) return;
        { const jt = variableJSONArray!.length(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size; index++) {
            this.variableList!.add(new GDVariable().jinit_GDVariable_1(variableJSONArray!.getJSONObject(index))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.logUtil!.putF(jstr(this.VARIABLES) + jstr(this.variableList!.size()), this, this.LOAD); if (JThrowable.pending !== null) return;
        let layoutsJSONArray: JSONArray | null = gameAsConfiguration!.getJSONArray(gdProjectStrings!.LAYOUTS); if (JThrowable.pending !== null) return;
        { const jt = layoutsJSONArray!.length(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = layoutsJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return; objectJSONObject = jt; }; if (JThrowable.pending !== null) return;
            this.layoutList!.add(new GDLayout().jinit_GDLayout_1(objectJSONObject)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.logUtil!.putF(jstr(this.LAYOUTS) + jstr(this.layoutList!.size()), this, this.LOAD); if (JThrowable.pending !== null) return;
        let externalLayoutsJSONArray: JSONArray | null = gameAsConfiguration!.getJSONArray(gdProjectStrings!.EXTERNAL_LAYOUTS); if (JThrowable.pending !== null) return;
        { const jt = externalLayoutsJSONArray!.length(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = externalLayoutsJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return; objectJSONObject = jt; }; if (JThrowable.pending !== null) return;
            this.externalLayoutList!.add(new GDExternalLayout().jinit_GDExternalLayout_1(objectJSONObject)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.logUtil!.putF(jstr(this.EXTERNAL_LAYOUT) + jstr(this.externalLayoutList!.size()), this, this.LOAD); if (JThrowable.pending !== null) return;
    }
}

