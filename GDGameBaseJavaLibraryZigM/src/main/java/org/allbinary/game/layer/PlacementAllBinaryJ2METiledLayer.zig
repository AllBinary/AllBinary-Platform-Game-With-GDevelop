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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const TiledLayer = @import("javax/microedition/lcdui/game/TiledLayer.zig").TiledLayer;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const PlacementAllBinaryJ2METiledLayer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer";
    base: AllBinaryJ2METiledLayer = undefined,
    colorArray: []i32 = &.{},

    fn initFields(this: *Self) void {
        this.colorArray = (allocator.dupe(i32, &[_]i32{ Inheritance.call(Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "RED").*.?, "intValue", .{  }), Inheritance.call(Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "GREEN").*.?, "intValue", .{  }), Inheritance.call(Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "YELLOW").*.?, "intValue", .{  }), Inheritance.call(Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "BLUE").*.?, "intValue", .{  }) }) catch unreachable);
    }
    

    pub fn create4(dataId: ?*Integer, tiledLayer: ?*TiledLayer, i_Map2DArray: [][]i32, debugColor: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(dataId, tiledLayer, i_Map2DArray, debugColor);
        return this;
    }

    pub fn jinit4(this: *Self, dataId: ?*Integer, tiledLayer: ?*TiledLayer, i_Map2DArray: [][]i32, debugColor: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ dataId, tiledLayer, i_Map2DArray, debugColor });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn setPosition(self: *Self, x: i32, y: i32, z: i32) void {
        _ = Inheritance.callSuper(&self.base, "setPosition", .{ x, y, z });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.callSuper(&self.base, "paint", .{ graphics });
    }
    

    pub fn paintPlacementDebug(self: *Self, graphics: ?*Graphics) void {
        _ = graphics;
        _ = &self;
    }
};

