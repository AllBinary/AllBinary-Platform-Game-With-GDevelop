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
<xsl:choose>
<xsl:when test="$index=0">
<xsl:text>//layoutName=Phase1
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const RawKeyEventHandler = @import("org/allbinary/game/input/event/RawKeyEventHandler.zig").RawKeyEventHandler;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDFormInputProcessor = @import("org/allbinary/game/layer/form/GDFormInputProcessor.zig").GDFormInputProcessor;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDNodes = @import("org/allbinary/game/layout/GDNodes.zig").GDNodes;
const GDNodeUtil = @import("org/allbinary/game/layout/GDNodeUtil.zig").GDNodeUtil;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const BasicColorSetUtil = @import("org/allbinary/graphics/color/BasicColorSetUtil.zig").BasicColorSetUtil;
const MyCanvas = @import("org/allbinary/graphics/displayable/MyCanvas.zig").MyCanvas;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const BasicMotionGesturesHandler = @import("org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.zig").BasicMotionGesturesHandler;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const MovedMotionGesturesHandler = @import("org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.zig").MovedMotionGesturesHandler;
const ScrolledMotionGesturesHandler = @import("org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.zig").ScrolledMotionGesturesHandler;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const RectangleCollisionUtil = @import("org/allbinary/math/RectangleCollisionUtil.zig").RectangleCollisionUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GDGlobalsSpecialAnimation = @import("org/allbinary/game/canvas/GDGlobalsSpecialAnimation.zig").GDGlobalsSpecialAnimation;
const Exception = @import("java/lang/Exception.zig").Exception;
const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>;
const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>;
const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>;
const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>;

