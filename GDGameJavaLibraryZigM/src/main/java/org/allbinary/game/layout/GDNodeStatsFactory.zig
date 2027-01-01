// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layout

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const CallCountGDNodeStats = @import("org/allbinary/game/layout/CallCountGDNodeStats.zig").CallCountGDNodeStats;
const CallStackGDNodeStats = @import("org/allbinary/game/layout/CallStackGDNodeStats.zig").CallStackGDNodeStats;

pub const GDNodeStatsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDNodeStatsFactory";
    base: BaseGDNodeStats = undefined,
    callCountGDNodeStats: ?*CallCountGDNodeStats = null,
    callStackGDNodeStats: ?*CallStackGDNodeStats = null,
    pub var instance: ?*BaseGDNodeStats = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(BaseGDNodeStats.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layout.GDNodeStatsFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layout.GDNodeStatsFactory");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(BaseGDNodeStats)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.callCountGDNodeStats, (Inheritance.jx(CallCountGDNodeStats.create()) orelse return));
        JavaRc.store(&this.callStackGDNodeStats, (Inheritance.jx(CallStackGDNodeStats.create()) orelse return));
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
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*BaseGDNodeStats {
        if (Self.jclinit()) return Inheritance.none(?*BaseGDNodeStats);
        return Inheritance.upcast(?*BaseGDNodeStats, Inheritance.upcast(?*BaseGDNodeStats, JavaRc.rd(GDNodeStatsFactory.instance)));
    }
    

    pub fn reset(self: *Self) void {
        _ = (Inheritance.jx((JavaRc.rd(self.callCountGDNodeStats) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        _ = (JavaRc.rd(self.callStackGDNodeStats) orelse { Inheritance.raiseNull(); return; }).reset();
    }
    

    pub fn push(self: *Self, index: i32, name: i32) void {
        _ = (Inheritance.jx((JavaRc.rd(self.callCountGDNodeStats) orelse { Inheritance.raiseNull(); return; }).push(index, name)) orelse return);
        _ = (JavaRc.rd(self.callStackGDNodeStats) orelse { Inheritance.raiseNull(); return; }).push(index, name);
    }
    

    pub fn log(self: *Self, stringBuilder: ?*StringMaker, anyType: ?Object) void {
        _ = (Inheritance.jx((JavaRc.rd(self.callCountGDNodeStats) orelse { Inheritance.raiseNull(); return; }).log(stringBuilder)) orelse return);
        _ = (JavaRc.rd(self.callStackGDNodeStats) orelse { Inheritance.raiseNull(); return; }).log(stringBuilder, anyType);
    }
};

