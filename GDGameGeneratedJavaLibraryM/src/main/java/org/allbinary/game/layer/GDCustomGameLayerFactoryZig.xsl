<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:variable name="count" select="count(//objectsGroups | //objects)"/>
<xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>
<xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
<xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const GDCustomCollidableBehavior = @import("org/allbinary/game/layer/special/GDCustomCollidableBehavior.zig").GDCustomCollidableBehavior;
const GDCustomMaskCollidableBehavior = @import("org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.zig").GDCustomMaskCollidableBehavior;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const RemoteInfo = @import("org/allbinary/game/multiplayer/layer/RemoteInfo.zig").RemoteInfo;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const GDCustomGameLayer = @import("org/allbinary/game/layer/GDCustomGameLayer.zig").GDCustomGameLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDCustomGameLayerFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDCustomGameLayerFactory";
    base: GDGameLayerFactory = undefined,
    primitiveDrawingAnimationFactory: ?*AnimationInterfaceFactoryInterface = null,
    width: i32 = 0,
    height: i32 = 0,

    fn initFields(this: *Self) void {
        _ = this;
        
        
        
    }
    

    pub fn create10(primitiveDrawingAnimationFactory: ?*AnimationInterfaceFactoryInterface, gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, groupInterface: []?*Group, behaviorList: ?*BasicArrayList, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, animationBehaviorFactory: ?*GDAnimationBehaviorBaseFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit10(primitiveDrawingAnimationFactory, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory);
        return this;
    }

    pub fn jinit10(this: *Self, primitiveDrawingAnimationFactory: ?*AnimationInterfaceFactoryInterface, gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, groupInterface: []?*Group, behaviorList: ?*BasicArrayList, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, animationBehaviorFactory: ?*GDAnimationBehaviorBaseFactory) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create10", .{ gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true });
        this.initFields();
        this.primitiveDrawingAnimationFactory = primitiveDrawingAnimationFactory;
        this.width = Inheritance.call(layerInfo.?, "getWidth", .{  });
        this.height = Inheritance.call(layerInfo.?, "getHeight", .{  });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn create_Method(self: *Self, layoutIndex: i32, name: ?*String, gdObject: ?*GDObject, scaleX: f32, scaleY: f32, collidableBehavior: ?*GDConditionWithGroupActions) ?*GDGameLayer {
        if (!Inheritance.call(name.?, "startsWith", .{ Inheritance.fieldPointer(gdObject.?, "name").* })) {
            const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ name }).?, "append", .{ String.literal(" 0GDObject name: ") }).?, "append", .{ Inheritance.fieldPointer(gdObject.?, "name").* }).?, "append", .{ String.literal(" animationInterfaceFactoryInterfaceArray size: ") }).?, "appendint", .{ @as(i32, @intCast(Inheritance.fieldPointer(self, "animationInterfaceFactoryInterfaceArray").*.len)) }).?, "append", .{ String.literal(" animationInterfaceFactoryInterfaceArray[0]: ") }).?, "append", .{ Inheritance.call(stringUtil.?, "toString", .{ Inheritance.fieldPointer(self, "animationInterfaceFactoryInterfaceArray").*[@intCast(0)] }) }))), self, String.literal("create"), error.Exception });
        }
        const gdObjectWidth: i32 = Inheritance.call(gdObject.?, "Width", .{ null });
        const gdObjectHeight: i32 = Inheritance.call(gdObject.?, "Height", .{ null });
        if (gdObjectWidth != 0 and gdObjectHeight != 0 and (self.width != gdObjectWidth or self.height != gdObjectHeight)) {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "setWidth", .{ gdObjectWidth });
            _ = Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "setHeight", .{ gdObjectHeight });
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "setWidth", .{ self.width });
            _ = Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "setHeight", .{ self.height });
        }
        const rectangle: ?*Rectangle = Inheritance.upcast(?*Rectangle, Inheritance.call(self, "init", .{ gdObject, scaleX, scaleY }));
        const gameLayer: ?*GDCustomGameLayer = Inheritance.callStatic(GDCustomGameLayer, "create15", .{ layoutIndex, Inheritance.call(self.primitiveDrawingAnimationFactory.?, "getInstance", .{ 0 }), Inheritance.fieldPointer(self, "gameLayerList").*, Inheritance.fieldPointer(self, "gameLayerDestroyedList").*, Inheritance.fieldPointer(self, "behaviorList").*, (jclinit_N67561: { Inheritance.clinit(RemoteInfo); break :jclinit_N67561 Inheritance.Declaring(RemoteInfo, "REMOTE_INFO").REMOTE_INFO; }), Inheritance.fieldPointer(self, "groupInterface").*, name, Inheritance.fieldPointer(self, "animationInterfaceFactoryInterfaceArray").*, Inheritance.fieldPointer(self, "proceduralAnimationInterfaceFactoryInterfaceArray").*, rectangle, Inheritance.fieldPointer(self, "rectangleArrayOfArrays").*, gdObject, Inheritance.call(Inheritance.fieldPointer(self, "animationBehaviorFactory").*.?, "create_Method", .{  }), Inheritance.fieldPointer(self, "resetAnimationBehavior").* });
        if (Inheritance.call(gameLayer.?, "hasCollisionMask", .{  })) {
            _ = Inheritance.call(gameLayer.?, "setCollidableInferface", .{ Inheritance.callStatic(GDCustomMaskCollidableBehavior, "create2", .{ collidableBehavior, true }) });
        } else {
            _ = Inheritance.call(gameLayer.?, "setCollidableInferface", .{ Inheritance.callStatic(GDCustomCollidableBehavior, "create2", .{ collidableBehavior, true }) });
        }
        return Inheritance.upcast(?*GDGameLayer, Inheritance.upcast(?*GDGameLayer, gameLayer));
    }
    

    pub fn init(self: *Self, gdObject: ?*GDObject, scaleX: f32, scaleY: f32) ?*Rectangle {
        _ = Inheritance.call(gdObject.?, "updateScale", .{ scaleX, scaleY });
        const rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*, Inheritance.number(i32, (Inheritance.number(f32, Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getWidth", .{  })) * scaleX)), Inheritance.number(i32, (Inheritance.number(f32, Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getHeight", .{  })) * scaleY)) });
        return Inheritance.upcast(?*Rectangle, rectangle);
    }
};</xsl:text></xsl:template>
</xsl:stylesheet>
