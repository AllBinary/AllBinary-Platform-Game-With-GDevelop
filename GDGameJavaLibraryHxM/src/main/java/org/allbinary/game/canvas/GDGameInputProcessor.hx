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
package org.allbinary.game.canvas;

import jre.util.WeakHashMap;
import jre.util.concurrent.ConcurrentLinkedQueue;
import javax.microedition.lcdui.Canvas;
import org.allbinary.animation.Animation;
import org.allbinary.game.input.GDRGameInputProcessor;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.input.GameInputStrings;
import org.allbinary.game.input.PlayerGameInput;
import org.allbinary.game.input.PlayerInput;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDGameInputProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_LETTER_SCENES = new WeakHashMap();
            jvalue_NO_LETTERS = new ConcurrentLinkedQueue();
            jvalue_activeLetters = GDGameInputProcessor.NO_LETTERS;
            jvalue_SPACE = new GDGameInputProcessor_PhysicalKey(32);
            jvalue_CONTROL = new GDGameInputProcessor_PhysicalKey(17);
            jvalue_RETURN = new GDGameInputProcessor_PhysicalKey(Canvas.KEY_NUM0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final gameInputStrings : GameInputStrings = GameInputStrings.getInstance();
    #if cpp
    private static var jvalue_LETTER_SCENES : WeakHashMap<GDSceneGlobals, ConcurrentLinkedQueue<Null<Int>>>;
    private static function get_LETTER_SCENES() : WeakHashMap<GDSceneGlobals, ConcurrentLinkedQueue<Null<Int>>> { ensureJavaStaticFields(); return jvalue_LETTER_SCENES; }
    private static var LETTER_SCENES(get, never) : WeakHashMap<GDSceneGlobals, ConcurrentLinkedQueue<Null<Int>>>
    #else
    private static final LETTER_SCENES : WeakHashMap<GDSceneGlobals, ConcurrentLinkedQueue<Null<Int>>> = new WeakHashMap()
    #end
    ;
    #if cpp
    private static var jvalue_NO_LETTERS : ConcurrentLinkedQueue<Null<Int>>;
    private static function get_NO_LETTERS() : ConcurrentLinkedQueue<Null<Int>> { ensureJavaStaticFields(); return jvalue_NO_LETTERS; }
    private static var NO_LETTERS(get, never) : ConcurrentLinkedQueue<Null<Int>>
    #else
    private static final NO_LETTERS : ConcurrentLinkedQueue<Null<Int>> = new ConcurrentLinkedQueue()
    #end
    ;
    #if cpp
    private static var jvalue_activeLetters : ConcurrentLinkedQueue<Null<Int>>;
    private static function get_activeLetters() : ConcurrentLinkedQueue<Null<Int>> { ensureJavaStaticFields(); return jvalue_activeLetters; }
    private static function set_activeLetters(v : ConcurrentLinkedQueue<Null<Int>>) : ConcurrentLinkedQueue<Null<Int>> { ensureJavaStaticFields(); return jvalue_activeLetters = v; }
    private static var activeLetters(get, set) : ConcurrentLinkedQueue<Null<Int>>
    #else
    private static var activeLetters : ConcurrentLinkedQueue<Null<Int>> = GDGameInputProcessor.NO_LETTERS
    #end
    ;
    private static var boundLetters : Int = 0;
    public static function enqueueBoundLetter(letter : Int, down : Bool) : Bool {
        if (letter < "A".code || letter > "Z".code || (GDGameInputProcessor.boundLetters & (1 << (letter - "A".code))) == 0) {
            return false;
        }
        return GDGameInputProcessor.enqueueLetter(letter, down);
    }

    public static function registerLetterInput(scene : GDSceneGlobals) : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN66597 = jre.lang.JavaMonitor.enter(GDGameInputProcessor.LETTER_SCENES);
        untyped __cpp__('struct JScopeN66597 { ::jre::lang::JavaMonitor lock; ~JScopeN66597() { lock->leave(); } } jscopeN66597{ {0} }', jmonitorN66597);
        #end
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(scene)) {
                GDGameInputProcessor.LETTER_SCENES.put(scene, new ConcurrentLinkedQueue());
            }
        }
    }

    public static function enqueueLetter(letter : Int, down : Bool) : Bool {
        final events : ConcurrentLinkedQueue<Null<Int>> = GDGameInputProcessor.activeLetters;
        if (events == GDGameInputProcessor.NO_LETTERS || letter < "A".code || letter > "Z".code) {
            return false;
        }
        events.offer((down ? letter : -letter));
        return true;
    }

    private final heldLetters : haxe.ds.Vector<Bool> = haxe.ds.Vector.fromArrayCopy([for (index in 0...26) false]);
    private var currentLetters : ConcurrentLinkedQueue<Null<Int>> = GDGameInputProcessor.NO_LETTERS;
    // throws Exception
    private function processLetters(globals : GDSceneGlobals, manager : AllBinaryLayerManager) : Void {
        var events : ConcurrentLinkedQueue<Null<Int>> = null;
        final polled : Int = globals.instructions.polledLetterMask();
        {
        #if (cpp && allbinary_swt)
        var jmonitorN67280 = jre.lang.JavaMonitor.enter(GDGameInputProcessor.LETTER_SCENES);
        untyped __cpp__('struct JScopeN67280 { ::jre::lang::JavaMonitor lock; ~JScopeN67280() { lock->leave(); } } jscopeN67280{ {0} }', jmonitorN67280);
        #end
            if (polled != 0 && !GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                GDGameInputProcessor.registerLetterInput(globals);
            }
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                {
                    var key : Int = "a".code;
                    while (key <= "z".code && key < globals.inputProcessorArray.length) {
                    if (Std.isOfType(globals.inputProcessorArray[key], GDRGameInputProcessor)) {
                        GDGameInputProcessor.registerLetterInput(globals);
                        break;
                    }
                        key++;
                    }
                }
            }
            events = GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS);
        }
        if (this.currentLetters != events) {
            for (i in 0...this.heldLetters.length) {
                this.heldLetters[i] = false;
            }
            this.currentLetters = events;
        }
        GDGameInputProcessor.activeLetters = events;
        if (events == GDGameInputProcessor.NO_LETTERS) {
            GDGameInputProcessor.boundLetters = 0;
            return;
        }
        final edge : Null<Int> = events.poll();
        if (edge != null) {
            final letter : Int = jre.lang.JavaMath.abs(edge);
            globals.instructions.key(letter, edge > 0);
            this.heldLetters[letter - "A".code] = edge > 0;
        }
        var bindings : Int = polled;
        for (i in 0...this.heldLetters.length) {
            final code : Int = "a".code + i;
            if (code >= globals.inputProcessorArray.length || !(Std.isOfType(globals.inputProcessorArray[code], GDRGameInputProcessor))) {
                continue;
            }
            bindings |= 1 << i;
            final released : Bool = edge != null && edge == -("A".code + i);
            if (!this.heldLetters[i] && !released) {
                continue;
            }
            final key : GameKeyEvent = GameKeyEvent.createEvent(this, 0, code);
            if (released) {
                globals.inputProcessorArray[code].processReleasedEvent(manager, key);
            } else {
                globals.inputProcessorArray[code].processEvent(manager, key);
            }
        }
        GDGameInputProcessor.boundLetters = bindings;
    }

    #if cpp
    private static var jvalue_SPACE : GDGameInputProcessor_PhysicalKey;
    private static function get_SPACE() : GDGameInputProcessor_PhysicalKey { ensureJavaStaticFields(); return jvalue_SPACE; }
    private static var SPACE(get, never) : GDGameInputProcessor_PhysicalKey
    #else
    private static final SPACE : GDGameInputProcessor_PhysicalKey = new GDGameInputProcessor_PhysicalKey(32)
    #end
    ;
    #if cpp
    private static var jvalue_CONTROL : GDGameInputProcessor_PhysicalKey;
    private static function get_CONTROL() : GDGameInputProcessor_PhysicalKey { ensureJavaStaticFields(); return jvalue_CONTROL; }
    private static var CONTROL(get, never) : GDGameInputProcessor_PhysicalKey
    #else
    private static final CONTROL : GDGameInputProcessor_PhysicalKey = new GDGameInputProcessor_PhysicalKey(17)
    #end
    ;
    #if cpp
    private static var jvalue_RETURN : GDGameInputProcessor_PhysicalKey;
    private static function get_RETURN() : GDGameInputProcessor_PhysicalKey { ensureJavaStaticFields(); return jvalue_RETURN; }
    private static var RETURN(get, never) : GDGameInputProcessor_PhysicalKey
    #else
    private static final RETURN : GDGameInputProcessor_PhysicalKey = new GDGameInputProcessor_PhysicalKey(Canvas.KEY_NUM0)
    #end
    ;
    private static final DIGITS : haxe.ds.Vector<GDGameInputProcessor_PhysicalKey> = GDGameInputProcessor.createDigitKeys();
    private final digitEvents : haxe.ds.Vector<GameKeyEvent>;
    private static function createDigitKeys() : haxe.ds.Vector<GDGameInputProcessor_PhysicalKey> {
        final keys : haxe.ds.Vector<GDGameInputProcessor_PhysicalKey> = haxe.ds.Vector.fromArrayCopy([for (index in 0...10) null]);
        keys[0] = GDGameInputProcessor.RETURN;
        for (digit in 1...keys.length) {
            keys[digit] = new GDGameInputProcessor_PhysicalKey(Canvas.KEY_NUM0 + digit);
        }
        return keys;
    }

    private function createDigitEvents() : haxe.ds.Vector<GameKeyEvent> {
        final events : haxe.ds.Vector<GameKeyEvent> = haxe.ds.Vector.fromArrayCopy([for (index in 0...GDGameInputProcessor.DIGITS.length) null]);
        for (digit in 0...events.length) {
            events[digit] = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.DIGITS[digit].code);
        }
        return events;
    }

    public static function enqueueDigit(digit : Int, down : Bool) : Bool {
        return GDGameInputProcessor.DIGITS[digit].enqueue(down);
    }

    private final physicalSpace : GameKeyEvent;
    private final physicalControl : GameKeyEvent;
    public static function enqueueControl(down : Bool) : Bool {
        return GDGameInputProcessor.CONTROL.enqueue(down);
    }

    public static function enqueueSpace(down : Bool) : Bool {
        return GDGameInputProcessor.SPACE.enqueue(down);
    }

    public static function enqueueReturn(down : Bool) : Bool {
        return GDGameInputProcessor.RETURN.enqueue(down);
    }

    private final gameKeyEventList : BasicArrayList = new BasicArrayListD();
    private final removalGameKeyEventList : BasicArrayList = new BasicArrayListD();
    private final keyEventList : BasicArrayList = new BasicArrayListD();
    private final removalKeyEventList : BasicArrayList = new BasicArrayListD();
    private final playerGameInput : PlayerGameInput;
    // throws Exception
    public function process(allbinaryLayerManager : AllBinaryLayerManager, specialAnimation : Animation) : Void {
        if (specialAnimation == SpecialAnimation.getInstance()) {
            return;
        }
        final globals : GDSceneGlobals = ((cast specialAnimation : GDSpecialAnimation)).getGlobals();
        this.processLetters(globals, allbinaryLayerManager);
        GDGameInputProcessor.SPACE.process(globals, allbinaryLayerManager, this.physicalSpace);
        GDGameInputProcessor.CONTROL.process(globals, allbinaryLayerManager, this.physicalControl);
        for (digit in 0...GDGameInputProcessor.DIGITS.length) {
            GDGameInputProcessor.DIGITS[digit].process(globals, allbinaryLayerManager, this.digitEvents[digit]);
        }
        var gameKeyEvent : GameKeyEvent = null;
        final size : Int = this.gameKeyEventList.size();
        for (index in 0...size) {
            gameKeyEvent = (cast this.gameKeyEventList.get(index) : GameKeyEvent);
            globals.instructions.key(gameKeyEvent.getKey(), true);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent);
        }
        final size2 : Int = this.removalGameKeyEventList.size();
        for (index in 0...size2) {
            gameKeyEvent = (cast this.removalGameKeyEventList.get(index) : GameKeyEvent);
            globals.instructions.key(gameKeyEvent.getKey(), false);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
        }
        var keyAsInteger : Null<Int> = null;
        final size3 : Int = this.keyEventList.size();
        if (size3 > 0) {
            keyAsInteger = (cast this.keyEventList.get(0) : Null<Int>);
            globals.anyKeyProcessorArray[0].process(allbinaryLayerManager, keyAsInteger);
        }
        for (index in 0...size3) {
            keyAsInteger = (cast this.keyEventList.get(index) : Null<Int>);
            globals.unmappedInputProcessorArray[jre.lang.JavaNumber.toInt(keyAsInteger)].process(allbinaryLayerManager, keyAsInteger);
        }
        final size4 : Int = this.removalKeyEventList.size();
        for (index in 0...size4) {
            keyAsInteger = (cast this.removalKeyEventList.get(index) : Null<Int>);
            globals.unmappedInputProcessorArray[jre.lang.JavaNumber.toInt(keyAsInteger)].processReleased(allbinaryLayerManager, keyAsInteger);
        }
        this.processInput(allbinaryLayerManager);
    }

    // throws Exception
    public function processInput(allbinaryLayerManager : AllBinaryLayerManager) : Void {
        try {
            this.playerGameInput.update();
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT);
        }
    }

    public function getPlayerGameInput() : PlayerGameInput {
        return this.playerGameInput;
    }

    public function getGameKeyEventList() : BasicArrayList {
        return this.gameKeyEventList;
    }

    public function new() {
        this.digitEvents = this.createDigitEvents();
        this.physicalSpace = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE.code);
        this.physicalControl = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.CONTROL.code);
        this.playerGameInput = new PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0);
    }
}

