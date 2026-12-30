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
// package org.allbinary.game.canvas
// import java.util.WeakHashMap
// import java.util.concurrent.ConcurrentLinkedQueue
// import javax.microedition.lcdui.Canvas
// import org.allbinary.animation.Animation
// import org.allbinary.game.input.GDRGameInputProcessor
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.input.GameInputStrings
// import org.allbinary.game.input.PlayerGameInput
// import org.allbinary.game.input.PlayerInput
// import org.allbinary.game.input.event.GameKeyEvent
// import org.allbinary.layer.AllBinaryLayerManager
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

@global export class GDGameInputProcessor extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGameInputProcessor";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameInputProcessor.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameInputProcessor.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameInputProcessor.jclinitDone = true;
        GDGameInputProcessor.jclinit_LETTER_SCENES(); if (JThrowable.pending !== null) return;
        GDGameInputProcessor.jclinit_NO_LETTERS(); if (JThrowable.pending !== null) return;
        GDGameInputProcessor.jclinit_activeLetters(); if (JThrowable.pending !== null) return;
        GDGameInputProcessor.jclinit_SPACE(); if (JThrowable.pending !== null) return;
        GDGameInputProcessor.jclinit_CONTROL(); if (JThrowable.pending !== null) return;
        GDGameInputProcessor.jclinit_RETURN(); if (JThrowable.pending !== null) return;
        GDGameInputProcessor.jclinit_DIGITS(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_LETTER_SCENES: JWeakHashMap | null = null;
    static get LETTER_SCENES(): JWeakHashMap | null {
        GDGameInputProcessor.jclinit();
        return GDGameInputProcessor.jv_LETTER_SCENES;
    }
    static set LETTER_SCENES(value: JWeakHashMap | null) {
        GDGameInputProcessor.jclinit();
        GDGameInputProcessor.jv_LETTER_SCENES = value;
    }
    static jclinit_LETTER_SCENES(): void {
        GDGameInputProcessor.jv_LETTER_SCENES = new JWeakHashMap().jinit_JWeakHashMap_0();
    }
    @lazy static jv_NO_LETTERS: ConcurrentLinkedQueue | null = null;
    static get NO_LETTERS(): ConcurrentLinkedQueue | null {
        GDGameInputProcessor.jclinit();
        return GDGameInputProcessor.jv_NO_LETTERS;
    }
    static set NO_LETTERS(value: ConcurrentLinkedQueue | null) {
        GDGameInputProcessor.jclinit();
        GDGameInputProcessor.jv_NO_LETTERS = value;
    }
    static jclinit_NO_LETTERS(): void {
        GDGameInputProcessor.jv_NO_LETTERS = new ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue_0();
    }
    @lazy static jv_activeLetters: ConcurrentLinkedQueue | null = null;
    static get activeLetters(): ConcurrentLinkedQueue | null {
        GDGameInputProcessor.jclinit();
        return GDGameInputProcessor.jv_activeLetters;
    }
    static set activeLetters(value: ConcurrentLinkedQueue | null) {
        GDGameInputProcessor.jclinit();
        GDGameInputProcessor.jv_activeLetters = value;
    }
    static jclinit_activeLetters(): void {
        GDGameInputProcessor.jv_activeLetters = GDGameInputProcessor.NO_LETTERS;
    }
    @lazy static jv_boundLetters: i32 = 0;
    static get boundLetters(): i32 {
        GDGameInputProcessor.jclinit();
        return GDGameInputProcessor.jv_boundLetters;
    }
    static set boundLetters(value: i32) {
        GDGameInputProcessor.jclinit();
        GDGameInputProcessor.jv_boundLetters = value;
    }
    @lazy static jv_SPACE: PhysicalKey | null = null;
    static get SPACE(): PhysicalKey | null {
        GDGameInputProcessor.jclinit();
        return GDGameInputProcessor.jv_SPACE;
    }
    static set SPACE(value: PhysicalKey | null) {
        GDGameInputProcessor.jclinit();
        GDGameInputProcessor.jv_SPACE = value;
    }
    static jclinit_SPACE(): void {
        GDGameInputProcessor.jv_SPACE = new PhysicalKey().jinit_PhysicalKey_1(32);
    }
    @lazy static jv_CONTROL: PhysicalKey | null = null;
    static get CONTROL(): PhysicalKey | null {
        GDGameInputProcessor.jclinit();
        return GDGameInputProcessor.jv_CONTROL;
    }
    static set CONTROL(value: PhysicalKey | null) {
        GDGameInputProcessor.jclinit();
        GDGameInputProcessor.jv_CONTROL = value;
    }
    static jclinit_CONTROL(): void {
        GDGameInputProcessor.jv_CONTROL = new PhysicalKey().jinit_PhysicalKey_1(17);
    }
    @lazy static jv_RETURN: PhysicalKey | null = null;
    static get RETURN(): PhysicalKey | null {
        GDGameInputProcessor.jclinit();
        return GDGameInputProcessor.jv_RETURN;
    }
    static set RETURN(value: PhysicalKey | null) {
        GDGameInputProcessor.jclinit();
        GDGameInputProcessor.jv_RETURN = value;
    }
    static jclinit_RETURN(): void {
        GDGameInputProcessor.jv_RETURN = new PhysicalKey().jinit_PhysicalKey_1(Canvas.KEY_NUM0);
    }
    @lazy static jv_DIGITS: StaticArray<PhysicalKey | null> | null = null;
    static get DIGITS(): StaticArray<PhysicalKey | null> | null {
        GDGameInputProcessor.jclinit();
        return GDGameInputProcessor.jv_DIGITS;
    }
    static set DIGITS(value: StaticArray<PhysicalKey | null> | null) {
        GDGameInputProcessor.jclinit();
        GDGameInputProcessor.jv_DIGITS = value;
    }
    static jclinit_DIGITS(): void {
        GDGameInputProcessor.jv_DIGITS = GDGameInputProcessor.createDigitKeys();
    }
    logUtil: LogUtil | null = null;
    gameInputStrings: GameInputStrings | null = null;
    heldLetters: StaticArray<bool> | null = null;
    currentLetters: ConcurrentLinkedQueue | null = null;
    digitEvents: StaticArray<GameKeyEvent | null> | null = null;
    physicalSpace: GameKeyEvent | null = null;
    physicalControl: GameKeyEvent | null = null;
    gameKeyEventList: BasicArrayList | null = null;
    removalGameKeyEventList: BasicArrayList | null = null;
    keyEventList: BasicArrayList | null = null;
    removalKeyEventList: BasicArrayList | null = null;
    playerGameInput: PlayerGameInput | null = null;

    jfields_GDGameInputProcessor(): void {
    this.logUtil = LogUtil.getInstance();
    this.gameInputStrings = GameInputStrings.getInstance();
    this.heldLetters = new StaticArray<bool>(26);
    this.currentLetters = GDGameInputProcessor.NO_LETTERS;
    this.digitEvents = this.createDigitEvents();
    this.physicalSpace = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE!.code);
    this.physicalControl = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.CONTROL!.code);
    this.gameKeyEventList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.removalGameKeyEventList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.keyEventList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.removalKeyEventList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.playerGameInput = new PlayerInput().jinit_PlayerInput_5(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0);
    }

    jinit_GDGameInputProcessor_0(): GDGameInputProcessor {
        super.jinit_JObject_0();
        this.jfields_GDGameInputProcessor();
        return this;
    }
    

    static enqueueBoundLetter(letter: i32, down: bool): bool {
        if (JThrowable.pending !== null) return false;
        if (letter < (<u16>0x41) || letter > (<u16>0x5A) || (GDGameInputProcessor.boundLetters & (1 << (letter - (<u16>0x41)))) == 0) {
            return false;
        }
        return GDGameInputProcessor.enqueueLetter(letter, down);
    }
    

    static registerLetterInput(scene: GDSceneGlobals | null): void {
        if (JThrowable.pending !== null) return;
        {
            if (!GDGameInputProcessor.LETTER_SCENES!.containsKey(scene)) { if (JThrowable.pending !== null) return;
                GDGameInputProcessor.LETTER_SCENES!.put(scene, new ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
    }
    

    static enqueueLetter(letter: i32, down: bool): bool {
        if (JThrowable.pending !== null) return false;
        let events: ConcurrentLinkedQueue | null = GDGameInputProcessor.activeLetters;
        if (events == GDGameInputProcessor.NO_LETTERS || letter < (<u16>0x41) || letter > (<u16>0x5A)) {
            return false;
        }
        events!.offer(jbox((down ? letter : -letter))); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    processLetters(globals: GDSceneGlobals | null, manager: AllBinaryLayerManager | null): void {
        if (JThrowable.pending !== null) return;
        let events: ConcurrentLinkedQueue | null = null;
        let polled: i32 = globals!.instructions!.polledLetterMask(); if (JThrowable.pending !== null) return;
        {
            if (polled != 0 && !GDGameInputProcessor.LETTER_SCENES!.containsKey(globals)) { if (JThrowable.pending !== null) return;
                GDGameInputProcessor.registerLetterInput(globals); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (!GDGameInputProcessor.LETTER_SCENES!.containsKey(globals)) { if (JThrowable.pending !== null) return;
                for (let key: i32 = (<i32>((<u16>0x61))); key <= 0x7A && key < globals!.inputProcessorArray!.length; key++) {
                    if ((JArrays.get(globals!.inputProcessorArray, key) instanceof GDRGameInputProcessor)) { if (JThrowable.pending !== null) return;
                        GDGameInputProcessor.registerLetterInput(globals); if (JThrowable.pending !== null) return;
                        break;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            { const jt = GDGameInputProcessor.LETTER_SCENES!.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS); if (JThrowable.pending !== null) return; events = jt; }; if (JThrowable.pending !== null) return;
        }
        if (this.currentLetters != events) {
            for (let i: i32 = 0; i < this.heldLetters!.length; i++) {
                JArrays.put(this.heldLetters, i, false); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.currentLetters = events;
        } if (JThrowable.pending !== null) return;
        GDGameInputProcessor.activeLetters = events;
        if (events == GDGameInputProcessor.NO_LETTERS) {
            GDGameInputProcessor.boundLetters = 0;
            return;
        }
        let edge: JInteger | null = changetype<JInteger | null>(events!.poll()); if (JThrowable.pending !== null) return;
        if (edge != null) {
            let letter: i32 = JMath.abs(edge!.intValue()); if (JThrowable.pending !== null) return;
            globals!.instructions!.key(letter, edge!.intValue() > 0); if (JThrowable.pending !== null) return;
            JArrays.put(this.heldLetters, letter - (<u16>0x41), edge!.intValue() > 0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let bindings: i32 = polled;
        for (let i: i32 = 0; i < this.heldLetters!.length; i++) {
            let code: i32 = (<i32>((<u16>0x61))) + i;
            if (code >= globals!.inputProcessorArray!.length || !((JArrays.get(globals!.inputProcessorArray, code) instanceof GDRGameInputProcessor))) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            bindings |= 1 << i;
            let released: bool = edge != null && edge!.intValue() == -((<i32>((<u16>0x41))) + i);
            if (!JArrays.get(this.heldLetters, i) && !released) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let key: GameKeyEvent | null = GameKeyEvent.createEvent(this, 0, code); if (JThrowable.pending !== null) return;
            if (released) {
                jnp(JArrays.get(globals!.inputProcessorArray, code)).processReleasedEvent(manager, key); if (JThrowable.pending !== null) return;
            } else {
                jnp(JArrays.get(globals!.inputProcessorArray, code)).processEvent(manager, key); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        GDGameInputProcessor.boundLetters = bindings;
    }
    

    static createDigitKeys(): StaticArray<PhysicalKey | null> | null {
        if (JThrowable.pending !== null) return null;
        let keys: StaticArray<PhysicalKey | null> | null = new StaticArray<PhysicalKey | null>(10);
        JArrays.put(keys, 0, GDGameInputProcessor.RETURN); if (JThrowable.pending !== null) return null;
        for (let digit: i32 = 1; digit < keys!.length; digit++) {
            JArrays.put(keys, digit, new PhysicalKey().jinit_PhysicalKey_1(Canvas.KEY_NUM0 + digit)); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return keys;
    }
    

    createDigitEvents(): StaticArray<GameKeyEvent | null> | null {
        if (JThrowable.pending !== null) return null;
        let events: StaticArray<GameKeyEvent | null> | null = new StaticArray<GameKeyEvent | null>(GDGameInputProcessor.DIGITS!.length);
        for (let digit: i32 = 0; digit < events!.length; digit++) {
            JArrays.put(events, digit, GameKeyEvent.createEvent(this, 0, jnp(JArrays.get(GDGameInputProcessor.DIGITS, digit)).code)); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return events;
    }
    

    static enqueueDigit(digit: i32, down: bool): bool {
        if (JThrowable.pending !== null) return false;
        return jnp(JArrays.get(GDGameInputProcessor.DIGITS, digit)).enqueue(down);
    }
    

    static enqueueControl(down: bool): bool {
        if (JThrowable.pending !== null) return false;
        return GDGameInputProcessor.CONTROL!.enqueue(down);
    }
    

    static enqueueSpace(down: bool): bool {
        if (JThrowable.pending !== null) return false;
        return GDGameInputProcessor.SPACE!.enqueue(down);
    }
    

    static enqueueReturn(down: bool): bool {
        if (JThrowable.pending !== null) return false;
        return GDGameInputProcessor.RETURN!.enqueue(down);
    }
    

    process(allbinaryLayerManager: AllBinaryLayerManager | null, specialAnimation: Animation | null): void {
        if (JThrowable.pending !== null) return;
        if (specialAnimation == SpecialAnimation.getInstance()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let globals: GDSceneGlobals | null = (changetype<GDSpecialAnimation | null>(specialAnimation))!.getGlobals(); if (JThrowable.pending !== null) return;
        this.processLetters(globals, allbinaryLayerManager); if (JThrowable.pending !== null) return;
        GDGameInputProcessor.SPACE!.process(globals, allbinaryLayerManager, this.physicalSpace); if (JThrowable.pending !== null) return;
        GDGameInputProcessor.CONTROL!.process(globals, allbinaryLayerManager, this.physicalControl); if (JThrowable.pending !== null) return;
        for (let digit: i32 = 0; digit < GDGameInputProcessor.DIGITS!.length; digit++) {
            jnp(JArrays.get(GDGameInputProcessor.DIGITS, digit)).process(globals, allbinaryLayerManager, JArrays.get(this.digitEvents, digit)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let gameKeyEvent: GameKeyEvent | null = null;
        let size: i32 = this.gameKeyEventList!.size(); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = changetype<GameKeyEvent | null>(this.gameKeyEventList!.get(index)); if (JThrowable.pending !== null) return; gameKeyEvent = jt; }; if (JThrowable.pending !== null) return;
            globals!.instructions!.key(gameKeyEvent!.getKey(), true); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(globals!.inputProcessorArray, gameKeyEvent!.getKey())).processEvent(allbinaryLayerManager, gameKeyEvent); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let size2: i32 = this.removalGameKeyEventList!.size(); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size2; index++) {
            { const jt = changetype<GameKeyEvent | null>(this.removalGameKeyEventList!.get(index)); if (JThrowable.pending !== null) return; gameKeyEvent = jt; }; if (JThrowable.pending !== null) return;
            globals!.instructions!.key(gameKeyEvent!.getKey(), false); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(globals!.inputProcessorArray, gameKeyEvent!.getKey())).processReleasedEvent(allbinaryLayerManager, gameKeyEvent); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let keyAsInteger: JInteger | null = null;
        let size3: i32 = this.keyEventList!.size(); if (JThrowable.pending !== null) return;
        if (size3 > 0) {
            { const jt = changetype<JInteger | null>(this.keyEventList!.get(0)); if (JThrowable.pending !== null) return; keyAsInteger = jt; }; if (JThrowable.pending !== null) return;
            jnp(JArrays.get(globals!.anyKeyProcessorArray, 0)).process(allbinaryLayerManager, keyAsInteger); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size3; index++) {
            { const jt = changetype<JInteger | null>(this.keyEventList!.get(index)); if (JThrowable.pending !== null) return; keyAsInteger = jt; }; if (JThrowable.pending !== null) return;
            jnp(JArrays.get(globals!.unmappedInputProcessorArray, keyAsInteger!.intValue())).process(allbinaryLayerManager, keyAsInteger); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let size4: i32 = this.removalKeyEventList!.size(); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size4; index++) {
            { const jt = changetype<JInteger | null>(this.removalKeyEventList!.get(index)); if (JThrowable.pending !== null) return; keyAsInteger = jt; }; if (JThrowable.pending !== null) return;
            jnp(JArrays.get(globals!.unmappedInputProcessorArray, keyAsInteger!.intValue())).processReleased(allbinaryLayerManager, keyAsInteger); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.processInput(allbinaryLayerManager); if (JThrowable.pending !== null) return;
    }
    

    processInput(allbinaryLayerManager: AllBinaryLayerManager | null): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(this.playerGameInput).update(); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return;
            this.logUtil!.putF(commonStrings!.EXCEPTION, this, this.gameInputStrings!.PROCESS_INPUT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    getPlayerGameInput(): PlayerGameInput | null {
        return this.playerGameInput;
    }
    

    getGameKeyEventList(): BasicArrayList | null {
        return this.gameKeyEventList;
    }
}

// Deliver physical keys to the active scene, one edge per game tick.
@global export class PhysicalKey extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.PhysicalKey";
    }
    code: i32 = 0;
    edges: ConcurrentLinkedQueue | null = null;
    bound: bool = false;
    held: bool = false;

    jfields_PhysicalKey(): void {
        
        this.edges = new ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue_0();
        this.bound = false;
        this.held = false;
    }
        

        jinit_PhysicalKey_1(code: i32): PhysicalKey {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_PhysicalKey();
            this.code = code;
            return this;
        }
        

        enqueue(down: bool): bool {
            if (JThrowable.pending !== null) return false;
            if (!this.bound) {
                return false;
            }
            this.edges!.offer(jbox(down)); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        process(globals: GDSceneGlobals | null, manager: AllBinaryLayerManager | null, key: GameKeyEvent | null): void {
            if (JThrowable.pending !== null) return;
            let hasHandler: bool = (JArrays.get(globals!.inputProcessorArray, this.code) instanceof GDRGameInputProcessor); if (JThrowable.pending !== null) return;
            if (!hasHandler && !globals!.instructions!.pollsPhysicalKey(this.code)) { if (JThrowable.pending !== null) return;
                if (this.bound) {
                    this.bound = false;
                    this.edges!.clear(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                this.held = false;
                return;
            } if (JThrowable.pending !== null) return;
            this.bound = true;
            let edge: JBoolean | null = changetype<JBoolean | null>(this.edges!.poll()); if (JThrowable.pending !== null) return;
            if (edge != null) {
                this.held = edge!.booleanValue();
                globals!.instructions!.key(this.code, this.held); if (JThrowable.pending !== null) return;
                if (!this.held && hasHandler) {
                    jnp(JArrays.get(globals!.inputProcessorArray, this.code)).processReleasedEvent(manager, key); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (this.held && hasHandler) {
                jnp(JArrays.get(globals!.inputProcessorArray, this.code)).processEvent(manager, key); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

