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
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const IndexedAnimationBehavior = @import("org/allbinary/animation/IndexedAnimationBehavior.zig").IndexedAnimationBehavior;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDIndividualAnimationBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDIndividualAnimationBehavior";
    base: GDAnimationBehaviorBase = undefined,
    var instance: ?*GDIndividualAnimationBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDIndividualAnimationBehavior.create();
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
        Inheritance.clinit(GDAnimationBehaviorBase);
        staticInit();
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*GDIndividualAnimationBehavior {
        Self.jclinit();
        return Inheritance.upcast(?*GDIndividualAnimationBehavior, Inheritance.upcast(?*GDIndividualAnimationBehavior, GDIndividualAnimationBehavior.instance));
    }
    

    pub fn animate(self: *Self, gdObject: ?*GDObject, initIndexedAnimationInterfaceArray: []?*IndexedAnimation, timeDelta: i64) void {
        _ = &self;
        { // try
            const indexedAnimation: ?*IndexedAnimation = Inheritance.upcast(?*IndexedAnimation, initIndexedAnimationInterfaceArray[@intCast(Inheritance.fieldPointer(gdObject.?, "animation").*)]);
            const indexedAnimationBehavior: ?*IndexedAnimationBehavior = Inheritance.upcast(?*IndexedAnimationBehavior, Inheritance.cast(?*IndexedAnimationBehavior, Inheritance.call(indexedAnimation.?, "getAnimationBehavior", .{  })));
            if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(indexedAnimationBehavior.?, "loopTotal").*, 0) or !Inheritance.call(indexedAnimation.?, "isLastFrame", .{  })) {
                Inheritance.fieldPointer(indexedAnimationBehavior.?, "elapsedTime").* += timeDelta;
                if (Inheritance.arithmetic(.greater, Inheritance.fieldPointer(indexedAnimationBehavior.?, "elapsedTime").*, (Inheritance.divide(Inheritance.fieldPointer(indexedAnimationBehavior.?, "frameDelayTime").*, Inheritance.abs(Inheritance.fieldPointer(gdObject.?, "timeScale").*))))) {
                    Inheritance.fieldPointer(indexedAnimationBehavior.?, "elapsedTime").* = 0;
                    if (Inheritance.arithmetic(.greater, Inheritance.fieldPointer(gdObject.?, "timeScale").*, 0)) {
                        _ = Inheritance.call(indexedAnimation.?, "nextFrame", .{  });
                    } else {
                        _ = Inheritance.call(indexedAnimation.?, "previousFrame", .{  });
                    }
                }
            }
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, String.literal("animate"), e });
    }
};

