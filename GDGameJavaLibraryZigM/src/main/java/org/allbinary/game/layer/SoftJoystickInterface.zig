// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;

// Java interface: an implementation is a pointer and a table of functions
pub const SoftJoystickInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.SoftJoystickInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    setIdFn: *const fn (interface_pointer: *anyopaque, id: i32) void,
    getIdFn: *const fn (interface_pointer: *anyopaque) i32,
    setPointFn: *const fn (interface_pointer: *anyopaque, point: ?*GPoint) void,
    getPointFn: *const fn (interface_pointer: *anyopaque) ?*GPoint,
    setStickForceXFn: *const fn (interface_pointer: *anyopaque, stickForceX: f32) void,
    setStickForceYFn: *const fn (interface_pointer: *anyopaque, stickForceY: f32) void,
    StickForceXFn: *const fn (interface_pointer: *anyopaque) f32,
    StickForceYFn: *const fn (interface_pointer: *anyopaque) f32,

    pub fn setId(self: *Self, id: i32) void {
        return self.setIdFn(self.pointer, id);
    }

    pub fn getId(self: *Self) i32 {
        return self.getIdFn(self.pointer);
    }

    pub fn setPoint(self: *Self, point: ?*GPoint) void {
        return self.setPointFn(self.pointer, point);
    }

    pub fn getPoint(self: *Self) ?*GPoint {
        return self.getPointFn(self.pointer);
    }

    pub fn setStickForceX(self: *Self, stickForceX: f32) void {
        return self.setStickForceXFn(self.pointer, stickForceX);
    }

    pub fn setStickForceY(self: *Self, stickForceY: f32) void {
        return self.setStickForceYFn(self.pointer, stickForceY);
    }

    pub fn StickForceX(self: *Self) f32 {
        return self.StickForceXFn(self.pointer);
    }

    pub fn StickForceY(self: *Self) f32 {
        return self.StickForceYFn(self.pointer);
    }

    pub fn toString(self: *Self) ?*String {
        return self.toStringFn(self.pointer);
    }

    // The interface value of an object with the methods. Like a Java class a method can be declared by the object or a superclass.
    pub fn of(object: anytype) ?*Self {
        const ImplementationType = @TypeOf(object);
        if (comptime Inheritance.extendsInterface(ImplementationType, Self)) return Inheritance.interfaceBaseOf(Self, object);
        const Methods = struct {
            fn toString(pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(pointer));
                return String.valueOf(implementation);
            }
            fn setId(interface_pointer: *anyopaque, id: i32) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setId", .{ id });
            }
            fn getId(interface_pointer: *anyopaque) i32 {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "getId", .{  });
            }
            fn setPoint(interface_pointer: *anyopaque, point: ?*GPoint) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setPoint", .{ point });
            }
            fn getPoint(interface_pointer: *anyopaque) ?*GPoint {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*GPoint, Inheritance.call(implementation, "getPoint", .{  }));
            }
            fn setStickForceX(interface_pointer: *anyopaque, stickForceX: f32) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setStickForceX", .{ stickForceX });
            }
            fn setStickForceY(interface_pointer: *anyopaque, stickForceY: f32) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setStickForceY", .{ stickForceY });
            }
            fn StickForceX(interface_pointer: *anyopaque) f32 {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "StickForceX", .{  });
            }
            fn StickForceY(interface_pointer: *anyopaque) f32 {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "StickForceY", .{  });
            }
        };
        const this = JavaRc.interfaceBlock(Self, ImplementationType, Inheritance.thisObject(object).?, .{ .pointer = object, .object = Inheritance.thisObject(object).?, .toStringFn = Methods.toString, .setIdFn = Methods.setId, .getIdFn = Methods.getId, .setPointFn = Methods.setPoint, .getPointFn = Methods.getPoint, .setStickForceXFn = Methods.setStickForceX, .setStickForceYFn = Methods.setStickForceY, .StickForceXFn = Methods.StickForceX, .StickForceYFn = Methods.StickForceY });
        return this;
    }
};

