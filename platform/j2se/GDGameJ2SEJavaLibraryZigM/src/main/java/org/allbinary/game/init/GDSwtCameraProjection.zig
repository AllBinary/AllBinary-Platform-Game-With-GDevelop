// Generated Code Do Not Modify
// package org.allbinary.game.init

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const GDCameraProjection = @import("org/allbinary/game/layer/GDCameraProjection.zig").GDCameraProjection;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const Transform = @import("org/eclipse/swt/graphics/Transform.zig").Transform;
const ImageData = @import("org/eclipse/swt/graphics/ImageData.zig").ImageData;
const SwtMutableImage = @import("org/microemu/device/swt/SwtMutableImage.zig").SwtMutableImage;
const Display = @import("org/eclipse/swt/widgets/Display.zig").Display;
const SwtDisplayGraphics = @import("org/microemu/device/swt/SwtDisplayGraphics.zig").SwtDisplayGraphics;
const org_eclipse_swt_graphics_Image = @import("org/eclipse/swt/graphics/Image.zig").Image;
const Integer = @import("java/lang/Integer.zig").Integer;
const Math = @import("java/lang/Math.zig").Math;

pub const GDSwtCameraProjection = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.GDSwtCameraProjection";
    base: GDCameraProjection = undefined,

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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn readFrame(self: *Self, graphics: ?*Graphics, pixels: []i32, width: i32, height: i32) bool {
        _ = &self;
        const JReturn_1 = bool;
        if (!(Object.instanceOf(Object.of(graphics), SwtDisplayGraphics))) {
            return false;
        }
        const display: ?*SwtDisplayGraphics = Inheritance.upcast(?*SwtDisplayGraphics, (Inheritance.jx(Inheritance.cast(?*SwtDisplayGraphics, graphics)) orelse return Inheritance.none(JReturn_1)));
        if (!(Object.instanceOf(Object.of((Inheritance.jx((display orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).getImage()) orelse return Inheritance.none(JReturn_1))), SwtMutableImage))) {
            return false;
        }
        const image: ?*SwtMutableImage = Inheritance.upcast(?*SwtMutableImage, (Inheritance.jx(Inheritance.cast(?*SwtMutableImage, (Inheritance.jx((display orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).getImage()) orelse return Inheritance.none(JReturn_1)))) orelse return Inheritance.none(JReturn_1)));
        if ((((Inheritance.jx((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).getWidth()) orelse return Inheritance.none(JReturn_1)) < width) or ((Inheritance.jx((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).getHeight()) orelse return Inheritance.none(JReturn_1)) < height))) {
            return false;
        }
        const data: ?*ImageData = Inheritance.upcast(?*ImageData, (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*org_eclipse_swt_graphics_Image, (Inheritance.jx((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).getImage()) orelse return Inheritance.none(JReturn_1)))) orelse return Inheritance.none(JReturn_1))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).getImageData()) orelse return Inheritance.none(JReturn_1)));
        if (!Inheritance.fieldPointer((Inheritance.fieldPointer((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "palette").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "isDirect").*) {
            return false;
        }
        {
            var y: i32 = 0;
            while ((y < height)) : (y +%= 1) {
            const jrcl_N66441 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66441);
            _ = (Inheritance.jx(Inheritance.call((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "getPixels", .{ 0, y, width, pixels, (y *% width) })) orelse return Inheritance.none(JReturn_1));
            }
        }
        const red: i32 = Inheritance.fieldPointer((Inheritance.fieldPointer((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "palette").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "redMask").*;
        const green: i32 = Inheritance.fieldPointer((Inheritance.fieldPointer((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "palette").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "greenMask").*;
        const blue: i32 = Inheritance.fieldPointer((Inheritance.fieldPointer((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "palette").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "blueMask").*;
        if ((((red != @as(i32, 0xff0000)) or (green != @as(i32, 0xff00))) or (blue != @as(i32, 0xff)))) {
            const r: i32 = (Inheritance.jx(Inheritance.callStatic(Integer, "numberOfTrailingZeros", .{ red })) orelse return Inheritance.none(JReturn_1));
            const g: i32 = (Inheritance.jx(Inheritance.callStatic(Integer, "numberOfTrailingZeros", .{ green })) orelse return Inheritance.none(JReturn_1));
            const b: i32 = (Inheritance.jx(Inheritance.callStatic(Integer, "numberOfTrailingZeros", .{ blue })) orelse return Inheritance.none(JReturn_1));
            {
                var i: i32 = 0;
                while ((i < (width *% height))) : (i +%= 1) {
                const pixel: i32 = (Inheritance.at(pixels, i) orelse return Inheritance.none(JReturn_1)).*;
                (Inheritance.at(pixels, i) orelse return Inheritance.none(JReturn_1)).* = (((((Inheritance.shifted(.unsigned, i32, ((pixel & red)), r)) << 16)) | (((Inheritance.shifted(.unsigned, i32, ((pixel & green)), g)) << 8))) | (Inheritance.shifted(.unsigned, i32, ((pixel & blue)), b)));
                }
            }
        }
        return true;
    }
    

    pub fn viewport(self: *Self, graphics: ?*Graphics, x: i32, y: i32, scaleX: f32, scaleY: f32) bool {
        _ = &self;
        const JReturn_4 = bool;
        if (!(Object.instanceOf(Object.of(graphics), SwtDisplayGraphics))) {
            return false;
        }
        const transform_: ?*Transform = (Inheritance.jx(Inheritance.callStatic(Transform, "create1", .{ (Inheritance.jx(Display.getDefault()) orelse return Inheritance.none(JReturn_4)) })) orelse return Inheritance.none(JReturn_4));
        { // try
            {
            jtry_5: {
            _ = (Inheritance.jx((transform_ orelse { Inheritance.raiseNull(); break :jtry_5; }).setElements(scaleX, @as(f32, @floatFromInt(@as(i32, 0))), @as(f32, @floatFromInt(@as(i32, 0))), scaleY, @as(f32, @floatFromInt(x)), @as(f32, @floatFromInt(y)))) orelse break :jtry_5);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((((Inheritance.jx(Inheritance.cast(?*SwtDisplayGraphics, graphics)) orelse break :jtry_5)) orelse { Inheritance.raiseNull(); break :jtry_5; }), "g").*) orelse { Inheritance.raiseNull(); break :jtry_5; }), "setTransform", .{ transform_ })) orelse break :jtry_5);
            }
            }
            const jsaved_5 = Inheritance.takeException();
            {
            _ = (Inheritance.jx((transform_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).base.dispose()) orelse return Inheritance.none(JReturn_4));
            }
            Inheritance.restoreException(jsaved_5);
            if (Inheritance.thrown()) return Inheritance.none(JReturn_4);
        }
        return true;
    }
    

    pub fn supportsSliderRotation(self: *Self) bool {
        _ = &self;
        return true;
    }
    

    pub fn rotateSlider(self: *Self, graphics: ?*Graphics, zoom: f64, angle: i32, centerX: i32, centerY: i32) void {
        _ = &self;
        if (!(Object.instanceOf(Object.of(graphics), SwtDisplayGraphics))) {
            return;
        }
        const matrix: ?*Transform = (Inheritance.jx(Inheritance.callStatic(Transform, "create1", .{ (Inheritance.jx(Display.getDefault()) orelse return) })) orelse return);
        { // try
            {
            jtry_8: {
            const swt: ?*SwtDisplayGraphics = Inheritance.upcast(?*SwtDisplayGraphics, (Inheritance.jx(Inheritance.cast(?*SwtDisplayGraphics, graphics)) orelse break :jtry_8));
            const util: ?*GDUtil = Inheritance.upcast(?*GDUtil, (Inheritance.jx(GDUtil.getInstance()) orelse break :jtry_8));
            const scale: f32 = @as(f32, @floatCast(zoom));
            _ = (Inheritance.jx(jcall_N68575: { const jcall_N68575_jo = matrix; const jcall_N68575_ja = .{ scale, @as(f32, @floatFromInt(@as(i32, 0))), @as(f32, @floatFromInt(@as(i32, 0))), scale, ((@as(f32, @floatFromInt((Inheritance.jx((util orelse { Inheritance.raiseNull(); break :jtry_8; }).SceneWindowWidth()) orelse break :jtry_8))) * ((@as(f32, @floatFromInt(@as(i32, 1))) - scale))) / @as(f32, @floatFromInt(@as(i32, 2)))), ((@as(f32, @floatFromInt((Inheritance.jx((util orelse { Inheritance.raiseNull(); break :jtry_8; }).SceneWindowHeight()) orelse break :jtry_8))) * ((@as(f32, @floatFromInt(@as(i32, 1))) - scale))) / @as(f32, @floatFromInt(@as(i32, 2)))) }; break :jcall_N68575 (jcall_N68575_jo orelse { Inheritance.raiseNull(); break :jtry_8; }).setElements(jcall_N68575_ja[0], jcall_N68575_ja[1], jcall_N68575_ja[2], jcall_N68575_ja[3], jcall_N68575_ja[4], jcall_N68575_ja[5]); }) orelse break :jtry_8);
            _ = (Inheritance.jx((matrix orelse { Inheritance.raiseNull(); break :jtry_8; }).translate(@as(f32, @floatFromInt(centerX)), @as(f32, @floatFromInt(centerY)))) orelse break :jtry_8);
            _ = (Inheritance.jx((matrix orelse { Inheritance.raiseNull(); break :jtry_8; }).rotate(@as(f32, @floatFromInt(angle)))) orelse break :jtry_8);
            _ = (Inheritance.jx((matrix orelse { Inheritance.raiseNull(); break :jtry_8; }).translate(@as(f32, @floatFromInt((-%centerX))), @as(f32, @floatFromInt((-%centerY))))) orelse break :jtry_8);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((swt orelse { Inheritance.raiseNull(); break :jtry_8; }), "g").*) orelse { Inheritance.raiseNull(); break :jtry_8; }), "setTransform", .{ matrix })) orelse break :jtry_8);
            }
            }
            const jsaved_8 = Inheritance.takeException();
            {
            _ = (Inheritance.jx((matrix orelse { Inheritance.raiseNull(); return; }).base.dispose()) orelse return);
            }
            Inheritance.restoreException(jsaved_8);
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn supportsWidthScale(self: *Self) bool {
        _ = &self;
        return true;
    }
    

    pub fn scaleWidth(self: *Self, graphics: ?*Graphics, widthScale: f32, originX: i32) ?*Graphics {
        _ = &self;
        const JReturn_12 = ?*Graphics;
        if (!(Object.instanceOf(Object.of(graphics), SwtDisplayGraphics))) {
            return Inheritance.upcast(?*Graphics, graphics);
        }
        return Inheritance.upcast(?*Graphics, WidthGraphics.create3((Inheritance.jx(Inheritance.cast(?*SwtDisplayGraphics, graphics)) orelse return Inheritance.none(JReturn_12)), widthScale, originX));
    }
    

    pub fn reflect(self: *Self, graphics: ?*Graphics, zoom: f64, y: i32, height: i32) void {
        _ = &self;
        if (!(Object.instanceOf(Object.of(graphics), SwtDisplayGraphics))) {
            return;
        }
        const matrix: ?*Transform = (Inheritance.jx(Inheritance.callStatic(Transform, "create1", .{ (Inheritance.jx(Display.getDefault()) orelse return) })) orelse return);
        { // try
            {
            jtry_14: {
            const util: ?*GDUtil = Inheritance.upcast(?*GDUtil, (Inheritance.jx(GDUtil.getInstance()) orelse break :jtry_14));
            const scale: f32 = @as(f32, @floatCast(zoom));
            _ = (Inheritance.jx(jcall_N71161: { const jcall_N71161_jo = matrix; const jcall_N71161_ja = .{ scale, @as(f32, @floatFromInt(@as(i32, 0))), @as(f32, @floatFromInt(@as(i32, 0))), (-scale), ((@as(f32, @floatFromInt((Inheritance.jx((util orelse { Inheritance.raiseNull(); break :jtry_14; }).SceneWindowWidth()) orelse break :jtry_14))) * ((@as(f32, @floatFromInt(@as(i32, 1))) - scale))) / @as(f32, @floatFromInt(@as(i32, 2)))), (((@as(f32, @floatFromInt((Inheritance.jx((util orelse { Inheritance.raiseNull(); break :jtry_14; }).SceneWindowHeight()) orelse break :jtry_14))) * ((@as(f32, @floatFromInt(@as(i32, 1))) - scale))) / @as(f32, @floatFromInt(@as(i32, 2)))) + (@as(f32, @floatFromInt((((@as(i32, 2) *% y) +% height)))) * scale)) }; break :jcall_N71161 (jcall_N71161_jo orelse { Inheritance.raiseNull(); break :jtry_14; }).setElements(jcall_N71161_ja[0], jcall_N71161_ja[1], jcall_N71161_ja[2], jcall_N71161_ja[3], jcall_N71161_ja[4], jcall_N71161_ja[5]); }) orelse break :jtry_14);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((((Inheritance.jx(Inheritance.cast(?*SwtDisplayGraphics, graphics)) orelse break :jtry_14)) orelse { Inheritance.raiseNull(); break :jtry_14; }), "g").*) orelse { Inheritance.raiseNull(); break :jtry_14; }), "setTransform", .{ matrix })) orelse break :jtry_14);
            }
            }
            const jsaved_14 = Inheritance.takeException();
            {
            _ = (Inheritance.jx((matrix orelse { Inheritance.raiseNull(); return; }).base.dispose()) orelse return);
            }
            Inheritance.restoreException(jsaved_14);
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn transform(self: *Self, graphics: ?*Graphics, zoom: f64) void {
        _ = &self;
        if (!(Object.instanceOf(Object.of(graphics), SwtDisplayGraphics))) {
            return;
        }
        const matrix: ?*Transform = (Inheritance.jx(Inheritance.callStatic(Transform, "create1", .{ (Inheritance.jx(Display.getDefault()) orelse return) })) orelse return);
        { // try
            {
            jtry_16: {
            const util: ?*GDUtil = Inheritance.upcast(?*GDUtil, (Inheritance.jx(GDUtil.getInstance()) orelse break :jtry_16));
            const scale: f32 = @as(f32, @floatCast(zoom));
            _ = (Inheritance.jx(jcall_N71951: { const jcall_N71951_jo = matrix; const jcall_N71951_ja = .{ scale, @as(f32, @floatFromInt(@as(i32, 0))), @as(f32, @floatFromInt(@as(i32, 0))), scale, ((@as(f32, @floatFromInt((Inheritance.jx((util orelse { Inheritance.raiseNull(); break :jtry_16; }).SceneWindowWidth()) orelse break :jtry_16))) * ((@as(f32, @floatFromInt(@as(i32, 1))) - scale))) / @as(f32, @floatFromInt(@as(i32, 2)))), ((@as(f32, @floatFromInt((Inheritance.jx((util orelse { Inheritance.raiseNull(); break :jtry_16; }).SceneWindowHeight()) orelse break :jtry_16))) * ((@as(f32, @floatFromInt(@as(i32, 1))) - scale))) / @as(f32, @floatFromInt(@as(i32, 2)))) }; break :jcall_N71951 (jcall_N71951_jo orelse { Inheritance.raiseNull(); break :jtry_16; }).setElements(jcall_N71951_ja[0], jcall_N71951_ja[1], jcall_N71951_ja[2], jcall_N71951_ja[3], jcall_N71951_ja[4], jcall_N71951_ja[5]); }) orelse break :jtry_16);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((((Inheritance.jx(Inheritance.cast(?*SwtDisplayGraphics, graphics)) orelse break :jtry_16)) orelse { Inheritance.raiseNull(); break :jtry_16; }), "g").*) orelse { Inheritance.raiseNull(); break :jtry_16; }), "setTransform", .{ matrix })) orelse break :jtry_16);
            }
            }
            const jsaved_16 = Inheritance.takeException();
            {
            _ = (Inheritance.jx((matrix orelse { Inheritance.raiseNull(); return; }).base.dispose()) orelse return);
            }
            Inheritance.restoreException(jsaved_16);
            if (Inheritance.thrown()) return;
        }
    }
    pub const WidthGraphics = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.WidthGraphics";
        base: SwtDisplayGraphics = undefined,
        scale: f32 = 0.0,
        origin: i32 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
    }
        

        pub fn create3(graphics: ?*SwtDisplayGraphics, scale: f32, origin: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(graphics, scale, origin);
            return this;
        }

        pub fn jinit3(this: *Self1, graphics: ?*SwtDisplayGraphics, scale: f32, origin: i32) void {
            _ = &this;
            Inheritance.construct(&this.base, "create2", .{ JavaRc.rd(Inheritance.fieldPointer((graphics orelse { Inheritance.raiseNull(); return; }), "g").*), (Inheritance.jx((graphics orelse { Inheritance.raiseNull(); return; }).getImage()) orelse return) }); if (Inheritance.thrown()) return;
            this.initFields();
            this.scale = scale;
            this.origin = origin;
            Inheritance.bindOverrides(this);
        }
        

        pub fn drawImage(self: *Self1, image: ?*Image, x: i32, y: i32, anchor: i32) void {
            const sourceWidth: i32 = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
            const height: i32 = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return);
            const width: i32 = Inheritance.rounded(i32, (@as(f32, @floatFromInt(sourceWidth)) * self.scale));
            if ((width <= @as(i32, 0))) {
                return;
            }
            const left: i32 = (self.origin +% Inheritance.rounded(i32, (@as(f32, @floatFromInt(((x -% self.origin)))) * self.scale)));
            const dx: i32 = (if ((((anchor & Inheritance.Declaring(Graphics, "RIGHT").RIGHT)) != @as(i32, 0))) width else (if ((((anchor & Inheritance.Declaring(Graphics, "HCENTER").HCENTER)) != @as(i32, 0))) @divTrunc(width, @as(i32, 2)) else @as(i32, 0)));
            const dy: i32 = (if ((((anchor & Inheritance.Declaring(Graphics, "BOTTOM").BOTTOM)) != @as(i32, 0))) height else (if ((((anchor & Inheritance.Declaring(Graphics, "VCENTER").VCENTER)) != @as(i32, 0))) @divTrunc(height, @as(i32, 2)) else @as(i32, 0)));
            _ = jcall_N70267: { const jcall_N70267_jo = JavaRc.rd(Inheritance.fieldPointer(self, "g").*); const jcall_N70267_ja = .{ (Inheritance.jx(Inheritance.cast(?*org_eclipse_swt_graphics_Image, (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getImage", .{  })) orelse return))) orelse return), 0, 0, sourceWidth, height, (left -% dx), (y -% dy), width, height }; break :jcall_N70267 (jcall_N70267_jo orelse { Inheritance.raiseNull(); return; }).drawImage9(jcall_N70267_ja[0], jcall_N70267_ja[1], jcall_N70267_ja[2], jcall_N70267_ja[3], jcall_N70267_ja[4], jcall_N70267_ja[5], jcall_N70267_ja[6], jcall_N70267_ja[7], jcall_N70267_ja[8]); };
        }
    };
};

