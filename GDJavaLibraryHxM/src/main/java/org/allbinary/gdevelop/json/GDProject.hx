/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.RectangleFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

class GDProject {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final LOAD : String = "load";
    private final OBJECTS : String = "GDObjects: ";
    private final VARIABLES : String = "GDVariables: ";
    private final LAYOUTS : String = "GDLayouts: ";
    private final EXTERNAL_LAYOUT : String = "GDExternalLayouts: ";
    public final gdIde : GDIde = new GDIde();
    public var packageName : String = StringUtil.getInstance().EMPTY_STRING;
    public var name : String = StringUtil.getInstance().EMPTY_STRING;
    public var version : String = StringUtil.getInstance().EMPTY_STRING;
    public var gameResolutionSize : Rectangle = RectangleFactory.SINGLETON;
    public var maxFPS : Int = 0;
    public var minFPS : Int = 0;
    public var verticalSyncActivatedByDefault : Bool = false;
    public var scaleMode : String = StringUtil.getInstance().EMPTY_STRING;
    public var adaptGameResolutionAtRuntime : Bool = false;
    public var sizeOnStartupMode : String = StringUtil.getInstance().EMPTY_STRING;
    public var projectUuid : String = StringUtil.getInstance().EMPTY_STRING;
    public var resourcesManager : GDResourcesManager = GDResourcesManager.NULL_GDRESOURCEMANAGER;
    public final objectList : BasicArrayList = new BasicArrayListD();
    public final variableList : BasicArrayList = new BasicArrayListD();
    public final layoutList : BasicArrayList = new BasicArrayListD();
    public final externalLayoutList : BasicArrayList = new BasicArrayListD();
    // throws JSONException
    public function load(gameAsConfiguration : JSONObject) : Void {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.gdIde.load(gameAsConfiguration);
        final properties : JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES);
        this.packageName = properties.getString(gdProjectStrings.PACKAGE_NAME);
        this.name = properties.getString(gdProjectStrings.NAME);
        this.version = properties.getString(gdProjectStrings.VERSION);
        final width : Int = properties.getInt(gdProjectStrings.WINDOW_WIDTH);
        final height : Int = properties.getInt(gdProjectStrings.WINDOW_HEIGHT);
        this.gameResolutionSize = new Rectangle(PointFactory.getInstance().ZERO_ZERO, width, height);
        this.maxFPS = properties.getInt(gdProjectStrings.MAX_FPS);
        this.minFPS = properties.getInt(gdProjectStrings.MIN_FPS);
        this.verticalSyncActivatedByDefault = properties.getBoolean(gdProjectStrings.VERTICAL_SYNC);
        this.scaleMode = properties.getString(gdProjectStrings.SCALE_MODE);
        this.adaptGameResolutionAtRuntime = properties.has(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME) && properties.getBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME);
        this.sizeOnStartupMode = properties.getString(gdProjectStrings.SIZE_ON_STARTUP_MODE);
        this.projectUuid = (properties.has(gdProjectStrings.PROJECT_UUID) ? properties.getString(gdProjectStrings.PROJECT_UUID) : StringUtil.getInstance().EMPTY_STRING);
        final resourceJSONObject : JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.RESOURCES);
        this.resourcesManager = new GDResourcesManager(resourceJSONObject);
        final objectFactory : GDObjectFactory = GDObjectFactory.getInstance();
        final objectJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECTS);
        var size : Int = objectJSONArray.length();
        var objectJSONObject : JSONObject = null;
        for (index in 0...size) {
            objectJSONObject = objectJSONArray.getJSONObject(index);
            this.objectList.add(objectFactory.create(objectJSONObject));
        }
        this.logUtil.putF(this.OBJECTS + this.objectList.size(), this, this.LOAD);
        final variableJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.VARIABLES);
        size = variableJSONArray.length();
        for (index in 0...size) {
            this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index)));
        }
        this.logUtil.putF(this.VARIABLES + this.variableList.size(), this, this.LOAD);
        final layoutsJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.LAYOUTS);
        size = layoutsJSONArray.length();
        for (index in 0...size) {
            objectJSONObject = layoutsJSONArray.getJSONObject(index);
            this.layoutList.add(new GDLayout(objectJSONObject));
        }
        this.logUtil.putF(this.LAYOUTS + this.layoutList.size(), this, this.LOAD);
        final externalLayoutsJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS);
        size = externalLayoutsJSONArray.length();
        for (index in 0...size) {
            objectJSONObject = externalLayoutsJSONArray.getJSONObject(index);
            this.externalLayoutList.add(new GDExternalLayout(objectJSONObject));
        }
        this.logUtil.putF(this.EXTERNAL_LAYOUT + this.externalLayoutList.size(), this, this.LOAD);
    }

    public function new() {
    }
}

