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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.input.motion.button

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/graphics/CellPositionFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/button/BaseTouchInput.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonLocationHelper.dart';
import 'package:allbinary/org/allbinary/input/motion/button/BasicTouchButtonCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/button/CommonButtons.dart';
import 'package:allbinary/org/allbinary/input/motion/button/BasicTouchInputFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButton.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonUpResource.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonDownResource.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonTurnLeftResource.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonTurnRightResource.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonStrafeLeftResource.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonStrafeRightResource.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonGenericActionResource.dart';

class GDGameMultiTouchButtonsBuilder extends BaseTouchInput {
    late LogUtil logUtil;

    // Java field initializers run after the base constructor
    void initFieldsGDGameMultiTouchButtonsBuilder() {
    this.logUtil = LogUtil.getInstance();
    }

    GDGameMultiTouchButtonsBuilder() {
        this.initFieldsGDGameMultiTouchButtonsBuilder();
    }
    

    @override
    BasicArrayList getList() {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final BasicArrayList list = BasicArrayListD();
            TouchButtonLocationHelper touchButtonLocationHelper = TouchButtonLocationHelper();
            BasicTouchButtonCellPositionFactory basicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory();
            FeaturedAnimationInterfaceFactoryInterfaceFactory featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance();
            CommonButtons commonButtons = CommonButtons.getInstance();
            BasicTouchInputFactory basicTouchInputFactory = BasicTouchInputFactory.getInstance();
            TouchButton UP = TouchButton.createButton(basicTouchInputFactory.UP, TouchButtonUpResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton DOWN = TouchButton.createButton(basicTouchInputFactory.DOWN, TouchButtonDownResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton LEFT = TouchButton.createButton(basicTouchInputFactory.LEFT, TouchButtonTurnLeftResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton RIGHT = TouchButton.createButton(basicTouchInputFactory.RIGHT, TouchButtonTurnRightResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton LEFT_STRAFE = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_FOUR, TouchButtonStrafeLeftResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton RIGHT_STRAFE = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_THREE, TouchButtonStrafeRightResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            list.add(UP);
            list.add(DOWN);
            list.add(LEFT);
            list.add(RIGHT);
            list.add(LEFT_STRAFE);
            list.add(RIGHT_STRAFE);
            if (!identical(basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, CellPositionFactory.getInstance().NONE)) {
                TouchButton WEAPON = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_TWO, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
                list.add(WEAPON);
            }
            TouchButton ZOOM_IN = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_ONE, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton ZOOM_OUT = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_FIVE, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton SPECIAL3 = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_SIX, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton SPECIAL4 = TouchButton.createButton(basicTouchInputFactory.SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonGenericActionResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_SECOND_FROM_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            list.add(ZOOM_IN);
            list.add(ZOOM_OUT);
            list.add(SPECIAL3);
            list.add(SPECIAL4);
            return list;
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e);
            return BasicArrayListUtil.getInstance().getImmutableInstance();
            }
        }
    }
}

