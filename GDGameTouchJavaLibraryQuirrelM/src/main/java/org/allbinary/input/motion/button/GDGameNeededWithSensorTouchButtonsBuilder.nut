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

::GDGameNeededWithSensorTouchButtonsBuilder <- class(::BaseTouchInput) {
    static jclassname = "GDGameNeededWithSensorTouchButtonsBuilder";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_GDGameNeededWithSensorTouchButtonsBuilder() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_GDGameNeededWithSensorTouchButtonsBuilder_0() {
        ::BaseTouchInput.jinit_BaseTouchInput_0.call(this);
        this.initFields_GDGameNeededWithSensorTouchButtonsBuilder();
        return this;
    }
    

    function getList_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local touchButtonLocationHelper = ::TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0();
            local basicTouchButtonCellPositionFactory = ::BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory_0();
            local commonButtons = ::CommonButtons.getInstance_0();
            local animationInterface = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
            local hintAnimationInterface = animationInterface;
            local basicTouchInputFactory = ::BasicTouchInputFactory.getInstance_0();
            local LEFT = ::FullTouchButton().jinit_FullTouchButton_7(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local LEFT2 = ::FullTouchButton().jinit_FullTouchButton_7(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local LEFT3 = ::FullTouchButton().jinit_FullTouchButton_7(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local LEFT4 = ::FullTouchButton().jinit_FullTouchButton_7(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local RIGHT = ::FullTouchButton().jinit_FullTouchButton_7(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local RIGHT2 = ::FullTouchButton().jinit_FullTouchButton_7(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local RIGHT3 = ::FullTouchButton().jinit_FullTouchButton_7(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local RIGHT4 = ::FullTouchButton().jinit_FullTouchButton_7(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            list.add_1(LEFT);
            list.add_1(LEFT2);
            list.add_1(LEFT3);
            list.add_1(LEFT4);
            list.add_1(RIGHT);
            list.add_1(RIGHT2);
            list.add_1(RIGHT3);
            list.add_1(RIGHT4);
            if ((basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT != ::CellPositionFactory.getInstance_0().NONE)) {
                local WEAPON = ::TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_FIVE, ::TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
                list.add_1(WEAPON);
            }
            local SPECIAL3 = ::TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_SIX, ::TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local SPECIAL4 = ::TouchButton.createButton_6(basicTouchInputFactory.SPECIAL_BUTTON_SEVEN_TESTING_ONLY, ::TouchButtonGenericActionResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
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


