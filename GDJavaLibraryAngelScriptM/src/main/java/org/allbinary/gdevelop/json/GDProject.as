/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDProject : JObjectBase
{
    LogUtil@ logUtil;
    string LOAD_GDProject;
    string OBJECTS_GDProject;
    string VARIABLES_GDProject;
    string LAYOUTS_GDProject;
    string EXTERNAL_LAYOUT_GDProject;
    GDIde@ gdIde;
    string packageName;
    string name;
    string version;
    Rectangle@ gameResolutionSize;
    int maxFPS;
    int minFPS;
    bool verticalSyncActivatedByDefault;
    string scaleMode;
    bool adaptGameResolutionAtRuntime;
    string sizeOnStartupMode;
    string projectUuid;
    GDResourcesManager@ resourcesManager;
    BasicArrayList@ objectList;
    BasicArrayList@ variableList;
    BasicArrayList@ layoutList;
    BasicArrayList@ externalLayoutList;

    // Java field initializers run after the super constructor
    void jfields_GDProject()
    {
    @this.logUtil = LogUtil::getInstance();
    this.LOAD_GDProject = "load";
    this.OBJECTS_GDProject = "GDObjects: ";
    this.VARIABLES_GDProject = "GDVariables: ";
    this.LAYOUTS_GDProject = "GDLayouts: ";
    this.EXTERNAL_LAYOUT_GDProject = "GDExternalLayouts: ";
    @this.gdIde = GDIde().jinit_GDIde();
    this.packageName = StringUtil::getInstance().EMPTY_STRING;
    this.name = StringUtil::getInstance().EMPTY_STRING;
    this.version = StringUtil::getInstance().EMPTY_STRING;
    @this.gameResolutionSize = RectangleFactory::SINGLETON;
    
    
    
    this.scaleMode = StringUtil::getInstance().EMPTY_STRING;
    
    this.sizeOnStartupMode = StringUtil::getInstance().EMPTY_STRING;
    this.projectUuid = StringUtil::getInstance().EMPTY_STRING;
    @this.resourcesManager = GDResourcesManager::NULL_GDRESOURCEMANAGER;
    @this.objectList = BasicArrayListD().jinit_BasicArrayListD();
    @this.variableList = BasicArrayListD().jinit_BasicArrayListD();
    @this.layoutList = BasicArrayListD().jinit_BasicArrayListD();
    @this.externalLayoutList = BasicArrayListD().jinit_BasicArrayListD();
    }

    GDProject@ jinit_GDProject()
    {
        this.jfields_GDProject();
        return this;
    }
    

    void load(JSONObject@ gameAsConfiguration)
    {
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.gdIde.load(gameAsConfiguration);
        JSONObject@ properties = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES);
        this.packageName = properties.getString(gdProjectStrings.PACKAGE_NAME);
        this.name = properties.getString(gdProjectStrings.NAME);
        this.version = properties.getString(gdProjectStrings.VERSION);
        int width = properties.getInt(gdProjectStrings.WINDOW_WIDTH);
        int height = properties.getInt(gdProjectStrings.WINDOW_HEIGHT);
        @this.gameResolutionSize = Rectangle().jinit_Rectangle(PointFactory::getInstance().ZERO_ZERO, width, height);
        this.maxFPS = properties.getInt(gdProjectStrings.MAX_FPS);
        this.minFPS = properties.getInt(gdProjectStrings.MIN_FPS);
        this.verticalSyncActivatedByDefault = properties.getBoolean(gdProjectStrings.VERTICAL_SYNC);
        this.scaleMode = properties.getString(gdProjectStrings.SCALE_MODE);
        this.adaptGameResolutionAtRuntime = properties.has(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME) && properties.getBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME);
        this.sizeOnStartupMode = properties.getString(gdProjectStrings.SIZE_ON_STARTUP_MODE);
        this.projectUuid = (properties.has(gdProjectStrings.PROJECT_UUID) ? properties.getString(gdProjectStrings.PROJECT_UUID) : StringUtil::getInstance().EMPTY_STRING);
        JSONObject@ resourceJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.RESOURCES);
        @this.resourcesManager = GDResourcesManager().jinit_GDResourcesManager(resourceJSONObject);
        GDObjectFactory@ objectFactory = GDObjectFactory::getInstance();
        JSONArray@ objectJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECTS);
        int size = objectJSONArray.length();
        JSONObject@ objectJSONObject;
        for (int index = 0; index < size; index++) {
            @objectJSONObject = objectJSONArray.getJSONObject(index);
            this.objectList.add(objectFactory.create(objectJSONObject));
        }
        this.logUtil.putF(this.OBJECTS_GDProject + jstr(this.objectList.size()), this, this.LOAD_GDProject);
        JSONArray@ variableJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.VARIABLES);
        size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.variableList.add(GDVariable().jinit_GDVariable(variableJSONArray.getJSONObject(index)));
        }
        this.logUtil.putF(this.VARIABLES_GDProject + jstr(this.variableList.size()), this, this.LOAD_GDProject);
        JSONArray@ layoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.LAYOUTS);
        size = layoutsJSONArray.length();
        for (int index = 0; index < size; index++) {
            @objectJSONObject = layoutsJSONArray.getJSONObject(index);
            this.layoutList.add(GDLayout().jinit_GDLayout(objectJSONObject));
        }
        this.logUtil.putF(this.LAYOUTS_GDProject + jstr(this.layoutList.size()), this, this.LOAD_GDProject);
        JSONArray@ externalLayoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS);
        size = externalLayoutsJSONArray.length();
        for (int index = 0; index < size; index++) {
            @objectJSONObject = externalLayoutsJSONArray.getJSONObject(index);
            this.externalLayoutList.add(GDExternalLayout().jinit_GDExternalLayout(objectJSONObject));
        }
        this.logUtil.putF(this.EXTERNAL_LAYOUT_GDProject + jstr(this.externalLayoutList.size()), this, this.LOAD_GDProject);
    }
}

