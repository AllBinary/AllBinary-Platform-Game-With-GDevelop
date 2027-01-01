// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDCameraProjection = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDCameraProjection";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pub var instance: ?*GDCameraProjection = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDCameraProjection.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDCameraProjection");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDCameraProjection");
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
    }
    

    pub fn getInstance() ?*GDCameraProjection {
        if (Self.jclinit()) return Inheritance.none(?*GDCameraProjection);
        return Inheritance.upcast(?*GDCameraProjection, Inheritance.upcast(?*GDCameraProjection, JavaRc.rd(GDCameraProjection.instance)));
    }
    

    pub fn install(projection: ?*GDCameraProjection) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDCameraProjection.instance, Inheritance.upcast(@TypeOf(GDCameraProjection.instance), projection));
    }
    

    pub fn prepareSprite(self: *Self, animation: ?*IndexedAnimation) void {
        _ = animation;
        _ = &self;
    }
    

    pub fn beginOpacity(self: *Self, graphics: ?*Graphics, fraction: f32) f32 {
        _ = graphics;
        _ = fraction;
        _ = &self;
        return @as(f32, 1.0);
    }
    

    pub fn endOpacity(self: *Self, graphics: ?*Graphics, previous: f32) void {
        _ = graphics;
        _ = previous;
        _ = &self;
    }
    

    // throws Exception
    pub fn textBackdrop(self: *Self, layer: ?*GDGameLayer, resource: ?*String) void {
        _ = layer;
        _ = resource;
        _ = &self;
    }
    

    pub fn labelButtons(self: *Self, buttons: ?*BasicArrayList) void {
        _ = buttons;
        _ = &self;
    }
    

    pub fn beginLighting(self: *Self, graphics: ?*Graphics) ?*Graphics {
        _ = &self;
        return Inheritance.upcast(?*Graphics, graphics);
    }
    

    pub fn finishLighting(self: *Self, screen: ?*Graphics, scene: ?*Graphics) void {
        _ = screen;
        _ = scene;
        _ = &self;
    }
    

    pub fn publishFrame(self: *Self, scene: ?*Graphics) void {
        _ = scene;
        _ = &self;
    }
    

    pub fn readFrame(self: *Self, graphics: ?*Graphics, pixels: []i32, width: i32, height: i32) bool {
        _ = graphics;
        _ = pixels;
        _ = width;
        _ = height;
        _ = &self;
        return false;
    }
    

    pub fn clipViewport(self: *Self, graphics: ?*Graphics, x: i32, y: i32, width: i32, height: i32) i32 {
        _ = &self;
        const JReturn_12 = i32;
        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "clipRect", .{ x, y, width, height })) orelse return Inheritance.none(JReturn_12));
        return 0;
    }
    

    pub fn restoreViewport(self: *Self, graphics: ?*Graphics, saved: i32, x: i32, y: i32, width: i32, height: i32) void {
        _ = saved;
        _ = &self;
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setClip", .{ x, y, width, height });
    }
    

    pub fn viewport(self: *Self, graphics: ?*Graphics, x: i32, y: i32, scaleX: f32, scaleY: f32) bool {
        _ = graphics;
        _ = x;
        _ = y;
        _ = scaleX;
        _ = scaleY;
        _ = &self;
        return false;
    }
    

    pub fn supportsSliderRotation(self: *Self) bool {
        _ = &self;
        return false;
    }
    

    pub fn rotateSlider(self: *Self, graphics: ?*Graphics, zoom: f64, angle: i32, centerX: i32, centerY: i32) void {
        _ = graphics;
        _ = zoom;
        _ = angle;
        _ = centerX;
        _ = centerY;
        _ = &self;
    }
    

    pub fn supportsWidthScale(self: *Self) bool {
        _ = &self;
        return false;
    }
    

    pub fn scaleWidth(self: *Self, graphics: ?*Graphics, widthScale: f32, originX: i32) ?*Graphics {
        _ = widthScale;
        _ = originX;
        _ = &self;
        return Inheritance.upcast(?*Graphics, graphics);
    }
    

    pub fn reflect(self: *Self, graphics: ?*Graphics, zoom: f64, y: i32, height: i32) void {
        _ = y;
        _ = height;
        _ = Inheritance.call(self, "transform", .{ graphics, zoom });
    }
    

    pub fn transform(self: *Self, graphics: ?*Graphics, zoom: f64) void {
        _ = graphics;
        _ = zoom;
        _ = &self;
    }
};

