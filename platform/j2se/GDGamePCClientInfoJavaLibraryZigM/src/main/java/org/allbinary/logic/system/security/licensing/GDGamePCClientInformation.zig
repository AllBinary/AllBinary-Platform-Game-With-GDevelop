//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const GDGameSoftwareInfo = @import("org/allbinary/game/canvas/GDGameSoftwareInfo.zig").GDGameSoftwareInfo;

pub const GDGamePCClientInformation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.security.licensing.GDGamePCClientInformation";
    base: AbeClientInformation = undefined,
    pub var instance: ?*GDGamePCClientInformation = null;
    const PC_DESC: ?*String = String.literal("PC");

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDGamePCClientInformation.create();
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
        Inheritance.clinit(AbeClientInformation);
        staticInit();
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
        Inheritance.construct(&this.base, "create4", .{ String.plus(Inheritance.call(GDGameSoftwareInfo.getInstance().?, "getName", .{  }), GDGamePCClientInformation.PC_DESC), Inheritance.call(GDGameSoftwareInfo.getInstance().?, "getVersion", .{  }), String.plus(String.plus(String.plus(Inheritance.call(GDGameSoftwareInfo.getInstance().?, "getName", .{  }), GDGamePCClientInformation.PC_DESC), Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").*), Inheritance.call(GDGameSoftwareInfo.getInstance().?, "getVersion", .{  })), Inheritance.call(GDGameSoftwareInfo.getInstance().?, "toShortString", .{  }) });
        Inheritance.bindOverrides(this);
    }
};

