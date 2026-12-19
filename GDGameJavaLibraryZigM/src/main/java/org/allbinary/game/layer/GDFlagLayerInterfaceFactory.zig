// 
// To change this template, choose Tools | Templates 
// and open the template in the editor.  
// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const NullRotationAnimationFactory = @import("org/allbinary/animation/NullRotationAnimationFactory.zig").NullRotationAnimationFactory;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const RectangleFactory = @import("org/allbinary/graphics/RectangleFactory.zig").RectangleFactory;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const LayerInterfaceFactoryInterface = @import("org/allbinary/layer/LayerInterfaceFactoryInterface.zig").LayerInterfaceFactoryInterface;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDRotationBehaviorFactory = @import("org/allbinary/game/layer/GDRotationBehaviorFactory.zig").GDRotationBehaviorFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDFlagLayerInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDFlagLayerInterfaceFactory";
    pub const java_virtual = true;
    pub const java_interfaces = .{ LayerInterfaceFactoryInterface };
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    index: i32 = 0,
    // Implements LayerInterfaceFactoryInterface
    var instance: ?*GDFlagLayerInterfaceFactory = null;
    const NAME: ?*String = String.literal("GDFlagLayerInterfaceFactory");

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDFlagLayerInterfaceFactory.create();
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
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.index = 0;
    }
    

    pub fn getInstance() ?*GDFlagLayerInterfaceFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDFlagLayerInterfaceFactory, Inheritance.upcast(?*GDFlagLayerInterfaceFactory, GDFlagLayerInterfaceFactory.instance));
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
        this.initFields();
    }
    

    // throws Exception
    pub fn getNextInstance(self: *Self, hashtable: ?*ABHashtable, x: i32, y: i32, z: i32) ?*AllBinaryLayer {
        _ = &self;
        const gameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        const gameLayerDestroyedList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        const behaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        const groupInterface: []?*Group = (allocator.dupe(?*Group, &[_]?*Group{  }) catch unreachable);
        const animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, NullRotationAnimationFactory.getFactoryInstance()) }) catch unreachable);
        const proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = (allocator.dupe(?*BasicAnimationInterfaceFactoryInterface, &[_]?*BasicAnimationInterfaceFactoryInterface{ Inheritance.upcast(?*BasicAnimationInterfaceFactoryInterface, NullRotationAnimationFactory.getFactoryInstance()) }) catch unreachable);
        const layerInfo: ?*Rectangle = Inheritance.upcast(?*Rectangle, (jclinit_N66586: { Inheritance.clinit(RectangleFactory); break :jclinit_N66586 Inheritance.Declaring(RectangleFactory, "SINGLETON").SINGLETON; }));
        const rectangleArrayOfArrays: [][]?*Rectangle = (jclinit_N66636: { Inheritance.clinit(RectangleFactory); break :jclinit_N66636 Inheritance.Declaring(RectangleFactory, "ARRAY_OF_ARRAYS").ARRAY_OF_ARRAYS; });
        const gameLayerFactory: ?*GDGameLayerFactory = Inheritance.callStatic(GDGameLayerFactory, "create10", .{ gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false });
        const gdObject: ?*GDObject = Inheritance.callStatic(GDObject, "create4", .{ 0, 0, GDFlagLayerInterfaceFactory.NAME, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
        _ = Inheritance.call(gdObject.?, "set", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*, x, y, z });
        const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.call(gameLayerFactory.?, "create_Method", .{ -1, GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0, 0.0, GDConditionWithGroupActions.create() }));
        _ = Inheritance.call(layer.?, "setAllBinaryGameLayerManager", .{ Inheritance.cast(?*AllBinaryGameLayerManager, Inheritance.call(hashtable.?, "get", .{ (jclinit_N67125: { Inheritance.clinit(AllBinaryGameLayerManager); break :jclinit_N67125 Inheritance.Declaring(AllBinaryGameLayerManager, "ID").ID; }) })) });
        return Inheritance.upcast(?*AllBinaryLayer, Inheritance.upcast(?*AllBinaryLayer, layer));
    }
};

