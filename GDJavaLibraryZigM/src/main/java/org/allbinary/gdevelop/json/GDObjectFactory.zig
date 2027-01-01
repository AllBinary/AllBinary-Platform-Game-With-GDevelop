// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDParticleSystemParticleEmitterObject = @import("org/allbinary/gdevelop/extensions/builtin/sprite/GDParticleSystemParticleEmitterObject.zig").GDParticleSystemParticleEmitterObject;
const GDSpriteObject = @import("org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteObject.zig").GDSpriteObject;
const GDTileMapObject = @import("org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject.zig").GDTileMapObject;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDObject = @import("org/allbinary/gdevelop/json/GDObject.zig").GDObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;

pub const GDObjectFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDObjectFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    SPRITE: ?*String = null,
    TILE_MAP: ?*String = null,
    PARTICLE_SYSTEM_PARTICLE_EMITTER: ?*String = null,
    pub var instance: ?*GDObjectFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDObjectFactory.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.gdevelop.json.GDObjectFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.gdevelop.json.GDObjectFactory");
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
        JavaRc.store(&this.SPRITE, String.literal("Sprite"));
        JavaRc.store(&this.TILE_MAP, String.literal("TileMap::TileMap"));
        JavaRc.store(&this.PARTICLE_SYSTEM_PARTICLE_EMITTER, String.literal("ParticleSystem::ParticleEmitter"));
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
    

    pub fn getInstance() ?*GDObjectFactory {
        if (Self.jclinit()) return Inheritance.none(?*GDObjectFactory);
        return Inheritance.upcast(?*GDObjectFactory, Inheritance.upcast(?*GDObjectFactory, JavaRc.rd(GDObjectFactory.instance)));
    }
    

    pub fn create_Method(self: *Self, jsonObject: ?*JSONObject) ?*GDObject {
        const JReturn_2 = ?*GDObject;
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, (Inheritance.jx(GDProjectStrings.getInstance()) orelse return Inheritance.none(JReturn_2)));
        const @"type": ?*String = Inheritance.upcast(?*String, (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "TYPE").*))) orelse return Inheritance.none(JReturn_2)));
        if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.SPRITE) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*GDObject, GDSpriteObject.create2(JavaRc.rd(self.SPRITE), jsonObject));
        } else if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.PARTICLE_SYSTEM_PARTICLE_EMITTER) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*GDObject, GDParticleSystemParticleEmitterObject.create2(JavaRc.rd(self.PARTICLE_SYSTEM_PARTICLE_EMITTER), jsonObject));
        } else if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.TILE_MAP) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*GDObject, GDTileMapObject.create2(JavaRc.rd(self.TILE_MAP), jsonObject));
        } else {
            return GDObject.create2(@"type", jsonObject);
        }
    }
};

