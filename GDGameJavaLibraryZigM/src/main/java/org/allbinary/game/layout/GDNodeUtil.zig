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
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDNodes = @import("org/allbinary/game/layout/GDNodes.zig").GDNodes;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const GDNodeUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDNodeUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    NULL_GDNODE: ?*GDNode = null,
    gdNodesList: ?*BasicArrayList = null,
    pub var instance: ?*GDNodeUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDNodeUtil.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layout.GDNodeUtil");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layout.GDNodeUtil");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.NULL_GDNODE, (Inheritance.jx(GDNode.create1(@as(i32, std.math.minInt(i32)))) orelse return));
        JavaRc.store(&this.gdNodesList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
    }

    pub fn create() *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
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
    

    pub fn getInstance() ?*GDNodeUtil {
        if (Self.jclinit()) return Inheritance.none(?*GDNodeUtil);
        return Inheritance.upcast(?*GDNodeUtil, Inheritance.upcast(?*GDNodeUtil, JavaRc.rd(GDNodeUtil.instance)));
    }
    

    pub fn getOrCreateInstance(self: *Self, index: i32) ?*GDNodes {
        const JReturn_2 = ?*GDNodes;
        while ((index > ((Inheritance.jx((JavaRc.rd(self.gdNodesList) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).size()) orelse return Inheritance.none(JReturn_2)) -% @as(i32, 1)))) {
            const jrcl_N65892 = JavaRc.enter(); defer JavaRc.leave(jrcl_N65892);
            _ = (Inheritance.jx(jcall_N65904: { const jcall_N65904_jo = JavaRc.rd(self.gdNodesList); const jcall_N65904_ja = .{ (Inheritance.jx(GDNodes.create()) orelse return Inheritance.none(JReturn_2)) }; break :jcall_N65904 Inheritance.call((jcall_N65904_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "add", jcall_N65904_ja); }) orelse return Inheritance.none(JReturn_2));
        }
        return Inheritance.upcast(?*GDNodes, Inheritance.upcast(?*GDNodes, (Inheritance.jx(Inheritance.cast(?*GDNodes, (Inheritance.jx((JavaRc.rd(self.gdNodesList) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).get(index)) orelse return Inheritance.none(JReturn_2)))) orelse return Inheritance.none(JReturn_2))));
    }
};

