// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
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
        
        
        
        
        JavaRc.store(&this.author, Inheritance.upcast(?*String, Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        JavaRc.store(&this.packageName, Inheritance.upcast(?*String, Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        JavaRc.store(&this.orientation, Inheritance.upcast(?*String, Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        
        JavaRc.store(&this.latestCompilationDirectory, Inheritance.upcast(?*String, Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        JavaRc.store(&this.platformSpecificAssets, Inheritance.upcast(?*JSONObject, (jclinit_N66085: { if (Inheritance.initialize(JSONObject)) return; break :jclinit_N66085 Inheritance.Declaring(JSONObject, "NULL_JSONOBJECT").NULL_JSONOBJECT; })));
        JavaRc.store(&this.loadingScreen, Inheritance.upcast(?*JSONObject, (jclinit_N66135: { if (Inheritance.initialize(JSONObject)) return; break :jclinit_N66135 Inheritance.Declaring(JSONObject, "NULL_JSONOBJECT").NULL_JSONOBJECT; })));
        JavaRc.store(&this.extensionProperties, Inheritance.upcast(?*JSONArray, (jclinit_N66189: { if (Inheritance.initialize(JSONArray)) return; break :jclinit_N66189 Inheritance.Declaring(JSONArray, "NULL_JSONARRAY").NULL_JSONARRAY; })));
        JavaRc.store(&this.currentPlatformName, Inheritance.upcast(?*String, Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        JavaRc.store(&this.platforms, Inheritance.upcast(?*JSONArray, (jclinit_N66304: { if (Inheritance.initialize(JSONArray)) return; break :jclinit_N66304 Inheritance.Declaring(JSONArray, "NULL_JSONARRAY").NULL_JSONARRAY; })));
        JavaRc.store(&this.objectsGroups, Inheritance.upcast(?*JSONArray, (jclinit_N66354: { if (Inheritance.initialize(JSONArray)) return; break :jclinit_N66354 Inheritance.Declaring(JSONArray, "NULL_JSONARRAY").NULL_JSONARRAY; })));
        JavaRc.store(&this.externalEvents, Inheritance.upcast(?*JSONArray, (jclinit_N66404: { if (Inheritance.initialize(JSONArray)) return; break :jclinit_N66404 Inheritance.Declaring(JSONArray, "NULL_JSONARRAY").NULL_JSONARRAY; })));
        JavaRc.store(&this.eventsFunctionsExtensions, Inheritance.upcast(?*JSONArray, (jclinit_N66454: { if (Inheritance.initialize(JSONArray)) return; break :jclinit_N66454 Inheritance.Declaring(JSONArray, "NULL_JSONARRAY").NULL_JSONARRAY; })));
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    // throws JSONException
    pub fn load(self: *Self, gameAsConfiguration: ?*JSONObject) void {
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, (Inheritance.jx(GDProjectStrings.getInstance()) orelse return));
        const versionJSONObject: ?*JSONObject = Inheritance.upcast(?*JSONObject, (Inheritance.jx((gameAsConfiguration orelse { Inheritance.raiseNull(); return; }).getJSONObject(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "GD_VERSION").*))) orelse return));
        self.major = (Inheritance.jx((versionJSONObject orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "MAJOR").*))) orelse return);
        self.minor = (Inheritance.jx((versionJSONObject orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "MINOR").*))) orelse return);
        self.build = (Inheritance.jx((versionJSONObject orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "BUILD").*))) orelse return);
        self.revision = (Inheritance.jx((versionJSONObject orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "REVISION").*))) orelse return);
        const propertiesJSONObject: ?*JSONObject = Inheritance.upcast(?*JSONObject, (Inheritance.jx((gameAsConfiguration orelse { Inheritance.raiseNull(); return; }).getJSONObject(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PROPERTIES").*))) orelse return));
        JavaRc.store(&self.author, Inheritance.upcast(@TypeOf(self.author), (Inheritance.jx((propertiesJSONObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "AUTHOR").*))) orelse return)));
        JavaRc.store(&self.packageName, Inheritance.upcast(@TypeOf(self.packageName), (Inheritance.jx((propertiesJSONObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PACKAGE_NAME").*))) orelse return)));
        JavaRc.store(&self.orientation, Inheritance.upcast(@TypeOf(self.orientation), (Inheritance.jx((propertiesJSONObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "ORIENTATION").*))) orelse return)));
        self.folderProject = (Inheritance.jx((propertiesJSONObject orelse { Inheritance.raiseNull(); return; }).getBoolean(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "FOLDER_PROJECT").*))) orelse return);
        JavaRc.store(&self.latestCompilationDirectory, Inheritance.upcast(@TypeOf(self.latestCompilationDirectory), (Inheritance.jx((propertiesJSONObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "LATEST_COMPILATION_DIRECTORY").*))) orelse return)));
        JavaRc.store(&self.platformSpecificAssets, Inheritance.upcast(@TypeOf(self.platformSpecificAssets), (Inheritance.jx((propertiesJSONObject orelse { Inheritance.raiseNull(); return; }).getJSONObject(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PLATFORM_SPECIFIC_ASSETS").*))) orelse return)));
        JavaRc.store(&self.loadingScreen, Inheritance.upcast(@TypeOf(self.loadingScreen), (Inheritance.jx((propertiesJSONObject orelse { Inheritance.raiseNull(); return; }).getJSONObject(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "LOADING_SCREEN").*))) orelse return)));
        JavaRc.store(&self.extensionProperties, Inheritance.upcast(@TypeOf(self.extensionProperties), (if ((Inheritance.jx((propertiesJSONObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "EXTENSION_PROPERTIES").*))) orelse return)) Inheritance.toObject((Inheritance.jx((propertiesJSONObject orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "EXTENSION_PROPERTIES").*))) orelse return)) else Inheritance.toObject(JavaRc.rd((jclinit_N67645: { if (Inheritance.initialize(JSONArray)) return; break :jclinit_N67645 Inheritance.Declaring(JSONArray, "NULL_JSONARRAY").NULL_JSONARRAY; }))))));
        JavaRc.store(&self.currentPlatformName, Inheritance.upcast(@TypeOf(self.currentPlatformName), (Inheritance.jx((propertiesJSONObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "CURRENT_PLATFORM").*))) orelse return)));
        JavaRc.store(&self.platforms, Inheritance.upcast(@TypeOf(self.platforms), (Inheritance.jx((propertiesJSONObject orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PLATFORMS").*))) orelse return)));
        JavaRc.store(&self.objectsGroups, Inheritance.upcast(@TypeOf(self.objectsGroups), (Inheritance.jx((gameAsConfiguration orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "OBJECT_GROUPS").*))) orelse return)));
        JavaRc.store(&self.externalEvents, Inheritance.upcast(@TypeOf(self.externalEvents), (Inheritance.jx((gameAsConfiguration orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "EXTERNAL_EVENTS").*))) orelse return)));
        JavaRc.store(&self.eventsFunctionsExtensions, Inheritance.upcast(@TypeOf(self.eventsFunctionsExtensions), (Inheritance.jx((gameAsConfiguration orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "EVENTS_FUNCTIONS_EXTENSIONS").*))) orelse return)));
    }
};

