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
const allocator = std.heap.page_allocator;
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
    jdynamic: ?Object = null,
    groupWithActionsList: ?*BasicArrayList = null,
    actionForGroupsList: ?*BasicArrayList = null,
    pub var NULL_GD_CONDITION_WITH_GROUP_ACTIONS: ?*GDConditionWithGroupActions = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_GD_CONDITION_WITH_GROUP_ACTIONS = GDConditionWithGroupActions.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.groupWithActionsList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.actionForGroupsList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }
    

    pub fn create() *Self {
        Self.jclinit();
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
    

    pub fn append(self: *Self, stringBuilder: ?*StringMaker) void {
        _ = Inheritance.call(stringBuilder.?, "append", .{ String.literal("GDConditionWithGroupActions: ") });
        const size: i32 = Inheritance.call(self.groupWithActionsList.?, "size", .{  });
        _ = Inheritance.call(stringBuilder.?, "appendint", .{ size });
        _ = Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").* });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(stringBuilder.?, "append", .{ Object.toString(Object.of(Inheritance.call(self.groupWithActionsList.?, "get", .{ index }))) });
            }
        }
    }
};

