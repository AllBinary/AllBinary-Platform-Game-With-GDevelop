// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const IdentityHashMap = @import("java/util/IdentityHashMap.zig").IdentityHashMap;
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const Long = @import("java/lang/Long.zig").Long;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Integrates one flock per object collection. All steering uses the same pre-step positions. 
pub const GDFlock = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDFlock";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    flock: ?*WeakHashMap = null,
    stepped: ?*IdentityHashMap = null,
    birds: []?*Bird = &.{},

    fn initFields(this: *Self) void {
        JavaRc.store(&this.flock, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.stepped, (Inheritance.jx(IdentityHashMap.create()) orelse return));
        JavaRc.store(&this.birds, array_N65869: { const array_N65869_array = Inheritance.allocateArray(?*Bird, @intCast(0)) catch unreachable; @memset(array_N65869_array, null); break :array_N65869 array_N65869_array; });
    }

    pub fn create() *Self {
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
    

    pub fn bird(self: *Self, layer: ?*GDGameLayer) ?*Bird {
        const JReturn_5 = ?*Bird;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.flock) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_5))) {
            const bird_: ?*Bird = (Inheritance.jx(Bird.create()) orelse return Inheritance.none(JReturn_5));
            _ = value_N70321: { const value_N70321_jo = bird_; const value_N70321_jv = @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_5)))); Inheritance.fieldPointer((value_N70321_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "x").* = value_N70321_jv; break :value_N70321 {}; };
            _ = value_N70377: { const value_N70377_jo = bird_; const value_N70377_jv = @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_5)))); Inheritance.fieldPointer((value_N70377_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "y").* = value_N70377_jv; break :value_N70377 {}; };
            _ = Inheritance.cast(?*Bird, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flock) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "put", .{ layer, bird_ })) orelse return Inheritance.none(JReturn_5)));
        }
        return Inheritance.upcast(?*Bird, Inheritance.cast(?*Bird, Inheritance.call((JavaRc.rd(self.flock) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "get", .{ layer })));
    }
    

    pub fn set(self: *Self, layer: ?*GDGameLayer, key: ?*String, value: f64) void {
        const bird_: ?*Bird = Inheritance.upcast(?*Bird, (Inheritance.jx(self.bird(layer)) orelse return));
        (bird_ orelse { Inheritance.raiseNull(); return; }).changed = ((bird_ orelse { Inheritance.raiseNull(); return; }).changed | (Inheritance.jx(GDFlock.settingMask(key)) orelse return));
        _ = GDFlock.apply(bird_, key, value);
    }
    

    pub fn settingMask(key: ?*String) i32 {
        {
            const jselector_8 = key;
            const jcase_8: usize = if (Object.equals(Object.of(jselector_8), String.literal("MaxSpeed"))) 0 else if (Object.equals(Object.of(jselector_8), String.literal("MaxAcceleration"))) 1 else if (Object.equals(Object.of(jselector_8), String.literal("AlignmentWeight"))) 2 else if (Object.equals(Object.of(jselector_8), String.literal("SeparationWeight"))) 3 else if (Object.equals(Object.of(jselector_8), String.literal("CohesionWeight"))) 4 else if (Object.equals(Object.of(jselector_8), String.literal("AlignmentRadius"))) 5 else if (Object.equals(Object.of(jselector_8), String.literal("SeparationRadius"))) 6 else if (Object.equals(Object.of(jselector_8), String.literal("CohesionRadius"))) 7 else 8;
            if (jcase_8 == 0) {
                return 1;
            }
            if (jcase_8 == 1) {
                return 2;
            }
            if (jcase_8 == 2) {
                return 4;
            }
            if (jcase_8 == 3) {
                return 8;
            }
            if (jcase_8 == 4) {
                return 16;
            }
            if (jcase_8 == 5) {
                return 32;
            }
            if (jcase_8 == 6) {
                return 64;
            }
            if (jcase_8 == 7) {
                return 128;
            }
            if (jcase_8 == 8) {
                return 0;
            }
            unreachable;
        }
    }
    

    pub fn needsConfiguration(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_9 = bool;
        return !((Inheritance.jx(self.bird(layer)) orelse return Inheritance.none(JReturn_9)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).configured;
    }
    

    pub fn initial(self: *Self, layer: ?*GDGameLayer, key: ?*String, value: f64) void {
        const bird_: ?*Bird = Inheritance.upcast(?*Bird, (Inheritance.jx(self.bird(layer)) orelse return));
        if (((((bird_ orelse { Inheritance.raiseNull(); return; }).changed & (Inheritance.jx(GDFlock.settingMask(key)) orelse return))) == @as(i32, 0))) {
            _ = (Inheritance.jx(GDFlock.apply(bird_, key, value)) orelse return);
        }
    }
    

    pub fn apply(bird_: ?*Bird, key: ?*String, value: f64) void {
        {
            const jselector_12 = key;
            const jcase_12: usize = if (Object.equals(Object.of(jselector_12), String.literal("MaxSpeed"))) 0 else if (Object.equals(Object.of(jselector_12), String.literal("MaxAcceleration"))) 1 else if (Object.equals(Object.of(jselector_12), String.literal("AlignmentWeight"))) 2 else if (Object.equals(Object.of(jselector_12), String.literal("SeparationWeight"))) 3 else if (Object.equals(Object.of(jselector_12), String.literal("CohesionWeight"))) 4 else if (Object.equals(Object.of(jselector_12), String.literal("AlignmentRadius"))) 5 else if (Object.equals(Object.of(jselector_12), String.literal("SeparationRadius"))) 6 else if (Object.equals(Object.of(jselector_12), String.literal("CohesionRadius"))) 7 else 8;
            if (jcase_12 == 0) {
                _ = value_N71676: { const value_N71676_jo = bird_; const value_N71676_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N71676_jo orelse { Inheritance.raiseNull(); return; }), "speed").* = value_N71676_jv; break :value_N71676 {}; };
                
            }
            if (jcase_12 == 1) {
                _ = value_N71772: { const value_N71772_jo = bird_; const value_N71772_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N71772_jo orelse { Inheritance.raiseNull(); return; }), "acceleration").* = value_N71772_jv; break :value_N71772 {}; };
                
            }
            if (jcase_12 == 2) {
                (bird_ orelse { Inheritance.raiseNull(); return; }).alignment = value;
                
            }
            if (jcase_12 == 3) {
                (bird_ orelse { Inheritance.raiseNull(); return; }).separation = value;
                
            }
            if (jcase_12 == 4) {
                (bird_ orelse { Inheritance.raiseNull(); return; }).cohesion = value;
                
            }
            if (jcase_12 == 5) {
                _ = value_N72063: { const value_N72063_jo = bird_; const value_N72063_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N72063_jo orelse { Inheritance.raiseNull(); return; }), "alignmentRadius").* = value_N72063_jv; break :value_N72063 {}; };
                
            }
            if (jcase_12 == 6) {
                _ = value_N72159: { const value_N72159_jo = bird_; const value_N72159_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N72159_jo orelse { Inheritance.raiseNull(); return; }), "separationRadius").* = value_N72159_jv; break :value_N72159 {}; };
                
            }
            if (jcase_12 == 7) {
                _ = value_N72255: { const value_N72255_jo = bird_; const value_N72255_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N72255_jo orelse { Inheritance.raiseNull(); return; }), "cohesionRadius").* = value_N72255_jv; break :value_N72255 {}; };
                
            }
        }
    }
    

    pub fn seek(self: *Self, layer: ?*GDGameLayer, target: ?*GDGameLayer, weight: f64) void {
        _ = self.seek4(layer, @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return))), @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return))), weight);
    }
    

    pub fn seek4(self: *Self, layer: ?*GDGameLayer, x: f64, y: f64, weight: f64) void {
        _ = jcall_N72657: { const jcall_N72657_jo = (Inheritance.jx(self.bird(layer)) orelse return); const jcall_N72657_ja = .{ (x - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return)))), (y - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return)))), weight }; break :jcall_N72657 (jcall_N72657_jo orelse { Inheritance.raiseNull(); return; }).point(jcall_N72657_ja[0], jcall_N72657_ja[1], jcall_N72657_ja[2]); };
    }
    

    pub fn avoid(self: *Self, layer: ?*GDGameLayer, x: f64, y: f64, radius: f64, weight: f64) void {
        const bird_: ?*Bird = Inheritance.upcast(?*Bird, (Inheritance.jx(self.bird(layer)) orelse return));
        const speed: f64 = Inheritance.callStatic(Math, "hypot", .{ (bird_ orelse { Inheritance.raiseNull(); return; }).vx, (bird_ orelse { Inheritance.raiseNull(); return; }).vy });
        if (((speed == @as(f64, @floatFromInt(@as(i32, 0)))) or (radius <= @as(f64, @floatFromInt(@as(i32, 0)))))) {
            return;
        }
        const dx: f64 = (x - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return))));
        const dy: f64 = (y - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return))));
        const distance: f64 = (((((bird_ orelse { Inheritance.raiseNull(); return; }).vy * dx) - ((bird_ orelse { Inheritance.raiseNull(); return; }).vx * dy))) / speed);
        if (((distance > @as(f64, @floatFromInt(@as(i32, 0)))) and (distance < radius))) {
            _ = (Inheritance.jx((bird_ orelse { Inheritance.raiseNull(); return; }).point((-dy), dx, weight)) orelse return);
        } else if (((distance < @as(f64, @floatFromInt(@as(i32, 0)))) and (distance > (-radius)))) {
            _ = (Inheritance.jx((bird_ orelse { Inheritance.raiseNull(); return; }).point(dy, (-dx), weight)) orelse return);
        }
    }
    

    // throws Exception
    pub fn step(self: *Self, layers: ?*BasicArrayList, frame: i64, elapsed: i64, rotate: bool) void {
        if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.stepped) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layers })) orelse return) and ((Inheritance.unboxed(i64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stepped) orelse { Inheritance.raiseNull(); return; }), "get", .{ layers })) orelse return)) orelse return) == frame))) {
            return;
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stepped) orelse { Inheritance.raiseNull(); return; }), "put", .{ layers, Inheritance.box(@as(i64, frame)) })) orelse return);
        const size: i32 = (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return);
        if (((Inheritance.arrayLength(self.birds) orelse return) < size)) {
            JavaRc.store(&self.birds, Inheritance.upcast(@TypeOf(self.birds), array_N74212: { const array_N74212_array = Inheritance.allocateArray(?*Bird, (Inheritance.arraySize(size) orelse return)) catch unreachable; @memset(array_N74212_array, null); break :array_N74212 array_N74212_array; }));
        }
        {
            var i: i32 = 0;
            while ((i < size)) : (i +%= 1) {
            const jrcl_N74249 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74249);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            const bird_: ?*Bird = Inheritance.upcast(?*Bird, (Inheritance.jx(self.bird(layer)) orelse return));
            if ((@as(i64, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)) != Inheritance.rounded(i64, (bird_ orelse { Inheritance.raiseNull(); return; }).x))) {
                _ = value_N74504: { const value_N74504_jo = bird_; const value_N74504_jv = @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return))); Inheritance.fieldPointer((value_N74504_jo orelse { Inheritance.raiseNull(); return; }), "x").* = value_N74504_jv; break :value_N74504 {}; };
            }
            if ((@as(i64, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)) != Inheritance.rounded(i64, (bird_ orelse { Inheritance.raiseNull(); return; }).y))) {
                _ = value_N74646: { const value_N74646_jo = bird_; const value_N74646_jv = @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return))); Inheritance.fieldPointer((value_N74646_jo orelse { Inheritance.raiseNull(); return; }), "y").* = value_N74646_jv; break :value_N74646 {}; };
            }
            (bird_ orelse { Inheritance.raiseNull(); return; }).rotate = rotate;
            (bird_ orelse { Inheritance.raiseNull(); return; }).configured = true;
            JavaRc.store(&(Inheritance.at(JavaRc.rd(self.birds), i) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(self.birds), i) orelse return).*), bird_));
            }
        }
        {
            var i: i32 = 0;
            while ((i < size)) : (i +%= 1) {
            const jrcl_N74915 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74915);
            _ = (Inheritance.jx((JavaRc.rd((Inheritance.at(self.birds, i) orelse return).*) orelse { Inheritance.raiseNull(); return; }).steer(JavaRc.rd(self.birds), size)) orelse return);
            }
        }
        const seconds: f64 = (@as(f64, @floatFromInt(Inheritance.larger(i64, @as(i64, 0), elapsed))) * @as(f64, 0.001));
        {
            var i: i32 = 0;
            while ((i < size)) : (i +%= 1) {
            const jrcl_N75170 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75170);
            _ = (Inheritance.jx(jcall_N75182: { const jcall_N75182_jo = JavaRc.rd((Inheritance.at(self.birds, i) orelse return).*); const jcall_N75182_ja = .{ (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return), seconds }; break :jcall_N75182 (jcall_N75182_jo orelse { Inheritance.raiseNull(); return; }).move(jcall_N75182_ja[0], jcall_N75182_ja[1]); }) orelse return);
            }
        }
    }
    

    pub fn remove(self: *Self, layer: ?*GDGameLayer) void {
        _ = Inheritance.cast(?*Bird, Inheritance.call((JavaRc.rd(self.flock) orelse { Inheritance.raiseNull(); return; }), "remove", .{ layer }));
    }
    

    pub fn clear(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flock) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stepped) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        JavaRc.store(&self.birds, Inheritance.upcast(@TypeOf(self.birds), array_N75684: { const array_N75684_array = Inheritance.allocateArray(?*Bird, @intCast(0)) catch unreachable; @memset(array_N75684_array, null); break :array_N75684 array_N75684_array; }));
    }
    pub const Bird = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Bird";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        x: f64 = 0.0,
        y: f64 = 0.0,
        vx: f64 = 0.0,
        vy: f64 = 0.0,
        ax: f64 = 0.0,
        ay: f64 = 0.0,
        requestX: f64 = 0.0,
        requestY: f64 = 0.0,
        speed: f64 = 0.0,
        acceleration: f64 = 0.0,
        cohesion: f64 = 0.0,
        separation: f64 = 0.0,
        alignment: f64 = 0.0,
        cohesionRadius: f64 = 0.0,
        separationRadius: f64 = 0.0,
        alignmentRadius: f64 = 0.0,
        rotate: bool = false,
        configured: bool = false,
        changed: i32 = 0,

    fn initFields(this: *Self1) void {
            
            
            
            
            
            
            
            
            this.speed = @as(f64, @floatFromInt(@as(i32, 360)));
            this.acceleration = @as(f64, @floatFromInt(@as(i32, 360)));
            this.cohesion = @as(f64, @floatFromInt(@as(i32, 1)));
            this.separation = @as(f64, @floatFromInt(@as(i32, 10)));
            this.alignment = @as(f64, @floatFromInt(@as(i32, 1)));
            this.cohesionRadius = @as(f64, @floatFromInt(@as(i32, 64)));
            this.separationRadius = @as(f64, @floatFromInt(@as(i32, 32)));
            this.alignmentRadius = @as(f64, @floatFromInt(@as(i32, 48)));
            this.rotate = true;
            
            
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
        

        pub fn point(self: *Self1, dx: f64, dy: f64, weight: f64) void {
            const length: f64 = Inheritance.callStatic(Math, "hypot", .{ dx, dy });
            if ((length > @as(f64, @floatFromInt(@as(i32, 0))))) {
                self.requestX = (self.requestX + ((weight * dx) / length));
                self.requestY = (self.requestY + ((weight * dy) / length));
            }
        }
        

        pub fn steer(self: *Self1, neighbors: []?*Bird, size: i32) void {
            var separateX: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
            var separateY: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
            var alignX: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
            var alignY: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
            var gatherX: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
            var gatherY: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
            const close: f64 = (self.separationRadius * self.separationRadius);
            const parallel: f64 = (self.alignmentRadius * self.alignmentRadius);
            const gather: f64 = (self.cohesionRadius * self.cohesionRadius);
            {
                var i: i32 = 0;
                while ((i < size)) : (i +%= 1) {
                const jrcl_N67093 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67093);
                const other: ?*Bird = Inheritance.upcast(?*Bird, JavaRc.rd((Inheritance.at(neighbors, i) orelse return).*));
                if (Object.same(other, self)) {
                    continue;
                }
                const dx: f64 = ((other orelse { Inheritance.raiseNull(); return; }).x - self.x);
                const dy: f64 = ((other orelse { Inheritance.raiseNull(); return; }).y - self.y);
                const distance: f64 = ((dx * dx) + (dy * dy));
                if (((distance < close) and (distance > @as(f64, @floatFromInt(@as(i32, 0)))))) {
                    separateX = (separateX - (dx / distance));
                    separateY = (separateY - (dy / distance));
                }
                if ((distance < parallel)) {
                    alignX = (alignX + (other orelse { Inheritance.raiseNull(); return; }).vx);
                    alignY = (alignY + (other orelse { Inheritance.raiseNull(); return; }).vy);
                }
                if ((distance < gather)) {
                    gatherX = (gatherX + dx);
                    gatherY = (gatherY + dy);
                }
                }
            }
            _ = (Inheritance.jx(Inheritance.call(self, "point", .{ separateX, separateY, self.separation })) orelse return);
            _ = (Inheritance.jx(Inheritance.call(self, "point", .{ alignX, alignY, self.alignment })) orelse return);
            _ = (Inheritance.jx(Inheritance.call(self, "point", .{ gatherX, gatherY, self.cohesion })) orelse return);
            const desired: f64 = Inheritance.callStatic(Math, "hypot", .{ self.requestX, self.requestY });
            const factor: f64 = (if ((desired > @as(f64, @floatFromInt(@as(i32, 0))))) (self.speed / desired) else @as(f64, @floatFromInt(@as(i32, 0))));
            self.ax = ((self.requestX * factor) - self.vx);
            self.ay = ((self.requestY * factor) - self.vy);
            const length: f64 = Inheritance.callStatic(Math, "hypot", .{ self.ax, self.ay });
            if ((length > self.acceleration)) {
                self.ax = (self.ax * (self.acceleration / length));
                self.ay = (self.ay * (self.acceleration / length));
            }
            self.requestX = @as(f64, @floatFromInt(@as(i32, 0)));
            self.requestY = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        

        // throws Exception
        pub fn move(self: *Self1, layer: ?*GDGameLayer, seconds: f64) void {
            const oldX: f64 = self.vx;
            const oldY: f64 = self.vy;
            self.vx = (self.vx + (self.ax * seconds));
            self.vy = (self.vy + (self.ay * seconds));
            const length: f64 = Inheritance.callStatic(Math, "hypot", .{ self.vx, self.vy });
            if ((length > self.speed)) {
                self.vx = (self.vx * (self.speed / length));
                self.vy = (self.vy * (self.speed / length));
            }
            self.x = (self.x + ((((oldX + self.vx)) * seconds) * @as(f64, 0.5)));
            self.y = (self.y + ((((oldY + self.vy)) * seconds) * @as(f64, 0.5)));
            const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
            _ = (Inheritance.jx(jcall_N69526: { const jcall_N69526_jo = anyType; const jcall_N69526_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, self.x)) }; break :jcall_N69526 Inheritance.call((jcall_N69526_jo orelse { Inheritance.raiseNull(); return; }), "setX", jcall_N69526_ja); }) orelse return);
            _ = (Inheritance.jx(jcall_N69605: { const jcall_N69605_jo = anyType; const jcall_N69605_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, self.y)) }; break :jcall_N69605 Inheritance.call((jcall_N69605_jo orelse { Inheritance.raiseNull(); return; }), "setY", jcall_N69605_ja); }) orelse return);
            if ((self.rotate and (length > @as(f64, @floatFromInt(@as(i32, 0)))))) {
                const heading: i16 = Inheritance.number(i16, Inheritance.callStatic(Math, "floorMod", .{ Inheritance.number(i32, Inheritance.rounded(i64, std.math.radiansToDegrees(std.math.atan2(self.vy, self.vx)))), 360 }));
                if (((Inheritance.arrayLength(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "worldImage").*) orelse return) > @as(i32, 0))) {
                    _ = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).setAngle(heading)) orelse return);
                } else {
                    _ = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).setAngle2(heading, layer)) orelse return);
                }
            }
            _ = (layer orelse { Inheritance.raiseNull(); return; }).updatePosition();
        }
    };
};

