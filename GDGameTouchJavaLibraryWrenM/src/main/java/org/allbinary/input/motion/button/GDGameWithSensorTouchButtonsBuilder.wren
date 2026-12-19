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

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./BaseTouchInput" for BaseTouchInput

class GDGameWithSensorTouchButtonsBuilder is BaseTouchInput {
  javaClassName { "org.allbinary.input.motion.button.GDGameWithSensorTouchButtonsBuilder" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initZeroes_GDGameWithSensorTouchButtonsBuilder() {
    _logUtil = null
  }
  initFields_GDGameWithSensorTouchButtonsBuilder() {
        _logUtil = LogUtil.getInstance()
  }

  construct new() {
    initZeroes_GDGameWithSensorTouchButtonsBuilder()
    super()
    initFields_GDGameWithSensorTouchButtonsBuilder()
  }
    

    getList() {
        var jerror0 = Fiber.new {
            _logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            var list = BasicArrayListD.new()
            var touchButtonLocationHelper = TouchButtonLocationHelper.new()
            var basicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory.new()
            var commonButtons = CommonButtons.getInstance()
            var animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0)
            var hintAnimationInterface = animationInterface
            var basicTouchInputFactory = BasicTouchInputFactory.getInstance()
            var LEFT = FullTouchButton.createButton(basicTouchInputFactory.LEFT, TouchButtonTurnLeftResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var LEFT2 = FullTouchButton.new(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var LEFT3 = FullTouchButton.new(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var LEFT4 = FullTouchButton.new(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var RIGHT = FullTouchButton.createButton(basicTouchInputFactory.RIGHT, TouchButtonTurnRightResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var RIGHT2 = FullTouchButton.new(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var RIGHT3 = FullTouchButton.new(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var RIGHT4 = FullTouchButton.new(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            list.add(LEFT)
            list.add(LEFT2)
            list.add(LEFT3)
            list.add(LEFT4)
            list.add(RIGHT)
            list.add(RIGHT2)
            list.add(RIGHT3)
            list.add(RIGHT4)
            if ((basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT != CellPositionFactory.getInstance().NONE)) {
                var WEAPON = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_FIVE, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
                list.add(WEAPON)
            }
            var SPECIAL3 = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_SIX, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var SPECIAL4 = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            list.add(SPECIAL3)
            list.add(SPECIAL4)
            return JR.methodReturn(list)
        }.try()
        if (jerror0 != null && !JR.isMethodReturn(jerror0)) {
            var e = JR.caught(jerror0)
            _logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e)
            return BasicArrayListUtil.getInstance().getImmutableInstance()
        }
        if (JR.isMethodReturn(jerror0)) return jerror0.value
    }
}

import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/animation/NullAnimationFactory" for NullAnimationFactory
import "../../../../../org/allbinary/graphics/CellPositionFactory" for CellPositionFactory
import "./TouchButtonLocationHelper" for TouchButtonLocationHelper
import "./BasicTouchButtonCellPositionFactory" for BasicTouchButtonCellPositionFactory
import "./CommonButtons" for CommonButtons
import "./BasicTouchInputFactory" for BasicTouchInputFactory
import "./FullTouchButton" for FullTouchButton
import "./TouchButtonTurnLeftResource" for TouchButtonTurnLeftResource
import "./TouchButton" for TouchButton
import "./TouchButtonTurnRightResource" for TouchButtonTurnRightResource
import "./TouchButtonGenericActionResource" for TouchButtonGenericActionResource

