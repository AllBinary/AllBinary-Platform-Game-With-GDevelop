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
<xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const SoftJoystickInterface = @import("org/allbinary/game/layer/SoftJoystickInterface.zig").SoftJoystickInterface;
const SWTUtil = @import("org/allbinary/game/layer/SWTUtil.zig").SWTUtil;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDObjectFactory = @import("org/allbinary/game/layout/GDObjectFactory.zig").GDObjectFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

//LayoutGDObjects name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    stringUtil: ?*StringUtil = null,
    pointFactory: ?*PointFactory = null,
    basicColorUtil: ?*BasicColorUtil = null,
    gdBehaviorUtil: ?*GDBehaviorUtil = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDObjectFactoryList: ?*BasicArrayList = null,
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
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.gdBehaviorUtil = Inheritance.upcast(?*GDBehaviorUtil, GDBehaviorUtil.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDObjectFactoryList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }
    

    pub fn getInstanceOrCreate() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory {
        Self.jclinit();
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.create());
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance)));
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance)));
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
        this.initFields();
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDObjectFactoryList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDObjectFactory });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDObjectFactoryList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDObjectFactory });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDObjectFactoryList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDObjectFactory });
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "END").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
    }
    

    pub fn getEnemyIndex(self: *Self, name: ?*String) i32 {
        if (Object.same(name, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*)) {
            return 0;
        } else if (Object.same(name, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*)) {
            return 1;
        } else if (Object.same(name, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*)) {
            return 2;
        }
        std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Missing index for Name: "), name) }; break :exception error.RuntimeException; }});
    }
    

    pub fn getEnemyName(self: *Self, name: ?*String) ?*String {
        if (Object.same(name, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*)) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*));
        } else if (Object.same(name, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*)) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*));
        } else if (Object.same(name, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*)) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*));
        } else if (Inheritance.call(name.?, "equals", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").* })) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*));
        } else if (Inheritance.call(name.?, "equals", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").* })) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*));
        } else if (Inheritance.call(name.?, "equals", .{ Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").* })) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME").*));
        }
        std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Missing Name: "), name) }; break :exception error.RuntimeException; }});
    }
    //ObjectsGroups - GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,

    fn initFields(this: *Self1) void {
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
        

        pub fn create4(width: i32, height: i32, name: ?*String, @"type": ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit4(width, height, name, @"type");
            return this;
        }

        pub fn jinit4(this: *Self1, width: i32, height: i32, name: ?*String, @"type": ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, @"type" });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>";
        base: </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text> = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.globals.?, "INVADER").*) }) catch unreachable);
    }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>";
        base: </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text> = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{  }) catch unreachable);
    }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            _ = index;
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*));
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>";
        base: </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text> = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{  }) catch unreachable);
    }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            _ = index;
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*));
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>").*) }) catch unreachable);
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{  }) catch unreachable);
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            _ = index;
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*));
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{  }) catch unreachable);
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            _ = index;
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*));
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{  }) catch unreachable);
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            _ = index;
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*));
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{  }) catch unreachable);
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            _ = index;
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*));
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{  }) catch unreachable);
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            _ = index;
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*));
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{  }) catch unreachable);
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            _ = index;
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*));
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{  }) catch unreachable);
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            _ = index;
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*));
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{  }) catch unreachable);
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            _ = index;
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*));
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
};</xsl:text></xsl:when>
<xsl:when test="$index=1">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const SoftJoystickInterface = @import("org/allbinary/game/layer/SoftJoystickInterface.zig").SoftJoystickInterface;
const SWTUtil = @import("org/allbinary/game/layer/SWTUtil.zig").SWTUtil;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDObjectFactory = @import("org/allbinary/game/layout/GDObjectFactory.zig").GDObjectFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

//LayoutGDObjects name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    stringUtil: ?*StringUtil = null,
    pointFactory: ?*PointFactory = null,
    basicColorUtil: ?*BasicColorUtil = null,
    gdBehaviorUtil: ?*GDBehaviorUtil = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDObjectFactory: ?*GDObjectFactory = null,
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
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.gdBehaviorUtil = Inheritance.upcast(?*GDBehaviorUtil, GDBehaviorUtil.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDObjectFactory = Inheritance.upcast(?*GDObjectFactory, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDObjectClassGDObjectFactory, "create", .{  }, this));
    }
    

    pub fn getInstanceOrCreate() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory {
        Self.jclinit();
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.create());
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance)));
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance)));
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
        this.initFields();
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "END").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
    }
    //ObjectsGroups - GDObject
    pub const Enemy = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Enemy";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,

    fn initFields(this: *Self1) void {
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
        

        pub fn create4(width: i32, height: i32, name: ?*String, @"type": ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit4(width, height, name, @"type");
            return this;
        }

        pub fn jinit4(this: *Self1, width: i32, height: i32, name: ?*String, @"type": ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, @"type" });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,
        ANIMATION_NAMES: []?*String = &amp;.{},

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
            this.ANIMATION_NAMES = (allocator.dupe(?*String, &amp;[_]?*String{  }) catch unreachable);
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().?, "SPRITE").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        pub fn getAnimationFromIndex(self: *Self1, index: i32) ?*String {
            _ = index;
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*));
        }
        

        pub fn getAnimation(self: *Self1, animationName: ?*String) ?*String {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Inheritance.call(self.tsUtil.?, "compareTo", .{ self.ANIMATION_NAMES[@intCast(index)], animationName }) == 0) {
                    return Inheritance.upcast(?*String, self.ANIMATION_NAMES[@intCast(index)]);
                }
                }
            }
            std.debug.panic("{any}", .{exception: { _ = .{ animationName }; break :exception error.RuntimeException; }});
        }
        

        pub fn setAnimation(self: *Self1, animationName: ?*String) bool {
            const size: i32 = @as(i32, @intCast(self.ANIMATION_NAMES.len));
            {
                var index: i32 = 0;
                while (index &lt; size) : (index += 1) {
                if (Object.same(self.ANIMATION_NAMES[@intCast(index)], animationName)) {
                    if (Inheritance.fieldPointer(self, "animation").* != index) {
                        Inheritance.fieldPointer(self, "animation").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "animation").*), index);
                        return true;
                    } else if (@as(i32, @intCast(self.ANIMATION_NAMES.len)) == 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                }
            }
            return false;
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
    //Generic GDObject
    pub const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text> = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>";
        base: GDObject = undefined,
        jouter: ?*Self = null,
        globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
        stringUtil: ?*StringUtil = null,
        tsUtil: ?*TsUtil = null,

    fn initFields(this: *Self1) void {
            this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
            this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            this.tsUtil = Inheritance.upcast(?*TsUtil, TsUtil.getInstance());
    }
        

        pub fn reset(self: *Self1) void {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "initialVariables").*.?, "reset", .{  });
        }
        

        pub fn create3(width: i32, height: i32, name: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit3(width, height, name);
            return this;
        }

        pub fn jinit3(this: *Self1, width: i32, height: i32, name: ?*String) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create4", .{ width, height, name, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
    pub const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDObjectClassGDObjectFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDObjectClassGDObjectFactory";
        base: GDObjectFactory = undefined,
        jouter: ?*Self = null,

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
        

        pub fn get(self: *Self1, width: i32, height: i32, name: ?*String) ?*GDObject {
            _ = &amp;self;
            return Inheritance.upcast(?*GDObject, Inheritance.createInner(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>, "create3", .{ width, height, name }, self.jouter));
        }
    };
};</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown scene structure</xsl:message></xsl:otherwise></xsl:choose>
</xsl:template>
</xsl:stylesheet>
