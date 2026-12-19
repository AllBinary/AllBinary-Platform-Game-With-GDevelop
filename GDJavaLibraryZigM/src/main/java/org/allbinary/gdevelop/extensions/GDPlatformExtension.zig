// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDBehaviorMetadata = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.zig").GDBehaviorMetadata;
const GDProjectBehavior = @import("org/allbinary/gdevelop/project/GDProjectBehavior.zig").GDProjectBehavior;
const GDProjectBehaviorsSharedData = @import("org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.zig").GDProjectBehaviorsSharedData;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const GDPlatformExtension = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.GDPlatformExtension";
    base: GDBehaviorMetadata = undefined,
    NAMESPACE_SEP: ?*String = null,
    var instance: ?*GDPlatformExtension = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDPlatformExtension.create();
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
        Inheritance.clinit(GDBehaviorMetadata);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.NAMESPACE_SEP = String.literal("::");
    }
    

    pub fn getInstance() ?*GDPlatformExtension {
        Self.jclinit();
        return Inheritance.upcast(?*GDPlatformExtension, Inheritance.upcast(?*GDPlatformExtension, GDPlatformExtension.instance));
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
        Inheritance.construct(&this.base, "create10", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, (jclinit_N66080: { Inheritance.clinit(GDProjectBehavior); break :jclinit_N66080 Inheritance.Declaring(GDProjectBehavior, "NULL_GDBEHAVIOR").NULL_GDBEHAVIOR; }), (jclinit_N66096: { Inheritance.clinit(GDProjectBehaviorsSharedData); break :jclinit_N66096 Inheritance.Declaring(GDProjectBehaviorsSharedData, "NULL_GDBEHAVIORSHAREDDATA").NULL_GDBEHAVIORSHAREDDATA; }) });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
};

