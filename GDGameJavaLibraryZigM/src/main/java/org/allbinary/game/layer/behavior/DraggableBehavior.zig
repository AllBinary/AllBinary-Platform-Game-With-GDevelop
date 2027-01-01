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
// package org.allbinary.game.layer.behavior

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDBehavior = @import("org/allbinary/game/layer/behavior/GDBehavior.zig").GDBehavior;

pub const DraggableBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.behavior.DraggableBehavior";
    base: GDBehavior = undefined,
    pub var instance: ?*DraggableBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(DraggableBehavior.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.behavior.DraggableBehavior");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.behavior.DraggableBehavior");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(GDBehavior)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }
    

    pub fn getInstance() ?*DraggableBehavior {
        if (Self.jclinit()) return Inheritance.none(?*DraggableBehavior);
        return Inheritance.upcast(?*DraggableBehavior, Inheritance.upcast(?*DraggableBehavior, JavaRc.rd(DraggableBehavior.instance)));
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
        if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    pub fn process(self: *Self, gameLayerList: ?*BasicArrayList, index: i32, graphics: ?*Graphics) bool {
        _ = gameLayerList;
        _ = index;
        _ = graphics;
        _ = &self;
        return false;
    }
};

