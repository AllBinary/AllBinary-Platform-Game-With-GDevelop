// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const LinkedHashMap = @import("java/util/LinkedHashMap.zig").LinkedHashMap;
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDSettingsDialog = @import("org/allbinary/game/canvas/GDSettingsDialog.zig").GDSettingsDialog;
const System = @import("java/lang/System.zig").System;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Shared state of the objective, inventory and pause panels in a scene. 
pub const GDQuestUI = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDQuestUI";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    items: ?*LinkedHashMap = null,
    enabled: bool = false,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.items, (Inheritance.jx(LinkedHashMap.create()) orelse return));
        
    }

    pub fn create() *Self {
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
    

    pub fn panel(self: *Self, @"type": ?*String, title: ?*String, inventory: ?*String, w: i32, h: i32) ?*Panel {
        self.enabled = true;
        return Panel.create6(self, @"type", title, inventory, w, h);
    }
    

    pub fn reset(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.items) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.enabled = false;
    }
    

    // throws Exception
    pub fn quantity(self: *Self, data: ?*GDInstruction, inventory: ?*String, id: ?*String, count: i32) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.items) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ id })) orelse return)) {
            _ = Inheritance.cast(?*Item, (Inheritance.jx(jcall_N76729: { const jcall_N76729_jo = JavaRc.rd(self.items); const jcall_N76729_ja = .{ id, (Inheritance.jx(Item.create2(id, false)) orelse return) }; break :jcall_N76729 Inheritance.call((jcall_N76729_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N76729_ja); }) orelse return));
        }
        const total: i32 = Inheritance.larger(i32, @as(i32, 0), count);
        (Inheritance.cast(?*Item, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.items) orelse { Inheritance.raiseNull(); return; }), "get", .{ id })) orelse return)) orelse { Inheritance.raiseNull(); return; }).count = total;
        _ = Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return; }).base.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd((data orelse { Inheritance.raiseNull(); return; }).base.scene), String.plus(String.plus(String.plus(String.plus(String.literal("Inventories."), inventory), String.literal(".")), id), String.literal(".Count")), Inheritance.box(@as(i32, total)) });
    }
    

    // throws Exception
    pub fn process(self: *Self, data: ?*GDInstruction, instruction: ?*String) bool {
        const JReturn_17 = bool;
        if ((Inheritance.jx(Inheritance.call(String.literal("InventoryUI::DefineItem").?, "equals", .{ instruction })) orelse return Inheritance.none(JReturn_17))) {
            _ = Inheritance.cast(?*Item, (Inheritance.jx(jcall_N77275: { const jcall_N77275_jo = JavaRc.rd(self.items); const jcall_N77275_ja = .{ (Inheritance.jx(jcall_N77304: { const jcall_N77304_jo = data; const jcall_N77304_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).p(1)) orelse return Inheritance.none(JReturn_17)) }; break :jcall_N77304 (jcall_N77304_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).base.text(jcall_N77304_ja[0]); }) orelse return Inheritance.none(JReturn_17)), (Inheritance.jx(Item.create2((Inheritance.jx(jcall_N77387: { const jcall_N77387_jo = data; const jcall_N77387_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).p(2)) orelse return Inheritance.none(JReturn_17)) }; break :jcall_N77387 (jcall_N77387_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).base.text(jcall_N77387_ja[0]); }) orelse return Inheritance.none(JReturn_17)), (Inheritance.jx(Inheritance.call(String.literal("Consumable").?, "equals", .{ (Inheritance.jx(jcall_N77470: { const jcall_N77470_jo = data; const jcall_N77470_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).p(5)) orelse return Inheritance.none(JReturn_17)) }; break :jcall_N77470 (jcall_N77470_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).base.text(jcall_N77470_ja[0]); }) orelse return Inheritance.none(JReturn_17)) })) orelse return Inheritance.none(JReturn_17)))) orelse return Inheritance.none(JReturn_17)) }; break :jcall_N77275 Inheritance.call((jcall_N77275_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "put", jcall_N77275_ja); }) orelse return Inheritance.none(JReturn_17)));
            return true;
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Inventories::SetItemCount").?, "equals", .{ instruction })) orelse return Inheritance.none(JReturn_17))) {
            _ = (Inheritance.jx(self.quantity(data, (Inheritance.jx(jcall_N77628: { const jcall_N77628_jo = data; const jcall_N77628_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).p(3)) orelse return Inheritance.none(JReturn_17)) }; break :jcall_N77628 (jcall_N77628_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).base.text(jcall_N77628_ja[0]); }) orelse return Inheritance.none(JReturn_17)), (Inheritance.jx(jcall_N77692: { const jcall_N77692_jo = data; const jcall_N77692_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).p(4)) orelse return Inheritance.none(JReturn_17)) }; break :jcall_N77692 (jcall_N77692_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).base.text(jcall_N77692_ja[0]); }) orelse return Inheritance.none(JReturn_17)), Inheritance.toInteger(i32, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).n(2)) orelse return Inheritance.none(JReturn_17))))) orelse return Inheritance.none(JReturn_17));
            return true;
        }
        if (((Inheritance.jx(Inheritance.call(String.literal("InventoryUI::AddItems").?, "equals", .{ instruction })) orelse return Inheritance.none(JReturn_17)) or (Inheritance.jx(Inheritance.call(String.literal("Inventories::RemoveItem").?, "equals", .{ instruction })) orelse return Inheritance.none(JReturn_17)))) {
            const id: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(jcall_N77914: { const jcall_N77914_jo = data; const jcall_N77914_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).p(2)) orelse return Inheritance.none(JReturn_17)) }; break :jcall_N77914 (jcall_N77914_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).base.text(jcall_N77914_ja[0]); }) orelse return Inheritance.none(JReturn_17)));
            const current: i32 = (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.items) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "containsKey", .{ id })) orelse return Inheritance.none(JReturn_17))) (Inheritance.cast(?*Item, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.items) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "get", .{ id })) orelse return Inheritance.none(JReturn_17))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).count else @as(i32, 0));
            _ = (Inheritance.jx(self.quantity(data, (Inheritance.jx(jcall_N78165: { const jcall_N78165_jo = data; const jcall_N78165_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).p(1)) orelse return Inheritance.none(JReturn_17)) }; break :jcall_N78165 (jcall_N78165_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).base.text(jcall_N78165_ja[0]); }) orelse return Inheritance.none(JReturn_17)), id, (current +% ((if ((Inheritance.jx(Inheritance.call((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "endsWith", .{ String.literal("RemoveItem") })) orelse return Inheritance.none(JReturn_17))) -1 else Inheritance.toInteger(i32, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).n(3)) orelse return Inheritance.none(JReturn_17)))))))) orelse return Inheritance.none(JReturn_17));
            return true;
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Inventories::SetIsItemEquipped").?, "equals", .{ instruction })) orelse return Inheritance.none(JReturn_17))) {
            const item: ?*Item = Inheritance.upcast(?*Item, Inheritance.cast(?*Item, (Inheritance.jx(jcall_N78432: { const jcall_N78432_jo = JavaRc.rd(self.items); const jcall_N78432_ja = .{ (Inheritance.jx(jcall_N78461: { const jcall_N78461_jo = data; const jcall_N78461_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).p(2)) orelse return Inheritance.none(JReturn_17)) }; break :jcall_N78461 (jcall_N78461_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).base.text(jcall_N78461_ja[0]); }) orelse return Inheritance.none(JReturn_17)) }; break :jcall_N78432 Inheritance.call((jcall_N78432_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "get", jcall_N78432_ja); }) orelse return Inheritance.none(JReturn_17))));
            if (Object.isNull(item)) {
                return false;
            }
            _ = value_N78589: { const value_N78589_jo = item; const value_N78589_jv = (Inheritance.jx(Inheritance.call(String.literal("yes").?, "equalsIgnoreCase", .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).p(3)) orelse return Inheritance.none(JReturn_17)) })) orelse return Inheritance.none(JReturn_17)); Inheritance.fieldPointer((value_N78589_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "equipped").* = value_N78589_jv; break :value_N78589 {}; };
            return true;
        }
        _ = (Inheritance.jx(jcall_N78690: { const jcall_N78690_jo = data; const jcall_N78690_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).p(0)) orelse return Inheritance.none(JReturn_17)), JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).base.selection) }; break :jcall_N78690 (jcall_N78690_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).base.collect(jcall_N78690_ja[0], jcall_N78690_ja[1]); }) orelse return Inheritance.none(JReturn_17));
        var accepted: bool = false;
        const operation: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "substring", .{ ((Inheritance.jx(Inheritance.call((instruction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "lastIndexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_17)) +% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_17)));
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).base.selection))) orelse return Inheritance.none(JReturn_17))) |layer| {
            const jrcl_N78913 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78913);
            _ = JavaRc.rd(layer);
            if (!Object.same(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "questPanel").*), JavaRc.rd((jclinit_N78953: { if (Inheritance.initialize(Panel)) return Inheritance.none(JReturn_17); break :jclinit_N78953 Inheritance.Declaring(Panel, "EMPTY").EMPTY; })))) {
                accepted = Inheritance.logical(.either, accepted, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "questPanel").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).process(data, layer, operation)) orelse return Inheritance.none(JReturn_17)));
            }
        }
        return accepted;
    }
    pub const Task = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Task";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        title: ?*String = null,
        target: i32 = 0,
        reward: i32 = 0,
        progress: i32 = 0,
        claimed: bool = false,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
    }
        

        pub fn create3(title: ?*String, target: i32, reward: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(title, target, reward);
            return this;
        }

        pub fn jinit3(this: *Self1, title: ?*String, target: i32, reward: i32) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.title, title);
            this.target = Inheritance.larger(i32, @as(i32, 1), target);
            this.reward = reward;
        }
    };
    pub const Item = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Item";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        name: ?*String = null,
        consumable: bool = false,
        count: i32 = 0,
        equipped: bool = false,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
    }
        

        pub fn create2(name: ?*String, consumable: bool) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit2(name, consumable);
            return this;
        }

        pub fn jinit2(this: *Self1, name: ?*String, consumable: bool) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.name, name);
            this.consumable = consumable;
        }
    };
    pub const Panel = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Panel";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        ui: ?*GDQuestUI = null,
        @"type": ?*String = null,
        title: ?*String = null,
        inventory: ?*String = null,
        width: i32 = 0,
        height: i32 = 0,
        tasks: ?*LinkedHashMap = null,
        opened: bool = false,
        interactive: bool = false,
        closed: i64 = 0,
        used: i64 = 0,
        claimed: i64 = 0,
        sampled: i64 = 0,
        banner: ?*String = null,
        until: i64 = 0,
        previousScale: f64 = 0.0,
        markerX: i32 = 0,
        markerY: i32 = 0,
        pointing: bool = false,
        pub var EMPTY: ?*Panel = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(Panel.create6((Inheritance.jx(GDQuestUI.create()) orelse return), String.literal(""), String.literal(""), String.literal(""), 0, 0)) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDQuestUI$Panel");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDQuestUI$Panel");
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

    fn initFields(this: *Self1) void {
            
            
            
            
            
            
            JavaRc.store(&this.tasks, (Inheritance.jx(LinkedHashMap.create()) orelse return));
            
            this.interactive = true;
            this.closed = @as(i64, -1);
            this.used = @as(i64, -1);
            this.claimed = @as(i64, -1);
            this.sampled = @as(i64, -1);
            JavaRc.store(&this.banner, String.literal(""));
            
            this.previousScale = @as(f64, @floatFromInt(@as(i32, 1)));
            
            
            
    }
        

        pub fn create6(ui: ?*GDQuestUI, @"type": ?*String, title: ?*String, inventory: ?*String, width: i32, height: i32) *Self1 {
            if (Self1.jclinit()) return Inheritance.none(*Self1);
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit6(ui, @"type", title, inventory, width, height);
            return this;
        }

        pub fn jinit6(this: *Self1, ui: ?*GDQuestUI, @"type": ?*String, title: ?*String, inventory: ?*String, width: i32, height: i32) void {
            _ = &this;
            this.initFields(); if (Inheritance.thrown()) return;
            JavaRc.store(&this.ui, ui);
            JavaRc.store(&this.@"type", @"type");
            JavaRc.store(&this.title, title);
            JavaRc.store(&this.inventory, inventory);
            this.width = width;
            this.height = height;
        }
        

        pub fn show(self: *Self1, state: ?*GDInstructionState, open: bool) void {
            if ((self.opened == open)) {
                return;
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PauseDialog").?, "equals", .{ JavaRc.rd(self.@"type") })) orelse return)) {
                if (open) {
                    self.previousScale = Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").*;
                }
                Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "timeScale").* = (if (open) @as(f64, @floatFromInt(@as(i32, 0))) else self.previousScale);
            }
            self.opened = open;
            if (!open) {
                self.closed = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
            }
        }
        

        // throws Exception
        pub fn input(self: *Self1, data: ?*GDInstruction, layer: ?*GDGameLayer) void {
            const state: ?*GDInstructionState = Inheritance.upcast(?*GDInstructionState, JavaRc.rd((data orelse { Inheritance.raiseNull(); return; }).base.state));
            const frame: i64 = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "frameIndex", .{  })) orelse return);
            if ((frame == self.sampled)) {
                return;
            }
            self.sampled = frame;
            if (((self.opened and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Escape"))) orelse return)) and !(Inheritance.jx(Inheritance.call(String.literal("PauseDialog").?, "equals", .{ JavaRc.rd(self.@"type") })) orelse return))) {
                _ = (Inheritance.jx(Inheritance.call(self, "show", .{ state, false })) orelse return);
            }
            if ((!self.opened and !(Inheritance.jx(Inheritance.call(String.literal("InventoryBar").?, "equals", .{ JavaRc.rd(self.@"type") })) orelse return))) {
                return;
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("MissionsDialog").?, "equals", .{ JavaRc.rd(self.@"type") })) orelse return)) {
                var row: i32 = 0;
                for ((Inheritance.jx(Inheritance.forEachItems(?*Task, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.tasks) orelse { Inheritance.raiseNull(); return; }), "values", .{  })) orelse return))) orelse return)) |task| {
                    const jrcl_N69728 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69728);
                    _ = JavaRc.rd(task);
                    if (((!(task orelse { Inheritance.raiseNull(); return; }).claimed and ((task orelse { Inheritance.raiseNull(); return; }).progress >= (task orelse { Inheritance.raiseNull(); return; }).target)) and ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).titleHit(layer, Inheritance.arrayDupe(i32, &[_]i32{ self.width, self.height, 12, (@as(i32, 54) +% (row *% @as(i32, 44))), (self.width -% @as(i32, 24)), 40 }))) orelse return) == @as(i32, 0)))) {
                        self.claimed = frame;
                        (task orelse { Inheritance.raiseNull(); return; }).claimed = true;
                        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return; }).base.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.literal("ClaimedAmount"), Inheritance.box(@as(i32, JavaRc.rd((task orelse { Inheritance.raiseNull(); return; }).reward))) })) orelse return);
                    }
                    row +%= 1;
                }
            } else if ((Inheritance.jx(Inheritance.call(String.literal("PauseDialog").?, "equals", .{ JavaRc.rd(self.@"type") })) orelse return)) {
                if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).titleHit(layer, Inheritance.arrayDupe(i32, &[_]i32{ self.width, self.height, 0, 50, self.width, (self.height -% @as(i32, 50)) }))) orelse return) == @as(i32, 0))) {
                    _ = (Inheritance.jx(Inheritance.call(self, "show", .{ state, false })) orelse return);
                }
            } else if (self.interactive) {
                var slot: i32 = 0;
                for ((Inheritance.jx(Inheritance.forEachItems(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd((self.ui orelse { Inheritance.raiseNull(); return; }).items) orelse { Inheritance.raiseNull(); return; }), "keySet", .{  })) orelse return))) orelse return)) |key| {
                    const jrcl_N68474 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68474);
                    _ = JavaRc.rd(key);
                    const item: ?*Item = Inheritance.upcast(?*Item, Inheritance.cast(?*Item, (Inheritance.jx(Inheritance.call((JavaRc.rd((self.ui orelse { Inheritance.raiseNull(); return; }).items) orelse { Inheritance.raiseNull(); return; }), "get", .{ key })) orelse return)));
                    if (((item orelse { Inheritance.raiseNull(); return; }).count < @as(i32, 1))) {
                        continue;
                    }
                    const bar: bool = (Inheritance.jx(Inheritance.call(String.literal("InventoryBar").?, "equals", .{ JavaRc.rd(self.@"type") })) orelse return);
                    const x: i32 = (if (bar) (slot *% @as(i32, 84)) else @as(i32, 12));
                    const y: i32 = (if (bar) @as(i32, 8) else (@as(i32, 54) +% (slot *% @as(i32, 44))));
                    const w: i32 = (if (bar) @as(i32, 80) else (self.width -% @as(i32, 24)));
                    if (((item orelse { Inheritance.raiseNull(); return; }).consumable and (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.plus(String.literal("Num"), ((slot +% @as(i32, 1)))))) orelse return) or ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).titleHit(layer, Inheritance.arrayDupe(i32, &[_]i32{ self.width, self.height, x, y, w, (if (bar) @as(i32, 88) else @as(i32, 40)) }))) orelse return) == @as(i32, 0)))))) {
                        _ = (Inheritance.jx((JavaRc.rd(self.ui) orelse { Inheritance.raiseNull(); return; }).quantity(data, JavaRc.rd(self.inventory), key, ((item orelse { Inheritance.raiseNull(); return; }).count -% @as(i32, 1)))) orelse return);
                        self.used = frame;
                        break;
                    }
                    slot +%= 1;
                }
            }
        }
        

        // throws Exception
        pub fn process(self: *Self1, data: ?*GDInstruction, layer: ?*GDGameLayer, op: ?*String) bool {
            const JReturn_8 = bool;
            const state: ?*GDInstructionState = Inheritance.upcast(?*GDInstructionState, JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).base.state));
            _ = (Inheritance.jx(Inheritance.call(self, "input", .{ data, layer })) orelse return Inheritance.none(JReturn_8));
            {
                const jselector_9 = op;
                const jcase_9: usize = if (Object.equals(Object.of(jselector_9), String.literal("IsOpen"))) 0 else if (Object.equals(Object.of(jselector_9), String.literal("WasClosed"))) 1 else if (Object.equals(Object.of(jselector_9), String.literal("WasItemUsed"))) 2 else if (Object.equals(Object.of(jselector_9), String.literal("WasRewardClaimed"))) 3 else if (Object.equals(Object.of(jselector_9), String.literal("Toggle"))) 4 else if (Object.equals(Object.of(jselector_9), String.literal("Open"))) 5 else if (Object.equals(Object.of(jselector_9), String.literal("Close"))) 6 else if (Object.equals(Object.of(jselector_9), String.literal("SetInteractive"))) 7 else if (Object.equals(Object.of(jselector_9), String.literal("StartMission"))) 8 else if (Object.equals(Object.of(jselector_9), String.literal("CompleteMission"))) 9 else if (Object.equals(Object.of(jselector_9), String.literal("AddMission")) or Object.equals(Object.of(jselector_9), String.literal("AddObjective"))) 10 else if (Object.equals(Object.of(jselector_9), String.literal("AddObjectiveProgress")) or Object.equals(Object.of(jselector_9), String.literal("CompleteObjective")) or Object.equals(Object.of(jselector_9), String.literal("SetMissionProgress")) or Object.equals(Object.of(jselector_9), String.literal("AddMissionProgress"))) 11 else if (Object.equals(Object.of(jselector_9), String.literal("PointToObject"))) 12 else if (Object.equals(Object.of(jselector_9), String.literal("ClearTarget"))) 13 else 14;
                if (jcase_9 == 0) {
                    return self.opened;
                }
                if (jcase_9 == 1) {
                    return (self.closed == (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "frameIndex", .{  })) orelse return Inheritance.none(JReturn_8)));
                }
                if (jcase_9 == 2) {
                    return (self.used == (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "frameIndex", .{  })) orelse return Inheritance.none(JReturn_8)));
                }
                if (jcase_9 == 3) {
                    return (self.claimed == (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "frameIndex", .{  })) orelse return Inheritance.none(JReturn_8)));
                }
                if (jcase_9 == 4) {
                    _ = (Inheritance.jx(Inheritance.call(self, "show", .{ state, !self.opened })) orelse return Inheritance.none(JReturn_8));
                    
                }
                if (jcase_9 == 5) {
                    _ = (Inheritance.jx(Inheritance.call(self, "show", .{ state, true })) orelse return Inheritance.none(JReturn_8));
                    
                }
                if (jcase_9 == 6) {
                    _ = (Inheritance.jx(Inheritance.call(self, "show", .{ state, false })) orelse return Inheritance.none(JReturn_8));
                    
                }
                if (jcase_9 == 7) {
                    self.interactive = (Inheritance.jx(Inheritance.call(String.literal("yes").?, "equalsIgnoreCase", .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).p(1)) orelse return Inheritance.none(JReturn_8)) })) orelse return Inheritance.none(JReturn_8));
                    
                }
                if (jcase_9 == 8) {
                    JavaRc.store(&self.banner, Inheritance.upcast(@TypeOf(self.banner), String.plus(String.plus((Inheritance.jx(jcall_N71087: { const jcall_N71087_jo = data; const jcall_N71087_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).p(1)) orelse return Inheritance.none(JReturn_8)) }; break :jcall_N71087 (jcall_N71087_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).base.text(jcall_N71087_ja[0]); }) orelse return Inheritance.none(JReturn_8)), String.literal("  -  ")), (Inheritance.jx(jcall_N71158: { const jcall_N71158_jo = data; const jcall_N71158_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).p(2)) orelse return Inheritance.none(JReturn_8)) }; break :jcall_N71158 (jcall_N71158_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).base.text(jcall_N71158_ja[0]); }) orelse return Inheritance.none(JReturn_8)))));
                    self.until = (std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds() +% @as(i64, 4000));
                    
                }
                if (jcase_9 == 9) {
                    JavaRc.store(&self.banner, String.literal("Mission complete!"));
                    self.until = (std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds() +% @as(i64, 4000));
                    
                }
                if (jcase_9 == 10) {
                    const mission: bool = (Inheritance.jx(Inheritance.call((op orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "equals", .{ String.literal("AddMission") })) orelse return Inheritance.none(JReturn_8));
                    _ = Inheritance.cast(?*Task, (Inheritance.jx(jcall_N71504: { const jcall_N71504_jo = JavaRc.rd(self.tasks); const jcall_N71504_ja = .{ (Inheritance.jx(jcall_N71533: { const jcall_N71533_jo = data; const jcall_N71533_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).p(1)) orelse return Inheritance.none(JReturn_8)) }; break :jcall_N71533 (jcall_N71533_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).base.text(jcall_N71533_ja[0]); }) orelse return Inheritance.none(JReturn_8)), (Inheritance.jx(Task.create3((Inheritance.jx(jcall_N71617: { const jcall_N71617_jo = data; const jcall_N71617_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).p(2)) orelse return Inheritance.none(JReturn_8)) }; break :jcall_N71617 (jcall_N71617_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).base.text(jcall_N71617_ja[0]); }) orelse return Inheritance.none(JReturn_8)), Inheritance.toInteger(i32, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n((if (mission) @as(i32, 4) else @as(i32, 3)))) orelse return Inheritance.none(JReturn_8))), (if (mission) Inheritance.toInteger(i32, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n(5)) orelse return Inheritance.none(JReturn_8))) else @as(i32, 0)))) orelse return Inheritance.none(JReturn_8)) }; break :jcall_N71504 Inheritance.call((jcall_N71504_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "put", jcall_N71504_ja); }) orelse return Inheritance.none(JReturn_8)));
                    
                }
                if (jcase_9 == 11) {
                    const task: ?*Task = Inheritance.upcast(?*Task, Inheritance.cast(?*Task, (Inheritance.jx(jcall_N71908: { const jcall_N71908_jo = JavaRc.rd(self.tasks); const jcall_N71908_ja = .{ (Inheritance.jx(jcall_N71937: { const jcall_N71937_jo = data; const jcall_N71937_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).p(1)) orelse return Inheritance.none(JReturn_8)) }; break :jcall_N71937 (jcall_N71937_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).base.text(jcall_N71937_ja[0]); }) orelse return Inheritance.none(JReturn_8)) }; break :jcall_N71908 Inheritance.call((jcall_N71908_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "get", jcall_N71908_ja); }) orelse return Inheritance.none(JReturn_8))));
                    if (Object.isNull(task)) {
                        return false;
                    }
                    if ((Inheritance.jx(Inheritance.call((op orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "equals", .{ String.literal("CompleteObjective") })) orelse return Inheritance.none(JReturn_8))) {
                        (task orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).progress = (task orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).target;
                    } else if ((Inheritance.jx(Inheritance.call((op orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "equals", .{ String.literal("SetMissionProgress") })) orelse return Inheritance.none(JReturn_8))) {
                        _ = value_N72222: { const value_N72222_jo = task; const value_N72222_jv = Inheritance.toInteger(i32, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n(2)) orelse return Inheritance.none(JReturn_8))); Inheritance.fieldPointer((value_N72222_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "progress").* = value_N72222_jv; break :value_N72222 {}; };
                    } else {
                        (task orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).progress = ((task orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).progress +% Inheritance.toInteger(i32, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n(2)) orelse return Inheritance.none(JReturn_8))));
                    }
                    
                }
                if (jcase_9 == 12) {
                    const targets: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_8));
                    _ = (Inheritance.jx(jcall_N72451: { const jcall_N72451_jo = data; const jcall_N72451_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).p(2)) orelse return Inheritance.none(JReturn_8)), targets }; break :jcall_N72451 (jcall_N72451_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).base.collect(jcall_N72451_ja[0], jcall_N72451_ja[1]); }) orelse return Inheritance.none(JReturn_8));
                    self.pointing = !(Inheritance.jx(Inheritance.call((targets orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_8));
                    if (self.pointing) {
                        self.markerX = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((targets orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "get", .{ 0 })) orelse return Inheritance.none(JReturn_8))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).CenterX()) orelse return Inheritance.none(JReturn_8));
                        self.markerY = ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((targets orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "get", .{ 0 })) orelse return Inheritance.none(JReturn_8))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).Y()) orelse return Inheritance.none(JReturn_8)) -% @as(i32, 16));
                    }
                    
                }
                if (jcase_9 == 13) {
                    self.pointing = false;
                    
                }
                if (jcase_9 == 14) {
                    return false;
                }
            }
            return true;
        }
        

        pub fn paint(self: *Self1, graphics: ?*Graphics, x: i32, y: i32) void {
            if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.@"type") orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("Dialog") })) orelse return) and !self.opened)) {
                return;
            }
            const oldFont: ?*Font = Inheritance.upcast(?*Font, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getFont", .{  })) orelse return));
            const oldColor: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
            { // try
                var jgo_11: u8 = 0;
                jfin_11: {
                jtry_11: {
                _ = (Inheritance.jx(jcall_N73295: { const jcall_N73295_jo = graphics; const jcall_N73295_ja = .{ (Inheritance.jx(Inheritance.callStatic(Font, "getFont", .{ Inheritance.Declaring(Font, "FACE_SYSTEM").FACE_SYSTEM, Inheritance.Declaring(Font, "STYLE_BOLD").STYLE_BOLD, 16 })) orelse break :jtry_11) }; break :jcall_N73295 Inheritance.call((jcall_N73295_jo orelse { Inheritance.raiseNull(); break :jtry_11; }), "setFont", jcall_N73295_ja); }) orelse break :jtry_11);
                if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.@"type") orelse { Inheritance.raiseNull(); break :jtry_11; }), "equals", .{ String.literal("ObjectiveMarker") })) orelse break :jtry_11)) {
                    if (self.pointing) {
                        _ = (Inheritance.jx(GDSettingsDialog.center(graphics, String.literal("V"), self.markerX, self.markerY)) orelse break :jtry_11);
                    }
                    { jgo_11 = 1; break :jfin_11; }
                }
                if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.@"type") orelse { Inheritance.raiseNull(); break :jtry_11; }), "equals", .{ String.literal("MissionBanner") })) orelse break :jtry_11)) {
                    if ((std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds() < self.until)) {
                        _ = (Inheritance.jx(GDSettingsDialog.box(graphics, x, y, self.width, 46, 0x263e5b)) orelse break :jtry_11);
                        _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd(self.banner), (x +% @divTrunc(self.width, @as(i32, 2))), (y +% @as(i32, 23)))) orelse break :jtry_11);
                    }
                    { jgo_11 = 1; break :jfin_11; }
                }
                _ = (Inheritance.jx(GDSettingsDialog.box(graphics, x, y, self.width, self.height, 0x162840)) orelse break :jtry_11);
                _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd(self.title), (x +% @divTrunc(self.width, @as(i32, 2))), (y +% @as(i32, 18)))) orelse break :jtry_11);
                if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.@"type") orelse { Inheritance.raiseNull(); break :jtry_11; }), "equals", .{ String.literal("PauseDialog") })) orelse break :jtry_11)) {
                    _ = (Inheritance.jx(GDSettingsDialog.center(graphics, String.literal("Resume"), (x +% @divTrunc(self.width, @as(i32, 2))), (y +% @divTrunc(self.height, @as(i32, 2))))) orelse break :jtry_11);
                } else if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.@"type") orelse { Inheritance.raiseNull(); break :jtry_11; }), "startsWith", .{ String.literal("Inventory") })) orelse break :jtry_11)) {
                    var slot: i32 = 0;
                    for ((Inheritance.jx(Inheritance.forEachItems(?*Item, (Inheritance.jx(Inheritance.call((JavaRc.rd((self.ui orelse { Inheritance.raiseNull(); break :jtry_11; }).items) orelse { Inheritance.raiseNull(); break :jtry_11; }), "values", .{  })) orelse break :jtry_11))) orelse break :jtry_11)) |item| {
                        const jrcl_N74976 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74976);
                        _ = JavaRc.rd(item);
                        if (((item orelse { Inheritance.raiseNull(); break :jtry_11; }).count < @as(i32, 1))) {
                            continue;
                        }
                        const bar: bool = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.@"type") orelse { Inheritance.raiseNull(); break :jtry_11; }), "equals", .{ String.literal("InventoryBar") })) orelse break :jtry_11);
                        const left: i32 = (if (bar) ((x +% (slot *% @as(i32, 84))) +% @as(i32, 2)) else (x +% @as(i32, 12)));
                        const top: i32 = (if (bar) (y +% @as(i32, 10)) else ((y +% @as(i32, 54)) +% (slot *% @as(i32, 44))));
                        const w: i32 = (if (bar) @as(i32, 80) else (self.width -% @as(i32, 24)));
                        _ = (Inheritance.jx(GDSettingsDialog.box(graphics, left, top, w, (if (bar) @as(i32, 86) else @as(i32, 40)), (if ((item orelse { Inheritance.raiseNull(); break :jtry_11; }).equipped) @as(i32, 0x236e72) else @as(i32, 0x34516c)))) orelse break :jtry_11);
                        _ = (Inheritance.jx(GDSettingsDialog.center(graphics, JavaRc.rd((item orelse { Inheritance.raiseNull(); break :jtry_11; }).name), (left +% @divTrunc(w, @as(i32, 2))), (top +% ((if (bar) @as(i32, 26) else @as(i32, 20)))))) orelse break :jtry_11);
                        if (bar) {
                            _ = (Inheritance.jx(GDSettingsDialog.center(graphics, String.plus(String.literal("x"), (item orelse { Inheritance.raiseNull(); break :jtry_11; }).count), (left +% @divTrunc(w, @as(i32, 2))), (top +% @as(i32, 60)))) orelse break :jtry_11);
                        }
                        slot +%= 1;
                    }
                } else {
                    var row: i32 = 0;
                    for ((Inheritance.jx(Inheritance.forEachItems(?*Task, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.tasks) orelse { Inheritance.raiseNull(); break :jtry_11; }), "values", .{  })) orelse break :jtry_11))) orelse break :jtry_11)) |task| {
                        const jrcl_N74189 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74189);
                        _ = JavaRc.rd(task);
                        const progress: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(Inheritance.smaller(i32, (task orelse { Inheritance.raiseNull(); break :jtry_11; }).progress, (task orelse { Inheritance.raiseNull(); break :jtry_11; }).target), String.literal(" / ")), (task orelse { Inheritance.raiseNull(); break :jtry_11; }).target));
                        const done: bool = ((task orelse { Inheritance.raiseNull(); break :jtry_11; }).progress >= (task orelse { Inheritance.raiseNull(); break :jtry_11; }).target);
                        const claim: bool = ((!(task orelse { Inheritance.raiseNull(); break :jtry_11; }).claimed and done) and ((task orelse { Inheritance.raiseNull(); break :jtry_11; }).reward > @as(i32, 0)));
                        _ = (Inheritance.jx(GDSettingsDialog.text(graphics, String.plus(String.plus(JavaRc.rd((task orelse { Inheritance.raiseNull(); break :jtry_11; }).title), String.literal("   ")), ((if (claim) String.plus(String.literal("Claim "), (task orelse { Inheritance.raiseNull(); break :jtry_11; }).reward) else progress))), (x +% @as(i32, 15)), (y +% ((if (self.opened) (@as(i32, 74) +% (@as(i32, 44) *% row)) else (@as(i32, 45) +% (@as(i32, 25) *% row))))), (if (done) @as(i32, 0x8ce6aa) else @as(i32, 0xe4edf4)))) orelse break :jtry_11);
                        row +%= 1;
                    }
                }
                }
                }
                const jsaved_11 = Inheritance.takeException();
                {
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setFont", .{ oldFont })) orelse return);
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ oldColor })) orelse return);
                }
                Inheritance.restoreException(jsaved_11);
                if (Inheritance.thrown()) return;
                if (jgo_11 == 1) { return; }
            }
        }
    };
};

