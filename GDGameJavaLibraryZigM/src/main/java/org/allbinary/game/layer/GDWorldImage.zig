// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const System = @import("java/lang/System.zig").System;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

// Unscaled single-frame scene images, projected around the sprite center. 
pub const GDWorldImage = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDWorldImage";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    source: ?*Image = null,
    width: i32 = 0,
    height: i32 = 0,
    original: []i32 = &.{},
    suppliedFrame: bool = false,
    rotated: []i32 = &.{},
    lastWidth: i32 = 0,
    lastHeight: i32 = 0,
    lastAngle: i32 = 0,
    panelPixels: []i32 = &.{},
    panelWidth: i32 = 0,
    panelHeight: i32 = 0,
    panelBorders: []i32 = &.{},
    tiledPanel: bool = false,
    lastAlpha: i32 = 0,
    translucent: []?*Image = &.{},
    repeated: []?*Image = &.{},
    lastTint: i32 = 0,
    pub var loader: ?*Source = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&loader, (Inheritance.jx(Source.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDWorldImage");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDWorldImage");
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
        
        
        
        JavaRc.store(&this.original, array_N65743: { const array_N65743_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65743_array, 0); break :array_N65743 array_N65743_array; });
        
        JavaRc.store(&this.rotated, array_N66279: { const array_N66279_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66279_array, 0); break :array_N66279 array_N66279_array; });
        
        
        this.lastAngle = -1;
        JavaRc.store(&this.panelPixels, array_N70672: { const array_N70672_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N70672_array, 0); break :array_N70672 array_N70672_array; });
        
        
        JavaRc.store(&this.panelBorders, array_N70778: { const array_N70778_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N70778_array, 0); break :array_N70778 array_N70778_array; });
        
        this.lastAlpha = 255;
        JavaRc.store(&this.translucent, array_N72616: { const array_N72616_array = Inheritance.allocateArray(?*Image, @intCast(0)) catch unreachable; @memset(array_N72616_array, null); break :array_N72616 array_N72616_array; });
        JavaRc.store(&this.repeated, array_N73551: { const array_N73551_array = Inheritance.allocateArray(?*Image, @intCast(0)) catch unreachable; @memset(array_N73551_array, null); break :array_N73551 array_N73551_array; });
        this.lastTint = @as(i32, @bitCast(@as(u32, 0xffffffff)));
    }
    

    pub fn setFrame(self: *Self, pixels: []i32) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        if (((Inheritance.arrayLength(pixels) orelse return) != (self.width *% self.height))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Incorrect frame dimensions") })) orelse return)); return; }
        }
        if (((Inheritance.arrayLength(self.original) orelse return) != (Inheritance.arrayLength(pixels) orelse return))) {
            JavaRc.store(&self.original, Inheritance.upcast(@TypeOf(self.original), array_N66011: { const array_N66011_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(pixels) orelse return)) orelse return)) catch unreachable; @memset(array_N66011_array, 0); break :array_N66011 array_N66011_array; }));
        }
        _ = (Inheritance.jx(Inheritance.arraycopy(pixels, 0, JavaRc.rd(self.original), 0, (Inheritance.arrayLength(pixels) orelse return))) orelse return);
        self.suppliedFrame = true;
        self.lastAngle = -1;
    }
    

    pub fn install(loader_: ?*Source) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDWorldImage.loader, Inheritance.upcast(@TypeOf(GDWorldImage.loader), loader_));
    }
    

    // throws Exception
    pub fn load(resource: ?*String) ?*Image {
        const JReturn_4 = ?*Image;
        if (Self.jclinit()) return Inheritance.none(?*Image);
        return Inheritance.upcast(?*Image, (JavaRc.rd(GDWorldImage.loader) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).load(resource));
    }
    

    pub fn create1__String(resource: ?*String) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1__String(resource);
        return this;
    }

    pub fn jinit1__String(this: *Self, resource: ?*String) void {
        _ = &this;
        this.initFields();
        JavaRc.store(&this.source, Inheritance.upcast(@TypeOf(this.source), (Inheritance.jx(GDWorldImage.load(resource)) orelse return)));
        this.width = (Inheritance.jx(Inheritance.call((JavaRc.rd(this.source) orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
        this.height = (Inheritance.jx(Inheritance.call((JavaRc.rd(this.source) orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return);
    }
    

    pub fn getSource(self: *Self) ?*Image {
        return Inheritance.upcast(?*Image, JavaRc.rd(self.source));
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__Image(image: ?*Image) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1__Image(image);
        return this;
    }

    pub fn jinit1__Image(this: *Self, image: ?*Image) void {
        _ = &this;
        this.initFields();
        JavaRc.store(&this.source, image);
        this.width = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
        this.height = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return);
    }
    

    pub fn filter(self: *Self, @"type": ?*String, amount: i32, color: i32) ?*GDWorldImage {
        const JReturn_8 = ?*GDWorldImage;
        const pixels: []i32 = array_N67327: { const array_N67327_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((self.width *% self.height)) orelse return Inheritance.none(JReturn_8))) catch unreachable; @memset(array_N67327_array, 0); break :array_N67327 array_N67327_array; };
        const result: []i32 = array_N67419: { const array_N67419_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(pixels) orelse return Inheritance.none(JReturn_8))) orelse return Inheritance.none(JReturn_8))) catch unreachable; @memset(array_N67419_array, 0); break :array_N67419 array_N67419_array; };
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.source) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "getRGB", .{ pixels, 0, self.width, 0, 0, self.width, self.height })) orelse return Inheritance.none(JReturn_8));
        const size: i32 = Inheritance.larger(i32, @as(i32, 1), Inheritance.smaller(i32, amount, Inheritance.larger(i32, self.width, self.height)));
        const pixelate: bool = (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "equals", .{ String.literal("Pixelate") })) orelse return Inheritance.none(JReturn_8));
        {
            var y: i32 = 0;
            while ((y < self.height)) : (y +%= 1) {
            {
                var x: i32 = 0;
                while ((x < self.width)) : (x +%= 1) {
                const index: i32 = ((y *% self.width) +% x);
                if (pixelate) {
                    const sx: i32 = Inheritance.smaller(i32, (self.width -% @as(i32, 1)), (((Inheritance.quotient(i32, x, size) orelse return Inheritance.none(JReturn_8)) *% size) +% @divTrunc(size, @as(i32, 2))));
                    const sy: i32 = Inheritance.smaller(i32, (self.height -% @as(i32, 1)), (((Inheritance.quotient(i32, y, size) orelse return Inheritance.none(JReturn_8)) *% size) +% @divTrunc(size, @as(i32, 2))));
                    (Inheritance.at(result, index) orelse return Inheritance.none(JReturn_8)).* = (Inheritance.at(pixels, ((sy *% self.width) +% sx)) orelse return Inheritance.none(JReturn_8)).*;
                } else {
                    (Inheritance.at(result, index) orelse return Inheritance.none(JReturn_8)).* = (Inheritance.at(pixels, index) orelse return Inheritance.none(JReturn_8)).*;
                    if (((Inheritance.shifted(.unsigned, i32, (Inheritance.at(pixels, index) orelse return Inheritance.none(JReturn_8)).*, 24)) > @as(i32, 0))) {
                        continue;
                    }
                    {
                        var row: i32 = Inheritance.larger(i32, @as(i32, 0), (y -% size));
                        while ((row <= Inheritance.smaller(i32, (self.height -% @as(i32, 1)), (y +% size)))) : (row +%= 1) {
                        {
                            var col: i32 = Inheritance.larger(i32, @as(i32, 0), (x -% size));
                            while ((col <= Inheritance.smaller(i32, (self.width -% @as(i32, 1)), (x +% size)))) : (col +%= 1) {
                            if (((((((col -% x)) *% ((col -% x))) +% (((row -% y)) *% ((row -% y)))) <= (size *% size)) and ((Inheritance.shifted(.unsigned, i32, (Inheritance.at(pixels, ((row *% self.width) +% col)) orelse return Inheritance.none(JReturn_8)).*, 24)) > @as(i32, 0)))) {
                                (Inheritance.at(result, index) orelse return Inheritance.none(JReturn_8)).* = color;
                                break;
                            }
                            }
                        }
                        if (((Inheritance.at(result, index) orelse return Inheritance.none(JReturn_8)).* == color)) {
                            break;
                        }
                        }
                    }
                }
                }
            }
            }
        }
        return Inheritance.callStatic(GDWorldImage, "create1", .{ (Inheritance.jx(Inheritance.callStatic(Image, "createRGBImage", .{ result, self.width, self.height, true })) orelse return Inheritance.none(JReturn_8)) });
    }
    

    pub fn panelCoordinate(position: i32, span: i32, sourceSpan: i32, start: i32, end: i32, tiled: bool) i32 {
        const JReturn_13 = i32;
        if (Self.jclinit()) return Inheritance.none(i32);
        const first: i32 = Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, start, Inheritance.smaller(i32, sourceSpan, span)));
        const last: i32 = Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, end, (Inheritance.smaller(i32, sourceSpan, span) -% first)));
        if ((position < first)) {
            return position;
        }
        if ((position >= (span -% last))) {
            return (sourceSpan -% ((span -% position)));
        }
        const center: i32 = ((sourceSpan -% first) -% last);
        if ((center <= @as(i32, 0))) {
            return Inheritance.smaller(i32, first, (sourceSpan -% @as(i32, 1)));
        }
        return (first +% ((if (tiled) (Inheritance.remainder(i32, ((position -% first)), center) orelse return Inheritance.none(JReturn_13)) else (Inheritance.quotient(i32, (((position -% first)) *% center), (((span -% first) -% last))) orelse return Inheritance.none(JReturn_13)))));
    }
    

    pub fn panel(self: *Self, graphics: ?*Graphics, x: i32, y: i32, w: i32, h: i32, borders: []i32, tiled: bool) void {
        if ((((w <= @as(i32, 0)) or (h <= @as(i32, 0))) or ((@as(i64, w) *% @as(i64, h)) > @as(i64, @as(i64, 4194304))))) {
            return;
        }
        if (((((self.panelWidth != w) or (self.panelHeight != h)) or !Object.same(JavaRc.rd(self.panelBorders), borders)) or (self.tiledPanel != tiled))) {
            if (((Inheritance.arrayLength(self.original) orelse return) == @as(i32, 0))) {
                JavaRc.store(&self.original, Inheritance.upcast(@TypeOf(self.original), array_N71206: { const array_N71206_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((self.width *% self.height)) orelse return)) catch unreachable; @memset(array_N71206_array, 0); break :array_N71206 array_N71206_array; }));
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.source) orelse { Inheritance.raiseNull(); return; }), "getRGB", .{ JavaRc.rd(self.original), 0, self.width, 0, 0, self.width, self.height })) orelse return);
            }
            if (((Inheritance.arrayLength(self.panelPixels) orelse return) != (w *% h))) {
                JavaRc.store(&self.panelPixels, Inheritance.upcast(@TypeOf(self.panelPixels), array_N71471: { const array_N71471_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((w *% h)) orelse return)) catch unreachable; @memset(array_N71471_array, 0); break :array_N71471 array_N71471_array; }));
            }
            {
                var row: i32 = 0;
                while ((row < h)) : (row +%= 1) {
                const jrcl_N71521 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71521);
                const sy: i32 = (Inheritance.jx(GDWorldImage.panelCoordinate(row, h, self.height, (Inheritance.at(borders, 1) orelse return).*, (Inheritance.at(borders, 3) orelse return).*, tiled)) orelse return);
                {
                    var col: i32 = 0;
                    while ((col < w)) : (col +%= 1) {
                    const jrcl_N71679 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71679);
                    const sx: i32 = (Inheritance.jx(GDWorldImage.panelCoordinate(col, w, self.width, (Inheritance.at(borders, 0) orelse return).*, (Inheritance.at(borders, 2) orelse return).*, tiled)) orelse return);
                    (Inheritance.at(JavaRc.rd(self.panelPixels), ((row *% w) +% col)) orelse return).* = (Inheritance.at(self.original, ((sy *% self.width) +% sx)) orelse return).*;
                    }
                }
                }
            }
            self.panelWidth = w;
            self.panelHeight = h;
            JavaRc.store(&self.panelBorders, borders);
            self.tiledPanel = tiled;
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.panelPixels), 0, w, x, y, w, h, true });
    }
    

    pub fn tileImage(self: *Self, opacity: i32) ?*Image {
        const JReturn_17 = ?*Image;
        if ((opacity >= @as(i32, 255))) {
            return Inheritance.upcast(?*Image, JavaRc.rd(self.source));
        }
        if ((self.lastAlpha != opacity)) {
            const tinted: []i32 = array_N72787: { const array_N72787_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((self.width *% self.height)) orelse return Inheritance.none(JReturn_17))) catch unreachable; @memset(array_N72787_array, 0); break :array_N72787 array_N72787_array; };
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.source) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "getRGB", .{ tinted, 0, self.width, 0, 0, self.width, self.height })) orelse return Inheritance.none(JReturn_17));
            {
                var i: i32 = 0;
                while ((i < (Inheritance.arrayLength(tinted) orelse return Inheritance.none(JReturn_17)))) : (i +%= 1) {
                const alpha: i32 = @divTrunc(((Inheritance.shifted(.unsigned, i32, (Inheritance.at(tinted, i) orelse return Inheritance.none(JReturn_17)).*, 24)) *% opacity), @as(i32, 255));
                (Inheritance.at(tinted, i) orelse return Inheritance.none(JReturn_17)).* = ((((Inheritance.at(tinted, i) orelse return Inheritance.none(JReturn_17)).* & @as(i32, 0xffffff))) | ((alpha << 24)));
                }
            }
            JavaRc.store(&self.translucent, Inheritance.upcast(@TypeOf(self.translucent), Inheritance.arrayDupe(?*Image, &[_]?*Image{ Inheritance.upcast(?*Image, (Inheritance.jx(Inheritance.callStatic(Image, "createRGBImage", .{ tinted, self.width, self.height, true })) orelse return Inheritance.none(JReturn_17))) })));
            self.lastAlpha = opacity;
        }
        return Inheritance.upcast(?*Image, JavaRc.rd((Inheritance.at(self.translucent, 0) orelse return Inheritance.none(JReturn_17)).*));
    }
    

    pub fn repeatedTile(self: *Self) ?*Image {
        const JReturn_19 = ?*Image;
        if (((Inheritance.arrayLength(self.repeated) orelse return Inheritance.none(JReturn_19)) == @as(i32, 0))) {
            const width: i32 = ((Inheritance.quotient(i32, @as(i32, 256), self.width) orelse return Inheritance.none(JReturn_19)) *% self.width);
            const height: i32 = ((Inheritance.quotient(i32, @as(i32, 256), self.height) orelse return Inheritance.none(JReturn_19)) *% self.height);
            const sourcePixels: []i32 = array_N73846: { const array_N73846_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((self.width *% self.height)) orelse return Inheritance.none(JReturn_19))) catch unreachable; @memset(array_N73846_array, 0); break :array_N73846 array_N73846_array; };
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.source) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "getRGB", .{ sourcePixels, 0, self.width, 0, 0, self.width, self.height })) orelse return Inheritance.none(JReturn_19));
            const pixels: []i32 = array_N74046: { const array_N74046_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width *% height)) orelse return Inheritance.none(JReturn_19))) catch unreachable; @memset(array_N74046_array, 0); break :array_N74046 array_N74046_array; };
            {
                var y: i32 = 0;
                while ((y < height)) : (y +%= 1) {
                const jrcl_N74108 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74108);
                {
                    var x: i32 = 0;
                    while ((x < width)) : (x = (x +% self.width)) {
                    const jrcl_N74117 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74117);
                    _ = (Inheritance.jx(Inheritance.arraycopy(sourcePixels, (((Inheritance.remainder(i32, y, self.height) orelse return Inheritance.none(JReturn_19))) *% self.width), pixels, ((y *% width) +% x), self.width)) orelse return Inheritance.none(JReturn_19));
                    }
                }
                }
            }
            JavaRc.store(&self.repeated, Inheritance.upcast(@TypeOf(self.repeated), Inheritance.arrayDupe(?*Image, &[_]?*Image{ Inheritance.upcast(?*Image, (Inheritance.jx(Inheritance.callStatic(Image, "createRGBImage", .{ pixels, width, height, true })) orelse return Inheritance.none(JReturn_19))) })));
        }
        return Inheritance.upcast(?*Image, JavaRc.rd((Inheritance.at(self.repeated, 0) orelse return Inheritance.none(JReturn_19)).*));
    }
    

    pub fn tile(self: *Self, graphics: ?*Graphics, x: i32, y: i32, w: i32, h: i32, offsetX: i32, offsetY: i32, opacity: i32) void {
        if ((opacity <= @as(i32, 0))) {
            return;
        }
        const repeat: bool = ((((((!self.suppliedFrame and (opacity >= @as(i32, 255))) and (self.width > @as(i32, 0))) and (self.height > @as(i32, 0))) and (self.width <= @as(i32, 128))) and (self.height <= @as(i32, 128))) and ((@as(i64, w) *% @as(i64, h)) > (@as(i64, @as(i64, 256)) *% @as(i64, 256))));
        const tile_: ?*Image = Inheritance.upcast(?*Image, (if (self.suppliedFrame) JavaRc.rd(self.source) else (if (repeat) (Inheritance.jx(self.repeatedTile()) orelse return) else (Inheritance.jx(self.tileImage(opacity)) orelse return))));
        const tileWidth: i32 = (Inheritance.jx(Inheritance.call((tile_ orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
        const tileHeight: i32 = (Inheritance.jx(Inheritance.call((tile_ orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return);
        const left: i32 = Inheritance.larger(i32, x, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return));
        const top: i32 = Inheritance.larger(i32, y, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return));
        const right: i32 = Inheritance.smaller(i32, (x +% w), ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipWidth", .{  })) orelse return)));
        const bottom: i32 = Inheritance.smaller(i32, (y +% h), ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipHeight", .{  })) orelse return)));
        {
            var row: i32 = top;
            while ((row < bottom)) {
            const jrcl_N75685 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75685);
            const sy: i32 = Inheritance.callStatic(Math, "floorMod", .{ ((row -% y) +% offsetY), tileHeight });
            const rows: i32 = Inheritance.smaller(i32, (tileHeight -% sy), (bottom -% row));
            {
                var col: i32 = left;
                while ((col < right)) {
                const jrcl_N75914 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75914);
                const sx: i32 = Inheritance.callStatic(Math, "floorMod", .{ ((col -% x) +% offsetX), tileWidth });
                const columns: i32 = Inheritance.smaller(i32, (tileWidth -% sx), (right -% col));
                if (self.suppliedFrame) {
                    _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.original), ((sy *% tileWidth) +% sx), tileWidth, col, row, columns, rows, true })) orelse return);
                } else {
                    _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRegion", .{ tile_, sx, sy, columns, rows, 0, col, row, (Inheritance.Declaring(Graphics, "LEFT").LEFT | Inheritance.Declaring(Graphics, "TOP").TOP) })) orelse return);
                }
                col = (col +% columns);
                }
            }
            row = (row +% rows);
            }
        }
    }
    

    pub fn region(self: *Self, graphics: ?*Graphics, x: i32, y: i32, maskX: i32, maskY: i32, maskWidth: i32, maskHeight: i32) void {
        const left: i32 = Inheritance.larger(i32, x, maskX);
        const top: i32 = Inheritance.larger(i32, y, maskY);
        const right: i32 = Inheritance.smaller(i32, (x +% self.width), (maskX +% maskWidth));
        const bottom: i32 = Inheritance.smaller(i32, (y +% self.height), (maskY +% maskHeight));
        if (((left < right) and (top < bottom))) {
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRegion", .{ JavaRc.rd(self.source), (left -% x), (top -% y), (right -% left), (bottom -% top), 0, left, top, (Inheritance.Declaring(Graphics, "LEFT").LEFT | Inheritance.Declaring(Graphics, "TOP").TOP) })) orelse return);
        }
    }
    

    pub fn tint(pixel: i32, tint_: i32) i32 {
        if (Self.jclinit()) return Inheritance.none(i32);
        if ((tint_ == @as(i32, @as(i32, @bitCast(@as(u32, 0xffffffff)))))) {
            return pixel;
        }
        const alpha: i32 = @divTrunc(((Inheritance.shifted(.unsigned, i32, pixel, 24)) *% (Inheritance.shifted(.unsigned, i32, tint_, 24))), @as(i32, 255));
        const red: i32 = @divTrunc(((((pixel >> 16) & @as(i32, 255))) *% (((tint_ >> 16) & @as(i32, 255)))), @as(i32, 255));
        const green: i32 = @divTrunc(((((pixel >> 8) & @as(i32, 255))) *% (((tint_ >> 8) & @as(i32, 255)))), @as(i32, 255));
        const blue: i32 = @divTrunc((((pixel & @as(i32, 255))) *% ((tint_ & @as(i32, 255)))), @as(i32, 255));
        return ((((alpha << 24) | (red << 16)) | (green << 8)) | blue);
    }
    

    pub fn draw(self: *Self, graphics: ?*Graphics, x: i32, y: i32, angle: i32, w: i32, h: i32) void {
        _ = self.draw7(graphics, x, y, angle, w, h, @as(i32, @bitCast(@as(u32, 0xffffffff))));
    }
    

    pub fn draw7(self: *Self, graphics: ?*Graphics, x: i32, y: i32, angle: i32, w: i32, h: i32, tint_: i32) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        if (((w <= @as(i32, 0)) or (h <= @as(i32, 0)))) {
            return;
        }
        const heading: i32 = Inheritance.callStatic(Math, "floorMod", .{ angle, 360 });
        if (((((self.suppliedFrame and (heading == @as(i32, 0))) and (w == self.width)) and (h == self.height)) and (tint_ == @as(i32, @as(i32, @bitCast(@as(u32, 0xffffffff))))))) {
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.original), 0, w, x, y, w, h, true })) orelse return);
            return;
        }
        if ((!self.suppliedFrame and (((((((tint_ == @as(i32, @as(i32, @bitCast(@as(u32, 0xffffffff))))) and (heading == @as(i32, 0))) and (w == self.width)) and (h == self.height))) or ((@as(i64, w) *% @as(i64, h)) > @as(i64, 1048576)))))) {
            const left: i32 = Inheritance.larger(i32, x, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return));
            const top: i32 = Inheritance.larger(i32, y, (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return));
            const right: i32 = Inheritance.smaller(i32, (x +% self.width), ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipWidth", .{  })) orelse return)));
            const bottom: i32 = Inheritance.smaller(i32, (y +% self.height), ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipHeight", .{  })) orelse return)));
            if (((left < right) and (top < bottom))) {
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRegion", .{ JavaRc.rd(self.source), (left -% x), (top -% y), (right -% left), (bottom -% top), 0, left, top, (Inheritance.Declaring(Graphics, "LEFT").LEFT | Inheritance.Declaring(Graphics, "TOP").TOP) })) orelse return);
            }
            return;
        }
        const columns: i32 = (if ((heading == @as(i32, 0))) w else Inheritance.toInteger(i32, @ceil(Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt(w)), @as(f64, @floatFromInt(h)) }))));
        const rows: i32 = (if ((heading == @as(i32, 0))) h else columns);
        const drawX: i32 = (x +% @divTrunc(((w -% columns)), @as(i32, 2)));
        const drawY: i32 = (y +% @divTrunc(((h -% rows)), @as(i32, 2)));
        if ((((((drawX +% columns) <= (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return)) or ((drawY +% rows) <= (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return))) or (drawX >= ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipX", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipWidth", .{  })) orelse return)))) or (drawY >= ((Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipY", .{  })) orelse return) +% (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getClipHeight", .{  })) orelse return))))) {
            return;
        }
        if (((Inheritance.arrayLength(self.original) orelse return) == @as(i32, 0))) {
            JavaRc.store(&self.original, Inheritance.upcast(@TypeOf(self.original), array_N80898: { const array_N80898_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((self.width *% self.height)) orelse return)) catch unreachable; @memset(array_N80898_array, 0); break :array_N80898 array_N80898_array; }));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.source) orelse { Inheritance.raiseNull(); return; }), "getRGB", .{ JavaRc.rd(self.original), 0, self.width, 0, 0, self.width, self.height })) orelse return);
        }
        if (((Inheritance.arrayLength(self.rotated) orelse return) != (columns *% rows))) {
            JavaRc.store(&self.rotated, Inheritance.upcast(@TypeOf(self.rotated), array_N81163: { const array_N81163_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((columns *% rows)) orelse return)) catch unreachable; @memset(array_N81163_array, 0); break :array_N81163 array_N81163_array; }));
        }
        if (((((self.lastAngle != heading) or (self.lastWidth != w)) or (self.lastHeight != h)) or (self.lastTint != tint_))) {
            const cos: f64 = @cos(std.math.degreesToRadians(@as(f64, @floatFromInt(heading))));
            const sin: f64 = @sin(std.math.degreesToRadians(@as(f64, @floatFromInt(heading))));
            {
                var row: i32 = 0;
                while ((row < rows)) : (row +%= 1) {
                const jrcl_N81552 = JavaRc.enter(); defer JavaRc.leave(jrcl_N81552);
                const dy: f64 = ((@as(f64, @floatFromInt(row)) + @as(f64, 0.5)) - (@as(f64, @floatFromInt(rows)) * @as(f64, 0.5)));
                {
                    var col: i32 = 0;
                    while ((col < columns)) : (col +%= 1) {
                    const jrcl_N81648 = JavaRc.enter(); defer JavaRc.leave(jrcl_N81648);
                    const dx: f64 = ((@as(f64, @floatFromInt(col)) + @as(f64, 0.5)) - (@as(f64, @floatFromInt(columns)) * @as(f64, 0.5)));
                    const sx: i32 = Inheritance.toInteger(i32, @floor(((@as(f64, @floatFromInt(self.width)) * @as(f64, 0.5)) + (((((cos * dx) + (sin * dy))) * @as(f64, @floatFromInt(self.width))) / @as(f64, @floatFromInt(w))))));
                    const sy: i32 = Inheritance.toInteger(i32, @floor(((@as(f64, @floatFromInt(self.height)) * @as(f64, 0.5)) + ((((((-sin) * dx) + (cos * dy))) * @as(f64, @floatFromInt(self.height))) / @as(f64, @floatFromInt(h))))));
                    _ = value_N82174: { const value_N82174_ja = JavaRc.rd(self.rotated); const value_N82174_ji = ((row *% columns) +% col); const value_N82174_jv = (if (((((sx < @as(i32, 0)) or (sy < @as(i32, 0))) or (sx >= self.width)) or (sy >= self.height))) @as(i32, 0) else (Inheritance.jx(GDWorldImage.tint((Inheritance.at(self.original, ((sy *% self.width) +% sx)) orelse return).*, tint_)) orelse return)); (Inheritance.at(value_N82174_ja, value_N82174_ji) orelse return).* = value_N82174_jv; break :value_N82174 {}; };
                    }
                }
                }
            }
            self.lastWidth = w;
            self.lastHeight = h;
            self.lastAngle = heading;
            self.lastTint = tint_;
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.rotated), 0, columns, drawX, drawY, columns, rows, true });
    }
    pub const Source = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.Source";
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
        

        // throws Exception
        pub fn load(self: *Self1, resource: ?*String) ?*Image {
            _ = &self;
            return Inheritance.upcast(?*Image, Inheritance.callStatic(Image, "createImage", .{ String.plus(String.literal("/"), resource) }));
        }
    };
};

