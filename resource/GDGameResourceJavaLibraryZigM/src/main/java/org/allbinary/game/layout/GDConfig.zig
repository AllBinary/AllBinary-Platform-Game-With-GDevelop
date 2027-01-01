// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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
// package org.allbinary.game.layout

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const SWTUtil = @import("org/allbinary/game/layer/SWTUtil.zig").SWTUtil;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;

pub const GDConfig = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDConfig";
    pub const java_numeric_methods = .{ .{ "getScale2", "getScale2" }, };
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    fingerControls: bool = false,
    exactText: bool = false,
    pub var instance: ?*GDConfig = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDConfig.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layout.GDConfig");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layout.GDConfig");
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
        _ = this;
        
        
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
    

    pub fn getInstance() ?*GDConfig {
        if (Self.jclinit()) return Inheritance.none(?*GDConfig);
        return Inheritance.upcast(?*GDConfig, Inheritance.upcast(?*GDConfig, JavaRc.rd(GDConfig.instance)));
    }
    

    pub fn getScale(self: *Self) f32 {
        _ = &self;
        const JReturn_2 = f32;
        if ((Inheritance.jx(AndroidUtil.isAndroid()) orelse return Inheritance.none(JReturn_2))) {
            return @as(f32, 0.75);
        } else {
            return @as(f32, 1.0);
        }
    }
    

    pub fn getScale2(self: *Self) f32 {
        _ = &self;
        const JReturn_3 = f32;
        if ((Inheritance.jx(AndroidUtil.isAndroid()) orelse return Inheritance.none(JReturn_3))) {
            return @as(f32, 0.75);
        } else {
            return @as(f32, 2.0);
        }
    }
    

    pub fn getInverseScale(self: *Self) f32 {
        _ = &self;
        const JReturn_4 = f32;
        if ((Inheritance.jx(AndroidUtil.isAndroid()) orelse return Inheritance.none(JReturn_4))) {
            return @as(f32, 1.0);
        } else {
            return @as(f32, 0.75);
        }
    }
    

    pub fn getScaleHack(self: *Self) i32 {
        _ = &self;
        const JReturn_5 = i32;
        if (((jclinit_N66129: { if (Inheritance.initialize(SWTUtil)) return Inheritance.none(JReturn_5); break :jclinit_N66129 SWTUtil.isSWT; }) or (Inheritance.jx(AndroidUtil.isAndroid()) orelse return Inheritance.none(JReturn_5)))) {
            return 2;
        } else {
            return 3;
        }
    }
    

    pub fn getFontScale(self: *Self, fontSize: f32) f32 {
        _ = &self;
        const JReturn_6 = f32;
        if ((Inheritance.jx(AndroidUtil.isAndroid()) orelse return Inheritance.none(JReturn_6))) {
            return fontSize;
        } else {
            return (fontSize / @as(f32, @floatFromInt(@as(i32, 2))));
        }
    }
    

    pub fn getGameScale(self: *Self, androidScale: f32, htmlScale: f32, j2seScale: f32) f32 {
        _ = &self;
        const JReturn_7 = f32;
        if ((Inheritance.jx(AndroidUtil.isAndroid()) orelse return Inheritance.none(JReturn_7))) {
            return androidScale;
        } else {
            if ((Inheritance.jx(J2MEUtil.isHTML()) orelse return Inheritance.none(JReturn_7))) {
                return htmlScale;
            } else {
                return j2seScale;
            }
        }
    }
    

    pub fn setFingerControls(self: *Self, fingerControls: bool) void {
        self.fingerControls = fingerControls;
    }
    

    pub fn isFingerControls(self: *Self) bool {
        return self.fingerControls;
    }
    

    pub fn setExactText(self: *Self, exactText: bool) void {
        self.exactText = exactText;
    }
    

    pub fn getTextScale(self: *Self, layoutScale: f32) f32 {
        const JReturn_11 = f32;
        return (if (self.exactText) @as(f32, 1.0) else (Inheritance.jx(self.getScaleThreed(layoutScale)) orelse return Inheritance.none(JReturn_11)));
    }
    

    pub fn getScaleThreed(self: *Self, layoutScale: f32) f32 {
        _ = &self;
        const JReturn_12 = f32;
        const features: ?*Features = Inheritance.upcast(?*Features, (Inheritance.jx(Features.getInstance()) orelse return Inheritance.none(JReturn_12)));
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, (Inheritance.jx(OpenGLFeatureFactory.getInstance()) orelse return Inheritance.none(JReturn_12)));
        var isThreed: bool = false;
        if (((Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((openGLFeatureFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "OPENGL_2D_AND_3D").*) })) orelse return Inheritance.none(JReturn_12)) or (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((openGLFeatureFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "OPENGL_3D").*) })) orelse return Inheritance.none(JReturn_12)))) {
            isThreed = true;
        }
        if (((Inheritance.jx(AndroidUtil.isAndroid()) orelse return Inheritance.none(JReturn_12)) and isThreed)) {
            return layoutScale;
        } else {
            return @as(f32, 1.0);
        }
    }
};

