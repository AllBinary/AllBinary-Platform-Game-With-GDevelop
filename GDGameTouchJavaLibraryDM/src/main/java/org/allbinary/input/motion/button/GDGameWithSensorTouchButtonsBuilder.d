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
module org_allbinary_input_motion_button_GDGameWithSensorTouchButtonsBuilder;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_graphics_CellPositionFactory;
static import org_allbinary_input_motion_button_BaseTouchInput;
static import org_allbinary_input_motion_button_TouchButtonLocationHelper;
static import org_allbinary_input_motion_button_BasicTouchButtonCellPositionFactory;
static import org_allbinary_input_motion_button_CommonButtons;
static import org_allbinary_input_motion_button_BasicTouchInputFactory;
static import org_allbinary_input_motion_button_FullTouchButton;
static import org_allbinary_input_motion_button_TouchButtonTurnLeftResource;
static import org_allbinary_input_motion_button_TouchButton;
static import org_allbinary_input_motion_button_TouchButtonTurnRightResource;
static import org_allbinary_input_motion_button_TouchButtonGenericActionResource;

class GDGameWithSensorTouchButtonsBuilder : org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias CellPositionFactory = org_allbinary_graphics_CellPositionFactory.CellPositionFactory;
    alias BaseTouchInput = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput;
    alias TouchButtonLocationHelper = org_allbinary_input_motion_button_TouchButtonLocationHelper.TouchButtonLocationHelper;
    alias BasicTouchButtonCellPositionFactory = org_allbinary_input_motion_button_BasicTouchButtonCellPositionFactory.BasicTouchButtonCellPositionFactory;
    alias CommonButtons = org_allbinary_input_motion_button_CommonButtons.CommonButtons;
    alias BasicTouchInputFactory = org_allbinary_input_motion_button_BasicTouchInputFactory.BasicTouchInputFactory;
    alias FullTouchButton = org_allbinary_input_motion_button_FullTouchButton.FullTouchButton;
    alias TouchButtonTurnLeftResource = org_allbinary_input_motion_button_TouchButtonTurnLeftResource.TouchButtonTurnLeftResource;
    alias TouchButton = org_allbinary_input_motion_button_TouchButton.TouchButton;
    alias TouchButtonTurnRightResource = org_allbinary_input_motion_button_TouchButtonTurnRightResource.TouchButtonTurnRightResource;
    alias TouchButtonGenericActionResource = org_allbinary_input_motion_button_TouchButtonGenericActionResource.TouchButtonGenericActionResource;
    LogUtil logUtil; alias logUtil_jfield = logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameWithSensorTouchButtonsBuilder()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_GDGameWithSensorTouchButtonsBuilder();
}
    static if (__traits(hasMember, org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput, "getList") && __traits(getOverloads, org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput, "getList").length > 0) alias getList = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput.getList;
    

    override BasicArrayList getList()
    {
        try { try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            BasicArrayList list = new BasicArrayListD();
            TouchButtonLocationHelper touchButtonLocationHelper = new TouchButtonLocationHelper();
            BasicTouchButtonCellPositionFactory basicTouchButtonCellPositionFactory = new BasicTouchButtonCellPositionFactory();
            CommonButtons commonButtons = CommonButtons.getInstance();
            Animation animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
            Animation hintAnimationInterface = animationInterface;
            BasicTouchInputFactory basicTouchInputFactory = BasicTouchInputFactory.getInstance();
            TouchButton LEFT = FullTouchButton.createButton(basicTouchInputFactory.LEFT, TouchButtonTurnLeftResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton LEFT2 = new FullTouchButton(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton LEFT3 = new FullTouchButton(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton LEFT4 = new FullTouchButton(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton RIGHT = FullTouchButton.createButton(basicTouchInputFactory.RIGHT, TouchButtonTurnRightResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton RIGHT2 = new FullTouchButton(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton RIGHT3 = new FullTouchButton(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton RIGHT4 = new FullTouchButton(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            list.add(LEFT);
            list.add(LEFT2);
            list.add(LEFT3);
            list.add(LEFT4);
            list.add(RIGHT);
            list.add(RIGHT2);
            list.add(RIGHT3);
            list.add(RIGHT4);
            if (basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT !is CellPositionFactory.getInstance().NONE) {
                TouchButton WEAPON = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_FIVE, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
                list.add(WEAPON);
            }
            TouchButton SPECIAL3 = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_SIX, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton SPECIAL4 = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            list.add(SPECIAL3);
            list.add(SPECIAL4);
            return list;
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e);
            return BasicArrayListUtil.getInstance().getImmutableInstance();
        }
        return null;
    }
}

