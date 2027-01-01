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
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/java/util/concurrent/ConcurrentLinkedQueue.dart';
import 'package:allbinary/javax/microedition/lcdui/Canvas.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/game/input/GDRGameInputProcessor.dart';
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
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSpecialAnimation.dart';

class GDGameInputProcessor {
    static final WeakHashMap LETTER_SCENES = WeakHashMap();
    static final ConcurrentLinkedQueue NO_LETTERS = ConcurrentLinkedQueue();
    static ConcurrentLinkedQueue activeLetters = GDGameInputProcessor.NO_LETTERS;
    static int boundLetters = 0;
    static final PhysicalKey SPACE = PhysicalKey(32);
    static final PhysicalKey CONTROL = PhysicalKey(17);
    static final PhysicalKey RETURN = PhysicalKey(Canvas.KEY_NUM0);
    static final List<PhysicalKey?> DIGITS = GDGameInputProcessor.createDigitKeys();
    late LogUtil logUtil;
    late GameInputStrings gameInputStrings;
    late List<bool> heldLetters;
    late ConcurrentLinkedQueue currentLetters;
    late List<GameKeyEvent?> digitEvents;
    late GameKeyEvent physicalSpace;
    late GameKeyEvent physicalControl;
    late BasicArrayList gameKeyEventList;
    late BasicArrayList removalGameKeyEventList;
    late BasicArrayList keyEventList;
    late BasicArrayList removalKeyEventList;
    late PlayerGameInput playerGameInput;

