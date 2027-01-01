/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.json

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/RectangleFactory.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/json/JSONArray.dart';
import 'package:allbinary/org/json/JSONException.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDIde.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDResourcesManager.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDObjectFactory.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDVariable.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDLayout.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDExternalLayout.dart';

class GDProject {
    late LogUtil logUtil;
    late String LOAD;
    dynamic OBJECTS;
    dynamic VARIABLES;
    dynamic LAYOUTS;
    dynamic EXTERNAL_LAYOUT;
    late GDIde gdIde;
    late String packageName;
    late String name;
    late String version;
    late Rectangle gameResolutionSize;
    int maxFPS = 0;
    int minFPS = 0;
    bool verticalSyncActivatedByDefault = false;
    late String scaleMode;
    bool adaptGameResolutionAtRuntime = false;
    late String sizeOnStartupMode;
    late String projectUuid;
    late GDResourcesManager resourcesManager;
    late BasicArrayList objectList;
    late BasicArrayList variableList;
    late BasicArrayList layoutList;
    late BasicArrayList externalLayoutList;

    // Java field initializers run after the base constructor
    void initFieldsGDProject() {
    this.logUtil = LogUtil.getInstance();
    this.LOAD = "load";
    this.OBJECTS = "GDObjects: ";
    this.VARIABLES = "GDVariables: ";
    this.LAYOUTS = "GDLayouts: ";
    this.EXTERNAL_LAYOUT = "GDExternalLayouts: ";
    this.gdIde = GDIde();
    this.packageName = StringUtil.getInstance().EMPTY_STRING;
    this.name = StringUtil.getInstance().EMPTY_STRING;
    this.version = StringUtil.getInstance().EMPTY_STRING;
    this.gameResolutionSize = RectangleFactory.SINGLETON;
    this.maxFPS = 0;
    this.minFPS = 0;
    this.verticalSyncActivatedByDefault = false;
    this.scaleMode = StringUtil.getInstance().EMPTY_STRING;
    this.adaptGameResolutionAtRuntime = false;
    this.sizeOnStartupMode = StringUtil.getInstance().EMPTY_STRING;
    this.projectUuid = StringUtil.getInstance().EMPTY_STRING;
    this.resourcesManager = GDResourcesManager.NULL_GDRESOURCEMANAGER;
    this.objectList = BasicArrayListD();
    this.variableList = BasicArrayListD();
    this.layoutList = BasicArrayListD();
    this.externalLayoutList = BasicArrayListD();
    }

    GDProject() {
        this.initFieldsGDProject();
    }
    

    void load(JSONObject gameAsConfiguration) {
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.gdIde.load(gameAsConfiguration);
        final JSONObject properties = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES);
        this.packageName = properties.getString(gdProjectStrings.PACKAGE_NAME);
        this.name = properties.getString(gdProjectStrings.NAME);
        this.version = properties.getString(gdProjectStrings.VERSION);
        final int width = properties.getInt(gdProjectStrings.WINDOW_WIDTH);
        final int height = properties.getInt(gdProjectStrings.WINDOW_HEIGHT);
        this.gameResolutionSize = Rectangle(PointFactory.getInstance().ZERO_ZERO, width, height);
        this.maxFPS = properties.getInt(gdProjectStrings.MAX_FPS);
        this.minFPS = properties.getInt(gdProjectStrings.MIN_FPS);
        this.verticalSyncActivatedByDefault = properties.getBoolean(gdProjectStrings.VERTICAL_SYNC);
        this.scaleMode = properties.getString(gdProjectStrings.SCALE_MODE);
        this.adaptGameResolutionAtRuntime = properties.has(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME) && properties.getBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME);
        this.sizeOnStartupMode = properties.getString(gdProjectStrings.SIZE_ON_STARTUP_MODE);
        this.projectUuid = (properties.has(gdProjectStrings.PROJECT_UUID) ? properties.getString(gdProjectStrings.PROJECT_UUID) : StringUtil.getInstance().EMPTY_STRING);
        final JSONObject resourceJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.RESOURCES);
        this.resourcesManager = GDResourcesManager(resourceJSONObject);
        final GDObjectFactory objectFactory = GDObjectFactory.getInstance();
        final JSONArray objectJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECTS);
        int size = objectJSONArray.length();
        late JSONObject objectJSONObject;
        for (int index = 0; index < size; index++) {
            objectJSONObject = objectJSONArray.getJSONObject(index);
            this.objectList.add(objectFactory.create(objectJSONObject));
        }
        this.logUtil.putF(jstr(this.OBJECTS) + jstr(this.objectList.size()), this, this.LOAD);
        final JSONArray variableJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.VARIABLES);
        size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.variableList.add(GDVariable(variableJSONArray.getJSONObject(index)));
        }
        this.logUtil.putF(jstr(this.VARIABLES) + jstr(this.variableList.size()), this, this.LOAD);
        final JSONArray layoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.LAYOUTS);
        size = layoutsJSONArray.length();
        for (int index = 0; index < size; index++) {
            objectJSONObject = layoutsJSONArray.getJSONObject(index);
            this.layoutList.add(GDLayout(objectJSONObject));
        }
        this.logUtil.putF(jstr(this.LAYOUTS) + jstr(this.layoutList.size()), this, this.LOAD);
        final JSONArray externalLayoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS);
        size = externalLayoutsJSONArray.length();
        for (int index = 0; index < size; index++) {
            objectJSONObject = externalLayoutsJSONArray.getJSONObject(index);
            this.externalLayoutList.add(GDExternalLayout(objectJSONObject));
        }
        this.logUtil.putF(jstr(this.EXTERNAL_LAYOUT) + jstr(this.externalLayoutList.size()), this, this.LOAD);
    }
}

