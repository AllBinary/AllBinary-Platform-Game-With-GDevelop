// Generated Code Do Not Modify
// package org.allbinary.game.init

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDTextInputFocus = @import("org/allbinary/game/canvas/GDTextInputFocus.zig").GDTextInputFocus;
const GDClipboard = @import("org/allbinary/game/layout/GDClipboard.zig").GDClipboard;
const SWT = @import("org/eclipse/swt/SWT.zig").SWT;
const Clipboard = @import("org/eclipse/swt/dnd/Clipboard.zig").Clipboard;
const TextTransfer = @import("org/eclipse/swt/dnd/TextTransfer.zig").TextTransfer;
const Transfer = @import("org/eclipse/swt/dnd/Transfer.zig").Transfer;
const Display = @import("org/eclipse/swt/widgets/Display.zig").Display;
const Event = @import("org/eclipse/swt/widgets/Event.zig").Event;
const Listener = @import("org/eclipse/swt/widgets/Listener.zig").Listener;
const Runnable = @import("java/lang/Runnable.zig").Runnable;

pub const GDSwtClipboard = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.GDSwtClipboard";
    base: GDClipboard = undefined,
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
    

    pub fn watchPaste(self: *Self) void {
        const display: ?*Display = Inheritance.upcast(?*Display, (Inheritance.jx(Display.getDefault()) orelse return));
        if ((Inheritance.jx(Inheritance.call((display orelse { Inheritance.raiseNull(); return; }), "isDisposed", .{  })) orelse return)) {
            return;
        }
        _ = jcall_N65990: { const jcall_N65990_jo = display; const jcall_N65990_ja = .{ (Inheritance.jx(Inheritance.upcast(?*Runnable, Anonymous1.create(self, display))) orelse return) }; break :jcall_N65990 Inheritance.call((jcall_N65990_jo orelse { Inheritance.raiseNull(); return; }), "asyncExec", jcall_N65990_ja); };
    }
    

    pub fn watch(self: *Self, display: ?*Display) void {
        if ((self.isWatching or (Inheritance.jx(Inheritance.call((display orelse { Inheritance.raiseNull(); return; }), "isDisposed", .{  })) orelse return))) {
            return;
        }
        self.isWatching = true;
        _ = jcall_N66249: { const jcall_N66249_jo = display; const jcall_N66249_ja = .{ SWT.KeyDown, (Inheritance.jx(Inheritance.upcast(?*Listener, Anonymous2.create(self, display))) orelse return) }; break :jcall_N66249 Inheritance.call((jcall_N66249_jo orelse { Inheritance.raiseNull(); return; }), "addFilter", jcall_N66249_ja); };
    }
    

    pub fn isTaken(display: ?*Display, event: ?*Event) bool {
        const JReturn_5 = bool;
        const keys: i32 = (Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "stateMask").* & (jclinit_N66630: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_5); break :jclinit_N66630 Inheritance.Declaring(SWT, "MODIFIER_MASK").MODIFIER_MASK; }));
        const isControl: bool = ((keys == (jclinit_N66704: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_5); break :jclinit_N66704 Inheritance.Declaring(SWT, "MOD1").MOD1; })) or (keys == (((jclinit_N66751: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_5); break :jclinit_N66751 Inheritance.Declaring(SWT, "MOD1").MOD1; }) | (jclinit_N66770: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_5); break :jclinit_N66770 Inheritance.Declaring(SWT, "SHIFT").SHIFT; })))));
        if ((((keys == (jclinit_N66836: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_5); break :jclinit_N66836 Inheritance.Declaring(SWT, "MOD1").MOD1; })) and (Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "keyCode").* == @as(i32, @as(u16, 'v')))) or ((keys == (jclinit_N66913: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_5); break :jclinit_N66913 Inheritance.Declaring(SWT, "SHIFT").SHIFT; })) and (Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "keyCode").* == (jclinit_N66960: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_5); break :jclinit_N66960 Inheritance.Declaring(SWT, "INSERT").INSERT; }))))) {
            return GDSwtClipboard.paste(display);
        }
        if (((keys == (jclinit_N67056: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_5); break :jclinit_N67056 Inheritance.Declaring(SWT, "MOD1").MOD1; })) and (((Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "keyCode").* == @as(i32, @as(u16, 'c'))) or (Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "keyCode").* == @as(i32, @as(u16, 'x'))))))) {
            const text: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(((Inheritance.jx(GDTextInputFocus.getInstance()) orelse return Inheritance.none(JReturn_5)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).copy((Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "keyCode").* == @as(i32, @as(u16, 'x'))))) orelse return Inheritance.none(JReturn_5)));
            if (((Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "length", .{  })) orelse return Inheritance.none(JReturn_5)) > @as(i32, 0))) {
                _ = (Inheritance.jx(GDSwtClipboard.copy(display, text)) orelse return Inheritance.none(JReturn_5));
                return true;
            }
        }
        const typed: u16 = (if (((isControl and (Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "keyCode").* > @as(i32, 31))) and (Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "keyCode").* < @as(i32, 127)))) Inheritance.number(u16, Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "keyCode").*) else Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "character").*);
        return jcall_N67573: { const jcall_N67573_jo = (Inheritance.jx(GDTextInputFocus.getInstance()) orelse return Inheritance.none(JReturn_5)); const jcall_N67573_ja = .{ (Inheritance.jx(GDSwtClipboard.key(Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "keyCode").*)) orelse return Inheritance.none(JReturn_5)), (if (((@as(i32, typed) < @as(i32, 32)) or (@as(i32, typed) == @as(i32, 127)))) Inheritance.number(u16, 0) else typed), (((keys & (jclinit_N67773: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_5); break :jclinit_N67773 Inheritance.Declaring(SWT, "SHIFT").SHIFT; }))) != @as(i32, 0)), isControl }; break :jcall_N67573 (jcall_N67573_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).key(jcall_N67573_ja[0], jcall_N67573_ja[1], jcall_N67573_ja[2], jcall_N67573_ja[3]); };
    }
    

    pub fn key(code: i32) i32 {
        const JReturn_6 = i32;
        if ((code == @as(i32, Inheritance.Declaring(SWT, "BS").BS))) {
            return Inheritance.Declaring(GDTextInputFocus, "KEY_BACKSPACE").KEY_BACKSPACE;
        }
        if ((code == @as(i32, Inheritance.Declaring(SWT, "DEL").DEL))) {
            return Inheritance.Declaring(GDTextInputFocus, "KEY_DELETE").KEY_DELETE;
        }
        if ((code == (jclinit_N68053: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_6); break :jclinit_N68053 Inheritance.Declaring(SWT, "ARROW_LEFT").ARROW_LEFT; }))) {
            return Inheritance.Declaring(GDTextInputFocus, "KEY_LEFT").KEY_LEFT;
        }
        if ((code == (jclinit_N68122: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_6); break :jclinit_N68122 Inheritance.Declaring(SWT, "ARROW_RIGHT").ARROW_RIGHT; }))) {
            return Inheritance.Declaring(GDTextInputFocus, "KEY_RIGHT").KEY_RIGHT;
        }
        if ((code == (jclinit_N68191: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_6); break :jclinit_N68191 Inheritance.Declaring(SWT, "HOME").HOME; }))) {
            return Inheritance.Declaring(GDTextInputFocus, "KEY_HOME").KEY_HOME;
        }
        if ((code == (jclinit_N68260: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_6); break :jclinit_N68260 Inheritance.Declaring(SWT, "END").END; }))) {
            return Inheritance.Declaring(GDTextInputFocus, "KEY_END").KEY_END;
        }
        if (((code == @as(i32, Inheritance.Declaring(SWT, "CR").CR)) or (code == (jclinit_N68370: { if (Inheritance.initialize(SWT)) return Inheritance.none(JReturn_6); break :jclinit_N68370 Inheritance.Declaring(SWT, "KEYPAD_CR").KEYPAD_CR; })))) {
            return Inheritance.Declaring(GDTextInputFocus, "KEY_ENTER").KEY_ENTER;
        }
        return (if ((code == @as(i32, Inheritance.Declaring(SWT, "ESC").ESC))) Inheritance.Declaring(GDTextInputFocus, "KEY_ESCAPE").KEY_ESCAPE else Inheritance.Declaring(GDTextInputFocus, "KEY_NONE").KEY_NONE);
    }
    

    pub fn copy(display: ?*Display, text: ?*String) void {
        const clipboard: ?*Clipboard = (Inheritance.jx(Clipboard.create1(display)) orelse return);
        { // try
            {
            jtry_8: {
            _ = (Inheritance.jx(jcall_N68677: { const jcall_N68677_jo = clipboard; const jcall_N68677_ja = .{ Inheritance.arrayDupe(?Object, &[_]?Object{ Inheritance.upcast(?Object, text) }), Inheritance.arrayDupe(?*Transfer, &[_]?*Transfer{ Inheritance.upcast(?*Transfer, (Inheritance.jx(TextTransfer.getInstance()) orelse break :jtry_8)) }) }; break :jcall_N68677 (jcall_N68677_jo orelse { Inheritance.raiseNull(); break :jtry_8; }).setContents(jcall_N68677_ja[0], jcall_N68677_ja[1]); }) orelse break :jtry_8);
            }
            }
            const jsaved_8 = Inheritance.takeException();
            {
            _ = (Inheritance.jx((clipboard orelse { Inheritance.raiseNull(); return; }).dispose()) orelse return);
            }
            Inheritance.restoreException(jsaved_8);
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn paste(display: ?*Display) bool {
        const JReturn_9 = bool;
        const clipboard: ?*Clipboard = (Inheritance.jx(Clipboard.create1(display)) orelse return Inheritance.none(JReturn_9));
        { // try
            var jgo_10: u8 = 0;
            var jret_10: bool = undefined;
            jfin_10: {
            jtry_10: {
            const text: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(jcall_N69024: { const jcall_N69024_jo = clipboard; const jcall_N69024_ja = .{ (Inheritance.jx(TextTransfer.getInstance()) orelse break :jtry_10) }; break :jcall_N69024 Inheritance.call((jcall_N69024_jo orelse { Inheritance.raiseNull(); break :jtry_10; }), "getContents", jcall_N69024_ja); }) orelse break :jtry_10));
            { jret_10 = (Inheritance.jx(jcall_N69093: { const jcall_N69093_jo = (Inheritance.jx(GDTextInputFocus.getInstance()) orelse break :jtry_10); const jcall_N69093_ja = .{ (if (Object.isNull(text)) Inheritance.toObject(String.literal("")) else Inheritance.toObject((Inheritance.jx(Object.toString(Object.of(text))) orelse break :jtry_10))) }; break :jcall_N69093 Inheritance.call((jcall_N69093_jo orelse { Inheritance.raiseNull(); break :jtry_10; }), "paste", jcall_N69093_ja); }) orelse break :jtry_10); jgo_10 = 1; break :jfin_10; }
            }
            }
            const jsaved_10 = Inheritance.takeException();
            {
            _ = (Inheritance.jx((clipboard orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).dispose()) orelse return Inheritance.none(JReturn_9));
            }
            Inheritance.restoreException(jsaved_10);
            if (Inheritance.thrown()) return Inheritance.none(JReturn_9);
            if (jgo_10 == 1) { return jret_10; }
            unreachable;
        }
    }

    // Java anonymous class body: new Runnable() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.init.GDSwtClipboard$1";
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
        pub const java_name = "org.allbinary.game.init.GDSwtClipboard$2";
        base: Listener = undefined,
        jouter: ?*Self = null,
        jcapture_display: ?*Display = undefined,

        pub fn create(jouter: ?*Self, jcapture_display: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            JavaRc.store(&this.jouter, jouter);
            JavaRc.store(&this.jcapture_display, jcapture_display);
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
                const display = jself.jcapture_display; _ = &display;
                _ = &self;
                if ((Inheritance.jx(GDSwtClipboard.isTaken(display, event)) orelse return)) {
                    Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return; }), "type").* = SWT.None;
                    Inheritance.fieldPointer((event orelse { Inheritance.raiseNull(); return; }), "doit").* = false;
                }
            }
    };
};

