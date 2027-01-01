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
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDSingleAnimationBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDSingleAnimationBehavior";
    base: GDAnimationBehaviorBase = undefined,
    elapsedTime: i64 = 0,
    pub var instance: ?*GDSingleAnimationBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDSingleAnimationBehavior.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDSingleAnimationBehavior");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDSingleAnimationBehavior");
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

    fn initFields(this: *Self) void {
        this.elapsedTime = 0;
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
    

    pub fn getInstance() ?*GDSingleAnimationBehavior {
        if (Self.jclinit()) return Inheritance.none(?*GDSingleAnimationBehavior);
        return Inheritance.upcast(?*GDSingleAnimationBehavior, Inheritance.upcast(?*GDSingleAnimationBehavior, JavaRc.rd(GDSingleAnimationBehavior.instance)));
    }
    

    pub fn animate(self: *Self, gdObject: ?*GDObject, initIndexedAnimationInterfaceArray: []?*IndexedAnimation, timeDelta: i64) void {
        { // try
            jtry_3: {
            self.elapsedTime = (self.elapsedTime +% timeDelta);
            if ((self.elapsedTime > @as(i64, 200))) {
                self.elapsedTime = (self.elapsedTime -% @as(i64, 200));
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(initIndexedAnimationInterfaceArray, Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); break :jtry_3; }), "animation").*) orelse break :jtry_3).*) orelse { Inheritance.raiseNull(); break :jtry_3; }), "nextFrame", .{  })) orelse break :jtry_3);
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

