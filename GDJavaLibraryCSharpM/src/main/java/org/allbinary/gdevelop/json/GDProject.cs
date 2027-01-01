/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using PointFactory = org.allbinary.graphics.PointFactory;
using Rectangle = org.allbinary.graphics.Rectangle;
using RectangleFactory = org.allbinary.graphics.RectangleFactory;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONException = org.json.JSONException;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json;

public class GDProject
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly string LOAD = "load";
    private readonly string OBJECTS = "GDObjects: ";
    private readonly string VARIABLES = "GDVariables: ";
    private readonly string LAYOUTS = "GDLayouts: ";
    private readonly string EXTERNAL_LAYOUT = "GDExternalLayouts: ";
    public readonly GDIde gdIde = new GDIde();
    public string packageName = StringUtil.getInstance().EMPTY_STRING;
    public string name = StringUtil.getInstance().EMPTY_STRING;
    public string version = StringUtil.getInstance().EMPTY_STRING;
    public Rectangle gameResolutionSize = RectangleFactory.SINGLETON;
    public int maxFPS = 0;
    public int minFPS = 0;
    public bool verticalSyncActivatedByDefault = false;
    public string scaleMode = StringUtil.getInstance().EMPTY_STRING;
    public bool adaptGameResolutionAtRuntime = false;
    public string sizeOnStartupMode = StringUtil.getInstance().EMPTY_STRING;
    public string projectUuid = StringUtil.getInstance().EMPTY_STRING;
    public GDResourcesManager resourcesManager = GDResourcesManager.NULL_GDRESOURCEMANAGER;
    public readonly BasicArrayList objectList = new BasicArrayListD();
    public readonly BasicArrayList variableList = new BasicArrayListD();
    public readonly BasicArrayList layoutList = new BasicArrayListD();
    public readonly BasicArrayList externalLayoutList = new BasicArrayListD();
    // throws JSONException
    public virtual void load(JSONObject gameAsConfiguration)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.gdIde.load(gameAsConfiguration);
        JSONObject properties = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES);
        this.packageName = properties.getString(gdProjectStrings.PACKAGE_NAME);
        this.name = properties.getString(gdProjectStrings.NAME);
        this.version = properties.getString(gdProjectStrings.VERSION);
        int width = properties.getInt(gdProjectStrings.WINDOW_WIDTH);
        int height = properties.getInt(gdProjectStrings.WINDOW_HEIGHT);
        this.gameResolutionSize = new Rectangle(PointFactory.getInstance().ZERO_ZERO, width, height);
        this.maxFPS = properties.getInt(gdProjectStrings.MAX_FPS);
        this.minFPS = properties.getInt(gdProjectStrings.MIN_FPS);
        this.verticalSyncActivatedByDefault = properties.getBoolean(gdProjectStrings.VERTICAL_SYNC);
        this.scaleMode = properties.getString(gdProjectStrings.SCALE_MODE);
        this.adaptGameResolutionAtRuntime = properties.has(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME) && properties.getBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME);
        this.sizeOnStartupMode = properties.getString(gdProjectStrings.SIZE_ON_STARTUP_MODE);
        this.projectUuid = (properties.has(gdProjectStrings.PROJECT_UUID) ? properties.getString(gdProjectStrings.PROJECT_UUID) : StringUtil.getInstance().EMPTY_STRING);
        JSONObject resourceJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.RESOURCES);
        this.resourcesManager = new GDResourcesManager(resourceJSONObject);
        GDObjectFactory objectFactory = GDObjectFactory.getInstance();
        JSONArray objectJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECTS);
        int size = objectJSONArray.length();
        JSONObject objectJSONObject = null;
        for (int index_swtLocal0 = 0; index_swtLocal0 < size; index_swtLocal0++) {
            objectJSONObject = objectJSONArray.getJSONObject(index_swtLocal0);
            this.objectList.add(objectFactory.create(objectJSONObject));
        }
        this.logUtil.putF(JavaText.of(this.OBJECTS) + this.objectList.size(), this, this.LOAD);
        JSONArray variableJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.VARIABLES);
        size = variableJSONArray.length();
        for (int index_swtLocal1 = 0; index_swtLocal1 < size; index_swtLocal1++) {
            this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index_swtLocal1)));
        }
        this.logUtil.putF(JavaText.of(this.VARIABLES) + this.variableList.size(), this, this.LOAD);
        JSONArray layoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.LAYOUTS);
        size = layoutsJSONArray.length();
        for (int index_swtLocal2 = 0; index_swtLocal2 < size; index_swtLocal2++) {
            objectJSONObject = layoutsJSONArray.getJSONObject(index_swtLocal2);
            this.layoutList.add(new GDLayout(objectJSONObject));
        }
        this.logUtil.putF(JavaText.of(this.LAYOUTS) + this.layoutList.size(), this, this.LOAD);
        JSONArray externalLayoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS);
        size = externalLayoutsJSONArray.length();
        for (int index_swtLocal3 = 0; index_swtLocal3 < size; index_swtLocal3++) {
            objectJSONObject = externalLayoutsJSONArray.getJSONObject(index_swtLocal3);
            this.externalLayoutList.add(new GDExternalLayout(objectJSONObject));
        }
        this.logUtil.putF(JavaText.of(this.EXTERNAL_LAYOUT) + this.externalLayoutList.size(), this, this.LOAD);
    }

}

