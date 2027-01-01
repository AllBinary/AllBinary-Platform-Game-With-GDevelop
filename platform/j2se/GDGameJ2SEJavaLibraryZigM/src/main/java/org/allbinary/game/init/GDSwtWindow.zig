// Generated Code Do Not Modify
// package org.allbinary.game.init

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDProjectEditor = @import("org/allbinary/game/canvas/GDProjectEditor.zig").GDProjectEditor;
const GDWindow = @import("org/allbinary/game/layout/GDWindow.zig").GDWindow;
const SWT = @import("org/eclipse/swt/SWT.zig").SWT;
const Display = @import("org/eclipse/swt/widgets/Display.zig").Display;
const Event = @import("org/eclipse/swt/widgets/Event.zig").Event;
const Listener = @import("org/eclipse/swt/widgets/Listener.zig").Listener;
const Shell = @import("org/eclipse/swt/widgets/Shell.zig").Shell;
const Runnable = @import("java/lang/Runnable.zig").Runnable;

pub const GDSwtWindow = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.GDSwtWindow";
    base: GDWindow = undefined,
    isWatching: bool = false,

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
    

    pub fn watchClose(self: *Self) void {
        const display: ?*Display = Inheritance.upcast(?*Display, (Inheritance.jx(Display.getDefault()) orelse return));
        if ((Inheritance.jx(Inheritance.call((display orelse { Inheritance.raiseNull(); return; }), "isDisposed", .{  })) orelse return)) {
            return;
        }
        _ = jcall_N65930: { const jcall_N65930_jo = display; const jcall_N65930_ja = .{ (Inheritance.jx(Inheritance.upcast(?*Runnable, Anonymous1.create(self, display))) orelse return) }; break :jcall_N65930 Inheritance.call((jcall_N65930_jo orelse { Inheritance.raiseNull(); return; }), "asyncExec", jcall_N65930_ja); };
    }
    

    pub fn watch(self: *Self, display: ?*Display) void {
        if ((self.isWatching or (Inheritance.jx(Inheritance.call((display orelse { Inheritance.raiseNull(); return; }), "isDisposed", .{  })) orelse return))) {
            return;
        }
        self.isWatching = true;
        _ = jcall_N66189: { const jcall_N66189_jo = display; const jcall_N66189_ja = .{ SWT.Close, (Inheritance.jx(Inheritance.upcast(?*Listener, Anonymous2.create(self))) orelse return) }; break :jcall_N66189 Inheritance.call((jcall_N66189_jo orelse { Inheritance.raiseNull(); return; }), "addFilter", jcall_N66189_ja); };
    }
    

    pub fn close(self: *Self) void {
        _ = &self;
        const display: ?*Display = Inheritance.upcast(?*Display, (Inheritance.jx(Display.getDefault()) orelse return));
        if ((Inheritance.jx(Inheritance.call((display orelse { Inheritance.raiseNull(); return; }), "isDisposed", .{  })) orelse return)) {
            return;
        }
        _ = jcall_N66906: { const jcall_N66906_jo = display; const jcall_N66906_ja = .{ (Inheritance.jx(Inheritance.upcast(?*Runnable, Anonymous3.create(self, display))) orelse return) }; break :jcall_N66906 Inheritance.call((jcall_N66906_jo orelse { Inheritance.raiseNull(); return; }), "asyncExec", jcall_N66906_ja); };
    }
    

    pub fn closeShells(display: ?*Display) void {
        if ((Inheritance.jx(Inheritance.call((display orelse { Inheritance.raiseNull(); return; }), "isDisposed", .{  })) orelse return)) {
            return;
        }
        const shells: []?*Shell = (Inheritance.jx(Inheritance.call((display orelse { Inheritance.raiseNull(); return; }), "getShells", .{  })) orelse return);
        {
            var index: i32 = 0;
            while ((index < (Inheritance.arrayLength(shells) orelse return))) : (index +%= 1) {
            const jrcl_N67171 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67171);
            if ((!(Inheritance.jx((JavaRc.rd((Inheritance.at(shells, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.base.isDisposed()) orelse return) and Object.isNull((Inheritance.jx((JavaRc.rd((Inheritance.at(shells, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.getParent()) orelse return)))) {
                _ = (Inheritance.jx((JavaRc.rd((Inheritance.at(shells, index) orelse return).*) orelse { Inheritance.raiseNull(); return; }).dispose()) orelse return);
            }
            }
        }
    }

    // Java anonymous class body: new Runnable() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.GDSwtWindow$1";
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
                _ = Inheritance.call(self, "watch", .{ display });
            }
    };

    // Java anonymous class body: new Listener() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.GDSwtWindow$2";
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
                _ = &self;
                if (!(Object.instanceOf(Object.of(JavaRc.rd(Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return; }), "widget").*)), Shell))) {
                    return;
                }
                const shell: ?*Shell = Inheritance.upcast(?*Shell, (Inheritance.jx(Inheritance.cast(?*Shell, JavaRc.rd(Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return; }), "widget").*))) orelse return));
                if ((!Object.isNull((Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.base.base.base.base.getParent()) orelse return)) or (Inheritance.jx(((Inheritance.jx(GDProjectEditor.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).mayClose()) orelse return))) {
                    return;
                }
                Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return; }), "doit").* = false;
                Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return; }), "type").* = SWT.None;
                if ((Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.getMinimized()) orelse return)) {
                    _ = (Inheritance.jx((shell orelse { Inheritance.raiseNull(); return; }).base.setMinimized(false)) orelse return);
                }
                _ = (shell orelse { Inheritance.raiseNull(); return; }).setActive();
            }
    };

    // Java anonymous class body: new Runnable() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.GDSwtWindow$3";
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
                _ = &self;
                _ = GDSwtWindow.closeShells(display);
            }
    };
};

