// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDResource = @import("org/allbinary/gdevelop/json/resource/GDResource.zig").GDResource;

pub const GDAudioResource = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.resource.GDAudioResource";
    base: GDResource = undefined,
    preloadAsSound: bool = false,
    preloadAsMusic: bool = false,

    fn initFields(this: *Self) void {
        _ = this;
        
        
    }
    

    pub fn create2(kind: ?*String, jsonObject: ?*JSONObject) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(kind, jsonObject);
        return this;
    }

    pub fn jinit2(this: *Self, kind: ?*String, jsonObject: ?*JSONObject) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ kind, jsonObject }); if (Inheritance.thrown()) return;
        this.initFields();
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, (Inheritance.jx(GDProjectStrings.getInstance()) orelse return));
        this.preloadAsSound = ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PRELOAD_AS_SOUND").*))) orelse return) and (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getBoolean(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PRELOAD_AS_SOUND").*))) orelse return));
        this.preloadAsMusic = ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PRELOAD_AS_MUSIC").*))) orelse return) and (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getBoolean(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PRELOAD_AS_MUSIC").*))) orelse return));
        Inheritance.bindOverrides(this);
    }
};

