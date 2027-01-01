// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const IllegalStateException = @import("java/lang/IllegalStateException.zig").IllegalStateException;
const Math = @import("java/lang/Math.zig").Math;

// Clockwise phase follows the four edge durations, with a movable origin. 
pub const GDRectanglePath = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDRectanglePath";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    left: f64 = 0.0,
    right: f64 = 0.0,
    top: f64 = 0.0,
    bottom: f64 = 0.0,
    horizontal: f64 = 0.0,
    vertical: f64 = 0.0,
    progress: f64 = 0.0,
    easing: ?*String = null,
    previousX: i32 = 0,
    previousY: i32 = 0,
    clockwise: bool = false,
    pub var EMPTY: ?*GDRectanglePath = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDRectanglePath.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDRectanglePath");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDRectanglePath");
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
        
        
        
        
        
        
        
        JavaRc.store(&this.easing, String.literal(""));
        
        
        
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
    

    pub fn create8(layer: ?*GDGameLayer, width: f64, height: f64, horizontal: f64, vertical: f64, clockwise: bool, corner_: ?*String, easing: ?*String) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit8(layer, width, height, horizontal, vertical, clockwise, corner_, easing);
        return this;
    }

    pub fn jinit8(this: *Self, layer: ?*GDGameLayer, width: f64, height: f64, horizontal: f64, vertical: f64, clockwise: bool, corner_: ?*String, easing: ?*String) void {
        _ = &this;
        this.initFields();
        this.previousX = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return);
        this.previousY = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return);
        this.left = (@as(f64, @floatFromInt(this.previousX)) - ((if ((Inheritance.jx(Inheritance.call((corner_ orelse { Inheritance.raiseNull(); return; }), "contains", .{ String.literal("right") })) orelse return)) width else @as(f64, @floatFromInt(@as(i32, 0))))));
        this.top = (@as(f64, @floatFromInt(this.previousY)) - ((if ((Inheritance.jx(Inheritance.call((corner_ orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("Bottom") })) orelse return)) height else @as(f64, @floatFromInt(@as(i32, 0))))));
        this.right = (this.left + width);
        this.bottom = (this.top + height);
        this.horizontal = Inheritance.larger(f64, @as(f64, 0.001), horizontal);
        this.vertical = Inheritance.larger(f64, @as(f64, 0.001), vertical);
        this.clockwise = clockwise;
        JavaRc.store(&this.easing, easing);
        _ = this.corner(corner_);
    }
    

    pub fn duration(self: *Self) f64 {
        return (@as(f64, @floatFromInt(@as(i32, 2))) * ((self.horizontal + self.vertical)));
    }
    

    pub fn nearestCorner(self: *Self, x: f64, y: f64) void {
        const rightSide: bool = (Inheritance.abs((self.right - x)) < Inheritance.abs((self.left - x)));
        const bottomSide: bool = (Inheritance.abs((self.bottom - y)) < Inheritance.abs((self.top - y)));
        if (bottomSide) {
            _ = (Inheritance.jx(Inheritance.call(self, "corner", .{ (if (rightSide) String.literal("Bottom-right corner") else String.literal("Bottom-left corner")) })) orelse return);
        } else {
            _ = (Inheritance.jx(Inheritance.call(self, "corner", .{ (if (rightSide) String.literal("Top-right corner") else String.literal("Top-left corner")) })) orelse return);
        }
    }
    

    pub fn corner(self: *Self, corner_: ?*String) void {
        {
            const jselector_6 = corner_;
            const jcase_6: usize = if (Object.equals(Object.of(jselector_6), String.literal("Top-right corner"))) 0 else if (Object.equals(Object.of(jselector_6), String.literal("Bottom-right corner"))) 1 else if (Object.equals(Object.of(jselector_6), String.literal("Bottom-left corner"))) 2 else 3;
            if (jcase_6 == 0) {
                self.progress = (self.horizontal / (Inheritance.jx(self.duration()) orelse return));
                
            }
            if (jcase_6 == 1) {
                self.progress = 0.5;
                
            }
            if (jcase_6 == 2) {
                self.progress = (@as(f64, 0.5) + (self.horizontal / (Inheritance.jx(self.duration()) orelse return)));
                
            }
            if (jcase_6 == 3) {
                self.progress = @as(f64, @floatFromInt(@as(i32, 0)));
            }
        }
    }
    

    pub fn edge(self: *Self) i32 {
        const JReturn_7 = i32;
        const t: f64 = (self.progress * (Inheritance.jx(self.duration()) orelse return Inheritance.none(JReturn_7)));
        if ((t < self.horizontal)) {
            return 0;
        }
        if ((t < (self.horizontal + self.vertical))) {
            return 1;
        }
        if ((t < ((@as(f64, @floatFromInt(@as(i32, 2))) * self.horizontal) + self.vertical))) {
            return 2;
        }
        return 3;
    }
    

    pub fn matches(self: *Self, condition: ?*String) bool {
        const JReturn_8 = bool;
        const edge_: i32 = (Inheritance.jx(self.edge()) orelse return Inheritance.none(JReturn_8));
        const moving: i32 = @rem(((edge_ +% ((if (self.clockwise) @as(i32, 0) else @as(i32, 2))))), @as(i32, 4));
        {
            const jselector_9 = condition;
            const jcase_9: usize = if (Object.equals(Object.of(jselector_9), String.literal("IsMovingClockwise"))) 0 else if (Object.equals(Object.of(jselector_9), String.literal("IsMovingRight"))) 1 else if (Object.equals(Object.of(jselector_9), String.literal("IsMovingDown"))) 2 else if (Object.equals(Object.of(jselector_9), String.literal("IsMovingLeft"))) 3 else if (Object.equals(Object.of(jselector_9), String.literal("IsMovingUp"))) 4 else if (Object.equals(Object.of(jselector_9), String.literal("IsOnTop"))) 5 else if (Object.equals(Object.of(jselector_9), String.literal("IsOnRight"))) 6 else if (Object.equals(Object.of(jselector_9), String.literal("IsOnBottom"))) 7 else if (Object.equals(Object.of(jselector_9), String.literal("IsOnLeft"))) 8 else 9;
            if (jcase_9 == 0) {
                return self.clockwise;
            }
            if (jcase_9 == 1) {
                return (moving == @as(i32, 0));
            }
            if (jcase_9 == 2) {
                return (moving == @as(i32, 1));
            }
            if (jcase_9 == 3) {
                return (moving == @as(i32, 2));
            }
            if (jcase_9 == 4) {
                return (moving == @as(i32, 3));
            }
            if (jcase_9 == 5) {
                return (edge_ == @as(i32, 0));
            }
            if (jcase_9 == 6) {
                return (edge_ == @as(i32, 1));
            }
            if (jcase_9 == 7) {
                return (edge_ == @as(i32, 2));
            }
            if (jcase_9 == 8) {
                return (edge_ == @as(i32, 3));
            }
            if (jcase_9 == 9) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ condition })) orelse return Inheritance.none(JReturn_8))); return Inheritance.none(JReturn_8); }
            }
            unreachable;
        }
    }
    

    pub fn value(self: *Self, property: ?*String) f64 {
        const JReturn_10 = f64;
        {
            const jselector_11 = property;
            const jcase_11: usize = if (Object.equals(Object.of(jselector_11), String.literal("HorizontalEdgeDuration"))) 0 else if (Object.equals(Object.of(jselector_11), String.literal("VerticalEdgeDuration"))) 1 else if (Object.equals(Object.of(jselector_11), String.literal("Left"))) 2 else if (Object.equals(Object.of(jselector_11), String.literal("Right"))) 3 else if (Object.equals(Object.of(jselector_11), String.literal("Top"))) 4 else if (Object.equals(Object.of(jselector_11), String.literal("Bottom"))) 5 else if (Object.equals(Object.of(jselector_11), String.literal("Width"))) 6 else if (Object.equals(Object.of(jselector_11), String.literal("Height"))) 7 else if (Object.equals(Object.of(jselector_11), String.literal("LoopDuration"))) 8 else if (Object.equals(Object.of(jselector_11), String.literal("CurrentTime"))) 9 else 10;
            if (jcase_11 == 0) {
                return self.horizontal;
            }
            if (jcase_11 == 1) {
                return self.vertical;
            }
            if (jcase_11 == 2) {
                return self.left;
            }
            if (jcase_11 == 3) {
                return self.right;
            }
            if (jcase_11 == 4) {
                return self.top;
            }
            if (jcase_11 == 5) {
                return self.bottom;
            }
            if (jcase_11 == 6) {
                return (self.right - self.left);
            }
            if (jcase_11 == 7) {
                return (self.bottom - self.top);
            }
            if (jcase_11 == 8) {
                return self.duration();
            }
            if (jcase_11 == 9) {
                return (self.progress * (Inheritance.jx(self.duration()) orelse return Inheritance.none(JReturn_10)));
            }
            if (jcase_11 == 10) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ property })) orelse return Inheritance.none(JReturn_10))); return Inheritance.none(JReturn_10); }
            }
            unreachable;
        }
    }
    

    pub fn toggle(self: *Self) void {
        self.clockwise = !self.clockwise;
    }
    

    pub fn set(self: *Self, property: ?*String, value_: f64) void {
        {
            const jselector_14 = property;
            const jcase_14: usize = if (Object.equals(Object.of(jselector_14), String.literal("SetLeft"))) 0 else if (Object.equals(Object.of(jselector_14), String.literal("SetRight"))) 1 else if (Object.equals(Object.of(jselector_14), String.literal("SetTop"))) 2 else if (Object.equals(Object.of(jselector_14), String.literal("SetBottom"))) 3 else if (Object.equals(Object.of(jselector_14), String.literal("SetHorizontalEdgeDuration"))) 4 else if (Object.equals(Object.of(jselector_14), String.literal("SetVerticalEdgeDuration"))) 5 else 6;
            if (jcase_14 == 0) {
                self.left = value_;
                
            }
            if (jcase_14 == 1) {
                self.right = value_;
                
            }
            if (jcase_14 == 2) {
                self.top = value_;
                
            }
            if (jcase_14 == 3) {
                self.bottom = value_;
                
            }
            if (jcase_14 == 4) {
                self.horizontal = Inheritance.larger(f64, @as(f64, 0.001), value_);
                
            }
            if (jcase_14 == 5) {
                self.vertical = Inheritance.larger(f64, @as(f64, 0.001), value_);
                
            }
            if (jcase_14 == 6) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ property })) orelse return)); return; }
            }
        }
    }
    

    pub fn ease(self: *Self, t: f64) f64 {
        const JReturn_15 = f64;
        if ((Inheritance.jx(Inheritance.call(String.literal("easeInOutSine").?, "equals", .{ JavaRc.rd(self.easing) })) orelse return Inheritance.none(JReturn_15))) {
            return (((@as(f64, @floatFromInt(@as(i32, 1))) - @cos((@as(f64, std.math.pi) * t)))) * @as(f64, 0.5));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("easeInOutBack").?, "equals", .{ JavaRc.rd(self.easing) })) orelse return Inheritance.none(JReturn_15))) {
            const s: f64 = (@as(f64, 1.70158) * @as(f64, 1.525));
            const x: f64 = (if ((t < @as(f64, 0.5))) (@as(f64, @floatFromInt(@as(i32, 2))) * t) else ((@as(f64, @floatFromInt(@as(i32, 2))) * t) - @as(f64, @floatFromInt(@as(i32, 2)))));
            return (if ((t < @as(f64, 0.5))) (((x * x) * (((((s + @as(f64, @floatFromInt(@as(i32, 1))))) * x) - s))) / @as(f64, @floatFromInt(@as(i32, 2)))) else (((((x * x) * (((((s + @as(f64, @floatFromInt(@as(i32, 1))))) * x) + s))) + @as(f64, @floatFromInt(@as(i32, 2))))) / @as(f64, @floatFromInt(@as(i32, 2)))));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("easeInOutQuad").?, "equals", .{ JavaRc.rd(self.easing) })) orelse return Inheritance.none(JReturn_15))) {
            return (if ((t < @as(f64, 0.5))) ((@as(f64, @floatFromInt(@as(i32, 2))) * t) * t) else (@as(f64, @floatFromInt(@as(i32, 1))) - ((@as(f64, @floatFromInt(@as(i32, 2))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t)))));
        }
        return t;
    }
    

    // throws Exception
    pub fn step(self: *Self, layer: ?*GDGameLayer, millis: i64) void {
        if (Object.same(self, JavaRc.rd(GDRectanglePath.EMPTY))) {
            return;
        }
        const dx: i32 = ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) -% self.previousX);
        const dy: i32 = ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) -% self.previousY);
        self.left = (self.left + @as(f64, @floatFromInt(dx)));
        self.right = (self.right + @as(f64, @floatFromInt(dx)));
        self.top = (self.top + @as(f64, @floatFromInt(dy)));
        self.bottom = (self.bottom + @as(f64, @floatFromInt(dy)));
        const time: f64 = ((Inheritance.jx(self.duration()) orelse return) * self.progress);
        const edge_: i32 = (Inheritance.jx(self.edge()) orelse return);
        var x: f64 = self.left;
        var y: f64 = self.top;
        const width: f64 = (self.right - self.left);
        const height: f64 = (self.bottom - self.top);
        switch (edge_) {
            0 => {
                x = (x + (width * (Inheritance.jx(self.ease((time / self.horizontal))) orelse return)));
                
            },
            1 => {
                x = self.right;
                y = (y + (height * (Inheritance.jx(self.ease((((time - self.horizontal)) / self.vertical))) orelse return)));
                
            },
            2 => {
                y = self.bottom;
                x = (self.right - (width * (Inheritance.jx(self.ease(((((time - self.horizontal) - self.vertical)) / self.horizontal))) orelse return)));
                
            },
            3 => {
                y = (self.bottom - (height * (Inheritance.jx(self.ease(((((time - (@as(f64, @floatFromInt(@as(i32, 2))) * self.horizontal)) - self.vertical)) / self.vertical))) orelse return)));
                
            },
            else => {
                { Inheritance.throwObject((Inheritance.jx(IllegalStateException.create()) orelse return)); return; }
            },
        }
        self.previousX = Inheritance.number(i32, Inheritance.rounded(i64, x));
        self.previousY = Inheritance.number(i32, Inheritance.rounded(i64, y));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "setX", .{ self.previousX })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "setY", .{ self.previousY })) orelse return);
        _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).updatePosition()) orelse return);
        self.progress = (self.progress + (@as(f64, @floatFromInt((@as(i64, ((if (self.clockwise) @as(i32, 1) else -1))) *% millis))) / ((@as(f64, @floatFromInt(@as(i32, 1000))) * (Inheritance.jx(self.duration()) orelse return)))));
        self.progress = (self.progress - @floor(self.progress));
    }
};

