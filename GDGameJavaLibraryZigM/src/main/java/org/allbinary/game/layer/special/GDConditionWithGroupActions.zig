//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.layer.special

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;

pub const GDConditionWithGroupActions = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.special.GDConditionWithGroupActions";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    groupWithActionsList: ?*BasicArrayList = null,
    actionForGroupsList: ?*BasicArrayList = null,
    pub var NULL_GD_CONDITION_WITH_GROUP_ACTIONS: ?*GDConditionWithGroupActions = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NULL_GD_CONDITION_WITH_GROUP_ACTIONS, (Inheritance.jx(GDConditionWithGroupActions.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.special.GDConditionWithGroupActions");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.special.GDConditionWithGroupActions");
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
        JavaRc.store(&this.groupWithActionsList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.actionForGroupsList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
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
        this.initFields(); if (Inheritance.thrown()) return;
    }
    

    pub fn append(self: *Self, stringBuilder: ?*StringMaker) void {
        _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).append(String.literal("GDConditionWithGroupActions: "))) orelse return);
        const size: i32 = (Inheritance.jx((JavaRc.rd(self.groupWithActionsList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        _ = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return; }).appendint(size)) orelse return);
        _ = (Inheritance.jx(jcall_N66037: { const jcall_N66037_jo = stringBuilder; const jcall_N66037_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(CommonSeps.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "SPACE").*) }; break :jcall_N66037 (jcall_N66037_jo orelse { Inheritance.raiseNull(); return; }).append(jcall_N66037_ja[0]); }) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N66101 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66101);
            _ = (Inheritance.jx(jcall_N66113: { const jcall_N66113_jo = stringBuilder; const jcall_N66113_ja = .{ (Inheritance.jx(Object.toString(Object.of((Inheritance.jx((JavaRc.rd(self.groupWithActionsList) orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return)))) orelse return) }; break :jcall_N66113 (jcall_N66113_jo orelse { Inheritance.raiseNull(); return; }).append(jcall_N66113_ja[0]); }) orelse return);
            }
        }
    }
};

