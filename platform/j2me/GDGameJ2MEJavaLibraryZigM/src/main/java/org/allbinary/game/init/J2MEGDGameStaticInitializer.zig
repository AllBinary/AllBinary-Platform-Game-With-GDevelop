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
// package org.allbinary.game.init

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ResourceInitialization = @import("org/allbinary/game/resource/ResourceInitialization.zig").ResourceInitialization;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
// const CommandListener = @import("javax/microedition/lcdui/CommandListener.zig").CommandListener;
const GDGameGameFeatures = @import("org/allbinary/game/configuration/GDGameGameFeatures.zig").GDGameGameFeatures;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const J2MEGDGameStaticInitializer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.J2MEGDGameStaticInitializer";
    base: GDGameStaticInitializer = undefined,
    platformGameInitialized: bool = false,

    fn initFields(this: *Self) void {
        this.platformGameInitialized = false;
    }
    

    pub fn create2(resourceInitializationArray: []?*ResourceInitialization, portion: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(resourceInitializationArray, portion);
        return this;
    }

    pub fn jinit2(this: *Self, resourceInitializationArray: []?*ResourceInitialization, portion: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ resourceInitializationArray, portion });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn initKey(self: *Self, portion: i32) void {
        _ = Inheritance.callSuper(&self.base, "initKey", .{ portion });
    }
    

    // throws Exception
    pub fn init(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, commandListener: ?*CommandListener, level: i32) void {
        _ = Inheritance.callSuper(&self.base, "init", .{ abeClientInformation, commandListener, level });
        if (Inheritance.call(self, "isPlatformGameInitialized", .{  })) {
            return;
        }
        _ = Inheritance.call(self, "setPlatformGameInitialized", .{ true });
        _ = Inheritance.call(ProgressCanvasFactory.getInstance().?, "addNormalPortion", .{ 50, String.literal("Game Options") });
        _ = GDGameGameFeatures.create().init();
    }
    

    pub fn setPlatformGameInitialized(self: *Self, platformGameInitialized: bool) void {
        self.platformGameInitialized = platformGameInitialized;
    }
    

    pub fn isPlatformGameInitialized(self: *Self) bool {
        return self.platformGameInitialized;
    }
};

