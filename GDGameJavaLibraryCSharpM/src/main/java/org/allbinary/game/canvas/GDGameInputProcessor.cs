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

using System;
using System.Linq;
using java.util;
using java.util.concurrent;
using Canvas = javax.microedition.lcdui.Canvas;
using Animation = org.allbinary.animation.Animation;
using GDRGameInputProcessor = org.allbinary.game.input.GDRGameInputProcessor;
using SpecialAnimation = org.allbinary.animation.special.SpecialAnimation;
using GameInputStrings = org.allbinary.game.input.GameInputStrings;
using PlayerGameInput = org.allbinary.game.input.PlayerGameInput;
using PlayerInput = org.allbinary.game.input.PlayerInput;
using GameKeyEvent = org.allbinary.game.input.@event.GameKeyEvent;
using AllBinaryLayerManager = org.allbinary.layer.AllBinaryLayerManager;
using CommonStrings = org.allbinary.@string.CommonStrings;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.game.canvas;

public class GDGameInputProcessor
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly GameInputStrings gameInputStrings = GameInputStrings.getInstance();
    private static readonly WeakHashMap<GDSceneGlobals, ConcurrentLinkedQueue<int?>> LETTER_SCENES = new WeakHashMap<GDSceneGlobals, ConcurrentLinkedQueue<int?>>();
    private static readonly ConcurrentLinkedQueue<int?> NO_LETTERS = new ConcurrentLinkedQueue<int?>();
    private static ConcurrentLinkedQueue<int?> activeLetters = GDGameInputProcessor.NO_LETTERS;
    private static int boundLetters = 0;
    public static bool enqueueBoundLetter(int letter, bool down)
    {
        if (letter < 'A' || letter > 'Z' || (GDGameInputProcessor.boundLetters & (1 << (letter - 'A'))) == 0) {
            return false;
        }
        return GDGameInputProcessor.enqueueLetter(letter, down);
    }

    public static void registerLetterInput(GDSceneGlobals scene)
    {
        lock (GDGameInputProcessor.LETTER_SCENES) {
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(scene)) {
                GDGameInputProcessor.LETTER_SCENES.put(scene, new ConcurrentLinkedQueue<int?>());
            }
        }
    }

    public static bool enqueueLetter(int letter, bool down)
    {
        ConcurrentLinkedQueue<int?> events = GDGameInputProcessor.activeLetters;
        if (events == GDGameInputProcessor.NO_LETTERS || letter < 'A' || letter > 'Z') {
            return false;
        }
        events.offer((down ? letter : -letter));
        return true;
    }

    private readonly bool[] heldLetters = new bool[26];
    private ConcurrentLinkedQueue<int?> currentLetters = GDGameInputProcessor.NO_LETTERS;
    // throws Exception
    private void processLetters(GDSceneGlobals globals, AllBinaryLayerManager manager)
    {
        ConcurrentLinkedQueue<int?> events = null;
        int polled = globals.instructions.polledLetterMask();
        lock (GDGameInputProcessor.LETTER_SCENES) {
            if (polled != 0 && !GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                GDGameInputProcessor.registerLetterInput(globals);
            }
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                for (int key_swtLocal0 = unchecked(((int) 'a')); key_swtLocal0 <= 'z' && key_swtLocal0 < globals.inputProcessorArray.Length; key_swtLocal0++) {
                    if (globals.inputProcessorArray[key_swtLocal0] is GDRGameInputProcessor) {
                        GDGameInputProcessor.registerLetterInput(globals);
                        break;
                    }
                }
            }
            events = GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS);
        }
        if (this.currentLetters != events) {
            for (int i_swtLocal2 = 0; i_swtLocal2 < this.heldLetters.Length; i_swtLocal2++) {
                this.heldLetters[i_swtLocal2] = false;
            }
            this.currentLetters = events;
        }
        GDGameInputProcessor.activeLetters = events;
        if (events == GDGameInputProcessor.NO_LETTERS) {
            GDGameInputProcessor.boundLetters = 0;
            return;
        }
        int? edge = events.poll();
        if (edge != null) {
            int letter = JavaOps.abs(((int) edge));
            globals.instructions.key(letter, edge > 0);
            this.heldLetters[letter - 'A'] = edge > 0;
        }
        int bindings = polled;
        for (int i_swtLocal3 = 0; i_swtLocal3 < this.heldLetters.Length; i_swtLocal3++) {
            int code = 'a' + i_swtLocal3;
            if (code >= globals.inputProcessorArray.Length || !(globals.inputProcessorArray[code] is GDRGameInputProcessor)) {
                continue;
            }
            bindings |= 1 << i_swtLocal3;
            bool released = edge != null && edge == -('A' + i_swtLocal3);
            if (!this.heldLetters[i_swtLocal3] && !released) {
                continue;
            }
            GameKeyEvent key_swtLocal1 = GameKeyEvent.createEvent(this, 0, code);
            if (released) {
                globals.inputProcessorArray[code].processReleasedEvent(manager, key_swtLocal1);
            } else {
                globals.inputProcessorArray[code].processEvent(manager, key_swtLocal1);
            }
        }
        GDGameInputProcessor.boundLetters = bindings;
    }

    // Deliver physical keys to the active scene, one edge per game tick.
    public class PhysicalKey
    {
        internal readonly int code;
        internal readonly ConcurrentLinkedQueue<bool?> edges = new ConcurrentLinkedQueue<bool?>();
        internal bool bound = false;
        internal bool held = false;
        internal PhysicalKey(int code)
        {
            this.code = code;
        }

        internal bool enqueue(bool down)
        {
            if (!this.bound) {
                return false;
            }
            this.edges.offer(down);
            return true;
        }

        // throws Exception
        internal void process(GDSceneGlobals globals, AllBinaryLayerManager manager, GameKeyEvent key)
        {
            bool hasHandler = globals.inputProcessorArray[this.code] is GDRGameInputProcessor;
            if (!hasHandler && !globals.instructions.pollsPhysicalKey(this.code)) {
                if (this.bound) {
                    this.bound = false;
                    this.edges.clear();
                }
                this.held = false;
                return;
            }
            this.bound = true;
            bool? edge = this.edges.poll();
            if (edge != null) {
                this.held = ((bool) edge);
                globals.instructions.key(this.code, this.held);
                if (!this.held && hasHandler) {
                    globals.inputProcessorArray[this.code].processReleasedEvent(manager, key);
                }
            }
            if (this.held && hasHandler) {
                globals.inputProcessorArray[this.code].processEvent(manager, key);
            }
        }

    }
    private static readonly PhysicalKey SPACE = new PhysicalKey(32);
    private static readonly PhysicalKey CONTROL = new PhysicalKey(17);
    private static readonly PhysicalKey RETURN = new PhysicalKey(Canvas.KEY_NUM0);
    private static readonly PhysicalKey[] DIGITS = GDGameInputProcessor.createDigitKeys();
    private readonly GameKeyEvent[] digitEvents;
    private static PhysicalKey[] createDigitKeys()
    {
        PhysicalKey[] keys = new PhysicalKey[10];
        keys[0] = GDGameInputProcessor.RETURN;
        for (int digit = 1; digit < keys.Length; digit++) {
            keys[digit] = new PhysicalKey(Canvas.KEY_NUM0 + digit);
        }
        return keys;
    }

    private GameKeyEvent[] createDigitEvents()
    {
        GameKeyEvent[] events = new GameKeyEvent[GDGameInputProcessor.DIGITS.Length];
        for (int digit = 0; digit < events.Length; digit++) {
            events[digit] = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.DIGITS[digit].code);
        }
        return events;
    }

    public static bool enqueueDigit(int digit, bool down)
    {
        return GDGameInputProcessor.DIGITS[digit].enqueue(down);
    }

    private readonly GameKeyEvent physicalSpace;
    private readonly GameKeyEvent physicalControl;
    public static bool enqueueControl(bool down)
    {
        return GDGameInputProcessor.CONTROL.enqueue(down);
    }

    public static bool enqueueSpace(bool down)
    {
        return GDGameInputProcessor.SPACE.enqueue(down);
    }

    public static bool enqueueReturn(bool down)
    {
        return GDGameInputProcessor.RETURN.enqueue(down);
    }

    private readonly BasicArrayList gameKeyEventList = new BasicArrayListD();
    private readonly BasicArrayList removalGameKeyEventList = new BasicArrayListD();
    private readonly BasicArrayList keyEventList = new BasicArrayListD();
    private readonly BasicArrayList removalKeyEventList = new BasicArrayListD();
    private readonly PlayerGameInput playerGameInput;
    // throws Exception
    public virtual void process(AllBinaryLayerManager allbinaryLayerManager, Animation specialAnimation)
    {
        if (specialAnimation == SpecialAnimation.getInstance()) {
            return;
        }
        GDSceneGlobals globals = (((GDSpecialAnimation) specialAnimation)).getGlobals();
        this.processLetters(globals, allbinaryLayerManager);
        GDGameInputProcessor.SPACE.process(globals, allbinaryLayerManager, this.physicalSpace);
        GDGameInputProcessor.CONTROL.process(globals, allbinaryLayerManager, this.physicalControl);
        for (int digit = 0; digit < GDGameInputProcessor.DIGITS.Length; digit++) {
            GDGameInputProcessor.DIGITS[digit].process(globals, allbinaryLayerManager, this.digitEvents[digit]);
        }
        GameKeyEvent gameKeyEvent = null;
        int size = this.gameKeyEventList.size();
        for (int index_swtLocal4 = 0; index_swtLocal4 < size; index_swtLocal4++) {
            gameKeyEvent = ((GameKeyEvent) this.gameKeyEventList.get(index_swtLocal4));
            globals.instructions.key(gameKeyEvent.getKey(), true);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent);
        }
        int size2 = this.removalGameKeyEventList.size();
        for (int index_swtLocal5 = 0; index_swtLocal5 < size2; index_swtLocal5++) {
            gameKeyEvent = ((GameKeyEvent) this.removalGameKeyEventList.get(index_swtLocal5));
            globals.instructions.key(gameKeyEvent.getKey(), false);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
        }
        int? keyAsInteger = null;
        int size3 = this.keyEventList.size();
        if (size3 > 0) {
            keyAsInteger = ((int?) this.keyEventList.get(0));
            globals.anyKeyProcessorArray[0].process(allbinaryLayerManager, keyAsInteger);
        }
        for (int index_swtLocal6 = 0; index_swtLocal6 < size3; index_swtLocal6++) {
            keyAsInteger = ((int?) this.keyEventList.get(index_swtLocal6));
            globals.unmappedInputProcessorArray[((int) keyAsInteger)].process(allbinaryLayerManager, keyAsInteger);
        }
        int size4 = this.removalKeyEventList.size();
        for (int index_swtLocal7 = 0; index_swtLocal7 < size4; index_swtLocal7++) {
            keyAsInteger = ((int?) this.removalKeyEventList.get(index_swtLocal7));
            globals.unmappedInputProcessorArray[((int) keyAsInteger)].processReleased(allbinaryLayerManager, keyAsInteger);
        }
        this.processInput(allbinaryLayerManager);
    }

    // throws Exception
    public virtual void processInput(AllBinaryLayerManager allbinaryLayerManager)
    {
        try {
            this.playerGameInput.update();
        } catch (Exception e) when (e.isException()) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT);
        }
    }

    public virtual PlayerGameInput getPlayerGameInput()
    {
        return this.playerGameInput;
    }

    public virtual BasicArrayList getGameKeyEventList()
    {
        return this.gameKeyEventList;
    }

    static GDGameInputProcessor()
    {
    }

    public GDGameInputProcessor()
    {
        this.digitEvents = this.createDigitEvents();
        this.physicalSpace = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE.code);
        this.physicalControl = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.CONTROL.code);
        this.playerGameInput = new PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0);
    }

}

