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
const System = @import("java/lang/System.zig").System;
const Math = @import("java/lang/Math.zig").Math;

// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
pub const GDStrokeSurface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDStrokeSurface";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    stride: i32 = 0,
    rows: i32 = 0,
    pixels: []i32 = &.{},
    left_Field: i32 = 0,
    top_Field: i32 = 0,
    right: i32 = 0,
    bottom: i32 = 0,
    color: i32 = 0,
    pub var EMPTY: ?*GDStrokeSurface = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDStrokeSurface.create2(0, 0)) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDStrokeSurface");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDStrokeSurface");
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
        
        
        
        
        
        
        
        this.color = @as(i32, @bitCast(@as(u32, 0xff000000)));
    }
    

    pub fn create2(width_: i32, height_: i32) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(width_, height_);
        return this;
    }

    pub fn jinit2(this: *Self, width_: i32, height_: i32) void {
        _ = &this;
        this.initFields();
        this.stride = width_;
        this.rows = height_;
        JavaRc.store(&this.pixels, Inheritance.upcast(@TypeOf(this.pixels), array_N66038: { const array_N66038_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width_ *% height_)) orelse return)) catch unreachable; @memset(array_N66038_array, 0); break :array_N66038 array_N66038_array; }));
        this.left_Field = width_;
        this.top_Field = height_;
    }
    

    pub fn width(self: *Self) i32 {
        return Inheritance.larger(i32, @as(i32, 0), (self.right -% self.left_Field));
    }
    

    pub fn height(self: *Self) i32 {
        return Inheritance.larger(i32, @as(i32, 0), (self.bottom -% self.top_Field));
    }
    

    pub fn left(self: *Self) i32 {
        return self.left_Field;
    }
    

    pub fn top(self: *Self) i32 {
        return self.top_Field;
    }
    

    pub fn setColor(self: *Self, rgb: i32) void {
        if (!Object.same(self, JavaRc.rd(GDStrokeSurface.EMPTY))) {
            self.color = (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | rgb);
        }
    }
    

    pub fn clear(self: *Self) void {
        if (((Inheritance.jx(self.width()) orelse return) == @as(i32, 0))) {
            return;
        }
        {
            var y: i32 = self.top_Field;
            while ((y < self.bottom)) : (y +%= 1) {
            const jrcl_N66705 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66705);
            _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.pixels), ((y *% self.stride) +% self.left_Field), ((y *% self.stride) +% self.right), 0 })) orelse return);
            }
        }
        self.left_Field = self.stride;
        self.right = 0;
        self.top_Field = self.rows;
        self.bottom = 0;
    }
    

    pub fn stroke(self: *Self, x1: f64, y1: f64, x2: f64, y2: f64, diameter: f64) void {
        if (((diameter <= @as(f64, @floatFromInt(@as(i32, 0)))) or Object.same(self, JavaRc.rd(GDStrokeSurface.EMPTY)))) {
            return;
        }
        const radius: f64 = Inheritance.larger(f64, @as(f64, 0.5), (diameter / @as(f64, @floatFromInt(@as(i32, 2)))));
        const minX: i32 = Inheritance.larger(i32, @as(i32, 0), Inheritance.toInteger(i32, @floor((Inheritance.smaller(f64, x1, x2) - radius))));
        const minY: i32 = Inheritance.larger(i32, @as(i32, 0), Inheritance.toInteger(i32, @floor((Inheritance.smaller(f64, y1, y2) - radius))));
        const maxX: i32 = Inheritance.smaller(i32, (self.stride -% @as(i32, 1)), Inheritance.toInteger(i32, @ceil((Inheritance.larger(f64, x1, x2) + radius))));
        const maxY: i32 = Inheritance.smaller(i32, (self.rows -% @as(i32, 1)), Inheritance.toInteger(i32, @ceil((Inheritance.larger(f64, y1, y2) + radius))));
        const dx: f64 = (x2 - x1);
        const dy: f64 = (y2 - y1);
        const squared: f64 = ((dx * dx) + (dy * dy));
        {
            var y: i32 = minY;
            while ((y <= maxY)) : (y +%= 1) {
            {
                var x: i32 = minX;
                while ((x <= maxX)) : (x +%= 1) {
                const t: f64 = (if ((squared == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 0))) else Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), ((((((@as(f64, @floatFromInt(x)) - x1)) * dx) + (((@as(f64, @floatFromInt(y)) - y1)) * dy))) / squared))));
                const rx: f64 = ((@as(f64, @floatFromInt(x)) - x1) - (t * dx));
                const ry: f64 = ((@as(f64, @floatFromInt(y)) - y1) - (t * dy));
                if ((((rx * rx) + (ry * ry)) <= (radius * radius))) {
                    (Inheritance.at(JavaRc.rd(self.pixels), ((y *% self.stride) +% x)) orelse return).* = self.color;
                    self.left_Field = Inheritance.smaller(i32, self.left_Field, x);
                    self.top_Field = Inheritance.smaller(i32, self.top_Field, y);
                    self.right = Inheritance.larger(i32, self.right, (x +% @as(i32, 1)));
                    self.bottom = Inheritance.larger(i32, self.bottom, (y +% @as(i32, 1)));
                }
                }
            }
            }
        }
    }
    

    pub fn pixel(self: *Self, x: i32, y: i32) i32 {
        const JReturn_12 = i32;
        if (((((x < self.left_Field) or (x >= self.right)) or (y < self.top_Field)) or (y >= self.bottom))) {
            return 0;
        }
        return (Inheritance.at(self.pixels, ((y *% self.stride) +% x)) orelse return Inheritance.none(JReturn_12)).*;
    }
    

    pub fn snapshot(self: *Self) ?*GDStrokeSurface {
        const JReturn_13 = ?*GDStrokeSurface;
        if (((Inheritance.jx(self.width()) orelse return Inheritance.none(JReturn_13)) == @as(i32, 0))) {
            return Inheritance.upcast(?*GDStrokeSurface, Inheritance.upcast(?*GDStrokeSurface, JavaRc.rd(GDStrokeSurface.EMPTY)));
        }
        const image: ?*GDStrokeSurface = (Inheritance.jx(GDStrokeSurface.create2((Inheritance.jx(self.width()) orelse return Inheritance.none(JReturn_13)), (Inheritance.jx(self.height()) orelse return Inheritance.none(JReturn_13)))) orelse return Inheritance.none(JReturn_13));
        (image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).left_Field = 0;
        (image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).top_Field = 0;
        (image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).right = (image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).stride;
        (image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).bottom = (image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).rows;
        {
            var row: i32 = 0;
            while ((row < (image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).rows)) : (row +%= 1) {
            const jrcl_N70144 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70144);
            _ = (Inheritance.jx(Inheritance.arraycopy(JavaRc.rd(self.pixels), ((((row +% self.top_Field)) *% self.stride) +% self.left_Field), JavaRc.rd((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).pixels), (row *% (image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).stride), (image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).stride)) orelse return Inheritance.none(JReturn_13));
            }
        }
        return Inheritance.upcast(?*GDStrokeSurface, image);
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        if ((((Inheritance.jx(self.width()) orelse return) > @as(i32, 0)) and ((Inheritance.jx(self.height()) orelse return) > @as(i32, 0)))) {
            _ = (Inheritance.jx(jcall_N70581: { const jcall_N70581_jo = graphics; const jcall_N70581_ja = .{ JavaRc.rd(self.pixels), ((self.top_Field *% self.stride) +% self.left_Field), self.stride, (x +% self.left_Field), (y +% self.top_Field), (Inheritance.jx(self.width()) orelse return), (Inheritance.jx(self.height()) orelse return), true }; break :jcall_N70581 Inheritance.call((jcall_N70581_jo orelse { Inheritance.raiseNull(); return; }), "drawRGB", jcall_N70581_ja); }) orelse return);
        }
    }
};

