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
const GDEvent = @import("org/allbinary/gdevelop/json/event/GDEvent.zig").GDEvent;
const GDEventFactory = @import("org/allbinary/gdevelop/json/event/builtin/GDEventFactory.zig").GDEventFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDBehavior = @import("org/allbinary/gdevelop/json/GDBehavior.zig").GDBehavior;
const GDInitialInstance = @import("org/allbinary/gdevelop/json/GDInitialInstance.zig").GDInitialInstance;
const GDLayer = @import("org/allbinary/gdevelop/json/GDLayer.zig").GDLayer;
const GDObjectFactory = @import("org/allbinary/gdevelop/json/GDObjectFactory.zig").GDObjectFactory;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const GDVariable = @import("org/allbinary/gdevelop/json/GDVariable.zig").GDVariable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDLayout = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDLayout";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    name: ?*String = null,
    basicColor: ?*BasicColor = null,
    title: ?*String = null,
    standardSortMethod: bool = false,
    stopSoundsOnStartup: bool = false,
    disableInputWhenNotFocused: bool = false,
    objectList: ?*BasicArrayList = null,
    initialInstanceList: ?*BasicArrayList = null,
    layerList: ?*BasicArrayList = null,
    variableList: ?*BasicArrayList = null,
    behaviorContentList: ?*BasicArrayList = null,
    eventList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
        this.title = null;
        
        
        
        this.objectList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.initialInstanceList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.layerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.variableList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.behaviorContentList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.eventList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }
    

    pub fn create1(jsonObject: ?*JSONObject) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(jsonObject);
        return this;
    }

    pub fn jinit1(this: *Self, jsonObject: ?*JSONObject) void {
        _ = &this;
        this.initFields();
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        this.name = Inheritance.upcast(@TypeOf(this.name), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }));
        this.basicColor = Inheritance.upcast(@TypeOf(this.basicColor), Inheritance.call(BasicColorFactory.getInstance().?, "createInstanceARGB", .{ Inheritance.fieldPointer(BasicColorUtil.getInstance().?, "ALPHA").*, Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "R").* }), Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "G_V").* }), Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "B").* }), this.name }));
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TITLE").* })) {
            this.title = Inheritance.upcast(@TypeOf(this.title), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TITLE").* }));
        } else {
            this.title = Inheritance.upcast(@TypeOf(this.title), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        }
        this.standardSortMethod = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "STANDARD_SORT_METHOD").* });
        this.stopSoundsOnStartup = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "STOP_SOUNDS_ON_STARTUP").* });
        this.disableInputWhenNotFocused = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "DISABLE_INPUT_WHEN_NOT_FOCUSED").* });
        const objectFactory: ?*GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, GDObjectFactory.getInstance());
        const objectJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "OBJECTS").* }));
        var size: i32 = Inheritance.call(objectJSONArray.?, "length", .{  });
        var nextJSONObject: ?*JSONObject = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(objectJSONArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(this.objectList.?, "add", .{ Inheritance.call(objectFactory.?, "create_Method", .{ nextJSONObject }) });
            }
        }
        const initialInstancesJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "INSTANCES").* }));
        size = Inheritance.call(initialInstancesJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(initialInstancesJSONArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(this.initialInstanceList.?, "add", .{ Inheritance.callStatic(GDInitialInstance, "create1", .{ nextJSONObject }) });
            }
        }
        const variableJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VARIABLES").* }));
        size = Inheritance.call(variableJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(this.variableList.?, "add", .{ Inheritance.callStatic(GDVariable, "create1", .{ Inheritance.call(variableJSONArray.?, "getJSONObject", .{ index }) }) });
            }
        }
        const layersJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "LAYERS").* }));
        size = Inheritance.call(layersJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(layersJSONArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(this.layerList.?, "add", .{ Inheritance.callStatic(GDLayer, "create1", .{ nextJSONObject }) });
            }
        }
        const behaviorsJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "BEHAVIORS_SHARED_DATA").* }));
        size = Inheritance.call(behaviorsJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(behaviorsJSONArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(this.behaviorContentList.?, "add", .{ Inheritance.callStatic(GDBehavior, "create1", .{ nextJSONObject }) });
            }
        }
        const eventFactory: ?*GDEventFactory = Inheritance.upcast(?*GDEventFactory, GDEventFactory.getInstance());
        const eventJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EVENTS").* }));
        size = Inheritance.call(eventJSONArray.?, "length", .{  });
        var event: ?*GDEvent = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            event = Inheritance.upcast(@TypeOf(event), Inheritance.call(eventFactory.?, "create_Method", .{ Inheritance.call(eventJSONArray.?, "getJSONObject", .{ index }) }));
            if (!Object.same(event, (jclinit_N68747: { Inheritance.clinit(GDEvent); break :jclinit_N68747 Inheritance.Declaring(GDEvent, "NULL_GDEVENT").NULL_GDEVENT; }))) {
                _ = Inheritance.call(this.eventList.?, "add", .{ event });
            } else {
                const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
                _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").*, error.Exception });
            }
            }
        }
    }
};

