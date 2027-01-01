// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Arrays = @import("java/util/Arrays.zig").Arrays;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const System = @import("java/lang/System.zig").System;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;

// One editable square-tile layer, with shared visual and platform state. 
pub const GDMutableGrid = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDMutableGrid";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    columns: i32 = 0,
    rows: i32 = 0,
    size: i32 = 0,
    stride: i32 = 0,
    ids: []i32 = &.{},
    source: []i32 = &.{},
    picture: []i32 = &.{},
    solid: []bool = &.{},
    bounds: []i32 = &.{},
    pub var EMPTY: ?*GDMutableGrid = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDMutableGrid.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDMutableGrid");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDMutableGrid");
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
        
        
        
        
        JavaRc.store(&this.ids, array_N65804: { const array_N65804_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65804_array, 0); break :array_N65804 array_N65804_array; });
        JavaRc.store(&this.source, array_N65858: { const array_N65858_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65858_array, 0); break :array_N65858 array_N65858_array; });
        JavaRc.store(&this.picture, array_N65912: { const array_N65912_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65912_array, 0); break :array_N65912 array_N65912_array; });
        JavaRc.store(&this.solid, array_N65966: { const array_N65966_array = Inheritance.allocateArray(bool, @intCast(0)) catch unreachable; @memset(array_N65966_array, false); break :array_N65966 array_N65966_array; });
        JavaRc.store(&this.bounds, array_N66020: { const array_N66020_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66020_array, 0); break :array_N66020 array_N66020_array; });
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
    

    pub fn create7(map: ?*GDGameLayer, resource: ?*String, columns: i32, rows: i32, size: i32, cells: ?*String, collision: ?*String) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit7(map, resource, columns, rows, size, cells, collision);
        return this;
    }

    pub fn jinit7(this: *Self, map: ?*GDGameLayer, resource: ?*String, columns: i32, rows: i32, size: i32, cells: ?*String, collision: ?*String) void {
        _ = &this;
        this.initFields();
        this.columns = columns;
        this.rows = rows;
        this.size = size;
        const image: ?*Image = Inheritance.upcast(?*Image, (Inheritance.jx(GDWorldImage.load(resource)) orelse return));
        this.stride = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
        JavaRc.store(&this.source, Inheritance.upcast(@TypeOf(this.source), array_N66341: { const array_N66341_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((this.stride *% (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return))) orelse return)) catch unreachable; @memset(array_N66341_array, 0); break :array_N66341 array_N66341_array; }));
        _ = (Inheritance.jx(jcall_N66409: { const jcall_N66409_jo = image; const jcall_N66409_ja = .{ JavaRc.rd(this.source), 0, this.stride, 0, 0, this.stride, (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return) }; break :jcall_N66409 Inheritance.call((jcall_N66409_jo orelse { Inheritance.raiseNull(); return; }), "getRGB", jcall_N66409_ja); }) orelse return);
        JavaRc.store(&this.solid, Inheritance.upcast(@TypeOf(this.solid), array_N66546: { const array_N66546_array = Inheritance.allocateArray(bool, (Inheritance.arraySize(((Inheritance.quotient(i32, this.stride, size) orelse return) *% ((Inheritance.quotient(i32, (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return), size) orelse return)))) orelse return)) catch unreachable; @memset(array_N66546_array, false); break :array_N66546 array_N66546_array; }));
        for ((Inheritance.notNull((Inheritance.jx(Inheritance.call((collision orelse { Inheritance.raiseNull(); return; }), "split", .{ String.literal(",") })) orelse return)) orelse return)) |token| {
            const jrcl_N66653 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66653);
            _ = JavaRc.rd(token);
            if (!(Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((token orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                (Inheritance.at(JavaRc.rd(this.solid), (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava((Inheritance.jx(Inheritance.call((token orelse { Inheritance.raiseNull(); return; }), "trim", .{  })) orelse return), 10)) orelse return)) orelse return).* = true;
            }
        }
        JavaRc.store(&this.picture, Inheritance.upcast(@TypeOf(this.picture), array_N66889: { const array_N66889_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((((columns *% rows) *% size) *% size)) orelse return)) catch unreachable; @memset(array_N66889_array, 0); break :array_N66889 array_N66889_array; }));
        const tokens: []?*String = (Inheritance.jx(Inheritance.call((cells orelse { Inheritance.raiseNull(); return; }), "split", .{ String.literal(",") })) orelse return);
        if (((Inheritance.arrayLength(tokens) orelse return) != (columns *% rows))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Bad grid length") })) orelse return)); return; }
        }
        JavaRc.store(&this.ids, Inheritance.upcast(@TypeOf(this.ids), array_N67162: { const array_N67162_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(tokens) orelse return)) orelse return)) catch unreachable; @memset(array_N67162_array, 0); break :array_N67162 array_N67162_array; }));
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength(this.ids) orelse return))) : (i +%= 1) {
            const jrcl_N67203 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67203);
            _ = value_N67215: { const value_N67215_ja = JavaRc.rd(this.ids); const value_N67215_ji = i; const value_N67215_jv = (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(JavaRc.rd((Inheritance.at(tokens, i) orelse return).*), 10)) orelse return); (Inheritance.at(value_N67215_ja, value_N67215_ji) orelse return).* = value_N67215_jv; break :value_N67215 {}; };
            _ = (Inheritance.jx(this.copyCell(i)) orelse return);
            }
        }
        _ = this.rebuild(map);
    }
    

    pub fn copyCell(self: *Self, at_: i32) void {
        const id_: i32 = (Inheritance.at(self.ids, at_) orelse return).*;
        const across: i32 = (Inheritance.quotient(i32, self.stride, self.size) orelse return);
        const from: i32 = (((((Inheritance.quotient(i32, id_, across) orelse return) *% self.stride) +% (Inheritance.remainder(i32, id_, across) orelse return))) *% self.size);
        const width: i32 = (self.columns *% self.size);
        const to: i32 = (((((Inheritance.quotient(i32, at_, self.columns) orelse return) *% width) +% (Inheritance.remainder(i32, at_, self.columns) orelse return))) *% self.size);
        {
            var y: i32 = 0;
            while ((y < self.size)) : (y +%= 1) {
            const jrcl_N68171 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68171);
            if ((id_ < @as(i32, 0))) {
                _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.picture), (to +% (y *% width)), ((to +% (y *% width)) +% self.size), 0 })) orelse return);
            } else {
                _ = (Inheritance.jx(Inheritance.arraycopy(JavaRc.rd(self.source), (from +% (y *% self.stride)), JavaRc.rd(self.picture), (to +% (y *% width)), self.size)) orelse return);
            }
            }
        }
    }
    

    pub fn rebuild(self: *Self, map: ?*GDGameLayer) void {
        _ = (Inheritance.jx((JavaRc.rd((Inheritance.at(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "worldImage").*, 0) orelse return).*) orelse { Inheritance.raiseNull(); return; }).setFrame(JavaRc.rd(self.picture))) orelse return);
        const rectangles: []i32 = array_N68772: { const array_N68772_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(((Inheritance.arrayLength(self.ids) orelse return) *% @as(i32, 4))) orelse return)) catch unreachable; @memset(array_N68772_array, 0); break :array_N68772 array_N68772_array; };
        var used: i32 = 0;
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength(self.ids) orelse return))) : (i +%= 1) {
            const jrcl_N68877 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68877);
            const id_: i32 = (Inheritance.at(self.ids, i) orelse return).*;
            if (((id_ < @as(i32, 0)) or !(Inheritance.at(self.solid, id_) orelse return).*)) {
                continue;
            }
            const x: i32 = (Inheritance.remainder(i32, i, self.columns) orelse return);
            const y: i32 = (Inheritance.quotient(i32, i, self.columns) orelse return);
            const left: i32 = (Inheritance.quotient(i32, (x *% Inheritance.fieldPointer((Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*), self.columns) orelse return);
            const top: i32 = (Inheritance.quotient(i32, (y *% Inheritance.fieldPointer((Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*), self.rows) orelse return);
            (Inheritance.at(rectangles, value_N69387: { const value_N69387_value = used; used +%= 1; break :value_N69387 value_N69387_value; }) orelse return).* = left;
            (Inheritance.at(rectangles, value_N69442: { const value_N69442_value = used; used +%= 1; break :value_N69442 value_N69442_value; }) orelse return).* = top;
            (Inheritance.at(rectangles, value_N69497: { const value_N69497_value = used; used +%= 1; break :value_N69497 value_N69497_value; }) orelse return).* = ((Inheritance.quotient(i32, (((x +% @as(i32, 1))) *% Inheritance.fieldPointer((Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*), self.columns) orelse return) -% left);
            (Inheritance.at(rectangles, value_N69650: { const value_N69650_value = used; used +%= 1; break :value_N69650 value_N69650_value; }) orelse return).* = ((Inheritance.quotient(i32, (((y +% @as(i32, 1))) *% Inheritance.fieldPointer((Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*), self.rows) orelse return) -% top);
            }
        }
        JavaRc.store(&self.bounds, Inheritance.upcast(@TypeOf(self.bounds), (Inheritance.jx(Inheritance.callStatic(Arrays, "copyOf", .{ rectangles, used })) orelse return)));
        _ = value_N69956: { const value_N69956_jo = map; const value_N69956_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N69956_jo.?, "tileSurfaces").*), Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "tileSurfaces").*), (Inheritance.jx(Inheritance.callStatic(Arrays, "copyOf", .{ JavaRc.rd(self.bounds), (Inheritance.arrayLength(self.bounds) orelse return) })) orelse return))); JavaRc.store(&Inheritance.fieldPointer((value_N69956_jo orelse { Inheritance.raiseNull(); return; }), "tileSurfaces").*, value_N69956_jv); break :value_N69956 {}; };
        {
            var r: i32 = 0;
            while ((r < used)) : (r = (r +% @as(i32, 4))) {
            (Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "tileSurfaces").*), (r +% @as(i32, 2))) orelse return).* = ((Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "tileSurfaces").*), (r +% @as(i32, 2))) orelse return).* +% (Inheritance.at(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "tileSurfaces").*, r) orelse return).*);
            (Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "tileSurfaces").*), (r +% @as(i32, 3))) orelse return).* = ((Inheritance.at(JavaRc.rd(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "tileSurfaces").*), (r +% @as(i32, 3))) orelse return).* +% (Inheritance.at(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "tileSurfaces").*, (r +% @as(i32, 1))) orelse return).*);
            }
        }
    }
    

    pub fn at(self: *Self, map: ?*GDGameLayer, cursor: ?*GDGameLayer) i32 {
        const JReturn_10 = i32;
        const x: i32 = ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((cursor orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).CenterX()) orelse return Inheritance.none(JReturn_10)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).X()) orelse return Inheritance.none(JReturn_10)));
        const y: i32 = ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((cursor orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).CenterY()) orelse return Inheritance.none(JReturn_10)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).Y()) orelse return Inheritance.none(JReturn_10)));
        if (((((x < @as(i32, 0)) or (y < @as(i32, 0))) or (x >= Inheritance.fieldPointer((Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "width").*)) or (y >= Inheritance.fieldPointer((Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "height").*))) {
            return -1;
        }
        return ((((Inheritance.quotient(i32, (y *% self.rows), Inheritance.fieldPointer((Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "height").*) orelse return Inheritance.none(JReturn_10))) *% self.columns) +% (Inheritance.quotient(i32, (x *% self.columns), Inheritance.fieldPointer((Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "width").*) orelse return Inheritance.none(JReturn_10)));
    }
    

    pub fn id(self: *Self, cell: i32) i32 {
        const JReturn_11 = i32;
        return (if (((cell < @as(i32, 0)) or (cell >= (Inheritance.arrayLength(self.ids) orelse return Inheritance.none(JReturn_11))))) -1 else (Inheritance.at(self.ids, cell) orelse return Inheritance.none(JReturn_11)).*);
    }
    

    pub fn set(self: *Self, map: ?*GDGameLayer, cell: i32, value: i32) void {
        if ((((((cell < @as(i32, 0)) or (cell >= (Inheritance.arrayLength(self.ids) orelse return))) or (value < -1)) or (value >= (Inheritance.arrayLength(self.solid) orelse return))) or ((Inheritance.at(self.ids, cell) orelse return).* == value))) {
            return;
        }
        (Inheritance.at(JavaRc.rd(self.ids), cell) orelse return).* = value;
        _ = (Inheritance.jx(self.copyCell(cell)) orelse return);
        _ = self.rebuild(map);
    }
    

    // throws Exception
    pub fn snap(self: *Self, map: ?*GDGameLayer, cursor: ?*GDGameLayer, cell: i32) void {
        if ((cell < @as(i32, 0))) {
            return;
        }
        const x: i32 = ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).X()) orelse return) +% (Inheritance.quotient(i32, ((((@as(i32, 2) *% ((Inheritance.remainder(i32, cell, self.columns) orelse return))) +% @as(i32, 1))) *% Inheritance.fieldPointer((Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*), ((@as(i32, 2) *% self.columns))) orelse return));
        const y: i32 = ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Y()) orelse return) +% (Inheritance.quotient(i32, ((((@as(i32, 2) *% ((Inheritance.quotient(i32, cell, self.columns) orelse return))) +% @as(i32, 1))) *% Inheritance.fieldPointer((Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*), ((@as(i32, 2) *% self.rows))) orelse return));
        _ = (Inheritance.jx(jcall_N72225: { const jcall_N72225_jo = cursor; const jcall_N72225_ja = .{ (x -% @divTrunc(Inheritance.fieldPointer((Inheritance.fieldPointer((cursor orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*, @as(i32, 2))), (y -% @divTrunc(Inheritance.fieldPointer((Inheritance.fieldPointer((cursor orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*, @as(i32, 2))), (Inheritance.jx(Inheritance.call((cursor orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N72225 (jcall_N72225_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N72225_ja[0], jcall_N72225_ja[1], jcall_N72225_ja[2]); }) orelse return);
        _ = (cursor orelse { Inheritance.raiseNull(); return; }).updateGDObject(0);
    }
};

