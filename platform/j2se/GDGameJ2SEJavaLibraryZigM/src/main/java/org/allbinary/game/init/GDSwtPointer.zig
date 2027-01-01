// Generated Code Do Not Modify
// package org.allbinary.game.init

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDPointer = @import("org/allbinary/game/layout/GDPointer.zig").GDPointer;
const SWT = @import("org/eclipse/swt/SWT.zig").SWT;
const Cursor = @import("org/eclipse/swt/graphics/Cursor.zig").Cursor;
const ImageData = @import("org/eclipse/swt/graphics/ImageData.zig").ImageData;
const PaletteData = @import("org/eclipse/swt/graphics/PaletteData.zig").PaletteData;
const Display = @import("org/eclipse/swt/widgets/Display.zig").Display;
const Event = @import("org/eclipse/swt/widgets/Event.zig").Event;
const Listener = @import("org/eclipse/swt/widgets/Listener.zig").Listener;
const Shell = @import("org/eclipse/swt/widgets/Shell.zig").Shell;
const Runnable = @import("java/lang/Runnable.zig").Runnable;

pub const GDSwtPointer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.GDSwtPointer";
    base: GDPointer = undefined,
    tracking: bool = false,

    fn initFields(this: *Self) void {
        _ = this;
        
    }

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
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn watchButtons(self: *Self) void {
        const display: ?*Display = Inheritance.upcast(?*Display, (Inheritance.jx(Display.getDefault()) orelse return));
        if ((Inheritance.jx(Inheritance.call((display orelse { Inheritance.raiseNull(); return; }), "isDisposed", .{  })) orelse return)) {
            return;
        }
        _ = jcall_N65990: { const jcall_N65990_jo = display; const jcall_N65990_ja = .{ (Inheritance.jx(Inheritance.upcast(?*Runnable, Anonymous1.create(self, display))) orelse return) }; break :jcall_N65990 Inheritance.call((jcall_N65990_jo orelse { Inheritance.raiseNull(); return; }), "asyncExec", jcall_N65990_ja); };
    }
    

    pub fn track(self: *Self, display: ?*Display) void {
        if ((self.tracking or (Inheritance.jx(Inheritance.call((display orelse { Inheritance.raiseNull(); return; }), "isDisposed", .{  })) orelse return))) {
            return;
        }
        self.tracking = true;
        _ = jcall_N66249: { const jcall_N66249_jo = display; const jcall_N66249_ja = .{ SWT.MouseDown, (Inheritance.jx(Inheritance.upcast(?*Listener, Anonymous2.create(self))) orelse return) }; break :jcall_N66249 Inheritance.call((jcall_N66249_jo orelse { Inheritance.raiseNull(); return; }), "addFilter", jcall_N66249_ja); };
    }
    

    pub fn updateCursor(self: *Self, show: bool) void {
        const display: ?*Display = Inheritance.upcast(?*Display, (Inheritance.jx(Display.getDefault()) orelse return));
        if ((Inheritance.jx(Inheritance.call((display orelse { Inheritance.raiseNull(); return; }), "isDisposed", .{  })) orelse return)) {
            return;
        }
        _ = jcall_N66588: { const jcall_N66588_jo = display; const jcall_N66588_ja = .{ (Inheritance.jx(Inheritance.upcast(?*Runnable, Anonymous3.create(self, display, show))) orelse return) }; break :jcall_N66588 Inheritance.call((jcall_N66588_jo orelse { Inheritance.raiseNull(); return; }), "asyncExec", jcall_N66588_ja); };
    }
    

    pub fn updateShells(self: *Self, display: ?*Display, show: bool) void {
        const key: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(@import("java/lang/Class.zig").Class.getName(@as(?*anyopaque, @ptrCast(@constCast(Object.classOf(GDSwtPointer)))))) orelse return));
        for ((Inheritance.notNull((Inheritance.jx(Inheritance.call((display orelse { Inheritance.raiseNull(); return; }), "getShells", .{  })) orelse return)) orelse return)) |shell| {
            const jrcl_N66848 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66848);
            _ = JavaRc.rd(shell);
            if (((Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.base.isDisposed()) orelse return) or !Object.isNull((Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.getParent()) orelse return)))) {
                continue;
            }
            if (show) {
                if (Object.instanceOf(Object.of((Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.base.getData1(key)) orelse return)), Cursor)) {
                    _ = (Inheritance.jx(jcall_N67443: { const jcall_N67443_jo = shell; const jcall_N67443_ja = .{ (Inheritance.jx(Inheritance.cast(?*Cursor, (Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.base.getData1(String.plus(key, String.literal(".original")))) orelse return))) orelse return) }; break :jcall_N67443 (jcall_N67443_jo orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.setCursor1(jcall_N67443_ja[0]); }) orelse return);
                }
            } else {
                if (!(Object.instanceOf(Object.of((Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.base.getData1(key)) orelse return)), Cursor))) {
                    _ = (Inheritance.jx(jcall_N67039: { const jcall_N67039_jo = shell; const jcall_N67039_ja = .{ key, (Inheritance.jx(self.hiddenCursor(display, shell)) orelse return) }; break :jcall_N67039 Inheritance.call((jcall_N67039_jo orelse { Inheritance.raiseNull(); return; }), "setData", jcall_N67039_ja); }) orelse return);
                }
                if (!Object.same((Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.getCursor()) orelse return), (Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.base.getData1(key)) orelse return))) {
                    _ = (Inheritance.jx(jcall_N67206: { const jcall_N67206_jo = shell; const jcall_N67206_ja = .{ String.plus(key, String.literal(".original")), (Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.getCursor()) orelse return) }; break :jcall_N67206 Inheritance.call((jcall_N67206_jo orelse { Inheritance.raiseNull(); return; }), "setData", jcall_N67206_ja); }) orelse return);
                    _ = (Inheritance.jx(jcall_N67285: { const jcall_N67285_jo = shell; const jcall_N67285_ja = .{ (Inheritance.jx(Inheritance.cast(?*Cursor, (Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.base.getData1(key)) orelse return))) orelse return) }; break :jcall_N67285 (jcall_N67285_jo orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.setCursor1(jcall_N67285_ja[0]); }) orelse return);
                }
            }
        }
    }
    

    pub fn hiddenCursor(self: *Self, display: ?*Display, shell: ?*Shell) ?*Cursor {
        _ = &self;
        const JReturn_9 = ?*Cursor;
        const image: ?*ImageData = (Inheritance.jx(ImageData.create4(16, 16, 24, (Inheritance.jx(PaletteData.create3(0xff0000, 0xff00, 0xff)) orelse return Inheritance.none(JReturn_9)))) orelse return Inheritance.none(JReturn_9));
        JavaRc.store(&Inheritance.fieldPointer((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "alphaData").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((image orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "alphaData").*), array_N67823: { const array_N67823_array = Inheritance.allocateArray(i8, @intCast(256)) catch unreachable; @memset(array_N67823_array, 0); break :array_N67823 array_N67823_array; }));
        const hidden: ?*Cursor = (Inheritance.jx(Inheritance.callStatic(Cursor, "create4", .{ display, image, 0, 0 })) orelse return Inheritance.none(JReturn_9));
        _ = (Inheritance.jx(jcall_N67939: { const jcall_N67939_jo = shell; const jcall_N67939_ja = .{ SWT.Dispose, (Inheritance.jx(Inheritance.upcast(?*Listener, Anonymous4.create(self, hidden))) orelse return Inheritance.none(JReturn_9)) }; break :jcall_N67939 (jcall_N67939_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).base.base.base.base.base.base.addListener(jcall_N67939_ja[0], jcall_N67939_ja[1]); }) orelse return Inheritance.none(JReturn_9));
        return Inheritance.upcast(?*Cursor, hidden);
    }

    // Java anonymous class body: new Runnable() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.GDSwtPointer$1";
        pub const java_interfaces = .{ Runnable };
        jrc: JavaRc.Rc = .{},
        jouter: ?*Self = null,
        jcapture_display: ?*Display = undefined,

        pub fn create(jouter: ?*Self, jcapture_display: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            JavaRc.store(&this.jouter, jouter);
            JavaRc.store(&this.jcapture_display, jcapture_display);
            JavaRc.born(this);
            return this;
        }
            

            pub fn run(jself: *Self1) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const display = jself.jcapture_display; _ = &display;
                _ = Inheritance.call(self, "track", .{ display });
            }
    };

    // Java anonymous class body: new Listener() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.GDSwtPointer$2";
        base: Listener = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            JavaRc.store(&this.jouter, jouter);
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            JavaRc.born(this);
            return this;
        }
            

            pub fn handleEvent(jself: *Self1, event: ?*Event) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "recordButton", .{ Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return; }), "button").* });
            }
    };

    // Java anonymous class body: new Runnable() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.GDSwtPointer$3";
        pub const java_interfaces = .{ Runnable };
        jrc: JavaRc.Rc = .{},
        jouter: ?*Self = null,
        jcapture_display: ?*Display = undefined,
        jcapture_show: bool = undefined,

        pub fn create(jouter: ?*Self, jcapture_display: anytype, jcapture_show: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            JavaRc.store(&this.jouter, jouter);
            JavaRc.store(&this.jcapture_display, jcapture_display);
            JavaRc.store(&this.jcapture_show, jcapture_show);
            JavaRc.born(this);
            return this;
        }
            

            pub fn run(jself: *Self1) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const display = jself.jcapture_display; _ = &display;
                const show = jself.jcapture_show; _ = &show;
                _ = Inheritance.call(self, "updateShells", .{ display, show });
            }
    };

    // Java anonymous class body: new Listener() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.GDSwtPointer$4";
        base: Listener = undefined,
        jouter: ?*Self = null,
        jcapture_hidden: ?*Cursor = undefined,

        pub fn create(jouter: ?*Self, jcapture_hidden: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            JavaRc.store(&this.jouter, jouter);
            JavaRc.store(&this.jcapture_hidden, jcapture_hidden);
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            JavaRc.born(this);
            return this;
        }
            

            pub fn handleEvent(jself: *Self1, event: ?*Event) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const hidden = jself.jcapture_hidden; _ = &hidden;
                _ = event;
                _ = &self;
                _ = (hidden orelse { Inheritance.raiseNull(); return; }).base.dispose();
            }
    };
};

