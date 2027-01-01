// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Arrays = @import("java/util/Arrays.zig").Arrays;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const Double = @import("java/lang/Double.zig").Double;
const Math = @import("java/lang/Math.zig").Math;

// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
pub const GDMarchingField = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDMarchingField";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    cellWidth_Field: f64 = 0.0,
    cellHeight_Field: f64 = 0.0,
    threshold_Field: f64 = 0.0,
    outside: bool = false,
    interpolated: bool = false,
    territoryBorder: f64 = 0.0,
    values: [][]f64 = &.{},
    width_Field: i32 = 0,
    height_Field: i32 = 0,
    runs: []i32 = &.{},
    bounds: []i32 = &.{},
    dirty: bool = false,
    hitboxesDirty: bool = false,
    pixels: []i32 = &.{},
    fill: i32 = 0,
    firstRow: i32 = 0,
    lastRow: i32 = 0,
    floodQueue: []i32 = &.{},
    pub var EMPTY: ?*GDMarchingField = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDMarchingField.create4(0, 0, 1, 1)) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDMarchingField");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDMarchingField");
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
        
        
        this.threshold_Field = @as(f64, @floatFromInt(@as(i32, 1)));
        
        
        this.territoryBorder = @as(f64, @floatFromInt(@as(i32, 19)));
        
        
        
        JavaRc.store(&this.runs, array_N65994: { const array_N65994_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65994_array, 0); break :array_N65994 array_N65994_array; });
        JavaRc.store(&this.bounds, array_N66048: { const array_N66048_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66048_array, 0); break :array_N66048 array_N66048_array; });
        
        
        JavaRc.store(&this.pixels, array_N66154: { const array_N66154_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66154_array, 0); break :array_N66154 array_N66154_array; });
        
        
        
        JavaRc.store(&this.floodQueue, array_N71559: { const array_N71559_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N71559_array, 0); break :array_N71559 array_N71559_array; });
    }
    

    pub fn setFill(self: *Self, red: i32, green: i32, blue: i32, alpha: i32) void {
        self.fill = (((((alpha << 24)) | ((red << 16))) | ((green << 8))) | blue);
        JavaRc.store(&self.pixels, Inheritance.upcast(@TypeOf(self.pixels), array_N66450: { const array_N66450_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((self.width_Field *% self.height_Field)) orelse return)) catch unreachable; @memset(array_N66450_array, 0); break :array_N66450 array_N66450_array; }));
        self.dirty = true;
    }
    

    pub fn fillOpacity(self: *Self) i32 {
        return Inheritance.shifted(.unsigned, i32, self.fill, 24);
    }
    

    pub fn setFillColor(self: *Self, color: i32) void {
        const next: i32 = (((self.fill & @as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))))) | ((color & @as(i32, 0xffffff))));
        if (((self.fill != next) and !Object.same(self, JavaRc.rd(GDMarchingField.EMPTY)))) {
            self.fill = next;
            self.dirty = true;
        }
    }
    

    pub fn setFillOpacity(self: *Self, opacity: i32) void {
        const next: i32 = (((self.fill & @as(i32, 0xffffff))) | ((Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, @as(i32, 255), opacity)) << 24)));
        if (((self.fill != next) and !Object.same(self, JavaRc.rd(GDMarchingField.EMPTY)))) {
            self.fill = next;
            self.dirty = true;
        }
    }
    

    pub fn threshold(self: *Self) f64 {
        return self.threshold_Field;
    }
    

    pub fn cellWidth(self: *Self) f64 {
        return self.cellWidth_Field;
    }
    

    pub fn cellHeight(self: *Self) f64 {
        return self.cellHeight_Field;
    }
    

    pub fn fillOutside(self: *Self) bool {
        return self.outside;
    }
    

    pub fn setInterpolated(self: *Self, value: bool) void {
        self.interpolated = value;
    }
    

    pub fn setThreshold(self: *Self, threshold_: f64) void {
        if ((!Object.same(self, JavaRc.rd(GDMarchingField.EMPTY)) and (self.threshold_Field != threshold_))) {
            self.threshold_Field = threshold_;
            self.dirty = true;
            self.hitboxesDirty = true;
        }
    }
    

    pub fn setFillOutside(self: *Self, value: bool) void {
        if ((!Object.same(self, JavaRc.rd(GDMarchingField.EMPTY)) and (self.outside != value))) {
            self.outside = value;
            self.dirty = true;
        }
    }
    

    pub fn setCellSize(self: *Self, width_: f64, height_: f64) void {
        if (((((Object.same(self, JavaRc.rd(GDMarchingField.EMPTY)) or (width_ < @as(f64, @floatFromInt(@as(i32, 1))))) or (height_ < @as(f64, @floatFromInt(@as(i32, 1))))) or (Inheritance.jx(std.math.isNan(width_)) orelse return)) or (Inheritance.jx(std.math.isNan(height_)) orelse return))) {
            return;
        }
        if (((width_ != self.cellWidth_Field) or (height_ != self.cellHeight_Field))) {
            self.cellWidth_Field = width_;
            self.cellHeight_Field = height_;
            if (self.interpolated) {
                _ = (Inheritance.jx(self.clear()) orelse return);
            }
            self.dirty = true;
            self.hitboxesDirty = true;
        }
    }
    

    pub fn valueAt(self: *Self, x: f64, y: f64) f64 {
        const JReturn_13 = f64;
        const column: i32 = Inheritance.toInteger(i32, @floor((x / self.cellWidth_Field)));
        const row: i32 = Inheritance.toInteger(i32, @floor((y / self.cellHeight_Field)));
        if (((((row < @as(i32, 0)) or (column < @as(i32, 0))) or (row >= (Inheritance.arrayLength(self.values) orelse return Inheritance.none(JReturn_13)))) or (column >= (Inheritance.arrayLength((Inheritance.at(JavaRc.rd(self.values), 0) orelse return Inheritance.none(JReturn_13)).*) orelse return Inheritance.none(JReturn_13))))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (!self.interpolated) {
            return (Inheritance.at((Inheritance.at(JavaRc.rd(self.values), row) orelse return Inheritance.none(JReturn_13)).*, column) orelse return Inheritance.none(JReturn_13)).*;
        }
        if ((((row +% @as(i32, 1)) >= (Inheritance.jx(self.rows()) orelse return Inheritance.none(JReturn_13))) or ((column +% @as(i32, 1)) >= (Inheritance.jx(self.columns()) orelse return Inheritance.none(JReturn_13))))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const gridX: f64 = (x / self.cellWidth_Field);
        const gridY: f64 = (y / self.cellHeight_Field);
        var weighted: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
        var total: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
        {
            var v: i32 = row;
            while ((v <= (row +% @as(i32, 1)))) : (v +%= 1) {
            {
                var u: i32 = column;
                while ((u <= (column +% @as(i32, 1)))) : (u +%= 1) {
                const distance: f64 = Inheritance.callStatic(Math, "hypot", .{ (@as(f64, @floatFromInt(u)) - gridX), (@as(f64, @floatFromInt(v)) - gridY) });
                if ((distance == @as(f64, @floatFromInt(@as(i32, 0))))) {
                    return (Inheritance.at((Inheritance.at(JavaRc.rd(self.values), v) orelse return Inheritance.none(JReturn_13)).*, u) orelse return Inheritance.none(JReturn_13)).*;
                }
                weighted = (weighted + ((Inheritance.at((Inheritance.at(JavaRc.rd(self.values), v) orelse return Inheritance.none(JReturn_13)).*, u) orelse return Inheritance.none(JReturn_13)).* / distance));
                total = (total + (@as(f64, @floatFromInt(@as(i32, 1))) / distance));
                }
            }
            }
        }
        return (weighted / total);
    }
    

    pub fn contains(self: *Self, x: f64, y: f64) bool {
        const JReturn_16 = bool;
        if ((self.interpolated and self.outside)) {
            return ((Inheritance.jx(self.valueAt(x, y)) orelse return Inheritance.none(JReturn_16)) < self.threshold_Field);
        }
        return ((Inheritance.jx(self.valueAt(x, y)) orelse return Inheritance.none(JReturn_16)) > self.threshold_Field);
    }
    

    pub fn initializeTerritory(self: *Self, border: f64) void {
        if (Object.same(self, JavaRc.rd(GDMarchingField.EMPTY))) {
            return;
        }
        self.territoryBorder = border;
        _ = (Inheritance.jx(self.clear()) orelse return);
        _ = (Inheritance.jx(self.stroke(@as(f64, @floatFromInt(@as(i32, 0))), @as(f64, @floatFromInt(@as(i32, 0))), @as(f64, @floatFromInt(self.width_Field)), @as(f64, @floatFromInt(@as(i32, 0))), border, 1.5, false)) orelse return);
        _ = (Inheritance.jx(self.stroke(@as(f64, @floatFromInt(self.width_Field)), @as(f64, @floatFromInt(@as(i32, 0))), @as(f64, @floatFromInt(self.width_Field)), @as(f64, @floatFromInt(self.height_Field)), border, 1.5, false)) orelse return);
        _ = (Inheritance.jx(self.stroke(@as(f64, @floatFromInt(self.width_Field)), @as(f64, @floatFromInt(self.height_Field)), @as(f64, @floatFromInt(@as(i32, 0))), @as(f64, @floatFromInt(self.height_Field)), border, 1.5, false)) orelse return);
        _ = (Inheritance.jx(self.stroke(@as(f64, @floatFromInt(@as(i32, 0))), @as(f64, @floatFromInt(self.height_Field)), @as(f64, @floatFromInt(@as(i32, 0))), @as(f64, @floatFromInt(@as(i32, 0))), border, 1.5, false)) orelse return);
        _ = (Inheritance.jx(self.draw()) orelse return);
        _ = self.updateHitboxes();
    }
    

    pub fn completion(self: *Self) i32 {
        const JReturn_18 = i32;
        const start: f64 = (self.territoryBorder * @as(f64, 1.5));
        const strideX: f64 = (((@as(f64, @floatFromInt(self.width_Field)) - (@as(f64, @floatFromInt(@as(i32, 2))) * start))) / @as(f64, @floatFromInt(@as(i32, 9))));
        const strideY: f64 = (((@as(f64, @floatFromInt(self.height_Field)) - (@as(f64, @floatFromInt(@as(i32, 2))) * start))) / @as(f64, @floatFromInt(@as(i32, 9))));
        var count: i32 = 0;
        {
            var y: i32 = 0;
            while ((y < @as(i32, 10))) : (y +%= 1) {
            const jrcl_N71182 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71182);
            {
                var x: i32 = 0;
                while ((x < @as(i32, 10))) : (x +%= 1) {
                const jrcl_N71191 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71191);
                if (((Inheritance.jx(self.valueAt((start + (@as(f64, @floatFromInt(x)) * strideX)), (start + (@as(f64, @floatFromInt(y)) * strideY)))) orelse return Inheritance.none(JReturn_18)) > @as(f64, @floatFromInt(@as(i32, 1))))) {
                    count +%= 1;
                }
                }
            }
            }
        }
        return count;
    }
    

    pub fn visit(self: *Self, x: i32, y: i32, threshold_: f64, fillValue: f64, erase: bool, count: i32) i32 {
        const JReturn_21 = i32;
        if (((((x < @as(i32, 0)) or (x >= (Inheritance.jx(self.columns()) orelse return Inheritance.none(JReturn_21)))) or (y < @as(i32, 0))) or (y >= (Inheritance.jx(self.rows()) orelse return Inheritance.none(JReturn_21))))) {
            return count;
        }
        const old: f64 = (Inheritance.at((Inheritance.at(JavaRc.rd(self.values), y) orelse return Inheritance.none(JReturn_21)).*, x) orelse return Inheritance.none(JReturn_21)).*;
        if (((old == fillValue) or ((if (erase) (old <= threshold_) else (old >= threshold_))))) {
            return count;
        }
        (Inheritance.at(JavaRc.rd((Inheritance.at(JavaRc.rd(self.values), y) orelse return Inheritance.none(JReturn_21)).*), x) orelse return Inheritance.none(JReturn_21)).* = fillValue;
        _ = value_N72066: { const value_N72066_ja = JavaRc.rd(self.floodQueue); const value_N72066_ji = count; const value_N72066_jv = ((y *% (Inheritance.jx(self.columns()) orelse return Inheritance.none(JReturn_21))) +% x); (Inheritance.at(value_N72066_ja, value_N72066_ji) orelse return Inheritance.none(JReturn_21)).* = value_N72066_jv; break :value_N72066 {}; };
        return (count +% @as(i32, 1));
    }
    

    pub fn flood(self: *Self, originX: f64, originY: f64, limit: f64, thickness: f64, cappingRatio: f64, erase: bool) void {
        if (Object.same(self, JavaRc.rd(GDMarchingField.EMPTY))) {
            return;
        }
        const columns_: i32 = (Inheritance.jx(self.columns()) orelse return);
        const rows_: i32 = (Inheritance.jx(self.rows()) orelse return);
        if (((Inheritance.arrayLength(self.floodQueue) orelse return) < (rows_ *% columns_))) {
            JavaRc.store(&self.floodQueue, Inheritance.upcast(@TypeOf(self.floodQueue), array_N72582: { const array_N72582_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((rows_ *% columns_)) orelse return)) catch unreachable; @memset(array_N72582_array, 0); break :array_N72582 array_N72582_array; }));
        }
        const radius: f64 = (thickness / self.cellWidth_Field);
        const fillValue: f64 = (if (erase) @as(f64, @floatFromInt(@as(i32, 0))) else Inheritance.larger(f64, limit, (((radius * radius) * @as(f64, @floatFromInt(@as(i32, 1024)))) * @as(f64, @floatFromInt(@as(i32, 1024))))));
        var count: i32 = (Inheritance.jx(self.visit(Inheritance.number(i32, Inheritance.rounded(i64, (originX / self.cellWidth_Field))), Inheritance.number(i32, Inheritance.rounded(i64, (originY / self.cellHeight_Field))), limit, fillValue, erase, 0)) orelse return);
        if ((count == @as(i32, 0))) {
            return;
        }
        {
            var i: i32 = 0;
            while ((i < count)) : (i +%= 1) {
            const jrcl_N73094 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73094);
            const x: i32 = (Inheritance.remainder(i32, (Inheritance.at(self.floodQueue, i) orelse return).*, columns_) orelse return);
            const y: i32 = (Inheritance.quotient(i32, (Inheritance.at(self.floodQueue, i) orelse return).*, columns_) orelse return);
            count = (Inheritance.jx(self.visit((x -% @as(i32, 1)), y, limit, fillValue, erase, count)) orelse return);
            count = (Inheritance.jx(self.visit((x +% @as(i32, 1)), y, limit, fillValue, erase, count)) orelse return);
            count = (Inheritance.jx(self.visit(x, (y -% @as(i32, 1)), limit, fillValue, erase, count)) orelse return);
            count = (Inheritance.jx(self.visit(x, (y +% @as(i32, 1)), limit, fillValue, erase, count)) orelse return);
            }
        }
        if (((cappingRatio > @as(f64, @floatFromInt(@as(i32, 0)))) and (thickness > @as(f64, @floatFromInt(@as(i32, 0)))))) {
            {
                var i: i32 = 0;
                while ((i < count)) : (i +%= 1) {
                const jrcl_N73882 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73882);
                const x: i32 = (Inheritance.remainder(i32, (Inheritance.at(self.floodQueue, i) orelse return).*, columns_) orelse return);
                const y: i32 = (Inheritance.quotient(i32, (Inheritance.at(self.floodQueue, i) orelse return).*, columns_) orelse return);
                if (((((((x > @as(i32, 0)) and ((Inheritance.at((Inheritance.at(JavaRc.rd(self.values), y) orelse return).*, (x -% @as(i32, 1))) orelse return).* != fillValue))) or ((((x +% @as(i32, 1)) < columns_) and ((Inheritance.at((Inheritance.at(JavaRc.rd(self.values), y) orelse return).*, (x +% @as(i32, 1))) orelse return).* != fillValue)))) or (((y > @as(i32, 0)) and ((Inheritance.at((Inheritance.at(JavaRc.rd(self.values), (y -% @as(i32, 1))) orelse return).*, x) orelse return).* != fillValue)))) or ((((y +% @as(i32, 1)) < rows_) and ((Inheritance.at((Inheritance.at(JavaRc.rd(self.values), (y +% @as(i32, 1))) orelse return).*, x) orelse return).* != fillValue))))) {
                    _ = (Inheritance.jx(self.stroke((@as(f64, @floatFromInt(x)) * self.cellWidth_Field), (@as(f64, @floatFromInt(y)) * self.cellHeight_Field), (@as(f64, @floatFromInt(x)) * self.cellWidth_Field), (@as(f64, @floatFromInt(y)) * self.cellHeight_Field), thickness, cappingRatio, erase)) orelse return);
                    (Inheritance.at(JavaRc.rd((Inheritance.at(JavaRc.rd(self.values), y) orelse return).*), x) orelse return).* = fillValue;
                }
                }
            }
        }
        self.dirty = true;
        self.hitboxesDirty = true;
    }
    

    pub fn width(self: *Self) i32 {
        return self.width_Field;
    }
    

    pub fn height(self: *Self) i32 {
        return self.height_Field;
    }
    

    pub fn columns(self: *Self) i32 {
        const JReturn_27 = i32;
        return (Inheritance.arrayLength((Inheritance.at(JavaRc.rd(self.values), 0) orelse return Inheritance.none(JReturn_27)).*) orelse return Inheritance.none(JReturn_27));
    }
    

    pub fn rows(self: *Self) i32 {
        const JReturn_28 = i32;
        return (Inheritance.arrayLength(self.values) orelse return Inheritance.none(JReturn_28));
    }
    

    pub fn setGridValue(self: *Self, column: i32, row: i32, value: f64) void {
        if (((((Object.same(self, JavaRc.rd(GDMarchingField.EMPTY)) or (column < @as(i32, 0))) or (row < @as(i32, 0))) or (column >= (Inheritance.jx(self.columns()) orelse return))) or (row >= (Inheritance.jx(self.rows()) orelse return)))) {
            return;
        }
        if (((Inheritance.at((Inheritance.at(JavaRc.rd(self.values), row) orelse return).*, column) orelse return).* != value)) {
            (Inheritance.at(JavaRc.rd((Inheritance.at(JavaRc.rd(self.values), row) orelse return).*), column) orelse return).* = value;
            self.dirty = true;
            self.hitboxesDirty = true;
        }
    }
    

    pub fn transform(self: *Self, coefficient: f64, offset: f64) void {
        if (Object.same(self, JavaRc.rd(GDMarchingField.EMPTY))) {
            return;
        }
        for ((Inheritance.notNull(JavaRc.rd(self.values)) orelse return)) |row| {
            _ = JavaRc.rd(row);
            {
                var x: i32 = 0;
                while ((x < (Inheritance.arrayLength(row) orelse return))) : (x +%= 1) {
                (Inheritance.at(row, x) orelse return).* = (if ((coefficient == @as(f64, @floatFromInt(@as(i32, 0))))) offset else ((coefficient * (Inheritance.at(row, x) orelse return).*) + offset));
                }
            }
        }
        self.dirty = true;
        self.hitboxesDirty = true;
    }
    

    pub fn clamp(self: *Self, minimum: f64, maximum: f64) void {
        if (Object.same(self, JavaRc.rd(GDMarchingField.EMPTY))) {
            return;
        }
        for ((Inheritance.notNull(JavaRc.rd(self.values)) orelse return)) |row| {
            _ = JavaRc.rd(row);
            {
                var x: i32 = 0;
                while ((x < (Inheritance.arrayLength(row) orelse return))) : (x +%= 1) {
                _ = value_N76409: { const value_N76409_ja = row; const value_N76409_ji = x; const value_N76409_jv = Inheritance.larger(f64, minimum, Inheritance.smaller(f64, maximum, (Inheritance.at(row, x) orelse return).*)); (Inheritance.at(value_N76409_ja, value_N76409_ji) orelse return).* = value_N76409_jv; break :value_N76409 {}; };
                }
            }
        }
        self.dirty = true;
        self.hitboxesDirty = true;
    }
    

    pub fn combine(old: f64, value: f64, operation: ?*String) f64 {
        if (Self.jclinit()) return Inheritance.none(f64);
        {
            const jselector_37 = operation;
            const jcase_37: usize = if (Object.equals(Object.of(jselector_37), String.literal("Addition"))) 0 else if (Object.equals(Object.of(jselector_37), String.literal("Subtraction"))) 1 else if (Object.equals(Object.of(jselector_37), String.literal("Multiplication"))) 2 else if (Object.equals(Object.of(jselector_37), String.literal("Minimum"))) 3 else 4;
            if (jcase_37 == 0) {
                return (old + value);
            }
            if (jcase_37 == 1) {
                return (old - value);
            }
            if (jcase_37 == 2) {
                return (old * value);
            }
            if (jcase_37 == 3) {
                return Inheritance.smaller(f64, old, value);
            }
            if (jcase_37 == 4) {
                return Inheritance.larger(f64, old, value);
            }
            unreachable;
        }
    }
    

    pub fn hill(self: *Self, centerX: f64, centerY: f64, height_: f64, radius: f64, opacity: f64, cappingRatio: f64, operation: ?*String) void {
        if ((Object.same(self, JavaRc.rd(GDMarchingField.EMPTY)) or (radius <= @as(f64, @floatFromInt(@as(i32, 0)))))) {
            return;
        }
        const peak: f64 = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), height_);
        const scale: f64 = (((@log(peak) * self.cellWidth_Field) * self.cellWidth_Field) / ((radius * radius)));
        const reach: f64 = (radius * cappingRatio);
        const firstX: i32 = Inheritance.larger(i32, @as(i32, 0), Inheritance.toInteger(i32, @floor((((centerX - reach)) / self.cellWidth_Field))));
        const lastX: i32 = Inheritance.smaller(i32, ((Inheritance.jx(self.columns()) orelse return) -% @as(i32, 1)), Inheritance.toInteger(i32, @ceil((((centerX + reach)) / self.cellWidth_Field))));
        const firstY: i32 = Inheritance.larger(i32, @as(i32, 0), Inheritance.toInteger(i32, @floor((((centerY - reach)) / self.cellHeight_Field))));
        const lastY: i32 = Inheritance.smaller(i32, ((Inheritance.jx(self.rows()) orelse return) -% @as(i32, 1)), Inheritance.toInteger(i32, @ceil((((centerY + reach)) / self.cellHeight_Field))));
        {
            var y: i32 = firstY;
            while ((y <= lastY)) : (y +%= 1) {
            const jrcl_N78221 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78221);
            const dy: f64 = (@as(f64, @floatFromInt(y)) - (centerY / self.cellHeight_Field));
            {
                var x: i32 = firstX;
                while ((x <= lastX)) : (x +%= 1) {
                const jrcl_N78312 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78312);
                const dx: f64 = (@as(f64, @floatFromInt(x)) - (centerX / self.cellWidth_Field));
                const distanceSquared: f64 = Inheritance.larger(f64, (@as(f64, 1.0) / @as(f64, @floatFromInt(((@as(i32, 1024) *% @as(i32, 1024)))))), ((dx * dx) + (dy * dy)));
                const strength: f64 = ((opacity * peak) * @exp(((-distanceSquared) * scale)));
                _ = (Inheritance.jx(self.setGridValue(x, y, (Inheritance.jx(GDMarchingField.combine((Inheritance.at((Inheritance.at(JavaRc.rd(self.values), y) orelse return).*, x) orelse return).*, strength, operation)) orelse return))) orelse return);
                }
            }
            }
        }
    }
    

    pub fn normal(self: *Self, pointX: f64, pointY: f64, component: i32) f64 {
        const JReturn_41 = f64;
        if (((((pointX < @as(f64, @floatFromInt(@as(i32, 0)))) or (pointY < @as(f64, @floatFromInt(@as(i32, 0))))) or (pointX > @as(f64, @floatFromInt(self.width_Field)))) or (pointY > @as(f64, @floatFromInt(self.height_Field))))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if ((((Inheritance.jx(self.rows()) orelse return Inheritance.none(JReturn_41)) < @as(i32, 3)) or ((Inheritance.jx(self.columns()) orelse return Inheritance.none(JReturn_41)) < @as(i32, 3)))) {
            return @as(f64, @floatFromInt((if ((component == @as(i32, 2))) @as(i32, 1) else 0)));
        }
        const gridX: f64 = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), Inheritance.smaller(f64, @as(f64, @floatFromInt(((Inheritance.jx(self.columns()) orelse return Inheritance.none(JReturn_41)) -% @as(i32, 2)))), (pointX / self.cellWidth_Field)));
        const gridY: f64 = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), Inheritance.smaller(f64, @as(f64, @floatFromInt(((Inheritance.jx(self.rows()) orelse return Inheritance.none(JReturn_41)) -% @as(i32, 2)))), (pointY / self.cellHeight_Field)));
        const column: i32 = Inheritance.toInteger(i32, gridX);
        const row: i32 = Inheritance.toInteger(i32, gridY);
        var nx: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
        var ny: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
        var nz: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
        {
            var y: i32 = row;
            while ((@as(f64, @floatFromInt(y)) <= @ceil(gridY))) : (y +%= 1) {
            {
                var x: i32 = column;
                while ((@as(f64, @floatFromInt(x)) <= @ceil(gridX))) : (x +%= 1) {
                const z: f64 = (Inheritance.at((Inheritance.at(JavaRc.rd(self.values), y) orelse return Inheritance.none(JReturn_41)).*, x) orelse return Inheritance.none(JReturn_41)).*;
                const left: f64 = ((Inheritance.at((Inheritance.at(JavaRc.rd(self.values), y) orelse return Inheritance.none(JReturn_41)).*, (x -% @as(i32, 1))) orelse return Inheritance.none(JReturn_41)).* - z);
                const right: f64 = ((Inheritance.at((Inheritance.at(JavaRc.rd(self.values), y) orelse return Inheritance.none(JReturn_41)).*, (x +% @as(i32, 1))) orelse return Inheritance.none(JReturn_41)).* - z);
                const top: f64 = ((Inheritance.at((Inheritance.at(JavaRc.rd(self.values), (y -% @as(i32, 1))) orelse return Inheritance.none(JReturn_41)).*, x) orelse return Inheritance.none(JReturn_41)).* - z);
                const bottom: f64 = ((Inheritance.at((Inheritance.at(JavaRc.rd(self.values), (y +% @as(i32, 1))) orelse return Inheritance.none(JReturn_41)).*, x) orelse return Inheritance.none(JReturn_41)).* - z);
                const l: f64 = (@as(f64, @floatFromInt(@as(i32, 1))) / Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt(@as(i32, 1))), left }));
                const r: f64 = (@as(f64, @floatFromInt(@as(i32, 1))) / Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt(@as(i32, 1))), right }));
                const t: f64 = (@as(f64, @floatFromInt(@as(i32, 1))) / Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt(@as(i32, 1))), top }));
                const b: f64 = (@as(f64, @floatFromInt(@as(i32, 1))) / Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt(@as(i32, 1))), bottom }));
                const distance: f64 = Inheritance.callStatic(Math, "hypot", .{ (gridX - @as(f64, @floatFromInt(x))), (gridY - @as(f64, @floatFromInt(y))) });
                const weight: f64 = (if ((distance == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 1))) else (@as(f64, @floatFromInt(@as(i32, 1))) / distance));
                nx = (nx + (((((left * l) - (right * r))) * ((t + b))) * weight));
                ny = (ny + (((((top * t) - (bottom * b))) * ((l + r))) * weight));
                nz = (nz + ((((l + r)) * ((t + b))) * weight));
                }
            }
            }
        }
        const length: f64 = @sqrt((((nx * nx) + (ny * ny)) + (nz * nz)));
        if ((length == @as(f64, @floatFromInt(@as(i32, 0))))) {
            return @as(f64, @floatFromInt((if ((component == @as(i32, 2))) @as(i32, 1) else 0)));
        }
        return (((if ((component == @as(i32, 0))) nx else (if ((component == @as(i32, 1))) ny else nz))) / length);
    }
    

    pub fn merge(self: *Self, source: ?*GDMarchingField, operation: ?*String) void {
        if ((Object.same(self, JavaRc.rd(GDMarchingField.EMPTY)) or Object.same(source, JavaRc.rd(GDMarchingField.EMPTY)))) {
            return;
        }
        const rows_: i32 = Inheritance.smaller(i32, (Inheritance.arrayLength(self.values) orelse return), (Inheritance.arrayLength((source orelse { Inheritance.raiseNull(); return; }).values) orelse return));
        const columns_: i32 = Inheritance.smaller(i32, (Inheritance.arrayLength((Inheritance.at(JavaRc.rd(self.values), 0) orelse return).*) orelse return), (Inheritance.arrayLength((Inheritance.at(JavaRc.rd((source orelse { Inheritance.raiseNull(); return; }).values), 0) orelse return).*) orelse return));
        {
            var row: i32 = 0;
            while ((row < rows_)) : (row +%= 1) {
            const jrcl_N82468 = JavaRc.enter(); defer JavaRc.leave(jrcl_N82468);
            const output: []f64 = JavaRc.rd((Inheritance.at(JavaRc.rd(self.values), row) orelse return).*);
            const input: []f64 = JavaRc.rd((Inheritance.at(JavaRc.rd((source orelse { Inheritance.raiseNull(); return; }).values), row) orelse return).*);
            {
                var column: i32 = 0;
                while ((column < columns_)) : (column +%= 1) {
                const jrcl_N82621 = JavaRc.enter(); defer JavaRc.leave(jrcl_N82621);
                const old: f64 = (Inheritance.at(output, column) orelse return).*;
                const value: f64 = (Inheritance.at(input, column) orelse return).*;
                _ = value_N82751: { const value_N82751_ja = output; const value_N82751_ji = column; const value_N82751_jv = (Inheritance.jx(GDMarchingField.combine(old, value, operation)) orelse return); (Inheritance.at(value_N82751_ja, value_N82751_ji) orelse return).* = value_N82751_jv; break :value_N82751 {}; };
                if (((Inheritance.at(output, column) orelse return).* != old)) {
                    self.dirty = true;
                    self.hitboxesDirty = true;
                }
                }
            }
            }
        }
    }
    

    pub fn clear(self: *Self) void {
        const columns_: i32 = (@as(i32, 1) +% Inheritance.toInteger(i32, @ceil((@as(f64, @floatFromInt(self.width_Field)) / self.cellWidth_Field))));
        const rows_: i32 = (@as(i32, 1) +% Inheritance.toInteger(i32, @ceil((@as(f64, @floatFromInt(self.height_Field)) / self.cellHeight_Field))));
        if ((((Inheritance.arrayLength(self.values) orelse return) != rows_) or ((Inheritance.arrayLength((Inheritance.at(JavaRc.rd(self.values), 0) orelse return).*) orelse return) != columns_))) {
            JavaRc.store(&self.values, Inheritance.upcast(@TypeOf(self.values), array_N83683: { const array_N83683_array = Inheritance.allocateArray([]f64, (Inheritance.arraySize(rows_) orelse return)) catch unreachable; const array_N83683_d2: usize = (Inheritance.arraySize(columns_) orelse return); for (array_N83683_array) |*array_N83683_row| { JavaRc.init(array_N83683_row, Inheritance.allocateArray(f64, array_N83683_d2) catch unreachable); @memset(array_N83683_row.*, 0.0); } break :array_N83683 array_N83683_array; }));
        } else {
            for ((Inheritance.notNull(JavaRc.rd(self.values)) orelse return)) |row| {
                const jrcl_N83548 = JavaRc.enter(); defer JavaRc.leave(jrcl_N83548);
                _ = JavaRc.rd(row);
                _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ row, 0.0 })) orelse return);
            }
        }
        self.dirty = true;
        self.hitboxesDirty = true;
    }
    

    pub fn create4(width_: i32, height_: i32, cellWidth_: i32, cellHeight_: i32) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit4(width_, height_, cellWidth_, cellHeight_);
        return this;
    }

    pub fn jinit4(this: *Self, width_: i32, height_: i32, cellWidth_: i32, cellHeight_: i32) void {
        _ = &this;
        this.initFields();
        this.width_Field = width_;
        this.height_Field = height_;
        this.cellWidth_Field = @as(f64, @floatFromInt(Inheritance.larger(i32, @as(i32, 1), cellWidth_)));
        this.cellHeight_Field = @as(f64, @floatFromInt(Inheritance.larger(i32, @as(i32, 1), cellHeight_)));
        JavaRc.store(&this.values, Inheritance.upcast(@TypeOf(this.values), array_N84051: { const array_N84051_array = Inheritance.allocateArray([]f64, (Inheritance.arraySize((@as(i32, 1) +% Inheritance.toInteger(i32, @ceil((@as(f64, @floatFromInt(height_)) / this.cellHeight_Field))))) orelse return)) catch unreachable; const array_N84051_d2: usize = (Inheritance.arraySize((@as(i32, 1) +% Inheritance.toInteger(i32, @ceil((@as(f64, @floatFromInt(width_)) / this.cellWidth_Field))))) orelse return); for (array_N84051_array) |*array_N84051_row| { JavaRc.init(array_N84051_row, Inheritance.allocateArray(f64, array_N84051_d2) catch unreachable); @memset(array_N84051_row.*, 0.0); } break :array_N84051 array_N84051_array; }));
    }
    

    pub fn stroke(self: *Self, startX: f64, startY: f64, endX: f64, endY: f64, radius: f64, cap: f64, erase: bool) void {
        _ = self.stroke8(startX, startY, endX, endY, radius, cap, erase, false);
    }
    

    pub fn stroke8(self: *Self, startX: f64, startY: f64, endX: f64, endY: f64, radius: f64, cap: f64, erase: bool, additive: bool) void {
        if (((radius <= @as(f64, @floatFromInt(@as(i32, 0)))) or Object.same(self, JavaRc.rd(GDMarchingField.EMPTY)))) {
            return;
        }
        const dx: f64 = (endX - startX);
        const dy: f64 = (endY - startY);
        const length2: f64 = ((dx * dx) + (dy * dy));
        const r2: f64 = (radius * radius);
        const reach: f64 = (if ((cap <= @as(f64, @floatFromInt(@as(i32, 0))))) std.math.inf(f64) else (cap * radius));
        const firstX: i32 = Inheritance.larger(i32, @as(i32, 0), Inheritance.toInteger(i32, @ceil((((Inheritance.smaller(f64, startX, endX) - reach)) / self.cellWidth_Field))));
        const lastX: i32 = Inheritance.smaller(i32, ((Inheritance.arrayLength((Inheritance.at(JavaRc.rd(self.values), 0) orelse return).*) orelse return) -% @as(i32, 1)), Inheritance.toInteger(i32, @floor((((Inheritance.larger(f64, startX, endX) + reach)) / self.cellWidth_Field))));
        const firstY: i32 = Inheritance.larger(i32, @as(i32, 0), Inheritance.toInteger(i32, @ceil((((Inheritance.smaller(f64, startY, endY) - reach)) / self.cellHeight_Field))));
        const lastY: i32 = Inheritance.smaller(i32, ((Inheritance.arrayLength(self.values) orelse return) -% @as(i32, 1)), Inheritance.toInteger(i32, @floor((((Inheritance.larger(f64, startY, endY) + reach)) / self.cellHeight_Field))));
        {
            var row: i32 = firstY;
            while ((row <= lastY)) : (row +%= 1) {
            const y: f64 = ((@as(f64, @floatFromInt(row)) * self.cellHeight_Field) - startY);
            {
                var col: i32 = firstX;
                while ((col <= lastX)) : (col +%= 1) {
                const x: f64 = ((@as(f64, @floatFromInt(col)) * self.cellWidth_Field) - startX);
                const t: f64 = (if ((length2 == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 0))) else Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), ((((x * dx) + (y * dy))) / length2))));
                const a: f64 = (x - (t * dx));
                const b: f64 = (y - (t * dy));
                const d2: f64 = ((a * a) + (b * b));
                if (((cap > @as(f64, @floatFromInt(@as(i32, 0)))) and (d2 > ((cap * cap) * r2)))) {
                    continue;
                }
                const old: f64 = (Inheritance.at((Inheritance.at(JavaRc.rd(self.values), row) orelse return).*, col) orelse return).*;
                const strength: f64 = (r2 / Inheritance.larger(f64, d2, @as(f64, 0.000001)));
                const value: f64 = (if (erase) Inheritance.smaller(f64, old, (d2 / r2)) else (if (additive) (old + strength) else Inheritance.larger(f64, old, strength)));
                if ((old != value)) {
                    (Inheritance.at(JavaRc.rd((Inheritance.at(JavaRc.rd(self.values), row) orelse return).*), col) orelse return).* = value;
                    self.dirty = true;
                    self.hitboxesDirty = true;
                }
                }
            }
            }
        }
    }
    

    pub fn spans(self: *Self, vertical: bool) []i32 {
        const JReturn_54 = []i32;
        const across: i32 = (if (vertical) self.height_Field else self.width_Field);
        const along: i32 = (if (vertical) self.width_Field else self.height_Field);
        const step: f64 = (if (vertical) self.cellHeight_Field else self.cellWidth_Field);
        const stride: f64 = (if (vertical) self.cellWidth_Field else self.cellHeight_Field);
        const axis: i32 = (if (vertical) @as(i32, 1) else @as(i32, 0));
        const cells: i32 = (((if (vertical) (Inheritance.arrayLength(self.values) orelse return Inheritance.none(JReturn_54)) else (Inheritance.arrayLength((Inheritance.at(JavaRc.rd(self.values), 0) orelse return Inheritance.none(JReturn_54)).*) orelse return Inheritance.none(JReturn_54)))) -% @as(i32, 1));
        const strips: i32 = (((if (vertical) (Inheritance.arrayLength((Inheritance.at(JavaRc.rd(self.values), 0) orelse return Inheritance.none(JReturn_54)).*) orelse return Inheritance.none(JReturn_54)) else (Inheritance.arrayLength(self.values) orelse return Inheritance.none(JReturn_54)))) -% @as(i32, 1));
        const inverse: bool = (!vertical and self.outside);
        var result: []i32 = array_N88255: { const array_N88255_array = Inheritance.allocateArray(i32, @intCast(128)) catch unreachable; @memset(array_N88255_array, 0); break :array_N88255 array_N88255_array; };
        var size: i32 = 0;
        {
            var offset: i32 = 0;
            while ((offset < along)) : (offset = (offset +% @as(i32, 2))) {
            const jrcl_N88326 = JavaRc.enter(); defer JavaRc.leave(jrcl_N88326);
            const index: i32 = Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(offset)) / stride)));
            if ((index >= strips)) {
                break;
            }
            const fraction: f64 = Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), (((Inheritance.floatRemainder(f64, @as(f64, @floatFromInt(offset)), stride) + @as(f64, 0.5))) / stride));
            var start: i32 = -1;
            var previous: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
            var wasInside: bool = false;
            {
                var i: i32 = 0;
                while ((i <= cells)) : (i +%= 1) {
                const jrcl_N88681 = JavaRc.enter(); defer JavaRc.leave(jrcl_N88681);
                const lo: f64 = (if (vertical) (Inheritance.at((Inheritance.at(JavaRc.rd(self.values), i) orelse return Inheritance.none(JReturn_54)).*, index) orelse return Inheritance.none(JReturn_54)).* else (Inheritance.at((Inheritance.at(JavaRc.rd(self.values), index) orelse return Inheritance.none(JReturn_54)).*, i) orelse return Inheritance.none(JReturn_54)).*);
                const hi: f64 = (if (vertical) (Inheritance.at((Inheritance.at(JavaRc.rd(self.values), i) orelse return Inheritance.none(JReturn_54)).*, (index +% @as(i32, 1))) orelse return Inheritance.none(JReturn_54)).* else (Inheritance.at((Inheritance.at(JavaRc.rd(self.values), (index +% @as(i32, 1))) orelse return Inheritance.none(JReturn_54)).*, i) orelse return Inheritance.none(JReturn_54)).*);
                const value: f64 = (lo + (((hi - lo)) * fraction));
                const inside: bool = (inverse != ((value >= self.threshold_Field)));
                if (((inside != wasInside) or ((inside and (i == cells))))) {
                    var edge: i32 = 0;
                    if ((inside and wasInside)) {
                        edge = across;
                    } else if ((i == @as(i32, 0))) {
                        edge = 0;
                    } else {
                        edge = Inheritance.smaller(i32, across, Inheritance.number(i32, Inheritance.rounded(i64, (((@as(f64, @floatFromInt((i -% @as(i32, 1)))) + (((self.threshold_Field - previous)) / ((value - previous))))) * step))));
                    }
                    if ((inside and !wasInside)) {
                        start = edge;
                    }
                    wasInside = inside;
                    if ((!inside or (i == cells))) {
                        if (((size +% @as(i32, 4)) > (Inheritance.arrayLength(result) orelse return Inheritance.none(JReturn_54)))) {
                            result = JavaRc.hold(jrcl_N88326 - 1, Inheritance.upcast(@TypeOf(result), (Inheritance.jx(Inheritance.callStatic(Arrays, "copyOf", .{ result, ((Inheritance.arrayLength(result) orelse return Inheritance.none(JReturn_54)) *% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_54))));
                        }
                        const end: i32 = (if (inside) across else edge);
                        const thickness: i32 = Inheritance.smaller(i32, @as(i32, 2), (along -% offset));
                        if ((end == start)) {
                            previous = value;
                            continue;
                        }
                        if (((((size >= @as(i32, 4)) and ((Inheritance.at(result, ((size -% @as(i32, 4)) +% axis)) orelse return Inheritance.none(JReturn_54)).* == start)) and ((Inheritance.at(result, ((size -% @as(i32, 2)) +% axis)) orelse return Inheritance.none(JReturn_54)).* == (end -% start))) and (((Inheritance.at(result, ((size -% @as(i32, 3)) -% axis)) orelse return Inheritance.none(JReturn_54)).* +% (Inheritance.at(result, ((size -% @as(i32, 1)) -% axis)) orelse return Inheritance.none(JReturn_54)).*) == offset))) {
                            (Inheritance.at(result, ((size -% @as(i32, 1)) -% axis)) orelse return Inheritance.none(JReturn_54)).* = ((Inheritance.at(result, ((size -% @as(i32, 1)) -% axis)) orelse return Inheritance.none(JReturn_54)).* +% thickness);
                            previous = value;
                            continue;
                        }
                        (Inheritance.at(result, value_N90712: { const value_N90712_value = size; size +%= 1; break :value_N90712 value_N90712_value; }) orelse return Inheritance.none(JReturn_54)).* = (if (vertical) offset else start);
                        (Inheritance.at(result, value_N90793: { const value_N90793_value = size; size +%= 1; break :value_N90793 value_N90793_value; }) orelse return Inheritance.none(JReturn_54)).* = (if (vertical) start else offset);
                        (Inheritance.at(result, value_N90874: { const value_N90874_value = size; size +%= 1; break :value_N90874 value_N90874_value; }) orelse return Inheritance.none(JReturn_54)).* = (if (vertical) thickness else (end -% start));
                        (Inheritance.at(result, value_N90972: { const value_N90972_value = size; size +%= 1; break :value_N90972 value_N90972_value; }) orelse return Inheritance.none(JReturn_54)).* = (if (vertical) (end -% start) else thickness);
                    }
                }
                previous = value;
                }
            }
            }
        }
        return Inheritance.callStatic(Arrays, "copyOf", .{ result, size });
    }
    

    pub fn draw(self: *Self) void {
        if (self.dirty) {
            JavaRc.store(&self.runs, Inheritance.upcast(@TypeOf(self.runs), (Inheritance.jx(self.spans(false)) orelse return)));
            if (((Inheritance.arrayLength(self.pixels) orelse return) > @as(i32, 0))) {
                _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.pixels), 0 })) orelse return);
                self.firstRow = self.height_Field;
                self.lastRow = 0;
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.arrayLength(self.runs) orelse return))) : (i = (i +% @as(i32, 4))) {
                    const jrcl_N91610 = JavaRc.enter(); defer JavaRc.leave(jrcl_N91610);
                    const top: i32 = (Inheritance.at(self.runs, (i +% @as(i32, 1))) orelse return).*;
                    const bottom: i32 = (top +% (Inheritance.at(self.runs, (i +% @as(i32, 3))) orelse return).*);
                    self.firstRow = Inheritance.smaller(i32, self.firstRow, top);
                    self.lastRow = Inheritance.larger(i32, self.lastRow, bottom);
                    {
                        var y: i32 = top;
                        while ((y < bottom)) : (y +%= 1) {
                        const jrcl_N91940 = JavaRc.enter(); defer JavaRc.leave(jrcl_N91940);
                        const start: i32 = ((self.width_Field *% y) +% (Inheritance.at(self.runs, i) orelse return).*);
                        _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.pixels), start, (start +% (Inheritance.at(self.runs, (i +% @as(i32, 2))) orelse return).*), self.fill })) orelse return);
                        }
                    }
                    }
                }
            }
            self.dirty = false;
        }
    }
    

    pub fn updateHitboxes(self: *Self) void {
        if (self.hitboxesDirty) {
            JavaRc.store(&self.bounds, Inheritance.upcast(@TypeOf(self.bounds), (Inheritance.jx(self.spans(true)) orelse return)));
            self.hitboxesDirty = false;
        }
    }
    

    pub fn hitboxes(self: *Self) []i32 {
        return JavaRc.rd(self.bounds);
    }
    

    pub fn paintFill(self: *Self, graphics: ?*Graphics) void {
        if ((self.lastRow > self.firstRow)) {
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), (self.firstRow *% self.width_Field), self.width_Field, 0, self.firstRow, self.width_Field, (self.lastRow -% self.firstRow), true })) orelse return);
        }
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, image: ?*GDWorldImage, x: i32, y: i32) void {
        const spans_: []i32 = JavaRc.rd(self.runs);
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength(spans_) orelse return))) : (i = (i +% @as(i32, 4))) {
            const jrcl_N92958 = JavaRc.enter(); defer JavaRc.leave(jrcl_N92958);
            _ = (Inheritance.jx((image orelse { Inheritance.raiseNull(); return; }).region(graphics, x, y, (Inheritance.at(spans_, i) orelse return).*, (Inheritance.at(spans_, (i +% @as(i32, 1))) orelse return).*, (Inheritance.at(spans_, (i +% @as(i32, 2))) orelse return).*, (Inheritance.at(spans_, (i +% @as(i32, 3))) orelse return).*)) orelse return);
            }
        }
    }
};

