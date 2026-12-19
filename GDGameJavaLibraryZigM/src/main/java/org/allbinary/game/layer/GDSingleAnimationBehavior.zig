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
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDSingleAnimationBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDSingleAnimationBehavior";
    base: GDAnimationBehaviorBase = undefined,
    elapsedTime: i64 = 0,
    var instance: ?*GDSingleAnimationBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDSingleAnimationBehavior.create();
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

    fn initFields(this: *Self) void {
        this.elapsedTime = 0;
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
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*GDSingleAnimationBehavior {
        Self.jclinit();
        return Inheritance.upcast(?*GDSingleAnimationBehavior, Inheritance.upcast(?*GDSingleAnimationBehavior, GDSingleAnimationBehavior.instance));
    }
    

    pub fn animate(self: *Self, gdObject: ?*GDObject, initIndexedAnimationInterfaceArray: []?*IndexedAnimation, timeDelta: i64) void {
        { // try
            self.elapsedTime += timeDelta;
            if (self.elapsedTime > 200) {
                self.elapsedTime = self.elapsedTime - 200;
                _ = Inheritance.call(initIndexedAnimationInterfaceArray[@intCast(Inheritance.fieldPointer(gdObject.?, "animation").*)].?, "nextFrame", .{  });
            }
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, String.literal("animate"), e });
    }
};

