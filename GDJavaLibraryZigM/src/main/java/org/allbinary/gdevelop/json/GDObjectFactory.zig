// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

const std = @import("std");
const allocator = std.heap.page_allocator;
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
    jdynamic: ?Object = null,
    SPRITE: ?*String = null,
    TILE_MAP: ?*String = null,
    PARTICLE_SYSTEM_PARTICLE_EMITTER: ?*String = null,
    var instance: ?*GDObjectFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDObjectFactory.create();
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
        this.SPRITE = String.literal("Sprite");
        this.TILE_MAP = String.literal("TileMap::TileMap");
        this.PARTICLE_SYSTEM_PARTICLE_EMITTER = String.literal("ParticleSystem::ParticleEmitter");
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
    

    pub fn getInstance() ?*GDObjectFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDObjectFactory, Inheritance.upcast(?*GDObjectFactory, GDObjectFactory.instance));
    }
    

    pub fn create_Method(self: *Self, jsonObject: ?*JSONObject) ?*GDObject {
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        const @"type": ?*String = Inheritance.upcast(?*String, Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TYPE").* }));
        if (Inheritance.call(@"type".?, "compareTo", .{ self.SPRITE }) == 0) {
            return Inheritance.upcast(?*GDObject, Inheritance.callStatic(GDSpriteObject, "create2", .{ self.SPRITE, jsonObject }));
        } else if (Inheritance.call(@"type".?, "compareTo", .{ self.PARTICLE_SYSTEM_PARTICLE_EMITTER }) == 0) {
            return Inheritance.upcast(?*GDObject, Inheritance.callStatic(GDParticleSystemParticleEmitterObject, "create2", .{ self.PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject }));
        } else if (Inheritance.call(@"type".?, "compareTo", .{ self.TILE_MAP }) == 0) {
            return Inheritance.upcast(?*GDObject, Inheritance.callStatic(GDTileMapObject, "create2", .{ self.TILE_MAP, jsonObject }));
        } else {
            return Inheritance.callStatic(GDObject, "create2", .{ @"type", jsonObject });
        }
    }
};

