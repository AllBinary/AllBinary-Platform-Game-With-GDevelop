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
<xsl:text>//instancesAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GDGlobalSpecialAnimationResources = @import("org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.zig").GDGlobalSpecialAnimationResources;
const GDResources = @import("org/allbinary/game/gd/resource/GDResources.zig").GDResources;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const PlatformAssetManager = @import("org/allbinary/logic/system/PlatformAssetManager.zig").PlatformAssetManager;
const ImageCopyUtil = @import("org/allbinary/media/image/ImageCopyUtil.zig").ImageCopyUtil;
const ImageScaleUtil = @import("org/allbinary/media/image/ImageScaleUtil.zig").ImageScaleUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

//Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
pub const GDGlobalSpecialAnimationImageResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGlobalSpecialAnimationImageResources";
    base: SpecialAnimation = undefined,
    imageCopyUtil: ?*ImageCopyUtil = null,
    imageScaleUtil: ?*ImageScaleUtil = null,
    imageCache: ?*ImageCache = null,
    gdResources: ?*GDResources = null,
    animationInterfaceFactoryInterfaceFactory: ?*GDGlobalSpecialAnimationResources = null,
    platformAssetManager: ?*PlatformAssetManager = null,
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
        Inheritance.clinit(SpecialAnimation);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.imageCopyUtil = Inheritance.upcast(?*ImageCopyUtil, ImageCopyUtil.getInstance());
        this.imageScaleUtil = Inheritance.upcast(?*ImageScaleUtil, ImageScaleUtil.getInstance());
        this.imageCache = Inheritance.upcast(?*ImageCache, ImageCacheFactory.getInstance());
        this.gdResources = Inheritance.upcast(?*GDResources, GDResources.getInstance());
        this.animationInterfaceFactoryInterfaceFactory = Inheritance.upcast(?*GDGlobalSpecialAnimationResources, GDGlobalSpecialAnimationResources.getInstance());
        this.platformAssetManager = Inheritance.upcast(?*PlatformAssetManager, PlatformAssetManager.getInstance());
    }
    

    // throws Exception
    pub fn getInstanceOrCreate() ?*GDGlobalSpecialAnimationImageResources {
        Self.jclinit();
        if (Object.same(GDGlobalSpecialAnimationImageResources.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GDGlobalSpecialAnimationImageResources.instance = Inheritance.upcast(@TypeOf(GDGlobalSpecialAnimationImageResources.instance), GDGlobalSpecialAnimationImageResources.create());
        }
        return Inheritance.upcast(?*GDGlobalSpecialAnimationImageResources, Inheritance.upcast(?*GDGlobalSpecialAnimationImageResources, Inheritance.cast(?*GDGlobalSpecialAnimationImageResources, GDGlobalSpecialAnimationImageResources.instance)));
    }
    

    pub fn getInstance() ?*GDGlobalSpecialAnimationImageResources {
        Self.jclinit();
        return Inheritance.upcast(?*GDGlobalSpecialAnimationImageResources, Inheritance.upcast(?*GDGlobalSpecialAnimationImageResources, Inheritance.cast(?*GDGlobalSpecialAnimationImageResources, GDGlobalSpecialAnimationImageResources.instance)));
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
        Inheritance.construct(&amp;this.base, "create1", .{ AnimationBehavior.getInstance() });
        this.initFields();
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        const pointFactory: ?*PointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance()); _ = pointFactory;
        const hashTable: ?*ABHashtable = Inheritance.upcast(?*ABHashtable, Inheritance.call(this.imageCache.?, "getHashtableP", .{  })); _ = hashTable;
        const scale: f32 = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 }); _ = scale;
        const size: i32 = 0; _ = size;
        Inheritance.bindOverrides(this);
    }
    

    pub fn validateSprites(self: *Self, name: ?*String, resourceArray: []?*String, imageArray: []?*Image) void {
        _ = resourceArray;
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        const size: i32 = @as(i32, @intCast(imageArray.len));
        var image: ?*Image = null;
        {
            var index: i32 = 0;
            while (index &lt; size) : (index += 1) {
            image = Inheritance.upcast(@TypeOf(image), imageArray[@intCast(index)]);
            if (Inheritance.arithmetic(.greater, Inheritance.call(image.?, "getWidth", .{  }), Inheritance.call(image.?, "getHeight", .{  })) and @rem(Inheritance.call(image.?, "getWidth", .{  }), Inheritance.call(image.?, "getHeight", .{  })) != 0) {
                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "appendint", .{ index }).?, "append", .{ name }).?, "appendint", .{ Inheritance.number(i32, Inheritance.call(image.?, "getWidth", .{  })) }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* }).?, "appendint", .{ Inheritance.number(i32, Inheritance.call(image.?, "getHeight", .{  })) }))), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, error.Exception });
            }
            }
        }
    }
};</xsl:text></xsl:template>
</xsl:stylesheet>
