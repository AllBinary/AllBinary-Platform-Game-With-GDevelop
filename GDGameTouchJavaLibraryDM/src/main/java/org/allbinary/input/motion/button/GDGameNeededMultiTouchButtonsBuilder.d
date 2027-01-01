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
module org_allbinary_input_motion_button_GDGameNeededMultiTouchButtonsBuilder;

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
static import org_allbinary_input_motion_button_TouchButton;
static import org_allbinary_input_motion_button_TouchButtonGenericActionResource;

class GDGameNeededMultiTouchButtonsBuilder : org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput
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
    alias TouchButton = org_allbinary_input_motion_button_TouchButton.TouchButton;
    alias TouchButtonGenericActionResource = org_allbinary_input_motion_button_TouchButtonGenericActionResource.TouchButtonGenericActionResource;
    LogUtil logUtil; alias logUtil_jfield = logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameNeededMultiTouchButtonsBuilder()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_GDGameNeededMultiTouchButtonsBuilder();
}
    static if (__traits(hasMember, org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput, "getList") && __traits(getOverloads, org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput, "getList").length > 0) alias getList = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput.getList;
    

    override BasicArrayList getList()
    {
        try { try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            BasicArrayList list = new BasicArrayListD();
            TouchButtonLocationHelper touchButtonLocationHelper = new TouchButtonLocationHelper();
            BasicTouchButtonCellPositionFactory basicTouchButtonCellPositionFactory = new BasicTouchButtonCellPositionFactory();
            Animation animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
            Animation hintAnimationInterface = animationInterface;
            CommonButtons commonButtons = CommonButtons.getInstance();
            BasicTouchInputFactory basicTouchInputFactory = BasicTouchInputFactory.getInstance();
            TouchButton UP = new TouchButton(basicTouchInputFactory.UP, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton DOWN = new TouchButton(basicTouchInputFactory.DOWN, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton LEFT = new TouchButton(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton RIGHT = new TouchButton(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton LEFT_STRAFE = new TouchButton(basicTouchInputFactory.SPECIAL_BUTTON_FOUR, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton RIGHT_STRAFE = new TouchButton(basicTouchInputFactory.SPECIAL_BUTTON_THREE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            list.add(UP);
            list.add(DOWN);
            list.add(LEFT);
            list.add(RIGHT);
            list.add(LEFT_STRAFE);
            list.add(RIGHT_STRAFE);
            if (basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT !is CellPositionFactory.getInstance().NONE) {
                TouchButton WEAPON = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_TWO, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
                list.add(WEAPON);
            }
            TouchButton ZOOM_IN = new TouchButton(basicTouchInputFactory.SPECIAL_BUTTON_ONE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton ZOOM_OUT = new TouchButton(basicTouchInputFactory.SPECIAL_BUTTON_FIVE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton SPECIAL3 = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_SIX, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton SPECIAL4 = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            list.add(ZOOM_IN);
            list.add(ZOOM_OUT);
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

