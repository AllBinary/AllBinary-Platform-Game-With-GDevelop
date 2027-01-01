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
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const NullRunnable = @import("org/allbinary/thread/NullRunnable.zig").NullRunnable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;

pub const GDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDNodes";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    runnableList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.runnableList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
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
    

    pub fn process(self: *Self) void {
        var gdNode: ?*GDNode = null;
        const size2: i32 = (Inheritance.jx((JavaRc.rd(self.runnableList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size2)) : (index +%= 1) {
            const jrcl_N65913 = JavaRc.enter(); defer JavaRc.leave(jrcl_N65913);
            gdNode = JavaRc.hold(jrcl_N65913 - 1, Inheritance.upcast(@TypeOf(gdNode), (Inheritance.jx(Inheritance.cast(?*GDNode, (Inheritance.jx((JavaRc.rd(self.runnableList) orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return)));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((gdNode orelse { Inheritance.raiseNull(); return; }), "currentRunnable").*) orelse { Inheritance.raiseNull(); return; }), "run", .{  })) orelse return);
            }
        }
    }
    

    pub fn clear(self: *Self) void {
        var gdNode: ?*GDNode = null;
        const size2: i32 = (Inheritance.jx((JavaRc.rd(self.runnableList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size2)) : (index +%= 1) {
            const jrcl_N66243 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66243);
            gdNode = JavaRc.hold(jrcl_N66243 - 1, Inheritance.upcast(@TypeOf(gdNode), (Inheritance.jx(Inheritance.cast(?*GDNode, (Inheritance.jx((JavaRc.rd(self.runnableList) orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return)));
            _ = value_N66335: { const value_N66335_jo = gdNode; const value_N66335_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N66335_jo.?, "currentRunnable").*), Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((gdNode orelse { Inheritance.raiseNull(); return; }), "currentRunnable").*), (Inheritance.jx(NullRunnable.getInstance()) orelse return))); JavaRc.store(&Inheritance.fieldPointer((value_N66335_jo orelse { Inheritance.raiseNull(); return; }), "currentRunnable").*, value_N66335_jv); break :value_N66335 {}; };
            }
        }
    }
};

