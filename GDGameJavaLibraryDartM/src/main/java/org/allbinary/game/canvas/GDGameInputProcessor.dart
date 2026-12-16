/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/special/SpecialAnimation.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputStrings.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerInput.dart';
import 'package:allbinary/org/allbinary/game/input/event/GameKeyEvent.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSpecialAnimation.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';

class GDGameInputProcessor {
    late LogUtil logUtil;
    late GameInputStrings gameInputStrings;
    late BasicArrayList gameKeyEventList;
    late BasicArrayList removalGameKeyEventList;
    late BasicArrayList keyEventList;
    late BasicArrayList removalKeyEventList;
    late PlayerGameInput playerGameInput;

    // Java field initializers run after the base constructor
    void initFieldsGDGameInputProcessor() {
    this.logUtil = LogUtil.getInstance();
    this.gameInputStrings = GameInputStrings.getInstance();
    this.gameKeyEventList = BasicArrayListD();
    this.removalGameKeyEventList = BasicArrayListD();
    this.keyEventList = BasicArrayListD();
    this.removalKeyEventList = BasicArrayListD();
    this.playerGameInput = PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0);
    }

    GDGameInputProcessor() {
        this.initFieldsGDGameInputProcessor();
    }
    

    void process(AllBinaryLayerManager allbinaryLayerManager, Animation specialAnimation) {
        if (specialAnimation == SpecialAnimation.getInstance()) {
            return;
        }
        final GDSceneGlobals globals = (((specialAnimation as dynamic) as GDSpecialAnimation)).getGlobals();
        late GameKeyEvent gameKeyEvent;
        final int size = this.gameKeyEventList.size();
        for (int index = 0; index < size; index++) {
            gameKeyEvent = jJavaCast<GameKeyEvent>(this.gameKeyEventList.get(index));
            globals.inputProcessorArray[gameKeyEvent.getKey()]!.processEvent(allbinaryLayerManager, gameKeyEvent);
        }
        final int size2 = this.removalGameKeyEventList.size();
        for (int index = 0; index < size2; index++) {
            gameKeyEvent = jJavaCast<GameKeyEvent>(this.removalGameKeyEventList.get(index));
            globals.inputProcessorArray[gameKeyEvent.getKey()]!.processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
        }
        late int keyAsInteger;
        final int size3 = this.keyEventList.size();
        if (size3 > 0) {
            keyAsInteger = jJavaCast<int>(this.keyEventList.get(0));
            globals.anyKeyProcessorArray[0]!.process(allbinaryLayerManager, keyAsInteger);
        }
        for (int index = 0; index < size3; index++) {
            keyAsInteger = jJavaCast<int>(this.keyEventList.get(index));
            globals.unmappedInputProcessorArray[(keyAsInteger).toInt()]!.process(allbinaryLayerManager, keyAsInteger);
        }
        final int size4 = this.removalKeyEventList.size();
        for (int index = 0; index < size4; index++) {
            keyAsInteger = jJavaCast<int>(this.removalKeyEventList.get(index));
            globals.unmappedInputProcessorArray[(keyAsInteger).toInt()]!.processReleased(allbinaryLayerManager, keyAsInteger);
        }
        this.processInput(allbinaryLayerManager);
    }
    

    void processInput(dynamic allbinaryLayerManager) {
        try {
            this.playerGameInput.update();
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT);
            }
        }
    }
    

    PlayerGameInput getPlayerGameInput() {
        return this.playerGameInput;
    }
    

    BasicArrayList getGameKeyEventList() {
        return this.gameKeyEventList;
    }
}

