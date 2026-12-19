// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GameInputStrings = @import("org/allbinary/game/input/GameInputStrings.zig").GameInputStrings;
const PlayerGameInput = @import("org/allbinary/game/input/PlayerGameInput.zig").PlayerGameInput;
const PlayerInput = @import("org/allbinary/game/input/PlayerInput.zig").PlayerInput;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GDSceneGlobals = @import("org/allbinary/game/canvas/GDSceneGlobals.zig").GDSceneGlobals;
const GDSpecialAnimation = @import("org/allbinary/game/canvas/GDSpecialAnimation.zig").GDSpecialAnimation;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameInputProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDGameInputProcessor";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    gameInputStrings: ?*GameInputStrings = null,
    gameKeyEventList: ?*BasicArrayList = null,
    removalGameKeyEventList: ?*BasicArrayList = null,
    keyEventList: ?*BasicArrayList = null,
    removalKeyEventList: ?*BasicArrayList = null,
    playerGameInput: ?*PlayerGameInput = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.gameInputStrings = Inheritance.upcast(?*GameInputStrings, GameInputStrings.getInstance());
        this.gameKeyEventList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.removalGameKeyEventList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.keyEventList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.removalKeyEventList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.playerGameInput = Inheritance.upcast(?*PlayerGameInput, Inheritance.callStatic(PlayerInput, "create5", .{ this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0 }));
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    // throws Exception
    pub fn process(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager, specialAnimation: ?*Animation) void {
        if (Object.same(specialAnimation, SpecialAnimation.getInstance())) {
            return;
        }
        const globals: ?*GDSceneGlobals = Inheritance.upcast(?*GDSceneGlobals, Inheritance.call((Inheritance.cast(?*GDSpecialAnimation, specialAnimation)).?, "getGlobals", .{  }));
        var gameKeyEvent: ?*GameKeyEvent = null;
        const size: i32 = Inheritance.call(self.gameKeyEventList.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            gameKeyEvent = Inheritance.upcast(@TypeOf(gameKeyEvent), Inheritance.cast(?*GameKeyEvent, Inheritance.call(self.gameKeyEventList.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.fieldPointer(globals.?, "inputProcessorArray").*[@intCast(Inheritance.call(gameKeyEvent.?, "getKey", .{  }))].?, "processEvent", .{ allbinaryLayerManager, gameKeyEvent });
            }
        }
        const size2: i32 = Inheritance.call(self.removalGameKeyEventList.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size2) : (index += 1) {
            gameKeyEvent = Inheritance.upcast(@TypeOf(gameKeyEvent), Inheritance.cast(?*GameKeyEvent, Inheritance.call(self.removalGameKeyEventList.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.fieldPointer(globals.?, "inputProcessorArray").*[@intCast(Inheritance.call(gameKeyEvent.?, "getKey", .{  }))].?, "processReleasedEvent", .{ allbinaryLayerManager, gameKeyEvent });
            }
        }
        var keyAsInteger: ?*Integer = null;
        const size3: i32 = Inheritance.call(self.keyEventList.?, "size", .{  });
        if (size3 > 0) {
            keyAsInteger = Inheritance.upcast(@TypeOf(keyAsInteger), Inheritance.cast(?*Integer, Inheritance.call(self.keyEventList.?, "get", .{ 0 })));
            _ = Inheritance.call(Inheritance.fieldPointer(globals.?, "anyKeyProcessorArray").*[@intCast(0)].?, "process", .{ allbinaryLayerManager, keyAsInteger });
        }
        {
            var index: i32 = 0;
            while (index < size3) : (index += 1) {
            keyAsInteger = Inheritance.upcast(@TypeOf(keyAsInteger), Inheritance.cast(?*Integer, Inheritance.call(self.keyEventList.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.fieldPointer(globals.?, "unmappedInputProcessorArray").*[@intCast(Inheritance.call(keyAsInteger.?, "intValue", .{  }))].?, "process", .{ allbinaryLayerManager, keyAsInteger });
            }
        }
        const size4: i32 = Inheritance.call(self.removalKeyEventList.?, "size", .{  });
        {
            var index: i32 = 0;
            while (index < size4) : (index += 1) {
            keyAsInteger = Inheritance.upcast(@TypeOf(keyAsInteger), Inheritance.cast(?*Integer, Inheritance.call(self.removalKeyEventList.?, "get", .{ index })));
            _ = Inheritance.call(Inheritance.fieldPointer(globals.?, "unmappedInputProcessorArray").*[@intCast(Inheritance.call(keyAsInteger.?, "intValue", .{  }))].?, "processReleased", .{ allbinaryLayerManager, keyAsInteger });
            }
        }
        _ = Inheritance.call(self, "processInput", .{ allbinaryLayerManager });
    }
    

    // throws Exception
    pub fn processInput(self: *Self, allbinaryLayerManager: ?*AllBinaryLayerManager) void {
        _ = allbinaryLayerManager;
        { // try
            _ = Inheritance.call(self.playerGameInput.?, "update", .{  });
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.gameInputStrings.?, "PROCESS_INPUT").* });
    }
    

    pub fn getPlayerGameInput(self: *Self) ?*PlayerGameInput {
        return Inheritance.upcast(?*PlayerGameInput, self.playerGameInput);
    }
    

    pub fn getGameKeyEventList(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.gameKeyEventList);
    }
};

