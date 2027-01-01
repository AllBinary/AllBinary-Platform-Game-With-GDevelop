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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const IndexedAnimationBehavior = @import("org/allbinary/animation/IndexedAnimationBehavior.zig").IndexedAnimationBehavior;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

pub const GDIndividualAnimationBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDIndividualAnimationBehavior";
    base: GDAnimationBehaviorBase = undefined,
    pub var instance: ?*GDIndividualAnimationBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDIndividualAnimationBehavior.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDIndividualAnimationBehavior");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDIndividualAnimationBehavior");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(GDAnimationBehaviorBase)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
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
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*GDIndividualAnimationBehavior {
        if (Self.jclinit()) return Inheritance.none(?*GDIndividualAnimationBehavior);
        return Inheritance.upcast(?*GDIndividualAnimationBehavior, Inheritance.upcast(?*GDIndividualAnimationBehavior, JavaRc.rd(GDIndividualAnimationBehavior.instance)));
    }
    

    pub fn hasAnimationEnded(current: ?*IndexedAnimation) bool {
        const JReturn_2 = bool;
        if (Self.jclinit()) return Inheritance.none(bool);
        if ((!(Inheritance.jx(Inheritance.call((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "isLastFrame", .{  })) orelse return Inheritance.none(JReturn_2)) or !(Object.instanceOf(Object.of((Inheritance.jx(Inheritance.call((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getAnimationBehavior", .{  })) orelse return Inheritance.none(JReturn_2))), IndexedAnimationBehavior)))) {
            return false;
        }
        const behavior: ?*IndexedAnimationBehavior = Inheritance.upcast(?*IndexedAnimationBehavior, (Inheritance.jx(Inheritance.cast(?*IndexedAnimationBehavior, (Inheritance.jx(Inheritance.call((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "getAnimationBehavior", .{  })) orelse return Inheritance.none(JReturn_2)))) orelse return Inheritance.none(JReturn_2)));
        return ((Inheritance.fieldPointer((behavior orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "loopTotal").* >= @as(i32, 0)) and (Inheritance.fieldPointer((behavior orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "elapsedTime").* >= Inheritance.fieldPointer((behavior orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "frameDelayTime").*));
    }
    

    pub fn animate(self: *Self, gdObject: ?*GDObject, initIndexedAnimationInterfaceArray: []?*IndexedAnimation, timeDelta: i64) void {
        { // try
            jtry_4: {
            if (((timeDelta <= @as(i64, 0)) or (Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); break :jtry_4; }), "timeScale").* == @as(f32, @floatFromInt(@as(i32, 0)))))) {
                return;
            }
            const indexedAnimation: ?*IndexedAnimation = Inheritance.upcast(?*IndexedAnimation, JavaRc.rd((Inheritance.at(initIndexedAnimationInterfaceArray, Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); break :jtry_4; }), "animation").*) orelse break :jtry_4).*));
            const expected: i32 = (Inheritance.jx((gdObject orelse { Inheritance.raiseNull(); break :jtry_4; }).animationFrameCount()) orelse break :jtry_4);
            if (((expected > @as(i32, 0)) and (expected != (Inheritance.jx(Inheritance.call((indexedAnimation orelse { Inheritance.raiseNull(); break :jtry_4; }), "getSize", .{  })) orelse break :jtry_4)))) {
                return;
            }
            const timing: ?*IndexedAnimationBehavior = Inheritance.upcast(?*IndexedAnimationBehavior, (Inheritance.jx(Inheritance.cast(?*IndexedAnimationBehavior, (Inheritance.jx(Inheritance.call((indexedAnimation orelse { Inheritance.raiseNull(); break :jtry_4; }), "getAnimationBehavior", .{  })) orelse break :jtry_4))) orelse break :jtry_4));
            const forward: bool = (Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); break :jtry_4; }), "timeScale").* > @as(f32, @floatFromInt(@as(i32, 0))));
            const looping: bool = (Inheritance.fieldPointer((timing orelse { Inheritance.raiseNull(); break :jtry_4; }), "loopTotal").* < @as(i32, 0));
            const delay: i64 = Inheritance.fieldPointer((timing orelse { Inheritance.raiseNull(); break :jtry_4; }), "frameDelayTime").*;
            const scaledDelta: i64 = Inheritance.rounded(i64, (@as(f64, @floatFromInt(timeDelta)) * Inheritance.abs(@as(f64, @floatCast(Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); break :jtry_4; }), "timeScale").*)))));
            const elapsed: i64 = (Inheritance.smaller(i64, Inheritance.fieldPointer((timing orelse { Inheritance.raiseNull(); break :jtry_4; }), "elapsedTime").*, (@as(i64, std.math.maxInt(i64)) -% scaledDelta)) +% scaledDelta);
            var steps: i64 = (if ((delay > @as(i64, 0))) (Inheritance.quotient(i64, elapsed, delay) orelse break :jtry_4) else 1);
            Inheritance.fieldPointer((timing orelse { Inheritance.raiseNull(); break :jtry_4; }), "elapsedTime").* = (if ((delay > @as(i64, 0))) (Inheritance.remainder(i64, elapsed, delay) orelse break :jtry_4) else 0);
            const size: i32 = (Inheritance.jx(Inheritance.call((indexedAnimation orelse { Inheritance.raiseNull(); break :jtry_4; }), "getSize", .{  })) orelse break :jtry_4);
            if ((looping and (size > @as(i32, 0)))) {
                steps = (Inheritance.remainder(i64, steps, @as(i64, size)) orelse break :jtry_4);
            } else {
                steps = Inheritance.smaller(i64, steps, @as(i64, Inheritance.larger(i32, @as(i32, 1), size)));
            }
            while ((steps > @as(i64, 0))) {
                const jrcl_N67418 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67418);
                if (((!looping and forward) and (Inheritance.jx(Inheritance.call((indexedAnimation orelse { Inheritance.raiseNull(); break :jtry_4; }), "isLastFrame", .{  })) orelse break :jtry_4))) {
                    Inheritance.fieldPointer((timing orelse { Inheritance.raiseNull(); break :jtry_4; }), "elapsedTime").* = delay;
                    break;
                }
                if (forward) {
                    _ = (Inheritance.jx(Inheritance.call((indexedAnimation orelse { Inheritance.raiseNull(); break :jtry_4; }), "nextFrame", .{  })) orelse break :jtry_4);
                } else {
                    _ = (Inheritance.jx(Inheritance.call((indexedAnimation orelse { Inheritance.raiseNull(); break :jtry_4; }), "previousFrame", .{  })) orelse break :jtry_4);
                }
                steps -%= 1;
            }
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.logUtil) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, String.literal("animate"), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
};

