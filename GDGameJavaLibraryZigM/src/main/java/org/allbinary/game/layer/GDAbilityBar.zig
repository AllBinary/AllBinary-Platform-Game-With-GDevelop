// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const Integer = @import("java/lang/Integer.zig").Integer;
const Long = @import("java/lang/Long.zig").Long;
const Character = @import("java/lang/Character.zig").Character;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const IllegalStateException = @import("java/lang/IllegalStateException.zig").IllegalStateException;
const Math = @import("java/lang/Math.zig").Math;

// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
pub const GDAbilityBar = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDAbilityBar";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    slots: ?*ArrayList = null,
    icons: ?*ArrayList = null,
    startX: i32 = 0,
    startY: i32 = 0,
    stepX: i32 = 0,
    stepY: i32 = 0,
    size: i32 = 0,
    width: i32 = 0,
    height: i32 = 0,
    stride: i32 = 0,
    pixels: []i32 = &.{},
    useKeys: bool = false,
    time: i64 = 0,
    pub var EMPTY: ?*GDAbilityBar = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDAbilityBar.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDAbilityBar");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDAbilityBar");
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
        JavaRc.store(&this.slots, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.icons, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
        
        
        
        
        
        
        JavaRc.store(&this.pixels, array_N66062: { const array_N66062_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66062_array, 0); break :array_N66062 array_N66062_array; });
        
        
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
        this.initFields(); if (Inheritance.thrown()) return;
    }
    

    pub fn create10(atlas: ?*String, names: ?*String, width: i32, height: i32, x: i32, y: i32, size: i32, spacing: i32, vertical: bool, keys_: bool) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit10(atlas, names, width, height, x, y, size, spacing, vertical, keys_);
        return this;
    }

    pub fn jinit10(this: *Self, atlas: ?*String, names: ?*String, width: i32, height: i32, x: i32, y: i32, size: i32, spacing: i32, vertical: bool, keys_: bool) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        this.width = width;
        this.height = height;
        this.startX = x;
        this.startY = y;
        this.size = size;
        this.stepX = (if (vertical) @as(i32, 0) else (size +% spacing));
        this.stepY = (if (vertical) (size +% spacing) else @as(i32, 0));
        this.useKeys = keys_;
        for ((Inheritance.notNull((Inheritance.jx(Inheritance.call((names orelse { Inheritance.raiseNull(); return; }), "split", .{ String.literal(",") })) orelse return)) orelse return)) |icon| {
            const jrcl_N67728 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67728);
            _ = JavaRc.rd(icon);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(this.icons) orelse { Inheritance.raiseNull(); return; }), "add", .{ icon })) orelse return);
        }
        const image: ?*Image = Inheritance.upcast(?*Image, (Inheritance.jx(GDWorldImage.load(atlas)) orelse return));
        this.stride = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
        JavaRc.store(&this.pixels, Inheritance.upcast(@TypeOf(this.pixels), array_N67993: { const array_N67993_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((this.stride *% (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return))) orelse return)) catch unreachable; @memset(array_N67993_array, 0); break :array_N67993 array_N67993_array; }));
        _ = jcall_N68061: { const jcall_N68061_jo = image; const jcall_N68061_ja = .{ JavaRc.rd(this.pixels), 0, this.stride, 0, 0, this.stride, (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return) }; break :jcall_N68061 Inheritance.call((jcall_N68061_jo orelse { Inheritance.raiseNull(); return; }), "getRGB", jcall_N68061_ja); };
    }
    

    pub fn slot(self: *Self, id: ?*String) ?*Slot {
        const JReturn_7 = ?*Slot;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Slot, JavaRc.rd(self.slots))) orelse return Inheritance.none(JReturn_7))) |slot_| {
            const jrcl_N68422 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68422);
            _ = JavaRc.rd(slot_);
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd((slot_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }).id) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "equals", .{ id })) orelse return Inheritance.none(JReturn_7))) {
                return JavaRc.hold(jrcl_N68422 - 1, Inheritance.upcast(?*Slot, slot_));
            }
        }
        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Unknown ability "), id) })) orelse return Inheritance.none(JReturn_7))); return Inheritance.none(JReturn_7); }
    }
    

    pub fn add(self: *Self, id: ?*String, name: ?*String, icon: ?*String, key_: ?*String, seconds: f64, maximum: i32) void {
        if (Object.same(self, JavaRc.rd(GDAbilityBar.EMPTY))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalStateException, "create1", .{ String.literal("Uninitialized ability bar") })) orelse return)); return; }
        }
        var found: bool = false;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Slot, JavaRc.rd(self.slots))) orelse return)) |existing| {
            const jrcl_N68762 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68762);
            _ = JavaRc.rd(existing);
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd((existing orelse { Inheritance.raiseNull(); return; }).id) orelse { Inheritance.raiseNull(); return; }), "equals", .{ id })) orelse return)) {
                found = true;
                break;
            }
        }
        const slot_: ?*Slot = Inheritance.upcast(?*Slot, (if (found) Inheritance.toObject((Inheritance.jx(self.slot(id)) orelse return)) else Inheritance.toObject((Inheritance.jx(Slot.create()) orelse return))));
        JavaRc.store(&(slot_ orelse { Inheritance.raiseNull(); return; }).id, Inheritance.upcast(@TypeOf((slot_ orelse { Inheritance.raiseNull(); return; }).id), id));
        JavaRc.store(&(slot_ orelse { Inheritance.raiseNull(); return; }).name, Inheritance.upcast(@TypeOf((slot_ orelse { Inheritance.raiseNull(); return; }).name), name));
        JavaRc.store(&(slot_ orelse { Inheritance.raiseNull(); return; }).key_Field, Inheritance.upcast(@TypeOf((slot_ orelse { Inheritance.raiseNull(); return; }).key_Field), key_));
        _ = value_N69140: { const value_N69140_jo = slot_; const value_N69140_jv = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.icons) orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ icon })) orelse return); Inheritance.fieldPointer((value_N69140_jo orelse { Inheritance.raiseNull(); return; }), "icon").* = value_N69140_jv; break :value_N69140 {}; };
        if (((slot_ orelse { Inheritance.raiseNull(); return; }).icon < @as(i32, 0))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Missing ability icon "), icon) })) orelse return)); return; }
        }
        _ = value_N69304: { const value_N69304_jo = slot_; const value_N69304_jv = Inheritance.larger(i64, @as(i64, @as(i64, 0)), Inheritance.rounded(i64, (seconds * @as(f64, @floatFromInt(@as(i32, 1000)))))); Inheritance.fieldPointer((value_N69304_jo orelse { Inheritance.raiseNull(); return; }), "interval").* = value_N69304_jv; break :value_N69304 {}; };
        _ = value_N69414: { const value_N69414_jo = slot_; const value_N69414_jv = Inheritance.larger(i32, @as(i32, 0), maximum); Inheritance.fieldPointer((value_N69414_jo orelse { Inheritance.raiseNull(); return; }), "maximum").* = value_N69414_jv; break :value_N69414 {}; };
        _ = (Inheritance.jx((slot_ orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        if (!found) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "add", .{ slot_ })) orelse return);
        }
    }
    

    pub fn reset(self: *Self) void {
        for ((Inheritance.jx(Inheritance.forEachItems(?*Slot, JavaRc.rd(self.slots))) orelse return)) |item| {
            const jrcl_N69752 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69752);
            _ = JavaRc.rd(item);
            _ = (Inheritance.jx((item orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        }
    }
    

    pub fn lock(self: *Self, id: ?*String, locked_: bool) void {
        ((Inheritance.jx(self.slot(id)) orelse return) orelse { Inheritance.raiseNull(); return; }).locked_Field = locked_;
    }
    

    pub fn highlight(self: *Self, id: ?*String, active: bool) void {
        ((Inheritance.jx(self.slot(id)) orelse return) orelse { Inheritance.raiseNull(); return; }).highlighted = active;
    }
    

    pub fn triggered(self: *Self, id: ?*String) bool {
        const JReturn_15 = bool;
        return ((Inheritance.jx(self.slot(id)) orelse return Inheritance.none(JReturn_15)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).triggered_Field;
    }
    

    pub fn locked(self: *Self, id: ?*String) bool {
        const JReturn_16 = bool;
        return ((Inheritance.jx(self.slot(id)) orelse return Inheritance.none(JReturn_16)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).locked_Field;
    }
    

    pub fn charges(self: *Self, id: ?*String) i32 {
        const JReturn_17 = i32;
        return ((Inheritance.jx(self.slot(id)) orelse return Inheritance.none(JReturn_17)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).charges_Field;
    }
    

    pub fn count(self: *Self) i32 {
        const JReturn_18 = i32;
        return Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "size", .{  });
    }
    

    pub fn key(self: *Self, index: i32) ?*String {
        const JReturn_19 = ?*String;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd((Inheritance.cast(?*Slot, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "get", .{ index })) orelse return Inheritance.none(JReturn_19))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }).key_Field)));
    }
    

    pub fn keys(self: *Self) bool {
        return self.useKeys;
    }
    

    pub fn remaining(self: *Self, id: ?*String) i64 {
        const JReturn_21 = i64;
        return Inheritance.larger(i64, @as(i64, 0), (((Inheritance.jx(self.slot(id)) orelse return Inheritance.none(JReturn_21)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).deadline -% self.time));
    }
    

    pub fn begin(self: *Self, now: i64) void {
        self.time = now;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Slot, JavaRc.rd(self.slots))) orelse return)) |item| {
            const jrcl_N70880 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70880);
            _ = JavaRc.rd(item);
            _ = (Inheritance.jx((item orelse { Inheritance.raiseNull(); return; }).advance(now)) orelse return);
        }
    }
    

    pub fn input(self: *Self, index: i32, held: bool, pressed: bool) void {
        const slot_: ?*Slot = Inheritance.upcast(?*Slot, Inheritance.cast(?*Slot, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)));
        if ((pressed or ((held and !(slot_ orelse { Inheritance.raiseNull(); return; }).held)))) {
            _ = (Inheritance.jx((slot_ orelse { Inheritance.raiseNull(); return; }).trigger(self.time)) orelse return);
        }
        (slot_ orelse { Inheritance.raiseNull(); return; }).held = held;
    }
    

    pub fn at(self: *Self, x: i32, y: i32) i32 {
        const JReturn_25 = i32;
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_25); }), "size", .{  })) orelse return Inheritance.none(JReturn_25)))) : (index +%= 1) {
            const dx: i32 = ((x -% self.startX) -% (index *% self.stepX));
            const dy: i32 = ((y -% self.startY) -% (index *% self.stepY));
            if (((((dx >= @as(i32, 0)) and (dx < self.size)) and (dy >= @as(i32, 0))) and (dy < self.size))) {
                return index;
            }
            }
        }
        return -1;
    }
    

    pub fn click(self: *Self, x1: i32, y1: i32, x2: i32, y2: i32) void {
        const index: i32 = (Inheritance.jx(self.at(x1, y1)) orelse return);
        if (((index >= @as(i32, 0)) and (index == (Inheritance.jx(self.at(x2, y2)) orelse return)))) {
            _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*Slot, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "trigger", .{ self.time })) orelse return);
        }
    }
    

    pub fn draw(self: *Self, graphics: ?*Graphics, index: i32, x: i32, y: i32, rows: i32) void {
        const start: i32 = (self.size -% rows);
        if ((rows > @as(i32, 0))) {
            const offset: i32 = (((((self.height +% (@divTrunc(index, @as(i32, 4)) *% self.size)) +% start)) *% self.stride) +% (@rem(index, @as(i32, 4)) *% self.size));
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), offset, self.stride, x, (y +% start), self.size, rows, true })) orelse return);
        }
    }
    

    pub fn label(self: *Self, graphics: ?*Graphics, value: ?*String, kind: i32, x: i32, y: i32) void {
        const first: i32 = (self.height +% (self.size *% (@divTrunc((((Inheritance.jx(Inheritance.call((JavaRc.rd(self.icons) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) +% @as(i32, 6))), @as(i32, 4)))));
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))) : (i +%= 1) {
            const jrcl_N73001 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73001);
            const glyph: i32 = (Inheritance.jx(Inheritance.call(String.literal("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ").?, "indexOf", .{ (Inheritance.jx(std.ascii.toUpper(@intCast((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "charAt", .{ i })) orelse return)))) orelse return) })) orelse return);
            if ((glyph < @as(i32, 0))) {
                continue;
            }
            const offset: i32 = ((((first +% (((kind +% @divTrunc(glyph, @as(i32, 10)))) *% @as(i32, 30)))) *% self.stride) +% (@rem(glyph, @as(i32, 10)) *% @as(i32, 28)));
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), offset, self.stride, (x +% (i *% @as(i32, 16))), y, 28, 30, true })) orelse return);
            }
        }
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), 0, self.stride, x, y, self.width, self.height, true })) orelse return);
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) : (index +%= 1) {
            const jrcl_N73829 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73829);
            const slot_: ?*Slot = Inheritance.upcast(?*Slot, Inheritance.cast(?*Slot, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)));
            const left: i32 = ((x +% self.startX) +% (index *% self.stepX));
            const top: i32 = ((y +% self.startY) +% (index *% self.stepY));
            _ = (Inheritance.jx(self.draw(graphics, (slot_ orelse { Inheritance.raiseNull(); return; }).icon, left, top, self.size)) orelse return);
            if ((slot_ orelse { Inheritance.raiseNull(); return; }).highlighted) {
                _ = (Inheritance.jx(self.draw(graphics, ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.icons) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) +% @as(i32, 1)), left, top, self.size)) orelse return);
            }
            if ((slot_ orelse { Inheritance.raiseNull(); return; }).locked_Field) {
                _ = (Inheritance.jx(self.draw(graphics, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.icons) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return), left, top, self.size)) orelse return);
            }
            const remaining_: i64 = Inheritance.larger(i64, @as(i64, 0), ((slot_ orelse { Inheritance.raiseNull(); return; }).deadline -% self.time));
            if (((remaining_ > @as(i64, 0)) and ((slot_ orelse { Inheritance.raiseNull(); return; }).interval > @as(i64, 0)))) {
                _ = (Inheritance.jx(self.draw(graphics, ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.icons) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) +% @as(i32, 2)), left, top, Inheritance.number(i32, Inheritance.smaller(i64, @as(i64, self.size), (Inheritance.quotient(i64, (remaining_ *% @as(i64, self.size)), (slot_ orelse { Inheritance.raiseNull(); return; }).interval) orelse return))))) orelse return);
                _ = (Inheritance.jx(self.label(graphics, (Inheritance.jx(String.valueOf(@divTrunc(((remaining_ +% @as(i64, 999))), @as(i64, 1000)))) orelse return), 5, ((left +% @divTrunc(self.size, @as(i32, 2))) -% @as(i32, 14)), ((top +% @divTrunc(self.size, @as(i32, 2))) -% @as(i32, 12)))) orelse return);
            }
            if (self.useKeys) {
                _ = (Inheritance.jx(self.label(graphics, JavaRc.rd((slot_ orelse { Inheritance.raiseNull(); return; }).key_Field), 0, left, (top -% @as(i32, 3)))) orelse return);
            }
            if (((slot_ orelse { Inheritance.raiseNull(); return; }).maximum > @as(i32, 0))) {
                _ = (Inheritance.jx(self.label(graphics, (Inheritance.jx(String.valueOf((slot_ orelse { Inheritance.raiseNull(); return; }).charges_Field)) orelse return), 4, ((left +% self.size) -% @as(i32, 29)), ((top +% self.size) -% @as(i32, 31)))) orelse return);
            }
            }
        }
    }
    pub const Slot = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.Slot";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        id: ?*String = null,
        name: ?*String = null,
        key_Field: ?*String = null,
        icon: i32 = 0,
        interval: i64 = 0,
        deadline: i64 = 0,
        maximum: i32 = 0,
        charges_Field: i32 = 0,
        locked_Field: bool = false,
        highlighted: bool = false,
        triggered_Field: bool = false,
        held: bool = false,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.id, String.literal(""));
            JavaRc.store(&this.name, String.literal(""));
            JavaRc.store(&this.key_Field, String.literal(""));
            
            
            
            
            
            
            
            
            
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
        

        pub fn reset(self: *Self1) void {
            self.deadline = 0;
            self.charges_Field = self.maximum;
        }
        

        pub fn advance(self: *Self1, now: i64) void {
            self.triggered_Field = false;
            if (((self.deadline == @as(i64, 0)) or (self.deadline > now))) {
                return;
            }
            if (((self.maximum > @as(i32, 0)) and (self.charges_Field < self.maximum))) {
                self.charges_Field +%= 1;
            }
            self.deadline = (if ((self.charges_Field < self.maximum)) (now +% self.interval) else 0);
        }
        

        pub fn trigger(self: *Self1, now: i64) void {
            if (((self.locked_Field or self.triggered_Field) or ((if ((self.maximum == @as(i32, 0))) (self.deadline > now) else (self.charges_Field == @as(i32, 0)))))) {
                return;
            }
            if ((self.maximum > @as(i32, 0))) {
                self.charges_Field -%= 1;
            }
            if (((self.interval > @as(i64, 0)) and (self.deadline == @as(i64, 0)))) {
                self.deadline = (now +% self.interval);
            }
            self.triggered_Field = true;
        }
    };
};

