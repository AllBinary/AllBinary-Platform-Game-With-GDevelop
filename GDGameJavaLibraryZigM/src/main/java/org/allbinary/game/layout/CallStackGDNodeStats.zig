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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    SIZE: i32 = 0,
    callStack: [][]i32 = &.{},
    total: i32 = 0,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        this.SIZE = 16;
        JavaRc.store(&this.callStack, array_N65818: { const array_N65818_array = Inheritance.allocateArray([]i32, (Inheritance.arraySize(this.SIZE) orelse return)) catch unreachable; const array_N65818_d2: usize = (Inheritance.arraySize(6000) orelse return); for (array_N65818_array) |*array_N65818_row| { JavaRc.init(array_N65818_row, Inheritance.allocateArray(i32, array_N65818_d2) catch unreachable); @memset(array_N65818_row.*, 0); } break :array_N65818 array_N65818_array; });
        this.total = 0;
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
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
            while ((index2 < self.SIZE)) : (index2 +%= 1) {
            {
                var index: i32 = 0;
                while ((index < self.total)) : (index +%= 1) {
                (Inheritance.at(JavaRc.rd((Inheritance.at(JavaRc.rd(self.callStack), index2) orelse return).*), index) orelse return).* = 0;
                }
            }
            }
        }
        self.total = 0;
    }
    

    pub fn push(self: *Self, index: i32, name: i32) void {
        (Inheritance.at(JavaRc.rd((Inheritance.at(JavaRc.rd(self.callStack), index) orelse return).*), value_N66254: { const value_N66254_value = self.total; self.total +%= 1; break :value_N66254 value_N66254_value; }) orelse return).* = name;
    }
    

    pub fn log(self: *Self, stringBuilder: ?*StringMaker, anyType: ?Object) void {
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return));
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, (Inheritance.jx(CommonSeps.getInstance()) orelse return));
        _ = (Inheritance.jx(jcall_N66499: { const jcall_N66499_jo = stringBuilder; const jcall_N66499_ja = .{ 0, (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).length()) orelse return) }; break :jcall_N66499 (jcall_N66499_jo orelse { Inheritance.raiseNull(); return; }).delete(jcall_N66499_ja[0], jcall_N66499_ja[1]); }) orelse return);
        {
            var index2: i32 = 0;
            while ((index2 < self.total)) : (index2 +%= 1) {
            const jrcl_N66561 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66561);
            {
                var index: i32 = 0;
                while ((index < self.SIZE)) : (index +%= 1) {
                const jrcl_N66570 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66570);
                if (((Inheritance.at((Inheritance.at(JavaRc.rd(self.callStack), index) orelse return).*, index2) orelse return).* != @as(i32, 0))) {
                    _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).appendint(index2)) orelse return);
                    _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return; }), "COLON").*))) orelse return);
                    _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).appendint(index)) orelse return);
                    _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return; }), "COLON").*))) orelse return);
                    _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).appendint((Inheritance.at((Inheritance.at(JavaRc.rd(self.callStack), index) orelse return).*, index2) orelse return).*)) orelse return);
                    _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return; }), "SEMICOLON").*))) orelse return);
                    if (((Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).length()) orelse return) > @as(i32, 256))) {
                        _ = (Inheritance.jx(jcall_N67029: { const jcall_N67029_jo = JavaRc.rd(self.logUtil); const jcall_N67029_ja = .{ (Inheritance.jx(Object.toString(Object.of(stringBuilder))) orelse return), anyType, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return; }), "PROCESS").*) }; break :jcall_N67029 Inheritance.call((jcall_N67029_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N67029_ja); }) orelse return);
                        _ = (Inheritance.jx(jcall_N67118: { const jcall_N67118_jo = stringBuilder; const jcall_N67118_ja = .{ 0, (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).length()) orelse return) }; break :jcall_N67118 (jcall_N67118_jo orelse { Inheritance.raiseNull(); return; }).delete(jcall_N67118_ja[0], jcall_N67118_ja[1]); }) orelse return);
                    }
                }
                }
            }
            }
        }
        if (((Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).length()) orelse return) > @as(i32, 0))) {
            _ = (Inheritance.jx(jcall_N67410: { const jcall_N67410_jo = JavaRc.rd(self.logUtil); const jcall_N67410_ja = .{ (Inheritance.jx(Object.toString(Object.of(stringBuilder))) orelse return), anyType, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return; }), "PROCESS").*) }; break :jcall_N67410 Inheritance.call((jcall_N67410_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N67410_ja); }) orelse return);
        }
    }
};

