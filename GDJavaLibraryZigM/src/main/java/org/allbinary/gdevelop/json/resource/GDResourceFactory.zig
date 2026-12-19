// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDAudioResource = @import("org/allbinary/gdevelop/json/resource/GDAudioResource.zig").GDAudioResource;
const GDBitmapFontResource = @import("org/allbinary/gdevelop/json/resource/GDBitmapFontResource.zig").GDBitmapFontResource;
const GDFontResource = @import("org/allbinary/gdevelop/json/resource/GDFontResource.zig").GDFontResource;
const GDImageResource = @import("org/allbinary/gdevelop/json/resource/GDImageResource.zig").GDImageResource;
const GDJsonResource = @import("org/allbinary/gdevelop/json/resource/GDJsonResource.zig").GDJsonResource;
const GDResource = @import("org/allbinary/gdevelop/json/resource/GDResource.zig").GDResource;
const GDVideoResource = @import("org/allbinary/gdevelop/json/resource/GDVideoResource.zig").GDVideoResource;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDResourceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.resource.GDResourceFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    KIND: ?*String = null,
    IMAGE: ?*String = null,
    AUDIO: ?*String = null,
    FONT: ?*String = null,
    VIDEO: ?*String = null,
    JSON: ?*String = null,
    BITMAP_FONT: ?*String = null,
    TILE_MAP: ?*String = null,
    TILE_SET: ?*String = null,
    var instance: ?*GDResourceFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDResourceFactory.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.KIND = String.literal("kind");
        this.IMAGE = String.literal("image");
        this.AUDIO = String.literal("audio");
        this.FONT = String.literal("font");
        this.VIDEO = String.literal("video");
        this.JSON = String.literal("json");
        this.BITMAP_FONT = String.literal("bitmapFont");
        this.TILE_MAP = String.literal("tilemap");
        this.TILE_SET = String.literal("tileset");
    }

    pub fn create() *Self {
        Self.jclinit();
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
    

    pub fn getInstance() ?*GDResourceFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDResourceFactory, Inheritance.upcast(?*GDResourceFactory, GDResourceFactory.instance));
    }
    

    pub fn get(self: *Self, kind: ?*String) ?*String {
        if (Inheritance.call(kind.?, "compareTo", .{ self.IMAGE }) == 0) {
            return Inheritance.upcast(?*String, self.IMAGE);
        } else if (Inheritance.call(kind.?, "compareTo", .{ self.AUDIO }) == 0) {
            return Inheritance.upcast(?*String, self.AUDIO);
        } else if (Inheritance.call(kind.?, "compareTo", .{ self.FONT }) == 0) {
            return Inheritance.upcast(?*String, self.FONT);
        } else if (Inheritance.call(kind.?, "compareTo", .{ self.VIDEO }) == 0) {
            return Inheritance.upcast(?*String, self.VIDEO);
        } else if (Inheritance.call(kind.?, "compareTo", .{ self.JSON }) == 0) {
            return Inheritance.upcast(?*String, self.JSON);
        } else if (Inheritance.call(kind.?, "compareTo", .{ self.TILE_MAP }) == 0) {
            return Inheritance.upcast(?*String, self.TILE_MAP);
        } else if (Inheritance.call(kind.?, "compareTo", .{ self.TILE_SET }) == 0) {
            return Inheritance.upcast(?*String, self.TILE_SET);
        } else if (Inheritance.call(kind.?, "compareTo", .{ self.BITMAP_FONT }) == 0) {
            return Inheritance.upcast(?*String, self.BITMAP_FONT);
        } else {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(self.logUtil.?, "putF", .{ kind, self, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").* });
            std.debug.panic("{any}", .{exception: { _ = .{ kind }; break :exception error.RuntimeException; }});
        }
    }
    

    pub fn create_Method(self: *Self, jsonObject: ?*JSONObject) ?*GDResource {
        const kind: ?*String = Inheritance.upcast(?*String, Inheritance.call(self, "get", .{ Inheritance.call(jsonObject.?, "getString", .{ self.KIND }) }));
        if (Object.same(kind, self.IMAGE)) {
            return Inheritance.upcast(?*GDResource, Inheritance.callStatic(GDImageResource, "create2", .{ kind, jsonObject }));
        } else if (Object.same(kind, self.AUDIO)) {
            return Inheritance.upcast(?*GDResource, Inheritance.callStatic(GDAudioResource, "create2", .{ kind, jsonObject }));
        } else if (Object.same(kind, self.FONT)) {
            return Inheritance.upcast(?*GDResource, Inheritance.callStatic(GDFontResource, "create2", .{ kind, jsonObject }));
        } else if (Object.same(kind, self.VIDEO)) {
            return Inheritance.upcast(?*GDResource, Inheritance.callStatic(GDVideoResource, "create2", .{ kind, jsonObject }));
        } else if (Object.same(kind, self.JSON)) {
            return Inheritance.upcast(?*GDResource, Inheritance.callStatic(GDJsonResource, "create2", .{ kind, jsonObject }));
        } else if (Object.same(kind, self.TILE_MAP)) {
            return Inheritance.upcast(?*GDResource, Inheritance.callStatic(GDJsonResource, "create2", .{ kind, jsonObject }));
        } else if (Object.same(kind, self.TILE_SET)) {
            return Inheritance.upcast(?*GDResource, Inheritance.callStatic(GDJsonResource, "create2", .{ kind, jsonObject }));
        } else if (Object.same(kind, self.BITMAP_FONT)) {
            return Inheritance.upcast(?*GDResource, Inheritance.callStatic(GDBitmapFontResource, "create2", .{ kind, jsonObject }));
        } else {
            std.debug.panic("{any}", .{exception: { _ = .{ kind }; break :exception error.RuntimeException; }});
        }
    }
};

