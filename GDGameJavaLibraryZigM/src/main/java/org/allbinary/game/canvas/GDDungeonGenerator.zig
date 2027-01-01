// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Random = @import("java/util/Random.zig").Random;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDExtensionObjectList = @import("org/allbinary/game/canvas/GDExtensionObjectList.zig").GDExtensionObjectList;
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const GDInstructionOperands = @import("org/allbinary/game/canvas/GDInstructionOperands.zig").GDInstructionOperands;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
pub const GDDungeonGenerator = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDDungeonGenerator";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    random: ?*Random = null,
    width: i32 = 0,
    height: i32 = 0,
    tiles: []i32 = &.{},
    rooms_Field: ?*ArrayList = null,
    steps: i32 = 0,
    restarts: i32 = 0,
    pub const CORRIDOR: i32 = -1;
    pub const FLOOR: i32 = -2;
    pub const MAX_CELLS: i32 = 65536;

    fn initFields(this: *Self) void {
        
        
        
        
        JavaRc.store(&this.rooms_Field, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
    }
    

    pub fn create3(width: i32, height: i32, random: ?*Random) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit3(width, height, random);
        return this;
    }

    pub fn jinit3(this: *Self, width: i32, height: i32, random: ?*Random) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        if ((((width < @as(i32, 3)) or (height < @as(i32, 3))) or (width > (Inheritance.quotient(i32, GDDungeonGenerator.MAX_CELLS, height) orelse return)))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Invalid dungeon grid") })) orelse return)); return; }
        }
        this.width = width;
        this.height = height;
        JavaRc.store(&this.tiles, Inheritance.upcast(@TypeOf(this.tiles), array_N66307: { const array_N66307_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width *% height)) orelse return)) catch unreachable; @memset(array_N66307_array, 0); break :array_N66307 array_N66307_array; }));
        JavaRc.store(&this.random, random);
    }
    

    pub fn range(self: *Self, min: i32, max: i32) i32 {
        const JReturn_2 = i32;
        return (min +% (Inheritance.jx(jcall_N66494: { const jcall_N66494_jo = JavaRc.rd(self.random); const jcall_N66494_ja = .{ Inheritance.larger(i32, @as(i32, 1), ((max -% min) +% @as(i32, 1))) }; break :jcall_N66494 Inheritance.call((jcall_N66494_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "nextInt", jcall_N66494_ja); }) orelse return Inheritance.none(JReturn_2)));
    }
    

    pub fn free(self: *Self, x: i32, y: i32, w: i32, h: i32) bool {
        const JReturn_3 = bool;
        {
            var row: i32 = (y -% @as(i32, 1));
            while ((row <= (y +% h))) : (row +%= 1) {
            {
                var col: i32 = (x -% @as(i32, 1));
                while ((col <= (x +% w))) : (col +%= 1) {
                if (((Inheritance.at(self.tiles, ((row *% self.width) +% col)) orelse return Inheritance.none(JReturn_3)).* != @as(i32, 0))) {
                    return false;
                }
                }
            }
            }
        }
        return true;
    }
    

    pub fn rooms(self: *Self, count: i32, minW: i32, maxW: i32, minH: i32, maxH: i32, attempts: i32, thickness: i32, loop: bool, extra: i32) void {
        if (((minW > (self.width -% @as(i32, 2))) or (minH > (self.height -% @as(i32, 2))))) {
            return;
        }
        {
            var attempt: i32 = 0;
            while (((attempt < attempts) and ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.rooms_Field) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) < count))) : (attempt +%= 1) {
            const jrcl_N67252 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67252);
            const w: i32 = (Inheritance.jx(self.range(Inheritance.larger(i32, @as(i32, 1), minW), Inheritance.smaller(i32, (self.width -% @as(i32, 2)), maxW))) orelse return);
            const h: i32 = (Inheritance.jx(self.range(Inheritance.larger(i32, @as(i32, 1), minH), Inheritance.smaller(i32, (self.height -% @as(i32, 2)), maxH))) orelse return);
            const x: i32 = (Inheritance.jx(self.range(1, ((self.width -% w) -% @as(i32, 1)))) orelse return);
            const y: i32 = (Inheritance.jx(self.range(1, ((self.height -% h) -% @as(i32, 1)))) orelse return);
            if (!(Inheritance.jx(self.free(x, y, w, h)) orelse return)) {
                continue;
            }
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.rooms_Field) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.arrayDupe(i32, &[_]i32{ x, y, w, h }) })) orelse return);
            {
                var row: i32 = y;
                while ((row < (y +% h))) : (row +%= 1) {
                const jrcl_N67976 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67976);
                {
                    var col: i32 = x;
                    while ((col < (x +% w))) : (col +%= 1) {
                    const jrcl_N67985 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67985);
                    _ = value_N67997: { const value_N67997_ja = JavaRc.rd(self.tiles); const value_N67997_ji = ((row *% self.width) +% col); const value_N67997_jv = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.rooms_Field) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return); (Inheritance.at(value_N67997_ja, value_N67997_ji) orelse return).* = value_N67997_jv; break :value_N67997 {}; };
                    }
                }
                }
            }
            }
        }
        const size: i32 = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.rooms_Field) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return);
        if ((size < @as(i32, 2))) {
            return;
        }
        {
            var i: i32 = 1;
            while ((i < size)) : (i +%= 1) {
            const jrcl_N68532 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68532);
            _ = (Inheritance.jx(self.join((i -% @as(i32, 1)), i, thickness)) orelse return);
            }
        }
        if ((loop and (size > @as(i32, 2)))) {
            _ = (Inheritance.jx(self.join((size -% @as(i32, 1)), 0, thickness)) orelse return);
        }
        {
            var i: i32 = 0;
            while ((i < extra)) : (i +%= 1) {
            const jrcl_N68810 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68810);
            const start: i32 = (Inheritance.jx(JavaRc.rd(self.random).?.nextIntBound(size)) orelse return);
            _ = (Inheritance.jx(self.join(start, (Inheritance.remainder(i32, ((start +% (Inheritance.jx(self.range(1, (size -% @as(i32, 1)))) orelse return))), size) orelse return), thickness)) orelse return);
            }
        }
    }
    

    pub fn join(self: *Self, from: i32, to: i32, thickness: i32) void {
        const a: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.rooms_Field) orelse { Inheritance.raiseNull(); return; }), "get", .{ from })) orelse return));
        const b: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.rooms_Field) orelse { Inheritance.raiseNull(); return; }), "get", .{ to })) orelse return));
        var x: i32 = ((Inheritance.at(a, 0) orelse return).* +% @divTrunc((Inheritance.at(a, 2) orelse return).*, @as(i32, 2)));
        var y: i32 = ((Inheritance.at(a, 1) orelse return).* +% @divTrunc((Inheritance.at(a, 3) orelse return).*, @as(i32, 2)));
        const targetX: i32 = ((Inheritance.at(b, 0) orelse return).* +% @divTrunc((Inheritance.at(b, 2) orelse return).*, @as(i32, 2)));
        const targetY: i32 = ((Inheritance.at(b, 1) orelse return).* +% @divTrunc((Inheritance.at(b, 3) orelse return).*, @as(i32, 2)));
        const horizontal: bool = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.random) orelse { Inheritance.raiseNull(); return; }), "nextBoolean", .{  })) orelse return);
        const size: i32 = Inheritance.larger(i32, @as(i32, 1), Inheritance.smaller(i32, thickness, Inheritance.smaller(i32, self.width, self.height)));
        while (((x != targetX) or (y != targetY))) {
            if (((x != targetX) and ((horizontal or (y == targetY))))) {
                x = (x +% (if ((x < targetX)) @as(i32, 1) else -1));
            } else {
                y = (y +% (if ((y < targetY)) @as(i32, 1) else -1));
            }
            {
                var row: i32 = Inheritance.larger(i32, @as(i32, 1), (y -% @divTrunc(size, @as(i32, 2))));
                while ((row < Inheritance.smaller(i32, (self.height -% @as(i32, 1)), (y +% @divTrunc(((size +% @as(i32, 1))), @as(i32, 2)))))) : (row +%= 1) {
                {
                    var col: i32 = Inheritance.larger(i32, @as(i32, 1), (x -% @divTrunc(size, @as(i32, 2))));
                    while ((col < Inheritance.smaller(i32, (self.width -% @as(i32, 1)), (x +% @divTrunc(((size +% @as(i32, 1))), @as(i32, 2)))))) : (col +%= 1) {
                    const cell: i32 = ((row *% self.width) +% col);
                    if (((Inheritance.at(self.tiles, cell) orelse return).* == @as(i32, 0))) {
                        (Inheritance.at(JavaRc.rd(self.tiles), cell) orelse return).* = GDDungeonGenerator.CORRIDOR;
                    }
                    }
                }
                }
            }
            self.steps +%= 1;
        }
    }
    

    pub fn cave(self: *Self, fraction: f64, brush: i32, border: i32) void {
        const margin: i32 = Inheritance.larger(i32, @as(i32, 1), border);
        if ((margin > @divTrunc(((Inheritance.smaller(i32, self.width, self.height) -% @as(i32, 1))), @as(i32, 2)))) {
            return;
        }
        const target: i32 = Inheritance.smaller(i32, (((self.width -% (@as(i32, 2) *% margin))) *% ((self.height -% (@as(i32, 2) *% margin)))), Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), fraction) * @as(f64, @floatFromInt((Inheritance.arrayLength(self.tiles) orelse return)))))));
        const frontier: []i32 = array_N71689: { const array_N71689_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(self.tiles) orelse return)) orelse return)) catch unreachable; @memset(array_N71689_array, 0); break :array_N71689 array_N71689_array; }; defer Inheritance.freeArray(frontier);
        const queued: []bool = array_N71772: { const array_N71772_array = Inheritance.allocateArray(bool, (Inheritance.arraySize((Inheritance.arrayLength(self.tiles) orelse return)) orelse return)) catch unreachable; @memset(array_N71772_array, false); break :array_N71772 array_N71772_array; }; defer Inheritance.freeArray(queued);
        const center: i32 = ((@divTrunc(self.height, @as(i32, 2)) *% self.width) +% @divTrunc(self.width, @as(i32, 2)));
        var head: i32 = center;
        (Inheritance.at(frontier, 0) orelse return).* = head;
        (Inheritance.at(queued, head) orelse return).* = true;
        var active: i32 = 1;
        var carved: i32 = 0;
        var retraced: i32 = 0;
        const directions: []i32 = Inheritance.arrayDupe(i32, &[_]i32{ 1, -1, self.width, (-%self.width) });
        const size: i32 = Inheritance.larger(i32, @as(i32, 1), Inheritance.smaller(i32, brush, Inheritance.smaller(i32, self.width, self.height)));
        while (((carved < target) and (active > @as(i32, 0)))) {
            const jrcl_N72418 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72418);
            if ((retraced >= (size *% @as(i32, 4)))) {
                const index: i32 = (Inheritance.jx(JavaRc.rd(self.random).?.nextIntBound(active)) orelse return);
                head = (Inheritance.at(frontier, index) orelse return).*;
                _ = value_N72598: { const value_N72598_ja = frontier; const value_N72598_ji = index; const value_N72598_jv = (Inheritance.at(frontier, value_N72637: { active -%= 1; break :value_N72637 active; }) orelse return).*; (Inheritance.at(value_N72598_ja, value_N72598_ji) orelse return).* = value_N72598_jv; break :value_N72598 {}; };
                if (((Inheritance.at(self.tiles, head) orelse return).* != @as(i32, 0))) {
                    continue;
                }
                self.restarts +%= 1;
            }
            const previous: i32 = carved;
            const x: i32 = (Inheritance.remainder(i32, head, self.width) orelse return);
            const y: i32 = (Inheritance.quotient(i32, head, self.width) orelse return);
            {
                var row: i32 = Inheritance.larger(i32, margin, (y -% @divTrunc(size, @as(i32, 2))));
                while ((row < Inheritance.smaller(i32, (self.height -% margin), (y +% @divTrunc(((size +% @as(i32, 1))), @as(i32, 2)))))) : (row +%= 1) {
                {
                    var col: i32 = Inheritance.larger(i32, margin, (x -% @divTrunc(size, @as(i32, 2))));
                    while ((col < Inheritance.smaller(i32, (self.width -% margin), (x +% @divTrunc(((size +% @as(i32, 1))), @as(i32, 2)))))) : (col +%= 1) {
                    const cell: i32 = ((row *% self.width) +% col);
                    if (((Inheritance.at(self.tiles, cell) orelse return).* != @as(i32, 0))) {
                        continue;
                    }
                    (Inheritance.at(JavaRc.rd(self.tiles), cell) orelse return).* = GDDungeonGenerator.FLOOR;
                    carved +%= 1;
                    for ((Inheritance.notNull(directions) orelse return)) |delta| {
                        const next: i32 = (cell +% delta);
                        const nx: i32 = (Inheritance.remainder(i32, next, self.width) orelse return);
                        const ny: i32 = (Inheritance.quotient(i32, next, self.width) orelse return);
                        if ((((((!(Inheritance.at(queued, next) orelse return).* and ((Inheritance.at(self.tiles, next) orelse return).* == @as(i32, 0))) and (nx >= margin)) and (nx < (self.width -% margin))) and (ny >= margin)) and (ny < (self.height -% margin)))) {
                            (Inheritance.at(frontier, value_N73661: { const value_N73661_value = active; active +%= 1; break :value_N73661 value_N73661_value; }) orelse return).* = next;
                            (Inheritance.at(queued, next) orelse return).* = true;
                        }
                    }
                    }
                }
                }
            }
            self.steps +%= 1;
            retraced = (if ((previous == carved)) (retraced +% @as(i32, 1)) else @as(i32, 0));
            const next: i32 = (head +% (Inheritance.at(directions, (Inheritance.jx(JavaRc.rd(self.random).?.nextIntBound(4)) orelse return)) orelse return).*);
            if ((((((Inheritance.remainder(i32, next, self.width) orelse return) < margin) or ((Inheritance.remainder(i32, next, self.width) orelse return) >= (self.width -% margin))) or ((Inheritance.quotient(i32, next, self.width) orelse return) < margin)) or ((Inheritance.quotient(i32, next, self.width) orelse return) >= (self.height -% margin)))) {
                head = center;
                self.restarts +%= 1;
            } else {
                head = next;
            }
        }
    }
    

    pub fn neighbors(self: *Self, cell: i32) i32 {
        const JReturn_21 = i32;
        var count: i32 = 0;
        {
            var dy: i32 = -1;
            while ((dy <= @as(i32, 1))) : (dy +%= 1) {
            {
                var dx: i32 = -1;
                while ((dx <= @as(i32, 1))) : (dx +%= 1) {
                const x: i32 = ((Inheritance.remainder(i32, cell, self.width) orelse return Inheritance.none(JReturn_21)) +% dx);
                const y: i32 = ((Inheritance.quotient(i32, cell, self.width) orelse return Inheritance.none(JReturn_21)) +% dy);
                if ((((((((dx == @as(i32, 0)) and (dy == @as(i32, 0)))) or (x < @as(i32, 0))) or (y < @as(i32, 0))) or (x >= self.width)) or (y >= self.height))) {
                    continue;
                }
                const adjacent: i32 = (Inheritance.at(self.tiles, ((y *% self.width) +% x)) orelse return Inheritance.none(JReturn_21)).*;
                if ((adjacent != @as(i32, 0))) {
                    count +%= 1;
                }
                }
            }
            }
        }
        return count;
    }
    

    pub fn entrance(self: *Self, cell: i32) bool {
        const JReturn_24 = bool;
        return (((Inheritance.at(self.tiles, cell) orelse return Inheritance.none(JReturn_24)).* == GDDungeonGenerator.CORRIDOR) and ((((((Inheritance.at(self.tiles, (cell -% @as(i32, 1))) orelse return Inheritance.none(JReturn_24)).* > @as(i32, 0)) or ((Inheritance.at(self.tiles, (cell +% @as(i32, 1))) orelse return Inheritance.none(JReturn_24)).* > @as(i32, 0))) or ((Inheritance.at(self.tiles, (cell -% self.width)) orelse return Inheritance.none(JReturn_24)).* > @as(i32, 0))) or ((Inheritance.at(self.tiles, (cell +% self.width)) orelse return Inheritance.none(JReturn_24)).* > @as(i32, 0)))));
    }
    

    pub fn enabled(value: ?*String) bool {
        const JReturn_25 = bool;
        return (((Inheritance.jx(Inheritance.call(String.literal("yes").?, "equalsIgnoreCase", .{ value })) orelse return Inheritance.none(JReturn_25)) or (Inheritance.jx(Inheritance.call(String.literal("true").?, "equalsIgnoreCase", .{ value })) orelse return Inheritance.none(JReturn_25))) or (Inheritance.jx(Inheritance.call(String.literal("1").?, "equals", .{ value })) orelse return Inheritance.none(JReturn_25)));
    }
    

    // throws Exception
    pub fn generate(call: ?*GDInstruction, cave_: bool, objects: ?*HashMap, images: ?*HashMap) bool {
        const JReturn_26 = bool;
        @setEvalBranchQuota(5192);
        const tile: i32 = Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(1)) orelse return Inheritance.none(JReturn_26)));
        const width: i32 = Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(2)) orelse return Inheritance.none(JReturn_26)));
        const height: i32 = Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(3)) orelse return Inheritance.none(JReturn_26)));
        if ((((((tile <= @as(i32, 0)) or (width < @as(i32, 3))) or (height < @as(i32, 3))) or (width > (Inheritance.quotient(i32, GDDungeonGenerator.MAX_CELLS, height) orelse return Inheritance.none(JReturn_26)))) or (tile > (Inheritance.quotient(i32, @as(i32, std.math.maxInt(i32)), Inheritance.larger(i32, width, height)) orelse return Inheritance.none(JReturn_26))))) {
            return false;
        }
        const map: ?*GDDungeonGenerator = (Inheritance.jx(GDDungeonGenerator.create3(width, height, JavaRc.rd(Inheritance.fieldPointer(((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).base.state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "instanceRandom").*))) orelse return Inheritance.none(JReturn_26)); defer Inheritance.free(map);
        const layer: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.unquote((Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).p((if (cave_) @as(i32, 6) else @as(i32, 8)))) orelse return Inheritance.none(JReturn_26)))) orelse return Inheritance.none(JReturn_26)));
        const clear: bool = (Inheritance.jx(GDDungeonGenerator.enabled((Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).p((if (cave_) @as(i32, 11) else @as(i32, 19)))) orelse return Inheritance.none(JReturn_26)))) orelse return Inheritance.none(JReturn_26));
        const floor: ?*String = Inheritance.upcast(?*String, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).p(5)) orelse return Inheritance.none(JReturn_26)));
        const wall: ?*String = Inheritance.upcast(?*String, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).p((if (cave_) @as(i32, 12) else @as(i32, 20)))) orelse return Inheritance.none(JReturn_26)));
        if ((!(Inheritance.jx(Inheritance.call((objects orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "containsKey", .{ floor })) orelse return Inheritance.none(JReturn_26)) or ((!cave_ and !(Inheritance.jx(jcall_N77477: { const jcall_N77477_jo = objects; const jcall_N77477_ja = .{ (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).p(6)) orelse return Inheritance.none(JReturn_26)) }; break :jcall_N77477 Inheritance.call((jcall_N77477_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "containsKey", jcall_N77477_ja); }) orelse return Inheritance.none(JReturn_26)))))) {
            return false;
        }
        if (cave_) {
            _ = (Inheritance.jx(jcall_N78038: { const jcall_N78038_jo = map; const jcall_N78038_ja = .{ (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(8)) orelse return Inheritance.none(JReturn_26)), Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(9)) orelse return Inheritance.none(JReturn_26))), Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(10)) orelse return Inheritance.none(JReturn_26))) }; break :jcall_N78038 (jcall_N78038_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).cave(jcall_N78038_ja[0], jcall_N78038_ja[1], jcall_N78038_ja[2]); }) orelse return Inheritance.none(JReturn_26));
        } else {
            _ = (Inheritance.jx(jcall_N77580: { const jcall_N77580_jo = map; const jcall_N77580_ja = .{ Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(7)) orelse return Inheritance.none(JReturn_26))), Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(9)) orelse return Inheritance.none(JReturn_26))), Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(10)) orelse return Inheritance.none(JReturn_26))), Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(11)) orelse return Inheritance.none(JReturn_26))), Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(12)) orelse return Inheritance.none(JReturn_26))), Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(15)) orelse return Inheritance.none(JReturn_26))), Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(17)) orelse return Inheritance.none(JReturn_26))), (Inheritance.jx(GDDungeonGenerator.enabled((Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).p(16)) orelse return Inheritance.none(JReturn_26)))) orelse return Inheritance.none(JReturn_26)), Inheritance.toInteger(i32, (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).n(18)) orelse return Inheritance.none(JReturn_26))) }; break :jcall_N77580 Inheritance.call((jcall_N77580_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "rooms", jcall_N77580_ja); }) orelse return Inheritance.none(JReturn_26));
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).base.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "set", .{ JavaRc.rd((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).base.scene), String.literal("__DungeonGenerator.StepsTaken"), Inheritance.box(@as(i32, JavaRc.rd((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).steps))) })) orelse return Inheritance.none(JReturn_26));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).base.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "set", .{ JavaRc.rd((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).base.scene), String.literal("__DungeonGenerator.WalkerRestarts"), Inheritance.box(@as(i32, JavaRc.rd((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).restarts))) })) orelse return Inheritance.none(JReturn_26));
        const state: ?*GDInstructionState = Inheritance.upcast(?*GDInstructionState, JavaRc.rd((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).base.state));
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "dungeonLayers").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "add", .{ layer })) orelse return Inheritance.none(JReturn_26))) {
            _ = (Inheritance.jx(jcall_N78497: { const jcall_N78497_jo = state; const jcall_N78497_ja = .{ layer, @divTrunc((((width *% tile) -% (Inheritance.jx((JavaRc.rd((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).base.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).SceneWindowWidth()) orelse return Inheritance.none(JReturn_26)))), @as(i32, 2)), @divTrunc((((height *% tile) -% (Inheritance.jx((JavaRc.rd((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).base.util) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).SceneWindowHeight()) orelse return Inheritance.none(JReturn_26)))), @as(i32, 2)) }; break :jcall_N78497 (jcall_N78497_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).centerWorldView(jcall_N78497_ja[0], jcall_N78497_ja[1], jcall_N78497_ja[2]); }) orelse return Inheritance.none(JReturn_26));
            const preview: f64 = (Inheritance.jx(Inheritance.call((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "numericVariable", .{ JavaRc.rd((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).base.scene), String.literal("ZoomTarget") })) orelse return Inheritance.none(JReturn_26));
            if ((preview > @as(f64, @floatFromInt(@as(i32, 0))))) {
                _ = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).setCameraZoom(layer, preview)) orelse return Inheritance.none(JReturn_26));
            }
        }
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).rooms_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "size", .{  })) orelse return Inheritance.none(JReturn_26)))) : (i +%= 1) {
            const jrcl_N78896 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78896);
            const bounds: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).rooms_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ i })) orelse return Inheritance.none(JReturn_26)));
            const room: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(GDDungeonGenerator.place(state, Inheritance.cast(?*GDExtensionObjectList, (Inheritance.jx(Inheritance.call((objects orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ floor })) orelse return Inheritance.none(JReturn_26))), Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((images orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ floor })) orelse return Inheritance.none(JReturn_26))), layer, (tile *% (Inheritance.at(bounds, 0) orelse return Inheritance.none(JReturn_26)).*), (tile *% (Inheritance.at(bounds, 1) orelse return Inheritance.none(JReturn_26)).*), (tile *% (Inheritance.at(bounds, 2) orelse return Inheritance.none(JReturn_26)).*), (tile *% (Inheritance.at(bounds, 3) orelse return Inheritance.none(JReturn_26)).*))) orelse return Inheritance.none(JReturn_26)));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((room orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "gdObject").*), String.literal("__DungeonGenerator.RoomID"), Inheritance.box(@as(i32, (i +% @as(i32, 1)))) })) orelse return Inheritance.none(JReturn_26));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((room orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "gdObject").*), String.literal("__DungeonGenerator.RoomWidth"), Inheritance.box(@as(i32, JavaRc.rd((Inheritance.at(bounds, 2) orelse return Inheritance.none(JReturn_26)).*))) })) orelse return Inheritance.none(JReturn_26));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((room orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "gdObject").*), String.literal("__DungeonGenerator.RoomHeight"), Inheritance.box(@as(i32, JavaRc.rd((Inheritance.at(bounds, 3) orelse return Inheritance.none(JReturn_26)).*))) })) orelse return Inheritance.none(JReturn_26));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "variables").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((room orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "gdObject").*), String.literal("__DungeonGenerator.Visited"), Inheritance.box(@as(bool, true)) })) orelse return Inheritance.none(JReturn_26));
            }
        }
        {
            var cell: i32 = 0;
            while ((cell < (Inheritance.arrayLength((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).tiles) orelse return Inheritance.none(JReturn_26)))) : (cell +%= 1) {
            const jrcl_N79761 = JavaRc.enter(); defer JavaRc.leave(jrcl_N79761);
            const kind: i32 = (Inheritance.at((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).tiles, cell) orelse return Inheritance.none(JReturn_26)).*;
            if ((kind > @as(i32, 0))) {
                continue;
            }
            var name: ?*String = null;
            if ((kind == GDDungeonGenerator.FLOOR)) {
                name = floor;
            } else if ((kind == GDDungeonGenerator.CORRIDOR)) {
                name = Inheritance.upcast(@TypeOf(name), (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).p(6)) orelse return Inheritance.none(JReturn_26)));
            } else if (((Inheritance.jx(Inheritance.call((objects orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "containsKey", .{ wall })) orelse return Inheritance.none(JReturn_26)) and ((Inheritance.jx((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).neighbors(cell)) orelse return Inheritance.none(JReturn_26)) != @as(i32, 0)))) {
                name = wall;
            } else if ((!clear and (Inheritance.jx(jcall_N80113: { const jcall_N80113_jo = objects; const jcall_N80113_ja = .{ (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).p(4)) orelse return Inheritance.none(JReturn_26)) }; break :jcall_N80113 Inheritance.call((jcall_N80113_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "containsKey", jcall_N80113_ja); }) orelse return Inheritance.none(JReturn_26)))) {
                name = Inheritance.upcast(@TypeOf(name), (Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).p(4)) orelse return Inheritance.none(JReturn_26)));
            } else {
                continue;
            }
            const item: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(GDDungeonGenerator.place(state, Inheritance.cast(?*GDExtensionObjectList, (Inheritance.jx(Inheritance.call((objects orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ name })) orelse return Inheritance.none(JReturn_26))), Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((images orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ name })) orelse return Inheritance.none(JReturn_26))), layer, (tile *% ((Inheritance.remainder(i32, cell, width) orelse return Inheritance.none(JReturn_26)))), (tile *% ((Inheritance.quotient(i32, cell, width) orelse return Inheritance.none(JReturn_26)))), tile, tile)) orelse return Inheritance.none(JReturn_26)));
            if ((kind == GDDungeonGenerator.CORRIDOR)) {
                _ = (Inheritance.jx(jcall_N80936: { const jcall_N80936_jo = JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "variables").*); const jcall_N80936_ja = .{ JavaRc.rd(Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "gdObject").*), String.literal("__DungeonGenerator.IsRoomEntrance"), Inheritance.box(@as(i32, (if ((Inheritance.jx((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).entrance(cell)) orelse return Inheritance.none(JReturn_26))) @as(i32, 1) else 0))) }; break :jcall_N80936 Inheritance.call((jcall_N80936_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "set", jcall_N80936_ja); }) orelse return Inheritance.none(JReturn_26));
            } else if (((kind == GDDungeonGenerator.FLOOR) and (Inheritance.jx(GDDungeonGenerator.enabled((Inheritance.jx((call orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).p(13)) orelse return Inheritance.none(JReturn_26)))) orelse return Inheritance.none(JReturn_26)))) {
                _ = (Inheritance.jx(jcall_N80819: { const jcall_N80819_jo = JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "variables").*); const jcall_N80819_ja = .{ JavaRc.rd(Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "gdObject").*), String.literal("__DungeonGenerator.Neighbors"), Inheritance.box(@as(i32, (Inheritance.jx((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).neighbors(cell)) orelse return Inheritance.none(JReturn_26)))) }; break :jcall_N80819 Inheritance.call((jcall_N80819_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "set", jcall_N80819_ja); }) orelse return Inheritance.none(JReturn_26));
            }
            }
        }
        return true;
    }
    

    // throws Exception
    pub fn place(state: ?*GDInstructionState, factory: ?*GDExtensionObjectList, image: ?*String, layer: ?*String, x: i32, y: i32, width: i32, height: i32) ?*GDGameLayer {
        const JReturn_29 = ?*GDGameLayer;
        const item: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(jcall_N81368: { const jcall_N81368_jo = factory; const jcall_N81368_ja = .{ state, x, y, layer, width, height, (if ((Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_29))) Inheritance.toObject(JavaRc.rd((jclinit_N81518: { if (Inheritance.initialize(GDObject)) return Inheritance.none(JReturn_29); break :jclinit_N81518 Inheritance.Declaring(GDObject, "NO_SHARED_FRAME").NO_SHARED_FRAME; }))) else Inheritance.toObject((Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).worldImage(image)) orelse return Inheritance.none(JReturn_29)))) }; break :jcall_N81368 Inheritance.call((jcall_N81368_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "createSized", jcall_N81368_ja); }) orelse return Inheritance.none(JReturn_29)));
        _ = (Inheritance.jx((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).setTextGeometry(width, height)) orelse return Inheritance.none(JReturn_29));
        _ = value_N81612: { const value_N81612_jo = item; const value_N81612_jv = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).cameraZoom(layer)) orelse return Inheritance.none(JReturn_29)); Inheritance.fieldPointer((value_N81612_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "viewZoom").* = value_N81612_jv; break :value_N81612 {}; };
        _ = value_N81683: { const value_N81683_jo = item; const value_N81683_jv = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).cameraLeft(layer)) orelse return Inheritance.none(JReturn_29)); Inheritance.fieldPointer((value_N81683_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "viewOriginX").* = value_N81683_jv; break :value_N81683 {}; };
        _ = value_N81754: { const value_N81754_jo = item; const value_N81754_jv = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).cameraTop(layer)) orelse return Inheritance.none(JReturn_29)); Inheritance.fieldPointer((value_N81754_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "viewOriginY").* = value_N81754_jv; break :value_N81754 {}; };
        return Inheritance.upcast(?*GDGameLayer, item);
    }
};

