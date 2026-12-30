/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.logic.string.StringUtil
// import org.json.JSONArray
// import org.json.JSONException
// import org.json.JSONObject

@global export class GDIde extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDIde";
    }
    major: i32 = 0;
    minor: i32 = 0;
    build: i32 = 0;
    revision: i32 = 0;
    author: string | null = null;
    packageName: string | null = null;
    orientation: string | null = null;
    folderProject: bool = false;
    latestCompilationDirectory: string | null = null;
    platformSpecificAssets: JSONObject | null = null;
    loadingScreen: JSONObject | null = null;
    extensionProperties: JSONArray | null = null;
    currentPlatformName: string | null = null;
    platforms: JSONArray | null = null;
    objectsGroups: JSONArray | null = null;
    externalEvents: JSONArray | null = null;
    eventsFunctionsExtensions: JSONArray | null = null;

    jfields_GDIde(): void {
    this.major = 0;
    this.minor = 0;
    this.build = 0;
    this.revision = 0;
    this.author = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.packageName = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.orientation = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.folderProject = false;
    this.latestCompilationDirectory = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.platformSpecificAssets = JSONObject.NULL_JSONOBJECT;
    this.loadingScreen = JSONObject.NULL_JSONOBJECT;
    this.extensionProperties = JSONArray.NULL_JSONARRAY;
    this.currentPlatformName = jnp(StringUtil.getInstance()).EMPTY_STRING;
    this.platforms = JSONArray.NULL_JSONARRAY;
    this.objectsGroups = JSONArray.NULL_JSONARRAY;
    this.externalEvents = JSONArray.NULL_JSONARRAY;
    this.eventsFunctionsExtensions = JSONArray.NULL_JSONARRAY;
    }

    jinit_GDIde_0(): GDIde {
        super.jinit_JObject_0();
        this.jfields_GDIde();
        return this;
    }
    

    load(gameAsConfiguration: JSONObject | null): void {
        if (JThrowable.pending !== null) return;
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return;
        let versionJSONObject: JSONObject | null = gameAsConfiguration!.getJSONObject(gdProjectStrings!.GD_VERSION); if (JThrowable.pending !== null) return;
        { const jt = versionJSONObject!.getInt(gdProjectStrings!.MAJOR); if (JThrowable.pending !== null) return; this.major = jt; }; if (JThrowable.pending !== null) return;
        { const jt = versionJSONObject!.getInt(gdProjectStrings!.MINOR); if (JThrowable.pending !== null) return; this.minor = jt; }; if (JThrowable.pending !== null) return;
        { const jt = versionJSONObject!.getInt(gdProjectStrings!.BUILD); if (JThrowable.pending !== null) return; this.build = jt; }; if (JThrowable.pending !== null) return;
        { const jt = versionJSONObject!.getInt(gdProjectStrings!.REVISION); if (JThrowable.pending !== null) return; this.revision = jt; }; if (JThrowable.pending !== null) return;
        let propertiesJSONObject: JSONObject | null = gameAsConfiguration!.getJSONObject(gdProjectStrings!.PROPERTIES); if (JThrowable.pending !== null) return;
        { const jt = propertiesJSONObject!.getString(gdProjectStrings!.AUTHOR); if (JThrowable.pending !== null) return; this.author = jt; }; if (JThrowable.pending !== null) return;
        { const jt = propertiesJSONObject!.getString(gdProjectStrings!.PACKAGE_NAME); if (JThrowable.pending !== null) return; this.packageName = jt; }; if (JThrowable.pending !== null) return;
        { const jt = propertiesJSONObject!.getString(gdProjectStrings!.ORIENTATION); if (JThrowable.pending !== null) return; this.orientation = jt; }; if (JThrowable.pending !== null) return;
        { const jt = propertiesJSONObject!.getBoolean(gdProjectStrings!.FOLDER_PROJECT); if (JThrowable.pending !== null) return; this.folderProject = jt; }; if (JThrowable.pending !== null) return;
        { const jt = propertiesJSONObject!.getString(gdProjectStrings!.LATEST_COMPILATION_DIRECTORY); if (JThrowable.pending !== null) return; this.latestCompilationDirectory = jt; }; if (JThrowable.pending !== null) return;
        { const jt = propertiesJSONObject!.getJSONObject(gdProjectStrings!.PLATFORM_SPECIFIC_ASSETS); if (JThrowable.pending !== null) return; this.platformSpecificAssets = jt; }; if (JThrowable.pending !== null) return;
        { const jt = propertiesJSONObject!.getJSONObject(gdProjectStrings!.LOADING_SCREEN); if (JThrowable.pending !== null) return; this.loadingScreen = jt; }; if (JThrowable.pending !== null) return;
        { const jt = (propertiesJSONObject!.has(gdProjectStrings!.EXTENSION_PROPERTIES) ? propertiesJSONObject!.getJSONArray(gdProjectStrings!.EXTENSION_PROPERTIES) : JSONArray.NULL_JSONARRAY); if (JThrowable.pending !== null) return; this.extensionProperties = jt; }; if (JThrowable.pending !== null) return;
        { const jt = propertiesJSONObject!.getString(gdProjectStrings!.CURRENT_PLATFORM); if (JThrowable.pending !== null) return; this.currentPlatformName = jt; }; if (JThrowable.pending !== null) return;
        { const jt = propertiesJSONObject!.getJSONArray(gdProjectStrings!.PLATFORMS); if (JThrowable.pending !== null) return; this.platforms = jt; }; if (JThrowable.pending !== null) return;
        { const jt = gameAsConfiguration!.getJSONArray(gdProjectStrings!.OBJECT_GROUPS); if (JThrowable.pending !== null) return; this.objectsGroups = jt; }; if (JThrowable.pending !== null) return;
        { const jt = gameAsConfiguration!.getJSONArray(gdProjectStrings!.EXTERNAL_EVENTS); if (JThrowable.pending !== null) return; this.externalEvents = jt; }; if (JThrowable.pending !== null) return;
        { const jt = gameAsConfiguration!.getJSONArray(gdProjectStrings!.EVENTS_FUNCTIONS_EXTENSIONS); if (JThrowable.pending !== null) return; this.eventsFunctionsExtensions = jt; }; if (JThrowable.pending !== null) return;
    }
}

