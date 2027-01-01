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
// package org.allbinary.game.layer.behavior

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const PathFindingLayerInterface = @import("org/allbinary/game/layer/PathFindingLayerInterface.zig").PathFindingLayerInterface;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDBehavior = @import("org/allbinary/game/layer/behavior/GDBehavior.zig").GDBehavior;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PathFindingBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.behavior.PathFindingBehavior";
    base: GDBehavior = undefined,
    pub var instance: ?*PathFindingBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(PathFindingBehavior.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.behavior.PathFindingBehavior");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.behavior.PathFindingBehavior");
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
    

    pub fn getInstance() ?*PathFindingBehavior {
        if (Self.jclinit()) return Inheritance.none(?*PathFindingBehavior);
        return Inheritance.upcast(?*PathFindingBehavior, Inheritance.upcast(?*PathFindingBehavior, JavaRc.rd(PathFindingBehavior.instance)));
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
        _ = graphics;
        _ = &self;
        const JReturn_3 = bool;
        const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((gameLayerList orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).get(index)) orelse return Inheritance.none(JReturn_3)))) orelse return Inheritance.none(JReturn_3)));
        const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((gameLayer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "gdObject").*));
        if (Object.isNull(gdObject)) {
            return false;
        }
        return false;
    }
    

    // throws Exception
    pub fn setTarget(self: *Self, sourceGameLayer: ?*GDGameLayer, targetGameLayer: ?*GDGameLayer, x: i32, y: i32) void {
        _ = x;
        _ = y;
        _ = &self;
        _ = (Inheritance.jx(Inheritance.call((targetGameLayer orelse { Inheritance.raiseNull(); return; }), "setAllBinaryGameLayerManager", .{ JavaRc.rd(Inheritance.fieldPointer((sourceGameLayer orelse { Inheritance.raiseNull(); return; }), "allBinaryGameLayerManagerP").*) })) orelse return);
        const pathFindingLayerInterface: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, ((Inheritance.jx(Inheritance.cast(?*PathFindingLayerInterface, sourceGameLayer)) orelse return)));
        _ = Inheritance.call((pathFindingLayerInterface orelse { Inheritance.raiseNull(); return; }), "setTarget", .{ (Inheritance.jx(Inheritance.cast(?*PathFindingLayerInterface, targetGameLayer)) orelse return) });
    }
};

