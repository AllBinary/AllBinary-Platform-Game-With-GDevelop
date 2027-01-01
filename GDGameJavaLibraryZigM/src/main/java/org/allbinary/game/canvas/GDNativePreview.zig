// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const File = @import("java/io/File.zig").File;
const FileOutputStream = @import("java/io/FileOutputStream.zig").FileOutputStream;
const IOException = @import("java/io/IOException.zig").IOException;
const InputStream = @import("java/io/InputStream.zig").InputStream;
const HttpURLConnection = @import("java/net/HttpURLConnection.zig").HttpURLConnection;
const URL = @import("java/net/URL.zig").URL;
const URLEncoder = @import("java/net/URLEncoder.zig").URLEncoder;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const Process = GDPreview.Process;
const ProcessBuilder = GDPreview.ProcessBuilder;
const GDPreview = @import("org/allbinary/game/canvas/GDPreview.zig").GDPreview;
const System = @import("java/lang/System.zig").System;
const Integer = @import("java/lang/Integer.zig").Integer;
const Thread = @import("java/lang/Thread.zig").Thread;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;
const StringBuilder = @import("java/lang/StringBuilder.zig").StringBuilder;

pub const GDNativePreview = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDNativePreview";
    pub const java_interfaces = .{ Runnable };
    base: GDPreview = undefined,
    logUtil: ?*LogUtil = null,
    lockObject: ?Object = null,
    home: ?*File = null,
    address: ?*String = null,
    project: ?*String = null,
    edited: ?*String = null,
    shownEdited: ?*String = null,
    isShown: bool = false,
    lastShow: i64 = 0,
    isRunning: bool = false,
    process: ?*Process = null,
    lastProject: ?*String = null,
    // Implements Runnable
    pub const LOAD: ?*String = String.literal("load?project=");
    pub const EDITED: ?*String = String.literal("&game=");
    pub const STOP: ?*String = String.literal("stop");
    pub const PROTOCOL: ?*String = String.literal("\"protocol\":3");
    pub const ENCODING: ?*String = String.literal("UTF-8");
    pub const STATUS: ?*String = String.literal("status");
    pub const SHOW: ?*String = String.literal("show");
    pub const OPEN: ?*String = String.literal("open");
    pub const HELD_MILLIS: i32 = 500;
    pub const TRIES: i32 = 100;
    pub const TRY_MILLIS: i32 = 200;
    pub const CONNECT_MILLIS: i32 = 1000;
    pub const READ_MILLIS: i32 = 5000;

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.lockObject, (Inheritance.jx(Object.create()) orelse return));
        
        
        
        
        
        
        
        
        
        JavaRc.store(&this.lastProject, String.literal(""));
    }
    

    pub fn installConfigured() void {
        const home: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.callStatic(System, "getProperty", .{ String.literal("allbinary.gd.preview"), String.literal("") })) orelse return));
        if ((((Inheritance.jx(Inheritance.call((home orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) == @as(i32, 0)) or !(Inheritance.jx(Inheritance.call(((Inheritance.jx(GDNativePreview.library((Inheritance.jx(Inheritance.callStatic(File, "create1", .{ home })) orelse return))) orelse return) orelse { Inheritance.raiseNull(); return; }), "isFile", .{  })) orelse return))) {
            return;
        }
        _ = (Inheritance.jx(Inheritance.callStatic(GDPreview, "install", .{ (Inheritance.jx(GDNativePreview.create2((Inheritance.jx(Inheritance.callStatic(File, "create1", .{ home })) orelse return), (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.callStatic(Integer, "getInteger", .{ String.literal("allbinary.gd.preview.port"), 8097 })) orelse return) orelse { Inheritance.raiseNull(); return; }), "intValue", .{  })) orelse return))) orelse return) })) orelse return);
        _ = Inheritance.call(((Inheritance.jx(GDPreview.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "load", .{ String.literal("") });
    }
    

    pub fn create2(home: ?*File, port: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(home, port);
        return this;
    }

    pub fn jinit2(this: *Self, home: ?*File, port: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.home, Inheritance.upcast(@TypeOf(this.home), (Inheritance.jx(Inheritance.call((home orelse { Inheritance.raiseNull(); return; }), "getAbsoluteFile", .{  })) orelse return)));
        JavaRc.store(&this.address, Inheritance.upcast(@TypeOf(this.address), String.plus(String.plus(String.literal("http://127.0.0.1:"), port), String.literal("/"))));
        Inheritance.bindOverrides(this);
    }
    

    pub fn library(home: ?*File) ?*File {
        const JReturn_3 = ?*File;
        return Inheritance.callStatic(File, "create2", .{ (Inheritance.jx(Inheritance.callStatic(File, "create2", .{ home, String.literal("lib") })) orelse return Inheritance.none(JReturn_3)), String.literal("preview.jar") });
    }
    

    pub fn load(self: *Self, path: ?*String) void {
        {
            const monitor_N67494 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return;
            _ = monitor_N67494.enter();
            defer monitor_N67494.exit();
            JavaRc.store(&self.project, path);
            JavaRc.store(&self.edited, null);
            JavaRc.store(&self.shownEdited, null);
            _ = (Inheritance.jx(self.start()) orelse return);
        }
    }
    

    pub fn show(self: *Self) void {
        {
            const monitor_N67714 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return;
            _ = monitor_N67714.enter();
            defer monitor_N67714.exit();
            if ((Inheritance.jx(self.isHeld()) orelse return)) {
                return;
            }
            self.isShown = true;
            _ = (Inheritance.jx(self.start()) orelse return);
        }
    }
    

    pub fn show2(self: *Self, path: ?*String, text: ?*String) void {
        {
            const monitor_N67872 = Object.monitor(JavaRc.rd(self.lockObject));
            if (Inheritance.thrown()) return;
            _ = monitor_N67872.enter();
            defer monitor_N67872.exit();
            if ((Inheritance.jx(self.isHeld()) orelse return)) {
                return;
            }
            const isSame: bool = (if (Object.isNull(text)) Object.isNull(JavaRc.rd(self.shownEdited)) else (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "equals", .{ JavaRc.rd(self.shownEdited) })) orelse return));
            if (!isSame) {
                JavaRc.store(&self.project, path);
                JavaRc.store(&self.edited, text);
                JavaRc.store(&self.shownEdited, text);
            }
            self.isShown = true;
            _ = (Inheritance.jx(self.start()) orelse return);
        }
    }
    

    pub fn isHeld(self: *Self) bool {
        const time: i64 = std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds();
        const isHeld_: bool = ((time -% self.lastShow) < @as(i64, GDNativePreview.HELD_MILLIS));
        self.lastShow = time;
        return isHeld_;
    }
    

    pub fn start(self: *Self) void {
        if (!self.isRunning) {
            self.isRunning = true;
            const thread: ?*Thread = (Inheritance.jx(Inheritance.callStatic(Thread, "create2", .{ self, String.literal("GDPreview") })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((thread orelse { Inheritance.raiseNull(); return; }), "setDaemon", .{ true })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((thread orelse { Inheritance.raiseNull(); return; }), "start", .{  })) orelse return);
        }
    }
    

    pub fn run(self: *Self) void {
        while (true) {
            const jrcl_N68784 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68784);
            var nextProject: ?*String = null;
            var nextEdited: ?*String = null;
            var isNextShown: bool = false;
            {
                const monitor_N68897 = Object.monitor(JavaRc.rd(self.lockObject));
                if (Inheritance.thrown()) return;
                _ = monitor_N68897.enter();
                defer monitor_N68897.exit();
                nextProject = JavaRc.rd(self.project);
                nextEdited = JavaRc.rd(self.edited);
                isNextShown = self.isShown;
                JavaRc.store(&self.project, null);
                JavaRc.store(&self.edited, null);
                self.isShown = false;
                if ((Object.isNull(nextProject) and !isNextShown)) {
                    self.isRunning = false;
                    return;
                }
            }
            { // try
                jtry_11: {
                const isNew: bool = (Inheritance.jx(self.connect()) orelse break :jtry_11);
                const path: ?*String = Inheritance.upcast(?*String, (if ((Object.isNull(nextProject) and isNew)) JavaRc.rd(self.lastProject) else nextProject));
                if ((!Object.isNull(path) and ((Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); break :jtry_11; }), "length", .{  })) orelse break :jtry_11) > @as(i32, 0)))) {
                    JavaRc.store(&self.lastProject, path);
                    const file: ?*File = (Inheritance.jx(Inheritance.callStatic(File, "create1", .{ path })) orelse break :jtry_11);
                    var command: ?*String = Inheritance.upcast(?*String, String.plus(JavaRc.rd(GDNativePreview.LOAD), (Inheritance.jx(Inheritance.callStatic(URLEncoder, "encode", .{ (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((file orelse { Inheritance.raiseNull(); break :jtry_11; }), "getAbsoluteFile", .{  })) orelse break :jtry_11) orelse { Inheritance.raiseNull(); break :jtry_11; }), "getParent", .{  })) orelse break :jtry_11), JavaRc.rd(GDNativePreview.ENCODING) })) orelse break :jtry_11)));
                    if (!Object.isNull(nextEdited)) {
                        command = Inheritance.upcast(@TypeOf(command), String.plus(String.plus(command, JavaRc.rd(GDNativePreview.EDITED)), (Inheritance.jx(Inheritance.callStatic(URLEncoder, "encode", .{ (Inheritance.jx(Inheritance.call(((Inheritance.jx(self.write(nextEdited)) orelse break :jtry_11) orelse { Inheritance.raiseNull(); break :jtry_11; }), "getPath", .{  })) orelse break :jtry_11), JavaRc.rd(GDNativePreview.ENCODING) })) orelse break :jtry_11)));
                    }
                    _ = (Inheritance.jx(self.request(command)) orelse break :jtry_11);
                }
                if ((isNextShown and !(Inheritance.jx(Inheritance.call(((Inheritance.jx(self.request(JavaRc.rd(GDNativePreview.SHOW))) orelse break :jtry_11) orelse { Inheritance.raiseNull(); break :jtry_11; }), "equals", .{ JavaRc.rd(GDNativePreview.OPEN) })) orelse break :jtry_11))) {
                    _ = (Inheritance.jx(self.open()) orelse break :jtry_11);
                }
                }
                if (Inheritance.thrown()) {
                if (Inheritance.caught(Exception)) |e| {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.logUtil) orelse { Inheritance.raiseNull(); return; }), "put", .{ String.literal("The preview server did not answer"), self, String.literal("run"), e })) orelse return);
                }
                }
                if (Inheritance.thrown()) return;
            }
        }
    }
    

    // throws IOException
    pub fn write(self: *Self, text: ?*String) ?*File {
        const JReturn_12 = ?*File;
        const folder: ?*File = (Inheritance.jx(Inheritance.callStatic(File, "create2", .{ (Inheritance.jx(Inheritance.callStatic(File, "create2", .{ JavaRc.rd(self.home), String.literal("work") })) orelse return Inheritance.none(JReturn_12)), String.literal("edited") })) orelse return Inheritance.none(JReturn_12));
        _ = (Inheritance.jx(Inheritance.call((folder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "mkdirs", .{  })) orelse return Inheritance.none(JReturn_12));
        const file: ?*File = (Inheritance.jx(Inheritance.callStatic(File, "create2", .{ folder, String.literal("game.json") })) orelse return Inheritance.none(JReturn_12));
        const output: ?*FileOutputStream = (Inheritance.jx(Inheritance.callStatic(FileOutputStream, "create1", .{ file })) orelse return Inheritance.none(JReturn_12));
        { // try
            {
            jtry_13: {
            _ = (Inheritance.jx(jcall_N70500: { const jcall_N70500_jo = output; const jcall_N70500_ja = .{ (Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); break :jtry_13; }), "getBytes", .{ JavaRc.rd(GDNativePreview.ENCODING) })) orelse break :jtry_13) }; break :jcall_N70500 Inheritance.call((jcall_N70500_jo orelse { Inheritance.raiseNull(); break :jtry_13; }), "write", jcall_N70500_ja); }) orelse break :jtry_13);
            }
            }
            const jsaved_13 = Inheritance.takeException();
            {
            _ = (Inheritance.jx(Inheritance.call((output orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "close", .{  })) orelse return Inheritance.none(JReturn_12));
            }
            Inheritance.restoreException(jsaved_13);
            if (Inheritance.thrown()) return Inheritance.none(JReturn_12);
        }
        return Inheritance.upcast(?*File, file);
    }
    

    // throws Exception
    pub fn connect(self: *Self) bool {
        const JReturn_14 = bool;
        if ((Inheritance.jx(self.isAnswering()) orelse return Inheritance.none(JReturn_14))) {
            if (((Inheritance.jx(Inheritance.call(((Inheritance.jx(self.request(JavaRc.rd(GDNativePreview.STATUS))) orelse return Inheritance.none(JReturn_14)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "indexOf", .{ JavaRc.rd(GDNativePreview.PROTOCOL) })) orelse return Inheritance.none(JReturn_14)) >= @as(i32, 0))) {
                return false;
            }
            _ = (Inheritance.jx(self.request(JavaRc.rd(GDNativePreview.STOP))) orelse return Inheritance.none(JReturn_14));
            {
                var index: i32 = 0;
                while (((index < GDNativePreview.TRIES) and (Inheritance.jx(self.isAnswering()) orelse return Inheritance.none(JReturn_14)))) : (index +%= 1) {
                const jrcl_N70845 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70845);
                _ = (Inheritance.jx((std.Io.sleep(std.Io.Threaded.global_single_threaded.io(), std.Io.Duration.fromMilliseconds(GDNativePreview.TRY_MILLIS), .awake) catch {})) orelse return Inheritance.none(JReturn_14));
                }
            }
        }
        const java: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.callStatic(System, "getProperty", .{ String.literal("allbinary.gd.preview.java"), (Inheritance.jx((Inheritance.jx(Inheritance.callStatic(File, "create2", .{ (Inheritance.jx(Inheritance.callStatic(File, "create2", .{ (Inheritance.jx(Inheritance.callStatic(System, "getProperty", .{ String.literal("java.home") })) orelse return Inheritance.none(JReturn_14)), String.literal("bin") })) orelse return Inheritance.none(JReturn_14)), String.literal("java") })) orelse return Inheritance.none(JReturn_14)).getPath()) orelse return Inheritance.none(JReturn_14)) })) orelse return Inheritance.none(JReturn_14)));
        const builder: ?*ProcessBuilder = (Inheritance.jx(Inheritance.callStatic(ProcessBuilder, "create1", .{ Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, java), Inheritance.upcast(?*String, String.literal("-Xmx2500m")), Inheritance.upcast(?*String, String.literal("-Dallbinary.preview.parent=true")), Inheritance.upcast(?*String, String.plus(String.literal("-Djava.io.tmpdir="), (Inheritance.jx((Inheritance.jx(Inheritance.callStatic(File, "create2", .{ JavaRc.rd(self.home), String.literal("work") })) orelse return Inheritance.none(JReturn_14)).getPath()) orelse return Inheritance.none(JReturn_14)))), Inheritance.upcast(?*String, String.literal("-jar")), Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(GDNativePreview.library(JavaRc.rd(self.home))) orelse return Inheritance.none(JReturn_14)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "getPath", .{  })) orelse return Inheritance.none(JReturn_14))), Inheritance.upcast(?*String, String.plus((Inheritance.jx((Inheritance.jx(Inheritance.callStatic(URL, "create1", .{ JavaRc.rd(self.address) })) orelse return Inheritance.none(JReturn_14)).getPort()) orelse return Inheritance.none(JReturn_14)), String.literal(""))), Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.home) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "getPath", .{  })) orelse return Inheritance.none(JReturn_14))) }) })) orelse return Inheritance.none(JReturn_14));
        _ = (Inheritance.jx(jcall_N71493: { const jcall_N71493_jo = builder; const jcall_N71493_ja = .{ (Inheritance.jx(Inheritance.callStatic(File, "create2", .{ (Inheritance.jx(Inheritance.callStatic(File, "create2", .{ JavaRc.rd(self.home), String.literal("templates") })) orelse return Inheritance.none(JReturn_14)), String.literal("GDToolJavaLibraryM") })) orelse return Inheritance.none(JReturn_14)) }; break :jcall_N71493 Inheritance.call((jcall_N71493_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "directory", jcall_N71493_ja); }) orelse return Inheritance.none(JReturn_14));
        _ = (Inheritance.jx(Inheritance.call((builder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "redirectErrorStream", .{ true })) orelse return Inheritance.none(JReturn_14));
        JavaRc.store(&self.process, Inheritance.upcast(@TypeOf(self.process), (Inheritance.jx(Inheritance.call((builder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "start", .{  })) orelse return Inheritance.none(JReturn_14))));
        const output: ?*Thread = (Inheritance.jx(Inheritance.callStatic(Thread, "create2", .{ (Inheritance.jx(Output.create1((Inheritance.jx(Inheritance.call((JavaRc.rd(self.process) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "getInputStream", .{  })) orelse return Inheritance.none(JReturn_14)))) orelse return Inheritance.none(JReturn_14)), String.literal("GDPreviewOutput") })) orelse return Inheritance.none(JReturn_14));
        _ = (Inheritance.jx(Inheritance.call((output orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "setDaemon", .{ true })) orelse return Inheritance.none(JReturn_14));
        _ = (Inheritance.jx(Inheritance.call((output orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "start", .{  })) orelse return Inheritance.none(JReturn_14));
        {
            var index: i32 = 0;
            while ((index < GDNativePreview.TRIES)) : (index +%= 1) {
            const jrcl_N71841 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71841);
            _ = (Inheritance.jx((std.Io.sleep(std.Io.Threaded.global_single_threaded.io(), std.Io.Duration.fromMilliseconds(GDNativePreview.TRY_MILLIS), .awake) catch {})) orelse return Inheritance.none(JReturn_14));
            if ((Inheritance.jx(self.isAnswering()) orelse return Inheritance.none(JReturn_14))) {
                return true;
            }
            }
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.process) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "destroy", .{  })) orelse return Inheritance.none(JReturn_14));
        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IOException, "create1", .{ JavaRc.rd(self.address) })) orelse return Inheritance.none(JReturn_14))); return Inheritance.none(JReturn_14); }
    }
    

    pub fn isAnswering(self: *Self) bool {
        const JReturn_17 = bool;
        { // try
            jtry_18: {
            _ = (Inheritance.jx(self.request(JavaRc.rd(GDNativePreview.STATUS))) orelse break :jtry_18);
            return true;
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(IOException)) |_| {
            return false;
            }
            }
            if (Inheritance.thrown()) return Inheritance.none(JReturn_17);
            unreachable;
        }
    }
    

    // throws IOException
    pub fn request(self: *Self, command: ?*String) ?*String {
        const JReturn_19 = ?*String;
        const connection: ?*HttpURLConnection = Inheritance.upcast(?*HttpURLConnection, (Inheritance.jx(Inheritance.cast(?*HttpURLConnection, (Inheritance.jx((Inheritance.jx(Inheritance.callStatic(URL, "create1", .{ String.plus(String.plus(JavaRc.rd(self.address), String.literal("preview/")), command) })) orelse return Inheritance.none(JReturn_19)).openConnection()) orelse return Inheritance.none(JReturn_19)))) orelse return Inheritance.none(JReturn_19)));
        _ = (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "setConnectTimeout", .{ GDNativePreview.CONNECT_MILLIS })) orelse return Inheritance.none(JReturn_19));
        _ = (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "setReadTimeout", .{ GDNativePreview.READ_MILLIS })) orelse return Inheritance.none(JReturn_19));
        { // try
            var jgo_20: u8 = 0;
            var jret_20: ?*String = undefined;
            jfin_20: {
            jtry_20: {
            if (((Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); break :jtry_20; }), "getResponseCode", .{  })) orelse break :jtry_20) != Inheritance.Declaring(HttpURLConnection, "HTTP_OK").HTTP_OK)) {
                { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IOException, "create1", .{ String.plus(String.plus(command, String.literal(" ")), (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); break :jtry_20; }), "getResponseCode", .{  })) orelse break :jtry_20)) })) orelse break :jtry_20)); break :jtry_20; }
            }
            const answer: ?*StringBuilder = (Inheritance.jx(StringBuilder.create()) orelse break :jtry_20);
            const input: ?*InputStream = Inheritance.upcast(?*InputStream, (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); break :jtry_20; }), "getInputStream", .{  })) orelse break :jtry_20));
            { // try
                {
                jtry_21: {
                var next: i32 = (Inheritance.jx(Inheritance.call((input orelse { Inheritance.raiseNull(); break :jtry_21; }), "read", .{  })) orelse break :jtry_21);
                while ((next != -1)) {
                    const jrcl_N72893 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72893);
                    _ = (Inheritance.jx(Inheritance.call((answer orelse { Inheritance.raiseNull(); break :jtry_21; }), "append", .{ Inheritance.number(u16, next) })) orelse break :jtry_21);
                    next = (Inheritance.jx(Inheritance.call((input orelse { Inheritance.raiseNull(); break :jtry_21; }), "read", .{  })) orelse break :jtry_21);
                }
                }
                }
                const jsaved_21 = Inheritance.takeException();
                {
                _ = (Inheritance.jx(Inheritance.call((input orelse { Inheritance.raiseNull(); break :jtry_20; }), "close", .{  })) orelse break :jtry_20);
                }
                Inheritance.restoreException(jsaved_21);
                if (Inheritance.thrown()) break :jtry_20;
            }
            { jret_20 = Inheritance.upcast(?*String, Inheritance.upcast(?*String, (Inheritance.jx(Object.toString(Object.of(answer))) orelse break :jtry_20))); jgo_20 = 1; break :jfin_20; }
            }
            }
            const jsaved_20 = Inheritance.takeException();
            {
            _ = (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }), "disconnect", .{  })) orelse return Inheritance.none(JReturn_19));
            }
            Inheritance.restoreException(jsaved_20);
            if (Inheritance.thrown()) return Inheritance.none(JReturn_19);
            if (jgo_20 == 1) { return jret_20; }
            unreachable;
        }
    }
    

    // throws IOException
    pub fn open(self: *Self) void {
        if ((Inheritance.jx(Inheritance.call(String.literal("true").?, "equals", .{ (Inheritance.jx(Inheritance.callStatic(System, "getProperty", .{ String.literal("allbinary.test.blockExternalLaunch") })) orelse return) })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.logUtil) orelse { Inheritance.raiseNull(); return; }), "putF", .{ String.plus(String.literal("Blocked "), JavaRc.rd(self.address)), self, String.literal("open") })) orelse return);
            return;
        }
        const system: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.callStatic(System, "getProperty", .{ String.literal("os.name"), String.literal("") })) orelse return) orelse { Inheritance.raiseNull(); return; }), "toLowerCase", .{  })) orelse return));
        var command: []?*String = &.{};
        if ((Inheritance.jx(Inheritance.call((system orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("windows") })) orelse return)) {
            command = Inheritance.upcast(@TypeOf(command), Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("rundll32")), Inheritance.upcast(?*String, String.literal("url.dll,FileProtocolHandler")), Inheritance.upcast(?*String, JavaRc.rd(self.address)) }));
        } else if ((Inheritance.jx(Inheritance.call((system orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("mac") })) orelse return)) {
            command = Inheritance.upcast(@TypeOf(command), Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("open")), Inheritance.upcast(?*String, JavaRc.rd(self.address)) }));
        } else {
            command = Inheritance.upcast(@TypeOf(command), Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("xdg-open")), Inheritance.upcast(?*String, JavaRc.rd(self.address)) }));
        }
        _ = (Inheritance.jx(Inheritance.callStatic(ProcessBuilder, "create1", .{ command })) orelse return).start();
    }
    // A process waits when nobody reads what it prints. 
    pub const Output = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Output";
        pub const java_virtual = true;
        pub const java_interfaces = .{ Runnable };
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        input: ?*InputStream = null,
    // Implements Runnable

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(input: ?*InputStream) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1(input);
            return this;
        }

        pub fn jinit1(this: *Self1, input: ?*InputStream) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.input, input);
        }
        

        pub fn run(self: *Self1) void {
            const bytes: []i8 = array_N73953: { const array_N73953_array = Inheritance.allocateArray(i8, @intCast(4096)) catch unreachable; @memset(array_N73953_array, 0); break :array_N73953 array_N73953_array; };
            { // try
                jtry_26: {
                while (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.input) orelse { Inheritance.raiseNull(); break :jtry_26; }), "read", .{ bytes })) orelse break :jtry_26) >= @as(i32, 0))) {
                }
                }
                if (Inheritance.thrown()) {
                if (Inheritance.caught(IOException)) |_| {
                }
                }
                if (Inheritance.thrown()) return;
            }
        }
    };
};

