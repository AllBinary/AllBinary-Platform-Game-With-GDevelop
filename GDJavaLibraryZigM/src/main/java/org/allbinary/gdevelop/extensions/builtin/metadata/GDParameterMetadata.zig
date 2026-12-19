// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const GDParameterMetadata = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    @"type": ?*String = null,
    supplementaryInformation: ?*String = null,
    optional: bool = false,
    description: ?*String = null,
    codeOnly: bool = false,
    longDescription: ?*String = null,
    defaultValue: ?*String = null,
    name: ?*String = null,

    fn initFields(this: *Self) void {
        
        
        
        
        
        this.longDescription = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.defaultValue = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        this.name = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
    }
    

    pub fn create5(@"type": ?*String, supplementaryInformation: ?*String, optional: bool, description: ?*String, codeOnly: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit5(@"type", supplementaryInformation, optional, description, codeOnly);
        return this;
    }

    pub fn jinit5(this: *Self, @"type": ?*String, supplementaryInformation: ?*String, optional: bool, description: ?*String, codeOnly: bool) void {
        _ = &this;
        this.initFields();
        this.@"type" = @"type";
        this.supplementaryInformation = supplementaryInformation;
        this.optional = optional;
        this.description = description;
        this.codeOnly = codeOnly;
    }
    

    pub fn setLongDescription(self: *Self, longDescription: ?*String) ?*GDParameterMetadata {
        self.longDescription = longDescription;
        return Inheritance.upcast(?*GDParameterMetadata, self);
    }
    

    pub fn setDefaultValue(self: *Self, defaultValue: ?*String) ?*GDParameterMetadata {
        self.defaultValue = defaultValue;
        return Inheritance.upcast(?*GDParameterMetadata, self);
    }
};

