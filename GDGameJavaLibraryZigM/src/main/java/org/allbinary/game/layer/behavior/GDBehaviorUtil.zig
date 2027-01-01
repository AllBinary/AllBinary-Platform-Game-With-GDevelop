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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    PATHFINDING_BEHAVIOR_INDEX: i32 = 0,
    DRAGGABLE_BEHAVIOR_INDEX: i32 = 0,
    PHYSICS2_BEHAVIOR_INDEX: i32 = 0,
    TOPDOWNMOVEMENT_BEHAVIOR_INDEX: i32 = 0,
    SPRITEPROJECTION_BEHAVIOR_INDEX: i32 = 0,
    MAX: i32 = 0,
    pub var instance: ?*GDBehaviorUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDBehaviorUtil.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.behavior.GDBehaviorUtil");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.behavior.GDBehaviorUtil");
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
        this.PATHFINDING_BEHAVIOR_INDEX = 0;
        this.DRAGGABLE_BEHAVIOR_INDEX = 1;
        this.PHYSICS2_BEHAVIOR_INDEX = 2;
        this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = (this.PHYSICS2_BEHAVIOR_INDEX +% @as(i32, 1));
        this.SPRITEPROJECTION_BEHAVIOR_INDEX = (this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX +% @as(i32, 1));
        this.MAX = (this.SPRITEPROJECTION_BEHAVIOR_INDEX +% @as(i32, 1));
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
    

    pub fn getInstance() ?*GDBehaviorUtil {
        if (Self.jclinit()) return Inheritance.none(?*GDBehaviorUtil);
        return Inheritance.upcast(?*GDBehaviorUtil, Inheritance.upcast(?*GDBehaviorUtil, JavaRc.rd(GDBehaviorUtil.instance)));
    }
    

    pub fn getInstance1(self: *Self, index: i32) ?*GDBehavior {
        const JReturn_2 = ?*GDBehavior;
        if ((index == self.PATHFINDING_BEHAVIOR_INDEX)) {
            return Inheritance.upcast(?*GDBehavior, PathFindingBehavior.getInstance());
        } else if ((index == self.DRAGGABLE_BEHAVIOR_INDEX)) {
            return Inheritance.upcast(?*GDBehavior, DraggableBehavior.getInstance());
        } else {
            { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_2))); return Inheritance.none(JReturn_2); }
        }
    }
};