    // Java field initializers run after the base constructor
    void initFieldsGDGameInputProcessor() {
    this.logUtil = LogUtil.getInstance();
    this.gameInputStrings = GameInputStrings.getInstance();
    this.heldLetters = jTagJavaArray('BOOLEAN', List<bool>.filled(26, false));
    this.currentLetters = GDGameInputProcessor.NO_LETTERS;
    this.digitEvents = this.createDigitEvents();
    this.physicalSpace = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE.code);
    this.physicalControl = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.CONTROL.code);
    this.gameKeyEventList = BasicArrayListD();
    this.removalGameKeyEventList = BasicArrayListD();
    this.keyEventList = BasicArrayListD();
    this.removalKeyEventList = BasicArrayListD();
    this.playerGameInput = PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0);
    }

    GDGameInputProcessor() {
        this.initFieldsGDGameInputProcessor();
    }
    

    static bool enqueueBoundLetter(int letter, bool down) {
        if (letter < 65 || letter > 90 || jint((GDGameInputProcessor.boundLetters & (1 << (((letter - 65)) & 31)))) == 0) {
            return false;
        }
        return GDGameInputProcessor.enqueueLetter(letter, down);
    }
    

    static void registerLetterInput(GDSceneGlobals scene) {
        {
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(scene)) {
                GDGameInputProcessor.LETTER_SCENES.put(scene, ConcurrentLinkedQueue());
            }
        }
    }
    

    static bool enqueueLetter(int letter, bool down) {
        final ConcurrentLinkedQueue events = GDGameInputProcessor.activeLetters;
        if (identical(events, GDGameInputProcessor.NO_LETTERS) || letter < 65 || letter > 90) {
            return false;
        }
        events.offer((down ? letter : jint(-letter)));
        return true;
    }
    

    void processLetters(GDSceneGlobals globals, AllBinaryLayerManager manager) {
        late ConcurrentLinkedQueue events;
        final int polled = globals.instructions.polledLetterMask();
        {
            if (polled != 0 && !GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                GDGameInputProcessor.registerLetterInput(globals);
            }
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                for (int key = 97; key <= 122 && key < globals.inputProcessorArray.length; key = jint(key + 1)) {
                    if (((globals.inputProcessorArray[key] as dynamic) is GDRGameInputProcessor)) {
                        GDGameInputProcessor.registerLetterInput(globals);
                        break;
                    }
                }
            }
            events = GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS);
        }
        if (!identical(this.currentLetters, events)) {
            for (int i = 0; i < this.heldLetters.length; i++) {
                this.heldLetters[i] = false;
            }
            this.currentLetters = events;
        }
        GDGameInputProcessor.activeLetters = events;
        if (identical(events, GDGameInputProcessor.NO_LETTERS)) {
            GDGameInputProcessor.boundLetters = 0;
            return;
        }
        final dynamic edge = events.poll();
        if (edge != null) {
            final int letter = jint((edge).abs());
            globals.instructions.key(letter, edge > 0);
            this.heldLetters[letter - 65] = edge > 0;
        }
        int bindings = polled;
        for (int i = 0; i < this.heldLetters.length; i++) {
            final int code = jint(97 + i);
            if (code >= globals.inputProcessorArray.length || !(((globals.inputProcessorArray[code] as dynamic) is GDRGameInputProcessor))) {
                continue;
            }
            bindings |= jint(1 << ((i) & 31));
            final bool released = edge != null && edge == jint(-(65 + i));
            if (!this.heldLetters[i] && !released) {
                continue;
            }
            final GameKeyEvent key = GameKeyEvent.createEvent(this, 0, code);
            if (released) {
                globals.inputProcessorArray[code]!.processReleasedEvent(manager, key);
            } else {
                globals.inputProcessorArray[code]!.processEvent(manager, key);
            }
        }
        GDGameInputProcessor.boundLetters = bindings;
    }
    

    static List<PhysicalKey?> createDigitKeys() {
        final List<PhysicalKey?> keys = List<PhysicalKey?>.filled(10, null);
        keys[0] = GDGameInputProcessor.RETURN;
        for (int digit = 1; digit < keys.length; digit++) {
            keys[digit] = PhysicalKey(jint(Canvas.KEY_NUM0 + digit));
        }
        return keys;
    }
    

    List<GameKeyEvent?> createDigitEvents() {
        final List<GameKeyEvent?> events = List<GameKeyEvent?>.filled(GDGameInputProcessor.DIGITS.length, null);
        for (int digit = 0; digit < events.length; digit++) {
            events[digit] = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.DIGITS[digit]!.code);
        }
        return events;
    }
    

    static bool enqueueDigit(int digit, bool down) {
        return GDGameInputProcessor.DIGITS[digit]!.enqueue(down);
    }
    

    static bool enqueueControl(bool down) {
        return GDGameInputProcessor.CONTROL.enqueue(down);
    }
    

    static bool enqueueSpace(bool down) {
        return GDGameInputProcessor.SPACE.enqueue(down);
    }
    

    static bool enqueueReturn(bool down) {
        return GDGameInputProcessor.RETURN.enqueue(down);
    }
    

    void process(AllBinaryLayerManager allbinaryLayerManager, Animation specialAnimation) {
        if (identical(specialAnimation, SpecialAnimation.getInstance())) {
            return;
        }
        final GDSceneGlobals globals = (((specialAnimation as dynamic) as GDSpecialAnimation)).getGlobals();
        this.processLetters(globals, allbinaryLayerManager);
        GDGameInputProcessor.SPACE.process(globals, allbinaryLayerManager, this.physicalSpace);
        GDGameInputProcessor.CONTROL.process(globals, allbinaryLayerManager, this.physicalControl);
        for (int digit = 0; digit < GDGameInputProcessor.DIGITS.length; digit++) {
            GDGameInputProcessor.DIGITS[digit]!.process(globals, allbinaryLayerManager, (this.digitEvents[digit] as dynamic));
        }
        late GameKeyEvent gameKeyEvent;
        final int size = this.gameKeyEventList.size();
        for (int index = 0; index < size; index++) {
            gameKeyEvent = jJavaCast<GameKeyEvent>(this.gameKeyEventList.get(index));
            globals.instructions.key(gameKeyEvent.getKey(), true);
            globals.inputProcessorArray[gameKeyEvent.getKey()]!.processEvent(allbinaryLayerManager, gameKeyEvent);
        }
        final int size2 = this.removalGameKeyEventList.size();
        for (int index = 0; index < size2; index++) {
            gameKeyEvent = jJavaCast<GameKeyEvent>(this.removalGameKeyEventList.get(index));
            globals.instructions.key(gameKeyEvent.getKey(), false);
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
            globals.unmappedInputProcessorArray[keyAsInteger]!.process(allbinaryLayerManager, keyAsInteger);
        }
        final int size4 = this.removalKeyEventList.size();
        for (int index = 0; index < size4; index++) {
            keyAsInteger = jJavaCast<int>(this.removalKeyEventList.get(index));
            globals.unmappedInputProcessorArray[keyAsInteger]!.processReleased(allbinaryLayerManager, keyAsInteger);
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

// Deliver physical keys to the active scene, one edge per game tick.
class PhysicalKey {
    int code = 0;
    late ConcurrentLinkedQueue edges;
    bool bound = false;
    bool held = false;

    // Java field initializers run after the base constructor
    void initFieldsPhysicalKey() {
        
        this.edges = ConcurrentLinkedQueue();
        this.bound = false;
        this.held = false;
    }
        

        PhysicalKey(int code) {
            this.initFieldsPhysicalKey();
            this.code = code;
        }
        

        bool enqueue(bool down) {
            if (!this.bound) {
                return false;
            }
            this.edges.offer(down);
            return true;
        }
        

        void process(dynamic globals, AllBinaryLayerManager manager, GameKeyEvent key) {
            final bool hasHandler = ((globals.inputProcessorArray[this.code] as dynamic) is GDRGameInputProcessor);
            if (!hasHandler && !globals.instructions.pollsPhysicalKey(this.code)) {
                if (this.bound) {
                    this.bound = false;
                    this.edges.clear();
                }
                this.held = false;
                return;
            }
            this.bound = true;
            final dynamic edge = this.edges.poll();
            if (edge != null) {
                this.held = edge;
                globals.instructions.key(this.code, this.held);
                if (!this.held && hasHandler) {
                    globals.inputProcessorArray[this.code]!.processReleasedEvent(manager, key);
                }
            }
            if (this.held && hasHandler) {
                globals.inputProcessorArray[this.code]!.processEvent(manager, key);
            }
        }
}

