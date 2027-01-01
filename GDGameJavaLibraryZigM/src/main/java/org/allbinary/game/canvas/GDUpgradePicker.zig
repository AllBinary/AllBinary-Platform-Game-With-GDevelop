// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDSettingsDialog = @import("org/allbinary/game/canvas/GDSettingsDialog.zig").GDSettingsDialog;
const Math = @import("java/lang/Math.zig").Math;

// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
pub const GDUpgradePicker = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDUpgradePicker";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    cards: ?*ArrayList = null,
    originalTitle: ?*String = null,
    originalSubtitle: ?*String = null,
    originalRerollText: ?*String = null,
    originalCount: i32 = 0,
    spacing: i32 = 0,
    pause: bool = false,
    darken: bool = false,
    escape: bool = false,
    lastFrame: i64 = 0,
    pickedFrame: i64 = 0,
    rerollFrame: i64 = 0,
    picked_Field: ?*String = null,
    focused: i32 = 0,
    bounds: []i32 = &.{},
    opened: bool = false,
    previousScale: f64 = 0.0,
    title: ?*String = null,
    subtitle: ?*String = null,
    rerollText: ?*String = null,
    rerolls: i32 = 0,
    pub var EMPTY: ?*GDUpgradePicker = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDUpgradePicker.create8(String.literal(""), String.literal(""), String.literal(""), 0, 0, false, false, false)) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDUpgradePicker");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDUpgradePicker");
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
        JavaRc.store(&this.cards, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
        
        
        
        
        
        
        this.lastFrame = @as(i64, -1);
        this.pickedFrame = @as(i64, -1);
        this.rerollFrame = @as(i64, -1);
        JavaRc.store(&this.picked_Field, String.literal(""));
        
        JavaRc.store(&this.bounds, array_N67182: { const array_N67182_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N67182_array, 0); break :array_N67182 array_N67182_array; });
        
        this.previousScale = @as(f64, @floatFromInt(@as(i32, 1)));
        
        
        
        
    }
    

    pub fn create8(title: ?*String, subtitle: ?*String, rerollText: ?*String, rerolls: i32, spacing: i32, pause: bool, darken: bool, escape: bool) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit8(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape);
        return this;
    }

    pub fn jinit8(this: *Self, title: ?*String, subtitle: ?*String, rerollText: ?*String, rerolls: i32, spacing: i32, pause: bool, darken: bool, escape: bool) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.originalTitle, title);
        JavaRc.store(&this.originalSubtitle, subtitle);
        JavaRc.store(&this.originalRerollText, rerollText);
        this.originalCount = Inheritance.larger(i32, @as(i32, 0), rerolls);
        this.spacing = Inheritance.larger(i32, @as(i32, 0), spacing);
        this.pause = pause;
        this.darken = darken;
        this.escape = escape;
        _ = this.reset();
    }
    

    pub fn reset(self: *Self) void {
        _ = (Inheritance.jx(self.clear()) orelse return);
        JavaRc.store(&self.title, self.originalTitle);
        JavaRc.store(&self.subtitle, self.originalSubtitle);
        JavaRc.store(&self.rerollText, self.originalRerollText);
        self.rerolls = self.originalCount;
        self.opened = false;
        self.lastFrame = @as(i64, -1);
        self.pickedFrame = @as(i64, -1);
        self.rerollFrame = @as(i64, -1);
        JavaRc.store(&self.picked_Field, String.literal(""));
    }
    

    pub fn clear(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.focused = 0;
        JavaRc.store(&self.bounds, Inheritance.upcast(@TypeOf(self.bounds), array_N68436: { const array_N68436_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N68436_array, 0); break :array_N68436 array_N68436_array; }));
    }
    

    pub fn add(self: *Self, id: ?*String, title: ?*String, description_: ?*String, icon: ?*String, rarity: ?*String, badge: ?*String, stat: ?*String) void {
        _ = jcall_N68485: { const jcall_N68485_jo = JavaRc.rd(self.cards); const jcall_N68485_ja = .{ (Inheritance.jx(Card.create7(id, title, description_, icon, rarity, badge, stat)) orelse return) }; break :jcall_N68485 Inheritance.call((jcall_N68485_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N68485_ja); };
    }
    

    pub fn count(self: *Self) i32 {
        const JReturn_7 = i32;
        return Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "size", .{  });
    }
    

    pub fn isOpen(self: *Self) bool {
        return self.opened;
    }
    

    pub fn rerolled(self: *Self, frame: i64) bool {
        return (self.rerollFrame == frame);
    }
    

    pub fn wasPicked(self: *Self, frame: i64) bool {
        return (self.pickedFrame == frame);
    }
    

    pub fn picked(self: *Self, frame: i64, id: ?*String) bool {
        const JReturn_11 = bool;
        return ((Inheritance.jx(self.wasPicked(frame)) orelse return Inheritance.none(JReturn_11)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.picked_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "equals", .{ id })) orelse return Inheritance.none(JReturn_11)));
    }
    

    pub fn open(self: *Self, state: ?*GDInstructionState) void {
        if ((!self.opened and self.pause)) {
            self.previousScale = Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").*;
            Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").* = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        self.opened = true;
        self.lastFrame = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
        self.focused = 0;
    }
    

    pub fn close(self: *Self, state: ?*GDInstructionState) void {
        if ((self.opened and self.pause)) {
            Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").* = self.previousScale;
        }
        self.opened = false;
    }
    

    pub fn layout(self: *Self, width: i32, height: i32) void {
        const count_: i32 = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return);
        const length: i32 = (@as(i32, 2) +% (@as(i32, 4) *% ((count_ +% @as(i32, 1)))));
        if (((((Inheritance.arrayLength(self.bounds) orelse return) == length) and ((Inheritance.at(self.bounds, 0) orelse return).* == width)) and ((Inheritance.at(self.bounds, 1) orelse return).* == height))) {
            return;
        }
        JavaRc.store(&self.bounds, Inheritance.upcast(@TypeOf(self.bounds), array_N70016: { const array_N70016_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(length) orelse return)) catch unreachable; @memset(array_N70016_array, 0); break :array_N70016 array_N70016_array; }));
        (Inheritance.at(JavaRc.rd(self.bounds), 0) orelse return).* = width;
        (Inheritance.at(JavaRc.rd(self.bounds), 1) orelse return).* = height;
        const gap: i32 = Inheritance.smaller(i32, self.spacing, (Inheritance.quotient(i32, width, ((@as(i32, 3) *% ((count_ +% @as(i32, 1)))))) orelse return));
        const cardWidth: i32 = (Inheritance.quotient(i32, ((width -% (((count_ +% @as(i32, 1))) *% gap))), Inheritance.larger(i32, @as(i32, 1), count_)) orelse return);
        {
            var i: i32 = 0;
            while ((i < count_)) : (i +%= 1) {
            const start: i32 = (@as(i32, 2) +% (@as(i32, 4) *% i));
            (Inheritance.at(JavaRc.rd(self.bounds), start) orelse return).* = (gap +% (i *% ((cardWidth +% gap))));
            (Inheritance.at(JavaRc.rd(self.bounds), (start +% @as(i32, 1))) orelse return).* = @divTrunc(height, @as(i32, 5));
            (Inheritance.at(JavaRc.rd(self.bounds), (start +% @as(i32, 2))) orelse return).* = cardWidth;
            (Inheritance.at(JavaRc.rd(self.bounds), (start +% @as(i32, 3))) orelse return).* = @divTrunc((height *% @as(i32, 3)), @as(i32, 5));
            }
        }
        (Inheritance.at(JavaRc.rd(self.bounds), (length -% @as(i32, 4))) orelse return).* = @divTrunc(width, @as(i32, 3));
        (Inheritance.at(JavaRc.rd(self.bounds), (length -% @as(i32, 3))) orelse return).* = @divTrunc((height *% @as(i32, 5)), @as(i32, 6));
        (Inheritance.at(JavaRc.rd(self.bounds), (length -% @as(i32, 2))) orelse return).* = @divTrunc(width, @as(i32, 3));
        (Inheritance.at(JavaRc.rd(self.bounds), (length -% @as(i32, 1))) orelse return).* = @divTrunc(height, @as(i32, 8));
    }
    

    pub fn input(self: *Self, state: ?*GDInstructionState, layer: ?*GDGameLayer) void {
        const frame: i64 = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
        if ((((!self.opened or (self.lastFrame == frame)) or (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) or !(Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return))) {
            return;
        }
        self.lastFrame = frame;
        _ = (Inheritance.jx(self.layout(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*, Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*)) orelse return);
        const hit: i32 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).titleHit(layer, JavaRc.rd(self.bounds))) orelse return);
        const count_: i32 = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return);
        if ((self.escape and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Escape"))) orelse return))) {
            _ = (Inheritance.jx(self.close(state)) orelse return);
            return;
        }
        var selection: i32 = hit;
        if ((selection < @as(i32, 0))) {
            {
                var i: i32 = 0;
                while ((i < Inheritance.smaller(i32, @as(i32, 4), count_))) : (i +%= 1) {
                const jrcl_N71983 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71983);
                if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.plus(String.literal("Num"), ((i +% @as(i32, 1)))))) orelse return)) {
                    selection = i;
                    break;
                }
                }
            }
        }
        if (((self.rerolls > @as(i32, 0)) and (((hit == count_) or (((selection < @as(i32, 0)) and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("r"))) orelse return))))))) {
            self.rerolls -%= 1;
            self.rerollFrame = frame;
            return;
        }
        if ((selection < @as(i32, 0))) {
            if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Right"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("d"))) orelse return))) {
                self.focused = (Inheritance.remainder(i32, ((self.focused +% @as(i32, 1))), count_) orelse return);
            } else if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Left"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("a"))) orelse return))) {
                self.focused = (Inheritance.remainder(i32, (((self.focused +% count_) -% @as(i32, 1))), count_) orelse return);
            }
            if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Space"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Return"))) orelse return))) {
                selection = self.focused;
            }
        }
        if (((selection >= @as(i32, 0)) and (selection < count_))) {
            JavaRc.store(&self.picked_Field, Inheritance.upcast(@TypeOf(self.picked_Field), (Inheritance.cast(?*Card, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "get", .{ selection })) orelse return)) orelse { Inheritance.raiseNull(); return; }).id));
            self.pickedFrame = frame;
            _ = (Inheritance.jx(self.close(state)) orelse return);
        }
    }
    

    pub fn description(graphics: ?*Graphics, text: ?*String, center: i32, y: i32, width: i32) void {
        if (Self.jclinit()) return Inheritance.none(void);
        const font: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return));
        var start: i32 = 0;
        {
            var row: i32 = 0;
            while (((row < @as(i32, 3)) and (start < (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return)))) : (row +%= 1) {
            const jrcl_N73333 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73333);
            var end: i32 = (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return);
            while (((end > (start +% @as(i32, 1))) and ((Inheritance.jx(jcall_N73473: { const jcall_N73473_jo = font; const jcall_N73473_ja = .{ (Inheritance.jx(text.?.substring2(start, end)) orelse return) }; break :jcall_N73473 Inheritance.call((jcall_N73473_jo orelse { Inheritance.raiseNull(); return; }), "stringWidth", jcall_N73473_ja); }) orelse return) > width))) {
                end -%= 1;
            }
            if ((end < (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))) {
                const space: i32 = (Inheritance.jx(text.?.lastIndexOf2(@as(u16, ' '), end)) orelse return);
                if ((space > start)) {
                    end = space;
                }
            }
            _ = (Inheritance.jx(GDSettingsDialog.center(graphics, (Inheritance.jx(text.?.substring2(start, end)) orelse return), center, (y +% (row *% (Inheritance.jx(Inheritance.call((font orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return))))) orelse return);
            start = end;
            while (((start < (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return)) and (@as(i32, (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "charAt", .{ start })) orelse return)) == @as(i32, @as(u16, ' '))))) {
                start +%= 1;
            }
            }
        }
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32, width: i32, height: i32) void {
        if (((!self.opened or (width <= @as(i32, 0))) or (height <= @as(i32, 0)))) {
            return;
        }
        _ = (Inheritance.jx(self.layout(width, height)) orelse return);
        const font: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return));
        const color: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
        { // try
            {
            jtry_23: {
            if (self.darken) {
                _ = (Inheritance.jx(GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30)) orelse break :jtry_23);
            }
            _ = (Inheritance.jx(jcall_N74796: { const jcall_N74796_jo = graphics; const jcall_N74796_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, Inheritance.larger(i32, @as(i32, 12), @divTrunc(height, @as(i32, 16))) })) orelse break :jtry_23) }; break :jcall_N74796 Inheritance.call((jcall_N74796_jo orelse { Inheritance.raiseNull(); break :jtry_23; }), "setFont", jcall_N74796_ja); }) orelse break :jtry_23);
            _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd(self.title), (x +% @divTrunc(width, @as(i32, 2))), (y +% @divTrunc(height, @as(i32, 15))))) orelse break :jtry_23);
            const regular: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_PLAIN").STYLE_PLAIN, Inheritance.larger(i32, @as(i32, 10), @divTrunc(height, @as(i32, 30))) })) orelse break :jtry_23));
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_23; }), "setFont", .{ regular })) orelse break :jtry_23);
            _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd(self.subtitle), (x +% @divTrunc(width, @as(i32, 2))), (y +% @divTrunc(height, @as(i32, 7))))) orelse break :jtry_23);
            {
                var i: i32 = 0;
                while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); break :jtry_23; }), "size", .{  })) orelse break :jtry_23))) : (i +%= 1) {
                const jrcl_N75395 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75395);
                const card: ?*Card = Inheritance.upcast(?*Card, Inheritance.cast(?*Card, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); break :jtry_23; }), "get", .{ i })) orelse break :jtry_23)));
                const offset: i32 = (@as(i32, 2) +% (@as(i32, 4) *% i));
                const left: i32 = (x +% (Inheritance.at(self.bounds, offset) orelse break :jtry_23).*);
                const top: i32 = (y +% (Inheritance.at(self.bounds, (offset +% @as(i32, 1))) orelse break :jtry_23).*);
                const w: i32 = (Inheritance.at(self.bounds, (offset +% @as(i32, 2))) orelse break :jtry_23).*;
                const h: i32 = (Inheritance.at(self.bounds, (offset +% @as(i32, 3))) orelse break :jtry_23).*;
                const center: i32 = (left +% @divTrunc(w, @as(i32, 2)));
                _ = (Inheritance.jx(GDSettingsDialog.box(graphics, left, top, w, h, (if ((i == self.focused)) @as(i32, 0xffffff) else (Inheritance.jx((card orelse { Inheritance.raiseNull(); break :jtry_23; }).color()) orelse break :jtry_23)))) orelse break :jtry_23);
                _ = (Inheritance.jx(GDSettingsDialog.box(graphics, (left +% @as(i32, 4)), (top +% @as(i32, 4)), (w -% @as(i32, 8)), (h -% @as(i32, 8)), (if ((i == self.focused)) @as(i32, 0x394575) else @as(i32, 0x283253)))) orelse break :jtry_23);
                _ = (Inheritance.jx(GDSettingsDialog.text(graphics, String.plus(String.plus(((i +% @as(i32, 1))), String.literal("  ")), JavaRc.rd((card orelse { Inheritance.raiseNull(); break :jtry_23; }).rarity)), (left +% @as(i32, 14)), (top +% @divTrunc(h, @as(i32, 10))), (Inheritance.jx((card orelse { Inheritance.raiseNull(); break :jtry_23; }).color()) orelse break :jtry_23))) orelse break :jtry_23);
                _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd((card orelse { Inheritance.raiseNull(); break :jtry_23; }).badge), center, (top +% @divTrunc(h, @as(i32, 4))))) orelse break :jtry_23);
                _ = (Inheritance.jx(jcall_N76595: { const jcall_N76595_jo = graphics; const jcall_N76595_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, Inheritance.larger(i32, @as(i32, 11), Inheritance.smaller(i32, @divTrunc(w, @as(i32, 10)), @divTrunc(h, @as(i32, 13)))) })) orelse break :jtry_23) }; break :jcall_N76595 Inheritance.call((jcall_N76595_jo orelse { Inheritance.raiseNull(); break :jtry_23; }), "setFont", jcall_N76595_ja); }) orelse break :jtry_23);
                _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd((card orelse { Inheritance.raiseNull(); break :jtry_23; }).title), center, (top +% @divTrunc((h *% @as(i32, 2)), @as(i32, 5))))) orelse break :jtry_23);
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_23; }), "setFont", .{ regular })) orelse break :jtry_23);
                _ = (Inheritance.jx(Inheritance.callStatic(GDUpgradePicker, "description", .{ graphics, JavaRc.rd((card orelse { Inheritance.raiseNull(); break :jtry_23; }).description_Field), center, (top +% @divTrunc((h *% @as(i32, 11)), @as(i32, 20))), (w -% @as(i32, 26)) })) orelse break :jtry_23);
                _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd((card orelse { Inheritance.raiseNull(); break :jtry_23; }).stat), center, (top +% @divTrunc((h *% @as(i32, 7)), @as(i32, 8))))) orelse break :jtry_23);
                }
            }
            const button: i32 = ((Inheritance.arrayLength(self.bounds) orelse break :jtry_23) -% @as(i32, 4));
            _ = (Inheritance.jx(GDSettingsDialog.box(graphics, (x +% (Inheritance.at(self.bounds, button) orelse break :jtry_23).*), (y +% (Inheritance.at(self.bounds, (button +% @as(i32, 1))) orelse break :jtry_23).*), (Inheritance.at(self.bounds, (button +% @as(i32, 2))) orelse break :jtry_23).*, (Inheritance.at(self.bounds, (button +% @as(i32, 3))) orelse break :jtry_23).*, (if ((self.rerolls > @as(i32, 0))) @as(i32, 0x395d90) else @as(i32, 0x3e4353)))) orelse break :jtry_23);
            _ = (Inheritance.jx(GDSettingsDialog.center(graphics, String.plus(String.plus(String.plus(JavaRc.rd(self.rerollText), String.literal(" (")), self.rerolls), String.literal(")")), (x +% @divTrunc(width, @as(i32, 2))), ((y +% (Inheritance.at(self.bounds, (button +% @as(i32, 1))) orelse break :jtry_23).*) +% @divTrunc((Inheritance.at(self.bounds, (button +% @as(i32, 3))) orelse break :jtry_23).*, @as(i32, 2))))) orelse break :jtry_23);
            }
            }
            const jsaved_23 = Inheritance.takeException();
            {
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setFont", .{ font })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ color })) orelse return);
            }
            Inheritance.restoreException(jsaved_23);
            if (Inheritance.thrown()) return;
        }
    }
    pub const Card = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Card";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        id: ?*String = null,
        title: ?*String = null,
        description_Field: ?*String = null,
        icon: ?*String = null,
        rarity: ?*String = null,
        badge: ?*String = null,
        stat: ?*String = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
    }
        

        pub fn create7(id: ?*String, title: ?*String, description_: ?*String, icon: ?*String, rarity: ?*String, badge: ?*String, stat: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit7(id, title, description_, icon, rarity, badge, stat);
            return this;
        }

        pub fn jinit7(this: *Self1, id: ?*String, title: ?*String, description_: ?*String, icon: ?*String, rarity: ?*String, badge: ?*String, stat: ?*String) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.id, id);
            JavaRc.store(&this.title, title);
            JavaRc.store(&this.description_Field, description_);
            JavaRc.store(&this.icon, icon);
            JavaRc.store(&this.rarity, rarity);
            JavaRc.store(&this.badge, badge);
            JavaRc.store(&this.stat, stat);
        }
        

        pub fn color(self: *Self1) i32 {
            const JReturn_2 = i32;
            if ((Inheritance.jx(Inheritance.call(String.literal("Legendary").?, "equalsIgnoreCase", .{ JavaRc.rd(self.rarity) })) orelse return Inheritance.none(JReturn_2))) {
                return 0xffbd42;
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("Epic").?, "equalsIgnoreCase", .{ JavaRc.rd(self.rarity) })) orelse return Inheritance.none(JReturn_2))) {
                return 0xc48aff;
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("Rare").?, "equalsIgnoreCase", .{ JavaRc.rd(self.rarity) })) orelse return Inheritance.none(JReturn_2))) {
                return 0x61c9ff;
            }
            return 0x7be3b2;
        }
    };
};

