// Generated Code Do Not Modify
// package org.allbinary.game.init

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Files = @import("java/nio/file/Files.zig").Files;
// const Path = @import("java/nio/file/Path.zig").Path;
// const Paths = @import("java/nio/file/Paths.zig").Paths;
const GDScreenshot = @import("org/allbinary/game/layout/GDScreenshot.zig").GDScreenshot;
const SWT = @import("org/eclipse/swt/SWT.zig").SWT;
const ImageData = @import("org/eclipse/swt/graphics/ImageData.zig").ImageData;
const ImageLoader = @import("org/eclipse/swt/graphics/ImageLoader.zig").ImageLoader;
const Display = @import("org/eclipse/swt/widgets/Display.zig").Display;
const DeviceFactory = @import("org/microemu/device/DeviceFactory.zig").DeviceFactory;
const SwtDeviceDisplay = @import("org/microemu/device/swt/SwtDeviceDisplay.zig").SwtDeviceDisplay;
const SwtMutableImage = @import("org/microemu/device/swt/SwtMutableImage.zig").SwtMutableImage;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalStateException = @import("java/lang/IllegalStateException.zig").IllegalStateException;

pub const GDSwtScreenshot = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.GDSwtScreenshot";
    base: GDScreenshot = undefined,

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
    

    // throws Exception
    pub fn save(self: *Self, filename: ?*String) void {
        _ = &self;
        const target: ?*Path = Inheritance.upcast(?*Path, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.callStatic(Paths, "get", .{ filename })) orelse return) orelse { Inheritance.raiseNull(); return; }), "toAbsolutePath", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "normalize", .{  })) orelse return));
        const display: ?*Display = Inheritance.upcast(?*Display, (Inheritance.jx(Display.getDefault()) orelse return));
        const loader: ?*ImageLoader = (Inheritance.jx(ImageLoader.create()) orelse return);
        _ = (Inheritance.jx(jcall_N66113: { const jcall_N66113_jo = display; const jcall_N66113_ja = .{ (Inheritance.jx(Inheritance.upcast(?*Runnable, Anonymous1.create(self, loader))) orelse return) }; break :jcall_N66113 Inheritance.call((jcall_N66113_jo orelse { Inheritance.raiseNull(); return; }), "syncExec", jcall_N66113_ja); }) orelse return);
        _ = (Inheritance.jx(Inheritance.callStatic(Files, "createDirectories", .{ (Inheritance.jx(Inheritance.call((target orelse { Inheritance.raiseNull(); return; }), "getParent", .{  })) orelse return) })) orelse return);
        _ = jcall_N66607: { const jcall_N66607_jo = loader; const jcall_N66607_ja = .{ (Inheritance.jx(Object.toString(Object.of(target))) orelse return), Inheritance.Declaring(SWT, "IMAGE_PNG").IMAGE_PNG }; break :jcall_N66607 Inheritance.call((jcall_N66607_jo orelse { Inheritance.raiseNull(); return; }), "save", jcall_N66607_ja); };
    }

    // Java anonymous class body: new Runnable() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.GDSwtScreenshot$1";
        pub const java_interfaces = .{ Runnable };
        jrc: JavaRc.Rc = .{},
        jouter: ?*Self = null,
        jcapture_loader: ?*ImageLoader = undefined,

        pub fn create(jouter: ?*Self, jcapture_loader: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            JavaRc.store(&this.jouter, jouter);
            JavaRc.store(&this.jcapture_loader, jcapture_loader);
            JavaRc.born(this);
            return this;
        }
            

            pub fn run(jself: *Self1) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const loader = jself.jcapture_loader; _ = &loader;
                _ = &self;
                const device: ?*SwtDeviceDisplay = Inheritance.upcast(?*SwtDeviceDisplay, (Inheritance.jx(Inheritance.cast(?*SwtDeviceDisplay, (Inheritance.jx(Inheritance.call(((Inheritance.jx(DeviceFactory.getDevice()) orelse return) orelse { Inheritance.raiseNull(); return; }), "getDeviceDisplay", .{  })) orelse return))) orelse return));
                const frame: ?*SwtMutableImage = Inheritance.upcast(?*SwtMutableImage, (Inheritance.jx((device orelse { Inheritance.raiseNull(); return; }).getDisplayImage()) orelse return));
                if ((Object.isNull(frame) or (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((frame orelse { Inheritance.raiseNull(); return; }), "image").*) orelse { Inheritance.raiseNull(); return; }).isDisposed()) orelse return))) {
                    { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalStateException, "create1", .{ String.literal("No game frame available") })) orelse return)); return; }
                }
                _ = value_N66423: { const value_N66423_jo = loader; const value_N66423_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N66423_jo.?, "data").*), Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((loader orelse { Inheritance.raiseNull(); return; }), "data").*), Inheritance.arrayDupe(?*ImageData, &[_]?*ImageData{ Inheritance.upcast(?*ImageData, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((frame orelse { Inheritance.raiseNull(); return; }), "image").*) orelse { Inheritance.raiseNull(); return; }).getImageData()) orelse return)) }))); JavaRc.store(&Inheritance.fieldPointer((value_N66423_jo orelse { Inheritance.raiseNull(); return; }), "data").*, value_N66423_jv); break :value_N66423 {}; };
            }
    };
};

