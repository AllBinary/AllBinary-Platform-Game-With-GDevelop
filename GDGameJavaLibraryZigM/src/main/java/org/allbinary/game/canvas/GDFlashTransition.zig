// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Arrays = @import("java/util/Arrays.zig").Arrays;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Math = @import("java/lang/Math.zig").Math;

// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
pub const GDFlashTransition = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDFlashTransition";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    clock: ?*GDInstructionState = null,
    start: i64 = 0,
    duration: i64 = 0,
    color: i32 = 0,
    opacity: i32 = 0,
    @"type": ?*String = null,
    direction: ?*String = null,
    row: []i32 = &.{},
    pub var NONE: []?*GDFlashTransition = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NONE, array_N65652: { const array_N65652_array = Inheritance.allocateArray(?*GDFlashTransition, @intCast(0)) catch unreachable; @memset(array_N65652_array, null); break :array_N65652 array_N65652_array; });
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDFlashTransition");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDFlashTransition");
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
        
        
        
        
        
        
        
        JavaRc.store(&this.row, array_N65936: { const array_N65936_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65936_array, 0); break :array_N65936 array_N65936_array; });
    }
    

    pub fn create6(clock: ?*GDInstructionState, color: i32, seconds: f64, @"type": ?*String, direction: ?*String, opacity: i32) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit6(clock, color, seconds, @"type", direction, opacity);
        return this;
    }

    pub fn jinit6(this: *Self, clock: ?*GDInstructionState, color: i32, seconds: f64, @"type": ?*String, direction: ?*String, opacity: i32) void {
        _ = &this;
        this.initFields();
        JavaRc.store(&this.clock, clock);
        this.start = (Inheritance.jx((clock orelse { Inheritance.raiseNull(); return; }).sceneTime()) orelse return);
        this.duration = Inheritance.larger(i64, @as(i64, @as(i64, 0)), Inheritance.rounded(i64, (seconds * @as(f64, @floatFromInt(@as(i32, 1000))))));
        this.color = (color & @as(i32, 0xffffff));
        this.opacity = (if ((opacity <= @as(i32, 0))) @as(i32, 255) else Inheritance.smaller(i32, @as(i32, 255), opacity));
        JavaRc.store(&this.@"type", Inheritance.upcast(@TypeOf(this.@"type"), (if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) String.literal("Flash") else @"type")));
        JavaRc.store(&this.direction, direction);
    }
    

    pub fn ended(self: *Self) bool {
        const JReturn_2 = bool;
        return (((Inheritance.jx((JavaRc.rd(self.clock) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).sceneTime()) orelse return Inheritance.none(JReturn_2)) -% self.start) >= self.duration);
    }
    

    pub fn progress(self: *Self) f64 {
        const JReturn_3 = f64;
        const elapsed: i64 = Inheritance.larger(i64, @as(i64, @as(i64, 0)), ((Inheritance.jx((JavaRc.rd(self.clock) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).sceneTime()) orelse return Inheritance.none(JReturn_3)) -% self.start));
        const t: f64 = (if ((self.duration == @as(i64, 0))) @as(f64, @floatFromInt(@as(i32, 1))) else Inheritance.smaller(f64, @as(f64, 1.0), (@as(f64, @floatFromInt(elapsed)) / @as(f64, @floatFromInt(self.duration)))));
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.direction) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "equals", .{ String.literal("Backward") })) orelse return Inheritance.none(JReturn_3))) {
            return (@as(f64, @floatFromInt(@as(i32, 1))) - t);
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.direction) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "equals", .{ String.literal("Both") })) orelse return Inheritance.none(JReturn_3))) {
            return Inheritance.smaller(f64, (@as(f64, @floatFromInt(@as(i32, 2))) * t), (@as(f64, @floatFromInt(@as(i32, 2))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t))));
        }
        return t;
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        const progress_: f64 = (Inheritance.jx(self.progress()) orelse return);
        if ((progress_ <= @as(f64, @floatFromInt(@as(i32, 0))))) {
            return;
        }
        const left: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return);
        const top: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return);
        const width: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipWidth", .{  })) orelse return);
        const height: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipHeight", .{  })) orelse return);
        if (((width <= @as(i32, 0)) or (height <= @as(i32, 0)))) {
            return;
        }
        const alpha: i32 = (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.@"type") orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Flash") })) orelse return)) Inheritance.number(i32, Inheritance.rounded(i64, (progress_ * @as(f64, @floatFromInt(self.opacity))))) else self.opacity);
        if ((alpha == @as(i32, 0))) {
            return;
        }
        const w: i32 = (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.@"type") orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Horizontal") })) orelse return)) Inheritance.number(i32, Inheritance.rounded(i64, (progress_ * @as(f64, @floatFromInt(width))))) else width);
        const h: i32 = (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.@"type") orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Vertical") })) orelse return)) Inheritance.number(i32, Inheritance.rounded(i64, (progress_ * @as(f64, @floatFromInt(height))))) else height);
        if (((w == @as(i32, 0)) or (h == @as(i32, 0)))) {
            return;
        }
        const circle: bool = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.@"type") orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("Circular") })) orelse return) and (progress_ < @as(f64, @floatFromInt(@as(i32, 1)))));
        const radius: i32 = Inheritance.toInteger(i32, @ceil(((((Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt(width)), @as(f64, @floatFromInt(height)) }) * @as(f64, 0.5)) + @as(f64, @floatFromInt(@as(i32, 1))))) * progress_)));
        if ((alpha == @as(i32, 255))) {
            const original: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
            { // try
                {
                jtry_5: {
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_5; }), "setColor", .{ (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | self.color) })) orelse break :jtry_5);
                if (circle) {
                    _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_5; }), "fillArc", .{ ((left +% @divTrunc(width, @as(i32, 2))) -% radius), ((top +% @divTrunc(height, @as(i32, 2))) -% radius), (radius *% @as(i32, 2)), (radius *% @as(i32, 2)), 0, 360 })) orelse break :jtry_5);
                } else {
                    _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_5; }), "fillRect", .{ left, top, w, h })) orelse break :jtry_5);
                }
                }
                }
                const jsaved_5 = Inheritance.takeException();
                {
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ original })) orelse return);
                }
                Inheritance.restoreException(jsaved_5);
                if (Inheritance.thrown()) return;
            }
            return;
        }
        if (((Inheritance.arrayLength(self.row) orelse return) < w)) {
            JavaRc.store(&self.row, Inheritance.upcast(@TypeOf(self.row), array_N68980: { const array_N68980_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(w) orelse return)) catch unreachable; @memset(array_N68980_array, 0); break :array_N68980 array_N68980_array; }));
        }
        _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.row), (((alpha << 24)) | self.color) })) orelse return);
        {
            var y: i32 = 0;
            while ((y < h)) : (y +%= 1) {
            const jrcl_N69106 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69106);
            var inset: i32 = 0;
            if (circle) {
                const dy: i32 = (y -% @divTrunc(height, @as(i32, 2)));
                if ((Inheritance.abs(dy) >= radius)) {
                    continue;
                }
                const half: i32 = Inheritance.toInteger(i32, @sqrt(((@as(f64, @floatFromInt(radius)) * @as(f64, @floatFromInt(radius))) - (@as(f64, @floatFromInt(dy)) * @as(f64, @floatFromInt(dy))))));
                inset = Inheritance.larger(i32, @as(i32, 0), (@divTrunc(width, @as(i32, 2)) -% half));
            }
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.row), 0, w, (left +% inset), (top +% y), (w -% (@as(i32, 2) *% inset)), 1, true })) orelse return);
            }
        }
    }
};

