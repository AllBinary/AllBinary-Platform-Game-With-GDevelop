/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDProject <- class(::JObject) {
    static jclassname = "GDProject";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    logUtil = null;
    LOAD = null;
    OBJECTS = null;
    VARIABLES = null;
    LAYOUTS = null;
    EXTERNAL_LAYOUT = null;
    gdIde = null;
    packageName = null;
    name = null;
    version = null;
    gameResolutionSize = null;
    maxFPS = 0;
    minFPS = 0;
    verticalSyncActivatedByDefault = false;
    scaleMode = null;
    adaptGameResolutionAtRuntime = false;
    sizeOnStartupMode = null;
    projectUuid = null;
    resourcesManager = null;
    objectList = null;
    variableList = null;
    layoutList = null;
    externalLayoutList = null;

    function initFields_GDProject() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.LOAD = "load";
        this.OBJECTS = "GDObjects: ";
        this.VARIABLES = "GDVariables: ";
        this.LAYOUTS = "GDLayouts: ";
        this.EXTERNAL_LAYOUT = "GDExternalLayouts: ";
        this.gdIde = ::GDIde().jinit_GDIde_0();
        this.packageName = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.version = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.gameResolutionSize = ::RectangleFactory.staticGet_SINGLETON();
        ;
        ;
        ;
        this.scaleMode = ::StringUtil.getInstance_0().EMPTY_STRING;
        ;
        this.sizeOnStartupMode = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.projectUuid = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.resourcesManager = ::GDResourcesManager.staticGet_NULL_GDRESOURCEMANAGER();
        this.objectList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.variableList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.layoutList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.externalLayoutList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_GDProject_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDProject();
        return this;
    }
    

    function load_1(gameAsConfiguration) {
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.gdIde.load_1(gameAsConfiguration);
        local properties = gameAsConfiguration.getJSONObject_1(gdProjectStrings.PROPERTIES);
        this.packageName = properties.getString_1(gdProjectStrings.PACKAGE_NAME);
        this.name = properties.getString_1(gdProjectStrings.NAME);
        this.version = properties.getString_1(gdProjectStrings.VERSION);
        local width = properties.getInt_1(gdProjectStrings.WINDOW_WIDTH);
        local height = properties.getInt_1(gdProjectStrings.WINDOW_HEIGHT);
        this.gameResolutionSize = ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, width, height);
        this.maxFPS = properties.getInt_1(gdProjectStrings.MAX_FPS);
        this.minFPS = properties.getInt_1(gdProjectStrings.MIN_FPS);
        this.verticalSyncActivatedByDefault = properties.getBoolean_1(gdProjectStrings.VERTICAL_SYNC);
        this.scaleMode = properties.getString_1(gdProjectStrings.SCALE_MODE);
        this.adaptGameResolutionAtRuntime = (properties.has_1(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME) && properties.getBoolean_1(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME));
        this.sizeOnStartupMode = properties.getString_1(gdProjectStrings.SIZE_ON_STARTUP_MODE);
        this.projectUuid = (properties.has_1(gdProjectStrings.PROJECT_UUID) ? properties.getString_1(gdProjectStrings.PROJECT_UUID) : ::StringUtil.getInstance_0().EMPTY_STRING);
        local resourceJSONObject = gameAsConfiguration.getJSONObject_1(gdProjectStrings.RESOURCES);
        this.resourcesManager = ::GDResourcesManager().jinit_GDResourcesManager_1(resourceJSONObject);
        local objectFactory = ::GDObjectFactory.getInstance_0();
        local objectJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.OBJECTS);
        local size = ::jcall(objectJSONArray, "length_0");
        local objectJSONObject = null;
        for (local index = 0; (index < size); index++) {
            objectJSONObject = objectJSONArray.getJSONObject_1(index);
            this.objectList.add_1(objectFactory.create_1(objectJSONObject));
        }
        this.logUtil.putF_3((this.OBJECTS + ::jstr(this.objectList.size_0())), this, this.LOAD);
        local variableJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.VARIABLES);
        size = ::jcall(variableJSONArray, "length_0");
        for (local index = 0; (index < size); index++) {
            this.variableList.add_1(::GDVariable().jinit_GDVariable_1(variableJSONArray.getJSONObject_1(index)));
        }
        this.logUtil.putF_3((this.VARIABLES + ::jstr(this.variableList.size_0())), this, this.LOAD);
        local layoutsJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.LAYOUTS);
        size = ::jcall(layoutsJSONArray, "length_0");
        for (local index = 0; (index < size); index++) {
            objectJSONObject = layoutsJSONArray.getJSONObject_1(index);
            this.layoutList.add_1(::GDLayout().jinit_GDLayout_1(objectJSONObject));
        }
        this.logUtil.putF_3((this.LAYOUTS + ::jstr(this.layoutList.size_0())), this, this.LOAD);
        local externalLayoutsJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.EXTERNAL_LAYOUTS);
        size = ::jcall(externalLayoutsJSONArray, "length_0");
        for (local index = 0; (index < size); index++) {
            objectJSONObject = externalLayoutsJSONArray.getJSONObject_1(index);
            this.externalLayoutList.add_1(::GDExternalLayout().jinit_GDExternalLayout_1(objectJSONObject));
        }
        this.logUtil.putF_3((this.EXTERNAL_LAYOUT + ::jstr(this.externalLayoutList.size_0())), this, this.LOAD);
    }
}


