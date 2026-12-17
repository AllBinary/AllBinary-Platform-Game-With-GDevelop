# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name GDGameNeededWithSensorTouchButtonsBuilder
extends BaseTouchInput

const jinterfaces_GDGameNeededWithSensorTouchButtonsBuilder = " "
const jclassname_GDGameNeededWithSensorTouchButtonsBuilder = "org.allbinary.input.motion.button.GDGameNeededWithSensorTouchButtonsBuilder"
var logUtil = null

func jfields_GDGameNeededWithSensorTouchButtonsBuilder():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GDGameNeededWithSensorTouchButtonsBuilder_0():
    super.jinit_BaseTouchInput_0()
    self.jfields_GDGameNeededWithSensorTouchButtonsBuilder()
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
        var commonButtons = CommonButtons.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var animationInterface = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hintAnimationInterface = animationInterface
        var basicTouchInputFactory = BasicTouchInputFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var LEFT = FullTouchButton.new().jinit_FullTouchButton_7(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var LEFT2 = FullTouchButton.new().jinit_FullTouchButton_7(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var LEFT3 = FullTouchButton.new().jinit_FullTouchButton_7(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var LEFT4 = FullTouchButton.new().jinit_FullTouchButton_7(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var RIGHT = FullTouchButton.new().jinit_FullTouchButton_7(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var RIGHT2 = FullTouchButton.new().jinit_FullTouchButton_7(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var RIGHT3 = FullTouchButton.new().jinit_FullTouchButton_7(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var RIGHT4 = FullTouchButton.new().jinit_FullTouchButton_7(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(LEFT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(LEFT2)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(LEFT3)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(LEFT4)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(RIGHT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(RIGHT2)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(RIGHT3)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(RIGHT4)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, CellPositionFactory.getInstance_0().NONE):
            var WEAPON = TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_FIVE, TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            list.add_1(WEAPON)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var SPECIAL3 = TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_SIX, TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var SPECIAL4 = TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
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

