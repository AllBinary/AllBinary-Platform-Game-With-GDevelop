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
const GDGamePCClientInformation = @import("org/allbinary/logic/system/security/licensing/GDGamePCClientInformation.zig").GDGamePCClientInformation;

pub const GDGameClientInformationInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory";
    base: ClientInformationFactory = undefined,
    pub var instance: ?*ClientInformationFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, Inheritance.upcast(?*ClientInformationFactory, (Inheritance.jx(GDGameClientInformationInterfaceFactory.create()) orelse return)));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(ClientInformationFactory)) return true;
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn getFactoryInstance() ?*ClientInformationFactory {
        if (Self.jclinit()) return Inheritance.none(?*ClientInformationFactory);
        return Inheritance.upcast(?*ClientInformationFactory, Inheritance.upcast(?*ClientInformationFactory, JavaRc.rd(GDGameClientInformationInterfaceFactory.instance)));
    }
    

    pub fn getInstance(self: *Self) ?*ClientInformation {
        _ = &self;
        const JReturn_2 = ?*ClientInformation;
        return Inheritance.upcast(?*ClientInformation, Inheritance.upcast(?*ClientInformation, JavaRc.rd((jclinit_N65732: { if (Inheritance.initialize(GDGamePCClientInformation)) return Inheritance.none(JReturn_2); break :jclinit_N65732 GDGamePCClientInformation.instance; }))));
    }
};

