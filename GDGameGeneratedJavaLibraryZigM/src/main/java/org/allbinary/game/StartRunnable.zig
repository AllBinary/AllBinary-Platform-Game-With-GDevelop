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
const allocator = std.heap.page_allocator;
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
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    demoGameMidlet: ?*DemoGameMidlet = null,
    startDemoGameMidletEvent: ?*DemoGameMidletEvent = null,
    // Implements Runnable

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        
    }
    

    pub fn create1(demoGameMidlet: ?*DemoGameMidlet) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(demoGameMidlet);
        return this;
    }

    pub fn jinit1(this: *Self, demoGameMidlet: ?*DemoGameMidlet) void {
        _ = &this;
        this.initFields();
        this.demoGameMidlet = demoGameMidlet;
        this.startDemoGameMidletEvent = Inheritance.callStatic(DemoGameMidletEvent, "create2", .{ this.demoGameMidlet, Inheritance.fieldPointer(DemoGameMidletStateFactory.getInstance().?, "START_DEMO").* });
    }
    

    pub fn run(self: *Self) void {
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(Inheritance.fieldPointer(CommonLabels.getInstance().?, "START_LABEL").*, String.literal("GameCanvasRunnableInterface")), self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
            _ = Inheritance.call(self.demoGameMidlet.?, "commandAction", .{ Inheritance.fieldPointer(MyCommandsFactory.getInstance().?, "SET_DISPLAYABLE").*, ProgressCanvasFactory.getInstance() });
            _ = Inheritance.call(self.demoGameMidlet.?, "setGameCanvasRunnableInterface", .{ Inheritance.call(self.demoGameMidlet.?, "createDemoGameCanvasRunnableInterface", .{  }) });
            _ = Inheritance.call(self.demoGameMidlet.?, "demoSetup", .{  });
            _ = Inheritance.call(DemoGameMidletEventHandler.getInstance().?, "fireEvent", .{ self.startDemoGameMidletEvent });
            _ = Inheritance.call(self.demoGameMidlet.?, "startGameCanvasRunnableInterface", .{  });
            _ = Inheritance.call(self.demoGameMidlet.?, "postDemoSetup", .{  });
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "END_RUNNABLE").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
    }
};