//Layout name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation";
    pub const java_numeric_methods = .{ .{ "textObjectText5", "textObjectText5" }, .{ "textObjectText6", "textObjectText6" }, .{ "textObjectText7", "textObjectText7" }, .{ "textObjectText8", "textObjectText8" }, };
    base: GDSpecialAnimation = undefined,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    pointFactory: ?*PointFactory = null,
    rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    gdNodeStatsFactory: ?*BaseGDNodeStats = null,
    stringBuilder: ?*StringMaker = null,
    gdNodes: ?*GDNodes = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    gdGlobalsSpecialAnimation: ?*GDGlobalsSpecialAnimation = null,
    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
    builder: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null,
    touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
    clear: bool = false,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &amp;jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        Inheritance.clinit(GDSpecialAnimation);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
        this.stringBuilder = StringMaker.create();
        this.gdNodes = Inheritance.upcast(?*GDNodes, Inheritance.call(GDNodeUtil.getInstance().?, "getOrCreateInstance", .{ 0 }));
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.gdGlobalsSpecialAnimation = Inheritance.upcast(?*GDGlobalsSpecialAnimation, GDGlobalsSpecialAnimation.getInstance());
        
        
        this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
        this.clear = false;
    }
    

    // throws Exception
    pub fn getInstance2(abCanvas: ?*MyCanvas, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation {
        Self.jclinit();
        const abToGBUtil: ?*ABToGBUtil = Inheritance.upcast(?*ABToGBUtil, ABToGBUtil.getInstance());
        Inheritance.fieldPointer(abToGBUtil.?, "abCanvas").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(abToGBUtil.?, "abCanvas").*), abCanvas);
        Inheritance.fieldPointer(abToGBUtil.?, "allBinaryGameLayerManager").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(abToGBUtil.?, "allBinaryGameLayerManager").*), allBinaryGameLayerManager);
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.create());
        } else {
            const myInstance: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance));
            _ = Inheritance.call(myInstance.?, "reinitInstances", .{  });
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance)));
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance)));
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
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        this.initFields();
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*); _ = scale;
        const scaleLayout: i32 = 1; _ = scaleLayout;
        const scaleTouchButtons: f32 = 1.0; _ = scaleTouchButtons;
        _ = Inheritance.call(this.gdNodeStatsFactory.?, "reset", .{  });
        this.globals = Inheritance.upcast(@TypeOf(this.globals), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate());
        _ = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate();
        this.builder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.create();
        _ = Inheritance.call(this.gdNodeStatsFactory.?, "log", .{ this.stringBuilder, this });
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processMotionEvents(self: *Self) void {
        const motionEventList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "motionEventListOfList").*[@intCast(Inheritance.fieldPointer(self.globals.?, "processingMotionEventListIndex").*)]));
        var motionEventSize: i32 = Inheritance.call(motionEventList.?, "size", .{  });
        var motionGestureEvent: ?*MotionGestureEvent = null;
        var motionGestureInput: ?*MotionGestureInput = null;
        var pressedAlready: bool = false;
        {
            var index: i32 = 0;
            while (index &lt; motionEventSize) : (index += 1) {
            motionGestureEvent = Inheritance.upcast(@TypeOf(motionGestureEvent), Inheritance.cast(?*MotionGestureEvent, Inheritance.call(motionEventList.?, "get", .{ index })));
            motionGestureInput = Inheritance.upcast(@TypeOf(motionGestureInput), Inheritance.call(motionGestureEvent.?, "getMotionGesture", .{  }));
            if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "PRESSED").*)) {
                Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").*), motionGestureInput);
                pressedAlready = true;
            } else if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "RELEASED").*)) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").*), motionGestureInput);
            }
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "lastPointGDNode").*.?, "processMotion", .{ motionGestureEvent, Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* });
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "mouseButtonGDNode_19564").*.?, "processMotion", .{ motionGestureEvent, Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* });
            if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "RELEASED").*)) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "mouseButtonGDNode_19564").*.?, "processReleased", .{  });
            }
            }
        }
        {
            var index: i32 = 0;
            while (index &lt; motionEventSize) : (index += 1) {
            _ = Inheritance.call(motionEventList.?, "removeAt", .{ 0 });
            }
        }
        const scrollingMotionEventList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "scrollingMotionEventListOfList").*[@intCast(Inheritance.fieldPointer(self.globals.?, "processingMotionEventListIndex").*)]));
        motionEventSize = Inheritance.call(scrollingMotionEventList.?, "size", .{  });
        pressedAlready = false;
        {
            var index: i32 = 0;
            while (index &lt; motionEventSize) : (index += 1) {
            motionGestureEvent = Inheritance.upcast(@TypeOf(motionGestureEvent), Inheritance.cast(?*MotionGestureEvent, Inheritance.call(scrollingMotionEventList.?, "get", .{ index })));
            motionGestureInput = Inheritance.upcast(@TypeOf(motionGestureInput), Inheritance.call(motionGestureEvent.?, "getMotionGesture", .{  }));
            if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "PRESSED").*)) {
                Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").*), motionGestureInput);
                pressedAlready = true;
            } else if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "RELEASED").*)) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                Inheritance.fieldPointer(self.globals.?, "lastScrollingMotionGestureInput").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "lastScrollingMotionGestureInput").*), motionGestureInput);
            }
            }
        }
        {
            var index: i32 = 0;
            while (index &lt; motionEventSize) : (index += 1) {
            _ = Inheritance.call(scrollingMotionEventList.?, "removeAt", .{ 0 });
            }
        }
    }
    

    pub fn process(self: *Self) void {
        { // try
            _ = Inheritance.call(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "loop", .{  });
            if (Inheritance.fieldPointer(self.globals.?, "processingMotionEventListIndex").* == 0) {
                Inheritance.fieldPointer(self.globals.?, "processingMotionEventListIndex").* = 1;
                Inheritance.fieldPointer(self.globals.?, "inUseMotionEventListIndex").* = 0;
            } else {
                Inheritance.fieldPointer(self.globals.?, "processingMotionEventListIndex").* = 0;
                Inheritance.fieldPointer(self.globals.?, "inUseMotionEventListIndex").* = 1;
            }
            if (Inheritance.fieldPointer(self.globals.?, "processingScrollingMotionEventListIndex").* == 0) {
                Inheritance.fieldPointer(self.globals.?, "processingScrollingMotionEventListIndex").* = 1;
                Inheritance.fieldPointer(self.globals.?, "inUseScrollingMotionEventListIndex").* = 0;
            } else {
                Inheritance.fieldPointer(self.globals.?, "processingScrollingMotionEventListIndex").* = 0;
                Inheritance.fieldPointer(self.globals.?, "inUseScrollingMotionEventListIndex").* = 1;
            }
            _ = Inheritance.call(self, "processMotionEvents", .{  });
            _ = Inheritance.call(self.gdNodes.?, "process", .{  });
            _ = Inheritance.call(self.gdGlobalsSpecialAnimation.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[3]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[201]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[203]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[213]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[224]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[361]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[371]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[381]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[391]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[401]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[411]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[412]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[463]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[464]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[472]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[480]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[497]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[498]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[521]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[540]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[555]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[565]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[566]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[580]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[599]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[600]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[613]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[627]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[650]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[651]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[661]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[662]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[667]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[669]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[677]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[678]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            var size: i32 = 0;
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                const removeList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    if (Inheritance.call(Inheritance.fieldPointer(self.globals.?, "destroyOutsideBehavior").*.?, "process", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerList").*, index, Inheritance.fieldPointer(self.globals.?, "graphics").* })) {
                        _ = Inheritance.call(removeList.?, "add", .{ Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }) });
                    }
                    }
                }
                var gdGameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; Inheritance.call(removeList.?, "size", .{  })) : (index += 1) {
                    gdGameLayer = Inheritance.upcast(@TypeOf(gdGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(removeList.?, "get", .{ index })));
                    _ = Inheritance.call(gdGameLayer.?, "setDestroyed", .{ true });
                    }
                }
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                const removeList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    if (Inheritance.call(Inheritance.fieldPointer(self.globals.?, "destroyOutsideBehavior").*.?, "process", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerList").*, index, Inheritance.fieldPointer(self.globals.?, "graphics").* })) {
                        _ = Inheritance.call(removeList.?, "add", .{ Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }) });
                    }
                    }
                }
                var gdGameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; Inheritance.call(removeList.?, "size", .{  })) : (index += 1) {
                    gdGameLayer = Inheritance.upcast(@TypeOf(gdGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(removeList.?, "get", .{ index })));
                    _ = Inheritance.call(gdGameLayer.?, "setDestroyed", .{ true });
                    }
                }
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "lastStartTime").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "lastStartTime").*), Inheritance.fieldPointer(self.gameTickTimeDelayHelper.?, "startTime").*);
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        const basicColorUtil: ?*BasicColorSetUtil = Inheritance.upcast(?*BasicColorSetUtil, BasicColorSetUtil.getInstance());
        _ = Inheritance.call(basicColorUtil.?, "setBasicColorP3", .{ graphics, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "RED").*, Inheritance.call(Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "RED").*.?, "intValue", .{  }) });
        _ = Inheritance.call(self, "textObjectText5", .{ x, y });
        _ = Inheritance.call(self, "textObjectText6", .{ x, y });
        _ = Inheritance.call(self, "textObjectText7", .{ x, y });
        _ = Inheritance.call(self, "textObjectText8", .{ x, y });
    }
    

    pub fn textObjectText5(self: *Self, x: i32, y: i32) void {
        const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>Size: i32 = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>RectangleList").*.?, "size", .{  });
        if (</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>Size != 0) {
            const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ 0 })));
            const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDobject: ?*</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text> = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>, Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayer.?, "gdObject").*));
            const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>X: i32 = Inheritance.plus(x, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDobject.?, "xP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>Y: i32 = Inheritance.plus(y, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDobject.?, "yP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>Rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>X, </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>Y }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDobject.?, "Width", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDobject.?, "Height", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }) });
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>RectangleList").*.?, "add", .{ </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>Rectangle });
        }
    }
    

    pub fn textObjectText6(self: *Self, x: i32, y: i32) void {
        const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>Size: i32 = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>RectangleList").*.?, "size", .{  });
        if (</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>Size != 0) {
            const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ 0 })));
            const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDobject: ?*</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text> = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>, Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayer.?, "gdObject").*));
            const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>X: i32 = Inheritance.plus(x, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDobject.?, "xP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>Y: i32 = Inheritance.plus(y, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDobject.?, "yP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>Rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>X, </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>Y }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDobject.?, "Width", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDobject.?, "Height", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }) });
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>RectangleList").*.?, "add", .{ </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>Rectangle });
        }
    }
    

    pub fn textObjectText7(self: *Self, x: i32, y: i32) void {
        const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>Size: i32 = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>RectangleList").*.?, "size", .{  });
        if (</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>Size != 0) {
            const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ 0 })));
            const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDobject: ?*</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text> = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>, Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayer.?, "gdObject").*));
            const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>X: i32 = Inheritance.plus(x, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDobject.?, "xP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>Y: i32 = Inheritance.plus(y, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDobject.?, "yP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>Rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>X, </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>Y }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDobject.?, "Width", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDobject.?, "Height", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }) });
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>RectangleList").*.?, "add", .{ </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>Rectangle });
        }
    }
    

    pub fn textObjectText8(self: *Self, x: i32, y: i32) void {
        const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>Size: i32 = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>RectangleList").*.?, "size", .{  });
        if (</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>Size != 0) {
            const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ 0 })));
            const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDobject: ?*</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text> = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>, Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayer.?, "gdObject").*));
            const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>X: i32 = Inheritance.plus(x, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDobject.?, "xP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>Y: i32 = Inheritance.plus(y, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDobject.?, "yP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>Rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>X, </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>Y }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDobject.?, "Width", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDobject.?, "Height", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }) });
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>RectangleList").*.?, "add", .{ </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>Rectangle });
        }
    }
    

    pub fn open(self: *Self) void {
        _ = Inheritance.call(BasicMotionGesturesHandler.getInstance().?, "addListenerInterface", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        _ = Inheritance.call(MovedMotionGesturesHandler.getInstance().?, "addListenerInterface", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        _ = Inheritance.call(ScrolledMotionGesturesHandler.getInstance().?, "addListenerInterface", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        _ = Inheritance.call(GDFormInputProcessor.getInstance().?, "open", .{  });
    }
    

    pub fn close(self: *Self) void {
        _ = Inheritance.call(GDFormInputProcessor.getInstance().?, "close", .{  });
        _ = Inheritance.call(MovedMotionGesturesHandler.getInstance().?, "removeListener", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        _ = Inheritance.call(BasicMotionGesturesHandler.getInstance().?, "removeListener", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        _ = Inheritance.call(ScrolledMotionGesturesHandler.getInstance().?, "removeListener", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        const motionEventListOfList: []?*BasicArrayList = Inheritance.fieldPointer(self.globals.?, "motionEventListOfList").*;
        const size: i32 = @as(i32, @intCast(motionEventListOfList.len));
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            const motionEventList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, motionEventListOfList[@intCast(index)]);
            _ = Inheritance.call(motionEventList.?, "clear", .{  });
            }
        }
        Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").*), Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "NO_MOTION").*);
    }
    

    // throws Exception
    pub fn reinitInstances(self: *Self) void {
        if (!self.clear) {
            return;
        }
        _ = Inheritance.call(self.globals.?, "reset", .{  });
        const abToGBUtil: ?*ABToGBUtil = Inheritance.upcast(?*ABToGBUtil, ABToGBUtil.getInstance());
        const allBinaryGameLayerManager: ?*AllBinaryGameLayerManager = Inheritance.upcast(?*AllBinaryGameLayerManager, Inheritance.fieldPointer(abToGBUtil.?, "allBinaryGameLayerManager").*);
        var size: i32 = 0;
        var gameLayer: ?*GDGameLayer = null;
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        _ = Inheritance.call(self.builder.?, "build", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("This layout should not be the highscore layout"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
        Inheritance.fieldPointer(self.globals.?, "highscoreSubmissionComplete").* = false;
        self.clear = false;
    }
    

    pub fn reset(self: *Self) void {
        self.clear = true;
        _ = Inheritance.call(GDFormInputProcessor.getInstance().?, "reset", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>RectangleList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>RectangleList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>RectangleList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>RectangleList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(self.gdNodes.?, "clear", .{  });
    }
    

    pub fn getGlobals(self: *Self) ?*GDSceneGlobals {
        return Inheritance.upcast(?*GDSceneGlobals, Inheritance.upcast(?*GDSceneGlobals, self.globals));
    }
};</xsl:text></xsl:when>
<xsl:when test="$index=1">
<xsl:text>//layoutName=</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const RawKeyEventHandler = @import("org/allbinary/game/input/event/RawKeyEventHandler.zig").RawKeyEventHandler;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDFormInputProcessor = @import("org/allbinary/game/layer/form/GDFormInputProcessor.zig").GDFormInputProcessor;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDNodes = @import("org/allbinary/game/layout/GDNodes.zig").GDNodes;
const GDNodeUtil = @import("org/allbinary/game/layout/GDNodeUtil.zig").GDNodeUtil;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const BasicColorSetUtil = @import("org/allbinary/graphics/color/BasicColorSetUtil.zig").BasicColorSetUtil;
const MyCanvas = @import("org/allbinary/graphics/displayable/MyCanvas.zig").MyCanvas;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const BasicMotionGesturesHandler = @import("org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.zig").BasicMotionGesturesHandler;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const MovedMotionGesturesHandler = @import("org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.zig").MovedMotionGesturesHandler;
const ScrolledMotionGesturesHandler = @import("org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.zig").ScrolledMotionGesturesHandler;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const RectangleCollisionUtil = @import("org/allbinary/math/RectangleCollisionUtil.zig").RectangleCollisionUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GDGlobalsSpecialAnimation = @import("org/allbinary/game/canvas/GDGlobalsSpecialAnimation.zig").GDGlobalsSpecialAnimation;
const Exception = @import("java/lang/Exception.zig").Exception;
const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>;
const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>;
const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>;
const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>;

//Layout name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation";
    pub const java_numeric_methods = .{ .{ "textObjectText1", "textObjectText1" }, .{ "textObjectText2", "textObjectText2" }, .{ "textObjectText4", "textObjectText4" }, .{ "textObjectText5", "textObjectText5" }, };
    base: GDSpecialAnimation = undefined,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    pointFactory: ?*PointFactory = null,
    rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    gdNodeStatsFactory: ?*BaseGDNodeStats = null,
    stringBuilder: ?*StringMaker = null,
    gdNodes: ?*GDNodes = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    gdGlobalsSpecialAnimation: ?*GDGlobalsSpecialAnimation = null,
    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
    builder: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null,
    touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
    clear: bool = false,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &amp;jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        Inheritance.clinit(GDSpecialAnimation);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
        this.stringBuilder = StringMaker.create();
        this.gdNodes = Inheritance.upcast(?*GDNodes, Inheritance.call(GDNodeUtil.getInstance().?, "getOrCreateInstance", .{ 1 }));
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.gdGlobalsSpecialAnimation = Inheritance.upcast(?*GDGlobalsSpecialAnimation, GDGlobalsSpecialAnimation.getInstance());
        
        
        this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
        this.clear = false;
    }
    

    // throws Exception
    pub fn getInstance2(abCanvas: ?*MyCanvas, allBinaryGameLayerManager: ?*AllBinaryGameLayerManager) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation {
        Self.jclinit();
        const abToGBUtil: ?*ABToGBUtil = Inheritance.upcast(?*ABToGBUtil, ABToGBUtil.getInstance());
        Inheritance.fieldPointer(abToGBUtil.?, "abCanvas").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(abToGBUtil.?, "abCanvas").*), abCanvas);
        Inheritance.fieldPointer(abToGBUtil.?, "allBinaryGameLayerManager").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(abToGBUtil.?, "allBinaryGameLayerManager").*), allBinaryGameLayerManager);
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.create());
        } else {
            const myInstance: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance));
            _ = Inheritance.call(myInstance.?, "reinitInstances", .{  });
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance)));
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance)));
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
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        this.initFields();
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*); _ = scale;
        const scaleLayout: i32 = 1; _ = scaleLayout;
        const scaleTouchButtons: f32 = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 }); _ = scaleTouchButtons;
        _ = Inheritance.call(this.gdNodeStatsFactory.?, "reset", .{  });
        this.globals = Inheritance.upcast(@TypeOf(this.globals), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate());
        _ = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate();
        this.builder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.create();
        _ = Inheritance.call(this.gdNodeStatsFactory.?, "log", .{ this.stringBuilder, this });
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn processMotionEvents(self: *Self) void {
        const motionEventList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "motionEventListOfList").*[@intCast(Inheritance.fieldPointer(self.globals.?, "processingMotionEventListIndex").*)]));
        var motionEventSize: i32 = Inheritance.call(motionEventList.?, "size", .{  });
        var motionGestureEvent: ?*MotionGestureEvent = null;
        var motionGestureInput: ?*MotionGestureInput = null;
        var pressedAlready: bool = false;
        {
            var index: i32 = 0;
            while (index &lt; motionEventSize) : (index += 1) {
            motionGestureEvent = Inheritance.upcast(@TypeOf(motionGestureEvent), Inheritance.cast(?*MotionGestureEvent, Inheritance.call(motionEventList.?, "get", .{ index })));
            motionGestureInput = Inheritance.upcast(@TypeOf(motionGestureInput), Inheritance.call(motionGestureEvent.?, "getMotionGesture", .{  }));
            if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "PRESSED").*)) {
                Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").*), motionGestureInput);
                pressedAlready = true;
            } else if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "RELEASED").*)) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").*), motionGestureInput);
            }
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "lastPointGDNode").*.?, "processMotion", .{ motionGestureEvent, Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* });
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "mouseButtonGDNode_22392").*.?, "processMotion", .{ motionGestureEvent, Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* });
            if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "RELEASED").*)) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "mouseButtonGDNode_22392").*.?, "processReleased", .{  });
            }
            }
        }
        {
            var index: i32 = 0;
            while (index &lt; motionEventSize) : (index += 1) {
            _ = Inheritance.call(motionEventList.?, "removeAt", .{ 0 });
            }
        }
        const scrollingMotionEventList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "scrollingMotionEventListOfList").*[@intCast(Inheritance.fieldPointer(self.globals.?, "processingMotionEventListIndex").*)]));
        motionEventSize = Inheritance.call(scrollingMotionEventList.?, "size", .{  });
        pressedAlready = false;
        {
            var index: i32 = 0;
            while (index &lt; motionEventSize) : (index += 1) {
            motionGestureEvent = Inheritance.upcast(@TypeOf(motionGestureEvent), Inheritance.cast(?*MotionGestureEvent, Inheritance.call(scrollingMotionEventList.?, "get", .{ index })));
            motionGestureInput = Inheritance.upcast(@TypeOf(motionGestureInput), Inheritance.call(motionGestureEvent.?, "getMotionGesture", .{  }));
            if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "PRESSED").*)) {
                Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").*), motionGestureInput);
                pressedAlready = true;
            } else if (Object.same(motionGestureInput, Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "RELEASED").*)) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                Inheritance.fieldPointer(self.globals.?, "lastScrollingMotionGestureInput").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "lastScrollingMotionGestureInput").*), motionGestureInput);
            }
            }
        }
        {
            var index: i32 = 0;
            while (index &lt; motionEventSize) : (index += 1) {
            _ = Inheritance.call(scrollingMotionEventList.?, "removeAt", .{ 0 });
            }
        }
    }
    

    pub fn process(self: *Self) void {
        { // try
            _ = Inheritance.call(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "loop", .{  });
            if (Inheritance.fieldPointer(self.globals.?, "processingMotionEventListIndex").* == 0) {
                Inheritance.fieldPointer(self.globals.?, "processingMotionEventListIndex").* = 1;
                Inheritance.fieldPointer(self.globals.?, "inUseMotionEventListIndex").* = 0;
            } else {
                Inheritance.fieldPointer(self.globals.?, "processingMotionEventListIndex").* = 0;
                Inheritance.fieldPointer(self.globals.?, "inUseMotionEventListIndex").* = 1;
            }
            if (Inheritance.fieldPointer(self.globals.?, "processingScrollingMotionEventListIndex").* == 0) {
                Inheritance.fieldPointer(self.globals.?, "processingScrollingMotionEventListIndex").* = 1;
                Inheritance.fieldPointer(self.globals.?, "inUseScrollingMotionEventListIndex").* = 0;
            } else {
                Inheritance.fieldPointer(self.globals.?, "processingScrollingMotionEventListIndex").* = 0;
                Inheritance.fieldPointer(self.globals.?, "inUseScrollingMotionEventListIndex").* = 1;
            }
            _ = Inheritance.call(self, "processMotionEvents", .{  });
            _ = Inheritance.call(self.gdNodes.?, "process", .{  });
            _ = Inheritance.call(self.gdGlobalsSpecialAnimation.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[710]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[716]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            var size: i32 = 0;
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            if (!Object.same(Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*.?, "objectArray").*, Inheritance.fieldPointer(self.nullUtil.?, "NULL_OBJECT_ARRAY").*)) {
                size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*.?, "size", .{  });
                var gameLayer: ?*GDGameLayer = null;
                {
                    var index: i32 = 0;
                    while (index &lt; size) : (index += 1) {
                    gameLayer = Inheritance.upcast(@TypeOf(gameLayer), (Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ index }))));
                    _ = Inheritance.call(gameLayer.?, "process", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    _ = Inheritance.call(gameLayer.?, "animate", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "timeDelta").* });
                    }
                }
            }
            Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "lastStartTime").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.fieldPointer(self.gdUtil.?, "globalsGameTickTimeDelayHelper").*.?, "lastStartTime").*), Inheritance.fieldPointer(self.gameTickTimeDelayHelper.?, "startTime").*);
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        const basicColorUtil: ?*BasicColorSetUtil = Inheritance.upcast(?*BasicColorSetUtil, BasicColorSetUtil.getInstance());
        _ = Inheritance.call(basicColorUtil.?, "setBasicColorP3", .{ graphics, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "RED").*, Inheritance.call(Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "RED").*.?, "intValue", .{  }) });
        _ = Inheritance.call(self, "textObjectText1", .{ x, y });
        _ = Inheritance.call(self, "textObjectText2", .{ x, y });
        _ = Inheritance.call(self, "textObjectText4", .{ x, y });
        _ = Inheritance.call(self, "textObjectText5", .{ x, y });
    }
    

    pub fn textObjectText1(self: *Self, x: i32, y: i32) void {
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Size: i32 = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleList").*.?, "size", .{  });
        if (</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Size != 0) {
            const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ 0 })));
            const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDobject: ?*</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text> = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>, Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayer.?, "gdObject").*));
            const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>X: i32 = Inheritance.plus(x, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDobject.?, "xP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Y: i32 = Inheritance.plus(y, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDobject.?, "yP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>X, </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Y }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDobject.?, "Width", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDobject.?, "Height", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }) });
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleList").*.?, "add", .{ </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>Rectangle });
        }
    }
    

    pub fn textObjectText2(self: *Self, x: i32, y: i32) void {
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Size: i32 = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleList").*.?, "size", .{  });
        if (</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Size != 0) {
            const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ 0 })));
            const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDobject: ?*</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text> = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>, Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayer.?, "gdObject").*));
            const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>X: i32 = Inheritance.plus(x, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDobject.?, "xP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Y: i32 = Inheritance.plus(y, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDobject.?, "yP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>X, </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Y }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDobject.?, "Width", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDobject.?, "Height", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }) });
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleList").*.?, "add", .{ </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>Rectangle });
        }
    }
    

    pub fn textObjectText4(self: *Self, x: i32, y: i32) void {
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Size: i32 = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleList").*.?, "size", .{  });
        if (</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Size != 0) {
            const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ 0 })));
            const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDobject: ?*</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text> = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>, Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayer.?, "gdObject").*));
            const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>X: i32 = Inheritance.plus(x, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDobject.?, "xP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Y: i32 = Inheritance.plus(y, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDobject.?, "yP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>X, </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Y }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDobject.?, "Width", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDobject.?, "Height", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }) });
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleList").*.?, "add", .{ </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>Rectangle });
        }
    }
    

    pub fn textObjectText5(self: *Self, x: i32, y: i32) void {
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Size: i32 = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleList").*.?, "size", .{  });
        if (</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Size != 0) {
            const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*.?, "get", .{ 0 })));
            const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDobject: ?*</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text> = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>, Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayer.?, "gdObject").*));
            const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>X: i32 = Inheritance.plus(x, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDobject.?, "xP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Y: i32 = Inheritance.plus(y, Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDobject.?, "yP").*);
            const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>X, </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Y }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDobject.?, "Width", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDobject.?, "Height", .{ Inheritance.fieldPointer(self.globals.?, "graphics").* }) });
            _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleList").*.?, "add", .{ </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>Rectangle });
        }
    }
    

    pub fn open(self: *Self) void {
        _ = Inheritance.call(BasicMotionGesturesHandler.getInstance().?, "addListenerInterface", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        _ = Inheritance.call(MovedMotionGesturesHandler.getInstance().?, "addListenerInterface", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        _ = Inheritance.call(ScrolledMotionGesturesHandler.getInstance().?, "addListenerInterface", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        _ = Inheritance.call(GDFormInputProcessor.getInstance().?, "open", .{  });
    }
    

    pub fn close(self: *Self) void {
        _ = Inheritance.call(GDFormInputProcessor.getInstance().?, "close", .{  });
        _ = Inheritance.call(MovedMotionGesturesHandler.getInstance().?, "removeListener", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        _ = Inheritance.call(BasicMotionGesturesHandler.getInstance().?, "removeListener", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        _ = Inheritance.call(ScrolledMotionGesturesHandler.getInstance().?, "removeListener", .{ Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").* });
        const motionEventListOfList: []?*BasicArrayList = Inheritance.fieldPointer(self.globals.?, "motionEventListOfList").*;
        const size: i32 = @as(i32, @intCast(motionEventListOfList.len));
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            const motionEventList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, motionEventListOfList[@intCast(index)]);
            _ = Inheritance.call(motionEventList.?, "clear", .{  });
            }
        }
        Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "lastMotionGestureInput").*), Inheritance.fieldPointer(self.touchMotionGestureFactory.?, "NO_MOTION").*);
    }
    

    // throws Exception
    pub fn reinitInstances(self: *Self) void {
        if (!self.clear) {
            return;
        }
        _ = Inheritance.call(self.globals.?, "reset", .{  });
        const abToGBUtil: ?*ABToGBUtil = Inheritance.upcast(?*ABToGBUtil, ABToGBUtil.getInstance());
        const allBinaryGameLayerManager: ?*AllBinaryGameLayerManager = Inheritance.upcast(?*AllBinaryGameLayerManager, Inheritance.fieldPointer(abToGBUtil.?, "allBinaryGameLayerManager").*);
        var size: i32 = 0;
        var gameLayer: ?*GDGameLayer = null;
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        size = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDInstanceGDGameLayerList").*.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.call(Inheritance.call(gameLayer.?, "getDimensionalBehavior", .{  }).?, "getAnimationBehavior", .{  }).?, "add", .{ gameLayer });
            _ = Inheritance.call(Inheritance.fieldPointer(gameLayer.?, "gdObject").*.?, "reset", .{  });
            _ = Inheritance.call(gameLayer.?, "setAllBinaryGameLayerManager", .{ allBinaryGameLayerManager });
            _ = Inheritance.call(allBinaryGameLayerManager.?, "insert", .{ gameLayer });
            }
        }
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*.?, "addAllList", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDInstanceGDGameLayerList").* });
        _ = Inheritance.call(self.builder.?, "build", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("This layout should not be the highscore layout"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
        Inheritance.fieldPointer(self.globals.?, "highscoreSubmissionComplete").* = false;
        self.clear = false;
    }
    

    pub fn reset(self: *Self) void {
        self.clear = true;
        _ = Inheritance.call(GDFormInputProcessor.getInstance().?, "reset", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleList").*.?, "clear", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CacheGDGameLayerList").*.?, "clear", .{  });
        _ = Inheritance.call(self.gdNodes.?, "clear", .{  });
    }
    

    pub fn getGlobals(self: *Self) ?*GDSceneGlobals {
        return Inheritance.upcast(?*GDSceneGlobals, Inheritance.upcast(?*GDSceneGlobals, self.globals));
    }
};</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown scene structure</xsl:message></xsl:otherwise></xsl:choose>
</xsl:template>
</xsl:stylesheet>
