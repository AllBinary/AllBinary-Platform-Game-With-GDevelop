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

pub const CallCountGDNodeStats = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.CallCountGDNodeStats";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    TOTAL_CALLS: ?*String = null,
    SIZE: i32 = 0,
    totalCalls: [][]i64 = &.{},

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.TOTAL_CALLS = String.literal("total calls: ");
        this.SIZE = 16;
        this.totalCalls = array_N65843: { const array_N65843_array = Inheritance.allocateArray([]i64, @intCast(this.SIZE)) catch unreachable; for (array_N65843_array) |*array_N65843_row| { array_N65843_row.* = Inheritance.allocateArray(i64, @intCast(15000)) catch unreachable; @memset(array_N65843_row.*, 0); } break :array_N65843 array_N65843_array; };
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
                while (index < 15000) : (index += 1) {
                self.totalCalls[@intCast(index2)][@intCast(index)] = 0;
                }
            }
            }
        }
    }
    

    pub fn push(self: *Self, index: i32, name: i32) void {
        self.totalCalls[@intCast(index)][@intCast(name)] += 1;
    }
    

    pub fn log(self: *Self, stringBuilder: ?*StringMaker) void {
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        _ = Inheritance.call(stringBuilder.?, "delete", .{ 0, Inheritance.call(stringBuilder.?, "length", .{  }) });
        _ = Inheritance.call(stringBuilder.?, "append", .{ self.TOTAL_CALLS });
        {
            var index: i32 = 0;
            while (index < self.SIZE) : (index += 1) {
            {
                var index2: i32 = 0;
                while (index2 < 15000) : (index2 += 1) {
                if (Inheritance.arithmetic(.greater, self.totalCalls[@intCast(index)][@intCast(index2)], 20)) {
                    _ = Inheritance.call(stringBuilder.?, "appendint", .{ index });
                    _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* });
                    _ = Inheritance.call(stringBuilder.?, "appendint", .{ index2 });
                    _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* });
                    _ = Inheritance.call(stringBuilder.?, "appendlong", .{ Inheritance.number(i64, self.totalCalls[@intCast(index)][@intCast(index2)]) });
                }
                }
            }
            }
        }
        _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        if (Inheritance.call(stringBuilder.?, "length", .{  }) > Inheritance.call(self.TOTAL_CALLS.?, "length", .{  }) + 1) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuilder)), self, Inheritance.fieldPointer(commonStrings.?, "PROCESS").* });
        }
    }
};

