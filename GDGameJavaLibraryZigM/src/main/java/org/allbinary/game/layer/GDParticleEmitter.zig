// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Arrays = @import("java/util/Arrays.zig").Arrays;
const Random = @import("java/util/Random.zig").Random;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Software particles in scene coordinates. Active particles occupy the start of the array. 
pub const GDParticleEmitter = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDParticleEmitter";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    particles: []?*Particle = &.{},
    random: ?*Random = null,
    count: i32 = 0,
    remaining: i32 = 0,
    credit: f64 = 0.0,
    flow: f64 = 0.0,
    autoDestroy: bool = false,
    radius: f64 = 0.0,
    angle: f64 = 0.0,
    arc: f64 = 0.0,
    force: f64 = 0.0,
    forceRange: f64 = 0.0,
    lifetime: f64 = 0.0,
    lifeRange: f64 = 0.0,
    gravityX: f64 = 0.0,
    gravityY: f64 = 0.0,
    start: []i32 = &.{},
    end: []i32 = &.{},
    additive: bool = false,
    line: bool = false,
    width: f64 = 0.0,
    height: f64 = 0.0,
    initialSize: f64 = 0.0,
    sizeChange: f64 = 0.0,
    texture: []i32 = &.{},
    textureWidth: i32 = 0,
    textureHeight: i32 = 0,
    pixels: []i32 = &.{},
    disk: bool = false,
    minSpin: f64 = 0.0,
    spinRange: f64 = 0.0,

    fn initFields(this: *Self) void {
        
        JavaRc.store(&this.random, (Inheritance.jx(Random.create()) orelse return));
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        JavaRc.store(&this.texture, Inheritance.arrayDupe(i32, &[_]i32{ -1 }));
        this.textureWidth = 1;
        this.textureHeight = 1;
        JavaRc.store(&this.pixels, array_N66750: { const array_N66750_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66750_array, 0); break :array_N66750 array_N66750_array; });
        
        
        
    }
    

    pub fn create22(capacity: i32, tank: i32, flow: f64, autoDestroy: bool, radius: f64, fromAngle: f64, toAngle: f64, minForce: f64, maxForce: f64, minLife: f64, maxLife: f64, gravityX: f64, gravityY: f64, start: []i32, end: []i32, additive: bool, line: bool, width: f64, height: f64, initialSize: f64, finalSize: f64, resource: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit22(capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end, additive, line, width, height, initialSize, finalSize, resource);
        return this;
    }

    pub fn jinit22(this: *Self, capacity: i32, tank: i32, flow: f64, autoDestroy: bool, radius: f64, fromAngle: f64, toAngle: f64, minForce: f64, maxForce: f64, minLife: f64, maxLife: f64, gravityX: f64, gravityY: f64, start: []i32, end: []i32, additive: bool, line: bool, width: f64, height: f64, initialSize: f64, finalSize: f64, resource: ?*String) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.particles, Inheritance.upcast(@TypeOf(this.particles), array_N66823: { const array_N66823_array = Inheritance.allocateArray(?*Particle, (Inheritance.arraySize(Inheritance.larger(i32, @as(i32, 1), capacity)) orelse return)) catch unreachable; @memset(array_N66823_array, null); break :array_N66823 array_N66823_array; }));
        this.flow = flow;
        this.autoDestroy = autoDestroy;
        this.radius = radius;
        this.angle = fromAngle;
        this.arc = (toAngle - fromAngle);
        this.force = minForce;
        this.forceRange = (maxForce - minForce);
        this.lifetime = minLife;
        this.lifeRange = (maxLife - minLife);
        this.gravityX = gravityX;
        this.gravityY = gravityY;
        JavaRc.store(&this.start, start);
        JavaRc.store(&this.end, end);
        this.additive = additive;
        this.line = line;
        this.width = width;
        this.height = height;
        this.initialSize = (initialSize * @as(f64, 0.01));
        this.sizeChange = (((finalSize - initialSize)) * @as(f64, 0.01));
        if ((!line and !(Inheritance.jx(Inheritance.call((resource orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) {
            const image: ?*Image = Inheritance.upcast(?*Image, (Inheritance.jx(GDWorldImage.load(resource)) orelse return));
            this.textureWidth = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
            this.textureHeight = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return);
            JavaRc.store(&this.texture, Inheritance.upcast(@TypeOf(this.texture), array_N67926: { const array_N67926_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((this.textureWidth *% this.textureHeight)) orelse return)) catch unreachable; @memset(array_N67926_array, 0); break :array_N67926 array_N67926_array; }));
            _ = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getRGB", .{ JavaRc.rd(this.texture), 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight })) orelse return);
        }
        this.remaining = tank;
    }
    

    pub fn configureRendering(self: *Self, disk: bool, minSpin: f64, maxSpin: f64) void {
        self.disk = disk;
        self.minSpin = std.math.degreesToRadians(minSpin);
        self.spinRange = std.math.degreesToRadians((maxSpin - minSpin));
    }
    

    pub fn size(self: *Self) i32 {
        return self.count;
    }
    

    pub fn emit(self: *Self) void {
        if (Object.isNull(JavaRc.rd((Inheritance.at(self.particles, self.count) orelse return).*))) {
            _ = value_N69071: { const value_N69071_ja = JavaRc.rd(self.particles); const value_N69071_ji = self.count; const value_N69071_jv = Inheritance.upcast(@TypeOf(value_N69071_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(self.particles), self.count) orelse return).*), (Inheritance.jx(Particle.create()) orelse return))); JavaRc.store(&(Inheritance.at(value_N69071_ja, value_N69071_ji) orelse return).*, value_N69071_jv); break :value_N69071 {}; };
        }
        const particle: ?*Particle = Inheritance.upcast(?*Particle, JavaRc.rd((Inheritance.at(JavaRc.rd(self.particles), value_N69160: { const value_N69160_value = self.count; self.count +%= 1; break :value_N69160 value_N69160_value; }) orelse return).*));
        const direction: f64 = std.math.degreesToRadians((self.angle + (self.arc * (Inheritance.jx(Inheritance.call((JavaRc.rd(self.random) orelse { Inheritance.raiseNull(); return; }), "nextDouble", .{  })) orelse return))));
        const speed: f64 = (self.force + (self.forceRange * (Inheritance.jx(Inheritance.call((JavaRc.rd(self.random) orelse { Inheritance.raiseNull(); return; }), "nextDouble", .{  })) orelse return)));
        const distance: f64 = (self.radius * @sqrt((Inheritance.jx(Inheritance.call((JavaRc.rd(self.random) orelse { Inheritance.raiseNull(); return; }), "nextDouble", .{  })) orelse return)));
        const bearing: f64 = (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.random) orelse { Inheritance.raiseNull(); return; }), "nextDouble", .{  })) orelse return) * @as(f64, @floatFromInt(@as(i32, 2)))) * @as(f64, std.math.pi));
        _ = value_N69650: { const value_N69650_jo = particle; const value_N69650_jv = (distance * @cos(bearing)); Inheritance.fieldPointer((value_N69650_jo orelse { Inheritance.raiseNull(); return; }), "x").* = value_N69650_jv; break :value_N69650 {}; };
        _ = value_N69733: { const value_N69733_jo = particle; const value_N69733_jv = (distance * @sin(bearing)); Inheritance.fieldPointer((value_N69733_jo orelse { Inheritance.raiseNull(); return; }), "y").* = value_N69733_jv; break :value_N69733 {}; };
        _ = value_N69816: { const value_N69816_jo = particle; const value_N69816_jv = (speed * @cos(direction)); Inheritance.fieldPointer((value_N69816_jo orelse { Inheritance.raiseNull(); return; }), "vx").* = value_N69816_jv; break :value_N69816 {}; };
        _ = value_N69899: { const value_N69899_jo = particle; const value_N69899_jv = (speed * @sin(direction)); Inheritance.fieldPointer((value_N69899_jo orelse { Inheritance.raiseNull(); return; }), "vy").* = value_N69899_jv; break :value_N69899 {}; };
        (particle orelse { Inheritance.raiseNull(); return; }).age = @as(f64, @floatFromInt(@as(i32, 0)));
        _ = value_N70021: { const value_N70021_jo = particle; const value_N70021_jv = (self.minSpin + (self.spinRange * (Inheritance.jx(Inheritance.call((JavaRc.rd(self.random) orelse { Inheritance.raiseNull(); return; }), "nextDouble", .{  })) orelse return))); Inheritance.fieldPointer((value_N70021_jo orelse { Inheritance.raiseNull(); return; }), "spin").* = value_N70021_jv; break :value_N70021 {}; };
        (particle orelse { Inheritance.raiseNull(); return; }).bearing = direction;
        _ = value_N70166: { const value_N70166_jo = particle; const value_N70166_jv = Inheritance.larger(f64, @as(f64, 0.001), (self.lifetime + (self.lifeRange * (Inheritance.jx(Inheritance.call((JavaRc.rd(self.random) orelse { Inheritance.raiseNull(); return; }), "nextDouble", .{  })) orelse return)))); Inheritance.fieldPointer((value_N70166_jo orelse { Inheritance.raiseNull(); return; }), "life").* = value_N70166_jv; break :value_N70166 {}; };
        if ((self.remaining > @as(i32, 0))) {
            self.remaining -%= 1;
        }
    }
    

    pub fn step(self: *Self, elapsed: i64) bool {
        const JReturn_5 = bool;
        const seconds: f64 = (@as(f64, @floatFromInt(elapsed)) * @as(f64, 0.001));
        {
            var i: i32 = (self.count -% @as(i32, 1));
            while ((i >= @as(i32, 0))) : (i -%= 1) {
            const jrcl_N70445 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70445);
            const particle: ?*Particle = Inheritance.upcast(?*Particle, JavaRc.rd((Inheritance.at(self.particles, i) orelse return Inheritance.none(JReturn_5)).*));
            (particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).age = ((particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).age + seconds);
            if (((particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).age >= (particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).life)) {
                _ = value_N70624: { const value_N70624_ja = JavaRc.rd(self.particles); const value_N70624_ji = i; const value_N70624_jv = Inheritance.upcast(@TypeOf(value_N70624_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(self.particles), i) orelse return Inheritance.none(JReturn_5)).*), (Inheritance.at(JavaRc.rd(self.particles), value_N70668: { self.count -%= 1; break :value_N70668 self.count; }) orelse return Inheritance.none(JReturn_5)).*)); JavaRc.store(&(Inheritance.at(value_N70624_ja, value_N70624_ji) orelse return Inheritance.none(JReturn_5)).*, value_N70624_jv); break :value_N70624 {}; };
                JavaRc.store(&(Inheritance.at(JavaRc.rd(self.particles), self.count) orelse return Inheritance.none(JReturn_5)).*, Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(self.particles), self.count) orelse return Inheritance.none(JReturn_5)).*), particle));
                continue;
            }
            (particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).x = ((particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).x + ((((particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).vx + ((self.gravityX * seconds) * @as(f64, 0.5)))) * seconds));
            (particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).y = ((particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).y + ((((particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).vy + ((self.gravityY * seconds) * @as(f64, 0.5)))) * seconds));
            (particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).vx = ((particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).vx + (self.gravityX * seconds));
            (particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).vy = ((particle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).vy + (self.gravityY * seconds));
            }
        }
        self.credit = (self.credit + (if ((self.flow < @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt((Inheritance.arrayLength(self.particles) orelse return Inheritance.none(JReturn_5)))) else (self.flow * seconds)));
        const requested: i32 = Inheritance.toInteger(i32, self.credit);
        self.credit = (self.credit - @as(f64, @floatFromInt(requested)));
        {
            var i: i32 = 0;
            while ((((i < requested) and (self.remaining != @as(i32, 0))) and (self.count < (Inheritance.arrayLength(self.particles) orelse return Inheritance.none(JReturn_5))))) : (i +%= 1) {
            const jrcl_N71468 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71468);
            _ = (Inheritance.jx(self.emit()) orelse return Inheritance.none(JReturn_5));
            }
        }
        return ((self.autoDestroy and (self.remaining == @as(i32, 0))) and (self.count == @as(i32, 0)));
    }
    

    pub fn channel(self: *Self, index: i32, t: f64) i32 {
        const JReturn_8 = i32;
        return Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, @as(i32, 255), Inheritance.toInteger(i32, ((@as(f64, @floatFromInt((Inheritance.at(self.start, index) orelse return Inheritance.none(JReturn_8)).*)) + (@as(f64, @floatFromInt((((Inheritance.at(self.end, index) orelse return Inheritance.none(JReturn_8)).* -% (Inheritance.at(self.start, index) orelse return Inheritance.none(JReturn_8)).*)))) * t))))));
    }
    

    pub fn blend(self: *Self, index: i32, alpha: i32, red: i32, green: i32, blue: i32) void {
        if ((alpha == @as(i32, 0))) {
            return;
        }
        const previous: i32 = (Inheritance.at(self.pixels, index) orelse return).*;
        const weight: i32 = (if (self.additive) @as(i32, 255) else (@as(i32, 255) -% alpha));
        const a: i32 = Inheritance.smaller(i32, @as(i32, 255), (alpha +% @divTrunc(((Inheritance.shifted(.unsigned, i32, previous, 24)) *% weight), @as(i32, 255))));
        const r: i32 = Inheritance.smaller(i32, @as(i32, 255), @divTrunc((((red *% alpha) +% ((((Inheritance.shifted(.unsigned, i32, previous, 16)) & @as(i32, 255))) *% weight))), @as(i32, 255)));
        const g: i32 = Inheritance.smaller(i32, @as(i32, 255), @divTrunc((((green *% alpha) +% ((((Inheritance.shifted(.unsigned, i32, previous, 8)) & @as(i32, 255))) *% weight))), @as(i32, 255)));
        const b: i32 = Inheritance.smaller(i32, @as(i32, 255), @divTrunc((((blue *% alpha) +% (((previous & @as(i32, 255))) *% weight))), @as(i32, 255)));
        (Inheritance.at(JavaRc.rd(self.pixels), index) orelse return).* = (((((a << 24)) | ((r << 16))) | ((g << 8))) | b);
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        @setEvalBranchQuota(5312);
        if ((self.count == @as(i32, 0))) {
            return;
        }
        var left: i32 = @as(i32, std.math.maxInt(i32));
        var top: i32 = @as(i32, std.math.maxInt(i32));
        var right: i32 = @as(i32, std.math.minInt(i32));
        var bottom: i32 = @as(i32, std.math.minInt(i32));
        const pad: i32 = (@as(i32, 2) +% Inheritance.toInteger(i32, @ceil((((self.width + self.height)) * Inheritance.larger(f64, self.initialSize, (self.initialSize + self.sizeChange))))));
        {
            var i: i32 = 0;
            while ((i < self.count)) : (i +%= 1) {
            const jrcl_N73653 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73653);
            const p: ?*Particle = Inheritance.upcast(?*Particle, JavaRc.rd((Inheritance.at(self.particles, i) orelse return).*));
            left = Inheritance.smaller(i32, left, (Inheritance.toInteger(i32, (p orelse { Inheritance.raiseNull(); return; }).x) -% pad));
            right = Inheritance.larger(i32, right, (Inheritance.toInteger(i32, (p orelse { Inheritance.raiseNull(); return; }).x) +% pad));
            top = Inheritance.smaller(i32, top, (Inheritance.toInteger(i32, (p orelse { Inheritance.raiseNull(); return; }).y) -% pad));
            bottom = Inheritance.larger(i32, bottom, (Inheritance.toInteger(i32, (p orelse { Inheritance.raiseNull(); return; }).y) +% pad));
            }
        }
        left = Inheritance.larger(i32, left, ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return) -% x));
        top = Inheritance.larger(i32, top, ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return) -% y));
        right = Inheritance.smaller(i32, right, (((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipWidth", .{  })) orelse return)) -% x));
        bottom = Inheritance.smaller(i32, bottom, (((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipHeight", .{  })) orelse return)) -% y));
        const stride: i32 = (right -% left);
        const rows: i32 = (bottom -% top);
        if (((stride <= @as(i32, 0)) or (rows <= @as(i32, 0)))) {
            return;
        }
        const length: i32 = (stride *% rows);
        if (((Inheritance.arrayLength(self.pixels) orelse return) < length)) {
            JavaRc.store(&self.pixels, Inheritance.upcast(@TypeOf(self.pixels), array_N74986: { const array_N74986_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((length +% @divTrunc(length, @as(i32, 4)))) orelse return)) catch unreachable; @memset(array_N74986_array, 0); break :array_N74986 array_N74986_array; }));
        }
        _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.pixels), 0, length, 0 })) orelse return);
        {
            var i: i32 = 0;
            while ((i < self.count)) : (i +%= 1) {
            const jrcl_N75113 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75113);
            const p: ?*Particle = Inheritance.upcast(?*Particle, JavaRc.rd((Inheritance.at(self.particles, i) orelse return).*));
            const t: f64 = ((p orelse { Inheritance.raiseNull(); return; }).age / (p orelse { Inheritance.raiseNull(); return; }).life);
            const alpha: i32 = (Inheritance.jx(self.channel(3, t)) orelse return);
            const red: i32 = (Inheritance.jx(self.channel(0, t)) orelse return);
            const green: i32 = (Inheritance.jx(self.channel(1, t)) orelse return);
            const blue: i32 = (Inheritance.jx(self.channel(2, t)) orelse return);
            const scale: f64 = (self.initialSize + (t * self.sizeChange));
            const w: i32 = Inheritance.larger(i32, @as(i32, 1), Inheritance.number(i32, Inheritance.rounded(i64, (self.width * scale))));
            const h: i32 = Inheritance.larger(i32, @as(i32, 1), Inheritance.number(i32, Inheritance.rounded(i64, (self.height * scale))));
            const cx: i32 = (Inheritance.number(i32, Inheritance.rounded(i64, (p orelse { Inheritance.raiseNull(); return; }).x)) -% left);
            const cy: i32 = (Inheritance.number(i32, Inheritance.rounded(i64, (p orelse { Inheritance.raiseNull(); return; }).y)) -% top);
            if (self.disk) {
                {
                    var dy: i32 = Inheritance.larger(i32, (-%w), (-%cy));
                    while ((dy <= Inheritance.smaller(i32, w, ((rows -% @as(i32, 1)) -% cy)))) : (dy +%= 1) {
                    const jrcl_N80425 = JavaRc.enter(); defer JavaRc.leave(jrcl_N80425);
                    const extent: i32 = Inheritance.toInteger(i32, @sqrt(((@as(f64, @floatFromInt(w)) * @as(f64, @floatFromInt(w))) - (@as(f64, @floatFromInt(dy)) * @as(f64, @floatFromInt(dy))))));
                    {
                        var dx: i32 = Inheritance.larger(i32, (-%extent), (-%cx));
                        while ((dx <= Inheritance.smaller(i32, extent, ((stride -% @as(i32, 1)) -% cx)))) : (dx +%= 1) {
                        const jrcl_N80583 = JavaRc.enter(); defer JavaRc.leave(jrcl_N80583);
                        _ = (Inheritance.jx(self.blend((((((cy +% dy)) *% stride) +% cx) +% dx), alpha, red, green, blue)) orelse return);
                        }
                    }
                    }
                }
            } else if (self.line) {
                const direction: f64 = (if ((((p orelse { Inheritance.raiseNull(); return; }).spin == @as(f64, @floatFromInt(@as(i32, 0)))) and ((((p orelse { Inheritance.raiseNull(); return; }).vx != @as(f64, @floatFromInt(@as(i32, 0)))) or ((p orelse { Inheritance.raiseNull(); return; }).vy != @as(f64, @floatFromInt(@as(i32, 0)))))))) std.math.atan2((p orelse { Inheritance.raiseNull(); return; }).vy, (p orelse { Inheritance.raiseNull(); return; }).vx) else ((p orelse { Inheritance.raiseNull(); return; }).bearing + ((p orelse { Inheritance.raiseNull(); return; }).age * (p orelse { Inheritance.raiseNull(); return; }).spin)));
                const cos: f64 = @cos(direction);
                const sin: f64 = @sin(direction);
                {
                    var j: i32 = @divTrunc((-%w), @as(i32, 2));
                    while ((j < (w -% @divTrunc(w, @as(i32, 2))))) : (j +%= 1) {
                    const jrcl_N79595 = JavaRc.enter(); defer JavaRc.leave(jrcl_N79595);
                    {
                        var k: i32 = @divTrunc((-%h), @as(i32, 2));
                        while ((k < (h -% @divTrunc(h, @as(i32, 2))))) : (k +%= 1) {
                        const jrcl_N79604 = JavaRc.enter(); defer JavaRc.leave(jrcl_N79604);
                        const px: i32 = (cx +% Inheritance.number(i32, Inheritance.rounded(i64, ((cos * @as(f64, @floatFromInt(j))) - (sin * @as(f64, @floatFromInt(k)))))));
                        const py: i32 = (cy +% Inheritance.number(i32, Inheritance.rounded(i64, ((sin * @as(f64, @floatFromInt(j))) + (cos * @as(f64, @floatFromInt(k)))))));
                        if (((((px >= @as(i32, 0)) and (py >= @as(i32, 0))) and (px < stride)) and (py < rows))) {
                            _ = (Inheritance.jx(self.blend(((py *% stride) +% px), alpha, red, green, blue)) orelse return);
                        }
                        }
                    }
                    }
                }
            } else if (((p orelse { Inheritance.raiseNull(); return; }).spin != @as(f64, @floatFromInt(@as(i32, 0))))) {
                const cos: f64 = @cos(((p orelse { Inheritance.raiseNull(); return; }).age * (p orelse { Inheritance.raiseNull(); return; }).spin));
                const sin: f64 = @sin(((p orelse { Inheritance.raiseNull(); return; }).age * (p orelse { Inheritance.raiseNull(); return; }).spin));
                const radius: i32 = Inheritance.toInteger(i32, @ceil((Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt(w)), @as(f64, @floatFromInt(h)) }) / @as(f64, @floatFromInt(@as(i32, 2))))));
                {
                    var py: i32 = Inheritance.larger(i32, @as(i32, 0), (cy -% radius));
                    while ((py < Inheritance.smaller(i32, rows, (cy +% radius)))) : (py +%= 1) {
                    const jrcl_N77640 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77640);
                    {
                        var px: i32 = Inheritance.larger(i32, @as(i32, 0), (cx -% radius));
                        while ((px < Inheritance.smaller(i32, stride, (cx +% radius)))) : (px +%= 1) {
                        const jrcl_N77649 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77649);
                        const dx: f64 = (@as(f64, @floatFromInt((px -% cx))) + @as(f64, 0.5));
                        const dy: f64 = (@as(f64, @floatFromInt((py -% cy))) + @as(f64, 0.5));
                        const sx: i32 = Inheritance.toInteger(i32, @floor((((@as(f64, 0.5) + ((((dx * cos) + (dy * sin))) / @as(f64, @floatFromInt(w))))) * @as(f64, @floatFromInt(self.textureWidth)))));
                        const sy: i32 = Inheritance.toInteger(i32, @floor((((@as(f64, 0.5) + ((((dy * cos) - (dx * sin))) / @as(f64, @floatFromInt(h))))) * @as(f64, @floatFromInt(self.textureHeight)))));
                        if (((((sx < @as(i32, 0)) or (sy < @as(i32, 0))) or (sx >= self.textureWidth)) or (sy >= self.textureHeight))) {
                            continue;
                        }
                        const sample: i32 = (Inheritance.at(self.texture, ((sy *% self.textureWidth) +% sx)) orelse return).*;
                        _ = (Inheritance.jx(self.blend(((py *% stride) +% px), @divTrunc((alpha *% (Inheritance.shifted(.unsigned, i32, sample, 24))), @as(i32, 255)), @divTrunc((red *% (((Inheritance.shifted(.unsigned, i32, sample, 16)) & @as(i32, 255)))), @as(i32, 255)), @divTrunc((green *% (((Inheritance.shifted(.unsigned, i32, sample, 8)) & @as(i32, 255)))), @as(i32, 255)), @divTrunc((blue *% ((sample & @as(i32, 255)))), @as(i32, 255)))) orelse return);
                        }
                    }
                    }
                }
            } else {
                const ox: i32 = (cx -% @divTrunc(w, @as(i32, 2)));
                const oy: i32 = (cy -% @divTrunc(h, @as(i32, 2)));
                {
                    var py: i32 = Inheritance.larger(i32, @as(i32, 0), oy);
                    while ((py < Inheritance.smaller(i32, rows, (oy +% h)))) : (py +%= 1) {
                    const jrcl_N76332 = JavaRc.enter(); defer JavaRc.leave(jrcl_N76332);
                    const sy: i32 = (Inheritance.quotient(i32, (((py -% oy)) *% self.textureHeight), h) orelse return);
                    {
                        var px: i32 = Inheritance.larger(i32, @as(i32, 0), ox);
                        while ((px < Inheritance.smaller(i32, stride, (ox +% w)))) : (px +%= 1) {
                        const jrcl_N76446 = JavaRc.enter(); defer JavaRc.leave(jrcl_N76446);
                        const sample: i32 = (Inheritance.at(self.texture, ((sy *% self.textureWidth) +% (Inheritance.quotient(i32, (((px -% ox)) *% self.textureWidth), w) orelse return))) orelse return).*;
                        _ = (Inheritance.jx(self.blend(((py *% stride) +% px), @divTrunc((alpha *% (Inheritance.shifted(.unsigned, i32, sample, 24))), @as(i32, 255)), @divTrunc((red *% (((Inheritance.shifted(.unsigned, i32, sample, 16)) & @as(i32, 255)))), @as(i32, 255)), @divTrunc((green *% (((Inheritance.shifted(.unsigned, i32, sample, 8)) & @as(i32, 255)))), @as(i32, 255)), @divTrunc((blue *% ((sample & @as(i32, 255)))), @as(i32, 255)))) orelse return);
                        }
                    }
                    }
                }
            }
            }
        }
        {
            var i: i32 = 0;
            while ((i < length)) : (i +%= 1) {
            const pixel: i32 = (Inheritance.at(self.pixels, i) orelse return).*;
            const alpha: i32 = Inheritance.shifted(.unsigned, i32, pixel, 24);
            if (((alpha > @as(i32, 0)) and (alpha < @as(i32, 255)))) {
                (Inheritance.at(JavaRc.rd(self.pixels), i) orelse return).* = (((((alpha << 24)) | ((((Inheritance.quotient(i32, ((((Inheritance.shifted(.unsigned, i32, pixel, 16)) & @as(i32, 255))) *% @as(i32, 255)), alpha) orelse return)) << 16))) | ((((Inheritance.quotient(i32, ((((Inheritance.shifted(.unsigned, i32, pixel, 8)) & @as(i32, 255))) *% @as(i32, 255)), alpha) orelse return)) << 8))) | ((Inheritance.quotient(i32, (((pixel & @as(i32, 255))) *% @as(i32, 255)), alpha) orelse return)));
            }
            }
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), 0, stride, (x +% left), (y +% top), stride, rows, true });
    }
    pub const Particle = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.Particle";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        x: f64 = 0.0,
        y: f64 = 0.0,
        vx: f64 = 0.0,
        vy: f64 = 0.0,
        age: f64 = 0.0,
        life: f64 = 0.0,
        spin: f64 = 0.0,
        bearing: f64 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
            
    }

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
        this.initFields();
    }
    };
};

