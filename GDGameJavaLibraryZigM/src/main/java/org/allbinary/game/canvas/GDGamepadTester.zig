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
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Double = @import("java/lang/Double.zig").Double;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Passive GamepadTester row. Only the local input adapter updates controller state. 
pub const GDGamepadTester = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGamepadTester";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    state: ?*GDInstructionState = null,
    controls: ?*ArrayList = null,
    sceneWidth: i32 = 0,
    sceneHeight: i32 = 0,
    width: i32 = 0,
    height: i32 = 0,
    player: i32 = 0,
    pub var NONE: []?*GDGamepadTester = &.{};
    pub const CELL: i32 = 100;
    pub const MARKER: i32 = 16;
    pub const TRAVEL: i32 = 34;
    pub const WHITE: i32 = 0xffffff;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NONE, array_N65738: { const array_N65738_array = Inheritance.allocateArray(?*GDGamepadTester, @intCast(0)) catch unreachable; @memset(array_N65738_array, null); break :array_N65738 array_N65738_array; });
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDGamepadTester");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDGamepadTester");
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
        
        JavaRc.store(&this.controls, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
        
        
        
    }
    

    pub fn create7(state: ?*GDInstructionState, player: i32, specs: [][]?*String, width: i32, height: i32, sceneWidth: i32, sceneHeight: i32) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit7(state, player, specs, width, height, sceneWidth, sceneHeight);
        return this;
    }

    pub fn jinit7(this: *Self, state: ?*GDInstructionState, player: i32, specs: [][]?*String, width: i32, height: i32, sceneWidth: i32, sceneHeight: i32) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.state, state);
        this.player = player;
        this.width = width;
        this.height = height;
        this.sceneWidth = sceneWidth;
        this.sceneHeight = sceneHeight;
        for ((Inheritance.notNull(specs) orelse return)) |spec| {
            const jrcl_N67406 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67406);
            _ = JavaRc.rd(spec);
            if ((((Inheritance.arrayLength(spec) orelse return) == @as(i32, 5)) and !(Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(spec, 2) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) {
                _ = (Inheritance.jx(jcall_N67510: { const jcall_N67510_jo = JavaRc.rd(this.controls); const jcall_N67510_ja = .{ (Inheritance.jx(Control.create2(state, spec)) orelse return) }; break :jcall_N67510 Inheritance.call((jcall_N67510_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N67510_ja); }) orelse return);
            }
        }
    }
    

    pub fn connected(self: *Self) bool {
        const JReturn_4 = bool;
        return !(Inheritance.jx(Inheritance.call(((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).gamepadType(self.player)) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_4));
    }
    

    pub fn direction(self: *Self) ?*String {
        const JReturn_5 = ?*String;
        if ((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).buttonHeld(self.player, String.literal("Right"))) orelse return Inheritance.none(JReturn_5))) {
            return String.literal("Right");
        }
        if ((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).buttonHeld(self.player, String.literal("Left"))) orelse return Inheritance.none(JReturn_5))) {
            return String.literal("Left");
        }
        if ((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).buttonHeld(self.player, String.literal("Down"))) orelse return Inheritance.none(JReturn_5))) {
            return String.literal("Down");
        }
        if ((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).buttonHeld(self.player, String.literal("Up"))) orelse return Inheritance.none(JReturn_5))) {
            return String.literal("Up");
        }
        return String.literal("Default");
    }
    

    pub fn offset(self: *Self, right: bool, vertical: bool) i32 {
        const JReturn_6 = i32;
        return Inheritance.rounded(i32, (@as(f32, @floatFromInt(GDGamepadTester.TRAVEL)) * (Inheritance.jx(Inheritance.call((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "axisValue", .{ self.player, (if (right) String.literal("Right") else String.literal("Left")), (if (vertical) String.literal("Vertical") else String.literal("Horizontal")) })) orelse return Inheritance.none(JReturn_6))));
    }
    

    pub fn draw(self: *Self, graphics: ?*Graphics, control: ?*Control, left: i32, top: i32, scale: f64, alpha: i32, direction_: ?*String) void {
        if (((Inheritance.jx(Inheritance.call(String.literal("Dpad").?, "equals", .{ JavaRc.rd((control orelse { Inheritance.raiseNull(); return; }).name) })) orelse return) and !(Inheritance.jx(Inheritance.call((direction_ orelse { Inheritance.raiseNull(); return; }), "equals", .{ JavaRc.rd((control orelse { Inheritance.raiseNull(); return; }).frame) })) orelse return))) {
            return;
        }
        const down: bool = (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return; }).buttonHeld(self.player, JavaRc.rd((control orelse { Inheritance.raiseNull(); return; }).button))) orelse return);
        var x: i32 = (control orelse { Inheritance.raiseNull(); return; }).x;
        var y: i32 = (control orelse { Inheritance.raiseNull(); return; }).y;
        var w: i32 = GDGamepadTester.CELL;
        var h: i32 = GDGamepadTester.CELL;
        if ((Inheritance.jx(Inheritance.call(String.literal("Cursor").?, "equals", .{ JavaRc.rd((control orelse { Inheritance.raiseNull(); return; }).frame) })) orelse return)) {
            const right: bool = (Inheritance.jx(Inheritance.call(String.literal("RightStick").?, "equals", .{ JavaRc.rd((control orelse { Inheritance.raiseNull(); return; }).name) })) orelse return);
            w = GDGamepadTester.MARKER;
            h = GDGamepadTester.MARKER;
            x = (x +% (@divTrunc(((GDGamepadTester.CELL -% w)), @as(i32, 2)) +% (Inheritance.jx(self.offset(right, false)) orelse return)));
            y = (y +% (@divTrunc(((GDGamepadTester.CELL -% h)), @as(i32, 2)) +% (Inheritance.jx(self.offset(right, true)) orelse return)));
        } else if ((Inheritance.jx(Inheritance.call(String.literal("Bar").?, "equals", .{ JavaRc.rd((control orelse { Inheritance.raiseNull(); return; }).frame) })) orelse return)) {
            if (!down) {
                return;
            }
            x = (x +% @as(i32, 14));
            y = (y +% @as(i32, 90));
            w = 72;
            h = 6;
        }
        const screenX: i32 = (left +% Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(x)) * scale))));
        const screenY: i32 = (top +% Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(y)) * scale))));
        const screenW: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(w)) * scale)));
        const screenH: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(h)) * scale)));
        if ((down and !(Inheritance.jx(Inheritance.call(String.literal("Bar").?, "equals", .{ JavaRc.rd((control orelse { Inheritance.raiseNull(); return; }).frame) })) orelse return))) {
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ @as(i32, @bitCast(@as(u32, 0xfff7bd53))) })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "fillRect", .{ screenX, screenY, screenW, screenH })) orelse return);
        }
        if ((((alpha == @as(i32, 255)) and (screenW == (Inheritance.jx(Inheritance.call(((Inheritance.jx((JavaRc.rd((control orelse { Inheritance.raiseNull(); return; }).image) orelse { Inheritance.raiseNull(); return; }).getSource()) orelse return) orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return))) and (screenH == (Inheritance.jx(Inheritance.call(((Inheritance.jx((JavaRc.rd((control orelse { Inheritance.raiseNull(); return; }).image) orelse { Inheritance.raiseNull(); return; }).getSource()) orelse return) orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return)))) {
            _ = (Inheritance.jx(jcall_N70451: { const jcall_N70451_jo = graphics; const jcall_N70451_ja = .{ (Inheritance.jx((JavaRc.rd((control orelse { Inheritance.raiseNull(); return; }).image) orelse { Inheritance.raiseNull(); return; }).getSource()) orelse return), screenX, screenY, (Inheritance.Declaring(Graphics, "LEFT").LEFT | Inheritance.Declaring(Graphics, "TOP").TOP) }; break :jcall_N70451 Inheritance.call((jcall_N70451_jo orelse { Inheritance.raiseNull(); return; }), "drawImage", jcall_N70451_ja); }) orelse return);
        } else {
            _ = (Inheritance.jx((JavaRc.rd((control orelse { Inheritance.raiseNull(); return; }).image) orelse { Inheritance.raiseNull(); return; }).draw7(graphics, screenX, screenY, 0, screenW, screenH, ((alpha << 24) | GDGamepadTester.WHITE))) orelse return);
        }
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, layer: ?*GDGameLayer, x: i32, y: i32) void {
        const alpha: i32 = Inheritance.toInteger(i32, Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "opacity").*);
        if ((alpha <= @as(i32, 0))) {
            return;
        }
        const availableWidth: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipWidth", .{  })) orelse return);
        const availableHeight: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipHeight", .{  })) orelse return);
        const scale: f64 = (if (((((self.sceneWidth > @as(i32, 0)) and (self.sceneHeight > @as(i32, 0))) and (availableWidth > @as(i32, 0))) and (availableHeight > @as(i32, 0)))) Inheritance.smaller(f64, @as(f64, 1.0), Inheritance.smaller(f64, (@as(f64, @floatFromInt(availableWidth)) / @as(f64, @floatFromInt(self.sceneWidth))), (@as(f64, @floatFromInt(availableHeight)) / @as(f64, @floatFromInt(self.sceneHeight))))) else @as(f64, @floatFromInt(@as(i32, 1))));
        const left: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(x)) * scale)));
        const top: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(y)) * scale)));
        const oldColor: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
        const oldFont: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return));
        { // try
            {
            jtry_9: {
            const online: bool = (Inheritance.jx(self.connected()) orelse break :jtry_9);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_9; }), "setColor", .{ (if (online) @as(i32, @as(i32, @bitCast(@as(u32, 0xff404040)))) else @as(i32, @as(i32, @bitCast(@as(u32, 0xff292929))))) })) orelse break :jtry_9);
            _ = (Inheritance.jx(jcall_N71812: { const jcall_N71812_jo = graphics; const jcall_N71812_ja = .{ left, top, Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.width)) * scale))), Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.height)) * scale))) }; break :jcall_N71812 Inheritance.call((jcall_N71812_jo orelse { Inheritance.raiseNull(); break :jtry_9; }), "fillRect", jcall_N71812_ja); }) orelse break :jtry_9);
            const direction_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(self.direction()) orelse break :jtry_9));
            for ((Inheritance.jx(Inheritance.forEachItems(?*Control, JavaRc.rd(self.controls))) orelse break :jtry_9)) |control| {
                const jrcl_N72050 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72050);
                _ = JavaRc.rd(control);
                _ = (Inheritance.jx(self.draw(graphics, control, left, top, scale, alpha, direction_)) orelse break :jtry_9);
            }
            const center: i32 = (left +% Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(@as(i32, 65))) * scale))));
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_9; }), "setColor", .{ (if (online) @as(i32, @as(i32, @bitCast(@as(u32, 0xffe4e4e4)))) else @as(i32, @as(i32, @bitCast(@as(u32, 0xff989898))))) })) orelse break :jtry_9);
            _ = (Inheritance.jx(jcall_N72376: { const jcall_N72376_jo = graphics; const jcall_N72376_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, Inheritance.larger(i32, @as(i32, 12), Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(@as(i32, 46))) * scale)))) })) orelse break :jtry_9) }; break :jcall_N72376 Inheritance.call((jcall_N72376_jo orelse { Inheritance.raiseNull(); break :jtry_9; }), "setFont", jcall_N72376_ja); }) orelse break :jtry_9);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_9; }), "drawString", .{ String.plus(String.literal("P"), self.player), center, (top +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(@as(i32, 53))) * scale)))), (Inheritance.Declaring(Graphics, "HCENTER").HCENTER | Inheritance.Declaring(Graphics, "TOP").TOP) })) orelse break :jtry_9);
            _ = (Inheritance.jx(jcall_N72704: { const jcall_N72704_jo = graphics; const jcall_N72704_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_PLAIN").STYLE_PLAIN, Inheritance.larger(i32, @as(i32, 9), Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(@as(i32, 16))) * scale)))) })) orelse break :jtry_9) }; break :jcall_N72704 Inheritance.call((jcall_N72704_jo orelse { Inheritance.raiseNull(); break :jtry_9; }), "setFont", jcall_N72704_ja); }) orelse break :jtry_9);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); break :jtry_9; }), "drawString", .{ (if (online) String.literal("Connected") else String.literal("Disconnected")), center, (top +% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(@as(i32, 123))) * scale)))), (Inheritance.Declaring(Graphics, "HCENTER").HCENTER | Inheritance.Declaring(Graphics, "TOP").TOP) })) orelse break :jtry_9);
            }
            }
            const jsaved_9 = Inheritance.takeException();
            {
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setFont", .{ oldFont })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ oldColor })) orelse return);
            }
            Inheritance.restoreException(jsaved_9);
            if (Inheritance.thrown()) return;
        }
    }
    pub const Control = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Control";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        name: ?*String = null,
        frame: ?*String = null,
        button: ?*String = null,
        x: i32 = 0,
        y: i32 = 0,
        image: ?*GDWorldImage = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
    }
        

        pub fn create2(state: ?*GDInstructionState, spec: []?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit2(state, spec);
            return this;
        }

        pub fn jinit2(this: *Self1, state: ?*GDInstructionState, spec: []?*String) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.name, Inheritance.upcast(@TypeOf(this.name), (Inheritance.at(spec, 0) orelse return).*));
            JavaRc.store(&this.frame, Inheritance.upcast(@TypeOf(this.frame), (Inheritance.at(spec, 1) orelse return).*));
            JavaRc.store(&this.image, Inheritance.upcast(@TypeOf(this.image), (Inheritance.at((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).worldImage(JavaRc.rd((Inheritance.at(spec, 2) orelse return).*))) orelse return), 0) orelse return).*));
            this.x = Inheritance.toInteger(i32, (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava(JavaRc.rd((Inheritance.at(spec, 3) orelse return).*), 10)) orelse return));
            this.y = Inheritance.toInteger(i32, (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava(JavaRc.rd((Inheritance.at(spec, 4) orelse return).*), 10)) orelse return));
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(this.name) orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("_Button") })) orelse return)) {
                JavaRc.store(&this.button, Inheritance.upcast(@TypeOf(this.button), (Inheritance.jx(JavaRc.rd(this.name).?.substring2(0, ((Inheritance.jx(Inheritance.call((JavaRc.rd(this.name) orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) -% @as(i32, 7)))) orelse return)));
            } else if ((Inheritance.jx(Inheritance.call(String.literal("LeftTrigger").?, "equals", .{ JavaRc.rd(this.name) })) orelse return)) {
                JavaRc.store(&this.button, String.literal("LT"));
            } else if ((Inheritance.jx(Inheritance.call(String.literal("RightTrigger").?, "equals", .{ JavaRc.rd(this.name) })) orelse return)) {
                JavaRc.store(&this.button, String.literal("RT"));
            } else {
                JavaRc.store(&this.button, this.name);
            }
        }
    };
};

