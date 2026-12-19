// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const GDExpression = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.GDExpression";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    plainString: ?*String = null,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(plainString: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(plainString);
        return this;
    }

    pub fn jinit1(this: *Self, plainString: ?*String) void {
        _ = &this;
        this.initFields();
        this.plainString = plainString;
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.plainString);
    }
};

