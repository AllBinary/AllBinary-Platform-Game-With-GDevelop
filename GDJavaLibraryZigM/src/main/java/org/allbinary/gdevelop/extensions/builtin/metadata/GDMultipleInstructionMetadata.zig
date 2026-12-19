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
const GDExpressionMetadata = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.zig").GDExpressionMetadata;
const GDInstructionMetadata = @import("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.zig").GDInstructionMetadata;

pub const GDMultipleInstructionMetadata = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    expression: ?*GDExpressionMetadata = null,
    conditionInstructionMetadata: ?*GDInstructionMetadata = null,
    actionInstructionMetadata: ?*GDInstructionMetadata = null,

    fn initFields(this: *Self) void {
        _ = this;
        
        
        
    }
    

    pub fn create3(expression: ?*GDExpressionMetadata, conditionInstructionMetadata: ?*GDInstructionMetadata, actionInstructionMetadata: ?*GDInstructionMetadata) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(expression, conditionInstructionMetadata, actionInstructionMetadata);
        return this;
    }

    pub fn jinit3(this: *Self, expression: ?*GDExpressionMetadata, conditionInstructionMetadata: ?*GDInstructionMetadata, actionInstructionMetadata: ?*GDInstructionMetadata) void {
        _ = &this;
        this.initFields();
        this.expression = expression;
        this.conditionInstructionMetadata = conditionInstructionMetadata;
        this.actionInstructionMetadata = actionInstructionMetadata;
    }
    

    pub fn addParameter(self: *Self, @"type": ?*String, label: ?*String, optionalObjectType: ?*String, parameterIsOptional: bool) ?*GDMultipleInstructionMetadata {
        _ = Inheritance.call(self.expression.?, "addParameter", .{ @"type", label, optionalObjectType, parameterIsOptional });
        _ = Inheritance.call(self.conditionInstructionMetadata.?, "addParameter", .{ @"type", label, optionalObjectType, parameterIsOptional });
        _ = Inheritance.call(self.actionInstructionMetadata.?, "addParameter", .{ @"type", label, optionalObjectType, parameterIsOptional });
        return Inheritance.upcast(?*GDMultipleInstructionMetadata, self);
    }
    

    pub fn useStandardParameters(self: *Self, @"type": ?*String) ?*GDMultipleInstructionMetadata {
        _ = Inheritance.call(self.conditionInstructionMetadata.?, "useStandardRelationalOperatorParameters", .{ @"type" });
        _ = Inheritance.call(self.actionInstructionMetadata.?, "useStandardOperatorParameters", .{ @"type" });
        return Inheritance.upcast(?*GDMultipleInstructionMetadata, self);
    }
};

