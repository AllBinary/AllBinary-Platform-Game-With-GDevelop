// Generated Code Do Not Modify
// package org.allbinary.game.layout

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Double = @import("java/lang/Double.zig").Double;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

// Playback clock for an imported silent clip with equally sized strips of video frames. 
pub const GDVideoTimeline = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDVideoTimeline";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    frames: i32 = 0,
    stripSize: i32 = 0,
    rate: f64 = 0.0,
    time_Field: f64 = 0.0,
    playing_Field: bool = false,
    loop_Field: bool = false,
    muted_Field: bool = false,
    toggleHeld: bool = false,
    playingAtToggle: bool = false,
    volume_Field: f64 = 0.0,
    pub var EMPTY: ?*GDVideoTimeline = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDVideoTimeline.create5(0, 1, @as(f64, @floatFromInt(@as(i32, 1))), false, @as(f64, @floatFromInt(@as(i32, 0))))) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layout.GDVideoTimeline");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layout.GDVideoTimeline");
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
    

    pub fn create5(frames: i32, stripSize: i32, rate: f64, loop_: bool, volume_: f64) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit5(frames, stripSize, rate, loop_, volume_);
        return this;
    }

    pub fn jinit5(this: *Self, frames: i32, stripSize: i32, rate: f64, loop_: bool, volume_: f64) void {
        _ = &this;
        this.initFields();
        if ((((frames < @as(i32, 0)) or (stripSize < @as(i32, 1))) or !((rate > @as(f64, @floatFromInt(@as(i32, 0))))))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Invalid video dimensions") })) orelse return)); return; }
        }
        this.frames = frames;
        this.stripSize = stripSize;
        this.rate = rate;
        this.loop_Field = loop_;
        this.volume_Field = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 100))), volume_));
    }
    

    pub fn toggleRequested(self: *Self, down: bool) bool {
        const edge: bool = ((down and !self.toggleHeld) and (self.frames > @as(i32, 0)));
        if (edge) {
            self.playingAtToggle = self.playing_Field;
        }
        self.toggleHeld = (down and (self.frames > @as(i32, 0)));
        return edge;
    }
    

    pub fn play(self: *Self) void {
        if ((self.frames == @as(i32, 0))) {
            return;
        }
        if ((self.time_Field >= (Inheritance.jx(self.duration()) orelse return))) {
            self.time_Field = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        self.playing_Field = true;
    }
    

    pub fn pause(self: *Self) void {
        self.playing_Field = false;
    }
    

    pub fn playing(self: *Self) bool {
        return self.playing_Field;
    }
    

    pub fn wasPlaying(self: *Self) bool {
        return self.playingAtToggle;
    }
    

    pub fn looping(self: *Self) bool {
        return self.loop_Field;
    }
    

    pub fn muted(self: *Self) bool {
        return self.muted_Field;
    }
    

    pub fn loop(self: *Self, enabled: bool) void {
        if ((self.frames > @as(i32, 0))) {
            self.loop_Field = enabled;
        }
    }
    

    pub fn mute(self: *Self, enabled: bool) void {
        if ((self.frames > @as(i32, 0))) {
            self.muted_Field = enabled;
        }
    }
    

    pub fn volume1(self: *Self, value: f64) void {
        if ((self.frames > @as(i32, 0))) {
            self.volume_Field = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 100))), value));
        }
    }
    

    pub fn volume(self: *Self) f64 {
        return self.volume_Field;
    }
    

    pub fn duration(self: *Self) f64 {
        return (@as(f64, @floatFromInt(self.frames)) / self.rate);
    }
    

    pub fn time(self: *Self) f64 {
        return self.time_Field;
    }
    

    pub fn seek(self: *Self, seconds: f64) void {
        if (((self.frames > @as(i32, 0)) and !(Inheritance.jx(std.math.isNan(seconds)) orelse return))) {
            self.time_Field = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, (Inheritance.jx(self.duration()) orelse return), seconds));
        }
    }
    

    pub fn advance(self: *Self, milliseconds: i64) void {
        if ((!self.playing_Field or (milliseconds <= @as(i64, 0)))) {
            return;
        }
        self.time_Field = (self.time_Field + (@as(f64, @floatFromInt(milliseconds)) * @as(f64, 0.001)));
        if ((self.time_Field >= (Inheritance.jx(self.duration()) orelse return))) {
            if (self.loop_Field) {
                self.time_Field = Inheritance.floatRemainder(f64, self.time_Field, (Inheritance.jx(self.duration()) orelse return));
            } else {
                self.time_Field = (Inheritance.jx(self.duration()) orelse return);
                self.playing_Field = false;
            }
        }
    }
    

    pub fn frame(self: *Self) i32 {
        return Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, (self.frames -% @as(i32, 1)), Inheritance.toInteger(i32, ((self.time_Field * self.rate)))));
    }
    

    pub fn strip(self: *Self) i32 {
        const JReturn_18 = i32;
        return (Inheritance.quotient(i32, (Inheritance.jx(self.frame()) orelse return Inheritance.none(JReturn_18)), self.stripSize) orelse return Inheritance.none(JReturn_18));
    }
    

    pub fn offset(self: *Self) i32 {
        const JReturn_19 = i32;
        return (Inheritance.remainder(i32, (Inheritance.jx(self.frame()) orelse return Inheritance.none(JReturn_19)), self.stripSize) orelse return Inheritance.none(JReturn_19));
    }
};

