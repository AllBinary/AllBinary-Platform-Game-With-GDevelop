# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name GDGameMultiTouchButtonsBuilder
extends BaseTouchInput

const jinterfaces_GDGameMultiTouchButtonsBuilder = " "
const jclassname_GDGameMultiTouchButtonsBuilder = "org.allbinary.input.motion.button.GDGameMultiTouchButtonsBuilder"
var logUtil = null

func jfields_GDGameMultiTouchButtonsBuilder():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GDGameMultiTouchButtonsBuilder_0():
    super.jinit_BaseTouchInput_0()
    self.jfields_GDGameMultiTouchButtonsBuilder()
    return self

func getList_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var touchButtonLocationHelper = TouchButtonLocationHelper.new().jinit_TouchButtonLocationHelper_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory.new().jinit_BasicTouchButtonCellPositionFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var commonButtons = CommonButtons.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basicTouchInputFactory = BasicTouchInputFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var UP = TouchButton.createButton_6(basicTouchInputFactory.UP, TouchButtonUpResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var DOWN = TouchButton.createButton_6(basicTouchInputFactory.DOWN, TouchButtonDownResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var LEFT = TouchButton.createButton_6(basicTouchInputFactory.LEFT, TouchButtonTurnLeftResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var RIGHT = TouchButton.createButton_6(basicTouchInputFactory.RIGHT, TouchButtonTurnRightResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var LEFT_STRAFE = TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_FOUR, TouchButtonStrafeLeftResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var RIGHT_STRAFE = TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_THREE, TouchButtonStrafeRightResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(UP)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(DOWN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(LEFT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(RIGHT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(LEFT_STRAFE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(RIGHT_STRAFE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, CellPositionFactory.getInstance_0().NONE):
            var WEAPON = TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_TWO, TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            list.add_1(WEAPON)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var ZOOM_IN = TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_ONE, TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var ZOOM_OUT = TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_FIVE, TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var SPECIAL3 = TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_SIX, TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var SPECIAL4 = TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(ZOOM_IN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(ZOOM_OUT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(SPECIAL3)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(SPECIAL4)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return list
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.GET_LIST, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

