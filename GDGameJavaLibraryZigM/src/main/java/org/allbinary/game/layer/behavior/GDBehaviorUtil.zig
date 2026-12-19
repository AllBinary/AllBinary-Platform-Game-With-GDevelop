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
// package org.allbinary.game.layer.behavior

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DraggableBehavior = @import("org/allbinary/game/layer/behavior/DraggableBehavior.zig").DraggableBehavior;
const GDBehavior = @import("org/allbinary/game/layer/behavior/GDBehavior.zig").GDBehavior;
const PathFindingBehavior = @import("org/allbinary/game/layer/behavior/PathFindingBehavior.zig").PathFindingBehavior;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDBehaviorUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.behavior.GDBehaviorUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    PATHFINDING_BEHAVIOR_INDEX: i32 = 0,
    DRAGGABLE_BEHAVIOR_INDEX: i32 = 0,
    MAX: i32 = 0,
    var instance: ?*GDBehaviorUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDBehaviorUtil.create();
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
        this.PATHFINDING_BEHAVIOR_INDEX = 0;
        this.DRAGGABLE_BEHAVIOR_INDEX = 1;
        this.MAX = this.DRAGGABLE_BEHAVIOR_INDEX + 1;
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
    

    pub fn getInstance() ?*GDBehaviorUtil {
        Self.jclinit();
        return Inheritance.upcast(?*GDBehaviorUtil, Inheritance.upcast(?*GDBehaviorUtil, GDBehaviorUtil.instance));
    }
    

    pub fn getInstance1(self: *Self, index: i32) ?*GDBehavior {
        if (index == self.PATHFINDING_BEHAVIOR_INDEX) {
            return Inheritance.upcast(?*GDBehavior, PathFindingBehavior.getInstance());
        } else if (index == self.DRAGGABLE_BEHAVIOR_INDEX) {
            return Inheritance.upcast(?*GDBehavior, DraggableBehavior.getInstance());
        } else {
            std.debug.panic("{any}", .{error.RuntimeException});
        }
    }
};

