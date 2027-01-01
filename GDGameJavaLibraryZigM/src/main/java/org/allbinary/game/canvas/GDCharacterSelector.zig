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
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDSettingsDialog = @import("org/allbinary/game/canvas/GDSettingsDialog.zig").GDSettingsDialog;
const System = @import("java/lang/System.zig").System;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
pub const GDCharacterSelector = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDCharacterSelector";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    cards: ?*ArrayList = null,
    labels: []?*String = &.{},
    bounds: []i32 = &.{},
    animations: [][]?*String = &.{},
    focused_Field: i32 = 0,
    selected_Field: ?*String = null,
    lockedChoice_Field: ?*String = null,
    selectedFrame: i64 = 0,
    lockedFrame: i64 = 0,
    inputFrame: i64 = 0,
    pub var EMPTY: ?*GDCharacterSelector = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDCharacterSelector.create3(array_N65758: { const array_N65758_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N65758_array, null); break :array_N65758 array_N65758_array; }, array_N65785: { const array_N65785_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65785_array, 0); break :array_N65785 array_N65785_array; }, array_N65808: { const array_N65808_array = Inheritance.allocateArray([]?*String, @intCast(0)) catch unreachable; @memset(array_N65808_array, &.{}); break :array_N65808 array_N65808_array; })) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDCharacterSelector");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDCharacterSelector");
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
        
        
        
        
        JavaRc.store(&this.selected_Field, String.literal(""));
        JavaRc.store(&this.lockedChoice_Field, String.literal(""));
        this.selectedFrame = @as(i64, -1);
        this.lockedFrame = @as(i64, -1);
        this.inputFrame = @as(i64, -1);
    }
    

    pub fn create3(labels: []?*String, bounds: []i32, animations: [][]?*String) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit3(labels, bounds, animations);
        return this;
    }

    pub fn jinit3(this: *Self, labels: []?*String, bounds: []i32, animations: [][]?*String) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.labels, labels);
        JavaRc.store(&this.bounds, bounds);
        JavaRc.store(&this.animations, animations);
    }
    

    pub fn reset(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.focused_Field = 0;
        JavaRc.store(&self.selected_Field, String.literal(""));
        JavaRc.store(&self.lockedChoice_Field, String.literal(""));
        self.selectedFrame = @as(i64, -1);
        self.lockedFrame = @as(i64, -1);
        self.inputFrame = @as(i64, -1);
    }
    

    pub fn find(self: *Self, id: ?*String) i32 {
        const JReturn_4 = i32;
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "size", .{  })) orelse return Inheritance.none(JReturn_4)))) : (index +%= 1) {
            const jrcl_N67310 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67310);
            if ((Inheritance.jx(Inheritance.call((id orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "equals", .{ JavaRc.rd((Inheritance.cast(?*Card, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "get", .{ index })) orelse return Inheritance.none(JReturn_4))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).id) })) orelse return Inheritance.none(JReturn_4))) {
                return index;
            }
            }
        }
        return -1;
    }
    

    // throws Exception
    pub fn add(self: *Self, state: ?*GDInstructionState, card: ?*Card) void {
        for ((Inheritance.notNull(JavaRc.rd(self.animations)) orelse return)) |frames| {
            const jrcl_N67591 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67591);
            _ = JavaRc.rd(frames);
            if ((((Inheritance.arrayLength(frames) orelse return) > @as(i32, 1)) and (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(frames, 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "equals", .{ JavaRc.rd((card orelse { Inheritance.raiseNull(); return; }).animation) })) orelse return))) {
                JavaRc.store(&(card orelse { Inheritance.raiseNull(); return; }).images, Inheritance.upcast(@TypeOf((card orelse { Inheritance.raiseNull(); return; }).images), array_N67739: { const array_N67739_array = Inheritance.allocateArray(?*GDWorldImage, (Inheritance.arraySize(((Inheritance.arrayLength(frames) orelse return) -% @as(i32, 1))) orelse return)) catch unreachable; @memset(array_N67739_array, null); break :array_N67739 array_N67739_array; }));
                {
                    var i: i32 = 1;
                    while ((i < (Inheritance.arrayLength(frames) orelse return))) : (i +%= 1) {
                    const jrcl_N67797 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67797);
                    _ = value_N67809: { const value_N67809_ja = JavaRc.rd((card orelse { Inheritance.raiseNull(); return; }).images); const value_N67809_ji = (i -% @as(i32, 1)); const value_N67809_jv = Inheritance.upcast(@TypeOf(value_N67809_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd((card orelse { Inheritance.raiseNull(); return; }).images), (i -% @as(i32, 1))) orelse return).*), (Inheritance.at((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).worldImage(JavaRc.rd((Inheritance.at(frames, i) orelse return).*))) orelse return), 0) orelse return).*)); JavaRc.store(&(Inheritance.at(value_N67809_ja, value_N67809_ji) orelse return).*, value_N67809_jv); break :value_N67809 {}; };
                    }
                }
                break;
            }
        }
        const index: i32 = (Inheritance.jx(self.find(JavaRc.rd((card orelse { Inheritance.raiseNull(); return; }).id))) orelse return);
        if ((index < @as(i32, 0))) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "add", .{ card })) orelse return);
        } else {
            _ = Inheritance.cast(?*Card, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "set", .{ index, card })) orelse return));
        }
    }
    

    pub fn confirm(self: *Self, card: ?*Card, frame: i64) void {
        if ((card orelse { Inheritance.raiseNull(); return; }).locked) {
            JavaRc.store(&self.lockedChoice_Field, Inheritance.upcast(@TypeOf(self.lockedChoice_Field), (card orelse { Inheritance.raiseNull(); return; }).id));
            self.lockedFrame = frame;
        } else {
            JavaRc.store(&self.selected_Field, Inheritance.upcast(@TypeOf(self.selected_Field), (card orelse { Inheritance.raiseNull(); return; }).id));
            self.selectedFrame = frame;
        }
    }
    

    pub fn input(self: *Self, state: ?*GDInstructionState, layer: ?*GDGameLayer) void {
        const frame: i64 = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
        if ((((self.inputFrame == frame) or (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) or !(Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return))) {
            return;
        }
        self.inputFrame = frame;
        const hit: i32 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).titleHit(layer, JavaRc.rd(self.bounds))) orelse return);
        if ((((hit == @as(i32, 0)) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Left"))) orelse return)) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("a"))) orelse return))) {
            self.focused_Field = (Inheritance.remainder(i32, (((self.focused_Field +% (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)) -% @as(i32, 1))), (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)) orelse return);
        } else if ((((hit == @as(i32, 1)) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Right"))) orelse return)) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("d"))) orelse return))) {
            self.focused_Field = (Inheritance.remainder(i32, ((self.focused_Field +% @as(i32, 1))), (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)) orelse return);
        }
        if (((((hit == @as(i32, 2)) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Return"))) orelse return)) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Space"))) orelse return)) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("NumpadReturn"))) orelse return))) {
            _ = (Inheritance.jx(self.confirm(Inheritance.cast(?*Card, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "get", .{ self.focused_Field })) orelse return)), frame)) orelse return);
        }
    }
    

    // throws Exception
    pub fn process(self: *Self, data: ?*GDInstruction, layer: ?*GDGameLayer, operation: ?*String) bool {
        const JReturn_11 = bool;
        const frame: i64 = (Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).base.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "frameIndex", .{  })) orelse return Inheritance.none(JReturn_11));
        if (((Inheritance.jx(Inheritance.call(String.literal("WasItemSelected").?, "equals", .{ operation })) orelse return Inheritance.none(JReturn_11)) or (Inheritance.jx(Inheritance.call(String.literal("WasLockedItemChosen").?, "equals", .{ operation })) orelse return Inheritance.none(JReturn_11)))) {
            _ = (Inheritance.jx(self.input(JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).base.state), layer)) orelse return Inheritance.none(JReturn_11));
            return (if ((Inheritance.jx(Inheritance.call(String.literal("WasItemSelected").?, "equals", .{ operation })) orelse return Inheritance.none(JReturn_11))) (self.selectedFrame == frame) else (self.lockedFrame == frame));
        }
        const id: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(jcall_N70086: { const jcall_N70086_jo = data; const jcall_N70086_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).p(1)) orelse return Inheritance.none(JReturn_11)) }; break :jcall_N70086 (jcall_N70086_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).base.text(jcall_N70086_ja[0]); }) orelse return Inheritance.none(JReturn_11)));
        if ((Inheritance.jx(Inheritance.call(String.literal("AddItem").?, "equals", .{ operation })) orelse return Inheritance.none(JReturn_11))) {
            _ = (Inheritance.jx(self.add(JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).base.state), (Inheritance.jx(Card.create4(id, (Inheritance.jx(jcall_N70281: { const jcall_N70281_jo = data; const jcall_N70281_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).p(2)) orelse return Inheritance.none(JReturn_11)) }; break :jcall_N70281 (jcall_N70281_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).base.text(jcall_N70281_ja[0]); }) orelse return Inheritance.none(JReturn_11)), (Inheritance.jx(jcall_N70345: { const jcall_N70345_jo = data; const jcall_N70345_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).p(3)) orelse return Inheritance.none(JReturn_11)) }; break :jcall_N70345 (jcall_N70345_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).base.text(jcall_N70345_ja[0]); }) orelse return Inheritance.none(JReturn_11)), (Inheritance.jx(jcall_N70409: { const jcall_N70409_jo = data; const jcall_N70409_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).p(4)) orelse return Inheritance.none(JReturn_11)) }; break :jcall_N70409 (jcall_N70409_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).base.text(jcall_N70409_ja[0]); }) orelse return Inheritance.none(JReturn_11)))) orelse return Inheritance.none(JReturn_11)))) orelse return Inheritance.none(JReturn_11));
            return true;
        }
        const index: i32 = (Inheritance.jx(self.find(id)) orelse return Inheritance.none(JReturn_11));
        if ((index < @as(i32, 0))) {
            return false;
        }
        const card: ?*Card = Inheritance.upcast(?*Card, Inheritance.cast(?*Card, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "get", .{ index })) orelse return Inheritance.none(JReturn_11))));
        {
            const jselector_12 = operation;
            const jcase_12: usize = if (Object.equals(Object.of(jselector_12), String.literal("SetItemStats"))) 0 else if (Object.equals(Object.of(jselector_12), String.literal("LockItem"))) 1 else if (Object.equals(Object.of(jselector_12), String.literal("SelectItem"))) 2 else if (Object.equals(Object.of(jselector_12), String.literal("FocusItem"))) 3 else if (Object.equals(Object.of(jselector_12), String.literal("ChooseItem"))) 4 else if (Object.equals(Object.of(jselector_12), String.literal("IsItemLocked"))) 5 else 6;
            if (jcase_12 == 0) {
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.arrayLength((card orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).stats) orelse return Inheritance.none(JReturn_11)))) : (i +%= 1) {
                    const jrcl_N70710 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70710);
                    _ = value_N70722: { const value_N70722_ja = JavaRc.rd((card orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).stats); const value_N70722_ji = i; const value_N70722_jv = Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, @as(i32, 100), Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).n((i +% @as(i32, 2)))) orelse return Inheritance.none(JReturn_11)))))); (Inheritance.at(value_N70722_ja, value_N70722_ji) orelse return Inheritance.none(JReturn_11)).* = value_N70722_jv; break :value_N70722 {}; };
                    }
                }
                
            }
            if (jcase_12 == 1) {
                _ = value_N71042: { const value_N71042_jo = card; const value_N71042_jv = ((Inheritance.jx(Inheritance.call(String.literal("yes").?, "equalsIgnoreCase", .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).p(2)) orelse return Inheritance.none(JReturn_11)) })) orelse return Inheritance.none(JReturn_11)) or (Inheritance.jx(Inheritance.call(String.literal("true").?, "equalsIgnoreCase", .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).p(2)) orelse return Inheritance.none(JReturn_11)) })) orelse return Inheritance.none(JReturn_11))); Inheritance.fieldPointer((value_N71042_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "locked").* = value_N71042_jv; break :value_N71042 {}; };
                _ = value_N71193: { const value_N71193_jo = card; const value_N71193_jv = Inheritance.toInteger(i32, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).n(3)) orelse return Inheritance.none(JReturn_11))); Inheritance.fieldPointer((value_N71193_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "price").* = value_N71193_jv; break :value_N71193 {}; };
                
            }
            if (jcase_12 == 2) {
                JavaRc.store(&self.selected_Field, id);
                self.focused_Field = index;
                
            }
            if (jcase_12 == 3) {
                self.focused_Field = index;
                
            }
            if (jcase_12 == 4) {
                _ = (Inheritance.jx(self.confirm(card, frame)) orelse return Inheritance.none(JReturn_11));
                
            }
            if (jcase_12 == 5) {
                return (card orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).locked;
            }
            if (jcase_12 == 6) {
                return false;
            }
        }
        return true;
    }
    

    pub fn selected(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.selected_Field));
    }
    

    pub fn lockedChoice(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.lockedChoice_Field));
    }
    

    pub fn focused(self: *Self) ?*String {
        const JReturn_16 = ?*String;
        return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_16))) String.literal("") else JavaRc.rd((Inheritance.cast(?*Card, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }), "get", .{ self.focused_Field })) orelse return Inheritance.none(JReturn_16))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).id)));
    }
    

    pub fn button(g: ?*Graphics, bounds: []i32, index: i32, x: i32, y: i32, label: ?*String) void {
        if (Self.jclinit()) return Inheritance.none(void);
        const start: i32 = (@as(i32, 2) +% (index *% @as(i32, 4)));
        const left: i32 = (x +% (Inheritance.at(bounds, start) orelse return).*);
        const top: i32 = (y +% (Inheritance.at(bounds, (start +% @as(i32, 1))) orelse return).*);
        const width: i32 = (Inheritance.at(bounds, (start +% @as(i32, 2))) orelse return).*;
        const height: i32 = (Inheritance.at(bounds, (start +% @as(i32, 3))) orelse return).*;
        _ = (Inheritance.jx(GDSettingsDialog.box(g, left, top, width, height, 0x3967a0)) orelse return);
        _ = GDSettingsDialog.center(g, label, (left +% @divTrunc(width, @as(i32, 2))), (top +% @divTrunc(height, @as(i32, 2))));
    }
    

    pub fn paint(self: *Self, g: ?*Graphics, x: i32, y: i32) void {
        @setEvalBranchQuota(5008);
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            return;
        }
        const original: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return));
        const color: i32 = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
        { // try
            {
            jtry_19: {
            const center: i32 = (x +% @divTrunc((Inheritance.at(self.bounds, 0) orelse break :jtry_19).*, @as(i32, 2)));
            _ = (Inheritance.jx(GDSettingsDialog.box(g, x, y, (Inheritance.at(self.bounds, 0) orelse break :jtry_19).*, (Inheritance.at(self.bounds, 1) orelse break :jtry_19).*, 0x14263e)) orelse break :jtry_19);
            _ = (Inheritance.jx(jcall_N73126: { const jcall_N73126_jo = g; const jcall_N73126_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, 32 })) orelse break :jtry_19) }; break :jcall_N73126 Inheritance.call((jcall_N73126_jo orelse { Inheritance.raiseNull(); break :jtry_19; }), "setFont", jcall_N73126_ja); }) orelse break :jtry_19);
            _ = (Inheritance.jx(GDSettingsDialog.center(g, JavaRc.rd((Inheritance.at(self.labels, 0) orelse break :jtry_19).*), center, (y +% @as(i32, 66)))) orelse break :jtry_19);
            {
                var delta: i32 = -1;
                while ((delta <= @as(i32, 1))) : (delta +%= 1) {
                const jrcl_N73320 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73320);
                if ((Inheritance.abs(delta) >= (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); break :jtry_19; }), "size", .{  })) orelse break :jtry_19))) {
                    continue;
                }
                const card: ?*Card = Inheritance.upcast(?*Card, Inheritance.cast(?*Card, (Inheritance.jx(jcall_N73432: { const jcall_N73432_jo = JavaRc.rd(self.cards); const jcall_N73432_ja = .{ Inheritance.callStatic(Math, "floorMod", .{ (self.focused_Field +% delta), (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); break :jtry_19; }), "size", .{  })) orelse break :jtry_19) }) }; break :jcall_N73432 Inheritance.call((jcall_N73432_jo orelse { Inheritance.raiseNull(); break :jtry_19; }), "get", jcall_N73432_ja); }) orelse break :jtry_19)));
                const mid: i32 = (center +% (delta *% @as(i32, 258)));
                const top: i32 = ((y +% @as(i32, 128)) +% (@as(i32, 28) *% Inheritance.abs(delta)));
                const width: i32 = (if ((delta == @as(i32, 0))) @as(i32, 268) else @as(i32, 190));
                const height: i32 = (if ((delta == @as(i32, 0))) @as(i32, 362) else @as(i32, 304));
                _ = (Inheritance.jx(GDSettingsDialog.box(g, ((mid -% @divTrunc(width, @as(i32, 2))) -% @as(i32, 3)), (top -% @as(i32, 3)), (width +% @as(i32, 6)), (height +% @as(i32, 6)), (if ((delta == @as(i32, 0))) @as(i32, 0xe9c064) else @as(i32, 0x344869)))) orelse break :jtry_19);
                _ = (Inheritance.jx(GDSettingsDialog.box(g, (mid -% @divTrunc(width, @as(i32, 2))), top, width, height, 0x223957)) orelse break :jtry_19);
                if (((Inheritance.arrayLength((card orelse { Inheritance.raiseNull(); break :jtry_19; }).images) orelse break :jtry_19) > @as(i32, 0))) {
                    const image: ?*GDWorldImage = Inheritance.upcast(?*GDWorldImage, JavaRc.rd((Inheritance.at(JavaRc.rd((card orelse { Inheritance.raiseNull(); break :jtry_19; }).images), Inheritance.number(i32, ((Inheritance.remainder(i64, (@divTrunc(std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds(), @as(i64, 120))), @as(i64, (Inheritance.arrayLength((card orelse { Inheritance.raiseNull(); break :jtry_19; }).images) orelse break :jtry_19))) orelse break :jtry_19)))) orelse break :jtry_19).*));
                    const size: i32 = (if ((delta == @as(i32, 0))) @as(i32, 128) else @as(i32, 92));
                    const imageWidth: i32 = (Inheritance.jx(Inheritance.call(((Inheritance.jx((image orelse { Inheritance.raiseNull(); break :jtry_19; }).getSource()) orelse break :jtry_19) orelse { Inheritance.raiseNull(); break :jtry_19; }), "getWidth", .{  })) orelse break :jtry_19);
                    const imageHeight: i32 = (Inheritance.jx(Inheritance.call(((Inheritance.jx((image orelse { Inheritance.raiseNull(); break :jtry_19; }).getSource()) orelse break :jtry_19) orelse { Inheritance.raiseNull(); break :jtry_19; }), "getHeight", .{  })) orelse break :jtry_19);
                    const largest: i32 = Inheritance.larger(i32, @as(i32, 1), Inheritance.larger(i32, imageWidth, imageHeight));
                    const w: i32 = (Inheritance.quotient(i32, (imageWidth *% size), largest) orelse break :jtry_19);
                    const h: i32 = (Inheritance.quotient(i32, (imageHeight *% size), largest) orelse break :jtry_19);
                    _ = (Inheritance.jx((image orelse { Inheritance.raiseNull(); break :jtry_19; }).draw(g, (mid -% @divTrunc(w, @as(i32, 2))), ((top +% @as(i32, 20)) +% @divTrunc(((size -% h)), @as(i32, 2))), 0, w, h)) orelse break :jtry_19);
                }
                _ = (Inheritance.jx(jcall_N75087: { const jcall_N75087_jo = g; const jcall_N75087_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, 21 })) orelse break :jtry_19) }; break :jcall_N75087 Inheritance.call((jcall_N75087_jo orelse { Inheritance.raiseNull(); break :jtry_19; }), "setFont", jcall_N75087_ja); }) orelse break :jtry_19);
                _ = (Inheritance.jx(GDSettingsDialog.center(g, JavaRc.rd((card orelse { Inheritance.raiseNull(); break :jtry_19; }).name), mid, ((top +% height) -% @as(i32, 176)))) orelse break :jtry_19);
                _ = (Inheritance.jx(jcall_N75294: { const jcall_N75294_jo = g; const jcall_N75294_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_PLAIN").STYLE_PLAIN, 15 })) orelse break :jtry_19) }; break :jcall_N75294 Inheritance.call((jcall_N75294_jo orelse { Inheritance.raiseNull(); break :jtry_19; }), "setFont", jcall_N75294_ja); }) orelse break :jtry_19);
                _ = (Inheritance.jx(GDSettingsDialog.center(g, JavaRc.rd((card orelse { Inheritance.raiseNull(); break :jtry_19; }).description), mid, ((top +% height) -% @as(i32, 148)))) orelse break :jtry_19);
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.arrayLength((card orelse { Inheritance.raiseNull(); break :jtry_19; }).stats) orelse break :jtry_19))) : (i +%= 1) {
                    const jrcl_N75498 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75498);
                    const row: i32 = (((top +% height) -% @as(i32, 112)) +% (@as(i32, 27) *% i));
                    const start: i32 = ((mid -% @divTrunc(width, @as(i32, 2))) +% @as(i32, 82));
                    _ = (Inheritance.jx(GDSettingsDialog.center(g, JavaRc.rd((Inheritance.at(self.labels, (i +% @as(i32, 1))) orelse break :jtry_19).*), ((mid -% @divTrunc(width, @as(i32, 2))) +% @as(i32, 44)), row)) orelse break :jtry_19);
                    _ = (Inheritance.jx(GDSettingsDialog.box(g, start, (row -% @as(i32, 5)), (width -% @as(i32, 100)), 10, 0x14263e)) orelse break :jtry_19);
                    _ = (Inheritance.jx(GDSettingsDialog.box(g, start, (row -% @as(i32, 5)), @divTrunc((((width -% @as(i32, 100))) *% (Inheritance.at((card orelse { Inheritance.raiseNull(); break :jtry_19; }).stats, i) orelse break :jtry_19).*), @as(i32, 100)), 10, 0x50d6bc)) orelse break :jtry_19);
                    }
                }
                if (((card orelse { Inheritance.raiseNull(); break :jtry_19; }).locked or (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selected_Field) orelse { Inheritance.raiseNull(); break :jtry_19; }), "equals", .{ JavaRc.rd((card orelse { Inheritance.raiseNull(); break :jtry_19; }).id) })) orelse break :jtry_19))) {
                    _ = (Inheritance.jx(Inheritance.callStatic(GDSettingsDialog, "center", .{ g, (if ((card orelse { Inheritance.raiseNull(); break :jtry_19; }).locked) String.plus(String.plus(JavaRc.rd((Inheritance.at(self.labels, 6) orelse break :jtry_19).*), String.literal(" ")), (card orelse { Inheritance.raiseNull(); break :jtry_19; }).price) else JavaRc.rd((Inheritance.at(self.labels, 5) orelse break :jtry_19).*)), mid, ((top +% height) -% @as(i32, 24)) })) orelse break :jtry_19);
                }
                }
            }
            _ = (Inheritance.jx(jcall_N76612: { const jcall_N76612_jo = g; const jcall_N76612_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, 23 })) orelse break :jtry_19) }; break :jcall_N76612 Inheritance.call((jcall_N76612_jo orelse { Inheritance.raiseNull(); break :jtry_19; }), "setFont", jcall_N76612_ja); }) orelse break :jtry_19);
            _ = (Inheritance.jx(GDCharacterSelector.button(g, JavaRc.rd(self.bounds), 0, x, y, String.literal("<"))) orelse break :jtry_19);
            _ = (Inheritance.jx(GDCharacterSelector.button(g, JavaRc.rd(self.bounds), 1, x, y, String.literal(">"))) orelse break :jtry_19);
            _ = (Inheritance.jx(Inheritance.callStatic(GDCharacterSelector, "button", .{ g, JavaRc.rd(self.bounds), 2, x, y, (if ((Inheritance.cast(?*Card, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cards) orelse { Inheritance.raiseNull(); break :jtry_19; }), "get", .{ self.focused_Field })) orelse break :jtry_19)) orelse { Inheritance.raiseNull(); break :jtry_19; }).locked) JavaRc.rd((Inheritance.at(self.labels, 6) orelse break :jtry_19).*) else JavaRc.rd((Inheritance.at(self.labels, 4) orelse break :jtry_19).*)) })) orelse break :jtry_19);
            }
            }
            const jsaved_19 = Inheritance.takeException();
            {
            _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "setFont", .{ original })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((g orelse { Inheritance.raiseNull(); return; }), "setColor", .{ color })) orelse return);
            }
            Inheritance.restoreException(jsaved_19);
            if (Inheritance.thrown()) return;
        }
    }
    pub const Card = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Card";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        id: ?*String = null,
        name: ?*String = null,
        description: ?*String = null,
        animation: ?*String = null,
        stats: []i32 = &.{},
        images: []?*GDWorldImage = &.{},
        locked: bool = false,
        price: i32 = 0,

    fn initFields(this: *Self1) void {
            
            
            
            
            JavaRc.store(&this.stats, array_N66000: { const array_N66000_array = Inheritance.allocateArray(i32, @intCast(3)) catch unreachable; @memset(array_N66000_array, 0); break :array_N66000 array_N66000_array; });
            JavaRc.store(&this.images, array_N66047: { const array_N66047_array = Inheritance.allocateArray(?*GDWorldImage, @intCast(0)) catch unreachable; @memset(array_N66047_array, null); break :array_N66047 array_N66047_array; });
            
            
    }
        

        pub fn create4(id: ?*String, name: ?*String, description: ?*String, animation: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit4(id, name, description, animation);
            return this;
        }

        pub fn jinit4(this: *Self1, id: ?*String, name: ?*String, description: ?*String, animation: ?*String) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.id, id);
            JavaRc.store(&this.name, name);
            JavaRc.store(&this.description, description);
            JavaRc.store(&this.animation, animation);
        }
    };
};

