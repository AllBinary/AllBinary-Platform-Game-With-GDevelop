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
const Exception = @import("java/lang/Exception.zig").Exception;
const Number = @import("java/lang/Number.zig").Number;
const Math = @import("java/lang/Math.zig").Math;

// Grid and map buttons use the authored tile order, including snake layouts. 
pub const GDLevelSelector = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDLevelSelector";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    positions: []i32 = &.{},
    total: i32 = 0,
    slots: i32 = 0,
    atlas: []?*Image = &.{},
    showStars: bool = false,
    stars: []?Object = &.{},
    unlocked: i32 = 0,
    chosen: i32 = 0,
    page: i32 = 0,
    pub var NONE: ?*GDLevelSelector = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NONE, (Inheritance.jx(GDLevelSelector.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDLevelSelector");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDLevelSelector");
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
        
        
        
        
        
        JavaRc.store(&this.stars, array_N65869: { const array_N65869_array = Inheritance.allocateArray(?Object, @intCast(0)) catch unreachable; @memset(array_N65869_array, null); break :array_N65869 array_N65869_array; });
        
        
        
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
        JavaRc.store(&this.positions, Inheritance.upcast(@TypeOf(this.positions), array_N66027: { const array_N66027_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66027_array, 0); break :array_N66027 array_N66027_array; }));
        this.total = 0;
        this.slots = 0;
        JavaRc.store(&this.atlas, Inheritance.upcast(@TypeOf(this.atlas), array_N66140: { const array_N66140_array = Inheritance.allocateArray(?*Image, @intCast(0)) catch unreachable; @memset(array_N66140_array, null); break :array_N66140 array_N66140_array; }));
        this.showStars = false;
    }
    

    pub fn create5(resource: ?*String, count: i32, available: i32, showStars: bool, positions: []i32) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit5(resource, count, available, showStars, positions);
        return this;
    }

    pub fn jinit5(this: *Self, resource: ?*String, count: i32, available: i32, showStars: bool, positions: []i32) void {
        _ = &this;
        this.initFields();
        JavaRc.store(&this.positions, positions);
        this.total = count;
        this.unlocked = available;
        this.slots = (@divTrunc((Inheritance.arrayLength(positions) orelse return), @as(i32, 2)) -% @as(i32, 3));
        this.showStars = showStars;
        JavaRc.store(&this.atlas, Inheritance.upcast(@TypeOf(this.atlas), Inheritance.arrayDupe(?*Image, &[_]?*Image{ Inheritance.upcast(?*Image, (Inheritance.jx(GDWorldImage.load(resource)) orelse return)) })));
    }
    

    pub fn setStars(self: *Self, values: []?Object) void {
        JavaRc.store(&self.stars, values);
    }
    

    pub fn goToLevel(self: *Self, level: i32) void {
        if ((self.slots > @as(i32, 0))) {
            self.page = (Inheritance.quotient(i32, Inheritance.larger(i32, @as(i32, 0), (Inheritance.smaller(i32, level, self.total) -% @as(i32, 1))), self.slots) orelse return);
        }
    }
    

    pub fn click(self: *Self, x: i32, y: i32) void {
        {
            var i: i32 = 0;
            while ((i < (self.slots +% @as(i32, 2)))) : (i +%= 1) {
            const dx: i32 = (x -% (Inheritance.at(self.positions, (i *% @as(i32, 2))) orelse return).*);
            const dy: i32 = (y -% (Inheritance.at(self.positions, ((i *% @as(i32, 2)) +% @as(i32, 1))) orelse return).*);
            const size: i32 = (if ((i < self.slots)) @as(i32, 96) else @as(i32, 64));
            if (((((dx < @as(i32, 0)) or (dy < @as(i32, 0))) or (dx >= size)) or (dy >= size))) {
                continue;
            }
            if ((i == self.slots)) {
                self.page = Inheritance.larger(i32, @as(i32, 0), (self.page -% @as(i32, 1)));
            } else if ((i > self.slots)) {
                if (((((self.page +% @as(i32, 1))) *% self.slots) < self.total)) {
                    self.page +%= 1;
                }
            } else {
                const level: i32 = (((self.page *% self.slots) +% i) +% @as(i32, 1));
                if (((level <= self.unlocked) and (level <= self.total))) {
                    self.chosen = level;
                }
            }
            return;
            }
        }
    }
    

    pub fn region(self: *Self, graphics: ?*Graphics, index: i32, width: i32, height: i32, x: i32, y: i32) void {
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRegion", .{ JavaRc.rd((Inheritance.at(self.atlas, 0) orelse return).*), (@rem(index, @as(i32, 10)) *% @as(i32, 96)), (@divTrunc(index, @as(i32, 10)) *% @as(i32, 96)), width, height, 0, x, y, (Inheritance.Declaring(Graphics, "TOP").TOP | Inheritance.Declaring(Graphics, "LEFT").LEFT) });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        {
            var i: i32 = 0;
            while ((i < self.slots)) : (i +%= 1) {
            const jrcl_N68491 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68491);
            const level: i32 = (((self.page *% self.slots) +% i) +% @as(i32, 1));
            if ((level > self.total)) {
                break;
            }
            const left: i32 = (x +% (Inheritance.at(self.positions, (@as(i32, 2) *% i)) orelse return).*);
            const top: i32 = (y +% (Inheritance.at(self.positions, ((@as(i32, 2) *% i) +% @as(i32, 1))) orelse return).*);
            _ = (Inheritance.jx(self.region(graphics, (if ((level <= self.unlocked)) level else @as(i32, 0)), 96, 96, left, top)) orelse return);
            if (self.showStars) {
                const score: i32 = (if (((level <= (Inheritance.arrayLength(self.stars) orelse return)) and Object.instanceOf(Object.of(JavaRc.rd((Inheritance.at(self.stars, (level -% @as(i32, 1))) orelse return).*)), Number))) (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, JavaRc.rd((Inheritance.at(self.stars, (level -% @as(i32, 1))) orelse return).*))) orelse return)) orelse { Inheritance.raiseNull(); return; }), "intValue", .{  })) orelse return) else @as(i32, 0));
                _ = (Inheritance.jx(self.region(graphics, ((self.total +% @as(i32, 1)) +% Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, @as(i32, 3), score))), 91, 35, (left +% @as(i32, 2)), (top +% @as(i32, 98)))) orelse return);
            }
            }
        }
        if ((self.total > self.slots)) {
            _ = (Inheritance.jx(self.region(graphics, ((self.total +% @as(i32, 7)) +% self.page), 96, 40, (x +% (Inheritance.at(self.positions, ((Inheritance.arrayLength(self.positions) orelse return) -% @as(i32, 2))) orelse return).*), (y +% (Inheritance.at(self.positions, ((Inheritance.arrayLength(self.positions) orelse return) -% @as(i32, 1))) orelse return).*))) orelse return);
            {
                var i: i32 = 0;
                while ((i < @as(i32, 2))) : (i +%= 1) {
                const jrcl_N69815 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69815);
                const offset: i32 = (@as(i32, 2) *% ((self.slots +% i)));
                _ = (Inheritance.jx(self.region(graphics, ((self.total +% @as(i32, 5)) +% i), 64, 64, (x +% (Inheritance.at(self.positions, offset) orelse return).*), (y +% (Inheritance.at(self.positions, (offset +% @as(i32, 1))) orelse return).*))) orelse return);
                }
            }
        }
    }
};

