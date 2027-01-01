// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const Array = @import("java/lang/reflect/Array.zig").Array;
const NumberFormat = @import("java/text/NumberFormat.zig").NumberFormat;
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDRichText = @import("org/allbinary/game/layer/GDRichText.zig").GDRichText;
const SoftJoystickInterface = @import("org/allbinary/game/layer/SoftJoystickInterface.zig").SoftJoystickInterface;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GDCharacterSelector = @import("org/allbinary/game/canvas/GDCharacterSelector.zig").GDCharacterSelector;
const GDDialogueBox = @import("org/allbinary/game/canvas/GDDialogueBox.zig").GDDialogueBox;
const GDDirectories = @import("org/allbinary/game/canvas/GDDirectories.zig").GDDirectories;
const GDFieldPath = @import("org/allbinary/game/canvas/GDFieldPath.zig").GDFieldPath;
const GDGlobals = @import("org/allbinary/game/canvas/GDGlobals.zig").GDGlobals;
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDInstructionVariables = @import("org/allbinary/game/canvas/GDInstructionVariables.zig").GDInstructionVariables;
const GDLinkedGrid = @import("org/allbinary/game/canvas/GDLinkedGrid.zig").GDLinkedGrid;
const GDRecolorizer = @import("org/allbinary/game/canvas/GDRecolorizer.zig").GDRecolorizer;
const GDSceneGlobals = @import("org/allbinary/game/canvas/GDSceneGlobals.zig").GDSceneGlobals;
const GDShopDialog = @import("org/allbinary/game/canvas/GDShopDialog.zig").GDShopDialog;
const GDUpgradePicker = @import("org/allbinary/game/canvas/GDUpgradePicker.zig").GDUpgradePicker;
const GDWeaponHud = @import("org/allbinary/game/canvas/GDWeaponHud.zig").GDWeaponHud;
const Integer = @import("java/lang/Integer.zig").Integer;
const Long = @import("java/lang/Long.zig").Long;
const Character = @import("java/lang/Character.zig").Character;
const Double = @import("java/lang/Double.zig").Double;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const StringBuilder = @import("java/lang/StringBuilder.zig").StringBuilder;
const Number = @import("java/lang/Number.zig").Number;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const NumberFormatException = @import("java/lang/NumberFormatException.zig").NumberFormatException;
const UnsupportedOperationException = @import("java/lang/UnsupportedOperationException.zig").UnsupportedOperationException;
const Math = @import("java/lang/Math.zig").Math;
const Hsl = GDRecolorizer.Hsl;
const Channel = GDGlobals.Channel;

