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
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private string LOAD = "load"; alias LOAD_jfield = LOAD;
    private string OBJECTS = "GDObjects: "; alias OBJECTS_jfield = OBJECTS;
    private string VARIABLES = "GDVariables: "; alias VARIABLES_jfield = VARIABLES;
    private string LAYOUTS = "GDLayouts: "; alias LAYOUTS_jfield = LAYOUTS;
    private string EXTERNAL_LAYOUT = "GDExternalLayouts: "; alias EXTERNAL_LAYOUT_jfield = EXTERNAL_LAYOUT;
    GDIde gdIde; alias gdIde_jfield = gdIde;
    string packageName; alias packageName_jfield = packageName;
    string name; alias name_jfield = name;
    string version_; alias version__jfield = version_;
    Rectangle gameResolutionSize; alias gameResolutionSize_jfield = gameResolutionSize;
    int maxFPS; alias maxFPS_jfield = maxFPS;
    int minFPS; alias minFPS_jfield = minFPS;
    bool verticalSyncActivatedByDefault; alias verticalSyncActivatedByDefault_jfield = verticalSyncActivatedByDefault;
    string scaleMode; alias scaleMode_jfield = scaleMode;
    bool adaptGameResolutionAtRuntime; alias adaptGameResolutionAtRuntime_jfield = adaptGameResolutionAtRuntime;
    string sizeOnStartupMode; alias sizeOnStartupMode_jfield = sizeOnStartupMode;
    string projectUuid; alias projectUuid_jfield = projectUuid;
    GDResourcesManager resourcesManager; alias resourcesManager_jfield = resourcesManager;
    BasicArrayList objectList; alias objectList_jfield = objectList;
    BasicArrayList variableList; alias variableList_jfield = variableList;
    BasicArrayList layoutList; alias layoutList_jfield = layoutList;
    BasicArrayList externalLayoutList; alias externalLayoutList_jfield = externalLayoutList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDProject()
{
    this.logUtil = LogUtil.getInstance();
    this.gdIde = new GDIde();
    this.packageName = StringUtil.getInstance().EMPTY_STRING;
    this.name_jfield = StringUtil.getInstance().EMPTY_STRING;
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
        this.name_jfield = properties.getString(gdProjectStrings.NAME);
        this.version_ = properties.getString(gdProjectStrings.VERSION);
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
        JSONObject objectJSONObject;
        for (int index = 0; index < size; index++) {
            objectJSONObject = objectJSONArray.getJSONObject(index);
            this.objectList.add(objectFactory.create(objectJSONObject));
        }
        this.logUtil.putF(jstr(this.OBJECTS) ~ jstr(this.objectList.size()), this, this.LOAD);
        JSONArray variableJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.VARIABLES);
        size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index)));
        }
        this.logUtil.putF(jstr(this.VARIABLES) ~ jstr(this.variableList.size()), this, this.LOAD);
        JSONArray layoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.LAYOUTS);
        size = layoutsJSONArray.length();
        for (int index = 0; index < size; index++) {
            objectJSONObject = layoutsJSONArray.getJSONObject(index);
            this.layoutList.add(new GDLayout(objectJSONObject));
        }
        this.logUtil.putF(jstr(this.LAYOUTS) ~ jstr(this.layoutList.size()), this, this.LOAD);
        JSONArray externalLayoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS);
        size = externalLayoutsJSONArray.length();
        for (int index = 0; index < size; index++) {
            objectJSONObject = externalLayoutsJSONArray.getJSONObject(index);
            this.externalLayoutList.add(new GDExternalLayout(objectJSONObject));
        }
        this.logUtil.putF(jstr(this.EXTERNAL_LAYOUT) ~ jstr(this.externalLayoutList.size()), this, this.LOAD);
    }
}

