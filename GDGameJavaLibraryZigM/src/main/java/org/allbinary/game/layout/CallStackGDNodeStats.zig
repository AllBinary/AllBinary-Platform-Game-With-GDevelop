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
// package org.allbinary.game.layout

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;

pub const CallStackGDNodeStats = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.CallStackGDNodeStats";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    SIZE: i32 = 0,
    callStack: [][]i32 = &.{},
    total: i32 = 0,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.SIZE = 16;
        this.callStack = array_N65805: { const array_N65805_array = Inheritance.allocateArray([]i32, @intCast(this.SIZE)) catch unreachable; for (array_N65805_array) |*array_N65805_row| { array_N65805_row.* = Inheritance.allocateArray(i32, @intCast(6000)) catch unreachable; @memset(array_N65805_row.*, 0); } break :array_N65805 array_N65805_array; };
        this.total = 0;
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
    

    pub fn reset(self: *Self) void {
        {
            var index2: i32 = 0;
            while (index2 < self.SIZE) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index < self.total) : (index += 1) {
                self.callStack[@intCast(index2)][@intCast(index)] = 0;
                }
            }
            }
        }
        self.total = 0;
    }
    

    pub fn push(self: *Self, index: i32, name: i32) void {
        self.callStack[@intCast(index)][@intCast(value_N66159: { const value_N66159_value = self.total; self.total += 1; break :value_N66159 value_N66159_value; })] = Inheritance.upcast(@TypeOf(self.callStack[@intCast(index)][@intCast(value_N66159: { const value_N66159_value = self.total; self.total += 1; break :value_N66159 value_N66159_value; })]), name);
    }
    

    pub fn log(self: *Self, stringBuilder: ?*StringMaker, anyType: ?Object) void {
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        _ = Inheritance.call(stringBuilder.?, "delete", .{ 0, Inheritance.call(stringBuilder.?, "length", .{  }) });
        {
            var index2: i32 = 0;
            while (index2 < self.total) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index < self.SIZE) : (index += 1) {
                if (self.callStack[@intCast(index)][@intCast(index2)] != 0) {
                    _ = Inheritance.call(stringBuilder.?, "appendint", .{ index2 });
                    _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* });
                    _ = Inheritance.call(stringBuilder.?, "appendint", .{ index });
                    _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* });
                    _ = Inheritance.call(stringBuilder.?, "appendint", .{ Inheritance.number(i32, self.callStack[@intCast(index)][@intCast(index2)]) });
                    _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SEMICOLON").* });
                    if (Inheritance.call(stringBuilder.?, "length", .{  }) > 256) {
                        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuilder)), anyType, Inheritance.fieldPointer(commonStrings.?, "PROCESS").* });
                        _ = Inheritance.call(stringBuilder.?, "delete", .{ 0, Inheritance.call(stringBuilder.?, "length", .{  }) });
                    }
                }
                }
            }
            }
        }
        if (Inheritance.call(stringBuilder.?, "length", .{  }) > 0) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuilder)), anyType, Inheritance.fieldPointer(commonStrings.?, "PROCESS").* });
        }
    }
};

