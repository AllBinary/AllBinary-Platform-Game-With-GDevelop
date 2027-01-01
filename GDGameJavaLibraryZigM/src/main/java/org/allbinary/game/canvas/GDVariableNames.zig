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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

// Java interface: an implementation is a pointer and a table of functions
pub const GDVariableNames = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDVariableNames";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getVariableByNameFn: *const fn (interface_pointer: *anyopaque, name: ?*String) ?Object,
    setVariableByNameFn: *const fn (interface_pointer: *anyopaque, name: ?*String, value: ?Object) bool,

    pub fn getVariableByName(self: *Self, name: ?*String) ?Object {
        return self.getVariableByNameFn(self.pointer, name);
    }

    pub fn setVariableByName(self: *Self, name: ?*String, value: ?Object) bool {
        return self.setVariableByNameFn(self.pointer, name, value);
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
            fn getVariableByName(interface_pointer: *anyopaque, name: ?*String) ?Object {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?Object, Inheritance.call(implementation, "getVariableByName", .{ name }));
            }
            fn setVariableByName(interface_pointer: *anyopaque, name: ?*String, value: ?Object) bool {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setVariableByName", .{ name, value });
            }
        };
        const this = JavaRc.interfaceBlock(Self, ImplementationType, Inheritance.thisObject(object).?, .{ .pointer = object, .object = Inheritance.thisObject(object).?, .toStringFn = Methods.toString, .getVariableByNameFn = Methods.getVariableByName, .setVariableByNameFn = Methods.setVariableByName });
        return this;
    }
};

