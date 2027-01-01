// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalStateException = @import("java/lang/IllegalStateException.zig").IllegalStateException;
const Math = @import("java/lang/Math.zig").Math;

// A single optional animation binding per live layer. 
pub const GDSkeletalSprite = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDSkeletalSprite";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    fractionalMillis: f64 = 0.0,
    horizontalAnchor: f32 = 0.0,
    verticalAnchor: f32 = 0.0,
    pub var EMPTY: ?*GDSkeletalSprite = null;
    pub var FACTORIES: ?*HashMap = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDSkeletalSprite.create()) orelse return));
        JavaRc.store(&FACTORIES, (Inheritance.jx(HashMap.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDSkeletalSprite");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDSkeletalSprite");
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
        _ = this;
        
        
        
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
    

    pub fn offsetX(self: *Self, width: i32) i32 {
        return Inheritance.rounded(i32, (@as(f32, @floatFromInt(width)) * self.horizontalAnchor));
    }
    

    pub fn offsetY(self: *Self, height: i32) i32 {
        return Inheritance.rounded(i32, (@as(f32, @floatFromInt(height)) * self.verticalAnchor));
    }
    

    pub fn scaledMillis(self: *Self, elapsed: i64, speed: f32) i64 {
        if (((elapsed <= @as(i64, 0)) or (speed == @as(f32, @floatFromInt(@as(i32, 0)))))) {
            return 0;
        }
        const scaled: f64 = (self.fractionalMillis + (@as(f64, @floatFromInt(elapsed)) * Inheritance.abs(@as(f64, @floatCast(speed)))));
        const whole: i64 = Inheritance.toInteger(i64, scaled);
        self.fractionalMillis = (scaled - @as(f64, @floatFromInt(whole)));
        return whole;
    }
    

    pub fn register(key: ?*String, factory: ?*Factory) void {
        if (Self.jclinit()) return Inheritance.none(void);
        _ = Inheritance.cast(?*Factory, Inheritance.call((JavaRc.rd(GDSkeletalSprite.FACTORIES) orelse { Inheritance.raiseNull(); return; }), "put", .{ key, factory }));
    }
    

    // throws Exception
    pub fn update(layer: ?*GDGameLayer, key: ?*String, millis: i64) void {
        if (Self.jclinit()) return Inheritance.none(void);
        if (Object.same(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "skeleton").*), JavaRc.rd(GDSkeletalSprite.EMPTY))) {
            const factory: ?*Factory = Inheritance.upcast(?*Factory, Inheritance.cast(?*Factory, (Inheritance.jx(Inheritance.call((JavaRc.rd(GDSkeletalSprite.FACTORIES) orelse { Inheritance.raiseNull(); return; }), "get", .{ key })) orelse return)));
            if (Object.isNull(factory)) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalStateException, "create1", .{ String.plus(String.literal("Missing skeletal sprite factory "), key) })) orelse return)); return; }
            }
            const width: i32 = (Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).width;
            const height: i32 = (Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).height;
            if (((width <= @as(i32, 0)) or (height <= @as(i32, 0)))) {
                return;
            }
            _ = value_N67691: { const value_N67691_jo = layer; const value_N67691_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N67691_jo.?, "skeleton").*), Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "skeleton").*), (Inheritance.jx(Inheritance.call((factory orelse { Inheritance.raiseNull(); return; }), "create_Method", .{ width, height })) orelse return))); JavaRc.store(&Inheritance.fieldPointer((value_N67691_jo orelse { Inheritance.raiseNull(); return; }), "skeleton").*, value_N67691_jv); break :value_N67691 {}; };
        }
        const clip: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "getAnimationFromIndex", .{ Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "animation").* })) orelse return));
        _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "skeleton").*) orelse { Inheritance.raiseNull(); return; }).setMixDuration(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "animationMixingDuration").*)) orelse return);
        const pixels: []i32 = (Inheritance.jx(jcall_N67970: { const jcall_N67970_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "skeleton").*); const jcall_N67970_ja = .{ clip, (if (Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "animationPaused").*) 0 else (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "skeleton").*) orelse { Inheritance.raiseNull(); return; }).scaledMillis(millis, Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "timeScale").*)) orelse return)) }; break :jcall_N67970 (jcall_N67970_jo orelse { Inheritance.raiseNull(); return; }).advance(jcall_N67970_ja[0], jcall_N67970_ja[1]); }) orelse return);
        if (((Inheritance.arrayLength(pixels) orelse return) != @as(i32, 0))) {
            if (((Inheritance.arrayLength(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "worldImage").*) orelse return) == @as(i32, 0))) {
                const first: ?*Image = Inheritance.upcast(?*Image, (Inheritance.jx(Inheritance.callStatic(Image, "createRGBImage", .{ pixels, (Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).width, (Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).height, true })) orelse return));
                _ = value_N68390: { const value_N68390_jo = layer; const value_N68390_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N68390_jo.?, "worldImage").*), Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "worldImage").*), Inheritance.arrayDupe(?*GDWorldImage, &[_]?*GDWorldImage{ Inheritance.upcast(?*GDWorldImage, (Inheritance.jx(Inheritance.callStatic(GDWorldImage, "create1", .{ first })) orelse return)) }))); JavaRc.store(&Inheritance.fieldPointer((value_N68390_jo orelse { Inheritance.raiseNull(); return; }), "worldImage").*, value_N68390_jv); break :value_N68390 {}; };
            }
            _ = (Inheritance.jx((JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "worldImage").*, 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }).setFrame(pixels)) orelse return);
        }
    }
    

    pub fn setMixDuration(self: *Self, seconds: f32) void {
        _ = seconds;
        _ = &self;
    }
    

    // throws Exception
    pub fn advance(self: *Self, clip: ?*String, millis: i64) []i32 {
        _ = clip;
        _ = millis;
        _ = &self;
        return array_N68713: { const array_N68713_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N68713_array, 0); break :array_N68713 array_N68713_array; };
    }
    pub const Factory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.Factory";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
    }
        

        // throws Exception
        pub fn create_Method(self: *Self1, width: i32, height: i32) ?*GDSkeletalSprite {
            _ = width;
            _ = height;
            _ = &self;
            return Inheritance.upcast(?*GDSkeletalSprite, Inheritance.upcast(?*GDSkeletalSprite, JavaRc.rd(Inheritance.Declaring(GDSkeletalSprite, "EMPTY").EMPTY)));
        }
    };
    pub const Texture = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.Texture";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        width: i32 = 0,
        height: i32 = 0,
        pixels: []i32 = &.{},

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
    }
        

        pub fn create1(asset: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1(asset);
            return this;
        }

        pub fn jinit1(this: *Self1, asset: ?*String) void {
            _ = &this;
            this.initFields();
            const source: ?*Image = Inheritance.upcast(?*Image, (Inheritance.jx(GDWorldImage.load(asset)) orelse return));
            this.width = (Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
            this.height = (Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return);
            JavaRc.store(&this.pixels, Inheritance.upcast(@TypeOf(this.pixels), array_N66891: { const array_N66891_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((this.width *% this.height)) orelse return)) catch unreachable; @memset(array_N66891_array, 0); break :array_N66891 array_N66891_array; }));
            _ = Inheritance.call((source orelse { Inheritance.raiseNull(); return; }), "getRGB", .{ JavaRc.rd(this.pixels), 0, this.width, 0, 0, this.width, this.height });
        }
    };
};

