// Generated Code Do Not Modify
// package org.allbinary.game.layer.form

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;

// Java interface: an implementation is a pointer and a table of functions
pub const GDGameLayerItemStateListener = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.form.GDGameLayerItemStateListener";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    itemStateChangedFn: *const fn (interface_pointer: *anyopaque, gameLayerAsItem: ?*GDGameLayer) void,

    pub fn itemStateChanged(self: *Self, gameLayerAsItem: ?*GDGameLayer) void {
        return self.itemStateChangedFn(self.pointer, gameLayerAsItem);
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
            fn itemStateChanged(interface_pointer: *anyopaque, gameLayerAsItem: ?*GDGameLayer) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "itemStateChanged", .{ gameLayerAsItem });
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Inheritance.thisObject(object).?, .toStringFn = Methods.toString, .itemStateChangedFn = Methods.itemStateChanged };
        return this;
    }
};

