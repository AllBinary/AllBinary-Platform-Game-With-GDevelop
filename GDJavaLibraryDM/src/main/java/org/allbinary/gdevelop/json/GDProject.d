/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDProject;

import jall;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONException;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDIde;
static import org_allbinary_gdevelop_json_GDResourcesManager;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_GDObjectFactory;
static import org_allbinary_gdevelop_json_GDVariable;
static import org_allbinary_gdevelop_json_GDLayout;
static import org_allbinary_gdevelop_json_GDExternalLayout;

class GDProject : JObjectBase
{
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONException = org_json_JSONException.JSONException;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDIde = org_allbinary_gdevelop_json_GDIde.GDIde;
    alias GDResourcesManager = org_allbinary_gdevelop_json_GDResourcesManager.GDResourcesManager;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDObjectFactory = org_allbinary_gdevelop_json_GDObjectFactory.GDObjectFactory;
    alias GDVariable = org_allbinary_gdevelop_json_GDVariable.GDVariable;
    alias GDLayout = org_allbinary_gdevelop_json_GDLayout.GDLayout;
    alias GDExternalLayout = org_allbinary_gdevelop_json_GDExternalLayout.GDExternalLayout;
    LogUtil logUtil;
    private string LOAD = "load";
    private string OBJECTS = "GDObjects: ";
    private string VARIABLES = "GDVariables: ";
    private string LAYOUTS = "GDLayouts: ";
    private string EXTERNAL_LAYOUT = "GDExternalLayouts: ";
    GDIde gdIde;
    string packageName;
    string name;
    string version_;
    Rectangle gameResolutionSize;
    int maxFPS;
    int minFPS;
    bool verticalSyncActivatedByDefault;
    string scaleMode;
    bool adaptGameResolutionAtRuntime;
    string sizeOnStartupMode;
    string projectUuid;
    GDResourcesManager resourcesManager;
    BasicArrayList objectList;
    BasicArrayList variableList;
    BasicArrayList layoutList;
    BasicArrayList externalLayoutList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDProject()
{
    this.logUtil = LogUtil.getInstance();
    this.gdIde = new GDIde();
    this.packageName = StringUtil.getInstance().EMPTY_STRING;
    this.name = StringUtil.getInstance().EMPTY_STRING;
    this.version_ = StringUtil.getInstance().EMPTY_STRING;
    this.gameResolutionSize = RectangleFactory.SINGLETON;
    this.scaleMode = StringUtil.getInstance().EMPTY_STRING;
    this.sizeOnStartupMode = StringUtil.getInstance().EMPTY_STRING;
    this.projectUuid = StringUtil.getInstance().EMPTY_STRING;
    this.resourcesManager = GDResourcesManager.NULL_GDRESOURCEMANAGER;
    this.objectList = new BasicArrayListD();
    this.variableList = new BasicArrayListD();
    this.layoutList = new BasicArrayListD();
    this.externalLayoutList = new BasicArrayListD();
}

this()
{
    this.jfields_GDProject();
}
    

    void load(JSONObject gameAsConfiguration)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.gdIde.load(gameAsConfiguration);
        JSONObject properties = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES);
        this.packageName = properties.getString(gdProjectStrings.PACKAGE_NAME);
        this.name = properties.getString(gdProjectStrings.NAME);
        this.version_ = properties.getString(gdProjectStrings.VERSION);
        int width = properties.getInt(gdProjectStrings.WINDOW_WIDTH);
        int height = properties.getInt(gdProjectStrings.WINDOW_HEIGHT);
        this.gameResolutionSize = new Rectangle(PointFactory.getInstance().ZERO_ZERO, width, height);
        this.maxFPS = properties.getInt(gdProjectStrings.MAX_FPS);
        this.minFPS = properties.getInt(gdProjectStrings.MIN_FPS);
        this.verticalSyncActivatedByDefault = properties.getBoolean(gdProjectStrings.VERTICAL_SYNC);
        this.scaleMode = properties.getString(gdProjectStrings.SCALE_MODE);
        this.adaptGameResolutionAtRuntime = properties.getBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME);
        this.sizeOnStartupMode = properties.getString(gdProjectStrings.SIZE_ON_STARTUP_MODE);
        this.projectUuid = properties.getString(gdProjectStrings.PROJECT_UUID);
        JSONObject resourceJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.RESOURCES);
        this.resourcesManager = new GDResourcesManager(resourceJSONObject);
        GDObjectFactory objectFactory = GDObjectFactory.getInstance();
        JSONArray objectJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECTS);
        int size = objectJSONArray.length();
        JSONObject objectJSONObject;
        for (int index = 0; index < size; index++) {
            objectJSONObject = objectJSONArray.getJSONObject(index);
            this.objectList.add(objectFactory.create(objectJSONObject));
        }
        this.logUtil.putF(this.OBJECTS ~ jstr(this.objectList.size()), this, this.LOAD);
        JSONArray variableJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.VARIABLES);
        size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index)));
        }
        this.logUtil.putF(this.VARIABLES ~ jstr(this.variableList.size()), this, this.LOAD);
        JSONArray layoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.LAYOUTS);
        size = layoutsJSONArray.length();
        for (int index = 0; index < size; index++) {
            objectJSONObject = layoutsJSONArray.getJSONObject(index);
            this.layoutList.add(new GDLayout(objectJSONObject));
        }
        this.logUtil.putF(this.LAYOUTS ~ jstr(this.layoutList.size()), this, this.LOAD);
        JSONArray externalLayoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS);
        size = externalLayoutsJSONArray.length();
        for (int index = 0; index < size; index++) {
            objectJSONObject = externalLayoutsJSONArray.getJSONObject(index);
            this.externalLayoutList.add(new GDExternalLayout(objectJSONObject));
        }
        this.logUtil.putF(this.EXTERNAL_LAYOUT ~ jstr(this.externalLayoutList.size()), this, this.LOAD);
    }
}

