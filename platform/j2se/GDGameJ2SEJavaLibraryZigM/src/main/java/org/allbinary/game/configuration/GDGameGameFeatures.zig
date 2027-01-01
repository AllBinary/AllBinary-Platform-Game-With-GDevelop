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
// package org.allbinary.game.configuration

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GameConfigurationCentral = @import("org/allbinary/game/configuration/GameConfigurationCentral.zig").GameConfigurationCentral;
const GameConfigurationSingleton = @import("org/allbinary/game/configuration/GameConfigurationSingleton.zig").GameConfigurationSingleton;
const GameFeatureChoiceGroups = @import("org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.zig").GameFeatureChoiceGroups;
const GameFeatureFactory = @import("org/allbinary/game/configuration/feature/GameFeatureFactory.zig").GameFeatureFactory;
const SensorFeatureFactory = @import("org/allbinary/game/configuration/feature/SensorFeatureFactory.zig").SensorFeatureFactory;
const InitInterface = @import("org/allbinary/init/InitInterface.zig").InitInterface;

pub const GDGameGameFeatures = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.GDGameGameFeatures";
    pub const java_virtual = true;
    pub const java_interfaces = .{ InitInterface };
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    GRAPHICS_OPTIONS: ?*String = null,
    // Implements InitInterface

    fn initFields(this: *Self) void {
        JavaRc.store(&this.GRAPHICS_OPTIONS, String.literal("Graphics Options"));
    }
    

    pub fn create() *Self {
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
    

    pub fn init(self: *Self) void {
        const sensorFeatureFactory: ?*SensorFeatureFactory = Inheritance.upcast(?*SensorFeatureFactory, (Inheritance.jx(SensorFeatureFactory.getInstance()) orelse return)); _ = sensorFeatureFactory;
        const gameFeatureFactory: ?*GameFeatureFactory = Inheritance.upcast(?*GameFeatureFactory, (Inheritance.jx(GameFeatureFactory.getInstance()) orelse return));
        const gameConfigurationSingleton: ?*GameConfigurationSingleton = Inheritance.upcast(?*GameConfigurationSingleton, (Inheritance.jx(GameConfigurationSingleton.getInstance()) orelse return));
        const gameConfigurationCentral: ?*GameConfigurationCentral = Inheritance.upcast(?*GameConfigurationCentral, (Inheritance.jx(GameConfigurationCentral.getInstance()) orelse return));
        _ = (Inheritance.jx((gameConfigurationSingleton orelse { Inheritance.raiseNull(); return; }).add(JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); return; }), "VIBRATION").*))) orelse return);
        _ = (Inheritance.jx((gameConfigurationSingleton orelse { Inheritance.raiseNull(); return; }).add(JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); return; }), "ORIENTATION").*))) orelse return);
        _ = (Inheritance.jx((gameConfigurationSingleton orelse { Inheritance.raiseNull(); return; }).add(JavaRc.rd(Inheritance.fieldPointer((gameConfigurationCentral orelse { Inheritance.raiseNull(); return; }), "SPEED").*))) orelse return);
        const multipleList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return));
        _ = (Inheritance.jx(Inheritance.call((multipleList orelse { Inheritance.raiseNull(); return; }), "add", .{ JavaRc.rd(Inheritance.fieldPointer((gameFeatureFactory orelse { Inheritance.raiseNull(); return; }), "SOUND").*) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((multipleList orelse { Inheritance.raiseNull(); return; }), "add", .{ JavaRc.rd(Inheritance.fieldPointer((gameFeatureFactory orelse { Inheritance.raiseNull(); return; }), "SCREEN_SHAKE").*) })) orelse return);
        _ = ((Inheritance.jx(GameFeatureChoiceGroups.getMultipleInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).add(JavaRc.rd(self.GRAPHICS_OPTIONS), multipleList);
    }
};

