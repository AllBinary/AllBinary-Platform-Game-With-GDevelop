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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
        JavaRc.store(&this.colorArray, Inheritance.arrayDupe(i32, &[_]i32{ (Inheritance.jx((Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "RED").* orelse { Inheritance.raiseNull(); return; }).intValue()) orelse return), (Inheritance.jx((Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "GREEN").* orelse { Inheritance.raiseNull(); return; }).intValue()) orelse return), (Inheritance.jx((Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "YELLOW").* orelse { Inheritance.raiseNull(); return; }).intValue()) orelse return), (Inheritance.jx((Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "BLUE").* orelse { Inheritance.raiseNull(); return; }).intValue()) orelse return) }));
    }
    

    pub fn create4(dataId: ?*Integer, tiledLayer: ?*TiledLayer, i_Map2DArray: [][]i32, debugColor: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit4(dataId, tiledLayer, i_Map2DArray, debugColor);
        return this;
    }

    pub fn jinit4(this: *Self, dataId: ?*Integer, tiledLayer: ?*TiledLayer, i_Map2DArray: [][]i32, debugColor: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ dataId, tiledLayer, i_Map2DArray, debugColor }); if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    pub fn setPosition(self: *Self, x: i32, y: i32, z: i32) void {
        _ = self.base.setPosition(x, y, z);
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = self.base.paint(graphics);
    }
    

    pub fn paintPlacementDebug(self: *Self, graphics: ?*Graphics) void {
        _ = graphics;
        _ = &self;
    }
};

