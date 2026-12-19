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
// package org.allbinary.input.motion.button

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const NullAnimationFactory = @import("org/allbinary/animation/NullAnimationFactory.zig").NullAnimationFactory;
const CellPositionFactory = @import("org/allbinary/graphics/CellPositionFactory.zig").CellPositionFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameNeededWithSensorTouchButtonsBuilder = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.GDGameNeededWithSensorTouchButtonsBuilder";
    base: BaseTouchInput = undefined,
    logUtil: ?*LogUtil = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getList(self: *Self) ?*BasicArrayList {
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").* });
            const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
            const touchButtonLocationHelper: ?*TouchButtonLocationHelper = TouchButtonLocationHelper.create();
            const basicTouchButtonCellPositionFactory: ?*BasicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory.create();
            const commonButtons: ?*CommonButtons = Inheritance.upcast(?*CommonButtons, CommonButtons.getInstance());
            const animationInterface: ?*Animation = Inheritance.upcast(?*Animation, Inheritance.call(NullAnimationFactory.getFactoryInstance().?, "getInstance", .{ 0 }));
            const hintAnimationInterface: ?*Animation = animationInterface;
            const basicTouchInputFactory: ?*BasicTouchInputFactory = Inheritance.upcast(?*BasicTouchInputFactory, BasicTouchInputFactory.getInstance());
            const LEFT: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(FullTouchButton, "create7", .{ Inheritance.fieldPointer(basicTouchInputFactory.?, "LEFT").*, animationInterface, hintAnimationInterface, Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "BOTTOM_LEFT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            const LEFT2: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(FullTouchButton, "create7", .{ Inheritance.fieldPointer(basicTouchInputFactory.?, "LEFT").*, animationInterface, hintAnimationInterface, Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "BOTTOM_SECOND_FROM_LEFT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            const LEFT3: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(FullTouchButton, "create7", .{ Inheritance.fieldPointer(basicTouchInputFactory.?, "LEFT").*, animationInterface, hintAnimationInterface, Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "SECOND_FROM_BOTTOM_LEFT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            const LEFT4: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(FullTouchButton, "create7", .{ Inheritance.fieldPointer(basicTouchInputFactory.?, "LEFT").*, animationInterface, hintAnimationInterface, Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "SECOND_FROM_BOTTOM_SECOND_FROM_LEFT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            const RIGHT: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(FullTouchButton, "create7", .{ Inheritance.fieldPointer(basicTouchInputFactory.?, "RIGHT").*, animationInterface, hintAnimationInterface, Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "BOTTOM_RIGHT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            const RIGHT2: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(FullTouchButton, "create7", .{ Inheritance.fieldPointer(basicTouchInputFactory.?, "RIGHT").*, animationInterface, hintAnimationInterface, Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "BOTTOM_SECOND_FROM_RIGHT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            const RIGHT3: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(FullTouchButton, "create7", .{ Inheritance.fieldPointer(basicTouchInputFactory.?, "RIGHT").*, animationInterface, hintAnimationInterface, Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "SECOND_FROM_BOTTOM_RIGHT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            const RIGHT4: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(FullTouchButton, "create7", .{ Inheritance.fieldPointer(basicTouchInputFactory.?, "RIGHT").*, animationInterface, hintAnimationInterface, Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            _ = Inheritance.call(list.?, "add", .{ LEFT });
            _ = Inheritance.call(list.?, "add", .{ LEFT2 });
            _ = Inheritance.call(list.?, "add", .{ LEFT3 });
            _ = Inheritance.call(list.?, "add", .{ LEFT4 });
            _ = Inheritance.call(list.?, "add", .{ RIGHT });
            _ = Inheritance.call(list.?, "add", .{ RIGHT2 });
            _ = Inheritance.call(list.?, "add", .{ RIGHT3 });
            _ = Inheritance.call(list.?, "add", .{ RIGHT4 });
            if (!Object.same(Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "THIRD_FROM_BOTTOM_RIGHT").*, Inheritance.fieldPointer(CellPositionFactory.getInstance().?, "NONE").*)) {
                const WEAPON: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(TouchButton, "createButton", .{ Inheritance.fieldPointer(basicTouchInputFactory.?, "SPECIAL_BUTTON_FIVE").*, TouchButtonGenericActionResource.getInstance(), Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "THIRD_FROM_BOTTOM_RIGHT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
                _ = Inheritance.call(list.?, "add", .{ WEAPON });
            }
            const SPECIAL3: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(TouchButton, "createButton", .{ Inheritance.fieldPointer(basicTouchInputFactory.?, "SPECIAL_BUTTON_SIX").*, TouchButtonGenericActionResource.getInstance(), Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "TOP_LEFT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            const SPECIAL4: ?*TouchButton = Inheritance.upcast(?*TouchButton, Inheritance.callStatic(TouchButton, "createButton", .{ Inheritance.fieldPointer(basicTouchInputFactory.?, "SPECIAL_BUTTON_SEVEN_TESTING_ONLY").*, TouchButtonGenericActionResource.getInstance(), Inheritance.fieldPointer(commonButtons.?, "NORMAL_BUTTON").*, Inheritance.fieldPointer(basicTouchButtonCellPositionFactory.?, "TOP_SECOND_FROM_LEFT").*, Inheritance.call(touchButtonLocationHelper.?, "getColumnsRemainderHalf", .{  }), Inheritance.call(touchButtonLocationHelper.?, "getRowsRemainderHalf", .{  }) }));
            _ = Inheritance.call(list.?, "add", .{ SPECIAL3 });
            _ = Inheritance.call(list.?, "add", .{ SPECIAL4 });
            return Inheritance.upcast(?*BasicArrayList, list);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "GET_LIST").*, e });
//             return Inheritance.upcast(?*BasicArrayList, Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }));
    }
};

