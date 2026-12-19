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
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDBehavior = @import("org/allbinary/game/layer/behavior/GDBehavior.zig").GDBehavior;

pub const DestroyOutsideBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.behavior.DestroyOutsideBehavior";
    base: GDBehavior = undefined,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,

    fn initFields(this: *Self) void {
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn process(self: *Self, gameLayerList: ?*BasicArrayList, index: i32, graphics: ?*Graphics) bool {
        const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gameLayerList.?, "get", .{ index })));
        const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
        if (Object.isNull(gdObject)) {
            return false;
        }
        if (Inheritance.arithmetic(.greater, Inheritance.fieldPointer(gdObject.?, "xP").*, Inheritance.call(self, "SceneWindowWidth", .{  }) + Inheritance.call(gdObject.?, "Width", .{ graphics }))) {
            return true;
        }
        if (Inheritance.arithmetic(.greater, Inheritance.fieldPointer(gdObject.?, "yP").*, Inheritance.call(self, "SceneWindowHeight", .{  }) + Inheritance.call(gdObject.?, "Width", .{ graphics }))) {
            return true;
        }
        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(gdObject.?, "yP").*, -Inheritance.call(gdObject.?, "Width", .{ graphics }))) {
            return true;
        }
        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(gdObject.?, "xP").*, -Inheritance.call(gdObject.?, "Height", .{ graphics }))) {
            return true;
        }
        return false;
    }
    

    pub fn SceneWindowWidth(self: *Self) i32 {
        return Inheritance.call(self.gameTickDisplayInfoSingleton.?, "getLastWidth", .{  });
    }
    

    pub fn SceneWindowHeight(self: *Self) i32 {
        return Inheritance.call(self.gameTickDisplayInfoSingleton.?, "getLastHeight", .{  });
    }
};

