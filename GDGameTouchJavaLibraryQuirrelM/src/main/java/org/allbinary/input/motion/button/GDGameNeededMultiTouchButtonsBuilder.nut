/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.input.motion.button

::GDGameNeededMultiTouchButtonsBuilder <- class(::BaseTouchInput) {
    static jclassname = "GDGameNeededMultiTouchButtonsBuilder";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_GDGameNeededMultiTouchButtonsBuilder() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_GDGameNeededMultiTouchButtonsBuilder_0() {
        ::BaseTouchInput.jinit_BaseTouchInput_0.call(this);
        this.initFields_GDGameNeededMultiTouchButtonsBuilder();
        return this;
    }
    

    function getList_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local touchButtonLocationHelper = ::TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0();
            local basicTouchButtonCellPositionFactory = ::BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory_0();
            local animationInterface = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
            local hintAnimationInterface = animationInterface;
            local commonButtons = ::CommonButtons.getInstance_0();
            local basicTouchInputFactory = ::BasicTouchInputFactory.getInstance_0();
            local UP = ::TouchButton().jinit_TouchButton_7(basicTouchInputFactory.UP, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local DOWN = ::TouchButton().jinit_TouchButton_7(basicTouchInputFactory.DOWN, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local LEFT = ::TouchButton().jinit_TouchButton_7(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local RIGHT = ::TouchButton().jinit_TouchButton_7(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local LEFT_STRAFE = ::TouchButton().jinit_TouchButton_7(basicTouchInputFactory.SPECIAL_BUTTON_FOUR, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local RIGHT_STRAFE = ::TouchButton().jinit_TouchButton_7(basicTouchInputFactory.SPECIAL_BUTTON_THREE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            list.add_1(UP);
            list.add_1(DOWN);
            list.add_1(LEFT);
            list.add_1(RIGHT);
            list.add_1(LEFT_STRAFE);
            list.add_1(RIGHT_STRAFE);
            if ((basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT != ::CellPositionFactory.getInstance_0().NONE)) {
                local WEAPON = ::TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_TWO, ::TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
                list.add_1(WEAPON);
            }
            local ZOOM_IN = ::TouchButton().jinit_TouchButton_7(basicTouchInputFactory.SPECIAL_BUTTON_ONE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local ZOOM_OUT = ::TouchButton().jinit_TouchButton_7(basicTouchInputFactory.SPECIAL_BUTTON_FIVE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local SPECIAL3 = ::TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_SIX, ::TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local SPECIAL4 = ::TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_SEVEN_TESTING_ONLY, ::TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            list.add_1(ZOOM_IN);
            list.add_1(ZOOM_OUT);
            list.add_1(SPECIAL3);
            list.add_1(SPECIAL4);
            return list;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e);
            return ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
            } else {
                throw jcaught0;
            }
        }
    }
}


