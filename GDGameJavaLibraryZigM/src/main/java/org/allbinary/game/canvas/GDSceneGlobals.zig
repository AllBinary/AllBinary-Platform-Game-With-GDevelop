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
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;

pub const GDSceneGlobals = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDSceneGlobals";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    anyKeyProcessorArray: []?*GameInputProcessor = &.{},
    inputProcessorArray: []?*GameInputProcessor = &.{},
    unmappedInputProcessorArray: []?*GameInputProcessor = &.{},

    fn initFields(this: *Self) void {
        this.anyKeyProcessorArray = array_N65666: { const array_N65666_array = Inheritance.allocateArray(?*GameInputProcessor, @intCast(1)) catch unreachable; @memset(array_N65666_array, null); break :array_N65666 array_N65666_array; };
        this.inputProcessorArray = array_N65728: { const array_N65728_array = Inheritance.allocateArray(?*GameInputProcessor, @intCast(Inheritance.fieldPointer(InputFactory.getInstance().?, "MAX").*)) catch unreachable; @memset(array_N65728_array, null); break :array_N65728 array_N65728_array; };
        this.unmappedInputProcessorArray = array_N65810: { const array_N65810_array = Inheritance.allocateArray(?*GameInputProcessor, @intCast(Inheritance.fieldPointer(InputFactory.getInstance().?, "MAX").*)) catch unreachable; @memset(array_N65810_array, null); break :array_N65810 array_N65810_array; };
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
        this.initFields();
    }
};

