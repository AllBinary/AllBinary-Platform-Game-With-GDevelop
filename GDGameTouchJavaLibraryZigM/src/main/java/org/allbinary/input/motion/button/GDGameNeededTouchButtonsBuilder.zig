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
// package org.allbinary.input.motion.button

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const SensorGameUpdateProcessor = @import("org/allbinary/input/gyro/SensorGameUpdateProcessor.zig").SensorGameUpdateProcessor;
const GDGameNeededMultiTouchButtonsBuilder = @import("org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder.zig").GDGameNeededMultiTouchButtonsBuilder;
const GDGameNeededWithSensorTouchButtonsBuilder = @import("org/allbinary/input/motion/button/GDGameNeededWithSensorTouchButtonsBuilder.zig").GDGameNeededWithSensorTouchButtonsBuilder;

pub const GDGameNeededTouchButtonsBuilder = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder";
    pub const java_virtual = true;
    jdynamic: ?Object = null,

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn getInstance(sensorGameUpdateProcessor: ?*SensorGameUpdateProcessor) ?*BaseTouchInput {
        if (Inheritance.call(sensorGameUpdateProcessor.?, "isAnySensor", .{  })) {
            return Inheritance.upcast(?*BaseTouchInput, GDGameNeededWithSensorTouchButtonsBuilder.create());
        } else if (Inheritance.call(TouchScreenFactory.getInstance().?, "isMultiTouch", .{  })) {
            return Inheritance.upcast(?*BaseTouchInput, GDGameNeededMultiTouchButtonsBuilder.create());
        } else {
            return Inheritance.upcast(?*BaseTouchInput, GDGameNeededMultiTouchButtonsBuilder.create());
        }
    }
};

