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

pub const CallCountGDNodeStats = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.CallCountGDNodeStats";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    TOTAL_CALLS: ?*String = null,
    SIZE: i32 = 0,
    totalCalls: [][]i64 = &.{},

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.TOTAL_CALLS, String.literal("total calls: "));
        this.SIZE = 16;
        JavaRc.store(&this.totalCalls, array_N65858: { const array_N65858_array = Inheritance.allocateArray([]i64, (Inheritance.arraySize(this.SIZE) orelse return)) catch unreachable; const array_N65858_d2: usize = (Inheritance.arraySize(15000) orelse return); for (array_N65858_array) |*array_N65858_row| { JavaRc.init(array_N65858_row, Inheritance.allocateArray(i64, array_N65858_d2) catch unreachable); @memset(array_N65858_row.*, 0); } break :array_N65858 array_N65858_array; });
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
                while ((index < @as(i32, 15000))) : (index +%= 1) {
                (Inheritance.at(JavaRc.rd((Inheritance.at(JavaRc.rd(self.totalCalls), index2) orelse return).*), index) orelse return).* = 0;
                }
            }
            }
        }
    }
    

    pub fn push(self: *Self, index: i32, name: i32) void {
        (Inheritance.at(JavaRc.rd((Inheritance.at(JavaRc.rd(self.totalCalls), index) orelse return).*), name) orelse return).* +%= 1;
    }
    

    pub fn log(self: *Self, stringBuilder: ?*StringMaker) void {
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return));
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, (Inheritance.jx(CommonSeps.getInstance()) orelse return));
        _ = (Inheritance.jx(jcall_N66444: { const jcall_N66444_jo = stringBuilder; const jcall_N66444_ja = .{ 0, (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).length()) orelse return) }; break :jcall_N66444 (jcall_N66444_jo orelse { Inheritance.raiseNull(); return; }).delete(jcall_N66444_ja[0], jcall_N66444_ja[1]); }) orelse return);
        _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(self.TOTAL_CALLS))) orelse return);
        {
            var index: i32 = 0;
            while ((index < self.SIZE)) : (index +%= 1) {
            const jrcl_N66554 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66554);
            {
                var index2: i32 = 0;
                while ((index2 < @as(i32, 15000))) : (index2 +%= 1) {
                const jrcl_N66563 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66563);
                if (((Inheritance.at((Inheritance.at(JavaRc.rd(self.totalCalls), index) orelse return).*, index2) orelse return).* > @as(i64, 20))) {
                    _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).appendint(index)) orelse return);
                    _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return; }), "COLON").*))) orelse return);
                    _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).appendint(index2)) orelse return);
                    _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return; }), "COLON").*))) orelse return);
                    _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).appendlong((Inheritance.at((Inheritance.at(JavaRc.rd(self.totalCalls), index) orelse return).*, index2) orelse return).*)) orelse return);
                }
                }
            }
            }
        }
        _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return; }), "NEW_LINE").*))) orelse return);
        if (((Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).length()) orelse return) > ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.TOTAL_CALLS) orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) +% @as(i32, 1)))) {
            _ = (Inheritance.jx(jcall_N67220: { const jcall_N67220_jo = JavaRc.rd(self.logUtil); const jcall_N67220_ja = .{ (Inheritance.jx(Object.toString(Object.of(stringBuilder))) orelse return), self, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return; }), "PROCESS").*) }; break :jcall_N67220 Inheritance.call((jcall_N67220_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N67220_ja); }) orelse return);
        }
    }
};

