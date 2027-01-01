// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Arrays = @import("java/util/Arrays.zig").Arrays;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

// Projects the imported Tiled layers and per-cell animation sequences. 
pub const GDTiledScene = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDTiledScene";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    maps: ?*HashMap = null,
    atlas: []i32 = &.{},
    frame: []i32 = &.{},
    stride: i32 = 0,
    width: i32 = 0,
    height: i32 = 0,
    fps: f64 = 0.0,
    elapsed: f64 = 0.0,
    lastIndex: i32 = 0,
    lastMode: ?*String = null,
    lastFile: ?*String = null,
    lastFrame: i32 = 0,
    tick: i32 = 0,
    file: ?*String = null,
    mode: ?*String = null,
    index: i32 = 0,
    speed: f64 = 0.0,
    pub var EMPTY: ?*GDTiledScene = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDTiledScene.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDTiledScene");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDTiledScene");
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
        JavaRc.store(&this.maps, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.atlas, array_N66618: { const array_N66618_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66618_array, 0); break :array_N66618 array_N66618_array; });
        JavaRc.store(&this.frame, array_N66672: { const array_N66672_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66672_array, 0); break :array_N66672 array_N66672_array; });
        
        
        
        
        
        this.lastIndex = -1;
        JavaRc.store(&this.lastMode, String.literal(""));
        JavaRc.store(&this.lastFile, String.literal(""));
        this.lastFrame = -1;
        
        JavaRc.store(&this.file, String.literal(""));
        JavaRc.store(&this.mode, String.literal(""));
        
        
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
    

    pub fn create5(file: ?*String, mode: ?*String, index: i32, fps: f64, speed: f64) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit5(file, mode, index, fps, speed);
        return this;
    }

    pub fn jinit5(this: *Self, file: ?*String, mode: ?*String, index: i32, fps: f64, speed: f64) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.file, file);
        JavaRc.store(&this.mode, mode);
        this.index = index;
        this.fps = fps;
        this.speed = speed;
    }
    

    // throws Exception
    pub fn add(self: *Self, file: ?*String, texture: ?*String, w: i32, h: i32, tileSize: i32, animated: bool, layers: []?*String) void {
        if (((Inheritance.arrayLength(self.atlas) orelse return) == @as(i32, 0))) {
            const source: ?*Image = Inheritance.upcast(?*Image, (Inheritance.jx(GDWorldImage.load(texture)) orelse return));
            self.stride = (Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
            JavaRc.store(&self.atlas, Inheritance.upcast(@TypeOf(self.atlas), array_N67677: { const array_N67677_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((self.stride *% (Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return))) orelse return)) catch unreachable; @memset(array_N67677_array, 0); break :array_N67677 array_N67677_array; }));
            _ = (Inheritance.jx(jcall_N67745: { const jcall_N67745_jo = source; const jcall_N67745_ja = .{ JavaRc.rd(self.atlas), 0, self.stride, 0, 0, self.stride, (Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return) }; break :jcall_N67745 Inheritance.call((jcall_N67745_jo orelse { Inheritance.raiseNull(); return; }), "getRGB", jcall_N67745_ja); }) orelse return);
            self.width = w;
            self.height = h;
            JavaRc.store(&self.frame, Inheritance.upcast(@TypeOf(self.frame), array_N67954: { const array_N67954_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((w *% h)) orelse return)) catch unreachable; @memset(array_N67954_array, 0); break :array_N67954 array_N67954_array; }));
        }
        if (((self.width != w) or (self.height != h))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Inconsistent map size "), file) })) orelse return)); return; }
        }
        _ = Inheritance.cast(?*MapData, jcall_N68136: { const jcall_N68136_jo = JavaRc.rd(self.maps); const jcall_N68136_ja = .{ file, (Inheritance.jx(MapData.create3(tileSize, animated, layers)) orelse return) }; break :jcall_N68136 Inheritance.call((jcall_N68136_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N68136_ja); });
    }
    

    pub fn update(self: *Self, image: ?*GDWorldImage, milliseconds: i64) void {
        const map: ?*MapData = Inheritance.upcast(?*MapData, Inheritance.cast(?*MapData, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.maps) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(self.file) })) orelse return)));
        if (Object.isNull(map)) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Unknown Tiled map "), JavaRc.rd(self.file)) })) orelse return)); return; }
        }
        if ((((map orelse { Inheritance.raiseNull(); return; }).animated and (self.speed > @as(f64, @floatFromInt(@as(i32, 0))))) and (self.fps > @as(f64, @floatFromInt(@as(i32, 0)))))) {
            self.elapsed = (self.elapsed + (((@as(f64, @floatFromInt(milliseconds)) * @as(f64, 0.001)) * self.fps) * self.speed));
            const frames: i32 = Inheritance.toInteger(i32, self.elapsed);
            self.tick = (self.tick +% frames);
            self.elapsed = (self.elapsed - @as(f64, @floatFromInt(frames)));
        }
        if (((((self.tick == self.lastFrame) and (self.index == self.lastIndex)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.mode) orelse { Inheritance.raiseNull(); return; }), "equals", .{ JavaRc.rd(self.lastMode) })) orelse return)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.file) orelse { Inheritance.raiseNull(); return; }), "equals", .{ JavaRc.rd(self.lastFile) })) orelse return))) {
            return;
        }
        _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.frame), 0 })) orelse return);
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength((map orelse { Inheritance.raiseNull(); return; }).layers) orelse return))) : (i +%= 1) {
            const jrcl_N69170 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69170);
            const layer: []i32 = JavaRc.rd((Inheritance.at(JavaRc.rd((map orelse { Inheritance.raiseNull(); return; }).layers), i) orelse return).*);
            if ((if ((Inheritance.jx(Inheritance.call(String.literal("index").?, "equals", .{ JavaRc.rd(self.mode) })) orelse return)) (i != self.index) else ((Inheritance.jx(Inheritance.call(String.literal("visible").?, "equals", .{ JavaRc.rd(self.mode) })) orelse return) and ((Inheritance.at(layer, 0) orelse return).* == @as(i32, 0))))) {
                continue;
            }
            const size: i32 = (map orelse { Inheritance.raiseNull(); return; }).tileSize;
            var offset: i32 = 1;
            while ((offset < (Inheritance.arrayLength(layer) orelse return))) {
                const x: i32 = (Inheritance.at(layer, value_N69541: { const value_N69541_value = offset; offset +%= 1; break :value_N69541 value_N69541_value; }) orelse return).*;
                const y: i32 = (Inheritance.at(layer, value_N69607: { const value_N69607_value = offset; offset +%= 1; break :value_N69607 value_N69607_value; }) orelse return).*;
                const flags: i32 = (Inheritance.at(layer, value_N69673: { const value_N69673_value = offset; offset +%= 1; break :value_N69673 value_N69673_value; }) orelse return).*;
                const count: i32 = (Inheritance.at(layer, value_N69739: { const value_N69739_value = offset; offset +%= 1; break :value_N69739 value_N69739_value; }) orelse return).*;
                const sample: i32 = (offset +% (Inheritance.callStatic(Math, "floorMod", .{ self.tick, count }) *% @as(i32, 2)));
                const u: i32 = (Inheritance.at(layer, sample) orelse return).*;
                const v: i32 = (Inheritance.at(layer, (sample +% @as(i32, 1))) orelse return).*;
                offset = (offset +% (count *% @as(i32, 2)));
                {
                    var dy: i32 = 0;
                    while ((dy < size)) : (dy +%= 1) {
                    if ((((y +% dy) < @as(i32, 0)) or ((y +% dy) >= self.height))) {
                        continue;
                    }
                    const iy: i32 = (if ((((flags & @as(i32, 2))) == @as(i32, 0))) dy else ((size -% @as(i32, 1)) -% dy));
                    {
                        var dx: i32 = 0;
                        while ((dx < size)) : (dx +%= 1) {
                        if ((((x +% dx) < @as(i32, 0)) or ((x +% dx) >= self.width))) {
                            continue;
                        }
                        const ix: i32 = (if ((((flags & @as(i32, 4))) == @as(i32, 0))) dx else ((size -% @as(i32, 1)) -% dx));
                        const pixel: i32 = (if ((((flags & @as(i32, 1))) == @as(i32, 0))) (Inheritance.at(self.atlas, (((((v +% iy)) *% self.stride) +% u) +% ix)) orelse return).* else (Inheritance.at(self.atlas, (((((v +% ix)) *% self.stride) +% u) +% iy)) orelse return).*);
                        if ((Inheritance.shifted(.unsigned, i32, pixel, 24) != @as(i32, 0))) {
                            (Inheritance.at(JavaRc.rd(self.frame), (((((y +% dy)) *% self.width) +% x) +% dx)) orelse return).* = pixel;
                        }
                        }
                    }
                    }
                }
            }
            }
        }
        self.lastFrame = self.tick;
        self.lastIndex = self.index;
        JavaRc.store(&self.lastMode, self.mode);
        JavaRc.store(&self.lastFile, self.file);
        _ = (image orelse { Inheritance.raiseNull(); return; }).setFrame(JavaRc.rd(self.frame));
    }
    pub const MapData = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.MapData";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        layers: [][]i32 = &.{},
        animated: bool = false,
        tileSize: i32 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
    }
        

        pub fn create3(tileSize: i32, animated: bool, layers: []?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(tileSize, animated, layers);
            return this;
        }

        pub fn jinit3(this: *Self1, tileSize: i32, animated: bool, layers: []?*String) void {
            _ = &this;
            this.initFields();
            this.tileSize = tileSize;
            this.animated = animated;
            JavaRc.store(&this.layers, Inheritance.upcast(@TypeOf(this.layers), array_N65910: { const array_N65910_array = Inheritance.allocateArray([]i32, (Inheritance.arraySize((Inheritance.arrayLength(layers) orelse return)) orelse return)) catch unreachable; @memset(array_N65910_array, &.{}); break :array_N65910 array_N65910_array; }));
            {
                var i: i32 = 0;
                while ((i < (Inheritance.arrayLength(layers) orelse return))) : (i +%= 1) {
                const jrcl_N65954 = JavaRc.enter(); defer JavaRc.leave(jrcl_N65954);
                const tokens: []?*String = (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(layers, i) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "split", .{ String.literal(",") })) orelse return);
                JavaRc.store(&(Inheritance.at(JavaRc.rd(this.layers), i) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd(this.layers), i) orelse return).*), array_N66093: { const array_N66093_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(tokens) orelse return)) orelse return)) catch unreachable; @memset(array_N66093_array, 0); break :array_N66093 array_N66093_array; }));
                {
                    var k: i32 = 0;
                    while ((k < (Inheritance.arrayLength(tokens) orelse return))) : (k +%= 1) {
                    const jrcl_N66134 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66134);
                    _ = value_N66146: { const value_N66146_ja = JavaRc.rd((Inheritance.at(JavaRc.rd(this.layers), i) orelse return).*); const value_N66146_ji = k; const value_N66146_jv = (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava(JavaRc.rd((Inheritance.at(tokens, k) orelse return).*), 10)) orelse return); (Inheritance.at(value_N66146_ja, value_N66146_ji) orelse return).* = value_N66146_jv; break :value_N66146 {}; };
                    }
                }
                }
            }
        }
    };
};

