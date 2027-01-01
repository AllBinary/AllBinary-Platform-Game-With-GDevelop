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
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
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
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.LOAD, String.literal("load"));
        JavaRc.store(&this.OBJECTS, String.literal("GDObjects: "));
        JavaRc.store(&this.VARIABLES, String.literal("GDVariables: "));
        JavaRc.store(&this.LAYOUTS, String.literal("GDLayouts: "));
        JavaRc.store(&this.EXTERNAL_LAYOUT, String.literal("GDExternalLayouts: "));
        JavaRc.store(&this.gdIde, (Inheritance.jx(GDIde.create()) orelse return));
        JavaRc.store(&this.packageName, Inheritance.upcast(?*String, Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        JavaRc.store(&this.name, Inheritance.upcast(?*String, Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        JavaRc.store(&this.version, Inheritance.upcast(?*String, Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        JavaRc.store(&this.gameResolutionSize, Inheritance.upcast(?*Rectangle, (jclinit_N66358: { if (Inheritance.initialize(RectangleFactory)) return; break :jclinit_N66358 Inheritance.Declaring(RectangleFactory, "SINGLETON").SINGLETON; })));
        
        
        
        JavaRc.store(&this.scaleMode, Inheritance.upcast(?*String, Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        
        JavaRc.store(&this.sizeOnStartupMode, Inheritance.upcast(?*String, Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        JavaRc.store(&this.projectUuid, Inheritance.upcast(?*String, Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        JavaRc.store(&this.resourcesManager, Inheritance.upcast(?*GDResourcesManager, (jclinit_N66707: { if (Inheritance.initialize(GDResourcesManager)) return; break :jclinit_N66707 Inheritance.Declaring(GDResourcesManager, "NULL_GDRESOURCEMANAGER").NULL_GDRESOURCEMANAGER; })));
        JavaRc.store(&this.objectList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.variableList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.layoutList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.externalLayoutList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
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
        @setEvalBranchQuota(5168);
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, (Inheritance.jx(GDProjectStrings.getInstance()) orelse return));
        _ = (Inheritance.jx((JavaRc.rd(self.gdIde) orelse { Inheritance.raiseNull(); return; }).load(gameAsConfiguration)) orelse return);
        const properties: ?*JSONObject = Inheritance.upcast(?*JSONObject, (Inheritance.jx((gameAsConfiguration orelse { Inheritance.raiseNull(); return; }).getJSONObject(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PROPERTIES").*))) orelse return));
        JavaRc.store(&self.packageName, Inheritance.upcast(@TypeOf(self.packageName), (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PACKAGE_NAME").*))) orelse return)));
        JavaRc.store(&self.name, Inheritance.upcast(@TypeOf(self.name), (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "NAME").*))) orelse return)));
        JavaRc.store(&self.version, Inheritance.upcast(@TypeOf(self.version), (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "VERSION").*))) orelse return)));
        const width: i32 = (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "WINDOW_WIDTH").*))) orelse return);
        const height: i32 = (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "WINDOW_HEIGHT").*))) orelse return);
        JavaRc.store(&self.gameResolutionSize, (Inheritance.jx(Rectangle.create3(JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(PointFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "ZERO_ZERO").*), width, height)) orelse return));
        self.maxFPS = (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "MAX_FPS").*))) orelse return);
        self.minFPS = (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "MIN_FPS").*))) orelse return);
        self.verticalSyncActivatedByDefault = (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getBoolean(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "VERTICAL_SYNC").*))) orelse return);
        JavaRc.store(&self.scaleMode, Inheritance.upcast(@TypeOf(self.scaleMode), (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "SCALE_MODE").*))) orelse return)));
        self.adaptGameResolutionAtRuntime = ((Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "ADAPT_GAME_RESOLUTION_AT_RUNTIME").*))) orelse return) and (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getBoolean(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "ADAPT_GAME_RESOLUTION_AT_RUNTIME").*))) orelse return));
        JavaRc.store(&self.sizeOnStartupMode, Inheritance.upcast(@TypeOf(self.sizeOnStartupMode), (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "SIZE_ON_STARTUP_MODE").*))) orelse return)));
        JavaRc.store(&self.projectUuid, Inheritance.upcast(@TypeOf(self.projectUuid), (if ((Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PROJECT_UUID").*))) orelse return)) (Inheritance.jx((properties orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PROJECT_UUID").*))) orelse return) else JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*))));
        const resourceJSONObject: ?*JSONObject = Inheritance.upcast(?*JSONObject, (Inheritance.jx((gameAsConfiguration orelse { Inheritance.raiseNull(); return; }).getJSONObject(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "RESOURCES").*))) orelse return));
        JavaRc.store(&self.resourcesManager, (Inheritance.jx(GDResourcesManager.create1(resourceJSONObject)) orelse return));
        const objectFactory: ?*GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, (Inheritance.jx(GDObjectFactory.getInstance()) orelse return));
        const objectJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (Inheritance.jx((gameAsConfiguration orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "OBJECTS").*))) orelse return));
        var size: i32 = (Inheritance.jx((objectJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
        var objectJSONObject: ?*JSONObject = null;
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N68693 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68693);
            objectJSONObject = JavaRc.hold(jrcl_N68693 - 1, Inheritance.upcast(@TypeOf(objectJSONObject), (Inheritance.jx((objectJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return)));
            _ = (Inheritance.jx(jcall_N68765: { const jcall_N68765_jo = JavaRc.rd(self.objectList); const jcall_N68765_ja = .{ (Inheritance.jx(Inheritance.call((objectFactory orelse { Inheritance.raiseNull(); return; }), "create_Method", .{ objectJSONObject })) orelse return) }; break :jcall_N68765 Inheritance.call((jcall_N68765_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N68765_ja); }) orelse return);
            }
        }
        _ = (Inheritance.jx(jcall_N68916: { const jcall_N68916_jo = JavaRc.rd(self.logUtil); const jcall_N68916_ja = .{ String.plus(JavaRc.rd(self.OBJECTS), (Inheritance.jx((JavaRc.rd(self.objectList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return)), self, JavaRc.rd(self.LOAD) }; break :jcall_N68916 Inheritance.call((jcall_N68916_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N68916_ja); }) orelse return);
        const variableJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (Inheritance.jx((gameAsConfiguration orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "VARIABLES").*))) orelse return));
        size = (Inheritance.jx((variableJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N69154 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69154);
            _ = (Inheritance.jx(jcall_N69166: { const jcall_N69166_jo = JavaRc.rd(self.variableList); const jcall_N69166_ja = .{ (Inheritance.jx(GDVariable.create1((Inheritance.jx((variableJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return))) orelse return) }; break :jcall_N69166 Inheritance.call((jcall_N69166_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N69166_ja); }) orelse return);
            }
        }
        _ = (Inheritance.jx(jcall_N69341: { const jcall_N69341_jo = JavaRc.rd(self.logUtil); const jcall_N69341_ja = .{ String.plus(JavaRc.rd(self.VARIABLES), (Inheritance.jx((JavaRc.rd(self.variableList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return)), self, JavaRc.rd(self.LOAD) }; break :jcall_N69341 Inheritance.call((jcall_N69341_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N69341_ja); }) orelse return);
        const layoutsJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (Inheritance.jx((gameAsConfiguration orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "LAYOUTS").*))) orelse return));
        size = (Inheritance.jx((layoutsJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N69579 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69579);
            objectJSONObject = JavaRc.hold(jrcl_N69579 - 1, Inheritance.upcast(@TypeOf(objectJSONObject), (Inheritance.jx((layoutsJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return)));
            _ = (Inheritance.jx(jcall_N69651: { const jcall_N69651_jo = JavaRc.rd(self.layoutList); const jcall_N69651_ja = .{ (Inheritance.jx(GDLayout.create1(objectJSONObject)) orelse return) }; break :jcall_N69651 Inheritance.call((jcall_N69651_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N69651_ja); }) orelse return);
            }
        }
        _ = (Inheritance.jx(jcall_N69797: { const jcall_N69797_jo = JavaRc.rd(self.logUtil); const jcall_N69797_ja = .{ String.plus(JavaRc.rd(self.LAYOUTS), (Inheritance.jx((JavaRc.rd(self.layoutList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return)), self, JavaRc.rd(self.LOAD) }; break :jcall_N69797 Inheritance.call((jcall_N69797_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N69797_ja); }) orelse return);
        const externalLayoutsJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (Inheritance.jx((gameAsConfiguration orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "EXTERNAL_LAYOUTS").*))) orelse return));
        size = (Inheritance.jx((externalLayoutsJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N70035 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70035);
            objectJSONObject = JavaRc.hold(jrcl_N70035 - 1, Inheritance.upcast(@TypeOf(objectJSONObject), (Inheritance.jx((externalLayoutsJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return)));
            _ = (Inheritance.jx(jcall_N70107: { const jcall_N70107_jo = JavaRc.rd(self.externalLayoutList); const jcall_N70107_ja = .{ (Inheritance.jx(GDExternalLayout.create1(objectJSONObject)) orelse return) }; break :jcall_N70107 Inheritance.call((jcall_N70107_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N70107_ja); }) orelse return);
            }
        }
        _ = jcall_N70253: { const jcall_N70253_jo = JavaRc.rd(self.logUtil); const jcall_N70253_ja = .{ String.plus(JavaRc.rd(self.EXTERNAL_LAYOUT), (Inheritance.jx((JavaRc.rd(self.externalLayoutList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return)), self, JavaRc.rd(self.LOAD) }; break :jcall_N70253 Inheritance.call((jcall_N70253_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N70253_ja); };
    }
};

