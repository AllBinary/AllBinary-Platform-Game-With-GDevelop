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
// package org.allbinary.game.layer.form

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDGameLayerItemStateListener = @import("org/allbinary/game/layer/form/GDGameLayerItemStateListener.zig").GDGameLayerItemStateListener;
const GDItemAnimationBehavior = @import("org/allbinary/game/layer/form/GDItemAnimationBehavior.zig").GDItemAnimationBehavior;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDSliderAnimationBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.form.GDSliderAnimationBehavior";
    pub const java_interfaces = .{ GDGameLayerItemStateListener };
    base: GDItemAnimationBehavior = undefined,
    // Implements GDGameLayerItemStateListener
    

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
        Inheritance.bindOverrides(this);
    }
    

    pub fn init(self: *Self, gdObject: ?*GDObject, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface) []?*IndexedAnimation {
        _ = gdObject;
        _ = animationInterfaceFactoryInterfaceArray;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn setAnimationArray(self: *Self, animationArray: []?*IndexedAnimation) void {
        _ = animationArray;
        _ = &self;
    }
    

    pub fn setValue(self: *Self, value: i32) void {
        _ = value;
        _ = &self;
    }
    

    pub fn add(self: *Self, gameLayer: ?*GDGameLayer) void {
        _ = gameLayer;
        _ = &self;
    }
    

    pub fn itemStateChanged(self: *Self, gameLayerAsItem: ?*GDGameLayer) void {
        _ = gameLayerAsItem;
        _ = &self;
    }
    

    pub fn Value(self: *Self) i32 {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

