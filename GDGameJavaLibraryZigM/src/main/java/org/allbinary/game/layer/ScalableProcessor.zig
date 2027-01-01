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
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const ScalableBaseProcessor = @import("org/allbinary/game/layer/ScalableBaseProcessor.zig").ScalableBaseProcessor;

pub const ScalableProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.ScalableProcessor";
    base: ScalableBaseProcessor = undefined,
    pub var instance: ?*ScalableProcessor = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(ScalableProcessor.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.ScalableProcessor");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.ScalableProcessor");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(ScalableBaseProcessor)) return true;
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
    

    pub fn getInstance() ?*ScalableProcessor {
        if (Self.jclinit()) return Inheritance.none(?*ScalableProcessor);
        return Inheritance.upcast(?*ScalableProcessor, Inheritance.upcast(?*ScalableProcessor, JavaRc.rd(ScalableProcessor.instance)));
    }
    

    pub fn process(self: *Self, gameLayer: ?*GDGameLayer, initIndexedAnimationInterface: ?*IndexedAnimation) void {
        _ = &self;
        const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((gameLayer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
        _ = Inheritance.call((initIndexedAnimationInterface orelse { Inheritance.raiseNull(); return; }), "setScale", .{ Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "scaleX").*, Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "scaleY").* });
    }
};

