#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.graphics.CellPositionFactory

# extends BaseTouchInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameNeededMultiTouchButtonsBuilder <: JObject
    logUtil::Any
    GDGameNeededMultiTouchButtonsBuilder() = new(nothing)
end


function initFieldsGDGameNeededMultiTouchButtonsBuilder(this::GDGameNeededMultiTouchButtonsBuilder)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initGDGameNeededMultiTouchButtonsBuilder(this::GDGameNeededMultiTouchButtonsBuilder)
    jInitBase(:BaseTouchInput, this)
    initFieldsGDGameNeededMultiTouchButtonsBuilder(this)
end

function newGDGameNeededMultiTouchButtonsBuilder()
    this = GDGameNeededMultiTouchButtonsBuilder()
    initGDGameNeededMultiTouchButtonsBuilder(this)
    this
end


function getList(this::GDGameNeededMultiTouchButtonsBuilder)
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            local list = AllBinary.newBasicArrayListD()
            local touchButtonLocationHelper = AllBinary.newTouchButtonLocationHelper()
            local basicTouchButtonCellPositionFactory = AllBinary.newBasicTouchButtonCellPositionFactory()
            local animationInterface = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
            local hintAnimationInterface = animationInterface
            local commonButtons = AllBinary.getInstance(CommonButtons)
            local basicTouchInputFactory = AllBinary.getInstance(BasicTouchInputFactory)
            local UP = AllBinary.newTouchButton(basicTouchInputFactory.UP, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local DOWN = AllBinary.newTouchButton(basicTouchInputFactory.DOWN, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local LEFT = AllBinary.newTouchButton(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local RIGHT = AllBinary.newTouchButton(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local LEFT_STRAFE = AllBinary.newTouchButton(basicTouchInputFactory.SPECIAL_BUTTON_FOUR, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local RIGHT_STRAFE = AllBinary.newTouchButton(basicTouchInputFactory.SPECIAL_BUTTON_THREE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            AllBinary.add(list, UP)
            AllBinary.add(list, DOWN)
            AllBinary.add(list, LEFT)
            AllBinary.add(list, RIGHT)
            AllBinary.add(list, LEFT_STRAFE)
            AllBinary.add(list, RIGHT_STRAFE)
            if basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT != AllBinary.getInstance(CellPositionFactory).NONE
                local WEAPON = AllBinary.createButton(TouchButton, basicTouchInputFactory.SPECIAL_BUTTON_TWO, AllBinary.getInstance(TouchButtonGenericActionResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
                AllBinary.add(list, WEAPON)
            end
            local ZOOM_IN = AllBinary.newTouchButton(basicTouchInputFactory.SPECIAL_BUTTON_ONE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local ZOOM_OUT = AllBinary.newTouchButton(basicTouchInputFactory.SPECIAL_BUTTON_FIVE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local SPECIAL3 = AllBinary.createButton(TouchButton, basicTouchInputFactory.SPECIAL_BUTTON_SIX, AllBinary.getInstance(TouchButtonGenericActionResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local SPECIAL4 = AllBinary.createButton(TouchButton, basicTouchInputFactory.SPECIAL_BUTTON_SEVEN_TESTING_ONLY, AllBinary.getInstance(TouchButtonGenericActionResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_SECOND_FROM_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            AllBinary.add(list, ZOOM_IN)
            AllBinary.add(list, ZOOM_OUT)
            AllBinary.add(list, SPECIAL3)
            AllBinary.add(list, SPECIAL4)
            return list
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e)
            return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        end
end

