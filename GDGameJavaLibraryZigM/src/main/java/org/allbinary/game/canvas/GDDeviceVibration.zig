// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Integer = @import("java/lang/Integer.zig").Integer;
const NumberFormatException = @import("java/lang/NumberFormatException.zig").NumberFormatException;
const Math = @import("java/lang/Math.zig").Math;

// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
pub const GDDeviceVibration = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDDeviceVibration";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pattern: []i32 = &.{},
    index: i32 = 0,
    remaining: i32 = 0,
    pulseCount_Field: i32 = 0,
    lastPulse_Field: i32 = 0,
    pub var output: ?*Output = null;
    pub var platformInstalled: bool = false;
    pub var EMPTY: []i32 = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&output, (Inheritance.jx(Output.create()) orelse return));
        JavaRc.store(&EMPTY, array_N66018: { const array_N66018_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66018_array, 0); break :array_N66018 array_N66018_array; });
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDDeviceVibration");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDDeviceVibration");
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
        JavaRc.store(&this.pattern, GDDeviceVibration.EMPTY);
        
        
        
        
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
    

    pub fn installPlatform(output_: ?*Output) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDDeviceVibration.output, Inheritance.upcast(@TypeOf(GDDeviceVibration.output), output_));
        GDDeviceVibration.platformInstalled = true;
    }
    

    pub fn installDisplay(output_: ?*Output) void {
        if (Self.jclinit()) return Inheritance.none(void);
        if (!GDDeviceVibration.platformInstalled) {
            JavaRc.store(&GDDeviceVibration.output, Inheritance.upcast(@TypeOf(GDDeviceVibration.output), output_));
        }
    }
    

    pub fn pulseCount(self: *Self) i32 {
        return self.pulseCount_Field;
    }
    

    pub fn lastPulse(self: *Self) i32 {
        return self.lastPulse_Field;
    }
    

    pub fn active(self: *Self) bool {
        const JReturn_6 = bool;
        return (self.index < (Inheritance.arrayLength(self.pattern) orelse return Inheritance.none(JReturn_6)));
    }
    

    pub fn stop(self: *Self) void {
        if ((Inheritance.jx(self.active()) orelse return)) {
            _ = (Inheritance.jx((JavaRc.rd(GDDeviceVibration.output) orelse { Inheritance.raiseNull(); return; }).vibrate(0)) orelse return);
        }
        JavaRc.store(&self.pattern, Inheritance.upcast(@TypeOf(self.pattern), GDDeviceVibration.EMPTY));
        self.index = 0;
        self.remaining = 0;
    }
    

    pub fn start(self: *Self, duration: i32) void {
        _ = (Inheritance.jx(self.stop()) orelse return);
        if ((duration > @as(i32, 0))) {
            _ = (Inheritance.jx(self.play(Inheritance.arrayDupe(i32, &[_]i32{ duration }))) orelse return);
        }
    }
    

    pub fn startPattern(self: *Self, text: ?*String) void {
        const parts: []?*String = (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "split", .{ String.literal(","), -1 })) orelse return);
        const values: []i32 = array_N66889: { const array_N66889_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(parts) orelse return)) orelse return)) catch unreachable; @memset(array_N66889_array, 0); break :array_N66889 array_N66889_array; };
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength(parts) orelse return))) : (i +%= 1) {
            const jrcl_N66945 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66945);
            { // try
                jtry_11: {
                _ = value_N66968: { const value_N66968_ja = values; const value_N66968_ji = i; const value_N66968_jv = Inheritance.larger(i32, @as(i32, 0), (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava((Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(parts, i) orelse break :jtry_11).*) orelse { Inheritance.raiseNull(); break :jtry_11; }), "trim", .{  })) orelse break :jtry_11), 10)) orelse break :jtry_11)); (Inheritance.at(value_N66968_ja, value_N66968_ji) orelse break :jtry_11).* = value_N66968_jv; break :value_N66968 {}; };
                }
                if (Inheritance.thrown()) {
                if (Inheritance.caught(NumberFormatException)) |_| {
                return;
                }
                }
                if (Inheritance.thrown()) return;
            }
            }
        }
        _ = (Inheritance.jx(self.stop()) orelse return);
        _ = self.play(values);
    }
    

    pub fn play(self: *Self, values: []i32) void {
        JavaRc.store(&self.pattern, values);
        self.remaining = (Inheritance.at(values, 0) orelse return).*;
        _ = self.advance2(0, true);
    }
    

    pub fn advance(self: *Self, elapsed: i64) void {
        if ((elapsed > @as(i64, 0))) {
            _ = (Inheritance.jx(self.advance2(elapsed, false)) orelse return);
        }
    }
    

    pub fn advance2(self: *Self, elapsed: i64, starting: bool) void {
        if (!(Inheritance.jx(self.active()) orelse return)) {
            return;
        }
        const previous: i32 = self.index;
        var delta: i64 = Inheritance.larger(i64, @as(i64, @as(i64, 0)), elapsed);
        while (((Inheritance.jx(self.active()) orelse return) and (delta >= @as(i64, self.remaining)))) {
            const jrcl_N67814 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67814);
            delta = (delta -% @as(i64, self.remaining));
            self.index +%= 1;
            if ((Inheritance.jx(self.active()) orelse return)) {
                self.remaining = (Inheritance.at(self.pattern, self.index) orelse return).*;
            }
        }
        if (!(Inheritance.jx(self.active()) orelse return)) {
            return;
        }
        self.remaining = (self.remaining -% Inheritance.number(i32, delta));
        if (((((self.index & @as(i32, 1))) == @as(i32, 0)) and (((previous != self.index) or starting)))) {
            self.pulseCount_Field +%= 1;
            self.lastPulse_Field = (Inheritance.at(self.pattern, self.index) orelse return).*;
            _ = (Inheritance.jx((JavaRc.rd(GDDeviceVibration.output) orelse { Inheritance.raiseNull(); return; }).vibrate(self.remaining)) orelse return);
        }
    }
    pub const Output = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Output";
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
        

        pub fn vibrate(self: *Self1, milliseconds: i32) void {
            _ = milliseconds;
            _ = &self;
        }
    };
};

