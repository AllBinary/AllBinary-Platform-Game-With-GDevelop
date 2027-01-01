// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDAudioResource = @import("org/allbinary/gdevelop/json/resource/GDAudioResource.zig").GDAudioResource;
const GDBitmapFontResource = @import("org/allbinary/gdevelop/json/resource/GDBitmapFontResource.zig").GDBitmapFontResource;
const GDFontResource = @import("org/allbinary/gdevelop/json/resource/GDFontResource.zig").GDFontResource;
const GDImageResource = @import("org/allbinary/gdevelop/json/resource/GDImageResource.zig").GDImageResource;
const GDJsonResource = @import("org/allbinary/gdevelop/json/resource/GDJsonResource.zig").GDJsonResource;
const GDResource = @import("org/allbinary/gdevelop/json/resource/GDResource.zig").GDResource;
const GDVideoResource = @import("org/allbinary/gdevelop/json/resource/GDVideoResource.zig").GDVideoResource;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDResourceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.resource.GDResourceFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    KIND: ?*String = null,
    IMAGE: ?*String = null,
    AUDIO: ?*String = null,
    ATLAS: ?*String = null,
    SPINE: ?*String = null,
    MODEL_3D: ?*String = null,
    FONT: ?*String = null,
    VIDEO: ?*String = null,
    JSON: ?*String = null,
    BITMAP_FONT: ?*String = null,
    TILE_MAP: ?*String = null,
    TILE_SET: ?*String = null,
    pub var instance: ?*GDResourceFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDResourceFactory.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.gdevelop.json.resource.GDResourceFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.gdevelop.json.resource.GDResourceFactory");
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
        JavaRc.store(&this.KIND, String.literal("kind"));
        JavaRc.store(&this.IMAGE, String.literal("image"));
        JavaRc.store(&this.AUDIO, String.literal("audio"));
        JavaRc.store(&this.ATLAS, String.literal("atlas"));
        JavaRc.store(&this.SPINE, String.literal("spine"));
        JavaRc.store(&this.MODEL_3D, String.literal("model3D"));
        JavaRc.store(&this.FONT, String.literal("font"));
        JavaRc.store(&this.VIDEO, String.literal("video"));
        JavaRc.store(&this.JSON, String.literal("json"));
        JavaRc.store(&this.BITMAP_FONT, String.literal("bitmapFont"));
        JavaRc.store(&this.TILE_MAP, String.literal("tilemap"));
        JavaRc.store(&this.TILE_SET, String.literal("tileset"));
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
    

    pub fn getInstance() ?*GDResourceFactory {
        if (Self.jclinit()) return Inheritance.none(?*GDResourceFactory);
        return Inheritance.upcast(?*GDResourceFactory, Inheritance.upcast(?*GDResourceFactory, JavaRc.rd(GDResourceFactory.instance)));
    }
    

    pub fn get(self: *Self, kind: ?*String) ?*String {
        const JReturn_2 = ?*String;
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.ATLAS) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "equals", .{ kind })) orelse return Inheritance.none(JReturn_2))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.ATLAS));
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.SPINE) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "equals", .{ kind })) orelse return Inheritance.none(JReturn_2))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.SPINE));
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.MODEL_3D) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "equals", .{ kind })) orelse return Inheritance.none(JReturn_2))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.MODEL_3D));
        }
        if (((Inheritance.jx(Inheritance.call((kind orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.IMAGE) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.IMAGE));
        } else if (((Inheritance.jx(Inheritance.call((kind orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.AUDIO) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.AUDIO));
        } else if (((Inheritance.jx(Inheritance.call((kind orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.FONT) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.FONT));
        } else if (((Inheritance.jx(Inheritance.call((kind orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.VIDEO) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.VIDEO));
        } else if (((Inheritance.jx(Inheritance.call((kind orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.JSON) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.JSON));
        } else if (((Inheritance.jx(Inheritance.call((kind orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.TILE_MAP) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.TILE_MAP));
        } else if (((Inheritance.jx(Inheritance.call((kind orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.TILE_SET) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.TILE_SET));
        } else if (((Inheritance.jx(Inheritance.call((kind orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.BITMAP_FONT) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.BITMAP_FONT));
        } else {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return Inheritance.none(JReturn_2)));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.logUtil) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "putF", .{ kind, self, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "CONSTRUCTOR").*) })) orelse return Inheritance.none(JReturn_2));
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(RuntimeException, "create1", .{ kind })) orelse return Inheritance.none(JReturn_2))); return Inheritance.none(JReturn_2); }
        }
    }
    

    pub fn create_Method(self: *Self, jsonObject: ?*JSONObject) ?*GDResource {
        const JReturn_3 = ?*GDResource;
        const kind: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(self.get((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).getString(JavaRc.rd(self.KIND))) orelse return Inheritance.none(JReturn_3)))) orelse return Inheritance.none(JReturn_3)));
        if (((Object.same(kind, JavaRc.rd(self.ATLAS)) or Object.same(kind, JavaRc.rd(self.SPINE))) or Object.same(kind, JavaRc.rd(self.MODEL_3D)))) {
            return GDResource.create2(kind, jsonObject);
        }
        if (Object.same(kind, JavaRc.rd(self.IMAGE))) {
            return Inheritance.upcast(?*GDResource, GDImageResource.create2(kind, jsonObject));
        } else if (Object.same(kind, JavaRc.rd(self.AUDIO))) {
            return Inheritance.upcast(?*GDResource, GDAudioResource.create2(kind, jsonObject));
        } else if (Object.same(kind, JavaRc.rd(self.FONT))) {
            return Inheritance.upcast(?*GDResource, GDFontResource.create2(kind, jsonObject));
        } else if (Object.same(kind, JavaRc.rd(self.VIDEO))) {
            return Inheritance.upcast(?*GDResource, GDVideoResource.create2(kind, jsonObject));
        } else if (Object.same(kind, JavaRc.rd(self.JSON))) {
            return Inheritance.upcast(?*GDResource, GDJsonResource.create2(kind, jsonObject));
        } else if (Object.same(kind, JavaRc.rd(self.TILE_MAP))) {
            return Inheritance.upcast(?*GDResource, GDJsonResource.create2(kind, jsonObject));
        } else if (Object.same(kind, JavaRc.rd(self.TILE_SET))) {
            return Inheritance.upcast(?*GDResource, GDJsonResource.create2(kind, jsonObject));
        } else if (Object.same(kind, JavaRc.rd(self.BITMAP_FONT))) {
            return Inheritance.upcast(?*GDResource, GDBitmapFontResource.create2(kind, jsonObject));
        } else {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(RuntimeException, "create1", .{ kind })) orelse return Inheritance.none(JReturn_3))); return Inheritance.none(JReturn_3); }
        }
    }
};

