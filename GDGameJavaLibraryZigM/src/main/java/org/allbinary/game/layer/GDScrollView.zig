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
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const System = @import("java/lang/System.zig").System;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
pub const GDScrollView = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDScrollView";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    width: i32 = 0,
    height: i32 = 0,
    track: i32 = 0,
    thumb: i32 = 0,
    stride: i32 = 0,
    limit: i32 = 0,
    pixels: []i32 = &.{},
    view: []i32 = &.{},
    pointer: i32 = 0,
    start: i32 = 0,
    initial: i32 = 0,
    thumbDrag: bool = false,
    page: bool = false,
    offset: i32 = 0,
    pub var EMPTY: ?*GDScrollView = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDScrollView.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDScrollView");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDScrollView");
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
        
        
        
        
        
        
        JavaRc.store(&this.pixels, array_N65861: { const array_N65861_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65861_array, 0); break :array_N65861 array_N65861_array; });
        JavaRc.store(&this.view, array_N65915: { const array_N65915_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65915_array, 0); break :array_N65915 array_N65915_array; });
        this.pointer = -1;
        
        
        
        
        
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
    

    pub fn create5(asset: ?*String, width: i32, height: i32, track: i32, thumb: i32) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit5(asset, width, height, track, thumb);
        return this;
    }

    pub fn jinit5(this: *Self, asset: ?*String, width: i32, height: i32, track: i32, thumb: i32) void {
        _ = &this;
        this.initFields();
        const atlas: ?*Image = Inheritance.upcast(?*Image, (Inheritance.jx(GDWorldImage.load(asset)) orelse return));
        this.width = width;
        this.height = height;
        this.track = track;
        this.thumb = thumb;
        this.stride = (Inheritance.jx(Inheritance.call((atlas orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
        this.limit = ((Inheritance.jx(Inheritance.call((atlas orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return) -% height);
        if ((((this.limit < @as(i32, 0)) or (this.stride < (width +% track))) or (thumb > height))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ asset })) orelse return)); return; }
        }
        JavaRc.store(&this.pixels, Inheritance.upcast(@TypeOf(this.pixels), array_N66674: { const array_N66674_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((this.stride *% (Inheritance.jx(Inheritance.call((atlas orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return))) orelse return)) catch unreachable; @memset(array_N66674_array, 0); break :array_N66674 array_N66674_array; }));
        JavaRc.store(&this.view, Inheritance.upcast(@TypeOf(this.view), array_N66763: { const array_N66763_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width *% height)) orelse return)) catch unreachable; @memset(array_N66763_array, 0); break :array_N66763 array_N66763_array; }));
        _ = jcall_N66813: { const jcall_N66813_jo = atlas; const jcall_N66813_ja = .{ JavaRc.rd(this.pixels), 0, this.stride, 0, 0, this.stride, (Inheritance.jx(Inheritance.call((atlas orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return) }; break :jcall_N66813 Inheritance.call((jcall_N66813_jo orelse { Inheritance.raiseNull(); return; }), "getRGB", jcall_N66813_ja); };
    }
    

    pub fn position(self: *Self) i32 {
        return self.offset;
    }
    

    pub fn range(self: *Self) i32 {
        return self.limit;
    }
    

    pub fn thumbY(self: *Self, position_: i32) i32 {
        return (if ((self.limit == @as(i32, 0))) @as(i32, 0) else Inheritance.rounded(i32, ((@as(f32, @floatFromInt(position_)) * @as(f32, @floatFromInt(((self.height -% self.thumb))))) / @as(f32, @floatFromInt(self.limit)))));
    }
    

    pub fn drag(self: *Self, id: i32, x: i32, y: i32, currentY: i32, released: bool) void {
        if ((((((self.limit == @as(i32, 0)) or (x < @as(i32, 0))) or (y < @as(i32, 0))) or (x >= self.width)) or (y >= self.height))) {
            return;
        }
        if ((self.pointer == -1)) {
            self.pointer = id;
            self.initial = self.offset;
            self.start = y;
            self.thumbDrag = ((self.track > @as(i32, 0)) and (x >= (self.width -% self.track)));
            const top: i32 = (Inheritance.jx(self.thumbY(self.offset)) orelse return);
            self.page = (self.thumbDrag and (((y < top) or (y >= (top +% self.thumb)))));
        }
        if ((self.pointer != id)) {
            return;
        }
        if (self.page) {
            if (released) {
                self.offset = (if ((currentY < (Inheritance.jx(self.thumbY(self.initial)) orelse return))) @as(i32, 0) else self.limit);
            }
        } else {
            const delta: i32 = (currentY -% self.start);
            const change: i32 = (if (self.thumbDrag) Inheritance.rounded(i32, ((@as(f32, @floatFromInt(delta)) * @as(f32, @floatFromInt(self.limit))) / @as(f32, @floatFromInt(Inheritance.larger(i32, @as(i32, 1), (self.height -% self.thumb)))))) else (-%delta));
            self.offset = Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, self.limit, (self.initial +% change)));
        }
        if (released) {
            self.pointer = -1;
        }
    }
    

    pub fn end(self: *Self) void {
        self.pointer = -1;
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        const position_: i32 = self.offset;
        const top: i32 = (Inheritance.jx(self.thumbY(position_)) orelse return);
        const textWidth: i32 = (self.width -% self.track);
        {
            var row: i32 = 0;
            while ((row < self.height)) : (row +%= 1) {
            const jrcl_N69090 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69090);
            const dest: i32 = (row *% self.width);
            _ = (Inheritance.jx(Inheritance.arraycopy(JavaRc.rd(self.pixels), (((position_ +% row)) *% self.stride), JavaRc.rd(self.view), dest, textWidth)) orelse return);
            if ((self.track == @as(i32, 0))) {
                continue;
            }
            _ = (Inheritance.jx(Inheritance.arraycopy(JavaRc.rd(self.pixels), ((row *% self.stride) +% textWidth), JavaRc.rd(self.view), (dest +% textWidth), self.track)) orelse return);
            if (((row >= top) and (row < (top +% self.thumb)))) {
                const start: i32 = ((((row -% top)) *% self.stride) +% self.width);
                {
                    var col: i32 = 0;
                    while ((col < self.track)) : (col +%= 1) {
                    const color: i32 = (Inheritance.at(self.pixels, (start +% col)) orelse return).*;
                    if (((Inheritance.shifted(.unsigned, i32, color, 24)) > @as(i32, 127))) {
                        (Inheritance.at(JavaRc.rd(self.view), ((dest +% textWidth) +% col)) orelse return).* = color;
                    }
                    }
                }
            }
            }
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.view), 0, self.width, x, y, self.width, self.height, true });
    }
};

