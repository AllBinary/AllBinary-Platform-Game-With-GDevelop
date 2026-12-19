// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const RectangleFactory = @import("org/allbinary/graphics/RectangleFactory.zig").RectangleFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONException = @import("org/json/JSONException.zig").JSONException;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDExternalLayout = @import("org/allbinary/gdevelop/json/GDExternalLayout.zig").GDExternalLayout;
const GDIde = @import("org/allbinary/gdevelop/json/GDIde.zig").GDIde;
const GDLayout = @import("org/allbinary/gdevelop/json/GDLayout.zig").GDLayout;
const GDObjectFactory = @import("org/allbinary/gdevelop/json/GDObjectFactory.zig").GDObjectFactory;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const GDResourcesManager = @import("org/allbinary/gdevelop/json/GDResourcesManager.zig").GDResourcesManager;
const GDVariable = @import("org/allbinary/gdevelop/json/GDVariable.zig").GDVariable;

pub const GDProject = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDProject";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    LOAD: ?*String = null,
    OBJECTS: ?*String = null,
    VARIABLES: ?*String = null,
    LAYOUTS: ?*String = null,
    EXTERNAL_LAYOUT: ?*String = null,
    gdIde: ?*GDIde = null,
    packageName: ?*String = null,
    name: ?*String = null,
    version: ?*String = null,
    gameResolutionSize: ?*Rectangle = null,
    maxFPS: i32 = 0,
    minFPS: i32 = 0,
    verticalSyncActivatedByDefault: bool = false,
    scaleMode: ?*String = null,
    adaptGameResolutionAtRuntime: bool = false,
    sizeOnStartupMode: ?*String = null,
    projectUuid: ?*String = null,
    resourcesManager: ?*GDResourcesManager = null,
    objectList: ?*BasicArrayList = null,
    variableList: ?*BasicArrayList = null,
    layoutList: ?*BasicArrayList = null,
    externalLayoutList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.LOAD = String.literal("load");
        this.OBJECTS = String.literal("GDObjects: ");
        this.VARIABLES = String.literal("GDVariables: ");
        this.LAYOUTS = String.literal("GDLayouts: ");
        this.EXTERNAL_LAYOUT = String.literal("GDExternalLayouts: ");
        this.gdIde = GDIde.create();
        this.packageName = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.name = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.version = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.gameResolutionSize = Inheritance.upcast(?*Rectangle, (jclinit_N66300: { Inheritance.clinit(RectangleFactory); break :jclinit_N66300 Inheritance.Declaring(RectangleFactory, "SINGLETON").SINGLETON; }));
        this.maxFPS = 0;
        this.minFPS = 0;
        this.verticalSyncActivatedByDefault = false;
        this.scaleMode = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.adaptGameResolutionAtRuntime = false;
        this.sizeOnStartupMode = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.projectUuid = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.resourcesManager = Inheritance.upcast(?*GDResourcesManager, (jclinit_N66612: { Inheritance.clinit(GDResourcesManager); break :jclinit_N66612 Inheritance.Declaring(GDResourcesManager, "NULL_GDRESOURCEMANAGER").NULL_GDRESOURCEMANAGER; }));
        this.objectList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.variableList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.layoutList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.externalLayoutList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    // throws JSONException
    pub fn load(self: *Self, gameAsConfiguration: ?*JSONObject) void {
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        _ = Inheritance.call(self.gdIde.?, "load", .{ gameAsConfiguration });
        const properties: ?*JSONObject = Inheritance.upcast(?*JSONObject, Inheritance.call(gameAsConfiguration.?, "getJSONObject", .{ Inheritance.fieldPointer(gdProjectStrings.?, "PROPERTIES").* }));
        self.packageName = Inheritance.upcast(@TypeOf(self.packageName), Inheritance.call(properties.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "PACKAGE_NAME").* }));
        self.name = Inheritance.upcast(@TypeOf(self.name), Inheritance.call(properties.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }));
        self.version = Inheritance.upcast(@TypeOf(self.version), Inheritance.call(properties.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VERSION").* }));
        const width: i32 = Inheritance.call(properties.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "WINDOW_WIDTH").* });
        const height: i32 = Inheritance.call(properties.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "WINDOW_HEIGHT").* });
        self.gameResolutionSize = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*, width, height });
        self.maxFPS = Inheritance.call(properties.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "MAX_FPS").* });
        self.minFPS = Inheritance.call(properties.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "MIN_FPS").* });
        self.verticalSyncActivatedByDefault = Inheritance.call(properties.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VERTICAL_SYNC").* });
        self.scaleMode = Inheritance.upcast(@TypeOf(self.scaleMode), Inheritance.call(properties.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "SCALE_MODE").* }));
        self.adaptGameResolutionAtRuntime = Inheritance.call(properties.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "ADAPT_GAME_RESOLUTION_AT_RUNTIME").* });
        self.sizeOnStartupMode = Inheritance.upcast(@TypeOf(self.sizeOnStartupMode), Inheritance.call(properties.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "SIZE_ON_STARTUP_MODE").* }));
        self.projectUuid = Inheritance.upcast(@TypeOf(self.projectUuid), Inheritance.call(properties.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "PROJECT_UUID").* }));
        const resourceJSONObject: ?*JSONObject = Inheritance.upcast(?*JSONObject, Inheritance.call(gameAsConfiguration.?, "getJSONObject", .{ Inheritance.fieldPointer(gdProjectStrings.?, "RESOURCES").* }));
        self.resourcesManager = Inheritance.callStatic(GDResourcesManager, "create1", .{ resourceJSONObject });
        const objectFactory: ?*GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, GDObjectFactory.getInstance());
        const objectJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(gameAsConfiguration.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "OBJECTS").* }));
        var size: i32 = Inheritance.call(objectJSONArray.?, "length", .{  });
        var objectJSONObject: ?*JSONObject = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            objectJSONObject = Inheritance.upcast(@TypeOf(objectJSONObject), Inheritance.call(objectJSONArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(self.objectList.?, "add", .{ Inheritance.call(objectFactory.?, "create_Method", .{ objectJSONObject }) });
            }
        }
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(self.OBJECTS, Inheritance.call(self.objectList.?, "size", .{  })), self, self.LOAD });
        const variableJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(gameAsConfiguration.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VARIABLES").* }));
        size = Inheritance.call(variableJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(self.variableList.?, "add", .{ Inheritance.callStatic(GDVariable, "create1", .{ Inheritance.call(variableJSONArray.?, "getJSONObject", .{ index }) }) });
            }
        }
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(self.VARIABLES, Inheritance.call(self.variableList.?, "size", .{  })), self, self.LOAD });
        const layoutsJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(gameAsConfiguration.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "LAYOUTS").* }));
        size = Inheritance.call(layoutsJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            objectJSONObject = Inheritance.upcast(@TypeOf(objectJSONObject), Inheritance.call(layoutsJSONArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(self.layoutList.?, "add", .{ Inheritance.callStatic(GDLayout, "create1", .{ objectJSONObject }) });
            }
        }
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(self.LAYOUTS, Inheritance.call(self.layoutList.?, "size", .{  })), self, self.LOAD });
        const externalLayoutsJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(gameAsConfiguration.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EXTERNAL_LAYOUTS").* }));
        size = Inheritance.call(externalLayoutsJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            objectJSONObject = Inheritance.upcast(@TypeOf(objectJSONObject), Inheritance.call(externalLayoutsJSONArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(self.externalLayoutList.?, "add", .{ Inheritance.callStatic(GDExternalLayout, "create1", .{ objectJSONObject }) });
            }
        }
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(self.EXTERNAL_LAYOUT, Inheritance.call(self.externalLayoutList.?, "size", .{  })), self, self.LOAD });
    }
};

