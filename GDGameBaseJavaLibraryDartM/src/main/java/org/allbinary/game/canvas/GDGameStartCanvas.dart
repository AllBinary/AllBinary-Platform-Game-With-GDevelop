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
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameSoftwareInfo.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameMenuPaintable.dart';
import 'package:allbinary/javax/microedition/lcdui/CommandListener.dart';
import 'package:allbinary/javax/microedition/lcdui/NullCommandListener.dart';
import 'package:allbinary/org/allbinary/game/init/GDGameStaticInitializerFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/allbinary/game/GameInfo.dart';
import 'package:allbinary/org/allbinary/game/GameMode.dart';
import 'package:allbinary/org/allbinary/game/GameTypeFactory.dart';
import 'package:allbinary/org/allbinary/game/PlayerTypesFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/GameSpeed.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/DemoCanvas.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/paint/ColorFillPaintableFactory.dart';
import 'package:allbinary/org/allbinary/game/score/BasicHighScoresFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/form/FormPaintable.dart';
import 'package:allbinary/org/allbinary/graphics/paint/NullInitUpdatePaintable.dart';
import 'package:allbinary/org/allbinary/graphics/paint/NullPaintable.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/allbinary/game/canvas/GD0SpecialAnimation.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameGameCanvas.dart';

class GDGameStartCanvas extends DemoCanvas {
    int WAIT = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDGameStartCanvas() {
    this.WAIT = (((GameSpeed.getInstance().getDelay() * 3) as int) >> 1);
    }
    

    GDGameStartCanvas(AbeClientInformationInterface abeClientInformation, CommandListener commandListener) : super(abeClientInformation, commandListener, BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance()), NullPaintable.getInstance(), NullInitUpdatePaintable.getInstance(), GDGameStaticInitializerFactory(), false) {
        this.initFieldsGDGameStartCanvas();
        
        this.setWait(this.WAIT);
        GD0SpecialAnimation.getInstance2(this, AllBinaryGameLayerManager.getNullInstance());
    }
    

    @override
    void initPostPaint() {
        this.setBasicGameDemoPaintable(GDGameMenuPaintable(FormPaintable(this.getMenuForm())));
        this.setSpecialAnimationInterface(GD0SpecialAnimation.getInstance());
        this.setDefaultPaintableInterface(ColorFillPaintableFactory.getInstance().getInstance2(BasicColorFactory.getInstance().RED, false));
    }
    

    @override
    int getNextRandom() {
        PreLogUtil.put("******************Demo Next Random Is Always 1", this, "getNextRandom");
        return 1;
    }
    

    @override
    AllBinaryGameLayerManager createGameLayerManager(int randomValue) {
        GameInfo gameInfo = GameInfo(GameTypeFactory.getInstance().BOT, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, GDGameLayerManager.MAX_LEVEL, randomValue);
        final BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        return GDGameLayerManager(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo);
    }
    

    @override
    GameCanvasRunnableInterface createRunnable(int randomValue) {
        return GDGameGameCanvas(this.abeClientInformation, NullCommandListener.NULL_COMMAND_LISTENER, this.createGameLayerManager(this.getNextRandom()));
    }
}

