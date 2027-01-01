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
const GDRichText = @import("org/allbinary/game/layer/GDRichText.zig").GDRichText;
const System = @import("java/lang/System.zig").System;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

// Screen controls and outline for a primitive drawing object. 
pub const GDViewControl = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDViewControl";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    width: i32 = 0,
    size: i32 = 0,
    color: i32 = 0,
    trackHeight: i32 = 0,
    low: f64 = 0.0,
    high: f64 = 0.0,
    spacing: f64 = 0.0,
    value_Field: f64 = 0.0,
    checkbox_Field: bool = false,
    checked_Field: bool = false,
    readOnly: bool = false,
    topAligned: bool = false,
    border: bool = false,
    left: i32 = 0,
    top: i32 = 0,
    right: i32 = 0,
    bottom: i32 = 0,
    outline: i32 = 0,
    thickness: i32 = 0,
    drawBorder: bool = false,
    pixels: []i32 = &.{},
    lineColor: i32 = 0,
    filledWidth: i32 = 0,
    pub var EMPTY: ?*GDViewControl = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDViewControl.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDViewControl");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDViewControl");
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
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        this.thickness = 1;
        
        JavaRc.store(&this.pixels, array_N69982: { const array_N69982_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N69982_array, 0); break :array_N69982 array_N69982_array; });
        
        this.filledWidth = -1;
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
    

    pub fn meter(self: *Self, width: i32, height: i32, maximum_: f64, value_: f64) void {
        if ((((((width < @as(i32, 1)) or (height < @as(i32, 1))) or (width > @as(i32, 4096))) or (height > @as(i32, 4096))) or ((width *% height) > @as(i32, 4194304)))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Invalid continuous bar dimensions") })) orelse return)); return; }
        }
        _ = (Inheritance.jx(self.slider(width, height, 1, 0x1877d3, @as(f64, @floatFromInt(@as(i32, 0))), maximum_, @as(f64, @floatFromInt(@as(i32, 0))), value_)) orelse return);
        self.readOnly = true;
        self.topAligned = true;
    }
    

    pub fn maximum(self: *Self) f64 {
        return self.high;
    }
    

    pub fn isMeter(self: *Self) bool {
        return self.topAligned;
    }
    

    pub fn parseColor(self: *Self, tint: ?*String) i32 {
        _ = &self;
        const JReturn_4 = i32;
        return GDRichText.rgb((Inheritance.jx(Inheritance.call((tint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "replace", .{ String.literal(" "), String.literal("") })) orelse return Inheritance.none(JReturn_4)));
    }
    

    pub fn slider(self: *Self, length: i32, height: i32, thumb: i32, tint: i32, minimum: f64, maximum_: f64, interval: f64, initial: f64) void {
        self.width = Inheritance.larger(i32, @as(i32, 1), length);
        self.trackHeight = Inheritance.larger(i32, @as(i32, 1), height);
        self.size = Inheritance.larger(i32, @as(i32, 1), thumb);
        self.color = tint;
        self.low = minimum;
        self.high = maximum_;
        self.spacing = interval;
        _ = self.setValue(initial);
    }
    

    pub fn checkbox(self: *Self, side: i32, tint: i32, initial: bool) void {
        self.checkbox_Field = true;
        self.color = tint;
        self.size = side;
        self.checked_Field = initial;
    }
    

    pub fn setChecked(self: *Self, value_: bool) void {
        self.checked_Field = value_;
    }
    

    pub fn setReadOnly(self: *Self, readOnly: bool) void {
        self.readOnly = readOnly;
    }
    

    pub fn checked(self: *Self) bool {
        return self.checked_Field;
    }
    

    pub fn setValue(self: *Self, next: f64) void {
        self.value_Field = Inheritance.smaller(f64, self.high, Inheritance.larger(f64, self.low, next));
    }
    

    pub fn setMaximum(self: *Self, maximum_: f64) void {
        self.high = Inheritance.larger(f64, self.low, maximum_);
        _ = self.setValue(self.value_Field);
    }
    

    pub fn value(self: *Self) f64 {
        return self.value_Field;
    }
    

    pub fn contains(self: *Self, x: i32, y: i32) bool {
        if (self.readOnly) {
            return false;
        }
        if (self.checkbox_Field) {
            return ((((x >= @as(i32, 0)) and (y >= @as(i32, 0))) and (x < self.size)) and (y < self.size));
        }
        return (((!self.border and (x >= @divTrunc((-%self.size), @as(i32, 2)))) and (x <= (self.width +% @divTrunc(self.size, @as(i32, 2))))) and (Inheritance.abs(y) <= self.size));
    }
    

    pub fn input(self: *Self, x: i32, press: bool) void {
        if (self.readOnly) {
            return;
        }
        if (self.checkbox_Field) {
            if (press) {
                self.checked_Field = !self.checked_Field;
            }
            return;
        }
        const offset: f64 = ((@as(f64, @floatFromInt(x)) * ((self.high - self.low))) / @as(f64, @floatFromInt(self.width)));
        if ((self.spacing > @as(f64, @floatFromInt(@as(i32, 0))))) {
            const ticks: i64 = Inheritance.rounded(i64, (offset / self.spacing));
            const inverse: f64 = (@as(f64, 1.0) / self.spacing);
            _ = (Inheritance.jx(self.setValue((self.low + ((if ((inverse == Inheritance.callStatic(Math, "rint", .{ inverse }))) (@as(f64, @floatFromInt(ticks)) / inverse) else (@as(f64, @floatFromInt(ticks)) * self.spacing)))))) orelse return);
        } else {
            _ = (Inheritance.jx(self.setValue((self.low + offset))) orelse return);
        }
    }
    

    pub fn rectangle(self: *Self, x1: i32, y1: i32, x2: i32, y2: i32, tint: i32) void {
        self.border = true;
        self.drawBorder = true;
        self.left = x1;
        self.top = y1;
        self.right = x2;
        self.bottom = y2;
        self.color = tint;
    }
    

    pub fn beginFrame(self: *Self) void {
        self.drawBorder = false;
    }
    

    pub fn paintMeter(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        const filled: i32 = (if ((self.high > self.low)) Inheritance.number(i32, Inheritance.rounded(i64, ((@as(f64, @floatFromInt(self.width)) * ((self.value_Field - self.low))) / ((self.high - self.low))))) else @as(i32, 0));
        const length: i32 = (self.width *% self.trackHeight);
        if ((((length != (Inheritance.arrayLength(self.pixels) orelse return)) or (filled != self.filledWidth)) or (self.lineColor != self.color))) {
            if (((Inheritance.arrayLength(self.pixels) orelse return) != length)) {
                JavaRc.store(&self.pixels, Inheritance.upcast(@TypeOf(self.pixels), array_N70606: { const array_N70606_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(length) orelse return)) catch unreachable; @memset(array_N70606_array, 0); break :array_N70606 array_N70606_array; }));
            }
            self.lineColor = self.color;
            self.filledWidth = filled;
            const paint_: i32 = (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | self.color);
            {
                var column: i32 = 0;
                while ((column < self.width)) : (column +%= 1) {
                (Inheritance.at(JavaRc.rd(self.pixels), column) orelse return).* = (if ((column < filled)) paint_ else @as(i32, 0x609ba9b8));
                }
            }
            {
                var offset: i32 = self.width;
                while ((offset < length)) : (offset = (offset +% self.width)) {
                const jrcl_N70962 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70962);
                _ = (Inheritance.jx(Inheritance.arraycopy(JavaRc.rd(self.pixels), 0, JavaRc.rd(self.pixels), offset, self.width)) orelse return);
                }
            }
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), 0, self.width, x, (if (self.topAligned) y else (y -% @divTrunc(self.trackHeight, @as(i32, 2)))), self.width, self.trackHeight, true });
    }
    

    pub fn edge(self: *Self, graphics: ?*Graphics, x: i32, y: i32, width: i32, height: i32) void {
        const left: i32 = Inheritance.larger(i32, x, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return));
        const top: i32 = Inheritance.larger(i32, y, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return));
        const right: i32 = Inheritance.smaller(i32, (x +% width), ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipWidth", .{  })) orelse return)));
        const bottom: i32 = Inheritance.smaller(i32, (y +% height), ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipHeight", .{  })) orelse return)));
        if (((left >= right) or (top >= bottom))) {
            return;
        }
        const length: i32 = (((right -% left)) *% ((bottom -% top)));
        if (((length > (Inheritance.arrayLength(self.pixels) orelse return)) or (self.lineColor != self.color))) {
            JavaRc.store(&self.pixels, Inheritance.upcast(@TypeOf(self.pixels), array_N72199: { const array_N72199_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(length) orelse return)) catch unreachable; @memset(array_N72199_array, 0); break :array_N72199 array_N72199_array; }));
            self.lineColor = self.color;
            _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.pixels), (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | self.color) })) orelse return);
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), 0, (right -% left), left, top, (right -% left), (bottom -% top), true });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        if (self.border) {
            if (self.drawBorder) {
                const width: i32 = (self.right -% self.left);
                const height: i32 = (self.bottom -% self.top);
                _ = (Inheritance.jx(self.edge(graphics, (x +% self.left), (y +% self.top), width, self.thickness)) orelse return);
                _ = (Inheritance.jx(self.edge(graphics, (x +% self.left), ((y +% self.bottom) -% self.thickness), width, self.thickness)) orelse return);
                _ = (Inheritance.jx(self.edge(graphics, (x +% self.left), (y +% self.top), self.thickness, height)) orelse return);
                _ = (Inheritance.jx(self.edge(graphics, ((x +% self.right) -% self.thickness), (y +% self.top), self.thickness, height)) orelse return);
            }
            return;
        }
        if (((self.readOnly and !self.checkbox_Field) and ((self.topAligned or (self.trackHeight >= self.size))))) {
            _ = (Inheritance.jx(self.paintMeter(graphics, x, y)) orelse return);
            return;
        }
        const radius: i32 = @divTrunc(self.size, @as(i32, 2));
        const width: i32 = (if (self.checkbox_Field) self.size else (self.width +% self.size));
        if (((width <= @as(i32, 0)) or (self.size <= @as(i32, 0)))) {
            return;
        }
        if (((Inheritance.arrayLength(self.pixels) orelse return) != (width *% self.size))) {
            JavaRc.store(&self.pixels, Inheritance.upcast(@TypeOf(self.pixels), array_N73904: { const array_N73904_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width *% self.size)) orelse return)) catch unreachable; @memset(array_N73904_array, 0); break :array_N73904 array_N73904_array; }));
        }
        const thumb: i32 = (radius +% ((if ((self.high > self.low)) Inheritance.number(i32, Inheritance.rounded(i64, ((@as(f64, @floatFromInt(self.width)) * ((self.value_Field - self.low))) / ((self.high - self.low))))) else @as(i32, 0))));
        const ink: i32 = (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | self.color);
        {
            var row: i32 = 0;
            while ((row < self.size)) : (row +%= 1) {
            {
                var column: i32 = 0;
                while ((column < width)) : (column +%= 1) {
                var pixel: i32 = 0;
                if (self.checkbox_Field) {
                    const edge_: bool = ((((row < @as(i32, 2)) or (column < @as(i32, 2))) or (row >= (self.size -% @as(i32, 2)))) or (column >= (self.size -% @as(i32, 2))));
                    const tick: bool = (((Inheritance.abs(((row +% Inheritance.abs((column -% @divTrunc(self.size, @as(i32, 3))))) -% @divTrunc((self.size *% @as(i32, 2)), @as(i32, 3)))) <= @as(i32, 1)) and (column >= @divTrunc(self.size, @as(i32, 6)))) and (column < @divTrunc((self.size *% @as(i32, 5)), @as(i32, 6))));
                    pixel = (if ((edge_ or ((self.checked_Field and !tick)))) ink else @as(i32, @as(i32, @bitCast(@as(u32, 0xffffffff)))));
                } else {
                    const dx: i32 = (column -% thumb);
                    const dy: i32 = (row -% radius);
                    if ((((dx *% dx) +% (dy *% dy)) <= (radius *% radius))) {
                        pixel = ink;
                    } else if (((((column >= radius) and (column < (width -% radius))) and (row >= (radius -% @divTrunc(self.trackHeight, @as(i32, 2))))) and (row < ((radius -% @divTrunc(self.trackHeight, @as(i32, 2))) +% self.trackHeight)))) {
                        pixel = (if ((column < thumb)) ink else @as(i32, @as(i32, @bitCast(@as(u32, 0xff9ba9b8)))));
                    }
                }
                (Inheritance.at(JavaRc.rd(self.pixels), ((row *% width) +% column)) orelse return).* = pixel;
                }
            }
            }
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), 0, width, (if (self.checkbox_Field) x else (x -% radius)), (if (self.checkbox_Field) y else (y -% radius)), width, self.size, true });
    }
};

