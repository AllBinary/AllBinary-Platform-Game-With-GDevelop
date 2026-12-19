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
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONException = @import("org/json/JSONException.zig").JSONException;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;

pub const GDIde = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDIde";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    major: i32 = 0,
    minor: i32 = 0,
    build: i32 = 0,
    revision: i32 = 0,
    author: ?*String = null,
    packageName: ?*String = null,
    orientation: ?*String = null,
    folderProject: bool = false,
    latestCompilationDirectory: ?*String = null,
    platformSpecificAssets: ?*JSONObject = null,
    loadingScreen: ?*JSONObject = null,
    extensionProperties: ?*JSONArray = null,
    currentPlatformName: ?*String = null,
    platforms: ?*JSONArray = null,
    objectsGroups: ?*JSONArray = null,
    externalEvents: ?*JSONArray = null,
    eventsFunctionsExtensions: ?*JSONArray = null,

    fn initFields(this: *Self) void {
        this.major = 0;
        this.minor = 0;
        this.build = 0;
        this.revision = 0;
        this.author = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.packageName = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.orientation = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.folderProject = false;
        this.latestCompilationDirectory = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.platformSpecificAssets = Inheritance.upcast(?*JSONObject, (jclinit_N66038: { Inheritance.clinit(JSONObject); break :jclinit_N66038 Inheritance.Declaring(JSONObject, "NULL_JSONOBJECT").NULL_JSONOBJECT; }));
        this.loadingScreen = Inheritance.upcast(?*JSONObject, (jclinit_N66084: { Inheritance.clinit(JSONObject); break :jclinit_N66084 Inheritance.Declaring(JSONObject, "NULL_JSONOBJECT").NULL_JSONOBJECT; }));
        this.extensionProperties = Inheritance.upcast(?*JSONArray, (jclinit_N66134: { Inheritance.clinit(JSONArray); break :jclinit_N66134 Inheritance.Declaring(JSONArray, "NULL_JSONARRAY").NULL_JSONARRAY; }));
        this.currentPlatformName = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.platforms = Inheritance.upcast(?*JSONArray, (jclinit_N66234: { Inheritance.clinit(JSONArray); break :jclinit_N66234 Inheritance.Declaring(JSONArray, "NULL_JSONARRAY").NULL_JSONARRAY; }));
        this.objectsGroups = Inheritance.upcast(?*JSONArray, (jclinit_N66280: { Inheritance.clinit(JSONArray); break :jclinit_N66280 Inheritance.Declaring(JSONArray, "NULL_JSONARRAY").NULL_JSONARRAY; }));
        this.externalEvents = Inheritance.upcast(?*JSONArray, (jclinit_N66326: { Inheritance.clinit(JSONArray); break :jclinit_N66326 Inheritance.Declaring(JSONArray, "NULL_JSONARRAY").NULL_JSONARRAY; }));
        this.eventsFunctionsExtensions = Inheritance.upcast(?*JSONArray, (jclinit_N66372: { Inheritance.clinit(JSONArray); break :jclinit_N66372 Inheritance.Declaring(JSONArray, "NULL_JSONARRAY").NULL_JSONARRAY; }));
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
        const versionJSONObject: ?*JSONObject = Inheritance.upcast(?*JSONObject, Inheritance.call(gameAsConfiguration.?, "getJSONObject", .{ Inheritance.fieldPointer(gdProjectStrings.?, "GD_VERSION").* }));
        self.major = Inheritance.call(versionJSONObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "MAJOR").* });
        self.minor = Inheritance.call(versionJSONObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "MINOR").* });
        self.build = Inheritance.call(versionJSONObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "BUILD").* });
        self.revision = Inheritance.call(versionJSONObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "REVISION").* });
        const propertiesJSONObject: ?*JSONObject = Inheritance.upcast(?*JSONObject, Inheritance.call(gameAsConfiguration.?, "getJSONObject", .{ Inheritance.fieldPointer(gdProjectStrings.?, "PROPERTIES").* }));
        self.author = Inheritance.upcast(@TypeOf(self.author), Inheritance.call(propertiesJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "AUTHOR").* }));
        self.packageName = Inheritance.upcast(@TypeOf(self.packageName), Inheritance.call(propertiesJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "PACKAGE_NAME").* }));
        self.orientation = Inheritance.upcast(@TypeOf(self.orientation), Inheritance.call(propertiesJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "ORIENTATION").* }));
        self.folderProject = Inheritance.call(propertiesJSONObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "FOLDER_PROJECT").* });
        self.latestCompilationDirectory = Inheritance.upcast(@TypeOf(self.latestCompilationDirectory), Inheritance.call(propertiesJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "LATEST_COMPILATION_DIRECTORY").* }));
        self.platformSpecificAssets = Inheritance.upcast(@TypeOf(self.platformSpecificAssets), Inheritance.call(propertiesJSONObject.?, "getJSONObject", .{ Inheritance.fieldPointer(gdProjectStrings.?, "PLATFORM_SPECIFIC_ASSETS").* }));
        self.loadingScreen = Inheritance.upcast(@TypeOf(self.loadingScreen), Inheritance.call(propertiesJSONObject.?, "getJSONObject", .{ Inheritance.fieldPointer(gdProjectStrings.?, "LOADING_SCREEN").* }));
        self.extensionProperties = Inheritance.upcast(@TypeOf(self.extensionProperties), Inheritance.call(propertiesJSONObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EXTENSION_PROPERTIES").* }));
        self.currentPlatformName = Inheritance.upcast(@TypeOf(self.currentPlatformName), Inheritance.call(propertiesJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "CURRENT_PLATFORM").* }));
        self.platforms = Inheritance.upcast(@TypeOf(self.platforms), Inheritance.call(propertiesJSONObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "PLATFORMS").* }));
        self.objectsGroups = Inheritance.upcast(@TypeOf(self.objectsGroups), Inheritance.call(gameAsConfiguration.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "OBJECT_GROUPS").* }));
        self.externalEvents = Inheritance.upcast(@TypeOf(self.externalEvents), Inheritance.call(gameAsConfiguration.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EXTERNAL_EVENTS").* }));
        self.eventsFunctionsExtensions = Inheritance.upcast(@TypeOf(self.eventsFunctionsExtensions), Inheritance.call(gameAsConfiguration.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EVENTS_FUNCTIONS_EXTENSIONS").* }));
    }
};

