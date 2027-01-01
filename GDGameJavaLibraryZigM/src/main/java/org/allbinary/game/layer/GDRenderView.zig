// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDProjectEditor = @import("org/allbinary/game/canvas/GDProjectEditor.zig").GDProjectEditor;
const GDCameraProjection = @import("org/allbinary/game/layer/GDCameraProjection.zig").GDCameraProjection;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
pub const GDRenderView = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDRenderView";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    layers: ?*AllBinaryGameLayerManager = null,
    left: i32 = 0,
    top: i32 = 0,
    width: i32 = 0,
    height: i32 = 0,
    excluded: ?*String = null,
    projectPart: ?*String = null,
    pub var EMPTY: ?*GDRenderView = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDRenderView.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDRenderView");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDRenderView");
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
        JavaRc.store(&this.layers, Inheritance.upcast(?*AllBinaryGameLayerManager, (Inheritance.jx(AllBinaryGameLayerManager.getNullInstance()) orelse return)));
        
        
        
        
        JavaRc.store(&this.excluded, String.literal(""));
        JavaRc.store(&this.projectPart, String.literal(""));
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
    

    pub fn showProject(self: *Self, part: ?*String, width: i32, height: i32) void {
        self.width = width;
        self.height = height;
        JavaRc.store(&self.projectPart, part);
    }
    

    pub fn capture(self: *Self, layers: ?*AllBinaryGameLayerManager, left: i32, top: i32, width: i32, height: i32, excluded: ?*String) void {
        JavaRc.store(&self.layers, layers);
        self.left = left;
        self.top = top;
        self.width = width;
        self.height = height;
        JavaRc.store(&self.excluded, excluded);
    }
    

    // throws Exception
    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32, width: i32, height: i32) bool {
        const JReturn_3 = bool;
        if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.projectPart) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "length", .{  })) orelse return Inheritance.none(JReturn_3)) > @as(i32, 0))) {
            const color: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getColor", .{  })) orelse return Inheritance.none(JReturn_3));
            _ = (Inheritance.jx(((Inheritance.jx(GDProjectEditor.getInstance()) orelse return Inheritance.none(JReturn_3)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).paintPart(graphics, JavaRc.rd(self.projectPart), x, y, self.width, self.height)) orelse return Inheritance.none(JReturn_3));
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "setColor", .{ color })) orelse return Inheritance.none(JReturn_3));
            return true;
        }
        if (((((self.width <= @as(i32, 0)) or (self.height <= @as(i32, 0))) or (width <= @as(i32, 0))) or (height <= @as(i32, 0)))) {
            return false;
        }
        const clipX: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getClipX", .{  })) orelse return Inheritance.none(JReturn_3));
        const clipY: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getClipY", .{  })) orelse return Inheritance.none(JReturn_3));
        const clipW: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getClipWidth", .{  })) orelse return Inheritance.none(JReturn_3));
        const clipH: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getClipHeight", .{  })) orelse return Inheritance.none(JReturn_3));
        if (((((x >= (clipX +% clipW)) or (y >= (clipY +% clipH))) or ((x +% width) <= clipX)) or ((y +% height) <= clipY))) {
            return true;
        }
        const projection: ?*GDCameraProjection = Inheritance.upcast(?*GDCameraProjection, (Inheritance.jx(GDCameraProjection.getInstance()) orelse return Inheritance.none(JReturn_3)));
        const saved: i32 = (Inheritance.jx((projection orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).clipViewport(graphics, x, y, width, height)) orelse return Inheritance.none(JReturn_3));
        var mapped: bool = false;
        { // try
            var jgo_4: u8 = 0;
            var jret_4: bool = undefined;
            jfin_4: {
            jtry_4: {
            mapped = (Inheritance.jx(Inheritance.call((projection orelse { Inheritance.raiseNull(); break :jtry_4; }), "viewport", .{ graphics, x, y, (@as(f32, @floatFromInt(width)) / @as(f32, @floatFromInt(self.width))), (@as(f32, @floatFromInt(height)) / @as(f32, @floatFromInt(self.height))) })) orelse break :jtry_4);
            if (!mapped) {
                { jret_4 = false; jgo_4 = 1; break :jfin_4; }
            }
            {
                var i: i32 = ((Inheritance.jx((JavaRc.rd(self.layers) orelse { Inheritance.raiseNull(); break :jtry_4; }).base.base.getSize()) orelse break :jtry_4) -% @as(i32, 1));
                while ((i >= @as(i32, 0))) : (i -%= 1) {
                const jrcl_N67959 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67959);
                if (!(Object.instanceOf(Object.of((Inheritance.jx((JavaRc.rd(self.layers) orelse { Inheritance.raiseNull(); break :jtry_4; }).base.base.getLayerAt(i)) orelse break :jtry_4)), GDGameLayer))) {
                    continue;
                }
                const item: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((JavaRc.rd(self.layers) orelse { Inheritance.raiseNull(); break :jtry_4; }).base.base.getLayerAt(i)) orelse break :jtry_4))) orelse break :jtry_4));
                if ((((!(Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); break :jtry_4; }), "isVisible", .{  })) orelse break :jtry_4) or (Inheritance.jx((item orelse { Inheritance.raiseNull(); break :jtry_4; }).isDestroyed()) orelse break :jtry_4)) or !Object.same(JavaRc.rd(Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); break :jtry_4; }), "renderView").*), JavaRc.rd(GDRenderView.EMPTY))) or (Inheritance.jx(Inheritance.call((JavaRc.rd(self.excluded) orelse { Inheritance.raiseNull(); break :jtry_4; }), "equals", .{ JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); break :jtry_4; }), "gdObject").* orelse { Inheritance.raiseNull(); break :jtry_4; }), "name").*) })) orelse break :jtry_4))) {
                    continue;
                }
                _ = (Inheritance.jx((item orelse { Inheritance.raiseNull(); break :jtry_4; }).paintView(graphics, self.left, self.top, true)) orelse break :jtry_4);
                }
            }
            }
            }
            const jsaved_4 = Inheritance.takeException();
            {
            if (mapped) {
                _ = (Inheritance.jx(Inheritance.call((projection orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "transform", .{ graphics, 1.0 })) orelse return Inheritance.none(JReturn_3));
            }
            _ = (Inheritance.jx((projection orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).restoreViewport(graphics, saved, clipX, clipY, clipW, clipH)) orelse return Inheritance.none(JReturn_3));
            }
            Inheritance.restoreException(jsaved_4);
            if (Inheritance.thrown()) return Inheritance.none(JReturn_3);
            if (jgo_4 == 1) { return jret_4; }
        }
        return true;
    }
};

