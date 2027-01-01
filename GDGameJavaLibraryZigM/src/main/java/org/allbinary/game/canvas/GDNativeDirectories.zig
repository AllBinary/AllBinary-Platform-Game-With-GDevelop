// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const File = @import("java/io/File.zig").File;
const IOException = @import("java/io/IOException.zig").IOException;
const AbFileSystem = @import("org/allbinary/logic/io/file/AbFileSystem.zig").AbFileSystem;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const GDDirectories = @import("org/allbinary/game/canvas/GDDirectories.zig").GDDirectories;
const System = @import("java/lang/System.zig").System;
const Character = @import("java/lang/Character.zig").Character;
const SecurityException = @import("java/lang/SecurityException.zig").SecurityException;

// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
pub const GDNativeDirectories = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDNativeDirectories";
    base: GDDirectories = undefined,
    desktop: ?*File = null,
    documents: ?*File = null,

    fn initFields(this: *Self) void {
        _ = this;
        
        
    }
    

    pub fn installConfigured() void {
        const root: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.callStatic(System, "getProperty", .{ String.literal("allbinary.gd.directoryRoot"), String.literal("") })) orelse return));
        if ((Inheritance.jx(Inheritance.call((root orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            return;
        }
        { // try
            jtry_2: {
            _ = (Inheritance.jx(Inheritance.callStatic(GDDirectories, "install", .{ (Inheritance.jx(GDNativeDirectories.create1((Inheritance.jx(Inheritance.callStatic(File, "create1", .{ root })) orelse break :jtry_2))) orelse break :jtry_2) })) orelse break :jtry_2);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caughtAny(.{ IOException, SecurityException })) |_| {
            _ = (Inheritance.jx(GDDirectories.install((Inheritance.jx(GDDirectories.create()) orelse return))) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn create1(root: ?*File) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1(root);
        return this;
    }

    pub fn jinit1(this: *Self, root: ?*File) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        if (Inheritance.thrown()) return;
        this.initFields();
        const approved: ?*File = Inheritance.upcast(?*File, (Inheritance.jx(GDNativeDirectories.existing(root)) orelse return));
        JavaRc.store(&this.desktop, Inheritance.upcast(@TypeOf(this.desktop), (Inheritance.jx(GDNativeDirectories.existing((Inheritance.jx(Inheritance.callStatic(File, "create2", .{ approved, String.literal("Desktop") })) orelse return))) orelse return)));
        JavaRc.store(&this.documents, Inheritance.upcast(@TypeOf(this.documents), (Inheritance.jx(GDNativeDirectories.existing((Inheritance.jx(Inheritance.callStatic(File, "create2", .{ approved, String.literal("Documents") })) orelse return))) orelse return)));
        Inheritance.bindOverrides(this);
    }
    

    // throws IOException
    pub fn existing(directory: ?*File) ?*File {
        const JReturn_4 = ?*File;
        if ((((!(Inheritance.jx(Inheritance.call((directory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "isAbsolute", .{  })) orelse return Inheritance.none(JReturn_4)) or Object.isNull((Inheritance.jx(Inheritance.call((directory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getParentFile", .{  })) orelse return Inheritance.none(JReturn_4)))) or !(Inheritance.jx(jcall_N66512: { const jcall_N66512_jo = (Inheritance.jx(AbFileSystem.getInstance()) orelse return Inheritance.none(JReturn_4)); const jcall_N66512_ja = .{ (Inheritance.jx(Inheritance.call((directory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getPath", .{  })) orelse return Inheritance.none(JReturn_4)) }; break :jcall_N66512 (jcall_N66512_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).isDirectory(jcall_N66512_ja[0]); }) orelse return Inheritance.none(JReturn_4))) or !(Inheritance.jx(jcall_N66584: { const jcall_N66584_jo = directory; const jcall_N66584_ja = .{ (Inheritance.jx(Inheritance.call((directory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getCanonicalFile", .{  })) orelse return Inheritance.none(JReturn_4)) }; break :jcall_N66584 Inheritance.call((jcall_N66584_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "equals", jcall_N66584_ja); }) orelse return Inheritance.none(JReturn_4)))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IOException, "create1", .{ String.literal("Expected an existing, canonical directory") })) orelse return Inheritance.none(JReturn_4))); return Inheritance.none(JReturn_4); }
        }
        return Inheritance.upcast(?*File, directory);
    }
    

    pub fn desktopPath(self: *Self) ?*String {
        const JReturn_5 = ?*String;
        return Inheritance.upcast(?*String, Inheritance.call((JavaRc.rd(self.desktop) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getPath", .{  }));
    }
    

    pub fn documentsPath(self: *Self) ?*String {
        const JReturn_6 = ?*String;
        return Inheritance.upcast(?*String, Inheritance.call((JavaRc.rd(self.documents) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "getPath", .{  }));
    }
    

    pub fn validLeaf(name: ?*String) bool {
        const JReturn_7 = bool;
        if (((((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_7)) or ((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "length", .{  })) orelse return Inheritance.none(JReturn_7)) > @as(i32, 255))) or !(Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "equals", .{ (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "trim", .{  })) orelse return Inheritance.none(JReturn_7)) })) orelse return Inheritance.none(JReturn_7))) or (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "endsWith", .{ String.literal(".") })) orelse return Inheritance.none(JReturn_7)))) {
            return false;
        }
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "length", .{  })) orelse return Inheritance.none(JReturn_7)))) : (index +%= 1) {
            const jrcl_N67096 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67096);
            const c: u16 = (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "charAt", .{ index })) orelse return Inheritance.none(JReturn_7));
            if (((((!(Inheritance.jx(Inheritance.callStatic(Character, "isLetterOrDigit", .{ c })) orelse return Inheritance.none(JReturn_7)) and (@as(i32, c) != @as(i32, @as(u16, ' ')))) and (@as(i32, c) != @as(i32, @as(u16, '_')))) and (@as(i32, c) != @as(i32, @as(u16, '-')))) and (@as(i32, c) != @as(i32, @as(u16, '.'))))) {
                return false;
            }
            }
        }
        const dot: i32 = (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "indexOf", .{ @as(u16, '.') })) orelse return Inheritance.none(JReturn_7));
        const base: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((((if ((dot < @as(i32, 0))) name else (Inheritance.jx(name.?.substring2(0, dot)) orelse return Inheritance.none(JReturn_7)))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "trim", .{  })) orelse return Inheritance.none(JReturn_7)));
        if ((((((Inheritance.jx(Inheritance.call((base orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_7)) or (Inheritance.jx(Inheritance.call((base orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "equalsIgnoreCase", .{ String.literal("con") })) orelse return Inheritance.none(JReturn_7))) or (Inheritance.jx(Inheritance.call((base orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "equalsIgnoreCase", .{ String.literal("prn") })) orelse return Inheritance.none(JReturn_7))) or (Inheritance.jx(Inheritance.call((base orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "equalsIgnoreCase", .{ String.literal("aux") })) orelse return Inheritance.none(JReturn_7))) or (Inheritance.jx(Inheritance.call((base orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "equalsIgnoreCase", .{ String.literal("nul") })) orelse return Inheritance.none(JReturn_7)))) {
            return false;
        }
        return ((((Inheritance.jx(Inheritance.call((base orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "length", .{  })) orelse return Inheritance.none(JReturn_7)) != @as(i32, 4)) or !(Inheritance.jx(std.ascii.isDigit(@intCast((Inheritance.jx(Inheritance.call((base orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "charAt", .{ 3 })) orelse return Inheritance.none(JReturn_7))))) orelse return Inheritance.none(JReturn_7))) or ((!(Inheritance.jx(Inheritance.call((base orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "regionMatches", .{ true, 0, String.literal("com"), 0, 3 })) orelse return Inheritance.none(JReturn_7)) and !(Inheritance.jx(Inheritance.call((base orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "regionMatches", .{ true, 0, String.literal("lpt"), 0, 3 })) orelse return Inheritance.none(JReturn_7)))));
    }
    

    pub fn makeDirectory(self: *Self, path: ?*String) bool {
        const JReturn_9 = bool;
        { // try
            jtry_10: {
            var parent: ?*File = null;
            if ((Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); break :jtry_10; }), "startsWith", .{ String.plus((Inheritance.jx(self.desktopPath()) orelse break :jtry_10), (Inheritance.jx(FileSystem.PathDelimiter()) orelse break :jtry_10)) })) orelse break :jtry_10)) {
                parent = JavaRc.rd(self.desktop);
            } else if ((Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); break :jtry_10; }), "startsWith", .{ String.plus((Inheritance.jx(self.documentsPath()) orelse break :jtry_10), (Inheritance.jx(FileSystem.PathDelimiter()) orelse break :jtry_10)) })) orelse break :jtry_10)) {
                parent = JavaRc.rd(self.documents);
            } else {
                return false;
            }
            const leaf: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); break :jtry_10; }), "substring", .{ ((Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((parent orelse { Inheritance.raiseNull(); break :jtry_10; }), "getPath", .{  })) orelse break :jtry_10) orelse { Inheritance.raiseNull(); break :jtry_10; }), "length", .{  })) orelse break :jtry_10) +% @as(i32, 1)) })) orelse break :jtry_10));
            if (!(Inheritance.jx(GDNativeDirectories.validLeaf(leaf)) orelse break :jtry_10)) {
                return false;
            }
            const child: ?*File = (Inheritance.jx(Inheritance.callStatic(File, "create2", .{ (Inheritance.jx(GDNativeDirectories.existing(parent)) orelse break :jtry_10), leaf })) orelse break :jtry_10);
            if ((!(Inheritance.jx(jcall_N68747: { const jcall_N68747_jo = child; const jcall_N68747_ja = .{ (Inheritance.jx(Inheritance.call((child orelse { Inheritance.raiseNull(); break :jtry_10; }), "getCanonicalFile", .{  })) orelse break :jtry_10) }; break :jcall_N68747 Inheritance.call((jcall_N68747_jo orelse { Inheritance.raiseNull(); break :jtry_10; }), "equals", jcall_N68747_ja); }) orelse break :jtry_10) or (Inheritance.jx(jcall_N68795: { const jcall_N68795_jo = (Inheritance.jx(AbFileSystem.getInstance()) orelse break :jtry_10); const jcall_N68795_ja = .{ (Inheritance.jx(Inheritance.call((child orelse { Inheritance.raiseNull(); break :jtry_10; }), "getPath", .{  })) orelse break :jtry_10) }; break :jcall_N68795 (jcall_N68795_jo orelse { Inheritance.raiseNull(); break :jtry_10; }).isDirectoryOrFile(jcall_N68795_ja[0]); }) orelse break :jtry_10))) {
                return false;
            }
            return (Inheritance.jx(Inheritance.call((child orelse { Inheritance.raiseNull(); break :jtry_10; }), "mkdir", .{  })) orelse break :jtry_10);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caughtAny(.{ IOException, SecurityException })) |_| {
            return false;
            }
            }
            if (Inheritance.thrown()) return Inheritance.none(JReturn_9);
            unreachable;
        }
    }
};