// Resolve operands against the selected instance and the generated scene and game globals. 
pub const GDInstructionOperands = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDInstructionOperands";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    scene: ?*GDSceneGlobals = null,
    game: ?*GDGlobals = null,
    state: ?*GDInstructionState = null,
    variables: ?*GDInstructionVariables = null,
    util: ?*GDUtil = null,
    arguments: ?*HashMap = null,
    selection: ?*ArrayList = null,
    other: ?*ArrayList = null,
    context: []?*GDGameLayer = &.{},
    selected: i32 = 0,
    nearestNode: i32 = 0,
    instanceFilters: []i32 = &.{},
    pointerSource: bool = false,
    pointerSelection: ?*String = null,
    countLayers: ?*ArrayList = null,
    positionFilters: ?*ArrayList = null,
    pointOffsetX: i32 = 0,
    pointOffsetY: i32 = 0,
    pub const RANKS_PER_SUIT: i32 = 13;
    pub const SUITS: i32 = 4;
    pub const GRID_NEIGHBORS: ?*String = String.literal("__Minesweeper.Neighbors");
    pub var NO_FILTERS: []i32 = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NO_FILTERS, array_N67972: { const array_N67972_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N67972_array, 0); break :array_N67972 array_N67972_array; });
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDInstructionOperands");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDInstructionOperands");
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
        
        
        
        
        JavaRc.store(&this.util, Inheritance.upcast(?*GDUtil, (Inheritance.jx(GDUtil.getInstance()) orelse return)));
        JavaRc.store(&this.arguments, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.selection, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.other, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.context, array_N67811: { const array_N67811_array = Inheritance.allocateArray(?*GDGameLayer, @intCast(0)) catch unreachable; @memset(array_N67811_array, null); break :array_N67811 array_N67811_array; });
        
        this.nearestNode = -1;
        JavaRc.store(&this.instanceFilters, GDInstructionOperands.NO_FILTERS);
        
        JavaRc.store(&this.pointerSelection, String.literal(""));
        JavaRc.store(&this.countLayers, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.positionFilters, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
    }
    

    pub fn cardColor(id: f64) ?*String {
        if (Self.jclinit()) return Inheritance.none(?*String);
        return Inheritance.upcast(?*String, (if ((id <= @as(f64, @floatFromInt(((@as(i32, 2) *% GDInstructionOperands.RANKS_PER_SUIT) -% @as(i32, 1)))))) String.literal("Red") else String.literal("Black")));
    }
    

    // throws Exception
    pub fn cardId(self: *Self, layer: ?*GDGameLayer, behavior: ?*String) f64 {
        const JReturn_2 = f64;
        const path_: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.literal("__behavior."), behavior), String.literal(".CardId")));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "has", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "gdObject").*), path_ })) orelse return Inheritance.none(JReturn_2))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        return Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "gdObject").*), path_ });
    }
    

    // throws Exception
    pub fn setCardId(self: *Self, layer: ?*GDGameLayer, behavior: ?*String, id: f64) void {
        _ = Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.plus(String.plus(String.literal("__behavior."), behavior), String.literal(".CardId")), Inheritance.box(@as(f64, id)) });
    }
    

    pub fn cardNumber(id: f64, member: ?*String) f64 {
        const JReturn_4 = f64;
        if (Self.jclinit()) return Inheritance.none(f64);
        if ((Inheritance.jx(Inheritance.call(String.literal("Value").?, "equals", .{ member })) orelse return Inheritance.none(JReturn_4))) {
            return Inheritance.floatRemainder(f64, id, @as(f64, @floatFromInt(GDInstructionOperands.RANKS_PER_SUIT)));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("SuiteId").?, "equals", .{ member })) orelse return Inheritance.none(JReturn_4))) {
            return @floor((id / @as(f64, @floatFromInt(GDInstructionOperands.RANKS_PER_SUIT))));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Id").?, "equals", .{ member })) orelse return Inheritance.none(JReturn_4))) {
            return id;
        }
        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Unknown card property "), member) })) orelse return Inheritance.none(JReturn_4))); return Inheritance.none(JReturn_4); }
    }
    

    // throws Exception
    pub fn checkCard(self: *Self, layer: ?*GDGameLayer, @"type": ?*String, behavior: ?*String, expression: ?*String) bool {
        const JReturn_5 = bool;
        const id: f64 = (Inheritance.jx(self.cardId(layer, behavior)) orelse return Inheritance.none(JReturn_5));
        if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "endsWith", .{ String.literal("::CheckColor") })) orelse return Inheritance.none(JReturn_5))) {
            return Inheritance.call(((Inheritance.jx(GDInstructionOperands.cardColor(id)) orelse return Inheritance.none(JReturn_5)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "equals", .{ (Inheritance.jx(Inheritance.call(self, "text", .{ expression })) orelse return Inheritance.none(JReturn_5)) });
        }
        return ((Inheritance.jx(GDInstructionOperands.cardNumber(id, (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "substring", .{ ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "lastIndexOf", .{ String.literal("::Check") })) orelse return Inheritance.none(JReturn_5)) +% @as(i32, 7)) })) orelse return Inheritance.none(JReturn_5)))) orelse return Inheritance.none(JReturn_5)) == (Inheritance.jx(Inheritance.call(self, "number", .{ expression })) orelse return Inheritance.none(JReturn_5)));
    }
    

    pub fn sourceLayer(self: *Self, candidates: ?*ArrayList) ?*GDGameLayer {
        const JReturn_6 = ?*GDGameLayer;
        if (self.pointerSource) {
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, candidates)) orelse return Inheritance.none(JReturn_6))) |candidate| {
                const jrcl_N68135 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68135);
                _ = JavaRc.rd(candidate);
                if ((Inheritance.jx(jcall_N68148: { const jcall_N68148_jo = JavaRc.rd(self.state); const jcall_N68148_ja = .{ candidate, (Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).MouseX()) orelse return Inheritance.none(JReturn_6)), (Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).MouseY()) orelse return Inheritance.none(JReturn_6)) }; break :jcall_N68148 (jcall_N68148_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).overPointer(jcall_N68148_ja[0], jcall_N68148_ja[1], jcall_N68148_ja[2]); }) orelse return Inheritance.none(JReturn_6))) {
                    return JavaRc.hold(jrcl_N68135 - 1, Inheritance.upcast(?*GDGameLayer, candidate));
                }
            }
        }
        if (((self.nearestNode >= @as(i32, 0)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "nearestByNode").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "containsKey", .{ Inheritance.box(@as(i32, JavaRc.rd(self.nearestNode))) })) orelse return Inheritance.none(JReturn_6)))) {
            const nearest: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "nearestByNode").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "get", .{ Inheritance.box(@as(i32, JavaRc.rd(self.nearestNode))) })) orelse return Inheritance.none(JReturn_6))));
            if ((Inheritance.jx(Inheritance.call((candidates orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "contains", .{ nearest })) orelse return Inheritance.none(JReturn_6))) {
                return Inheritance.upcast(?*GDGameLayer, nearest);
            }
        }
        if (((self.selected < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "size", .{  })) orelse return Inheritance.none(JReturn_6))) and (Inheritance.jx(jcall_N68641: { const jcall_N68641_jo = candidates; const jcall_N68641_ja = .{ Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "get", .{ self.selected })) orelse return Inheritance.none(JReturn_6))) }; break :jcall_N68641 Inheritance.call((jcall_N68641_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "contains", jcall_N68641_ja); }) orelse return Inheritance.none(JReturn_6)))) {
            return Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call((JavaRc.rd(self.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "get", .{ self.selected })));
        }
        for ((Inheritance.notNull(JavaRc.rd(self.context)) orelse return Inheritance.none(JReturn_6))) |candidate| {
            const jrcl_N68772 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68772);
            _ = JavaRc.rd(candidate);
            if ((!Object.isNull(candidate) and (Inheritance.jx(Inheritance.call((candidates orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "contains", .{ candidate })) orelse return Inheritance.none(JReturn_6)))) {
                return JavaRc.hold(jrcl_N68772 - 1, Inheritance.upcast(?*GDGameLayer, candidate));
            }
        }
        return Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call((candidates orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "get", .{ 0 })));
    }
    

    pub fn addPositionFilter(self: *Self, target: ?*String, horizontal: bool, op: ?*String, threshold: ?*String, inverted: bool) void {
        _ = jcall_N69633: { const jcall_N69633_jo = JavaRc.rd(self.positionFilters); const jcall_N69633_ja = .{ (Inheritance.jx(PositionFilter.create5(target, horizontal, op, threshold, inverted)) orelse return) }; break :jcall_N69633 Inheritance.call((jcall_N69633_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N69633_ja); };
    }
    

    // throws Exception
    pub fn pickedCount(self: *Self, target: ?*String, candidates: ?*ArrayList) i32 {
        const JReturn_11 = i32;
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.positionFilters) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_11))) {
            return Inheritance.call((candidates orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "size", .{  });
        }
        var count: i32 = 0;
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, candidates)) orelse return Inheritance.none(JReturn_11))) |candidate| {
            const jrcl_N69968 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69968);
            _ = JavaRc.rd(candidate);
            var picked: bool = true;
            for ((Inheritance.jx(Inheritance.forEachItems(?*PositionFilter, JavaRc.rd(self.positionFilters))) orelse return Inheritance.none(JReturn_11))) |filter| {
                const jrcl_N70009 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70009);
                _ = JavaRc.rd(filter);
                if ((Inheritance.jx(Inheritance.call((JavaRc.rd((filter orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).target) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "equals", .{ target })) orelse return Inheritance.none(JReturn_11))) {
                    const position: f64 = @as(f64, @floatFromInt((if ((filter orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).horizontal) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((candidate orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).X()) orelse return Inheritance.none(JReturn_11)) else (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((candidate orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).Y()) orelse return Inheritance.none(JReturn_11)))));
                    if (((filter orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).inverted == (Inheritance.jx(GDInstructionOperands.compare(position, JavaRc.rd((filter orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).op), (Inheritance.jx(Inheritance.call(self, "number", .{ JavaRc.rd((filter orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).threshold) })) orelse return Inheritance.none(JReturn_11)))) orelse return Inheritance.none(JReturn_11)))) {
                        picked = false;
                        break;
                    }
                }
            }
            if (picked) {
                count +%= 1;
            }
        }
        return count;
    }
    

    // throws Exception
    pub fn countInstances(self: *Self, target: ?*String, picked: bool) i32 {
        const JReturn_14 = i32;
        if (picked) {
            _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ target, JavaRc.rd(self.countLayers) })) orelse return Inheritance.none(JReturn_14));
        } else {
            _ = (Inheritance.jx(self.collectScene(target, JavaRc.rd(self.countLayers))) orelse return Inheritance.none(JReturn_14));
        }
        return (if (picked) (Inheritance.jx(self.pickedCount(target, JavaRc.rd(self.countLayers))) orelse return Inheritance.none(JReturn_14)) else (Inheritance.jx(Inheritance.call((JavaRc.rd(self.countLayers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "size", .{  })) orelse return Inheritance.none(JReturn_14)));
    }
    

    pub fn create2(scene: ?*GDSceneGlobals, game: ?*GDGlobals) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(scene, game);
        return this;
    }

    pub fn jinit2(this: *Self, scene: ?*GDSceneGlobals, game: ?*GDGlobals) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.scene, scene);
        JavaRc.store(&this.game, game);
        JavaRc.store(&this.state, Inheritance.upcast(@TypeOf(this.state), Inheritance.fieldPointer((scene orelse { Inheritance.raiseNull(); return; }), "instructions").*));
        JavaRc.store(&this.variables, Inheritance.upcast(@TypeOf(this.variables), Inheritance.fieldPointer((this.state orelse { Inheritance.raiseNull(); return; }), "variables").*));
    }
    

    // throws Exception
    pub fn collect(self: *Self, name: ?*String, list: ?*ArrayList) void {
        _ = (Inheritance.jx(self.collectScene(name, list)) orelse return);
        if ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.pointerSelection) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pointerSelection) orelse { Inheritance.raiseNull(); return; }), "equals", .{ name })) orelse return))) {
            {
                var n: i32 = ((Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
                while ((n >= @as(i32, 0))) : (n -%= 1) {
                const jrcl_N71308 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71308);
                if (!(Inheritance.jx(jcall_N71326: { const jcall_N71326_jo = JavaRc.rd(self.state); const jcall_N71326_ja = .{ Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return; }), "get", .{ n })) orelse return)), (Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return; }).MouseX()) orelse return), (Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return; }).MouseY()) orelse return) }; break :jcall_N71326 (jcall_N71326_jo orelse { Inheritance.raiseNull(); return; }).overPointer(jcall_N71326_ja[0], jcall_N71326_ja[1], jcall_N71326_ja[2]); }) orelse return)) {
                    _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return; }), "remove", .{ n })) orelse return));
                }
                }
            }
        }
        for ((Inheritance.notNull(JavaRc.rd(self.instanceFilters)) orelse return)) |node| {
            const jrcl_N71615 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71615);
            _ = (Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return; }).picks(node)) orelse return) orelse { Inheritance.raiseNull(); return; }).restrict(list)) orelse return);
        }
    }
    

    // throws Exception
    pub fn copyGridFields(self: *Self, source: ?*GDGameLayer, target: ?*GDGameLayer, fields: [][]?*String) bool {
        const JReturn_19 = bool;
        if ((((Object.isNull(source) or Object.isNull(target)) or (Inheritance.jx((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }).isDestroyed()) orelse return Inheritance.none(JReturn_19))) or (Inheritance.jx((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }).isDestroyed()) orelse return Inheritance.none(JReturn_19)))) {
            return false;
        }
        for ((Inheritance.notNull(fields) orelse return Inheritance.none(JReturn_19))) |field| {
            const jrcl_N71980 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71980);
            _ = JavaRc.rd(field);
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "name").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "equals", .{ JavaRc.rd((Inheritance.at(field, 0) orelse return Inheritance.none(JReturn_19)).*) })) orelse return Inheritance.none(JReturn_19))) {
                continue;
            }
            const path_: ?*String = Inheritance.upcast(?*String, JavaRc.rd((Inheritance.at(field, 1) orelse return Inheritance.none(JReturn_19)).*));
            const value: ?Object = Inheritance.upcast(?Object, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "has", .{ JavaRc.rd(Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "gdObject").*), path_ })) orelse return Inheritance.none(JReturn_19))) Inheritance.toObject((Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "gdObject").*), path_ })) orelse return Inheritance.none(JReturn_19))) else Inheritance.toObject(JavaRc.rd((Inheritance.at(field, 2) orelse return Inheritance.none(JReturn_19)).*))));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "gdObject").*), path_, value })) orelse return Inheritance.none(JReturn_19));
        }
        return true;
    }
    

    // throws Exception
    pub fn collectScene(self: *Self, name: ?*String, list: ?*ArrayList) void {
        _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return; }), "releasedGroups").*) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ name })) orelse return)) {
            const picked: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return; }), "releasedGroups").*) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return)));
            if (!(Inheritance.jx((picked orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return; }), "add", .{ picked })) orelse return);
            }
            return;
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "collect", .{ JavaRc.rd(self.scene), name, list })) orelse return);
        if ((Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "collect", .{ JavaRc.rd(self.game), name, list })) orelse return);
        }
    }
    

    // throws Exception
    pub fn owner(self: *Self, path_: ?*String) ?Object {
        const JReturn_22 = ?Object;
        const dot: i32 = (Inheritance.jx(Inheritance.call((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_22));
        const bracket: i32 = (Inheritance.jx(Inheritance.call((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "indexOf", .{ @as(u16, '[') })) orelse return Inheritance.none(JReturn_22));
        const end: i32 = (if ((bracket < @as(i32, 0))) dot else (if ((dot < @as(i32, 0))) bracket else Inheritance.smaller(i32, dot, bracket)));
        const root: ?*String = Inheritance.upcast(?*String, (if ((end < @as(i32, 0))) path_ else (Inheritance.jx(path_.?.substring2(0, end)) orelse return Inheritance.none(JReturn_22))));
        if ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "has", .{ JavaRc.rd(self.scene), root })) orelse return Inheritance.none(JReturn_22)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "has", .{ JavaRc.rd(self.game), root })) orelse return Inheritance.none(JReturn_22)))) {
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, JavaRc.rd(self.game)));
        }
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, JavaRc.rd(self.scene)));
    }
    

    pub fn unquote(value: ?*String) ?*String {
        const JReturn_23 = ?*String;
        if (Self.jclinit()) return Inheritance.none(?*String);
        if (((((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "length", .{  })) orelse return Inheritance.none(JReturn_23)) >= @as(i32, 2)) and (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "startsWith", .{ String.literal("\"") })) orelse return Inheritance.none(JReturn_23))) and (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "endsWith", .{ String.literal("\"") })) orelse return Inheritance.none(JReturn_23)))) {
            const literal: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(value.?.substring2(1, ((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "length", .{  })) orelse return Inheritance.none(JReturn_23)) -% @as(i32, 1)))) orelse return Inheritance.none(JReturn_23)));
            if (((Inheritance.jx(Inheritance.call((literal orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "indexOf", .{ @as(u16, '\\') })) orelse return Inheritance.none(JReturn_23)) < @as(i32, 0))) {
                return Inheritance.upcast(?*String, literal);
            }
            const text_: ?*StringBuilder = (Inheritance.jx(StringBuilder.create()) orelse return Inheritance.none(JReturn_23));
            {
                var i: i32 = 0;
                while ((i < (Inheritance.jx(Inheritance.call((literal orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "length", .{  })) orelse return Inheritance.none(JReturn_23)))) : (i +%= 1) {
                const jrcl_N74101 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74101);
                const ch: u16 = (Inheritance.jx(Inheritance.call((literal orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "charAt", .{ i })) orelse return Inheritance.none(JReturn_23));
                if (((@as(i32, ch) == @as(i32, @as(u16, '\\'))) and ((i +% @as(i32, 1)) < (Inheritance.jx(Inheritance.call((literal orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "length", .{  })) orelse return Inheritance.none(JReturn_23))))) {
                    const escaped: u16 = (Inheritance.jx(Inheritance.call((literal orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "charAt", .{ value_N74356: { i +%= 1; break :value_N74356 i; } })) orelse return Inheritance.none(JReturn_23));
                    if (((@as(i32, escaped) != @as(i32, @as(u16, '\\'))) and (@as(i32, escaped) != @as(i32, @as(u16, '"'))))) {
                        _ = (Inheritance.jx(Inheritance.call((text_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "append", .{ @as(u16, '\\') })) orelse return Inheritance.none(JReturn_23));
                    }
                    _ = (Inheritance.jx(Inheritance.call((text_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "append", .{ escaped })) orelse return Inheritance.none(JReturn_23));
                } else {
                    _ = (Inheritance.jx(Inheritance.call((text_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "append", .{ ch })) orelse return Inheritance.none(JReturn_23));
                }
                }
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(text_)));
        }
        return Inheritance.upcast(?*String, value);
    }
    

    pub fn compare(left: f64, op: ?*String, right: f64) bool {
        const JReturn_25 = bool;
        if (Self.jclinit()) return Inheritance.none(bool);
        {
            const jselector_26 = op;
            const jcase_26: usize = if (Object.equals(Object.of(jselector_26), String.literal("=")) or Object.equals(Object.of(jselector_26), String.literal("=="))) 0 else if (Object.equals(Object.of(jselector_26), String.literal("!=")) or Object.equals(Object.of(jselector_26), String.literal("<>"))) 1 else if (Object.equals(Object.of(jselector_26), String.literal("<"))) 2 else if (Object.equals(Object.of(jselector_26), String.literal("<="))) 3 else if (Object.equals(Object.of(jselector_26), String.literal(">"))) 4 else if (Object.equals(Object.of(jselector_26), String.literal(">="))) 5 else 6;
            if (jcase_26 == 0) {
                return (left == right);
            }
            if (jcase_26 == 1) {
                return (left != right);
            }
            if (jcase_26 == 2) {
                return (left < right);
            }
            if (jcase_26 == 3) {
                return (left <= right);
            }
            if (jcase_26 == 4) {
                return (left > right);
            }
            if (jcase_26 == 5) {
                return (left >= right);
            }
            if (jcase_26 == 6) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Comparison "), op) })) orelse return Inheritance.none(JReturn_25))); return Inheritance.none(JReturn_25); }
            }
            unreachable;
        }
    }
    

    pub fn expressionProperty(self: *Self, anyType: ?*GDObject, name: ?*String) f64 {
        _ = &self;
        return GDInstructionOperands.property(anyType, name);
    }
    

    pub fn halfExtent(anyType: ?*GDObject, horizontal: bool) f64 {
        const JReturn_28 = f64;
        if (Self.jclinit()) return Inheritance.none(f64);
        const width: f64 = @as(f64, @floatFromInt((if (horizontal) Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "width").* else Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "height").*)));
        const height: f64 = @as(f64, @floatFromInt((if (horizontal) Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "height").* else Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "width").*)));
        const angle: i32 = @rem(@as(i32, (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).Angle()) orelse return Inheritance.none(JReturn_28))), @as(i32, 180));
        if ((angle == @as(i32, 0))) {
            return (width * @as(f64, 0.5));
        }
        if ((Inheritance.abs(angle) == @as(i32, 90))) {
            return (height * @as(f64, 0.5));
        }
        const radians: f64 = std.math.degreesToRadians(@as(f64, @floatFromInt(angle)));
        return ((((Inheritance.abs(@cos(radians)) * width) + (Inheritance.abs(@sin(radians)) * height))) * @as(f64, 0.5));
    }
    

    pub fn edgeCoordinate(layer: ?*GDGameLayer, side: ?*String) f64 {
        const JReturn_29 = f64;
        if (Self.jclinit()) return Inheritance.none(f64);
        const horizontal: bool = ((Inheritance.jx(Inheritance.call(String.literal("BoundingBoxLeft").?, "equals", .{ side })) orelse return Inheritance.none(JReturn_29)) or (Inheritance.jx(Inheritance.call(String.literal("BoundingBoxRight").?, "equals", .{ side })) orelse return Inheritance.none(JReturn_29)));
        return ((Inheritance.jx(GDInstructionOperands.property(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "gdObject").*), side)) orelse return Inheritance.none(JReturn_29)) - @as(f64, @floatFromInt(((if (horizontal) (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).spriteOriginX()) orelse return Inheritance.none(JReturn_29)) else (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).spriteOriginY()) orelse return Inheritance.none(JReturn_29)))))));
    }
    

    pub fn movingCenter(layer: ?*GDGameLayer, horizontal: bool) f64 {
        const JReturn_30 = f64;
        if (Self.jclinit()) return Inheritance.none(f64);
        const origin: i32 = (if (horizontal) (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }).spriteOriginX()) orelse return Inheritance.none(JReturn_30)) else (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }).spriteOriginY()) orelse return Inheritance.none(JReturn_30)));
        if ((origin == @as(i32, 0))) {
            return Inheritance.callStatic(GDInstructionOperands, "property", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "gdObject").*), (if (horizontal) String.literal("BoundingBoxCenterX") else String.literal("BoundingBoxCenterY")) });
        }
        return (((if (horizontal) (@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }).X()) orelse return Inheritance.none(JReturn_30)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "width").*)) * @as(f64, 0.5))) else (@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }).Y()) orelse return Inheritance.none(JReturn_30)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }), "height").*)) * @as(f64, 0.5))))) - @as(f64, @floatFromInt(origin)));
    }
    

    pub fn distanceToClosestEdge(center: ?*GDGameLayer, moving: ?*GDGameLayer) f64 {
        const JReturn_31 = f64;
        if (Self.jclinit()) return Inheritance.none(f64);
        const x: f64 = (Inheritance.jx(GDInstructionOperands.movingCenter(moving, true)) orelse return Inheritance.none(JReturn_31));
        const y: f64 = (Inheritance.jx(GDInstructionOperands.movingCenter(moving, false)) orelse return Inheritance.none(JReturn_31));
        const left: f64 = (Inheritance.jx(GDInstructionOperands.edgeCoordinate(center, String.literal("BoundingBoxLeft"))) orelse return Inheritance.none(JReturn_31));
        const right: f64 = (Inheritance.jx(GDInstructionOperands.edgeCoordinate(center, String.literal("BoundingBoxRight"))) orelse return Inheritance.none(JReturn_31));
        const top: f64 = (Inheritance.jx(GDInstructionOperands.edgeCoordinate(center, String.literal("BoundingBoxTop"))) orelse return Inheritance.none(JReturn_31));
        const bottom: f64 = (Inheritance.jx(GDInstructionOperands.edgeCoordinate(center, String.literal("BoundingBoxBottom"))) orelse return Inheritance.none(JReturn_31));
        if (((((x >= left) and (x <= right)) and (y >= top)) and (y <= bottom))) {
            return Inheritance.smaller(f64, Inheritance.smaller(f64, (x - left), (right - x)), Inheritance.smaller(f64, (y - top), (bottom - y)));
        }
        return Inheritance.callStatic(Math, "hypot", .{ (x - Inheritance.larger(f64, left, Inheritance.smaller(f64, right, x))), (y - Inheritance.larger(f64, top, Inheritance.smaller(f64, bottom, y))) });
    }
    

    // throws Exception
    pub fn rectangleObjects(self: *Self, name: ?*String) void {
        if (Object.instanceOf(Object.of((Inheritance.jx(Inheritance.call((JavaRc.rd(self.arguments) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return)), GDGameLayer)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            _ = (Inheritance.jx(jcall_N78163: { const jcall_N78163_jo = JavaRc.rd(self.other); const jcall_N78163_ja = .{ (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.arguments) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return))) orelse return) }; break :jcall_N78163 Inheritance.call((jcall_N78163_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N78163_ja); }) orelse return);
        } else {
            _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ name, JavaRc.rd(self.other) })) orelse return);
        }
    }
    

    pub fn property(anyType: ?*GDObject, name: ?*String) f64 {
        const JReturn_33 = f64;
        if (Self.jclinit()) return Inheritance.none(f64);
        {
            const jselector_34 = name;
            const jcase_34: usize = if (Object.equals(Object.of(jselector_34), String.literal("Opacity"))) 0 else if (Object.equals(Object.of(jselector_34), String.literal("CurrentTime"))) 1 else if (Object.equals(Object.of(jselector_34), String.literal("Duration"))) 2 else if (Object.equals(Object.of(jselector_34), String.literal("Volume"))) 3 else if (Object.equals(Object.of(jselector_34), String.literal("PlaybackSpeed"))) 4 else if (Object.equals(Object.of(jselector_34), String.literal("Width"))) 5 else if (Object.equals(Object.of(jselector_34), String.literal("Height"))) 6 else if (Object.equals(Object.of(jselector_34), String.literal("X"))) 7 else if (Object.equals(Object.of(jselector_34), String.literal("Y"))) 8 else if (Object.equals(Object.of(jselector_34), String.literal("BoundingBoxLeft"))) 9 else if (Object.equals(Object.of(jselector_34), String.literal("BoundingBoxTop"))) 10 else if (Object.equals(Object.of(jselector_34), String.literal("CenterX")) or Object.equals(Object.of(jselector_34), String.literal("BoundingBoxCenterX"))) 11 else if (Object.equals(Object.of(jselector_34), String.literal("CenterY")) or Object.equals(Object.of(jselector_34), String.literal("BoundingBoxCenterY"))) 12 else if (Object.equals(Object.of(jselector_34), String.literal("BoundingBoxRight"))) 13 else if (Object.equals(Object.of(jselector_34), String.literal("BoundingBoxBottom"))) 14 else if (Object.equals(Object.of(jselector_34), String.literal("Animation"))) 15 else if (Object.equals(Object.of(jselector_34), String.literal("AnimationSpeedScale"))) 16 else if (Object.equals(Object.of(jselector_34), String.literal("SpineObject::Animation")) or Object.equals(Object.of(jselector_34), String.literal("SpineObject::SpineObject::Animation"))) 17 else if (Object.equals(Object.of(jselector_34), String.literal("ZOrder"))) 18 else if (Object.equals(Object.of(jselector_34), String.literal("Direction"))) 19 else if (Object.equals(Object.of(jselector_34), String.literal("ScaleX"))) 20 else if (Object.equals(Object.of(jselector_34), String.literal("ScaleY"))) 21 else if (Object.equals(Object.of(jselector_34), String.literal("Angle"))) 22 else 23;
            if (jcase_34 == 0) {
                return @as(f64, @floatCast(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "opacity").*));
            }
            if (jcase_34 == 1) {
                return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "video").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "time", .{  });
            }
            if (jcase_34 == 2) {
                return (JavaRc.rd(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "video").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).duration();
            }
            if (jcase_34 == 3) {
                return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "video").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "volume", .{  });
            }
            if (jcase_34 == 4) {
                return @as(f64, @floatFromInt(@as(i32, 1)));
            }
            if (jcase_34 == 5) {
                return @as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "width").*));
            }
            if (jcase_34 == 6) {
                return @as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "height").*));
            }
            if (jcase_34 == 7) {
                return @as(f64, @floatFromInt((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).X()));
            }
            if (jcase_34 == 8) {
                return @as(f64, @floatFromInt((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).Y()));
            }
            if (jcase_34 == 9) {
                return ((@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).X()) orelse return Inheritance.none(JReturn_33)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "width").*)) * @as(f64, 0.5))) - (Inheritance.jx(GDInstructionOperands.halfExtent(anyType, true)) orelse return Inheritance.none(JReturn_33)));
            }
            if (jcase_34 == 10) {
                return ((@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).Y()) orelse return Inheritance.none(JReturn_33)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "height").*)) * @as(f64, 0.5))) - (Inheritance.jx(GDInstructionOperands.halfExtent(anyType, false)) orelse return Inheritance.none(JReturn_33)));
            }
            if (jcase_34 == 11) {
                return (@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).X()) orelse return Inheritance.none(JReturn_33)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "width").*)) * ((@as(f64, 0.5) - Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "maskAnchorX").*))));
            }
            if (jcase_34 == 12) {
                return (@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).Y()) orelse return Inheritance.none(JReturn_33)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "height").*)) * ((@as(f64, 0.5) - Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "maskAnchorY").*))));
            }
            if (jcase_34 == 13) {
                return ((@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).X()) orelse return Inheritance.none(JReturn_33)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "width").*)) * @as(f64, 0.5))) + (Inheritance.jx(GDInstructionOperands.halfExtent(anyType, true)) orelse return Inheritance.none(JReturn_33)));
            }
            if (jcase_34 == 14) {
                return ((@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).Y()) orelse return Inheritance.none(JReturn_33)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "height").*)) * @as(f64, 0.5))) + (Inheritance.jx(GDInstructionOperands.halfExtent(anyType, false)) orelse return Inheritance.none(JReturn_33)));
            }
            if (jcase_34 == 15) {
                return @as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "animation").*));
            }
            if (jcase_34 == 16) {
                return @as(f64, @floatCast(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "timeScale").*));
            }
            if (jcase_34 == 17) {
                return @as(f64, @floatCast(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "animationMixingDuration").*));
            }
            if (jcase_34 == 18) {
                return @as(f64, @floatFromInt((Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "zOrder").* -% Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "placementDepthBase").*)));
            }
            if (jcase_34 == 19) {
                return @as(f64, @floatFromInt((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).directionOrAngle()));
            }
            if (jcase_34 == 20) {
                return @as(f64, @floatCast(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "scaleX").*));
            }
            if (jcase_34 == 21) {
                return @as(f64, @floatCast(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "scaleY").*));
            }
            if (jcase_34 == 22) {
                return @as(f64, @floatFromInt((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).Angle()));
            }
            if (jcase_34 == 23) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Object property "), name) })) orelse return Inheritance.none(JReturn_33))); return Inheritance.none(JReturn_33); }
            }
            unreachable;
        }
    }
    

    pub fn operator(expression: ?*String, operators: ?*String) i32 {
        const JReturn_35 = i32;
        if (Self.jclinit()) return Inheritance.none(i32);
        var depth: i32 = 0;
        var last: i32 = -1;
        var quoted: bool = false;
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "length", .{  })) orelse return Inheritance.none(JReturn_35)))) : (i +%= 1) {
            const jrcl_N80255 = JavaRc.enter(); defer JavaRc.leave(jrcl_N80255);
            const ch: u16 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "charAt", .{ i })) orelse return Inheritance.none(JReturn_35));
            if ((quoted and (@as(i32, ch) == @as(i32, @as(u16, '\\'))))) {
                i +%= 1;
                continue;
            }
            if ((@as(i32, ch) == @as(i32, @as(u16, '"')))) {
                quoted = !quoted;
            }
            if (quoted) {
                continue;
            }
            if (((@as(i32, ch) == @as(i32, @as(u16, '('))) or (@as(i32, ch) == @as(i32, @as(u16, '['))))) {
                depth +%= 1;
            }
            if (((@as(i32, ch) == @as(i32, @as(u16, ')'))) or (@as(i32, ch) == @as(i32, @as(u16, ']'))))) {
                depth -%= 1;
            }
            if ((depth < @as(i32, 0))) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Unbalanced expression "), expression) })) orelse return Inheritance.none(JReturn_35))); return Inheritance.none(JReturn_35); }
            }
            if (((depth == @as(i32, 0)) and ((Inheritance.jx(Inheritance.call((operators orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "indexOf", .{ ch })) orelse return Inheritance.none(JReturn_35)) >= @as(i32, 0)))) {
                var previous: i32 = (i -% @as(i32, 1));
                while (((previous >= @as(i32, 0)) and (Inheritance.jx(std.ascii.isWhitespace(@intCast((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "charAt", .{ previous })) orelse return Inheritance.none(JReturn_35))))) orelse return Inheritance.none(JReturn_35)))) {
                    previous -%= 1;
                }
                if (((previous < @as(i32, 0)) or ((Inheritance.jx(Inheritance.call(String.literal("+-*/(").?, "indexOf", .{ (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "charAt", .{ previous })) orelse return Inheritance.none(JReturn_35)) })) orelse return Inheritance.none(JReturn_35)) >= @as(i32, 0)))) {
                    continue;
                }
                if (((((previous > @as(i32, 0)) and ((Inheritance.jx(Inheritance.call(String.literal("eE").?, "indexOf", .{ (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "charAt", .{ previous })) orelse return Inheritance.none(JReturn_35)) })) orelse return Inheritance.none(JReturn_35)) >= @as(i32, 0))) and (Inheritance.jx(std.ascii.isDigit(@intCast((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "charAt", .{ (previous -% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_35))))) orelse return Inheritance.none(JReturn_35))) and (((@as(i32, ch) == @as(i32, @as(u16, '+'))) or (@as(i32, ch) == @as(i32, @as(u16, '-'))))))) {
                    continue;
                }
                last = i;
            }
            }
        }
        if (((depth != @as(i32, 0)) or quoted)) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Unbalanced expression "), expression) })) orelse return Inheritance.none(JReturn_35))); return Inheritance.none(JReturn_35); }
        }
        return last;
    }
    

    pub fn term(value: ?*String) ?*String {
        const JReturn_38 = ?*String;
        if (Self.jclinit()) return Inheritance.none(?*String);
        const term_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_38); }), "trim", .{  })) orelse return Inheritance.none(JReturn_38)));
        if ((Inheritance.jx(Inheritance.call((term_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_38); }), "startsWith", .{ String.literal("this.gdUtil.") })) orelse return Inheritance.none(JReturn_38))) {
            return Inheritance.upcast(?*String, Inheritance.call((term_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_38); }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("this.gdUtil.").?, "length", .{  })) orelse return Inheritance.none(JReturn_38)) }));
        }
        if ((Inheritance.jx(Inheritance.call((term_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_38); }), "startsWith", .{ String.literal("gdUtil.") })) orelse return Inheritance.none(JReturn_38))) {
            return Inheritance.upcast(?*String, Inheritance.call((term_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_38); }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("gdUtil.").?, "length", .{  })) orelse return Inheritance.none(JReturn_38)) }));
        }
        return Inheritance.upcast(?*String, term_);
    }
    

    pub fn path(value: ?*String) ?*String {
        const JReturn_39 = ?*String;
        if (Self.jclinit()) return Inheritance.none(?*String);
        const name: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "trim", .{  })) orelse return Inheritance.none(JReturn_39)));
        if ((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "startsWith", .{ String.literal("this.globals.") })) orelse return Inheritance.none(JReturn_39))) {
            return Inheritance.upcast(?*String, Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("this.globals.").?, "length", .{  })) orelse return Inheritance.none(JReturn_39)) }));
        }
        if ((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "startsWith", .{ String.literal("this.gameGlobals.") })) orelse return Inheritance.none(JReturn_39))) {
            return Inheritance.upcast(?*String, Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("this.gameGlobals.").?, "length", .{  })) orelse return Inheritance.none(JReturn_39)) }));
        }
        if ((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "startsWith", .{ String.literal("globals.") })) orelse return Inheritance.none(JReturn_39))) {
            return Inheritance.upcast(?*String, Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("globals.").?, "length", .{  })) orelse return Inheritance.none(JReturn_39)) }));
        }
        if ((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "startsWith", .{ String.literal("gameGlobals.") })) orelse return Inheritance.none(JReturn_39))) {
            return Inheritance.upcast(?*String, Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("gameGlobals.").?, "length", .{  })) orelse return Inheritance.none(JReturn_39)) }));
        }
        if ((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "startsWith", .{ String.literal("this.") })) orelse return Inheritance.none(JReturn_39))) {
            return Inheritance.upcast(?*String, Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("this.").?, "length", .{  })) orelse return Inheritance.none(JReturn_39)) }));
        }
        return Inheritance.upcast(?*String, name);
    }
    

    // throws Exception
    pub fn scope(self: *Self, expression: ?*String) ?Object {
        const JReturn_40 = ?Object;
        if (((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_40); }), "startsWith", .{ String.literal("this.gameGlobals.") })) orelse return Inheritance.none(JReturn_40)) or (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_40); }), "startsWith", .{ String.literal("gameGlobals.") })) orelse return Inheritance.none(JReturn_40)))) {
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, JavaRc.rd(self.game)));
        }
        if (((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_40); }), "startsWith", .{ String.literal("this.") })) orelse return Inheritance.none(JReturn_40)) or (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_40); }), "startsWith", .{ String.literal("globals.") })) orelse return Inheritance.none(JReturn_40)))) {
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, JavaRc.rd(self.scene)));
        }
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, self.owner(expression)));
    }
    

    pub fn stringValue(value: ?Object) ?*String {
        const JReturn_41 = ?*String;
        if (Self.jclinit()) return Inheritance.none(?*String);
        if (Object.instanceOf(Object.of(value), Number)) {
            const number_: ?*Number = Inheritance.upcast(?*Number, (Inheritance.jx(Inheritance.cast(?*Number, value)) orelse return Inheritance.none(JReturn_41)));
            if (((Inheritance.jx(Inheritance.call((number_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_41); }), "doubleValue", .{  })) orelse return Inheritance.none(JReturn_41)) == @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((number_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_41); }), "longValue", .{  })) orelse return Inheritance.none(JReturn_41)))))) {
                return Inheritance.upcast(?*String, String.valueOf((Inheritance.jx(Inheritance.call((number_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_41); }), "longValue", .{  })) orelse return Inheritance.none(JReturn_41))));
            }
        }
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    // throws Exception
    pub fn variableText(self: *Self, owner_: ?Object, path_: ?*String) ?*String {
        const JReturn_42 = ?*String;
        const open: i32 = (Inheritance.jx(Inheritance.call((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_42); }), "indexOf", .{ @as(u16, '[') })) orelse return Inheritance.none(JReturn_42));
        if ((((open > @as(i32, 0)) and (Inheritance.jx(Inheritance.call((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_42); }), "endsWith", .{ String.literal("]") })) orelse return Inheritance.none(JReturn_42))) and !(Inheritance.jx(Inheritance.call((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_42); }), "contains", .{ String.literal("][") })) orelse return Inheritance.none(JReturn_42)))) {
            const base: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(path_.?.substring2(0, open)) orelse return Inheritance.none(JReturn_42)));
            if ((Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_42); }).has(owner_, base)) orelse return Inheritance.none(JReturn_42))) {
                const array: ?Object = Inheritance.upcast(?Object, (Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_42); }).get(owner_, base)) orelse return Inheritance.none(JReturn_42)));
                if ((Inheritance.jx(Object.isArrayObject(Object.of(array))) orelse return Inheritance.none(JReturn_42))) {
                    const index: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(path_.?.substring2((open +% @as(i32, 1)), ((Inheritance.jx(Inheritance.call((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_42); }), "length", .{  })) orelse return Inheritance.none(JReturn_42)) -% @as(i32, 1)))) orelse return Inheritance.none(JReturn_42)) })) orelse return Inheritance.none(JReturn_42)));
                    if (((index < @as(i32, 0)) or (index >= (Inheritance.jx(Inheritance.callStatic(Array, "getLength", .{ array })) orelse return Inheritance.none(JReturn_42))))) {
                        return String.literal("");
                    }
                    return Inheritance.upcast(?*String, GDInstructionOperands.stringValue((Inheritance.jx(Inheritance.callStatic(Array, "get", .{ array, index })) orelse return Inheritance.none(JReturn_42))));
                }
            }
        }
        if (!(Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_42); }).has(owner_, path_)) orelse return Inheritance.none(JReturn_42))) {
            return String.literal("");
        }
        return Inheritance.upcast(?*String, GDInstructionOperands.stringValue((Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_42); }).get(owner_, path_)) orelse return Inheritance.none(JReturn_42))));
    }
    

    pub fn channel(hue: f64, saturation: f64, lightness: f64, offset: i32) i32 {
        if (Self.jclinit()) return Inheritance.none(i32);
        const k: f64 = Inheritance.floatRemainder(f64, ((@as(f64, @floatFromInt(offset)) + (hue / @as(f64, @floatFromInt(@as(i32, 30)))))), @as(f64, @floatFromInt(@as(i32, 12))));
        const amplitude: f64 = (saturation * Inheritance.smaller(f64, lightness, (@as(f64, @floatFromInt(@as(i32, 1))) - lightness)));
        const factor: f64 = Inheritance.larger(f64, @as(f64, @floatFromInt(-1)), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), Inheritance.smaller(f64, (k - @as(f64, @floatFromInt(@as(i32, 3)))), (@as(f64, @floatFromInt(@as(i32, 9))) - k))));
        return Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(@as(i32, 255))) * ((lightness - (amplitude * factor))))));
    }
    

    // throws Exception
    pub fn rgbMean(self: *Self, arguments: ?*String) ?*String {
        const JReturn_44 = ?*String;
        const last: i32 = (Inheritance.jx(GDInstructionOperands.operator(arguments, String.literal(","))) orelse return Inheritance.none(JReturn_44));
        const first: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(arguments.?.substring2(0, last)) orelse return Inheritance.none(JReturn_44)), String.literal(","))) orelse return Inheritance.none(JReturn_44));
        const low: i32 = (Inheritance.jx(GDRichText.rgb((Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(arguments.?.substring2(0, first)) orelse return Inheritance.none(JReturn_44)) })) orelse return Inheritance.none(JReturn_44)))) orelse return Inheritance.none(JReturn_44));
        const high: i32 = (Inheritance.jx(GDRichText.rgb((Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(arguments.?.substring2((first +% @as(i32, 1)), last)) orelse return Inheritance.none(JReturn_44)) })) orelse return Inheritance.none(JReturn_44)))) orelse return Inheritance.none(JReturn_44));
        const ratio: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arguments orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }), "substring", .{ (last +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_44)) })) orelse return Inheritance.none(JReturn_44));
        const color: ?*StringBuilder = (Inheritance.jx(StringBuilder.create()) orelse return Inheritance.none(JReturn_44));
        {
            var shift: i32 = 16;
            while ((shift >= @as(i32, 0))) : (shift = (shift -% @as(i32, 8))) {
            const jrcl_N85437 = JavaRc.enter(); defer JavaRc.leave(jrcl_N85437);
            if ((shift < @as(i32, 16))) {
                _ = (Inheritance.jx(Inheritance.call((color orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }), "append", .{ @as(u16, ';') })) orelse return Inheritance.none(JReturn_44));
            }
            const a: i32 = ((Inheritance.shifted(.unsigned, i32, low, shift)) & @as(i32, 255));
            const b: i32 = ((Inheritance.shifted(.unsigned, i32, high, shift)) & @as(i32, 255));
            _ = (Inheritance.jx(jcall_N85674: { const jcall_N85674_jo = color; const jcall_N85674_ja = .{ Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, @as(i32, 255), Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(a)) + (ratio * @as(f64, @floatFromInt(((b -% a)))))))))) }; break :jcall_N85674 Inheritance.call((jcall_N85674_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }), "append", jcall_N85674_ja); }) orelse return Inheritance.none(JReturn_44));
            }
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(color)));
    }
    

    // throws Exception
    pub fn hslToRgb(self: *Self, arguments: ?*String) ?*String {
        const JReturn_46 = ?*String;
        const last: i32 = (Inheritance.jx(GDInstructionOperands.operator(arguments, String.literal(","))) orelse return Inheritance.none(JReturn_46));
        if ((last <= @as(i32, 0))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Expected HSL components") })) orelse return Inheritance.none(JReturn_46))); return Inheritance.none(JReturn_46); }
        }
        const first: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(arguments.?.substring2(0, last)) orelse return Inheritance.none(JReturn_46)), String.literal(","))) orelse return Inheritance.none(JReturn_46));
        if (((first <= @as(i32, 0)) or ((Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(arguments.?.substring2(0, first)) orelse return Inheritance.none(JReturn_46)), String.literal(","))) orelse return Inheritance.none(JReturn_46)) >= @as(i32, 0)))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Expected three HSL components") })) orelse return Inheritance.none(JReturn_46))); return Inheritance.none(JReturn_46); }
        }
        const hue: f64 = Inheritance.floatRemainder(f64, ((Inheritance.floatRemainder(f64, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arguments.?.substring2(0, first)) orelse return Inheritance.none(JReturn_46)) })) orelse return Inheritance.none(JReturn_46)), @as(f64, @floatFromInt(@as(i32, 360)))) + @as(f64, @floatFromInt(@as(i32, 360))))), @as(f64, @floatFromInt(@as(i32, 360))));
        const saturation: f64 = (Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 100))), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arguments.?.substring2((first +% @as(i32, 1)), last)) orelse return Inheritance.none(JReturn_46)) })) orelse return Inheritance.none(JReturn_46)))) / @as(f64, @floatFromInt(@as(i32, 100))));
        const lightness: f64 = (Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 100))), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arguments orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_46); }), "substring", .{ (last +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_46)) })) orelse return Inheritance.none(JReturn_46)))) / @as(f64, @floatFromInt(@as(i32, 100))));
        return Inheritance.upcast(?*String, String.plus(String.plus(String.plus(String.plus((Inheritance.jx(GDInstructionOperands.channel(hue, saturation, lightness, 0)) orelse return Inheritance.none(JReturn_46)), String.literal(";")), (Inheritance.jx(GDInstructionOperands.channel(hue, saturation, lightness, 8)) orelse return Inheritance.none(JReturn_46))), String.literal(";")), (Inheritance.jx(GDInstructionOperands.channel(hue, saturation, lightness, 4)) orelse return Inheritance.none(JReturn_46))));
    }
    

    // throws Exception
    pub fn cameraLayer(self: *Self, arguments: ?*String) ?*String {
        const JReturn_47 = ?*String;
        const comma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arguments, String.literal(","))) orelse return Inheritance.none(JReturn_47));
        return Inheritance.upcast(?*String, Inheritance.call(self, "text", .{ (if ((comma < @as(i32, 0))) Inheritance.toObject(arguments) else Inheritance.toObject((Inheritance.jx(arguments.?.substring2(0, comma)) orelse return Inheritance.none(JReturn_47)))) }));
    }
    

    // throws Exception
    pub fn structurePath(self: *Self, raw: ?*String) ?*String {
        const JReturn_48 = ?*String;
        const path_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.path(raw)) orelse return Inheritance.none(JReturn_48)));
        const result: ?*StringBuilder = (Inheritance.jx(StringBuilder.create()) orelse return Inheritance.none(JReturn_48));
        var start: i32 = 0;
        var open: i32 = (Inheritance.jx(Inheritance.call((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "indexOf", .{ @as(u16, '[') })) orelse return Inheritance.none(JReturn_48));
        while ((open >= @as(i32, 0))) {
            const jrcl_N87712 = JavaRc.enter(); defer JavaRc.leave(jrcl_N87712);
            const end: i32 = (Inheritance.jx(path_.?.indexOf2(@as(u16, ']'), open)) orelse return Inheritance.none(JReturn_48));
            if ((end == -1)) {
                return JavaRc.hold(jrcl_N87712 - 1, Inheritance.upcast(?*String, path_));
            }
            const identifier: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(path_.?.substring2((open +% @as(i32, 1)), end)) orelse return Inheritance.none(JReturn_48)));
            const base: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(path_.?.substring2(0, open)) orelse return Inheritance.none(JReturn_48)));
            const arrayOwner: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.owner(base)) orelse return Inheritance.none(JReturn_48)));
            if ((((start == @as(i32, 0)) and (Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }).has(arrayOwner, base)) orelse return Inheritance.none(JReturn_48))) and (Inheritance.jx(Object.isArrayObject(Object.of((Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }).get(arrayOwner, base)) orelse return Inheritance.none(JReturn_48))))) orelse return Inheritance.none(JReturn_48)))) {
                _ = (Inheritance.jx(jcall_N89000: { const jcall_N89000_jo = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", .{ base })) orelse return Inheritance.none(JReturn_48)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_48)); const jcall_N89000_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ identifier })) orelse return Inheritance.none(JReturn_48))) }; break :jcall_N89000 Inheritance.call((jcall_N89000_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", jcall_N89000_ja); }) orelse return Inheritance.none(JReturn_48));
            } else if ((((Inheritance.jx(Inheritance.call((identifier orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_48)) > @as(i32, 0)) and !(Inheritance.jx(Inheritance.call((identifier orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "startsWith", .{ String.literal("\"") })) orelse return Inheritance.none(JReturn_48)))) {
                _ = (Inheritance.jx(jcall_N88866: { const jcall_N88866_jo = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", .{ path_, start, open })) orelse return Inheritance.none(JReturn_48)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_48)); const jcall_N88866_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ identifier })) orelse return Inheritance.none(JReturn_48)) }; break :jcall_N88866 Inheritance.call((jcall_N88866_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", jcall_N88866_ja); }) orelse return Inheritance.none(JReturn_48));
            } else if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.arguments) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "containsKey", .{ identifier })) orelse return Inheritance.none(JReturn_48))) {
                _ = (Inheritance.jx(jcall_N88723: { const jcall_N88723_jo = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", .{ path_, start, open })) orelse return Inheritance.none(JReturn_48)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_48)); const jcall_N88723_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(self.arguments) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "get", .{ identifier })) orelse return Inheritance.none(JReturn_48)) }; break :jcall_N88723 Inheritance.call((jcall_N88723_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", jcall_N88723_ja); }) orelse return Inheritance.none(JReturn_48));
            } else if (((Inheritance.jx(Inheritance.call((identifier orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "startsWith", .{ String.literal("\"") })) orelse return Inheritance.none(JReturn_48)) or (Inheritance.jx(Inheritance.call((identifier orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "endsWith", .{ String.literal(")") })) orelse return Inheritance.none(JReturn_48)))) {
                _ = (Inheritance.jx(jcall_N88589: { const jcall_N88589_jo = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", .{ path_, start, open })) orelse return Inheritance.none(JReturn_48)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_48)); const jcall_N88589_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ identifier })) orelse return Inheritance.none(JReturn_48)) }; break :jcall_N88589 Inheritance.call((jcall_N88589_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", jcall_N88589_ja); }) orelse return Inheritance.none(JReturn_48));
            } else {
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", .{ path_, start, open })) orelse return Inheritance.none(JReturn_48)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_48)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", .{ identifier })) orelse return Inheritance.none(JReturn_48));
            }
            start = (end +% @as(i32, 1));
            open = (Inheritance.jx(path_.?.indexOf2(@as(u16, '['), start)) orelse return Inheritance.none(JReturn_48));
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of((Inheritance.jx(jcall_N89263: { const jcall_N89263_jo = result; const jcall_N89263_ja = .{ (Inheritance.jx(Inheritance.call((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "substring", .{ start })) orelse return Inheritance.none(JReturn_48)) }; break :jcall_N89263 Inheritance.call((jcall_N89263_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "append", jcall_N89263_ja); }) orelse return Inheritance.none(JReturn_48)))));
    }
    

    // throws Exception
    pub fn objectText(self: *Self, name: ?*String, field: ?*String) ?*String {
        const JReturn_50 = ?*String;
        _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ name, JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_50));
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_50); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_50))) {
            return String.literal("");
        }
        const owner_: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_50)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_50); }), "gdObject").*));
        return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_50); }), "has", .{ owner_, field })) orelse return Inheritance.none(JReturn_50))) (Inheritance.jx(Inheritance.call(self, "variableText", .{ owner_, field })) orelse return Inheritance.none(JReturn_50)) else String.literal("")));
    }
    

    // throws Exception
    pub fn choose(self: *Self, argument: ?*String) ?*String {
        const JReturn_51 = ?*String;
        const choices: []?*String = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call(self, "text", .{ argument })) orelse return Inheritance.none(JReturn_51)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "split", .{ String.literal(","), -1 })) orelse return Inheritance.none(JReturn_51));
        return Inheritance.upcast(?*String, JavaRc.rd((Inheritance.at(choices, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_51); }), "Random", .{ ((Inheritance.arrayLength(choices) orelse return Inheritance.none(JReturn_51)) -% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_51))) orelse return Inheritance.none(JReturn_51)).*));
    }
    

    pub fn parseChoice(raw: ?*String) f64 {
        const JReturn_52 = f64;
        if (Self.jclinit()) return Inheritance.none(f64);
        const value: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((raw orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "trim", .{  })) orelse return Inheritance.none(JReturn_52)));
        var index: i32 = (if (((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "startsWith", .{ String.literal("+") })) orelse return Inheritance.none(JReturn_52)) or (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "startsWith", .{ String.literal("-") })) orelse return Inheritance.none(JReturn_52)))) @as(i32, 1) else @as(i32, 0));
        const start: i32 = index;
        while ((((index < (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "length", .{  })) orelse return Inheritance.none(JReturn_52))) and (@as(i32, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_52))) >= @as(i32, @as(u16, '0')))) and (@as(i32, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_52))) <= @as(i32, @as(u16, '9'))))) {
            index +%= 1;
        }
        var digits_: i32 = (index -% start);
        if (((index < (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "length", .{  })) orelse return Inheritance.none(JReturn_52))) and (@as(i32, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_52))) == @as(i32, @as(u16, '.'))))) {
            index +%= 1;
            while ((((index < (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "length", .{  })) orelse return Inheritance.none(JReturn_52))) and (@as(i32, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_52))) >= @as(i32, @as(u16, '0')))) and (@as(i32, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_52))) <= @as(i32, @as(u16, '9'))))) {
                index +%= 1;
                digits_ +%= 1;
            }
        }
        if ((digits_ == @as(i32, 0))) {
            return std.math.nan(f64);
        }
        if (((index < (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "length", .{  })) orelse return Inheritance.none(JReturn_52))) and (((@as(i32, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_52))) == @as(i32, @as(u16, 'E'))) or (@as(i32, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_52))) == @as(i32, @as(u16, 'e'))))))) {
            const exp: i32 = value_N91053: { const value_N91053_value = index; index +%= 1; break :value_N91053 value_N91053_value; };
            if (((index < (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "length", .{  })) orelse return Inheritance.none(JReturn_52))) and (((@as(i32, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_52))) == @as(i32, @as(u16, '-'))) or (@as(i32, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_52))) == @as(i32, @as(u16, '+'))))))) {
                index +%= 1;
            }
            const after: i32 = index;
            while ((((index < (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "length", .{  })) orelse return Inheritance.none(JReturn_52))) and (@as(i32, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_52))) >= @as(i32, @as(u16, '0')))) and (@as(i32, (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_52))) <= @as(i32, @as(u16, '9'))))) {
                index +%= 1;
            }
            if ((index == after)) {
                index = exp;
            }
        }
        return @import("java/lang/Double.zig").Double.parseJava((Inheritance.jx(value.?.substring2(0, index)) orelse return Inheritance.none(JReturn_52)), 10);
    }
    

    pub fn digits(self: *Self, value: i64, size: i32) ?*String {
        _ = &self;
        const JReturn_56 = ?*String;
        const text_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf(value)) orelse return Inheritance.none(JReturn_56)));
        return Inheritance.upcast(?*String, (if (((Inheritance.jx(Inheritance.call((text_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }), "length", .{  })) orelse return Inheritance.none(JReturn_56)) < size)) String.plus((Inheritance.jx(String.literal("000").?.substring2(0, (size -% (Inheritance.jx(Inheritance.call((text_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }), "length", .{  })) orelse return Inheritance.none(JReturn_56))))) orelse return Inheritance.none(JReturn_56)), text_) else text_));
    }
    

    // throws Exception
    pub fn text(self: *Self, value: ?*String) ?*String {
        const JReturn_57 = ?*String;
        @setEvalBranchQuota(8040);
        const expression: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.term(value)) orelse return Inheritance.none(JReturn_57)));
        if (((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57)) or (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "equals", .{ String.literal("EMPTY_STRING") })) orelse return Inheritance.none(JReturn_57)))) {
            return String.literal("");
        }
        const plus: i32 = (Inheritance.jx(GDInstructionOperands.operator(expression, String.literal("+"))) orelse return Inheritance.none(JReturn_57));
        if ((plus > @as(i32, 0))) {
            return Inheritance.upcast(?*String, String.plus((Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(expression.?.substring2(0, plus)) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57)), (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "substring", .{ (plus +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57))));
        }
        if ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "startsWith", .{ String.literal("\"") })) orelse return Inheritance.none(JReturn_57))) {
            return Inheritance.upcast(?*String, GDInstructionOperands.unquote(expression));
        }
        if ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".ClickedButtonId()") })) orelse return Inheritance.none(JReturn_57))) {
            const objectName: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.path((Inheritance.jx(expression.?.substring2(0, (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ String.literal(".ClickedButtonId()") })) orelse return Inheritance.none(JReturn_57)))) orelse return Inheritance.none(JReturn_57)))) orelse return Inheritance.none(JReturn_57)));
            return Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "titleClicks").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "getOrDefault", .{ objectName, String.literal("") })));
        }
        const open: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ @as(u16, '(') })) orelse return Inheritance.none(JReturn_57));
        if (((open >= @as(i32, 0)) and (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(")") })) orelse return Inheritance.none(JReturn_57)))) {
            const function: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(expression.?.substring2(0, open)) orelse return Inheritance.none(JReturn_57)));
            const arg: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(expression.?.substring2((open +% @as(i32, 1)), ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "length", .{  })) orelse return Inheritance.none(JReturn_57)) -% @as(i32, 1)))) orelse return Inheritance.none(JReturn_57)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "trim", .{  })) orelse return Inheritance.none(JReturn_57)));
            if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "startsWith", .{ String.literal("DialogueTree::") })) orelse return Inheritance.none(JReturn_57))) {
                const operation: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.term((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("DialogueTree::").?, "length", .{  })) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57)))) orelse return Inheritance.none(JReturn_57)));
                if ((Inheritance.jx(Inheritance.call(String.literal("Option").?, "equals", .{ operation })) orelse return Inheritance.none(JReturn_57))) {
                    return Inheritance.upcast(?*String, jcall_N93226: { const jcall_N93226_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "dialogue").*); const jcall_N93226_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_57))) }; break :jcall_N93226 (jcall_N93226_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).option(jcall_N93226_ja[0]); });
                }
                if ((Inheritance.jx(Inheritance.call(String.literal("OptionsCount").?, "equals", .{ operation })) orelse return Inheritance.none(JReturn_57))) {
                    return Inheritance.upcast(?*String, String.valueOf((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "dialogue").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).optionCount()) orelse return Inheritance.none(JReturn_57))));
                }
                return Inheritance.upcast(?*String, jcall_N93432: { const jcall_N93432_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "dialogue").*); const jcall_N93432_ja = .{ operation, (Inheritance.jx(GDInstructionOperands.unquote(arg)) orelse return Inheritance.none(JReturn_57)) }; break :jcall_N93432 (jcall_N93432_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).expression(jcall_N93432_ja[0], jcall_N93432_ja[1]); });
            }
            if (((((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".PickedChoice") })) orelse return Inheritance.none(JReturn_57)) or (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".FocusedChoice") })) orelse return Inheritance.none(JReturn_57))) or (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".Speaker") })) orelse return Inheritance.none(JReturn_57))) or (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".Portrait") })) orelse return Inheritance.none(JReturn_57)))) {
                _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(function.?.substring2(0, (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_57)))) orelse return Inheritance.none(JReturn_57)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
                if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) {
                    const box: ?*GDDialogueBox = Inheritance.upcast(?*GDDialogueBox, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_57)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "dialogueBox").*));
                    if (!Object.same(box, JavaRc.rd((jclinit_N93930: { if (Inheritance.initialize(GDDialogueBox)) return Inheritance.none(JReturn_57); break :jclinit_N93930 Inheritance.Declaring(GDDialogueBox, "EMPTY").EMPTY; })))) {
                        if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".PickedChoice") })) orelse return Inheritance.none(JReturn_57))) {
                            return Inheritance.upcast(?*String, jcall_N93997: { const jcall_N93997_jo = box; const jcall_N93997_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "frameIndex", .{  })) orelse return Inheritance.none(JReturn_57)) }; break :jcall_N93997 Inheritance.call((jcall_N93997_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "picked", jcall_N93997_ja); });
                        }
                        if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".FocusedChoice") })) orelse return Inheritance.none(JReturn_57))) {
                            return Inheritance.upcast(?*String, (box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).focusedChoice());
                        }
                        if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".Speaker") })) orelse return Inheritance.none(JReturn_57))) {
                            return Inheritance.upcast(?*String, Inheritance.call((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "speaker", .{  }));
                        }
                        return Inheritance.upcast(?*String, Inheritance.call((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "portrait", .{  }));
                    }
                }
            }
            if ((((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".SelectedItem") })) orelse return Inheritance.none(JReturn_57)) or (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".LockedItemChoice") })) orelse return Inheritance.none(JReturn_57))) or (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".FocusedItem") })) orelse return Inheritance.none(JReturn_57)))) {
                _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(function.?.substring2(0, (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_57)))) orelse return Inheritance.none(JReturn_57)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
                if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) {
                    return String.literal("");
                }
                const owner_: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_57)));
                if (!Object.same(JavaRc.rd(Inheritance.fieldPointer((owner_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "characterSelector").*), JavaRc.rd((jclinit_N94606: { if (Inheritance.initialize(GDCharacterSelector)) return Inheritance.none(JReturn_57); break :jclinit_N94606 Inheritance.Declaring(GDCharacterSelector, "EMPTY").EMPTY; })))) {
                    if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".LockedItemChoice") })) orelse return Inheritance.none(JReturn_57))) {
                        return Inheritance.upcast(?*String, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((owner_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "characterSelector").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "lockedChoice", .{  }));
                    }
                    if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".FocusedItem") })) orelse return Inheritance.none(JReturn_57))) {
                        return Inheritance.upcast(?*String, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((owner_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "characterSelector").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "focused", .{  }));
                    }
                    return Inheritance.upcast(?*String, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((owner_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "characterSelector").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "selected", .{  }));
                }
                return Inheritance.upcast(?*String, Inheritance.call(self, "variableText", .{ JavaRc.rd(Inheritance.fieldPointer((owner_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*), String.literal("SelectedItemId") }));
            }
            if ((((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".ItemIcon") })) orelse return Inheritance.none(JReturn_57)) or (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".EquippedItem") })) orelse return Inheritance.none(JReturn_57))) or (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".FailureReason") })) orelse return Inheritance.none(JReturn_57)))) {
                _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(function.?.substring2(0, (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_57)))) orelse return Inheritance.none(JReturn_57)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
                if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) {
                    return String.literal("");
                }
                const shop: ?*GDShopDialog = Inheritance.upcast(?*GDShopDialog, JavaRc.rd(Inheritance.fieldPointer((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ 0 })) orelse return Inheritance.none(JReturn_57))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "shop").*));
                if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".FailureReason") })) orelse return Inheritance.none(JReturn_57))) {
                    return Inheritance.upcast(?*String, Inheritance.call((shop orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "failure", .{  }));
                }
                return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".ItemIcon") })) orelse return Inheritance.none(JReturn_57))) (Inheritance.jx(jcall_N95406: { const jcall_N95406_jo = shop; const jcall_N95406_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_57)) }; break :jcall_N95406 (jcall_N95406_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).image(jcall_N95406_ja[0]); }) orelse return Inheritance.none(JReturn_57)) else (Inheritance.jx(jcall_N95349: { const jcall_N95349_jo = shop; const jcall_N95349_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_57)) }; break :jcall_N95349 Inheritance.call((jcall_N95349_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "equipped", jcall_N95349_ja); }) orelse return Inheritance.none(JReturn_57))));
            }
            if (((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "equals", .{ String.literal("SettingsDialog::ChoiceValue") })) orelse return Inheritance.none(JReturn_57)) or (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "equals", .{ String.literal("SettingsDialog::this.gdUtil.ChoiceValue") })) orelse return Inheritance.none(JReturn_57)))) {
                return Inheritance.upcast(?*String, jcall_N95551: { const jcall_N95551_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "dialogs").*); const jcall_N95551_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_57)) }; break :jcall_N95551 (jcall_N95551_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).label(jcall_N95551_ja[0]); });
            }
            if (((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "contains", .{ String.literal(".Swipe::") })) orelse return Inheritance.none(JReturn_57)) and (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal("Average4Direction") })) orelse return Inheritance.none(JReturn_57)))) {
                return Inheritance.upcast(?*String, (JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "objectSwipe").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).average(false));
            }
            if (((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "contains", .{ String.literal(".Swipe::") })) orelse return Inheritance.none(JReturn_57)) and (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal("Average8Direction") })) orelse return Inheritance.none(JReturn_57)))) {
                return Inheritance.upcast(?*String, (JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "objectSwipe").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).average(true));
            }
            {
                const jselector_58 = function;
                const jcase_58: usize = if (Object.equals(Object.of(jselector_58), String.literal(""))) 0 else if (Object.equals(Object.of(jselector_58), String.literal("FileSystem.DesktopPath")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::DesktopPath")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::this.gdUtil.DesktopPath"))) 1 else if (Object.equals(Object.of(jselector_58), String.literal("FileSystem.DocumentsPath")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::DocumentsPath")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::this.gdUtil.DocumentsPath"))) 2 else if (Object.equals(Object.of(jselector_58), String.literal("FileSystem.PathDelimiter")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::PathDelimiter")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::this.gdUtil.PathDelimiter"))) 3 else if (Object.equals(Object.of(jselector_58), String.literal("FileSystem.UserHomePath")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::UserHomePath")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::this.gdUtil.UserHomePath"))) 4 else if (Object.equals(Object.of(jselector_58), String.literal("FileSystem.DirectoryName")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::DirectoryName")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::this.gdUtil.DirectoryName"))) 5 else if (Object.equals(Object.of(jselector_58), String.literal("FileSystem.ExtensionName")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::ExtensionName")) or Object.equals(Object.of(jselector_58), String.literal("FileSystem::this.gdUtil.ExtensionName"))) 6 else if (Object.equals(Object.of(jselector_58), String.literal("LastPressedKey"))) 7 else if (Object.equals(Object.of(jselector_58), String.literal("Toolbar::SelectedTool")) or Object.equals(Object.of(jselector_58), String.literal("Toolbar::this.gdUtil.SelectedTool"))) 8 else if (Object.equals(Object.of(jselector_58), String.literal("NewLine"))) 9 else if (Object.equals(Object.of(jselector_58), String.literal("GetArgumentAsString"))) 10 else if (Object.equals(Object.of(jselector_58), String.literal("VariableString"))) 11 else if (Object.equals(Object.of(jselector_58), String.literal("GlobalVariableString"))) 12 else if (Object.equals(Object.of(jselector_58), String.literal("Choose::RandomString")) or Object.equals(Object.of(jselector_58), String.literal("Choose::this.gdUtil.RandomString"))) 13 else if (Object.equals(Object.of(jselector_58), String.literal("ArrayTools::Join")) or Object.equals(Object.of(jselector_58), String.literal("ArrayTools::this.gdUtil.Join"))) 14 else if (Object.equals(Object.of(jselector_58), String.literal("StrReplaceAll")) or Object.equals(Object.of(jselector_58), String.literal("StrReplaceOne"))) 15 else if (Object.equals(Object.of(jselector_58), String.literal("SubStr"))) 16 else if (Object.equals(Object.of(jselector_58), String.literal("VoiceRecognition::RetrieveStatus")) or Object.equals(Object.of(jselector_58), String.literal("VoiceRecognition::this.gdUtil.RetrieveStatus"))) 17 else if (Object.equals(Object.of(jselector_58), String.literal("VoiceRecognition::RetrieveError")) or Object.equals(Object.of(jselector_58), String.literal("VoiceRecognition::this.gdUtil.RetrieveError"))) 18 else if (Object.equals(Object.of(jselector_58), String.literal("VoiceRecognition::RetrievetResultText")) or Object.equals(Object.of(jselector_58), String.literal("VoiceRecognition::this.gdUtil.RetrievetResultText"))) 19 else if (Object.equals(Object.of(jselector_58), String.literal("Gamepads::this.gdUtil.GamepadType"))) 20 else if (Object.equals(Object.of(jselector_58), String.literal("Gamepads::this.gdUtil.LastButtonString"))) 21 else if (Object.equals(Object.of(jselector_58), String.literal("CommonUtils::this.gdUtil.ToLocaleString"))) 22 else if (Object.equals(Object.of(jselector_58), String.literal("TimeFormatter::ClipTime")) or Object.equals(Object.of(jselector_58), String.literal("TimeFormatter::this.gdUtil.ClipTime"))) 23 else if (Object.equals(Object.of(jselector_58), String.literal("TimeFormatter::this.gdUtil.SecondsToHHMMSS000"))) 24 else if (Object.equals(Object.of(jselector_58), String.literal("PlayerAuthentication::this.gdUtil.Username"))) 25 else if (Object.equals(Object.of(jselector_58), String.literal("SwipeGesture::Layer")) or Object.equals(Object.of(jselector_58), String.literal("SwipeGesture::this.gdUtil.Layer"))) 26 else if (Object.equals(Object.of(jselector_58), String.literal("LargeNumberToString")) or Object.equals(Object.of(jselector_58), String.literal("ToString"))) 27 else if (Object.equals(Object.of(jselector_58), String.literal("PlayingCard::Color")) or Object.equals(Object.of(jselector_58), String.literal("PlayingCard::this.gdUtil.Color"))) 28 else if (Object.equals(Object.of(jselector_58), String.literal("ColorConversion::HslToRgb")) or Object.equals(Object.of(jselector_58), String.literal("ColorConversion::this.gdUtil.HslToRgb"))) 29 else if (Object.equals(Object.of(jselector_58), String.literal("ColorConversion::RgbMean")) or Object.equals(Object.of(jselector_58), String.literal("ColorConversion::this.gdUtil.RgbMean"))) 30 else 31;
                if (jcase_58 == 0) {
                    return Inheritance.upcast(?*String, Inheritance.call(self, "text", .{ arg }));
                }
                if (jcase_58 == 1) {
                    return Inheritance.upcast(?*String, Inheritance.call(((Inheritance.jx(GDDirectories.getInstance()) orelse return Inheritance.none(JReturn_57)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "desktopPath", .{  }));
                }
                if (jcase_58 == 2) {
                    return Inheritance.upcast(?*String, Inheritance.call(((Inheritance.jx(GDDirectories.getInstance()) orelse return Inheritance.none(JReturn_57)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "documentsPath", .{  }));
                }
                if (jcase_58 == 3) {
                    return Inheritance.upcast(?*String, String.valueOf((Inheritance.jx(FileSystem.PathDelimiter()) orelse return Inheritance.none(JReturn_57))));
                }
                if (jcase_58 == 4) {
                    return Inheritance.upcast(?*String, FileSystem.UserHomePath());
                }
                if (jcase_58 == 5) {
                    return Inheritance.upcast(?*String, FileSystem.DirectoryName((Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_57))));
                }
                if (jcase_58 == 6) {
                    return Inheritance.upcast(?*String, FileSystem.ExtensionName((Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_57))));
                }
                if (jcase_58 == 7) {
                    return Inheritance.upcast(?*String, (JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).lastPressedKey());
                }
                if (jcase_58 == 8) {
                    return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "selectedTool").*)));
                }
                if (jcase_58 == 9) {
                    return String.literal("\n");
                }
                if (jcase_58 == 10) {
                    return Inheritance.upcast(?*String, GDInstructionOperands.stringValue((Inheritance.jx(jcall_N96737: { const jcall_N96737_jo = JavaRc.rd(self.arguments); const jcall_N96737_ja = .{ (Inheritance.jx(GDInstructionOperands.unquote(arg)) orelse return Inheritance.none(JReturn_57)), String.literal("") }; break :jcall_N96737 Inheritance.call((jcall_N96737_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "getOrDefault", jcall_N96737_ja); }) orelse return Inheritance.none(JReturn_57))));
                }
                if (jcase_58 == 11) {
                    return Inheritance.upcast(?*String, Inheritance.call(self, "variableText", .{ (Inheritance.jx(self.scope(arg)) orelse return Inheritance.none(JReturn_57)), (if ((Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "contains", .{ String.literal("[") })) orelse return Inheritance.none(JReturn_57))) (Inheritance.jx(self.structurePath(arg)) orelse return Inheritance.none(JReturn_57)) else (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_57))) }));
                }
                if (jcase_58 == 12) {
                    const globalTextPath: ?*String = Inheritance.upcast(?*String, (if (((Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "contains", .{ String.literal("][") })) orelse return Inheritance.none(JReturn_57)) or (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "contains", .{ String.literal(".") })) orelse return Inheritance.none(JReturn_57)))) Inheritance.upcast(?*String, (Inheritance.jx(self.structurePath(arg)) orelse return Inheritance.none(JReturn_57))) else Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_57)))));
                    if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.game orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "implicitStructureStrings").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "containsKey", .{ globalTextPath })) orelse return Inheritance.none(JReturn_57))) {
                        return Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.game orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "implicitStructureStrings").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ globalTextPath })));
                    }
                    return Inheritance.upcast(?*String, Inheritance.call(self, "variableText", .{ JavaRc.rd(self.game), globalTextPath }));
                }
                if (jcase_58 == 13) {
                    return Inheritance.upcast(?*String, self.choose(arg));
                }
                if (jcase_58 == 14) {
                    const comma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_57));
                    const source: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(arg.?.substring2(0, comma)) orelse return Inheritance.none(JReturn_57)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "trim", .{  })) orelse return Inheritance.none(JReturn_57)));
                    const values: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(jcall_N97654: { const jcall_N97654_jo = JavaRc.rd(self.variables); const jcall_N97654_ja = .{ (Inheritance.jx(self.scope(source)) orelse return Inheritance.none(JReturn_57)), (Inheritance.jx(GDInstructionOperands.path(source)) orelse return Inheritance.none(JReturn_57)) }; break :jcall_N97654 (jcall_N97654_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).get(jcall_N97654_ja[0], jcall_N97654_ja[1]); }) orelse return Inheritance.none(JReturn_57)));
                    if (!(Object.instanceOfArray(Object.of(values), []?*String))) {
                        return String.literal("");
                    }
                    return Inheritance.upcast(?*String, Inheritance.callStatic(String, "join", .{ (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "substring", .{ (comma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57)), (Inheritance.jx(Inheritance.cast([]?*String, values)) orelse return Inheritance.none(JReturn_57)) }));
                }
                if (jcase_58 == 15) {
                    const last: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_57));
                    const first: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(arg.?.substring2(0, last)) orelse return Inheritance.none(JReturn_57)), String.literal(","))) orelse return Inheritance.none(JReturn_57));
                    const whole: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(arg.?.substring2(0, first)) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57)));
                    const find: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(arg.?.substring2((first +% @as(i32, 1)), last)) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57)));
                    const replacement: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "substring", .{ (last +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57)));
                    if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "equals", .{ String.literal("StrReplaceAll") })) orelse return Inheritance.none(JReturn_57))) {
                        return Inheritance.upcast(?*String, Inheritance.call((whole orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "replace", .{ find, replacement }));
                    }
                    const found: i32 = (Inheritance.jx(Inheritance.call((whole orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ find })) orelse return Inheritance.none(JReturn_57));
                    return Inheritance.upcast(?*String, (if ((found < @as(i32, 0))) whole else String.plus(String.plus((Inheritance.jx(whole.?.substring2(0, found)) orelse return Inheritance.none(JReturn_57)), replacement), (Inheritance.jx(Inheritance.call((whole orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "substring", .{ (found +% (Inheritance.jx(Inheritance.call((find orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "length", .{  })) orelse return Inheritance.none(JReturn_57))) })) orelse return Inheritance.none(JReturn_57)))));
                }
                if (jcase_58 == 16) {
                    const end: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_57));
                    const split: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(arg.?.substring2(0, end)) orelse return Inheritance.none(JReturn_57)), String.literal(","))) orelse return Inheritance.none(JReturn_57));
                    const original: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(arg.?.substring2(0, split)) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57)));
                    const begin: i32 = Inheritance.smaller(i32, (Inheritance.jx(Inheritance.call((original orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "length", .{  })) orelse return Inheritance.none(JReturn_57)), Inheritance.larger(i32, @as(i32, 0), Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2((split +% @as(i32, 1)), end)) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57)))));
                    const length: i32 = Inheritance.larger(i32, @as(i32, 0), Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "substring", .{ (end +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57))));
                    return Inheritance.upcast(?*String, original.?.substring2(begin, (begin +% Inheritance.smaller(i32, length, ((Inheritance.jx(Inheritance.call((original orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "length", .{  })) orelse return Inheritance.none(JReturn_57)) -% begin)))));
                }
                if (jcase_58 == 17) {
                    return Inheritance.upcast(?*String, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "voiceRecognition").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "status", .{  }));
                }
                if (jcase_58 == 18) {
                    return Inheritance.upcast(?*String, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "voiceRecognition").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "error", .{  }));
                }
                if (jcase_58 == 19) {
                    return Inheritance.upcast(?*String, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "voiceRecognition").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "result", .{  }));
                }
                if (jcase_58 == 20) {
                    return Inheritance.upcast(?*String, jcall_N99840: { const jcall_N99840_jo = JavaRc.rd(self.state); const jcall_N99840_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_57))) }; break :jcall_N99840 (jcall_N99840_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).gamepadType(jcall_N99840_ja[0]); });
                }
                if (jcase_58 == 21) {
                    const layoutComma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_57));
                    return Inheritance.upcast(?*String, jcall_N100012: { const jcall_N100012_jo = JavaRc.rd(self.state); const jcall_N100012_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, layoutComma)) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57))), (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "substring", .{ (layoutComma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57)) }; break :jcall_N100012 (jcall_N100012_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).lastGamepadButton(jcall_N100012_ja[0], jcall_N100012_ja[1]); });
                }
                if (jcase_58 == 22) {
                    return Inheritance.upcast(?*String, jcall_N100210: { const jcall_N100210_jo = (Inheritance.jx(NumberFormat.getNumberInstance()) orelse return Inheritance.none(JReturn_57)); const jcall_N100210_ja = .{ (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_57)) }; break :jcall_N100210 Inheritance.call((jcall_N100210_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "format", jcall_N100210_ja); });
                }
                if (jcase_58 == 23) {
                    {
                        const seconds: i64 = Inheritance.larger(i64, @as(i64, @as(i64, 0)), Inheritance.rounded(i64, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_57))));
                        const partial: ?*String = Inheritance.upcast(?*String, String.plus(String.plus((Inheritance.jx(self.digits(@rem(@divTrunc(seconds, @as(i64, 60)), @as(i64, 60)), 2)) orelse return Inheritance.none(JReturn_57)), String.literal(":")), (Inheritance.jx(self.digits(@rem(seconds, @as(i64, 60)), 2)) orelse return Inheritance.none(JReturn_57))));
                        return Inheritance.upcast(?*String, (if ((seconds < @as(i64, 3600))) partial else String.plus(String.plus((Inheritance.jx(self.digits(@divTrunc(seconds, @as(i64, 3600)), 2)) orelse return Inheritance.none(JReturn_57)), String.literal(":")), partial)));
                    }
                }
                if (jcase_58 == 24) {
                    const millis: i64 = Inheritance.callStatic(Math, "floorMod", .{ Inheritance.toInteger(i64, (((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_57)) * @as(f64, @floatFromInt(@as(i32, 1000)))))), @as(i64, 86400000) });
                    const clock: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.plus(String.plus(String.plus(String.plus((Inheritance.jx(self.digits(@divTrunc(millis, @as(i64, 3600000)), 2)) orelse return Inheritance.none(JReturn_57)), String.literal(":")), (Inheritance.jx(self.digits(@rem(@divTrunc(millis, @as(i64, 60000)), @as(i64, 60)), 2)) orelse return Inheritance.none(JReturn_57))), String.literal(":")), (Inheritance.jx(self.digits(@rem(@divTrunc(millis, @as(i64, 1000)), @as(i64, 60)), 2)) orelse return Inheritance.none(JReturn_57))), String.literal(".")), (Inheritance.jx(self.digits(@rem(millis, @as(i64, 1000)), 3)) orelse return Inheritance.none(JReturn_57))));
                    return Inheritance.upcast(?*String, (if ((millis < @as(i64, 3600000))) (Inheritance.jx(Inheritance.call((clock orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "substring", .{ 3 })) orelse return Inheritance.none(JReturn_57)) else clock));
                }
                if (jcase_58 == 25) {
                    return String.literal("");
                }
                if (jcase_58 == 26) {
                    return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "swipe").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "layer").*)));
                }
                if (jcase_58 == 27) {
                    return Inheritance.upcast(?*String, Inheritance.callStatic(GDInstructionOperands, "stringValue", .{ Inheritance.box(@as(f64, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_57)))) }));
                }
                if (jcase_58 == 28) {
                    return Inheritance.upcast(?*String, GDInstructionOperands.cardColor((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_57))));
                }
                if (jcase_58 == 29) {
                    return Inheritance.upcast(?*String, self.hslToRgb(arg));
                }
                if (jcase_58 == 30) {
                    return Inheritance.upcast(?*String, self.rgbMean(arg));
                }
                if (jcase_58 == 31) {
                    if (((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".VariableString") })) orelse return Inheritance.none(JReturn_57)) and (self.selected < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "size", .{  })) orelse return Inheritance.none(JReturn_57))))) {
                        const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ self.selected })) orelse return Inheritance.none(JReturn_57))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*));
                        if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "equals", .{ String.plus(JavaRc.rd(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "name").*), String.literal(".VariableString")) })) orelse return Inheritance.none(JReturn_57))) {
                            return Inheritance.upcast(?*String, Inheritance.call(self, "variableText", .{ anyType, (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_57)) }));
                        }
                    }
                    if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".AnimationName") })) orelse return Inheritance.none(JReturn_57))) {
                        _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(function.?.substring2(0, ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "length", .{  })) orelse return Inheritance.none(JReturn_57)) -% (Inheritance.jx(Inheritance.call(String.literal(".AnimationName").?, "length", .{  })) orelse return Inheritance.none(JReturn_57))))) orelse return Inheritance.none(JReturn_57)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
                        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) {
                            return String.literal("");
                        }
                        const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_57)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*));
                        return Inheritance.upcast(?*String, Inheritance.call((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "getAnimationFromIndex", .{ Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "animation").* }));
                    }
                    if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".ObjectName") })) orelse return Inheritance.none(JReturn_57))) {
                        _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(function.?.substring2(0, ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "length", .{  })) orelse return Inheritance.none(JReturn_57)) -% (Inheritance.jx(Inheritance.call(String.literal(".ObjectName").?, "length", .{  })) orelse return Inheritance.none(JReturn_57))))) orelse return Inheritance.none(JReturn_57)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
                        return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) String.literal("") else JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ 0 })) orelse return Inheritance.none(JReturn_57))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "name").*)));
                    }
                    if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".String") })) orelse return Inheritance.none(JReturn_57))) {
                        _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(function.?.substring2(0, ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "length", .{  })) orelse return Inheritance.none(JReturn_57)) -% (Inheritance.jx(Inheritance.call(String.literal(".String").?, "length", .{  })) orelse return Inheritance.none(JReturn_57))))) orelse return Inheritance.none(JReturn_57)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
                        return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) String.literal("") else (Inheritance.jx(Inheritance.call((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ 0 })) orelse return Inheritance.none(JReturn_57))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "Text", .{  })) orelse return Inheritance.none(JReturn_57))));
                    }
                    if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal("GDGameLayer.Text") })) orelse return Inheritance.none(JReturn_57))) {
                        _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(function.?.substring2(0, ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "length", .{  })) orelse return Inheritance.none(JReturn_57)) -% (Inheritance.jx(Inheritance.call(String.literal("GDGameLayer.Text").?, "length", .{  })) orelse return Inheritance.none(JReturn_57))))) orelse return Inheritance.none(JReturn_57)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
                        return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) String.literal("") else (Inheritance.jx(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_57)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).Text()) orelse return Inheritance.none(JReturn_57))));
                    }
                    if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".VariableString") })) orelse return Inheritance.none(JReturn_57))) {
                        return Inheritance.upcast(?*String, self.objectText((Inheritance.jx(function.?.substring2(0, (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_57)))) orelse return Inheritance.none(JReturn_57)), arg));
                    }
                    if (((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".Animation::Name") })) orelse return Inheritance.none(JReturn_57)) or (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".Animation::this.gdUtil.Name") })) orelse return Inheritance.none(JReturn_57)))) {
                        _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(function.?.substring2(0, (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_57)))) orelse return Inheritance.none(JReturn_57)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
                        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) {
                            return String.literal("");
                        }
                        const animated: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_57)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*));
                        return Inheritance.upcast(?*String, Inheritance.call((animated orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "getAnimationFromIndex", .{ Inheritance.fieldPointer((animated orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "animation").* }));
                    }
                    if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".AnimationName") })) orelse return Inheritance.none(JReturn_57))) {
                        _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(function.?.substring2(0, ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "length", .{  })) orelse return Inheritance.none(JReturn_57)) -% (Inheritance.jx(Inheritance.call(String.literal(".AnimationName").?, "length", .{  })) orelse return Inheritance.none(JReturn_57))))) orelse return Inheritance.none(JReturn_57)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
                        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) {
                            return String.literal("");
                        }
                        const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_57)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*));
                        return Inheritance.upcast(?*String, Inheritance.call((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "getAnimationFromIndex", .{ Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "animation").* }));
                    }
                    if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".ObjectName") })) orelse return Inheritance.none(JReturn_57))) {
                        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "clickedObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) {
                            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "clickedObject").*)));
                        }
                        _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(function.?.substring2(0, ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "length", .{  })) orelse return Inheritance.none(JReturn_57)) -% @as(i32, 11)))) orelse return Inheritance.none(JReturn_57)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
                        return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) String.literal("") else JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ 0 })) orelse return Inheritance.none(JReturn_57))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "name").*)));
                    }
                    if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal(".Layer") })) orelse return Inheritance.none(JReturn_57))) {
                        const name: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(function.?.substring2(0, ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "length", .{  })) orelse return Inheritance.none(JReturn_57)) -% @as(i32, 6)))) orelse return Inheritance.none(JReturn_57)));
                        if (Object.instanceOf(Object.of((Inheritance.jx(Inheritance.call((JavaRc.rd(self.arguments) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ name })) orelse return Inheritance.none(JReturn_57))), GDGameLayer)) {
                            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((((Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.arguments) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ name })) orelse return Inheritance.none(JReturn_57)))) orelse return Inheritance.none(JReturn_57))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdLayerName").*)));
                        }
                        if (((self.selected < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "size", .{  })) orelse return Inheritance.none(JReturn_57))) and (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "equals", .{ JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ self.selected })) orelse return Inheritance.none(JReturn_57))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "name").*) })) orelse return Inheritance.none(JReturn_57)))) {
                            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ self.selected })) orelse return Inheritance.none(JReturn_57))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdLayerName").*)));
                        }
                        _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ name, JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
                        return Inheritance.upcast(?*String, (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) String.literal("") else JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ 0 })) orelse return Inheritance.none(JReturn_57))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdLayerName").*)));
                    }
                    return Inheritance.upcast(?*String, Inheritance.callStatic(GDInstructionOperands, "stringValue", .{ Inheritance.box(@as(f64, (Inheritance.jx(Inheritance.call(self, "number", .{ expression })) orelse return Inheritance.none(JReturn_57)))) }));
                }
                unreachable;
            }
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "eventNumbers").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "containsKey", .{ expression })) orelse return Inheritance.none(JReturn_57))) {
            return Inheritance.upcast(?*String, Inheritance.callStatic(GDInstructionOperands, "stringValue", .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "eventNumbers").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ expression })) orelse return Inheritance.none(JReturn_57)) }));
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.arguments) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "containsKey", .{ expression })) orelse return Inheritance.none(JReturn_57))) {
            return Inheritance.upcast(?*String, GDInstructionOperands.stringValue((Inheritance.jx(Inheritance.call((JavaRc.rd(self.arguments) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ expression })) orelse return Inheritance.none(JReturn_57))));
        }
        const name: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.path(expression)) orelse return Inheritance.none(JReturn_57)));
        const separator: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_57));
        if (((((separator > @as(i32, 0)) and !(Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "startsWith", .{ String.literal("this.") })) orelse return Inheritance.none(JReturn_57))) and !(Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "startsWith", .{ String.literal("globals.") })) orelse return Inheritance.none(JReturn_57))) and !(Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "startsWith", .{ String.literal("gameGlobals.") })) orelse return Inheritance.none(JReturn_57)))) {
            _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(expression.?.substring2(0, separator)) orelse return Inheritance.none(JReturn_57)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_57));
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_57))) {
                const data: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_57)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "gdObject").*));
                const property_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "substring", .{ (separator +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_57)));
                const arrayStart: i32 = (Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ @as(u16, '[') })) orelse return Inheritance.none(JReturn_57));
                if ((((arrayStart > @as(i32, 0)) and (Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal("]") })) orelse return Inheritance.none(JReturn_57))) and (Inheritance.jx(jcall_N106120: { const jcall_N106120_jo = JavaRc.rd(self.variables); const jcall_N106120_ja = .{ data, (Inheritance.jx(property_.?.substring2(0, arrayStart)) orelse return Inheritance.none(JReturn_57)) }; break :jcall_N106120 Inheritance.call((jcall_N106120_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "has", jcall_N106120_ja); }) orelse return Inheritance.none(JReturn_57)))) {
                    return Inheritance.upcast(?*String, Inheritance.call(self, "variableText", .{ data, property_ }));
                }
                if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "has", .{ data, property_ })) orelse return Inheritance.none(JReturn_57))) {
                    return Inheritance.upcast(?*String, Inheritance.call(self, "variableText", .{ data, property_ }));
                }
            }
        }
        const bracket: i32 = (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ @as(u16, '[') })) orelse return Inheritance.none(JReturn_57));
        if ((((bracket > @as(i32, 0)) and (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "endsWith", .{ String.literal("]") })) orelse return Inheritance.none(JReturn_57))) and (Inheritance.jx(jcall_N106504: { const jcall_N106504_jo = JavaRc.rd(self.variables); const jcall_N106504_ja = .{ (Inheritance.jx(self.owner(name)) orelse return Inheritance.none(JReturn_57)), (Inheritance.jx(name.?.substring2(0, bracket)) orelse return Inheritance.none(JReturn_57)) }; break :jcall_N106504 (jcall_N106504_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).has(jcall_N106504_ja[0], jcall_N106504_ja[1]); }) orelse return Inheritance.none(JReturn_57)))) {
            return Inheritance.upcast(?*String, self.variableText((Inheritance.jx(self.owner(name)) orelse return Inheritance.none(JReturn_57)), name));
        }
        const close: i32 = (Inheritance.jx(name.?.indexOf2(String.literal("]."), (bracket +% @as(i32, 1)))) orelse return Inheritance.none(JReturn_57));
        if (((bracket > @as(i32, 0)) and (close > bracket))) {
            const index: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(name.?.substring2((bracket +% @as(i32, 1)), close)) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57)));
            const field: ?*String = Inheritance.upcast(?*String, String.plus(String.plus((Inheritance.jx(name.?.substring2(0, (bracket +% @as(i32, 1)))) orelse return Inheritance.none(JReturn_57)), index), (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "substring", .{ close })) orelse return Inheritance.none(JReturn_57))));
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "structureStrings").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "containsKey", .{ field })) orelse return Inheritance.none(JReturn_57))) {
                return Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "structureStrings").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ field })));
            }
            const childPath: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(self.structurePath(field)) orelse return Inheritance.none(JReturn_57)));
            const childOwner: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.scope(expression)) orelse return Inheritance.none(JReturn_57)));
            if ((Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).has(childOwner, childPath)) orelse return Inheritance.none(JReturn_57))) {
                return Inheritance.upcast(?*String, self.variableText(childOwner, childPath));
            }
        }
        const scope_: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.scope(expression)) orelse return Inheritance.none(JReturn_57)));
        if ((Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).has(scope_, name)) orelse return Inheritance.none(JReturn_57))) {
            return Inheritance.upcast(?*String, self.variableText(scope_, name));
        }
        const field: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_57));
        if (((field > @as(i32, 0)) and (Inheritance.jx(Inheritance.callStatic(Character, "isJavaIdentifierStart", .{ (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "charAt", .{ 0 })) orelse return Inheritance.none(JReturn_57)) })) orelse return Inheritance.none(JReturn_57)))) {
            return Inheritance.upcast(?*String, self.objectText((Inheritance.jx(expression.?.substring2(0, field)) orelse return Inheritance.none(JReturn_57)), (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "substring", .{ (field +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_57))));
        }
        return Inheritance.upcast(?*String, expression);
    }
    

    // throws Exception
    pub fn numericVariable(self: *Self, scope_: ?Object, path_: ?*String) f64 {
        const JReturn_59 = f64;
        if ((Object.same(scope_, JavaRc.rd(self.scene)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_59); }), "sliderNumbers").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_59); }), "containsKey", .{ path_ })) orelse return Inheritance.none(JReturn_59)))) {
            return (Inheritance.unboxed(f64, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_59); }), "sliderNumbers").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_59); }), "get", .{ path_ })) orelse return Inheritance.none(JReturn_59));
        }
        if (!(Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_59); }).has(scope_, path_)) orelse return Inheritance.none(JReturn_59))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const value: ?Object = Inheritance.upcast(?Object, (Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_59); }).get(scope_, path_)) orelse return Inheritance.none(JReturn_59)));
        if (Object.instanceOf(Object.of(value), Number)) {
            return Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, value)) orelse return Inheritance.none(JReturn_59))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_59); }), "doubleValue", .{  });
        }
        if (Object.instanceOf(Object.of(value), Boolean)) {
            return @as(f64, @floatFromInt((if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.Declaring(Boolean, "TRUE").TRUE) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_59); }), "equals", .{ value })) orelse return Inheritance.none(JReturn_59))) @as(i32, 1) else 0)));
        }
        const literal: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Object.toString(Object.of(value))) orelse return Inheritance.none(JReturn_59)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_59); }), "trim", .{  })) orelse return Inheritance.none(JReturn_59)));
        if ((Inheritance.jx(Inheritance.call((literal orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_59); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_59))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        return @import("java/lang/Double.zig").Double.parseJava(literal, 10);
    }
    

    // throws Exception
    pub fn behaviorValue(self: *Self, layer: ?*GDGameLayer, function: ?*String, argument: ?*String) f64 {
        _ = argument;
        const JReturn_60 = f64;
        const method: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "replace", .{ String.literal("::this.gdUtil."), String.literal("::") })) orelse return Inheritance.none(JReturn_60)));
        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "contains", .{ String.literal(".PlayingCard::") })) orelse return Inheritance.none(JReturn_60))) {
            return GDInstructionOperands.cardNumber((Inheritance.jx(self.cardId(layer, String.literal("PlayingCard"))) orelse return Inheritance.none(JReturn_60)), (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "substring", .{ ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "lastIndexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_60)) +% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_60)));
        }
        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "endsWith", .{ String.literal("::AimingAngle") })) orelse return Inheritance.none(JReturn_60))) {
            return Inheritance.call(((Inheritance.jx(jcall_N109092: { const jcall_N109092_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "gdObject").*); const jcall_N109092_ja = .{ (Inheritance.jx(method.?.substring2(((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_60)) +% @as(i32, 1)), (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "indexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_60)))) orelse return Inheritance.none(JReturn_60)) }; break :jcall_N109092 (jcall_N109092_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }).turret(jcall_N109092_ja[0]); }) orelse return Inheritance.none(JReturn_60)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "angle", .{  });
        }
        if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "endsWith", .{ String.literal(".PathPainter::IntersectionX") })) orelse return Inheritance.none(JReturn_60)) or (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "endsWith", .{ String.literal(".PathPainter::IntersectionY") })) orelse return Inheritance.none(JReturn_60)))) {
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "fieldPaths").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_60))) {
                const path_: ?*GDFieldPath = Inheritance.upcast(?*GDFieldPath, Inheritance.cast(?*GDFieldPath, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "fieldPaths").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_60))));
                return (if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "endsWith", .{ String.literal("IntersectionX") })) orelse return Inheritance.none(JReturn_60))) Inheritance.fieldPointer((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "hitX").* else Inheritance.fieldPointer((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "hitY").*);
            }
            const field: ?*String = Inheritance.upcast(?*String, String.plus(String.literal("__behavior.PathPainter.MarchingSquare"), (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "substring", .{ ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "indexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_60)) +% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_60))));
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "has", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "gdObject").*), field })) orelse return Inheritance.none(JReturn_60))) {
                return Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "gdObject").*), field });
            }
        }
        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Unknown behavior expression "), function) })) orelse return Inheritance.none(JReturn_60))); return Inheritance.none(JReturn_60); }
    }
    

    // throws Exception
    pub fn groupCenter(self: *Self, group: ?*String, horizontal: bool) f64 {
        const JReturn_61 = f64;
        const layers: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_61));
        _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(Inheritance.call((group orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_61); }), "trim", .{  })) orelse return Inheritance.none(JReturn_61)), layers })) orelse return Inheritance.none(JReturn_61));
        var min: f64 = Inheritance.number(f64, std.math.inf(f64));
        var max: f64 = Inheritance.number(f64, -std.math.inf(f64));
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, layers)) orelse return Inheritance.none(JReturn_61))) |layer| {
            const jrcl_N110161 = JavaRc.enter(); defer JavaRc.leave(jrcl_N110161);
            _ = JavaRc.rd(layer);
            if ((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_61); }).isDestroyed()) orelse return Inheritance.none(JReturn_61))) {
                continue;
            }
            min = Inheritance.smaller(f64, min, (Inheritance.jx(Inheritance.callStatic(GDInstructionOperands, "property", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_61); }), "gdObject").*), (if (horizontal) String.literal("BoundingBoxLeft") else String.literal("BoundingBoxTop")) })) orelse return Inheritance.none(JReturn_61)));
            max = Inheritance.larger(f64, max, (Inheritance.jx(Inheritance.callStatic(GDInstructionOperands, "property", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_61); }), "gdObject").*), (if (horizontal) String.literal("BoundingBoxRight") else String.literal("BoundingBoxBottom")) })) orelse return Inheritance.none(JReturn_61)));
        }
        return (if ((min <= max)) (((min + max)) * @as(f64, 0.5)) else @as(f64, @floatFromInt(@as(i32, 0))));
    }
    

    // throws Exception
    pub fn betweenPositions(self: *Self, coordinates: ?*String, distance: bool) f64 {
        const JReturn_63 = f64;
        const third: i32 = (Inheritance.jx(GDInstructionOperands.operator(coordinates, String.literal(","))) orelse return Inheritance.none(JReturn_63));
        const second: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(coordinates.?.substring2(0, third)) orelse return Inheritance.none(JReturn_63)), String.literal(","))) orelse return Inheritance.none(JReturn_63));
        const first: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(coordinates.?.substring2(0, second)) orelse return Inheritance.none(JReturn_63)), String.literal(","))) orelse return Inheritance.none(JReturn_63));
        const x1: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(coordinates.?.substring2(0, first)) orelse return Inheritance.none(JReturn_63)) })) orelse return Inheritance.none(JReturn_63));
        const y1: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(coordinates.?.substring2((first +% @as(i32, 1)), second)) orelse return Inheritance.none(JReturn_63)) })) orelse return Inheritance.none(JReturn_63));
        const x2: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(coordinates.?.substring2((second +% @as(i32, 1)), third)) orelse return Inheritance.none(JReturn_63)) })) orelse return Inheritance.none(JReturn_63));
        const y2: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((coordinates orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_63); }), "substring", .{ (third +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_63)) })) orelse return Inheritance.none(JReturn_63));
        if (distance) {
            return Inheritance.callStatic(Math, "hypot", .{ (x2 - x1), (y2 - y1) });
        }
        return std.math.radiansToDegrees(std.math.atan2((y2 - y1), (x2 - x1)));
    }
    

    // throws Exception
    pub fn number(self: *Self, value: ?*String) f64 {
        const JReturn_64 = f64;
        @setEvalBranchQuota(14136);
        const expression: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.term(value)) orelse return Inheritance.none(JReturn_64)));
        if ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("gameTickTimeDelayHelper.startTime") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("this.gameTickTimeDelayHelper.startTime") })) orelse return Inheritance.none(JReturn_64)))) {
            return @as(f64, @floatFromInt(Inheritance.fieldPointer((Inheritance.fieldPointer((self.util orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "globalsGameTickTimeDelayHelper").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startTime").*));
        }
        { // try
            jtry_65: {
            return (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava(expression, 10)) orelse break :jtry_65);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(NumberFormatException)) |_| {
            }
            }
            if (Inheritance.thrown()) return Inheritance.none(JReturn_64);
        }
        var split: i32 = (Inheritance.jx(GDInstructionOperands.operator(expression, String.literal("+-"))) orelse return Inheritance.none(JReturn_64));
        if ((split < @as(i32, 0))) {
            split = (Inheritance.jx(GDInstructionOperands.operator(expression, String.literal("*/"))) orelse return Inheritance.none(JReturn_64));
        }
        if ((split > @as(i32, 0))) {
            const left: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(expression.?.substring2(0, split)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64));
            const right: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (split +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64));
            switch ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "charAt", .{ split })) orelse return Inheritance.none(JReturn_64))) {
                '+' => {
                    return (left + right);
                },
                '-' => {
                    return (left - right);
                },
                '*' => {
                    return (left * right);
                },
                else => {
                    return (left / right);
                },
            }
        }
        if ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("-") })) orelse return Inheritance.none(JReturn_64))) {
            return (-(Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ 1 })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
        }
        const open: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "indexOf", .{ @as(u16, '(') })) orelse return Inheritance.none(JReturn_64));
        if (((open >= @as(i32, 0)) and (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal(")") })) orelse return Inheritance.none(JReturn_64)))) {
            const function: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(expression.?.substring2(0, open)) orelse return Inheritance.none(JReturn_64)));
            const arg: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(expression.?.substring2((open +% @as(i32, 1)), ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "length", .{  })) orelse return Inheritance.none(JReturn_64)) -% @as(i32, 1)))) orelse return Inheritance.none(JReturn_64)));
            if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "contains", .{ String.literal(".Swipe::") })) orelse return Inheritance.none(JReturn_64))) {
                return (JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "objectSwipe").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).measure(function);
            }
            if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("SwipeGesture::") })) orelse return Inheritance.none(JReturn_64))) {
                return jcall_N113211: { const jcall_N113211_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "swipe").*); const jcall_N113211_ja = .{ function, (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).sceneTime()) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N113211 (jcall_N113211_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).value(jcall_N113211_ja[0], jcall_N113211_ja[1]); };
            }
            {
                const jselector_67 = function;
                const jcase_67: usize = if (Object.equals(Object.of(jselector_67), String.literal("Gamepads::GamepadCount")) or Object.equals(Object.of(jselector_67), String.literal("Gamepads::this.gdUtil.GamepadCount"))) 0 else if (Object.equals(Object.of(jselector_67), String.literal("SpriteMultitouchJoystick::StickAngle")) or Object.equals(Object.of(jselector_67), String.literal("SpriteMultitouchJoystick::this.gdUtil.StickAngle")) or Object.equals(Object.of(jselector_67), String.literal("SpriteMultitouchJoystick::StickForce")) or Object.equals(Object.of(jselector_67), String.literal("SpriteMultitouchJoystick::this.gdUtil.StickForce"))) 1 else if (Object.equals(Object.of(jselector_67), String.literal("Gamepads::StickAngle")) or Object.equals(Object.of(jselector_67), String.literal("Gamepads::this.gdUtil.StickAngle")) or Object.equals(Object.of(jselector_67), String.literal("Gamepads::StickForce")) or Object.equals(Object.of(jselector_67), String.literal("Gamepads::this.gdUtil.StickForce"))) 2 else if (Object.equals(Object.of(jselector_67), String.literal("Gamepads::LastButtonID")) or Object.equals(Object.of(jselector_67), String.literal("Gamepads::this.gdUtil.LastButtonID"))) 3 else if (Object.equals(Object.of(jselector_67), String.literal("Gamepads::AxisValue")) or Object.equals(Object.of(jselector_67), String.literal("Gamepads::this.gdUtil.AxisValue"))) 4 else if (Object.equals(Object.of(jselector_67), String.literal("SettingsDialog::NumberValue")) or Object.equals(Object.of(jselector_67), String.literal("SettingsDialog::this.gdUtil.NumberValue"))) 5 else if (Object.equals(Object.of(jselector_67), String.literal("StrFind"))) 6 else if (Object.equals(Object.of(jselector_67), String.literal("StrLength"))) 7 else if (Object.equals(Object.of(jselector_67), String.literal("DistanceBetweenPositions"))) 8 else if (Object.equals(Object.of(jselector_67), String.literal("DeviceSensors::OrientationAlpha")) or Object.equals(Object.of(jselector_67), String.literal("DeviceSensors::this.gdUtil.OrientationAlpha"))) 9 else if (Object.equals(Object.of(jselector_67), String.literal("DeviceSensors::OrientationBeta")) or Object.equals(Object.of(jselector_67), String.literal("DeviceSensors::this.gdUtil.OrientationBeta"))) 10 else if (Object.equals(Object.of(jselector_67), String.literal("DeviceSensors::OrientationGamma")) or Object.equals(Object.of(jselector_67), String.literal("DeviceSensors::this.gdUtil.OrientationGamma"))) 11 else if (Object.equals(Object.of(jselector_67), String.literal("SaveState::TimeSinceLastSave")) or Object.equals(Object.of(jselector_67), String.literal("SaveState::this.gdUtil.TimeSinceLastSave"))) 12 else if (Object.equals(Object.of(jselector_67), String.literal("SaveState::TimeSinceLastLoad")) or Object.equals(Object.of(jselector_67), String.literal("SaveState::this.gdUtil.TimeSinceLastLoad"))) 13 else if (Object.equals(Object.of(jselector_67), String.literal("ToRad"))) 14 else if (Object.equals(Object.of(jselector_67), String.literal("ToDeg"))) 15 else if (Object.equals(Object.of(jselector_67), String.literal("cos"))) 16 else if (Object.equals(Object.of(jselector_67), String.literal("sign"))) 17 else if (Object.equals(Object.of(jselector_67), String.literal("sin"))) 18 else if (Object.equals(Object.of(jselector_67), String.literal("atan2"))) 19 else if (Object.equals(Object.of(jselector_67), String.literal("AngleBetweenPositions"))) 20 else if (Object.equals(Object.of(jselector_67), String.literal("FindCenterOfObjects::CenterOfObjectsX")) or Object.equals(Object.of(jselector_67), String.literal("FindCenterOfObjects::this.gdUtil.CenterOfObjectsX")) or Object.equals(Object.of(jselector_67), String.literal("FindCenterOfObjects::CenterOfObjectsY")) or Object.equals(Object.of(jselector_67), String.literal("FindCenterOfObjects::this.gdUtil.CenterOfObjectsY"))) 21 else if (Object.equals(Object.of(jselector_67), String.literal("DungeonGenerator::RoomID")) or Object.equals(Object.of(jselector_67), String.literal("DungeonGenerator::this.gdUtil.RoomID")) or Object.equals(Object.of(jselector_67), String.literal("DungeonGenerator::NeighborCount")) or Object.equals(Object.of(jselector_67), String.literal("DungeonGenerator::this.gdUtil.NeighborCount"))) 22 else if (Object.equals(Object.of(jselector_67), String.literal("MinesweeperFunctions::NeighborCount")) or Object.equals(Object.of(jselector_67), String.literal("MinesweeperFunctions::this.gdUtil.NeighborCount"))) 23 else if (Object.equals(Object.of(jselector_67), String.literal("Count"))) 24 else if (Object.equals(Object.of(jselector_67), String.literal("")) or Object.equals(Object.of(jselector_67), String.literal("Variable")) or Object.equals(Object.of(jselector_67), String.literal("VariableNumber"))) 25 else if (Object.equals(Object.of(jselector_67), String.literal("GlobalVariable"))) 26 else if (Object.equals(Object.of(jselector_67), String.literal("GetArgumentAsNumber"))) 27 else if (Object.equals(Object.of(jselector_67), String.literal("SceneWindowWidth")) or Object.equals(Object.of(jselector_67), String.literal("CameraWidth"))) 28 else if (Object.equals(Object.of(jselector_67), String.literal("ScreenHeight")) or Object.equals(Object.of(jselector_67), String.literal("SceneWindowHeight")) or Object.equals(Object.of(jselector_67), String.literal("CameraHeight"))) 29 else if (Object.equals(Object.of(jselector_67), String.literal("MouseX")) or Object.equals(Object.of(jselector_67), String.literal("CursorX"))) 30 else if (Object.equals(Object.of(jselector_67), String.literal("MouseY")) or Object.equals(Object.of(jselector_67), String.literal("CursorY"))) 31 else if (Object.equals(Object.of(jselector_67), String.literal("min")) or Object.equals(Object.of(jselector_67), String.literal("max"))) 32 else if (Object.equals(Object.of(jselector_67), String.literal("lerp"))) 33 else if (Object.equals(Object.of(jselector_67), String.literal("clamp"))) 34 else if (Object.equals(Object.of(jselector_67), String.literal("PinchGesture::CurrentCenterX")) or Object.equals(Object.of(jselector_67), String.literal("PinchGesture::this.gdUtil.CurrentCenterX"))) 35 else if (Object.equals(Object.of(jselector_67), String.literal("PinchGesture::CurrentCenterY")) or Object.equals(Object.of(jselector_67), String.literal("PinchGesture::this.gdUtil.CurrentCenterY"))) 36 else if (Object.equals(Object.of(jselector_67), String.literal("StartedTouchOrMouseCount")) or Object.equals(Object.of(jselector_67), String.literal("StartedTouchCount"))) 37 else if (Object.equals(Object.of(jselector_67), String.literal("StartedTouchOrMouseId")) or Object.equals(Object.of(jselector_67), String.literal("StartedTouchId"))) 38 else if (Object.equals(Object.of(jselector_67), String.literal("TouchX")) or Object.equals(Object.of(jselector_67), String.literal("TouchY"))) 39 else if (Object.equals(Object.of(jselector_67), String.literal("ToNumber"))) 40 else if (Object.equals(Object.of(jselector_67), String.literal("sqrt"))) 41 else if (Object.equals(Object.of(jselector_67), String.literal("mod"))) 42 else if (Object.equals(Object.of(jselector_67), String.literal("pow"))) 43 else if (Object.equals(Object.of(jselector_67), String.literal("floor"))) 44 else if (Object.equals(Object.of(jselector_67), String.literal("ReadPixels::this.gdUtil.ReadPixelRed")) or Object.equals(Object.of(jselector_67), String.literal("ReadPixels::this.gdUtil.ReadPixelGreen")) or Object.equals(Object.of(jselector_67), String.literal("ReadPixels::this.gdUtil.ReadPixelBlue")) or Object.equals(Object.of(jselector_67), String.literal("ReadPixels::this.gdUtil.ReadPixelAlpha")) or Object.equals(Object.of(jselector_67), String.literal("ReadPixels::ReadPixelRed")) or Object.equals(Object.of(jselector_67), String.literal("ReadPixels::ReadPixelGreen")) or Object.equals(Object.of(jselector_67), String.literal("ReadPixels::ReadPixelBlue")) or Object.equals(Object.of(jselector_67), String.literal("ReadPixels::ReadPixelAlpha"))) 45 else if (Object.equals(Object.of(jselector_67), String.literal("roundTo"))) 46 else if (Object.equals(Object.of(jselector_67), String.literal("round"))) 47 else if (Object.equals(Object.of(jselector_67), String.literal("ceil"))) 48 else if (Object.equals(Object.of(jselector_67), String.literal("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX")) or Object.equals(Object.of(jselector_67), String.literal("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY")) or Object.equals(Object.of(jselector_67), String.literal("ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX")) or Object.equals(Object.of(jselector_67), String.literal("ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY"))) 49 else if (Object.equals(Object.of(jselector_67), String.literal("PlayingCard::Value")) or Object.equals(Object.of(jselector_67), String.literal("PlayingCard::this.gdUtil.Value")) or Object.equals(Object.of(jselector_67), String.literal("PlayingCard::SuiteId")) or Object.equals(Object.of(jselector_67), String.literal("PlayingCard::this.gdUtil.SuiteId"))) 50 else if (Object.equals(Object.of(jselector_67), String.literal("PlayingCard::Count")) or Object.equals(Object.of(jselector_67), String.literal("PlayingCard::this.gdUtil.Count"))) 51 else if (Object.equals(Object.of(jselector_67), String.literal("RectangleMovement::DistanceToClosestEdge")) or Object.equals(Object.of(jselector_67), String.literal("RectangleMovement::this.gdUtil.DistanceToClosestEdge"))) 52 else if (Object.equals(Object.of(jselector_67), String.literal("PlayingCard::MaxValue")) or Object.equals(Object.of(jselector_67), String.literal("PlayingCard::this.gdUtil.MaxValue"))) 53 else if (Object.equals(Object.of(jselector_67), String.literal("CurvedMovement::PathEndX")) or Object.equals(Object.of(jselector_67), String.literal("CurvedMovement::PathEndY")) or Object.equals(Object.of(jselector_67), String.literal("CurvedMovement::this.gdUtil.PathEndX")) or Object.equals(Object.of(jselector_67), String.literal("CurvedMovement::this.gdUtil.PathEndY"))) 54 else if (Object.equals(Object.of(jselector_67), String.literal("XFromAngleAndDistance")) or Object.equals(Object.of(jselector_67), String.literal("YFromAngleAndDistance"))) 55 else if (Object.equals(Object.of(jselector_67), String.literal("Choose::RandomNumber")) or Object.equals(Object.of(jselector_67), String.literal("Choose::this.gdUtil.RandomNumber"))) 56 else if (Object.equals(Object.of(jselector_67), String.literal("RandomWithStep"))) 57 else if (Object.equals(Object.of(jselector_67), String.literal("Noise::Seed")) or Object.equals(Object.of(jselector_67), String.literal("Noise::this.gdUtil.Seed"))) 58 else if (Object.equals(Object.of(jselector_67), String.literal("Noise::Simplex2")) or Object.equals(Object.of(jselector_67), String.literal("Noise::this.gdUtil.Simplex2"))) 59 else if (Object.equals(Object.of(jselector_67), String.literal("Noise::Noise2d")) or Object.equals(Object.of(jselector_67), String.literal("Noise::this.gdUtil.Noise2d"))) 60 else if (Object.equals(Object.of(jselector_67), String.literal("ExtendedMath::Map")) or Object.equals(Object.of(jselector_67), String.literal("ExtendedMath::this.gdUtil.Map"))) 61 else if (Object.equals(Object.of(jselector_67), String.literal("RandomFloat"))) 62 else if (Object.equals(Object.of(jselector_67), String.literal("RandomFloatInRange"))) 63 else if (Object.equals(Object.of(jselector_67), String.literal("RandomInRange"))) 64 else if (Object.equals(Object.of(jselector_67), String.literal("Random"))) 65 else if (Object.equals(Object.of(jselector_67), String.literal("DialogueTree::OptionsCount")) or Object.equals(Object.of(jselector_67), String.literal("DialogueTree::this.gdUtil.OptionsCount"))) 66 else if (Object.equals(Object.of(jselector_67), String.literal("AngleDifference"))) 67 else if (Object.equals(Object.of(jselector_67), String.literal("exp"))) 68 else if (Object.equals(Object.of(jselector_67), String.literal("abs"))) 69 else if (Object.equals(Object.of(jselector_67), String.literal("MousePointerLock::MovementX")) or Object.equals(Object.of(jselector_67), String.literal("MousePointerLock::this.gdUtil.MovementX")) or Object.equals(Object.of(jselector_67), String.literal("MousePointerLock::MovementY")) or Object.equals(Object.of(jselector_67), String.literal("MousePointerLock::this.gdUtil.MovementY"))) 70 else if (Object.equals(Object.of(jselector_67), String.literal("MousePointerLock::TouchSpeedFactor")) or Object.equals(Object.of(jselector_67), String.literal("MousePointerLock::this.gdUtil.TouchSpeedFactor"))) 71 else if (Object.equals(Object.of(jselector_67), String.literal("MousePointerLock::TouchX")) or Object.equals(Object.of(jselector_67), String.literal("MousePointerLock::this.gdUtil.TouchX")) or Object.equals(Object.of(jselector_67), String.literal("MousePointerLock::TouchY")) or Object.equals(Object.of(jselector_67), String.literal("MousePointerLock::this.gdUtil.TouchY"))) 72 else if (Object.equals(Object.of(jselector_67), String.literal("WithThreeJS::this.gdUtil.CameraAngle"))) 73 else if (Object.equals(Object.of(jselector_67), String.literal("TimerElapsedTime"))) 74 else if (Object.equals(Object.of(jselector_67), String.literal("Raycaster3D::IntersectionX")) or Object.equals(Object.of(jselector_67), String.literal("Raycaster3D::this.gdUtil.IntersectionX"))) 75 else if (Object.equals(Object.of(jselector_67), String.literal("Raycaster3D::IntersectionY")) or Object.equals(Object.of(jselector_67), String.literal("Raycaster3D::this.gdUtil.IntersectionY"))) 76 else if (Object.equals(Object.of(jselector_67), String.literal("ColorConversion::Hue")) or Object.equals(Object.of(jselector_67), String.literal("ColorConversion::this.gdUtil.Hue"))) 77 else if (Object.equals(Object.of(jselector_67), String.literal("ColorConversion::Saturation")) or Object.equals(Object.of(jselector_67), String.literal("ColorConversion::this.gdUtil.Saturation"))) 78 else if (Object.equals(Object.of(jselector_67), String.literal("ColorConversion::Lightness")) or Object.equals(Object.of(jselector_67), String.literal("ColorConversion::this.gdUtil.Lightness"))) 79 else if (Object.equals(Object.of(jselector_67), String.literal("LinkTools::CostSum")) or Object.equals(Object.of(jselector_67), String.literal("LinkTools::this.gdUtil.CostSum"))) 80 else if (Object.equals(Object.of(jselector_67), String.literal("FPS::FPS")) or Object.equals(Object.of(jselector_67), String.literal("FPS::PreciseFPS"))) 81 else if (Object.equals(Object.of(jselector_67), String.literal("TimeDelta"))) 82 else if (Object.equals(Object.of(jselector_67), String.literal("SoundChannelVolume")) or Object.equals(Object.of(jselector_67), String.literal("MusicChannelVolume"))) 83 else if (Object.equals(Object.of(jselector_67), String.literal("MusicChannelPlayingOffset"))) 84 else if (Object.equals(Object.of(jselector_67), String.literal("TimeFromStart"))) 85 else if (Object.equals(Object.of(jselector_67), String.literal("TimeScale"))) 86 else if (Object.equals(Object.of(jselector_67), String.literal("LayerTimeScale"))) 87 else if (Object.equals(Object.of(jselector_67), String.literal("Time"))) 88 else if (Object.equals(Object.of(jselector_67), String.literal("CameraZoom"))) 89 else if (Object.equals(Object.of(jselector_67), String.literal("CameraX")) or Object.equals(Object.of(jselector_67), String.literal("CameraCenterX"))) 90 else if (Object.equals(Object.of(jselector_67), String.literal("CameraY")) or Object.equals(Object.of(jselector_67), String.literal("CameraCenterY"))) 91 else if (Object.equals(Object.of(jselector_67), String.literal("CameraRotation")) or Object.equals(Object.of(jselector_67), String.literal("VueRotation")) or Object.equals(Object.of(jselector_67), String.literal("CameraAngle"))) 92 else if (Object.equals(Object.of(jselector_67), String.literal("CameraBorderLeft"))) 93 else if (Object.equals(Object.of(jselector_67), String.literal("CameraBorderTop"))) 94 else if (Object.equals(Object.of(jselector_67), String.literal("CameraBorderRight"))) 95 else if (Object.equals(Object.of(jselector_67), String.literal("CameraBorderBottom"))) 96 else if (Object.equals(Object.of(jselector_67), String.literal("ArrayTools::IndexOf")) or Object.equals(Object.of(jselector_67), String.literal("ArrayTools::this.gdUtil.IndexOf"))) 97 else if (Object.equals(Object.of(jselector_67), String.literal("Inventory::Count")) or Object.equals(Object.of(jselector_67), String.literal("Inventories::ItemCount")) or Object.equals(Object.of(jselector_67), String.literal("Inventories::this.gdUtil.ItemCount")) or Object.equals(Object.of(jselector_67), String.literal("Inventories::ItemCapacity")) or Object.equals(Object.of(jselector_67), String.literal("Inventories::this.gdUtil.ItemCapacity"))) 98 else if (Object.equals(Object.of(jselector_67), String.literal("SceneInstancesCount"))) 99 else if (Object.equals(Object.of(jselector_67), String.literal("PickedInstancesCount"))) 100 else if (Object.equals(Object.of(jselector_67), String.literal("VariableChildCount"))) 101 else if (Object.equals(Object.of(jselector_67), String.literal("GlobalVariableChildCount"))) 102 else 103;
                if (jcase_67 == 0) {
                    return @as(f64, @floatFromInt((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).gamepadCount()));
                }
                if (jcase_67 == 1) {
                    {
                        const separator: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                        if ((separator < @as(i32, 0))) {
                            return @as(f64, @floatFromInt(@as(i32, 0)));
                        }
                        return jcall_N113576: { const jcall_N113576_jo = JavaRc.rd(self.state); const jcall_N113576_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, separator)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64))), (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (separator +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("StickAngle") })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N113576 (jcall_N113576_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).touchStick(jcall_N113576_ja[0], jcall_N113576_ja[1], jcall_N113576_ja[2]); };
                    }
                }
                if (jcase_67 == 2) {
                    {
                        const stickComma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                        return jcall_N113931: { const jcall_N113931_jo = JavaRc.rd(self.state); const jcall_N113931_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, stickComma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64))), (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (stickComma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("StickAngle") })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N113931 (jcall_N113931_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).stick3(jcall_N113931_ja[0], jcall_N113931_ja[1], jcall_N113931_ja[2]); };
                    }
                }
                if (jcase_67 == 3) {
                    return @as(f64, @floatFromInt(jcall_N114177: { const jcall_N114177_jo = JavaRc.rd(self.state); const jcall_N114177_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64))) }; break :jcall_N114177 (jcall_N114177_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).lastButtonId(jcall_N114177_ja[0]); }));
                }
                if (jcase_67 == 4) {
                    {
                        const lastComma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                        const firstComma: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(arg.?.substring2(0, lastComma)) orelse return Inheritance.none(JReturn_64)), String.literal(","))) orelse return Inheritance.none(JReturn_64));
                        return @as(f64, @floatCast(jcall_N114475: { const jcall_N114475_jo = JavaRc.rd(self.state); const jcall_N114475_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, firstComma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64))), (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(arg.?.substring2((firstComma +% @as(i32, 1)), lastComma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (lastComma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N114475 (jcall_N114475_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).axisValue(jcall_N114475_ja[0], jcall_N114475_ja[1], jcall_N114475_ja[2]); }));
                    }
                }
                if (jcase_67 == 5) {
                    return jcall_N114770: { const jcall_N114770_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "dialogs").*); const jcall_N114770_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N114770 (jcall_N114770_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).number(jcall_N114770_ja[0]); };
                }
                if (jcase_67 == 6) {
                    {
                        const separator: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                        if ((separator < @as(i32, 0))) {
                            return @as(f64, @floatFromInt(-1));
                        }
                        const searched: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(arg.?.substring2(0, separator)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                        return @as(f64, @floatFromInt(Inheritance.call((searched orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "indexOf", .{ (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (separator +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) })));
                    }
                }
                if (jcase_67 == 7) {
                    return @as(f64, @floatFromInt(Inheritance.call(((Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "length", .{  })));
                }
                if (jcase_67 == 8) {
                    return self.betweenPositions(arg, true);
                }
                if (jcase_67 == 9) {
                    return (JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).orientationAlpha();
                }
                if (jcase_67 == 10) {
                    return (JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).orientationBeta();
                }
                if (jcase_67 == 11) {
                    return (JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).orientationGamma();
                }
                if (jcase_67 == 12) {
                    return jcall_N115570: { const jcall_N115570_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "saves").*); const jcall_N115570_ja = .{ true, (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).sceneTime()) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N115570 (jcall_N115570_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).elapsed(jcall_N115570_ja[0], jcall_N115570_ja[1]); };
                }
                if (jcase_67 == 13) {
                    return jcall_N115690: { const jcall_N115690_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "saves").*); const jcall_N115690_ja = .{ false, (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).sceneTime()) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N115690 (jcall_N115690_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).elapsed(jcall_N115690_ja[0], jcall_N115690_ja[1]); };
                }
                if (jcase_67 == 14) {
                    return std.math.degreesToRadians((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 15) {
                    return std.math.radiansToDegrees((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 16) {
                    return @cos((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 17) {
                    return Inheritance.callStatic(Math, "signum", .{ (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)) });
                }
                if (jcase_67 == 18) {
                    return @sin((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 19) {
                    const axes: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    return std.math.atan2((Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, axes)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (axes +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 20) {
                    return self.betweenPositions(arg, false);
                }
                if (jcase_67 == 21) {
                    {
                        _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_64)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_64));
                        const horizontal: bool = (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("X") })) orelse return Inheritance.none(JReturn_64));
                        var min: i32 = @as(i32, std.math.maxInt(i32));
                        var max: i32 = @as(i32, std.math.minInt(i32));
                        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_64))) |item| {
                            const jrcl_N116766 = JavaRc.enter(); defer JavaRc.leave(jrcl_N116766);
                            _ = JavaRc.rd(item);
                            if (!(Inheritance.jx((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).isDestroyed()) orelse return Inheritance.none(JReturn_64))) {
                                min = Inheritance.smaller(i32, min, (if (horizontal) (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_64)) else (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_64))));
                                max = Inheritance.larger(i32, max, (if (horizontal) (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getX2", .{  })) orelse return Inheritance.none(JReturn_64)) else (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getY2", .{  })) orelse return Inheritance.none(JReturn_64))));
                            }
                        }
                        if ((max < min)) {
                            return @as(f64, @floatFromInt(((if (horizontal) ((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).cameraLeft(String.literal(""))) orelse return Inheritance.none(JReturn_64)) +% @divTrunc((Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).SceneWindowWidth()) orelse return Inheritance.none(JReturn_64)), @as(i32, 2))) else ((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).cameraTop(String.literal(""))) orelse return Inheritance.none(JReturn_64)) +% @divTrunc((Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).SceneWindowHeight()) orelse return Inheritance.none(JReturn_64)), @as(i32, 2)))))));
                        }
                        return (((@as(f64, @floatFromInt(max)) + @as(f64, @floatFromInt(min)))) / @as(f64, @floatFromInt(@as(i32, 2))));
                    }
                }
                if (jcase_67 == 22) {
                    _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_64)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_64));
                    return (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) @as(f64, @floatFromInt(@as(i32, 0))) else (Inheritance.jx(Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), (if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("RoomID") })) orelse return Inheritance.none(JReturn_64))) String.literal("__DungeonGenerator.RoomID") else String.literal("__DungeonGenerator.Neighbors")) })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 23) {
                    _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_64)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_64));
                    return (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) @as(f64, @floatFromInt(@as(i32, 0))) else (Inheritance.jx(Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), JavaRc.rd(GDInstructionOperands.GRID_NEIGHBORS) })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 24) {
                    return @as(f64, @floatFromInt(Inheritance.call(self, "countInstances", .{ (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_64)), true })));
                }
                if (jcase_67 == 25) {
                    if (((((Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "contains", .{ String.literal("][") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "contains", .{ String.literal("].") })) orelse return Inheritance.none(JReturn_64))) or (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "contains", .{ String.literal(".VariableString(") })) orelse return Inheritance.none(JReturn_64))) or (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "contains", .{ String.literal("[\"") })) orelse return Inheritance.none(JReturn_64)))) {
                        return self.numericVariable((Inheritance.jx(self.scope(arg)) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(self.structurePath(arg)) orelse return Inheritance.none(JReturn_64)));
                    }
                    return Inheritance.call(self, "number", .{ arg });
                }
                if (jcase_67 == 26) {
                    return Inheritance.call(self, "numericVariable", .{ JavaRc.rd(self.game), (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_64)) });
                }
                if (jcase_67 == 27) {
                    {
                        const argument: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Object.toString(Object.of((Inheritance.jx(jcall_N118544: { const jcall_N118544_jo = JavaRc.rd(self.arguments); const jcall_N118544_ja = .{ (Inheritance.jx(GDInstructionOperands.unquote(arg)) orelse return Inheritance.none(JReturn_64)), Inheritance.box(@as(i32, 0)) }; break :jcall_N118544 Inheritance.call((jcall_N118544_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getOrDefault", jcall_N118544_ja); }) orelse return Inheritance.none(JReturn_64))))) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "trim", .{  })) orelse return Inheritance.none(JReturn_64)));
                        return (if ((Inheritance.jx(Inheritance.call((argument orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) @as(f64, 0.0) else (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava(argument, 10)) orelse return Inheritance.none(JReturn_64)));
                    }
                }
                if (jcase_67 == 28) {
                    return @as(f64, @floatFromInt((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).SceneWindowWidth()));
                }
                if (jcase_67 == 29) {
                    return @as(f64, @floatFromInt((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).SceneWindowHeight()));
                }
                if (jcase_67 == 30) {
                    const centerX: f64 = (@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).SceneWindowWidth()) orelse return Inheritance.none(JReturn_64)))) / @as(f64, 2.0));
                    const mouseLayerX: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(self.cameraLayer(arg)) orelse return Inheritance.none(JReturn_64)));
                    return ((@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).projectedOrigin(mouseLayerX, true)) orelse return Inheritance.none(JReturn_64)))) + centerX) + (((@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).MouseX()) orelse return Inheritance.none(JReturn_64)))) - centerX)) / (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).cameraZoom(mouseLayerX)) orelse return Inheritance.none(JReturn_64))));
                }
                if (jcase_67 == 31) {
                    const centerY: f64 = (@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).SceneWindowHeight()) orelse return Inheritance.none(JReturn_64)))) / @as(f64, 2.0));
                    const mouseLayerY: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(self.cameraLayer(arg)) orelse return Inheritance.none(JReturn_64)));
                    return ((@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).projectedOrigin(mouseLayerY, false)) orelse return Inheritance.none(JReturn_64)))) + centerY) + (((@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).MouseY()) orelse return Inheritance.none(JReturn_64)))) - centerY)) / (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).cameraZoom(mouseLayerY)) orelse return Inheritance.none(JReturn_64))));
                }
                if (jcase_67 == 32) {
                    const divider: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    const lhs: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, divider)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64));
                    const rhs: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (divider +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64));
                    return (if ((Inheritance.jx(Inheritance.call(String.literal("min").?, "equals", .{ function })) orelse return Inheritance.none(JReturn_64))) Inheritance.smaller(f64, lhs, rhs) else Inheritance.larger(f64, lhs, rhs));
                }
                if (jcase_67 == 33) {
                    const weight: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    const boundary: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(arg.?.substring2(0, weight)) orelse return Inheritance.none(JReturn_64)), String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    const from: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, boundary)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64));
                    return (from + ((((Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2((boundary +% @as(i32, 1)), weight)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) - from)) * (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (weight +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64))));
                }
                if (jcase_67 == 34) {
                    const last: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    const first: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(arg.?.substring2(0, last)) orelse return Inheritance.none(JReturn_64)), String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    return Inheritance.larger(f64, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2((first +% @as(i32, 1)), last)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), Inheritance.smaller(f64, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (last +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, first)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64))));
                }
                if (jcase_67 == 35) {
                    return jcall_N121010: { const jcall_N121010_jo = JavaRc.rd(self.state); const jcall_N121010_ja = .{ true, (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N121010 (jcall_N121010_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).pinchCenter(jcall_N121010_ja[0], jcall_N121010_ja[1]); };
                }
                if (jcase_67 == 36) {
                    return jcall_N121119: { const jcall_N121119_jo = JavaRc.rd(self.state); const jcall_N121119_ja = .{ false, (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N121119 (jcall_N121119_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).pinchCenter(jcall_N121119_ja[0], jcall_N121119_ja[1]); };
                }
                if (jcase_67 == 37) {
                    return @as(f64, @floatFromInt((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).startedTouches()));
                }
                if (jcase_67 == 38) {
                    return @as(f64, @floatFromInt(jcall_N121298: { const jcall_N121298_jo = JavaRc.rd(self.state); const jcall_N121298_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64))) }; break :jcall_N121298 (jcall_N121298_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).startedId(jcall_N121298_ja[0]); }));
                }
                if (jcase_67 == 39) {
                    var idExpression: ?*String = arg;
                    var touchSeparator: i32 = (Inheritance.jx(GDInstructionOperands.operator(idExpression, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    while ((touchSeparator >= @as(i32, 0))) {
                        const jrcl_N121519 = JavaRc.enter(); defer JavaRc.leave(jrcl_N121519);
                        idExpression = JavaRc.hold(jrcl_N121519 - 1, Inheritance.upcast(@TypeOf(idExpression), (Inheritance.jx(idExpression.?.substring2(0, touchSeparator)) orelse return Inheritance.none(JReturn_64))));
                        touchSeparator = (Inheritance.jx(GDInstructionOperands.operator(idExpression, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    }
                    const touchId: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ idExpression })) orelse return Inheritance.none(JReturn_64)));
                    return @as(f64, @floatFromInt(jcall_N121755: { const jcall_N121755_jo = JavaRc.rd(self.state); const jcall_N121755_ja = .{ touchId, (Inheritance.jx(Inheritance.call(String.literal("TouchX").?, "equals", .{ function })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N121755 (jcall_N121755_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).touchCoordinate(jcall_N121755_ja[0], jcall_N121755_ja[1]); }));
                }
                if (jcase_67 == 40) {
                    { // try
                        jtry_70: {
                        return (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava((Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse break :jtry_70), 10)) orelse break :jtry_70);
                        }
                        if (Inheritance.thrown()) {
                        if (Inheritance.caught(NumberFormatException)) |_| {
                        return @as(f64, @floatFromInt(@as(i32, 0)));
                        }
                        }
                        if (Inheritance.thrown()) return Inheritance.none(JReturn_64);
                        unreachable;
                    }
                }
                if (jcase_67 == 41) {
                    return @sqrt((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 42) {
                    const moduloComma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    const divisor: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (moduloComma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64));
                    return (if ((divisor == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 0))) else Inheritance.floatRemainder(f64, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, moduloComma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), divisor));
                }
                if (jcase_67 == 43) {
                    const powerComma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    return std.math.pow(f64, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, powerComma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (powerComma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 44) {
                    return @floor((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 45) {
                    const pixelComma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    const px: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, pixelComma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                    const py: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (pixelComma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                    return @as(f64, @floatFromInt(Inheritance.call((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "channel", .{ function, px, py })));
                }
                if (jcase_67 == 46) {
                    const roundSeparator: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    const precision: f64 = std.math.pow(f64, @as(f64, @floatFromInt(@as(i32, 10))), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (roundSeparator +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                    return (@floor((((Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, roundSeparator)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) * precision) + @as(f64, 0.5))) / precision);
                }
                if (jcase_67 == 47) {
                    return @floor(((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)) + @as(f64, 0.5)));
                }
                if (jcase_67 == 48) {
                    return @ceil((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 49) {
                    return self.groupCenter(arg, (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("X") })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 50) {
                    return GDInstructionOperands.cardNumber((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "lastIndexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_64)) +% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "replace", .{ String.literal("this.gdUtil."), String.literal("") })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 51) {
                    return @as(f64, @floatFromInt((GDInstructionOperands.RANKS_PER_SUIT *% GDInstructionOperands.SUITS)));
                }
                if (jcase_67 == 52) {
                    {
                        const edgeSeparator: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                        if ((edgeSeparator < @as(i32, 0))) {
                            return @as(f64, @floatFromInt(@as(i32, 0)));
                        }
                        _ = (Inheritance.jx(self.rectangleObjects((Inheritance.jx(Inheritance.call(((Inheritance.jx(arg.?.substring2(0, edgeSeparator)) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "trim", .{  })) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64));
                        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) {
                            return @as(f64, @floatFromInt(@as(i32, 0)));
                        }
                        const center: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_64)));
                        _ = (Inheritance.jx(self.rectangleObjects((Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (edgeSeparator +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "trim", .{  })) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64));
                        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) {
                            return @as(f64, @floatFromInt(@as(i32, 0)));
                        }
                        return GDInstructionOperands.distanceToClosestEdge(center, (Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_64)));
                    }
                }
                if (jcase_67 == 53) {
                    return @as(f64, @floatFromInt((GDInstructionOperands.RANKS_PER_SUIT -% @as(i32, 1))));
                }
                if (jcase_67 == 54) {
                    return jcall_N124849: { const jcall_N124849_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "curves").*); const jcall_N124849_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("X") })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N124849 (jcall_N124849_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).endpoint(jcall_N124849_ja[0], jcall_N124849_ja[1]); };
                }
                if (jcase_67 == 55) {
                    {
                        const splitAt: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                        if ((splitAt < @as(i32, 0))) {
                            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Expected angle and distance") })) orelse return Inheritance.none(JReturn_64))); return Inheritance.none(JReturn_64); }
                        }
                        const radians: f64 = std.math.degreesToRadians((Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, splitAt)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                        const distance: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (splitAt +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64));
                        return (distance * ((if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("X") })) orelse return Inheritance.none(JReturn_64))) @cos(radians) else @sin(radians))));
                    }
                }
                if (jcase_67 == 56) {
                    return GDInstructionOperands.parseChoice((Inheritance.jx(self.choose(arg)) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 57) {
                    const stepSeparator: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    const limitSeparator: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(arg.?.substring2(0, stepSeparator)) orelse return Inheritance.none(JReturn_64)), String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    return @as(f64, @floatFromInt(jcall_N125785: { const jcall_N125785_jo = JavaRc.rd(self.util); const jcall_N125785_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, limitSeparator)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64))), Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2((limitSeparator +% @as(i32, 1)), stepSeparator)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64))), Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (stepSeparator +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64))) }; break :jcall_N125785 Inheritance.call((jcall_N125785_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "RandomWithStep", jcall_N125785_ja); }));
                }
                if (jcase_67 == 58) {
                    return @as(f64, @floatFromInt(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "noise").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "seed", .{  })));
                }
                if (jcase_67 == 59) {
                    {
                        const noiseSeparator: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                        return jcall_N126252: { const jcall_N126252_jo = JavaRc.rd(self.state); const jcall_N126252_ja = .{ String.literal(""), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, noiseSeparator)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (noiseSeparator +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N126252 (jcall_N126252_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).noise2d(jcall_N126252_ja[0], jcall_N126252_ja[1], jcall_N126252_ja[2]); };
                    }
                }
                if (jcase_67 == 60) {
                    {
                        const noiseSecondComma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                        const noiseFirstComma: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(arg.?.substring2(0, noiseSecondComma)) orelse return Inheritance.none(JReturn_64)), String.literal(","))) orelse return Inheritance.none(JReturn_64));
                        const generator: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(arg.?.substring2(0, noiseFirstComma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                        return jcall_N126745: { const jcall_N126745_jo = JavaRc.rd(self.state); const jcall_N126745_ja = .{ generator, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2((noiseFirstComma +% @as(i32, 1)), noiseSecondComma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (noiseSecondComma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N126745 (jcall_N126745_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).noise2d(jcall_N126745_ja[0], jcall_N126745_ja[1], jcall_N126745_ja[2]); };
                    }
                }
                if (jcase_67 == 61) {
                    {
                        const numbers: []f64 = array_N127001: { const array_N127001_array = Inheritance.allocateArray(f64, @intCast(5)) catch unreachable; @memset(array_N127001_array, 0.0); break :array_N127001 array_N127001_array; }; defer Inheritance.freeArray(numbers);
                        var end: i32 = (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "length", .{  })) orelse return Inheritance.none(JReturn_64));
                        {
                            var index: i32 = 4;
                            while ((index >= @as(i32, 0))) : (index -%= 1) {
                            const jrcl_N127088 = JavaRc.enter(); defer JavaRc.leave(jrcl_N127088);
                            const start: i32 = (Inheritance.jx(GDInstructionOperands.operator((Inheritance.jx(arg.?.substring2(0, end)) orelse return Inheritance.none(JReturn_64)), String.literal(","))) orelse return Inheritance.none(JReturn_64));
                            _ = value_N127205: { const value_N127205_ja = numbers; const value_N127205_ji = index; const value_N127205_jv = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2((start +% @as(i32, 1)), end)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)); (Inheritance.at(value_N127205_ja, value_N127205_ji) orelse return Inheritance.none(JReturn_64)).* = value_N127205_jv; break :value_N127205 {}; };
                            end = start;
                            }
                        }
                        if (((Inheritance.at(numbers, 2) orelse return Inheritance.none(JReturn_64)).* == (Inheritance.at(numbers, 1) orelse return Inheritance.none(JReturn_64)).*)) {
                            return (Inheritance.at(numbers, 3) orelse return Inheritance.none(JReturn_64)).*;
                        }
                        return ((Inheritance.at(numbers, 3) orelse return Inheritance.none(JReturn_64)).* + (((((Inheritance.at(numbers, 0) orelse return Inheritance.none(JReturn_64)).* - (Inheritance.at(numbers, 1) orelse return Inheritance.none(JReturn_64)).*)) * (((Inheritance.at(numbers, 4) orelse return Inheritance.none(JReturn_64)).* - (Inheritance.at(numbers, 3) orelse return Inheritance.none(JReturn_64)).*))) / (((Inheritance.at(numbers, 2) orelse return Inheritance.none(JReturn_64)).* - (Inheritance.at(numbers, 1) orelse return Inheritance.none(JReturn_64)).*))));
                    }
                }
                if (jcase_67 == 62) {
                    return @as(f64, @floatCast(jcall_N127765: { const jcall_N127765_jo = JavaRc.rd(self.util); const jcall_N127765_ja = .{ (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N127765 (jcall_N127765_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).RandomFloat(jcall_N127765_ja[0]); }));
                }
                if (jcase_67 == 63) {
                    const floatComma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    return @as(f64, @floatCast(jcall_N127928: { const jcall_N127928_jo = JavaRc.rd(self.util); const jcall_N127928_ja = .{ (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, floatComma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (floatComma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N127928 Inheritance.call((jcall_N127928_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "RandomFloatInRange", jcall_N127928_ja); }));
                }
                if (jcase_67 == 64) {
                    const comma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    return @as(f64, @floatFromInt(jcall_N128188: { const jcall_N128188_jo = JavaRc.rd(self.util); const jcall_N128188_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, comma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64))), Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (comma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64))) }; break :jcall_N128188 (jcall_N128188_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).RandomInRange(jcall_N128188_ja[0], jcall_N128188_ja[1]); }));
                }
                if (jcase_67 == 65) {
                    return @as(f64, @floatFromInt(jcall_N128397: { const jcall_N128397_jo = JavaRc.rd(self.util); const jcall_N128397_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64))) }; break :jcall_N128397 Inheritance.call((jcall_N128397_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "Random", jcall_N128397_ja); }));
                }
                if (jcase_67 == 66) {
                    return @as(f64, @floatFromInt((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "dialogue").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).optionCount()));
                }
                if (jcase_67 == 67) {
                    const angleSeparator: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    return Inheritance.callStatic(Math, "IEEEremainder", .{ ((Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, angleSeparator)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) - (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (angleSeparator +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64))), 360.0 });
                }
                if (jcase_67 == 68) {
                    return @exp((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 69) {
                    return Inheritance.abs((Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)));
                }
                if (jcase_67 == 70) {
                    _ = (Inheritance.jx(jcall_N129037: { const jcall_N129037_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "relativePointer").*); const jcall_N129037_ja = .{ (Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).MouseX()) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).MouseY()) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N129037 (jcall_N129037_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).hover(jcall_N129037_ja[0], jcall_N129037_ja[1]); }) orelse return Inheritance.none(JReturn_64));
                    return (if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("MovementX") })) orelse return Inheritance.none(JReturn_64))) Inheritance.fieldPointer((Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "relativePointer").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "dx").* else Inheritance.fieldPointer((Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "relativePointer").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "dy").*);
                }
                if (jcase_67 == 71) {
                    return Inheritance.fieldPointer((Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "relativePointer").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "touchSpeed").*;
                }
                if (jcase_67 == 72) {
                    return @as(f64, @floatFromInt(jcall_N129400: { const jcall_N129400_jo = JavaRc.rd(self.state); const jcall_N129400_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64))), (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("TouchX") })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N129400 (jcall_N129400_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).touchCoordinate(jcall_N129400_ja[0], jcall_N129400_ja[1]); }));
                }
                if (jcase_67 == 73) {
                    const axis: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)));
                    if ((Inheritance.jx(Inheritance.call(String.literal("X").?, "equals", .{ axis })) orelse return Inheritance.none(JReturn_64))) {
                        return (-Inheritance.callStatic(Math, "IEEEremainder", .{ Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "cameraPitch").*, @as(f64, @floatFromInt(@as(i32, 360))) }));
                    }
                    if ((Inheritance.jx(Inheritance.call(String.literal("Y").?, "equals", .{ axis })) orelse return Inheritance.none(JReturn_64))) {
                        return Inheritance.callStatic(Math, "IEEEremainder", .{ Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "cameraYaw").*, @as(f64, @floatFromInt(@as(i32, 360))) });
                    }
                    { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(UnsupportedOperationException, "create1", .{ String.plus(String.literal("Camera axis "), axis) })) orelse return Inheritance.none(JReturn_64))); return Inheritance.none(JReturn_64); }
                }
                if (jcase_67 == 74) {
                    return jcall_N129875: { const jcall_N129875_jo = JavaRc.rd(self.state); const jcall_N129875_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N129875 (jcall_N129875_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).timerSeconds(jcall_N129875_ja[0]); };
                }
                if (jcase_67 == 75) {
                    return Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "intersectionX").*;
                }
                if (jcase_67 == 76) {
                    return Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "intersectionY").*;
                }
                if (jcase_67 == 77) {
                    return ((Inheritance.jx(Hsl.create1((Inheritance.jx(GDInstruction.tintColor((Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)).hue * @as(f64, @floatFromInt(@as(i32, 360))));
                }
                if (jcase_67 == 78) {
                    return ((Inheritance.jx(Hsl.create1((Inheritance.jx(GDInstruction.tintColor((Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)).saturation * @as(f64, @floatFromInt(@as(i32, 100))));
                }
                if (jcase_67 == 79) {
                    return ((Inheritance.jx(Hsl.create1((Inheritance.jx(GDInstruction.tintColor((Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)).lightness * @as(f64, @floatFromInt(@as(i32, 100))));
                }
                if (jcase_67 == 80) {
                    _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "trim", .{  })) orelse return Inheritance.none(JReturn_64)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_64));
                    if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) {
                        return @as(f64, @floatFromInt(@as(i32, 0)));
                    }
                    return Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), JavaRc.rd(Inheritance.Declaring(GDLinkedGrid, "DISTANCE").DISTANCE) });
                }
                if (jcase_67 == 81) {
                    return (JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).frameRate();
                }
                if (jcase_67 == 82) {
                    return (JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).TimeDelta();
                }
                if (jcase_67 == 83) {
                    {
                        const volumeChannel: ?*Channel = Inheritance.upcast(?*Channel, (Inheritance.jx(jcall_N130931: { const jcall_N130931_jo = ((if ((Inheritance.jx(Inheritance.call(String.literal("SoundChannelVolume").?, "equals", .{ function })) orelse return Inheritance.none(JReturn_64))) JavaRc.rd(Inheritance.fieldPointer((self.game orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "soundChannels").*) else JavaRc.rd(Inheritance.fieldPointer((self.game orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "musicChannels").*))); const jcall_N130931_ja = .{ Inheritance.box(@as(i32, Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64))))) }; break :jcall_N130931 Inheritance.call((jcall_N130931_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", jcall_N130931_ja); }) orelse return Inheritance.none(JReturn_64)));
                        return (if (Object.isNull(volumeChannel)) @as(f64, @floatFromInt(@as(i32, 0))) else (@as(f64, @floatFromInt(Inheritance.fieldPointer((volumeChannel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "volume").*)) + Inheritance.fieldPointer((volumeChannel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "volumeFraction").*));
                    }
                }
                if (jcase_67 == 84) {
                    const music: ?*Channel = Inheritance.upcast(?*Channel, (Inheritance.jx(jcall_N131238: { const jcall_N131238_jo = JavaRc.rd(Inheritance.fieldPointer((self.game orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "musicChannels").*); const jcall_N131238_ja = .{ Inheritance.box(@as(i32, Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64))))) }; break :jcall_N131238 Inheritance.call((jcall_N131238_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", jcall_N131238_ja); }) orelse return Inheritance.none(JReturn_64)));
                    return (if (Object.isNull(music)) @as(f64, @floatFromInt(@as(i32, 0))) else (@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((music orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "player").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).getMediaTime()) orelse return Inheritance.none(JReturn_64)))) / @as(f64, 1000000.0)));
                }
                if (jcase_67 == 85) {
                    return (@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).sceneTime()) orelse return Inheritance.none(JReturn_64)))) * @as(f64, 0.001));
                }
                if (jcase_67 == 86) {
                    return Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "timeScale").*;
                }
                if (jcase_67 == 87) {
                    return (Inheritance.unboxed(f64, jcall_N131573: { const jcall_N131573_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "layerTimeScale").*); const jcall_N131573_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)), Inheritance.box(@as(f64, 1.0)) }; break :jcall_N131573 Inheritance.call((jcall_N131573_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getOrDefault", jcall_N131573_ja); }) orelse return Inheritance.none(JReturn_64));
                }
                if (jcase_67 == 88) {
                    return @as(f64, @floatFromInt(jcall_N131678: { const jcall_N131678_jo = JavaRc.rd(self.util); const jcall_N131678_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N131678 (jcall_N131678_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).Time(jcall_N131678_ja[0]); }));
                }
                if (jcase_67 == 89) {
                    return jcall_N131767: { const jcall_N131767_jo = JavaRc.rd(self.state); const jcall_N131767_ja = .{ (Inheritance.jx(self.cameraLayer(arg)) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N131767 (jcall_N131767_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).cameraZoom(jcall_N131767_ja[0]); };
                }
                if (jcase_67 == 90) {
                    return (@as(f64, @floatFromInt((Inheritance.jx(jcall_N131879: { const jcall_N131879_jo = JavaRc.rd(self.state); const jcall_N131879_ja = .{ (Inheritance.jx(self.cameraLayer(arg)) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N131879 (jcall_N131879_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).cameraLeft(jcall_N131879_ja[0]); }) orelse return Inheritance.none(JReturn_64)))) + (@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).SceneWindowWidth()) orelse return Inheritance.none(JReturn_64)))) / @as(f64, 2.0)));
                }
                if (jcase_67 == 91) {
                    return (@as(f64, @floatFromInt((Inheritance.jx(jcall_N132037: { const jcall_N132037_jo = JavaRc.rd(self.state); const jcall_N132037_ja = .{ (Inheritance.jx(self.cameraLayer(arg)) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N132037 (jcall_N132037_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).cameraTop(jcall_N132037_ja[0]); }) orelse return Inheritance.none(JReturn_64)))) + (@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).SceneWindowHeight()) orelse return Inheritance.none(JReturn_64)))) / @as(f64, 2.0)));
                }
                if (jcase_67 == 92) {
                    return (Inheritance.unboxed(f64, jcall_N132204: { const jcall_N132204_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "cameraAngles").*); const jcall_N132204_ja = .{ (Inheritance.jx(self.cameraLayer(arg)) orelse return Inheritance.none(JReturn_64)), Inheritance.box(@as(f64, 0.0)) }; break :jcall_N132204 Inheritance.call((jcall_N132204_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getOrDefault", jcall_N132204_ja); }) orelse return Inheritance.none(JReturn_64));
                }
                if (jcase_67 == 93) {
                    return @as(f64, @floatFromInt(jcall_N132312: { const jcall_N132312_jo = JavaRc.rd(self.state); const jcall_N132312_ja = .{ (Inheritance.jx(self.cameraLayer(arg)) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N132312 (jcall_N132312_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).cameraLeft(jcall_N132312_ja[0]); }));
                }
                if (jcase_67 == 94) {
                    return @as(f64, @floatFromInt(jcall_N132404: { const jcall_N132404_jo = JavaRc.rd(self.state); const jcall_N132404_ja = .{ (Inheritance.jx(self.cameraLayer(arg)) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N132404 (jcall_N132404_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).cameraTop(jcall_N132404_ja[0]); }));
                }
                if (jcase_67 == 95) {
                    return @as(f64, @floatFromInt(((Inheritance.jx(jcall_N132503: { const jcall_N132503_jo = JavaRc.rd(self.state); const jcall_N132503_ja = .{ (Inheritance.jx(self.cameraLayer(arg)) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N132503 (jcall_N132503_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).cameraLeft(jcall_N132503_ja[0]); }) orelse return Inheritance.none(JReturn_64)) +% (Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).SceneWindowWidth()) orelse return Inheritance.none(JReturn_64)))));
                }
                if (jcase_67 == 96) {
                    return @as(f64, @floatFromInt(((Inheritance.jx(jcall_N132632: { const jcall_N132632_jo = JavaRc.rd(self.state); const jcall_N132632_ja = .{ (Inheritance.jx(self.cameraLayer(arg)) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N132632 (jcall_N132632_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).cameraTop(jcall_N132632_ja[0]); }) orelse return Inheritance.none(JReturn_64)) +% (Inheritance.jx((JavaRc.rd(self.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).SceneWindowHeight()) orelse return Inheritance.none(JReturn_64)))));
                }
                if (jcase_67 == 97) {
                    const splitAt: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    if ((splitAt < @as(i32, 0))) {
                        return @as(f64, @floatFromInt(-1));
                    }
                    const sourceName: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.path((Inheritance.jx(Inheritance.call(((Inheritance.jx(arg.?.substring2(0, splitAt)) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "trim", .{  })) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)));
                    const items: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(jcall_N133027: { const jcall_N133027_jo = JavaRc.rd(self.variables); const jcall_N133027_ja = .{ (Inheritance.jx(self.scope(sourceName)) orelse return Inheritance.none(JReturn_64)), sourceName }; break :jcall_N133027 (jcall_N133027_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).get(jcall_N133027_ja[0], jcall_N133027_ja[1]); }) orelse return Inheritance.none(JReturn_64)));
                    if (!(Inheritance.jx(Object.isArrayObject(Object.of(items))) orelse return Inheritance.none(JReturn_64))) {
                        return @as(f64, @floatFromInt(-1));
                    }
                    const sought: f64 = (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (splitAt +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64));
                    {
                        var at: i32 = 0;
                        while ((at < (Inheritance.jx(Inheritance.callStatic(Array, "getLength", .{ items })) orelse return Inheritance.none(JReturn_64)))) : (at +%= 1) {
                        const jrcl_N133292 = JavaRc.enter(); defer JavaRc.leave(jrcl_N133292);
                        const item: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.callStatic(Array, "get", .{ items, at })) orelse return Inheritance.none(JReturn_64)));
                        if ((Object.instanceOf(Object.of(item), Number) and ((Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, item)) orelse return Inheritance.none(JReturn_64))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "doubleValue", .{  })) orelse return Inheritance.none(JReturn_64)) == sought))) {
                            return @as(f64, @floatFromInt(at));
                        }
                        }
                    }
                    return @as(f64, @floatFromInt(-1));
                }
                if (jcase_67 == 98) {
                    const separator: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                    if ((separator < @as(i32, 0))) {
                        return @as(f64, @floatFromInt(@as(i32, 0)));
                    }
                    const inventoryName: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(arg.?.substring2(0, separator)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                    const itemName: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(self, "text", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (separator +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                    if ((Inheritance.jx(Inheritance.call((itemName orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) {
                        return @as(f64, @floatFromInt(@as(i32, 0)));
                    }
                    return Inheritance.call(self, "numericVariable", .{ JavaRc.rd(self.scene), String.plus(String.plus(String.plus(String.plus(String.literal("Inventories."), inventoryName), String.literal(".")), itemName), ((if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("ItemCapacity") })) orelse return Inheritance.none(JReturn_64))) String.literal(".Capacity") else String.literal(".Count")))) });
                }
                if (jcase_67 == 99) {
                    return @as(f64, @floatFromInt(Inheritance.call(self, "countInstances", .{ (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_64)), false })));
                }
                if (jcase_67 == 100) {
                    return @as(f64, @floatFromInt(Inheritance.call(self, "countInstances", .{ (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_64)), true })));
                }
                if (jcase_67 == 101) {
                    return @as(f64, @floatFromInt(jcall_N134413: { const jcall_N134413_jo = JavaRc.rd(self.variables); const jcall_N134413_ja = .{ (Inheritance.jx(self.scope(arg)) orelse return Inheritance.none(JReturn_64)), (if ((Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "contains", .{ String.literal("][") })) orelse return Inheritance.none(JReturn_64))) (Inheritance.jx(self.structurePath(arg)) orelse return Inheritance.none(JReturn_64)) else (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_64))) }; break :jcall_N134413 Inheritance.call((jcall_N134413_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "count", jcall_N134413_ja); }));
                }
                if (jcase_67 == 102) {
                    return @as(f64, @floatFromInt(jcall_N134609: { const jcall_N134609_jo = JavaRc.rd(self.variables); const jcall_N134609_ja = .{ JavaRc.rd(self.game), (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N134609 Inheritance.call((jcall_N134609_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "count", jcall_N134609_ja); }));
                }
                if (jcase_67 == 103) {
                    const dot: i32 = (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_64));
                    if ((dot > @as(i32, 0))) {
                        const name: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(function.?.substring2(0, dot)) orelse return Inheritance.none(JReturn_64)));
                        const method: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (dot +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)));
                        var layer: ?*GDGameLayer = null;
                        if (((self.selected < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "size", .{  })) orelse return Inheritance.none(JReturn_64))) and (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", .{ self.selected })) orelse return Inheritance.none(JReturn_64))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "name").*) })) orelse return Inheritance.none(JReturn_64)))) {
                            layer = Inheritance.upcast(@TypeOf(layer), Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", .{ self.selected })) orelse return Inheritance.none(JReturn_64))));
                        } else {
                            _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ name, JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_64));
                            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) {
                                return @as(f64, @floatFromInt(@as(i32, 0)));
                            }
                            layer = Inheritance.upcast(@TypeOf(layer), (Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_64)));
                        }
                        const behaviorSeparator: i32 = (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "indexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_64));
                        if (!Object.same(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "dialogueBox").*), JavaRc.rd((jclinit_N135480: { if (Inheritance.initialize(GDDialogueBox)) return Inheritance.none(JReturn_64); break :jclinit_N135480 Inheritance.Declaring(GDDialogueBox, "EMPTY").EMPTY; })))) {
                            if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("LineCount") })) orelse return Inheritance.none(JReturn_64))) {
                                return @as(f64, @floatFromInt((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "dialogueBox").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).lineCount()));
                            }
                            if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("CurrentLineIndex") })) orelse return Inheritance.none(JReturn_64))) {
                                return @as(f64, @floatFromInt((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "dialogueBox").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).lineIndex()));
                            }
                        }
                        if ((!Object.same(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "weaponHud").*), JavaRc.rd((jclinit_N135714: { if (Inheritance.initialize(GDWeaponHud)) return Inheritance.none(JReturn_64); break :jclinit_N135714 Inheritance.Declaring(GDWeaponHud, "EMPTY").EMPTY; }))) and (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ActiveSlot") })) orelse return Inheritance.none(JReturn_64)))) {
                            return @as(f64, @floatFromInt(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "weaponHud").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "selected", .{  })));
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("FireBullet::") })) orelse return Inheritance.none(JReturn_64))) {
                            const stat: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.term((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("FireBullet::").?, "length", .{  })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)));
                            if ((Inheritance.jx(Inheritance.call((stat orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ReloadTimeLeft") })) orelse return Inheritance.none(JReturn_64))) {
                                return Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), ((Inheritance.jx(Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), String.literal("__behavior.FireBullet.ReloadDuration") })) orelse return Inheritance.none(JReturn_64)) - (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).readObjectTimer(layer, String.literal("__FireBullet.ReloadingTimer"))) orelse return Inheritance.none(JReturn_64))));
                            }
                            if (((((Inheritance.jx(Inheritance.call((stat orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ShotsPerReload") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((stat orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ShotsBeforeNextReload") })) orelse return Inheritance.none(JReturn_64))) or (Inheritance.jx(Inheritance.call((stat orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("AmmoQuantity") })) orelse return Inheritance.none(JReturn_64))) or (Inheritance.jx(Inheritance.call((stat orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ReloadDuration") })) orelse return Inheritance.none(JReturn_64)))) {
                                return Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), String.plus(String.literal("__behavior.FireBullet."), stat) });
                            }
                        }
                        if (!Object.same(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "upgradePicker").*), JavaRc.rd((jclinit_N136399: { if (Inheritance.initialize(GDUpgradePicker)) return Inheritance.none(JReturn_64); break :jclinit_N136399 Inheritance.Declaring(GDUpgradePicker, "EMPTY").EMPTY; })))) {
                            if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("RerollCount") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("this.gdUtil.RerollCount") })) orelse return Inheritance.none(JReturn_64)))) {
                                return @as(f64, @floatFromInt(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "upgradePicker").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "rerolls").*));
                            }
                            if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("CardCount") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("this.gdUtil.CardCount") })) orelse return Inheritance.none(JReturn_64)))) {
                                return @as(f64, @floatFromInt((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "upgradePicker").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).count()));
                            }
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("PlayingCard::") })) orelse return Inheritance.none(JReturn_64))) {
                            return Inheritance.call(self, "behaviorValue", .{ layer, function, arg });
                        }
                        if ((((behaviorSeparator > @as(i32, 0)) and (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("Id") })) orelse return Inheritance.none(JReturn_64))) and (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64)))) {
                            const behavior: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(method.?.substring2(0, (behaviorSeparator +% @as(i32, 2)))) orelse return Inheritance.none(JReturn_64)));
                            const property_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.term((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (behaviorSeparator +% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)));
                            return Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), String.plus(behavior, property_) });
                        }
                        if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("TweenBehavior::Progress") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("TweenBehavior::this.gdUtil.Progress") })) orelse return Inheritance.none(JReturn_64)))) {
                            return jcall_N137224: { const jcall_N137224_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "tweens").*); const jcall_N137224_ja = .{ layer, (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).sceneTime()) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N137224 (jcall_N137224_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).progress(jcall_N137224_ja[0], jcall_N137224_ja[1], jcall_N137224_ja[2]); };
                        }
                        if ((((Inheritance.jx(Inheritance.call(String.literal("JoystickAngle").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call(String.literal("JoystickForce").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64))) or (Inheritance.jx(Inheritance.call(String.literal("StickAngle").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)))) {
                            return jcall_N137464: { const jcall_N137464_jo = JavaRc.rd(self.state); const jcall_N137464_ja = .{ layer, !(Inheritance.jx(Inheritance.call(String.literal("JoystickForce").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N137464 (jcall_N137464_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).joystick(jcall_N137464_ja[0], jcall_N137464_ja[1]); };
                        }
                        if (((Inheritance.jx(Inheritance.call(String.literal("StickForce").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)) and Object.instanceOf(Object.of(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*)), SoftJoystickInterface))) {
                            return (JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).joystick(layer, false);
                        }
                        if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("PlatformerObject::MaxSpeed") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("PlatformerObject::this.gdUtil.MaxSpeed") })) orelse return Inheritance.none(JReturn_64)))) {
                            return (JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "platforms").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).maximumSpeed(layer);
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("PlatformerObject::") })) orelse return Inheritance.none(JReturn_64))) {
                            const setting: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (behaviorSeparator +% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "replace", .{ String.literal("this.gdUtil."), String.literal("") })) orelse return Inheritance.none(JReturn_64)));
                            {
                                const jselector_73 = setting;
                                const jcase_73: usize = if (Object.equals(Object.of(jselector_73), String.literal("Gravity"))) 0 else if (Object.equals(Object.of(jselector_73), String.literal("MaxFallingSpeed"))) 1 else if (Object.equals(Object.of(jselector_73), String.literal("JumpSustainTime"))) 2 else if (Object.equals(Object.of(jselector_73), String.literal("JumpSpeed"))) 3 else 4;
                                if (jcase_73 == 0) {
                                    return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "platforms").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gravity", .{ layer });
                                }
                                if (jcase_73 == 1) {
                                    return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "platforms").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "maxFall", .{ layer });
                                }
                                if (jcase_73 == 2) {
                                    return (JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "platforms").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).sustain(layer);
                                }
                                if (jcase_73 == 3) {
                                    return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "platforms").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "jumpSpeed", .{ layer });
                                }
                            }
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("PlatformerEvaluator::") })) orelse return Inheritance.none(JReturn_64))) {
                            const measurement: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (behaviorSeparator +% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "replace", .{ String.literal("this.gdUtil."), String.literal("") })) orelse return Inheritance.none(JReturn_64)));
                            const jumpSeparator: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                            if (((Inheritance.jx(Inheritance.call((measurement orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("JumpPeakY") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((measurement orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("JumpPeakTime") })) orelse return Inheritance.none(JReturn_64)))) {
                                return jcall_N138608: { const jcall_N138608_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "platforms").*); const jcall_N138608_ja = .{ layer, measurement, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N138608 (jcall_N138608_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).evaluateJump(jcall_N138608_ja[0], jcall_N138608_ja[1], jcall_N138608_ja[2], jcall_N138608_ja[3]); };
                            }
                            if (((jumpSeparator >= @as(i32, 0)) and ((((Inheritance.jx(Inheritance.call((measurement orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("JumpY") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((measurement orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("JumpUpTime") })) orelse return Inheritance.none(JReturn_64))) or (Inheritance.jx(Inheritance.call((measurement orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("JumpDownTime") })) orelse return Inheritance.none(JReturn_64)))))) {
                                return jcall_N138870: { const jcall_N138870_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "platforms").*); const jcall_N138870_ja = .{ layer, measurement, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, jumpSeparator)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (jumpSeparator +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N138870 (jcall_N138870_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).evaluateJump(jcall_N138870_ja[0], jcall_N138870_ja[1], jcall_N138870_ja[2], jcall_N138870_ja[3]); };
                            }
                        }
                        if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("::CurrentSpeed") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("::this.gdUtil.CurrentSpeed") })) orelse return Inheritance.none(JReturn_64)))) {
                            return (JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "platforms").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).horizontalSpeed(layer);
                        }
                        if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("Physics2::") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("Physics2Behavior::") })) orelse return Inheritance.none(JReturn_64)))) {
                            const property_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "indexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_64)) +% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "replace", .{ String.literal("this.gdUtil."), String.literal("") })) orelse return Inheritance.none(JReturn_64)));
                            if ((Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("TimeScale") })) orelse return Inheritance.none(JReturn_64))) {
                                return ((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).timeScale();
                            }
                            if (((Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "contains", .{ String.literal("Joint") })) orelse return Inheritance.none(JReturn_64)) and !(Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("JointReactionForce") })) orelse return Inheritance.none(JReturn_64)))) {
                                return jcall_N139604: { const jcall_N139604_jo = (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)); const jcall_N139604_ja = .{ property_, Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64))) }; break :jcall_N139604 (jcall_N139604_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).jointValue(jcall_N139604_ja[0], jcall_N139604_ja[1]); };
                            }
                            if ((Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("Mass") })) orelse return Inheritance.none(JReturn_64))) {
                                return ((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).mass(layer);
                            }
                            if ((Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("MassCenterX") })) orelse return Inheritance.none(JReturn_64))) {
                                return ((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).massCenter(layer, true);
                            }
                            if ((Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("MassCenterY") })) orelse return Inheritance.none(JReturn_64))) {
                                return ((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).massCenter(layer, false);
                            }
                            if ((Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("LinearVelocityAngle") })) orelse return Inheritance.none(JReturn_64))) {
                                if (!(Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).ready()) orelse return Inheritance.none(JReturn_64))) {
                                    return @as(f64, @floatFromInt(@as(i32, 0)));
                                }
                                return std.math.radiansToDegrees(std.math.atan2((Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).velocity(layer, false)) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).velocity(layer, true)) orelse return Inheritance.none(JReturn_64))));
                            }
                            if (((Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("LinearVelocity") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("LinearVelocityLength") })) orelse return Inheritance.none(JReturn_64)))) {
                                if (!(Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).ready()) orelse return Inheritance.none(JReturn_64))) {
                                    return @as(f64, @floatFromInt(@as(i32, 0)));
                                }
                                return Inheritance.callStatic(Math, "hypot", .{ (Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).velocity(layer, true)) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).velocity(layer, false)) orelse return Inheritance.none(JReturn_64)) });
                            }
                            if (((Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("LinearVelocityX") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("LinearVelocityY") })) orelse return Inheritance.none(JReturn_64)))) {
                                if ((Inheritance.jx(((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).ready()) orelse return Inheritance.none(JReturn_64))) {
                                    return jcall_N140796: { const jcall_N140796_jo = (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)); const jcall_N140796_ja = .{ layer, (Inheritance.jx(Inheritance.call((property_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("X") })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N140796 (jcall_N140796_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).velocity(jcall_N140796_ja[0], jcall_N140796_ja[1]); };
                                }
                            }
                        }
                        if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("::JointReactionForce") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("::this.gdUtil.JointReactionForce") })) orelse return Inheritance.none(JReturn_64)))) {
                            return jcall_N140978: { const jcall_N140978_jo = (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)); const jcall_N140978_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ arg })) orelse return Inheritance.none(JReturn_64))) }; break :jcall_N140978 (jcall_N140978_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).reactionForce(jcall_N140978_ja[0]); };
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("RectangleMovement::") })) orelse return Inheritance.none(JReturn_64))) {
                            return jcall_N141116: { const jcall_N141116_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "rectanglePath").*); const jcall_N141116_ja = .{ (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "lastIndexOf", .{ @as(u16, ':') })) orelse return Inheritance.none(JReturn_64)) +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "replace", .{ String.literal("this.gdUtil."), String.literal("") })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N141116 (jcall_N141116_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).value(jcall_N141116_ja[0]); };
                        }
                        if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("SpeedPathMovement::") })) orelse return Inheritance.none(JReturn_64)) and (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("MovementAngle") })) orelse return Inheritance.none(JReturn_64)))) {
                            return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "curves").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "angle", .{ layer });
                        }
                        if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("SpeedPathMovement::") })) orelse return Inheritance.none(JReturn_64)) and (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("Speed") })) orelse return Inheritance.none(JReturn_64)))) {
                            return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "curves").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "speed", .{ layer });
                        }
                        if (((Inheritance.jx(Inheritance.call(String.literal("TopDownMovement::Angle").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call(String.literal("TopDownMovement::this.gdUtil.Angle").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)))) {
                            return (JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "topDown").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).angle(layer);
                        }
                        if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("Territory::Completion") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("Territory::this.gdUtil.Completion") })) orelse return Inheritance.none(JReturn_64)))) {
                            return @as(f64, @floatFromInt((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "field").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).completion()));
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("MarchingSquaresBehavior::") })) orelse return Inheritance.none(JReturn_64))) {
                            const fieldMethod: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.term((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "indexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_64)) +% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)));
                            if ((Inheritance.jx(Inheritance.call(String.literal("CellWidth").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64))) {
                                return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "field").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "cellWidth", .{  });
                            }
                            if ((Inheritance.jx(Inheritance.call(String.literal("CellHeight").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64))) {
                                return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "field").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "cellHeight", .{  });
                            }
                            if ((Inheritance.jx(Inheritance.call(String.literal("ContourThreshold").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64))) {
                                return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "field").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "threshold", .{  });
                            }
                            if ((Inheritance.jx(Inheritance.call(String.literal("DimensionX").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64))) {
                                return @as(f64, @floatFromInt((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "field").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).columns()));
                            }
                            if ((Inheritance.jx(Inheritance.call(String.literal("DimensionY").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64))) {
                                return @as(f64, @floatFromInt((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "field").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).rows()));
                            }
                            if (((Inheritance.jx(Inheritance.call(String.literal("AreaLeft").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call(String.literal("AreaTop").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64)))) {
                                return @as(f64, @floatFromInt(@as(i32, 0)));
                            }
                            if ((Inheritance.jx(Inheritance.call(String.literal("AreaRight").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64))) {
                                return @as(f64, @floatFromInt(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "field").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "width", .{  })));
                            }
                            if ((Inheritance.jx(Inheritance.call(String.literal("AreaBottom").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64))) {
                                return @as(f64, @floatFromInt(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "field").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "height", .{  })));
                            }
                            if ((((Inheritance.jx(Inheritance.call(String.literal("NormalX").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call(String.literal("NormalY").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64))) or (Inheritance.jx(Inheritance.call(String.literal("NormalZ").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64)))) {
                                const normalSeparator: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                                return jcall_N142824: { const jcall_N142824_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "field").*); const jcall_N142824_ja = .{ (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, normalSeparator)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (normalSeparator +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (@as(i32, (Inheritance.jx(Inheritance.call((fieldMethod orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "charAt", .{ 6 })) orelse return Inheritance.none(JReturn_64))) -% @as(i32, @as(u16, 'X'))) }; break :jcall_N142824 (jcall_N142824_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).normal(jcall_N142824_ja[0], jcall_N142824_ja[1], jcall_N142824_ja[2]); };
                            }
                            if ((Inheritance.jx(Inheritance.call(String.literal("FieldValue").?, "equals", .{ fieldMethod })) orelse return Inheritance.none(JReturn_64))) {
                                const pointComma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                                return jcall_N143160: { const jcall_N143160_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "field").*); const jcall_N143160_ja = .{ (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, pointComma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (pointComma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N143160 (jcall_N143160_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).valueAt(jcall_N143160_ja[0], jcall_N143160_ja[1]); };
                            }
                        }
                        if ((((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "contains", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_64)) and !(Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("DraggableSliderControl::") })) orelse return Inheritance.none(JReturn_64))) and !(Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("Physics2::this.gdUtil.LinearVelocity") })) orelse return Inheritance.none(JReturn_64)))) {
                            return Inheritance.call(self, "behaviorValue", .{ layer, function, arg });
                        }
                        if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("Charges") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("this.gdUtil.Charges") })) orelse return Inheritance.none(JReturn_64)))) {
                            return @as(f64, @floatFromInt(jcall_N143607: { const jcall_N143607_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "abilities").*); const jcall_N143607_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N143607 Inheritance.call((jcall_N143607_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "charges", jcall_N143607_ja); }));
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ForceLength") })) orelse return Inheritance.none(JReturn_64))) {
                            return (JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "eventForces").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).speed(layer);
                        }
                        if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ForceX") })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ForceY") })) orelse return Inheritance.none(JReturn_64)))) {
                            return jcall_N143863: { const jcall_N143863_jo = JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "eventForces").*); const jcall_N143863_ja = .{ layer, (Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ForceX") })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "frameIndex", .{  })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N143863 (jcall_N143863_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).component(jcall_N143863_ja[0], jcall_N143863_ja[1], jcall_N143863_ja[2]); };
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ForceAngle") })) orelse return Inheritance.none(JReturn_64))) {
                            return (JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "eventForces").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).angle(layer);
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ObjectTimerElapsedTime") })) orelse return Inheritance.none(JReturn_64))) {
                            return jcall_N144126: { const jcall_N144126_jo = JavaRc.rd(self.state); const jcall_N144126_ja = .{ layer, (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N144126 (jcall_N144126_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).readObjectTimer(jcall_N144126_ja[0], jcall_N144126_ja[1]); };
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("AngleToObject") })) orelse return Inheritance.none(JReturn_64))) {
                            _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "trim", .{  })) orelse return Inheritance.none(JReturn_64)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_64));
                            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) {
                                return @as(f64, @floatFromInt(@as(i32, 0)));
                            }
                            const center: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*));
                            return std.math.radiansToDegrees(std.math.atan2(@as(f64, @floatFromInt(((Inheritance.jx((center orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterY()) orelse return Inheritance.none(JReturn_64)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterY()) orelse return Inheritance.none(JReturn_64))))), @as(f64, @floatFromInt(((Inheritance.jx((center orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterX()) orelse return Inheritance.none(JReturn_64)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterX()) orelse return Inheritance.none(JReturn_64)))))));
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("AngleToPosition") })) orelse return Inheritance.none(JReturn_64))) {
                            const angleSeparatorForPoint: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                            return std.math.radiansToDegrees(std.math.atan2(((Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (angleSeparatorForPoint +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterY()) orelse return Inheritance.none(JReturn_64))))), ((Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, angleSeparatorForPoint)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterX()) orelse return Inheritance.none(JReturn_64)))))));
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("VariableChildCount") })) orelse return Inheritance.none(JReturn_64))) {
                            return @as(f64, @floatFromInt(jcall_N145070: { const jcall_N145070_jo = JavaRc.rd(self.variables); const jcall_N145070_ja = .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), (Inheritance.jx(GDInstructionOperands.path(arg)) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N145070 Inheritance.call((jcall_N145070_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "count", jcall_N145070_ja); }));
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("Sprite") })) orelse return Inheritance.none(JReturn_64))) {
                            return @as(f64, @floatFromInt(Inheritance.call(((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).getIndexedAnimationInterface()) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getFrame", .{  })));
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("XOffset") })) orelse return Inheritance.none(JReturn_64))) {
                            return Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "textureOffsetX").*;
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("YOffset") })) orelse return Inheritance.none(JReturn_64))) {
                            return Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "textureOffsetY").*;
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ClaimedReward") })) orelse return Inheritance.none(JReturn_64))) {
                            return Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), String.literal("ClaimedAmount") });
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("ActiveSlot") })) orelse return Inheritance.none(JReturn_64))) {
                            return Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), String.literal("ActiveSlotNum") });
                        }
                        if ((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "equals", .{ String.literal("Variable") })) orelse return Inheritance.none(JReturn_64))) {
                            return Inheritance.call(self, "numericVariable", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), arg });
                        }
                        if ((Inheritance.jx(Inheritance.call(String.literal("Physics2::this.gdUtil.LinearVelocityX").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64))) {
                            return @as(f64, @floatFromInt((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).isMovingX()));
                        }
                        if ((Inheritance.jx(Inheritance.call(String.literal("Physics2::this.gdUtil.LinearVelocityY").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64))) {
                            return @as(f64, @floatFromInt((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).isMovingY()));
                        }
                        if ((Inheritance.jx(Inheritance.call(String.literal("DistanceToPosition").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64))) {
                            const distanceComma: i32 = (Inheritance.jx(GDInstructionOperands.operator(arg, String.literal(","))) orelse return Inheritance.none(JReturn_64));
                            return Inheritance.callStatic(Math, "hypot", .{ ((Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(arg.?.substring2(0, distanceComma)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterX()) orelse return Inheritance.none(JReturn_64))))), ((Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(Inheritance.call((arg orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (distanceComma +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)) - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterY()) orelse return Inheritance.none(JReturn_64))))) });
                        }
                        if ((Inheritance.jx(Inheritance.call(String.literal("Distance").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64))) {
                            _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ arg, JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_64));
                            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) {
                                return @as(f64, @floatFromInt(@as(i32, 0)));
                            }
                            const target: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", .{ 0 })) orelse return Inheritance.none(JReturn_64))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*));
                            return Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt(((Inheritance.jx((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterX()) orelse return Inheritance.none(JReturn_64)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterX()) orelse return Inheritance.none(JReturn_64))))), @as(f64, @floatFromInt(((Inheritance.jx((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterY()) orelse return Inheritance.none(JReturn_64)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).CenterY()) orelse return Inheritance.none(JReturn_64))))) });
                        }
                        if ((Inheritance.jx(Inheritance.call(String.literal("ChosenLevel").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64))) {
                            return @as(f64, @floatFromInt(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "selector").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "chosen").*));
                        }
                        if ((Inheritance.jx(Inheritance.call(String.literal("ItemLevel").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64))) {
                            return @as(f64, @floatFromInt(jcall_N146703: { const jcall_N146703_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "shop").*); const jcall_N146703_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N146703 Inheritance.call((jcall_N146703_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "level", jcall_N146703_ja); }));
                        }
                        if ((Inheritance.jx(Inheritance.call(String.literal("Money").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64))) {
                            return @as(f64, @floatFromInt(jcall_N146819: { const jcall_N146819_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "shop").*); const jcall_N146819_ja = .{ (Inheritance.jx(Inheritance.call(self, "text", .{ arg })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N146819 (jcall_N146819_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).money(jcall_N146819_ja[0]); }));
                        }
                        if (((Inheritance.jx(Inheritance.call(String.literal("Scale::Value").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call(String.literal("Scale::this.gdUtil.Value").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)))) {
                            return @as(f64, @floatCast(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "scaleX").*));
                        }
                        if (((Inheritance.jx(Inheritance.call(String.literal("Value").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call(String.literal("this.gdUtil.Value").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)))) {
                            return (JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "panelControls").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).get(layer);
                        }
                        if (((Inheritance.jx(Inheritance.call(String.literal("DraggableSliderControl::this.gdUtil.Value").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call(String.literal("DraggableSliderControl::Value").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)))) {
                            return (Inheritance.unboxed(f64, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "sliderValues").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getOrDefault", .{ layer, Inheritance.box(@as(f64, 0.0)) })) orelse return Inheritance.none(JReturn_64));
                        }
                        if ((((((Inheritance.jx(Inheritance.call(String.literal("PointX").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call(String.literal("PointY").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)))) and (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).hasPhysics()) orelse return Inheritance.none(JReturn_64))) and (Inheritance.jx(jcall_N147421: { const jcall_N147421_jo = (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)); const jcall_N147421_ja = .{ layer, (Inheritance.jx(GDInstructionOperands.path((Inheritance.jx(GDInstructionOperands.unquote(arg)) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N147421 (jcall_N147421_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).hasAnchor(jcall_N147421_ja[0], jcall_N147421_ja[1]); }) orelse return Inheritance.none(JReturn_64)))) {
                            return jcall_N147552: { const jcall_N147552_jo = (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).physics()) orelse return Inheritance.none(JReturn_64)); const jcall_N147552_ja = .{ layer, (Inheritance.jx(GDInstructionOperands.path((Inheritance.jx(GDInstructionOperands.unquote(arg)) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call(String.literal("PointX").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)) }; break :jcall_N147552 (jcall_N147552_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).anchorValue(jcall_N147552_ja[0], jcall_N147552_ja[1], jcall_N147552_ja[2]); };
                        }
                        if (((Inheritance.jx(Inheritance.call(String.literal("PointX").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)) or (Inheritance.jx(Inheritance.call(String.literal("PointY").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64)))) {
                            const horizontal: bool = (Inheritance.jx(Inheritance.call(String.literal("PointX").?, "equals", .{ method })) orelse return Inheritance.none(JReturn_64));
                            const point: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.path((Inheritance.jx(GDInstructionOperands.unquote(arg)) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)));
                            if (((Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).hasOffsetOrigin(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), point)) orelse return Inheritance.none(JReturn_64)) and !(Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "platforms").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).usesLayerBounds(layer)) orelse return Inheritance.none(JReturn_64)))) {
                                return @as(f64, @floatFromInt((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).spriteWorldPoint(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), point, horizontal)));
                            }
                            const coordinate: i32 = (Inheritance.jx((JavaRc.rd(self.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).pointOffset(layer, point, (if (horizontal) @as(i32, 0) else @as(i32, 1)), (if (horizontal) self.pointOffsetX else self.pointOffsetY))) orelse return Inheritance.none(JReturn_64));
                            const scale: f32 = (if (horizontal) Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "scaleX").* else Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "scaleY").*);
                            const offset: i32 = Inheritance.rounded(i32, (Inheritance.abs(scale) * @as(f32, @floatFromInt(coordinate))));
                            const dimension: i32 = (if (horizontal) Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "width").* else Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "height").*);
                            return @as(f64, @floatFromInt((((if (horizontal) (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_64)) else (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_64)))) +% ((if ((scale < @as(f32, @floatFromInt(@as(i32, 0))))) (dimension -% offset) else offset)))));
                        }
                        return Inheritance.call(self, "expressionProperty", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*), method });
                    }
                }
            }
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Unsupported numeric expression "), expression) })) orelse return Inheritance.none(JReturn_64))); return Inheritance.none(JReturn_64); }
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.arguments) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "containsKey", .{ expression })) orelse return Inheritance.none(JReturn_64))) {
            return @import("java/lang/Double.zig").Double.parseJava((Inheritance.jx(Object.toString(Object.of((Inheritance.jx(Inheritance.call((JavaRc.rd(self.arguments) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", .{ expression })) orelse return Inheritance.none(JReturn_64))))) orelse return Inheritance.none(JReturn_64)), 10);
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "eventNumbers").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "containsKey", .{ expression })) orelse return Inheritance.none(JReturn_64))) {
            return (Inheritance.unboxed(f64, Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "eventNumbers").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", .{ expression })) orelse return Inheritance.none(JReturn_64));
        }
        const arrayStart: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "indexOf", .{ @as(u16, '[') })) orelse return Inheritance.none(JReturn_64));
        const arrayEnd: i32 = (Inheritance.jx(expression.?.indexOf2(String.literal("]."), (arrayStart +% @as(i32, 1)))) orelse return Inheritance.none(JReturn_64));
        if ((((arrayStart > @as(i32, 0)) and (arrayEnd > arrayStart)) and !(Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "structureStrings").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64)))) {
            const arrayName: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.path((Inheritance.jx(expression.?.substring2(0, arrayStart)) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64)));
            const item: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(expression.?.substring2((arrayStart +% @as(i32, 1)), arrayEnd)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
            const key: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.plus(arrayName, @as(u16, @as(u16, '['))), item), (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ arrayEnd })) orelse return Inheritance.none(JReturn_64))));
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "structureStrings").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "containsKey", .{ key })) orelse return Inheritance.none(JReturn_64))) {
                const valueText: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "structureStrings").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", .{ key })) orelse return Inheritance.none(JReturn_64))));
                return (if ((Inheritance.jx(Inheritance.call((valueText orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) @as(f64, @floatFromInt(@as(i32, 0))) else (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava(valueText, 10)) orelse return Inheritance.none(JReturn_64)));
            }
        }
        const dot: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_64));
        if (((dot > @as(i32, 0)) and !(Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "startsWith", .{ String.literal("this.") })) orelse return Inheritance.none(JReturn_64)))) {
            _ = (Inheritance.jx(Inheritance.call(self, "collect", .{ (Inheritance.jx(expression.?.substring2(0, dot)) orelse return Inheritance.none(JReturn_64)), JavaRc.rd(self.other) })) orelse return Inheritance.none(JReturn_64));
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.other) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_64))) {
                const owner_: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(self.sourceLayer(JavaRc.rd(self.other))) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "gdObject").*));
                const path_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ (dot +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_64)));
                const bracket: i32 = (Inheritance.jx(Inheritance.call((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "indexOf", .{ @as(u16, '[') })) orelse return Inheritance.none(JReturn_64));
                if (((bracket > @as(i32, 0)) and (Inheritance.jx(Inheritance.call((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("]") })) orelse return Inheritance.none(JReturn_64)))) {
                    const fieldName: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(path_.?.substring2(0, bracket)) orelse return Inheritance.none(JReturn_64)));
                    if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "has", .{ owner_, fieldName })) orelse return Inheritance.none(JReturn_64))) {
                        return @as(f64, @floatFromInt(@as(i32, 0)));
                    }
                    const array: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", .{ owner_, fieldName })) orelse return Inheritance.none(JReturn_64)));
                    const index: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(path_.?.substring2((bracket +% @as(i32, 1)), ((Inheritance.jx(Inheritance.call((path_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "length", .{  })) orelse return Inheritance.none(JReturn_64)) -% @as(i32, 1)))) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                    if (((!(Inheritance.jx(Object.isArrayObject(Object.of(array))) orelse return Inheritance.none(JReturn_64)) or (index < @as(i32, 0))) or (index >= (Inheritance.jx(Inheritance.callStatic(Array, "getLength", .{ array })) orelse return Inheritance.none(JReturn_64))))) {
                        return @as(f64, @floatFromInt(@as(i32, 0)));
                    }
                    return @import("java/lang/Double.zig").Double.parseJava((Inheritance.jx(Object.toString(Object.of((Inheritance.jx(Inheritance.callStatic(Array, "get", .{ array, index })) orelse return Inheritance.none(JReturn_64))))) orelse return Inheritance.none(JReturn_64)), 10);
                }
                return Inheritance.call(self, "numericVariable", .{ owner_, path_ });
            }
        }
        const bracketStart: i32 = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "indexOf", .{ @as(u16, '[') })) orelse return Inheritance.none(JReturn_64));
        if (((bracketStart > @as(i32, 0)) and (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "endsWith", .{ String.literal("]") })) orelse return Inheritance.none(JReturn_64)))) {
            const container: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(expression.?.substring2(0, bracketStart)) orelse return Inheritance.none(JReturn_64)));
            const parent: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(self.scope(container)) orelse return Inheritance.none(JReturn_64)));
            const field: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.path(container)) orelse return Inheritance.none(JReturn_64)));
            if (!(Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).has(parent, field)) orelse return Inheritance.none(JReturn_64))) {
                return @as(f64, @floatFromInt(@as(i32, 0)));
            }
            const values: ?Object = Inheritance.upcast(?Object, (Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).get(parent, field)) orelse return Inheritance.none(JReturn_64)));
            if ((!(Inheritance.jx(Object.isArrayObject(Object.of(values))) orelse return Inheritance.none(JReturn_64)) and (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "substring", .{ bracketStart })) orelse return Inheritance.none(JReturn_64)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "contains", .{ String.literal(".") })) orelse return Inheritance.none(JReturn_64)))) {
                return self.numericVariable(parent, (Inheritance.jx(self.structurePath(expression)) orelse return Inheritance.none(JReturn_64)));
            }
            const nested: i32 = (Inheritance.jx(expression.?.indexOf2(String.literal("]["), (bracketStart +% @as(i32, 1)))) orelse return Inheritance.none(JReturn_64));
            if (((nested > @as(i32, 0)) and Object.instanceOfArray(Object.of(values), [][]?*String))) {
                const row: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(expression.?.substring2((bracketStart +% @as(i32, 1)), nested)) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                const col: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(expression.?.substring2((nested +% @as(i32, 2)), ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "length", .{  })) orelse return Inheritance.none(JReturn_64)) -% @as(i32, 1)))) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
                const rows: [][]?*String = (Inheritance.jx(Inheritance.cast([][]?*String, values)) orelse return Inheritance.none(JReturn_64));
                if (((((row < @as(i32, 0)) or (row >= (Inheritance.arrayLength(rows) orelse return Inheritance.none(JReturn_64)))) or (col < @as(i32, 0))) or (col >= (Inheritance.arrayLength((Inheritance.at(rows, row) orelse return Inheritance.none(JReturn_64)).*) orelse return Inheritance.none(JReturn_64))))) {
                    return @as(f64, @floatFromInt(@as(i32, 0)));
                }
                return @import("java/lang/Double.zig").Double.parseJava(JavaRc.rd((Inheritance.at((Inheritance.at(rows, row) orelse return Inheritance.none(JReturn_64)).*, col) orelse return Inheritance.none(JReturn_64)).*), 10);
            }
            const index: i32 = Inheritance.toInteger(i32, (Inheritance.jx(Inheritance.call(self, "number", .{ (Inheritance.jx(expression.?.substring2((bracketStart +% @as(i32, 1)), ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "length", .{  })) orelse return Inheritance.none(JReturn_64)) -% @as(i32, 1)))) orelse return Inheritance.none(JReturn_64)) })) orelse return Inheritance.none(JReturn_64)));
            if (((!(Inheritance.jx(Object.isArrayObject(Object.of(values))) orelse return Inheritance.none(JReturn_64)) or (index < @as(i32, 0))) or (index >= (Inheritance.jx(Inheritance.callStatic(Array, "getLength", .{ values })) orelse return Inheritance.none(JReturn_64))))) {
                return @as(f64, @floatFromInt(@as(i32, 0)));
            }
            const entry: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.callStatic(Array, "get", .{ values, index })) orelse return Inheritance.none(JReturn_64)));
            if (Object.isNull(entry)) {
                return @as(f64, @floatFromInt(@as(i32, 0)));
            }
            if (Object.instanceOf(Object.of(entry), Number)) {
                return Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, entry)) orelse return Inheritance.none(JReturn_64))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "doubleValue", .{  });
            }
            return @import("java/lang/Double.zig").Double.parseJava((Inheritance.jx(Object.toString(Object.of(entry))) orelse return Inheritance.none(JReturn_64)), 10);
        }
        return self.numericVariable((Inheritance.jx(self.scope(expression)) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(GDInstructionOperands.path(expression)) orelse return Inheritance.none(JReturn_64)));
    }
    pub const PositionFilter = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.PositionFilter";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        target: ?*String = null,
        horizontal: bool = false,
        op: ?*String = null,
        threshold: ?*String = null,
        inverted: bool = false,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
    }
        

        pub fn create5(target: ?*String, horizontal: bool, op: ?*String, threshold: ?*String, inverted: bool) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit5(target, horizontal, op, threshold, inverted);
            return this;
        }

        pub fn jinit5(this: *Self1, target: ?*String, horizontal: bool, op: ?*String, threshold: ?*String, inverted: bool) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.target, target);
            this.horizontal = horizontal;
            JavaRc.store(&this.op, op);
            JavaRc.store(&this.threshold, threshold);
            this.inverted = inverted;
        }
    };
};

