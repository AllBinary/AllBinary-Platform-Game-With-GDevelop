// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Random = @import("java/util/Random.zig").Random;
const Math = @import("java/lang/Math.zig").Math;

// Scene-local 2D simplex noise for procedural terrain expressions. 
pub const GDNoise2D = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDNoise2D";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    permutation: []i32 = &.{},
    seed_Field: i32 = 0,
    pub var SKEW: f64 = 0.0;
    pub var UNSKEW: f64 = 0.0;
    pub var X: []i32 = &.{};
    pub var Y: []i32 = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&SKEW, (((@sqrt(@as(f64, @floatFromInt(@as(i32, 3)))) - @as(f64, @floatFromInt(@as(i32, 1))))) / @as(f64, @floatFromInt(@as(i32, 2)))));
        JavaRc.store(&UNSKEW, (((@as(f64, @floatFromInt(@as(i32, 3))) - @sqrt(@as(f64, @floatFromInt(@as(i32, 3)))))) / @as(f64, @floatFromInt(@as(i32, 6)))));
        JavaRc.store(&X, Inheritance.arrayDupe(i32, &[_]i32{ 1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0 }));
        JavaRc.store(&Y, Inheritance.arrayDupe(i32, &[_]i32{ 1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1 }));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDNoise2D");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDNoise2D");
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
        JavaRc.store(&this.permutation, array_N66117: { const array_N66117_array = Inheritance.allocateArray(i32, @intCast(256)) catch unreachable; @memset(array_N66117_array, 0); break :array_N66117 array_N66117_array; });
        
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
        _ = this.setSeed(0);
    }
    

    pub fn seed(self: *Self) i32 {
        return self.seed_Field;
    }
    

    pub fn setSeed(self: *Self, seed_: i32) void {
        self.seed_Field = seed_;
        const random: ?*Random = (Inheritance.jx(Inheritance.callStatic(Random, "create1", .{ seed_ })) orelse return);
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength(self.permutation) orelse return))) : (i +%= 1) {
            const jrcl_N66399 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66399);
            const j: i32 = (Inheritance.jx(random.?.nextIntBound((i +% @as(i32, 1)))) orelse return);
            (Inheritance.at(JavaRc.rd(self.permutation), i) orelse return).* = (Inheritance.at(self.permutation, j) orelse return).*;
            (Inheritance.at(JavaRc.rd(self.permutation), j) orelse return).* = i;
            }
        }
    }
    

    pub fn contribution(self: *Self, i: i32, j: i32, x: f64, y: f64) f64 {
        const JReturn_5 = f64;
        const weight: f64 = ((@as(f64, 0.5) - (x * x)) - (y * y));
        if ((weight <= @as(f64, @floatFromInt(@as(i32, 0))))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const gradient: i32 = (Inheritance.remainder(i32, (Inheritance.at(self.permutation, (((i +% (Inheritance.at(self.permutation, (j & @as(i32, 255))) orelse return Inheritance.none(JReturn_5)).*)) & @as(i32, 255))) orelse return Inheritance.none(JReturn_5)).*, (Inheritance.arrayLength(GDNoise2D.X) orelse return Inheritance.none(JReturn_5))) orelse return Inheritance.none(JReturn_5));
        const square: f64 = (weight * weight);
        return ((square * square) * (((x * @as(f64, @floatFromInt((Inheritance.at(GDNoise2D.X, gradient) orelse return Inheritance.none(JReturn_5)).*))) + (y * @as(f64, @floatFromInt((Inheritance.at(GDNoise2D.Y, gradient) orelse return Inheritance.none(JReturn_5)).*))))));
    }
    

    pub fn value(self: *Self, x: f64, y: f64) f64 {
        const JReturn_6 = f64;
        const skew: f64 = (((x + y)) * GDNoise2D.SKEW);
        const i: i32 = Inheritance.toInteger(i32, @floor((x + skew)));
        const j: i32 = Inheritance.toInteger(i32, @floor((y + skew)));
        const unskew: f64 = (@as(f64, @floatFromInt(((i +% j)))) * GDNoise2D.UNSKEW);
        const a: f64 = ((x - @as(f64, @floatFromInt(i))) + unskew);
        const b: f64 = ((y - @as(f64, @floatFromInt(j))) + unskew);
        const stepX: i32 = (if ((a > b)) @as(i32, 1) else @as(i32, 0));
        const stepY: i32 = (@as(i32, 1) -% stepX);
        const far: f64 = ((@as(f64, @floatFromInt(@as(i32, 2))) * GDNoise2D.UNSKEW) - @as(f64, @floatFromInt(@as(i32, 1))));
        const total: f64 = (((Inheritance.jx(self.contribution(i, j, a, b)) orelse return Inheritance.none(JReturn_6)) + (Inheritance.jx(self.contribution((i +% stepX), (j +% stepY), ((a - @as(f64, @floatFromInt(stepX))) + GDNoise2D.UNSKEW), ((b - @as(f64, @floatFromInt(stepY))) + GDNoise2D.UNSKEW))) orelse return Inheritance.none(JReturn_6))) + (Inheritance.jx(self.contribution((i +% @as(i32, 1)), (j +% @as(i32, 1)), (a + far), (b + far))) orelse return Inheritance.none(JReturn_6)));
        return Inheritance.larger(f64, -1.0, Inheritance.smaller(f64, @as(f64, 1.0), (@as(f64, @floatFromInt(@as(i32, 70))) * total)));
    }
};

