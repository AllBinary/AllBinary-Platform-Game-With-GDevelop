// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const FrameUtil = @import("org/allbinary/math/FrameUtil.zig").FrameUtil;
const ResetAnimationBehavior = @import("org/allbinary/game/layer/ResetAnimationBehavior.zig").ResetAnimationBehavior;

pub const ResetRotationAnimationBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.ResetRotationAnimationBehavior";
    base: ResetAnimationBehavior = undefined,
    frameUtil: ?*FrameUtil = null,
    pub var instance: ?*ResetRotationAnimationBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(ResetRotationAnimationBehavior.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.ResetRotationAnimationBehavior");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.ResetRotationAnimationBehavior");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(ResetAnimationBehavior)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.frameUtil, Inheritance.upcast(?*FrameUtil, (Inheritance.jx(FrameUtil.getInstance()) orelse return)));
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*ResetRotationAnimationBehavior {
        if (Self.jclinit()) return Inheritance.none(?*ResetRotationAnimationBehavior);
        return Inheritance.upcast(?*ResetRotationAnimationBehavior, Inheritance.upcast(?*ResetRotationAnimationBehavior, JavaRc.rd(ResetRotationAnimationBehavior.instance)));
    }
    

    pub fn resetAnimation(self: *Self, indexedAnimationInterfaceArray: []?*IndexedAnimation, animationIndex: i32) void {
        _ = jcall_N65838: { const jcall_N65838_jo = JavaRc.rd((Inheritance.at(indexedAnimationInterfaceArray, animationIndex) orelse return).*); const jcall_N65838_ja = .{ (Inheritance.jx((JavaRc.rd(self.frameUtil) orelse { Inheritance.raiseNull(); return; }).getFrameForAngle(Inheritance.number(i16, 0), 1)) orelse return) }; break :jcall_N65838 Inheritance.call((jcall_N65838_jo orelse { Inheritance.raiseNull(); return; }), "setFrame", jcall_N65838_ja); };
    }
};

