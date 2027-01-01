//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
// Generated Code Do Not Modify
// package org.allbinary.game

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DemoGameMidlet = @import("org/allbinary/game/midlet/DemoGameMidlet.zig").DemoGameMidlet;
const DemoGameMidletEvent = @import("org/allbinary/game/midlet/DemoGameMidletEvent.zig").DemoGameMidletEvent;
const DemoGameMidletEventHandler = @import("org/allbinary/game/midlet/DemoGameMidletEventHandler.zig").DemoGameMidletEventHandler;
const DemoGameMidletStateFactory = @import("org/allbinary/game/midlet/DemoGameMidletStateFactory.zig").DemoGameMidletStateFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
const MyCommandsFactory = @import("org/allbinary/graphics/displayable/command/MyCommandsFactory.zig").MyCommandsFactory;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;

//Similar to DemoRunnable
pub const StartRunnable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.StartRunnable";
    pub const java_virtual = true;
    pub const java_interfaces = .{ Runnable };
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    demoGameMidlet: ?*DemoGameMidlet = null,
    startDemoGameMidletEvent: ?*DemoGameMidletEvent = null,
    // Implements Runnable

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.commonStrings, Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return)));
        
        
    }
    

    pub fn create1(demoGameMidlet: ?*DemoGameMidlet) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1(demoGameMidlet);
        return this;
    }

    pub fn jinit1(this: *Self, demoGameMidlet: ?*DemoGameMidlet) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.demoGameMidlet, demoGameMidlet);
        JavaRc.store(&this.startDemoGameMidletEvent, (Inheritance.jx(Inheritance.callStatic(DemoGameMidletEvent, "create2", .{ JavaRc.rd(this.demoGameMidlet), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(DemoGameMidletStateFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "START_DEMO").*) })) orelse return));
    }
    

    pub fn run(self: *Self) void {
        { // try
            jtry_3: {
            _ = (Inheritance.jx(jcall_N66259: { const jcall_N66259_jo = JavaRc.rd(self.logUtil); const jcall_N66259_ja = .{ String.plus(JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(CommonLabels.getInstance()) orelse break :jtry_3) orelse { Inheritance.raiseNull(); break :jtry_3; }), "START_LABEL").*), String.literal("GameCanvasRunnableInterface")), self, JavaRc.rd(Inheritance.fieldPointer((self.commonStrings orelse { Inheritance.raiseNull(); break :jtry_3; }), "RUN").*) }; break :jcall_N66259 Inheritance.call((jcall_N66259_jo orelse { Inheritance.raiseNull(); break :jtry_3; }), "putF", jcall_N66259_ja); }) orelse break :jtry_3);
            _ = (Inheritance.jx(jcall_N66372: { const jcall_N66372_jo = JavaRc.rd(self.demoGameMidlet); const jcall_N66372_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(MyCommandsFactory.getInstance()) orelse break :jtry_3) orelse { Inheritance.raiseNull(); break :jtry_3; }), "SET_DISPLAYABLE").*), (Inheritance.jx(ProgressCanvasFactory.getInstance()) orelse break :jtry_3) }; break :jcall_N66372 Inheritance.call((jcall_N66372_jo orelse { Inheritance.raiseNull(); break :jtry_3; }), "commandAction", jcall_N66372_ja); }) orelse break :jtry_3);
            _ = (Inheritance.jx(jcall_N66464: { const jcall_N66464_jo = JavaRc.rd(self.demoGameMidlet); const jcall_N66464_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(self.demoGameMidlet) orelse { Inheritance.raiseNull(); break :jtry_3; }), "createDemoGameCanvasRunnableInterface", .{  })) orelse break :jtry_3) }; break :jcall_N66464 (jcall_N66464_jo orelse { Inheritance.raiseNull(); break :jtry_3; }).base.setGameCanvasRunnableInterface(jcall_N66464_ja[0]); }) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.demoGameMidlet) orelse { Inheritance.raiseNull(); break :jtry_3; }), "demoSetup", .{  })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(DemoGameMidletEventHandler.getInstance()) orelse break :jtry_3) orelse { Inheritance.raiseNull(); break :jtry_3; }), "fireEvent", .{ JavaRc.rd(self.startDemoGameMidletEvent) })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.demoGameMidlet) orelse { Inheritance.raiseNull(); break :jtry_3; }), "startGameCanvasRunnableInterface", .{  })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.demoGameMidlet) orelse { Inheritance.raiseNull(); break :jtry_3; }), "postDemoSetup", .{  })) orelse break :jtry_3);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.logUtil) orelse { Inheritance.raiseNull(); break :jtry_3; }), "putF", .{ JavaRc.rd(Inheritance.fieldPointer((self.commonStrings orelse { Inheritance.raiseNull(); break :jtry_3; }), "END_RUNNABLE").*), self, JavaRc.rd(Inheritance.fieldPointer((self.commonStrings orelse { Inheritance.raiseNull(); break :jtry_3; }), "RUN").*) })) orelse break :jtry_3);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.logUtil) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((self.commonStrings orelse { Inheritance.raiseNull(); return; }), "EXCEPTION").*), self, JavaRc.rd(Inheritance.fieldPointer((self.commonStrings orelse { Inheritance.raiseNull(); return; }), "RUN").*), e })) orelse return);
            }
            }
            if (Inheritance.thrown()) return;
        }
    }
};

