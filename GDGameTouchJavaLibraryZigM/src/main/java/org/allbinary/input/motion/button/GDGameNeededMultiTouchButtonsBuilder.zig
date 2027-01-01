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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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

pub const GDGameNeededMultiTouchButtonsBuilder = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.motion.button.GDGameNeededMultiTouchButtonsBuilder";
    base: BaseTouchInput = undefined,
    logUtil: ?*LogUtil = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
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
    

    pub fn getList(self: *Self) ?*BasicArrayList {
        const JReturn_1 = ?*BasicArrayList;
        @setEvalBranchQuota(5152);
        { // try
            jtry_2: {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.logUtil) orelse { Inheritance.raiseNull(); break :jtry_2; }), "putF", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.commonStrings orelse { Inheritance.raiseNull(); break :jtry_2; }), "START").*), self, JavaRc.rd(Inheritance.fieldPointer((self.base.commonStrings orelse { Inheritance.raiseNull(); break :jtry_2; }), "CONSTRUCTOR").*) })) orelse break :jtry_2);
            const list: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse break :jtry_2));
            const touchButtonLocationHelper: ?*TouchButtonLocationHelper = (Inheritance.jx(TouchButtonLocationHelper.create()) orelse break :jtry_2); defer Inheritance.free(touchButtonLocationHelper);
            const basicTouchButtonCellPositionFactory: ?*BasicTouchButtonCellPositionFactory = (Inheritance.jx(BasicTouchButtonCellPositionFactory.create()) orelse break :jtry_2);
            const animationInterface: ?*Animation = Inheritance.upcast(?*Animation, (Inheritance.jx(((Inheritance.jx(NullAnimationFactory.getFactoryInstance()) orelse break :jtry_2) orelse { Inheritance.raiseNull(); break :jtry_2; }).getInstance(0)) orelse break :jtry_2));
            const hintAnimationInterface: ?*Animation = animationInterface;
            const commonButtons: ?*CommonButtons = Inheritance.upcast(?*CommonButtons, (Inheritance.jx(CommonButtons.getInstance()) orelse break :jtry_2));
            const basicTouchInputFactory: ?*BasicTouchInputFactory = Inheritance.upcast(?*BasicTouchInputFactory, (Inheritance.jx(BasicTouchInputFactory.getInstance()) orelse break :jtry_2));
            const UP: ?*TouchButton = (Inheritance.jx(Inheritance.callStatic(TouchButton, "create7", .{ JavaRc.rd(Inheritance.fieldPointer((basicTouchInputFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "UP").*), animationInterface, hintAnimationInterface, JavaRc.rd(Inheritance.fieldPointer((commonButtons orelse { Inheritance.raiseNull(); break :jtry_2; }), "NORMAL_BUTTON").*), JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "SECOND_FROM_BOTTOM_LEFT").*), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getColumnsRemainderHalf()) orelse break :jtry_2), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getRowsRemainderHalf()) orelse break :jtry_2) })) orelse break :jtry_2);
            const DOWN: ?*TouchButton = (Inheritance.jx(Inheritance.callStatic(TouchButton, "create7", .{ JavaRc.rd(Inheritance.fieldPointer((basicTouchInputFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "DOWN").*), animationInterface, hintAnimationInterface, JavaRc.rd(Inheritance.fieldPointer((commonButtons orelse { Inheritance.raiseNull(); break :jtry_2; }), "NORMAL_BUTTON").*), JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "BOTTOM_LEFT").*), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getColumnsRemainderHalf()) orelse break :jtry_2), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getRowsRemainderHalf()) orelse break :jtry_2) })) orelse break :jtry_2);
            const LEFT: ?*TouchButton = (Inheritance.jx(Inheritance.callStatic(TouchButton, "create7", .{ JavaRc.rd(Inheritance.fieldPointer((basicTouchInputFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "LEFT").*), animationInterface, hintAnimationInterface, JavaRc.rd(Inheritance.fieldPointer((commonButtons orelse { Inheritance.raiseNull(); break :jtry_2; }), "NORMAL_BUTTON").*), JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "BOTTOM_SECOND_FROM_RIGHT").*), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getColumnsRemainderHalf()) orelse break :jtry_2), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getRowsRemainderHalf()) orelse break :jtry_2) })) orelse break :jtry_2);
            const RIGHT: ?*TouchButton = (Inheritance.jx(Inheritance.callStatic(TouchButton, "create7", .{ JavaRc.rd(Inheritance.fieldPointer((basicTouchInputFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "RIGHT").*), animationInterface, hintAnimationInterface, JavaRc.rd(Inheritance.fieldPointer((commonButtons orelse { Inheritance.raiseNull(); break :jtry_2; }), "NORMAL_BUTTON").*), JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "BOTTOM_RIGHT").*), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getColumnsRemainderHalf()) orelse break :jtry_2), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getRowsRemainderHalf()) orelse break :jtry_2) })) orelse break :jtry_2);
            const LEFT_STRAFE: ?*TouchButton = (Inheritance.jx(Inheritance.callStatic(TouchButton, "create7", .{ JavaRc.rd(Inheritance.fieldPointer((basicTouchInputFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "SPECIAL_BUTTON_FOUR").*), animationInterface, hintAnimationInterface, JavaRc.rd(Inheritance.fieldPointer((commonButtons orelse { Inheritance.raiseNull(); break :jtry_2; }), "NORMAL_BUTTON").*), JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT").*), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getColumnsRemainderHalf()) orelse break :jtry_2), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getRowsRemainderHalf()) orelse break :jtry_2) })) orelse break :jtry_2);
            const RIGHT_STRAFE: ?*TouchButton = (Inheritance.jx(Inheritance.callStatic(TouchButton, "create7", .{ JavaRc.rd(Inheritance.fieldPointer((basicTouchInputFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "SPECIAL_BUTTON_THREE").*), animationInterface, hintAnimationInterface, JavaRc.rd(Inheritance.fieldPointer((commonButtons orelse { Inheritance.raiseNull(); break :jtry_2; }), "NORMAL_BUTTON").*), JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "SECOND_FROM_BOTTOM_RIGHT").*), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getColumnsRemainderHalf()) orelse break :jtry_2), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getRowsRemainderHalf()) orelse break :jtry_2) })) orelse break :jtry_2);
            _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); break :jtry_2; }), "add", .{ UP })) orelse break :jtry_2);
            _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); break :jtry_2; }), "add", .{ DOWN })) orelse break :jtry_2);
            _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); break :jtry_2; }), "add", .{ LEFT })) orelse break :jtry_2);
            _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); break :jtry_2; }), "add", .{ RIGHT })) orelse break :jtry_2);
            _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); break :jtry_2; }), "add", .{ LEFT_STRAFE })) orelse break :jtry_2);
            _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); break :jtry_2; }), "add", .{ RIGHT_STRAFE })) orelse break :jtry_2);
            if (!Object.same(JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "THIRD_FROM_BOTTOM_RIGHT").*), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(CellPositionFactory.getInstance()) orelse break :jtry_2) orelse { Inheritance.raiseNull(); break :jtry_2; }), "NONE").*))) {
                const WEAPON: ?*TouchButton = Inheritance.upcast(?*TouchButton, (Inheritance.jx(Inheritance.callStatic(TouchButton, "createButton", .{ JavaRc.rd(Inheritance.fieldPointer((basicTouchInputFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "SPECIAL_BUTTON_TWO").*), (Inheritance.jx(TouchButtonGenericActionResource.getInstance()) orelse break :jtry_2), JavaRc.rd(Inheritance.fieldPointer((commonButtons orelse { Inheritance.raiseNull(); break :jtry_2; }), "NORMAL_BUTTON").*), JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "THIRD_FROM_BOTTOM_RIGHT").*), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getColumnsRemainderHalf()) orelse break :jtry_2), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getRowsRemainderHalf()) orelse break :jtry_2) })) orelse break :jtry_2));
                _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); break :jtry_2; }), "add", .{ WEAPON })) orelse break :jtry_2);
            }
            const ZOOM_IN: ?*TouchButton = (Inheritance.jx(Inheritance.callStatic(TouchButton, "create7", .{ JavaRc.rd(Inheritance.fieldPointer((basicTouchInputFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "SPECIAL_BUTTON_ONE").*), animationInterface, hintAnimationInterface, JavaRc.rd(Inheritance.fieldPointer((commonButtons orelse { Inheritance.raiseNull(); break :jtry_2; }), "NORMAL_BUTTON").*), JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "TOP_RIGHT").*), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getColumnsRemainderHalf()) orelse break :jtry_2), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getRowsRemainderHalf()) orelse break :jtry_2) })) orelse break :jtry_2);
            const ZOOM_OUT: ?*TouchButton = (Inheritance.jx(Inheritance.callStatic(TouchButton, "create7", .{ JavaRc.rd(Inheritance.fieldPointer((basicTouchInputFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "SPECIAL_BUTTON_FIVE").*), animationInterface, hintAnimationInterface, JavaRc.rd(Inheritance.fieldPointer((commonButtons orelse { Inheritance.raiseNull(); break :jtry_2; }), "NORMAL_BUTTON").*), JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "TOP_LEFT").*), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getColumnsRemainderHalf()) orelse break :jtry_2), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getRowsRemainderHalf()) orelse break :jtry_2) })) orelse break :jtry_2);
            const SPECIAL3: ?*TouchButton = Inheritance.upcast(?*TouchButton, (Inheritance.jx(Inheritance.callStatic(TouchButton, "createButton", .{ JavaRc.rd(Inheritance.fieldPointer((basicTouchInputFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "SPECIAL_BUTTON_SIX").*), (Inheritance.jx(TouchButtonGenericActionResource.getInstance()) orelse break :jtry_2), JavaRc.rd(Inheritance.fieldPointer((commonButtons orelse { Inheritance.raiseNull(); break :jtry_2; }), "NORMAL_BUTTON").*), JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "TOP_LEFT").*), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getColumnsRemainderHalf()) orelse break :jtry_2), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getRowsRemainderHalf()) orelse break :jtry_2) })) orelse break :jtry_2));
            const SPECIAL4: ?*TouchButton = Inheritance.upcast(?*TouchButton, (Inheritance.jx(Inheritance.callStatic(TouchButton, "createButton", .{ JavaRc.rd(Inheritance.fieldPointer((basicTouchInputFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "SPECIAL_BUTTON_SEVEN_TESTING_ONLY").*), (Inheritance.jx(TouchButtonGenericActionResource.getInstance()) orelse break :jtry_2), JavaRc.rd(Inheritance.fieldPointer((commonButtons orelse { Inheritance.raiseNull(); break :jtry_2; }), "NORMAL_BUTTON").*), JavaRc.rd(Inheritance.fieldPointer((basicTouchButtonCellPositionFactory orelse { Inheritance.raiseNull(); break :jtry_2; }), "TOP_SECOND_FROM_LEFT").*), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getColumnsRemainderHalf()) orelse break :jtry_2), (Inheritance.jx((touchButtonLocationHelper orelse { Inheritance.raiseNull(); break :jtry_2; }).getRowsRemainderHalf()) orelse break :jtry_2) })) orelse break :jtry_2));
            _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); break :jtry_2; }), "add", .{ ZOOM_IN })) orelse break :jtry_2);
            _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); break :jtry_2; }), "add", .{ ZOOM_OUT })) orelse break :jtry_2);
            _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); break :jtry_2; }), "add", .{ SPECIAL3 })) orelse break :jtry_2);
            _ = (Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); break :jtry_2; }), "add", .{ SPECIAL4 })) orelse break :jtry_2);
            return Inheritance.upcast(?*BasicArrayList, list);
            }
            if (Inheritance.thrown()) {
            if (Inheritance.caught(Exception)) |e| {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.logUtil) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((self.base.commonStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "EXCEPTION").*), self, JavaRc.rd(Inheritance.fieldPointer((self.base.commonStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "GET_LIST").*), e })) orelse return Inheritance.none(JReturn_1));
            return Inheritance.upcast(?*BasicArrayList, ((Inheritance.jx(BasicArrayListUtil.getInstance()) orelse return Inheritance.none(JReturn_1)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).getImmutableInstance());
            }
            }
            if (Inheritance.thrown()) return Inheritance.none(JReturn_1);
            unreachable;
        }
    }
};

