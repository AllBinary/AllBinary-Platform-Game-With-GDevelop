// 
// To change this template, choose Tools | Templates 
// and open the template in the editor.  
// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    index: i32 = 0,
    // Implements LayerInterfaceFactoryInterface
    pub var instance: ?*GDFlagLayerInterfaceFactory = null;
    pub const NAME: ?*String = String.literal("GDFlagLayerInterfaceFactory");

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDFlagLayerInterfaceFactory.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDFlagLayerInterfaceFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDFlagLayerInterfaceFactory");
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
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        this.index = 0;
    }
    

    pub fn getInstance() ?*GDFlagLayerInterfaceFactory {
        if (Self.jclinit()) return Inheritance.none(?*GDFlagLayerInterfaceFactory);
        return Inheritance.upcast(?*GDFlagLayerInterfaceFactory, Inheritance.upcast(?*GDFlagLayerInterfaceFactory, JavaRc.rd(GDFlagLayerInterfaceFactory.instance)));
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
        this.initFields(); if (Inheritance.thrown()) return;
    }
    

    // throws Exception
    pub fn getNextInstance(self: *Self, hashtable: ?*ABHashtable, x: i32, y: i32, z: i32) ?*AllBinaryLayer {
        _ = &self;
        const JReturn_3 = ?*AllBinaryLayer;
        const gameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return Inheritance.none(JReturn_3)));
        const gameLayerDestroyedList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return Inheritance.none(JReturn_3)));
        const behaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return Inheritance.none(JReturn_3)));
        const groupInterface: []?*Group = Inheritance.arrayDupe(?*Group, &[_]?*Group{  });
        const animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = Inheritance.arrayDupe(?*AnimationInterfaceFactoryInterface, &[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, (Inheritance.jx(NullRotationAnimationFactory.getFactoryInstance()) orelse return Inheritance.none(JReturn_3))) });
        const proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = Inheritance.arrayDupe(?*BasicAnimationInterfaceFactoryInterface, &[_]?*BasicAnimationInterfaceFactoryInterface{ Inheritance.upcast(?*BasicAnimationInterfaceFactoryInterface, (Inheritance.jx(NullRotationAnimationFactory.getFactoryInstance()) orelse return Inheritance.none(JReturn_3))) });
        const layerInfo: ?*Rectangle = Inheritance.upcast(?*Rectangle, JavaRc.rd((jclinit_N66663: { if (Inheritance.initialize(RectangleFactory)) return Inheritance.none(JReturn_3); break :jclinit_N66663 Inheritance.Declaring(RectangleFactory, "SINGLETON").SINGLETON; })));
        const rectangleArrayOfArrays: [][]?*Rectangle = JavaRc.rd((jclinit_N66718: { if (Inheritance.initialize(RectangleFactory)) return Inheritance.none(JReturn_3); break :jclinit_N66718 Inheritance.Declaring(RectangleFactory, "ARRAY_OF_ARRAYS").ARRAY_OF_ARRAYS; }));
        const gameLayerFactory: ?*GDGameLayerFactory = (Inheritance.jx(GDGameLayerFactory.create10(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, (Inheritance.jx(GDRotationBehaviorFactory.getInstance()) orelse return Inheritance.none(JReturn_3)), false)) orelse return Inheritance.none(JReturn_3));
        const gdObject: ?*GDObject = (Inheritance.jx(GDObject.create4(0, 0, JavaRc.rd(GDFlagLayerInterfaceFactory.NAME), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return Inheritance.none(JReturn_3)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "EMPTY_STRING").*))) orelse return Inheritance.none(JReturn_3));
        _ = (Inheritance.jx(jcall_N67053: { const jcall_N67053_jo = gdObject; const jcall_N67053_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return Inheritance.none(JReturn_3)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "EMPTY_STRING").*), x, y, z }; break :jcall_N67053 Inheritance.call((jcall_N67053_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "set", jcall_N67053_ja); }) orelse return Inheritance.none(JReturn_3));
        const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(jcall_N67164: { const jcall_N67164_jo = gameLayerFactory; const jcall_N67164_ja = .{ -1, JavaRc.rd(GDFlagLayerInterfaceFactory.NAME), gdObject, @as(f32, 0.0), @as(f32, 0.0), (Inheritance.jx(GDConditionWithGroupActions.create()) orelse return Inheritance.none(JReturn_3)) }; break :jcall_N67164 Inheritance.call((jcall_N67164_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "create_Method", jcall_N67164_ja); }) orelse return Inheritance.none(JReturn_3)));
        _ = (Inheritance.jx(jcall_N67279: { const jcall_N67279_jo = layer; const jcall_N67279_ja = .{ (Inheritance.jx(Inheritance.cast(?*AllBinaryGameLayerManager, (Inheritance.jx(Inheritance.call((hashtable orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "get", .{ JavaRc.rd((jclinit_N67333: { if (Inheritance.initialize(AllBinaryGameLayerManager)) return Inheritance.none(JReturn_3); break :jclinit_N67333 Inheritance.Declaring(AllBinaryGameLayerManager, "ID").ID; })) })) orelse return Inheritance.none(JReturn_3)))) orelse return Inheritance.none(JReturn_3)) }; break :jcall_N67279 Inheritance.call((jcall_N67279_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "setAllBinaryGameLayerManager", jcall_N67279_ja); }) orelse return Inheritance.none(JReturn_3));
        return Inheritance.upcast(?*AllBinaryLayer, Inheritance.upcast(?*AllBinaryLayer, layer));
    }
};

