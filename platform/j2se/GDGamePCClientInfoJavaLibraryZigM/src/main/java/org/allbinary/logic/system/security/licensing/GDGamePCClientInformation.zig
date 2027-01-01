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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
    pub const PC_DESC: ?*String = String.literal("PC");

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDGamePCClientInformation.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.logic.system.security.licensing.GDGamePCClientInformation");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.logic.system.security.licensing.GDGamePCClientInformation");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(AbeClientInformation)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }
    

    pub fn create() *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ String.plus((Inheritance.jx(((Inheritance.jx(GDGameSoftwareInfo.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getName()) orelse return), JavaRc.rd(GDGamePCClientInformation.PC_DESC)), (Inheritance.jx(((Inheritance.jx(GDGameSoftwareInfo.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getVersion()) orelse return), String.plus(String.plus(String.plus((Inheritance.jx(((Inheritance.jx(GDGameSoftwareInfo.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getName()) orelse return), JavaRc.rd(GDGamePCClientInformation.PC_DESC)), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(CommonSeps.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "SPACE").*)), (Inheritance.jx(((Inheritance.jx(GDGameSoftwareInfo.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getVersion()) orelse return)), (Inheritance.jx(((Inheritance.jx(GDGameSoftwareInfo.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).toShortString()) orelse return) }); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
};

