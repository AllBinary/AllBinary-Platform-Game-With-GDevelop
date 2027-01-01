/*
        *
        *  AllBinary Open License Version 1
        *  Copyright (c) 2022 AllBinary
        *
        *  By agreeing to this license you and any business entity you represent are
        *  legally bound to the AllBinary Open License Version 1 legal agreement.
        *
        *  You may obtain the AllBinary Open License Version 1 legal agreement from
        *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
        *
        *  Created By: Travis Berthelot
*/
/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const WeakHashMap
import { ConcurrentLinkedQueue } from '../../../../java/util/concurrent/ConcurrentLinkedQueue.js';
//not GWT import const ConcurrentLinkedQueue
import { Canvas } from '../../../../javax/microedition/lcdui/Canvas.js';
//not GWT import const Animation
import { GDRGameInputProcessor } from '../../../../org/allbinary/game/input/GDRGameInputProcessor.js';
//not GWT import const GDRGameInputProcessor
import { SpecialAnimation } from '../../../../org/allbinary/animation/special/SpecialAnimation.js';
//not GWT import const SpecialAnimation
import { GameInputStrings } from '../../../../org/allbinary/game/input/GameInputStrings.js';
//not GWT import const PlayerGameInput
import { PlayerInput } from '../../../../org/allbinary/game/input/PlayerInput.js';
//not GWT import const PlayerInput
import { GameKeyEvent } from '../../../../org/allbinary/game/input/event/GameKeyEvent.js';
//not GWT import const AllBinaryLayerManager
//not plain js import { CommonStrings } 
const CommonStrings = globalThis.org.allbinary.string.CommonStrings;
//not plain js import { LogUtil } 
const LogUtil = globalThis.org.allbinary.logic.communication.log.LogUtil;
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//not plain js import { BasicArrayListD } 
const BasicArrayListD = globalThis.org.allbinary.util.BasicArrayListD;
//sameFolderImports - not GWT import - same folder const GDSpecialAnimation
function jr$bool(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.booleanValue ? a.booleanValue() : a.valueOf(); }
function jr$int(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.intValue(); }
function jr$null() { throw new TypeError('null'); }
export class GDGameInputProcessor extends Object {
    constructor() {
        super(...arguments);
        this.logUtil = LogUtil.getInstance();
        this.gameInputStrings = GameInputStrings.getInstance();
        this.heldLetters = new Array(26).fill(false);
        this.currentLetters = GDGameInputProcessor.NO_LETTERS;
        this.digitEvents = this.createDigitEvents();
        this.physicalSpace = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE.code);
        this.physicalControl = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.CONTROL.code);
        this.gameKeyEventList = new BasicArrayListD();
        this.removalGameKeyEventList = new BasicArrayListD();
        this.keyEventList = new BasicArrayListD();
        this.removalKeyEventList = new BasicArrayListD();
        this.playerGameInput = new PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0);
    }
    static enqueueBoundLetter(letter, down) {
        if (letter < 65 || letter > 90 || (GDGameInputProcessor.boundLetters & (1 << (letter - 65))) == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDGameInputProcessor.enqueueLetter(letter, down);
        ;
    }
    static registerLetterInput(scene) {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(GDGameInputProcessor.LETTER_SCENES) 
        //mutex.withLock
        if (!GDGameInputProcessor.LETTER_SCENES.containsKey(scene)) {
            GDGameInputProcessor.LETTER_SCENES.put(scene, new ConcurrentLinkedQueue());
        }
    }
    static enqueueLetter(letter, down) {
        let events = GDGameInputProcessor.activeLetters;
        ;
        if (events == GDGameInputProcessor.NO_LETTERS || letter < 65 || letter > 90) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        events.offer((down ? letter : (-letter | 0)));
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    static createDigitKeys() {
        let keys = new Array(10).fill(null);
        ;
        keys[0] = GDGameInputProcessor.RETURN;
        for (let digit = 1; digit < keys.length; digit++) {
            keys[digit] = new GDGameInputProcessor.PhysicalKey((Canvas.KEY_NUM0 + digit | 0));
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return keys;
    }
    static enqueueDigit(digit, down) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDGameInputProcessor.DIGITS[digit].enqueue(down);
        ;
    }
    static enqueueControl(down) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDGameInputProcessor.CONTROL.enqueue(down);
        ;
    }
    static enqueueSpace(down) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDGameInputProcessor.SPACE.enqueue(down);
        ;
    }
    static enqueueReturn(down) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDGameInputProcessor.RETURN.enqueue(down);
        ;
    }
    //@Throws(Exception.constructor)
    processLetters(globals, manager) {
        let events;
        ;
        let polled = globals.instructions.polledLetterMask();
        ;
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(GDGameInputProcessor.LETTER_SCENES) 
        //mutex.withLock
        if (polled != 0 && !GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
            GDGameInputProcessor.registerLetterInput(globals);
        }
        if (!GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
            for (let key = 97; key <= 122 && key < globals.inputProcessorArray.length; key = key + 1 | 0) {
                if (globals.inputProcessorArray[key] instanceof GDRGameInputProcessor) {
                    GDGameInputProcessor.registerLetterInput(globals);
                    break;
                }
            }
        }
        events = GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS);
        if (this.currentLetters != events) {
            for (let i = 0; i < this.heldLetters.length; i++) {
                this.heldLetters[i] = false;
            }
            this.currentLetters = events;
        }
        GDGameInputProcessor.activeLetters = events;
        if (events == GDGameInputProcessor.NO_LETTERS) {
            GDGameInputProcessor.boundLetters = 0;
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let edge = events.poll();
        ;
        if (edge !=
            null) {
            let letter = Math.abs(jr$int(edge)) | 0;
            ;
            globals.instructions.key(letter, jr$int(edge) > 0);
            this.heldLetters[letter - 65] = jr$int(edge) > 0;
        }
        let bindings = polled;
        ;
        for (let i = 0; i < this.heldLetters.length; i++) {
            let code = 97 + i | 0;
            ;
            if (code >= globals.inputProcessorArray.length || !(globals.inputProcessorArray[code] instanceof GDRGameInputProcessor)) {
                continue;
            }
            bindings = bindings | (1 << i);
            let released = edge !=
                null
                && jr$int(edge) == (-(65 + i) | 0);
            ;
            if (!this.heldLetters[i] && !released) {
                continue;
            }
            let key = GameKeyEvent.createEvent(this, 0, code);
            ;
            if (released) {
                globals.inputProcessorArray[code].processReleasedEvent(manager, key);
            }
            else {
                globals.inputProcessorArray[code].processEvent(manager, key);
            }
        }
        GDGameInputProcessor.boundLetters = bindings;
    }
    createDigitEvents() {
        let events = new Array(GDGameInputProcessor.DIGITS.length).fill(null);
        ;
        for (let digit = 0; digit < events.length; digit++) {
            events[digit] = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.DIGITS[digit].code);
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return events;
    }
    //@Throws(Exception.constructor)
    process(allbinaryLayerManager, specialAnimation) {
        if (specialAnimation == SpecialAnimation.getInstance()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let globals = specialAnimation.getGlobals();
        ;
        this.processLetters(globals, allbinaryLayerManager);
        GDGameInputProcessor.SPACE.process(globals, allbinaryLayerManager, this.physicalSpace);
        GDGameInputProcessor.CONTROL.process(globals, allbinaryLayerManager, this.physicalControl);
        for (let digit = 0; digit < GDGameInputProcessor.DIGITS.length; digit++) {
            GDGameInputProcessor.DIGITS[digit].process(globals, allbinaryLayerManager, this.digitEvents[digit]);
        }
        let gameKeyEvent;
        ;
        let size = this.gameKeyEventList.size();
        ;
        for (let index = 0; index < size; index++) {
            gameKeyEvent = this.gameKeyEventList.get(index);
            globals.instructions.key(gameKeyEvent.getKey(), true);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent);
        }
        let size2 = this.removalGameKeyEventList.size();
        ;
        for (let index = 0; index < size2; index++) {
            gameKeyEvent = this.removalGameKeyEventList.get(index);
            globals.instructions.key(gameKeyEvent.getKey(), false);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
        }
        let keyAsInteger;
        ;
        let size3 = this.keyEventList.size();
        ;
        if (size3 > 0) {
            keyAsInteger = this.keyEventList.get(0);
            globals.anyKeyProcessorArray[0].process(allbinaryLayerManager, keyAsInteger);
        }
        for (let index = 0; index < size3; index++) {
            keyAsInteger = this.keyEventList.get(index);
            globals.unmappedInputProcessorArray[jr$int(keyAsInteger)].process(allbinaryLayerManager, keyAsInteger);
        }
        let size4 = this.removalKeyEventList.size();
        ;
        for (let index = 0; index < size4; index++) {
            keyAsInteger = this.removalKeyEventList.get(index);
            globals.unmappedInputProcessorArray[jr$int(keyAsInteger)].processReleased(allbinaryLayerManager, keyAsInteger);
        }
        this.processInput(allbinaryLayerManager);
    }
    //@Throws(Exception.constructor)
    processInput(allbinaryLayerManager) {
        try {
            this.playerGameInput.update();
        }
        catch (caught) {
            {
                const e = caught;
                let commonStrings = CommonStrings.getInstance();
                ;
                this.logUtil.putF(commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT);
            }
        }
    }
    getPlayerGameInput() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.playerGameInput;
    }
    getGameKeyEventList() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.gameKeyEventList;
    }
}
// Deliver physical keys to the active scene, one edge per game tick.
//inner= member=true isStatic=static
GDGameInputProcessor.PhysicalKey = class PhysicalKey extends Object {
    constructor(code) {
        super();
        this.edges = new ConcurrentLinkedQueue();
        this.bound = false;
        this.held = false;
        this.code = code;
    }
    enqueue(down) {
        if (!this.bound) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        this.edges.offer(down);
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    //@Throws(Exception.constructor)
    process(globals, manager, key) {
        let hasHandler = globals.inputProcessorArray[this.code] instanceof GDRGameInputProcessor;
        ;
        if (!hasHandler && !globals.instructions.pollsPhysicalKey(this.code)) {
            if (this.bound) {
                this.bound = false;
                this.edges.clear();
            }
            this.held = false;
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.bound = true;
        let edge = this.edges.poll();
        ;
        if (edge !=
            null) {
            this.held = jr$bool(edge);
            globals.instructions.key(this.code, this.held);
            if (!this.held && hasHandler) {
                globals.inputProcessorArray[this.code].processReleasedEvent(manager, key);
            }
        }
        if (this.held && hasHandler) {
            globals.inputProcessorArray[this.code].processEvent(manager, key);
        }
    }
};
GDGameInputProcessor.LETTER_SCENES = new WeakHashMap();
GDGameInputProcessor.NO_LETTERS = new ConcurrentLinkedQueue();
GDGameInputProcessor.activeLetters = GDGameInputProcessor.NO_LETTERS;
GDGameInputProcessor.boundLetters = 0;
GDGameInputProcessor.SPACE = new GDGameInputProcessor.PhysicalKey(32);
GDGameInputProcessor.CONTROL = new GDGameInputProcessor.PhysicalKey(17);
GDGameInputProcessor.RETURN = new GDGameInputProcessor.PhysicalKey(Canvas.KEY_NUM0);
GDGameInputProcessor.DIGITS = GDGameInputProcessor.createDigitKeys();
