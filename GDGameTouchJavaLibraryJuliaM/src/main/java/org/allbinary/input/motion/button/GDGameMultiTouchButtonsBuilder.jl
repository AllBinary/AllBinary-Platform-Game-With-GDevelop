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
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.graphics.CellPositionFactory

# extends BaseTouchInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameMultiTouchButtonsBuilder <: JObject
    logUtil::Any
    GDGameMultiTouchButtonsBuilder() = new(nothing)
end


function initFieldsGDGameMultiTouchButtonsBuilder(this::GDGameMultiTouchButtonsBuilder)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initGDGameMultiTouchButtonsBuilder(this::GDGameMultiTouchButtonsBuilder)
    jInitBase(:BaseTouchInput, this)
    initFieldsGDGameMultiTouchButtonsBuilder(this)
end

function newGDGameMultiTouchButtonsBuilder()
    this = GDGameMultiTouchButtonsBuilder()
    initGDGameMultiTouchButtonsBuilder(this)
    this
end


function getList(this::GDGameMultiTouchButtonsBuilder)
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            local list = AllBinary.newBasicArrayListD()
            local touchButtonLocationHelper = AllBinary.newTouchButtonLocationHelper()
            local basicTouchButtonCellPositionFactory = AllBinary.newBasicTouchButtonCellPositionFactory()
            local featuredAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory)
            local commonButtons = AllBinary.getInstance(CommonButtons)
            local basicTouchInputFactory = AllBinary.getInstance(BasicTouchInputFactory)
            local UP = AllBinary.createButton(TouchButton, basicTouchInputFactory.UP, AllBinary.getInstance(TouchButtonUpResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local DOWN = AllBinary.createButton(TouchButton, basicTouchInputFactory.DOWN, AllBinary.getInstance(TouchButtonDownResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local LEFT = AllBinary.createButton(TouchButton, basicTouchInputFactory.LEFT, AllBinary.getInstance(TouchButtonTurnLeftResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local RIGHT = AllBinary.createButton(TouchButton, basicTouchInputFactory.RIGHT, AllBinary.getInstance(TouchButtonTurnRightResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local LEFT_STRAFE = AllBinary.createButton(TouchButton, basicTouchInputFactory.SPECIAL_BUTTON_FOUR, AllBinary.getInstance(TouchButtonStrafeLeftResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local RIGHT_STRAFE = AllBinary.createButton(TouchButton, basicTouchInputFactory.SPECIAL_BUTTON_THREE, AllBinary.getInstance(TouchButtonStrafeRightResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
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
            local ZOOM_IN = AllBinary.createButton(TouchButton, basicTouchInputFactory.SPECIAL_BUTTON_ONE, AllBinary.getInstance(TouchButtonGenericActionResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local ZOOM_OUT = AllBinary.createButton(TouchButton, basicTouchInputFactory.SPECIAL_BUTTON_FIVE, AllBinary.getInstance(TouchButtonGenericActionResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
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

