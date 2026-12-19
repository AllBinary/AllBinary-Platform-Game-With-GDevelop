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
const allocator = std.heap.page_allocator;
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
    var instance: ?*PathFindingBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = PathFindingBehavior.create();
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
        Inheritance.clinit(GDBehavior);
        staticInit();
    }
    

    pub fn getInstance() ?*PathFindingBehavior {
        Self.jclinit();
        return Inheritance.upcast(?*PathFindingBehavior, Inheritance.upcast(?*PathFindingBehavior, PathFindingBehavior.instance));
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn process(self: *Self, gameLayerList: ?*BasicArrayList, index: i32, graphics: ?*Graphics) bool {
        _ = graphics;
        _ = &self;
        const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gameLayerList.?, "get", .{ index })));
        const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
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
        _ = Inheritance.call(targetGameLayer.?, "setAllBinaryGameLayerManager", .{ Inheritance.fieldPointer(sourceGameLayer.?, "allBinaryGameLayerManagerP").* });
        const pathFindingLayerInterface: ?*PathFindingLayerInterface = Inheritance.upcast(?*PathFindingLayerInterface, (Inheritance.cast(?*PathFindingLayerInterface, sourceGameLayer)));
        _ = Inheritance.call(pathFindingLayerInterface.?, "setTarget", .{ Inheritance.cast(?*PathFindingLayerInterface, targetGameLayer) });
    }
};

