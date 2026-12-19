// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.project

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const GDProjectBehaviorsSharedData = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    @"type": ?*String = null,
    pub var NULL_GDBEHAVIORSHAREDDATA: ?*GDProjectBehaviorsSharedData = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_GDBEHAVIORSHAREDDATA = Inheritance.callStatic(GDProjectBehaviorsSharedData, "create1", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").* });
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
        _ = this;
        
    }
    

    pub fn create1(@"type": ?*String) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(@"type");
        return this;
    }

    pub fn jinit1(this: *Self, @"type": ?*String) void {
        _ = &this;
        this.initFields();
        this.@"type" = @"type";
    }
};

