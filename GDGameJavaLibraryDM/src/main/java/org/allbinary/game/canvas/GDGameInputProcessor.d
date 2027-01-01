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
module org_allbinary_game_canvas_GDGameInputProcessor;

import jall;
static import java_util_WeakHashMap;
static import java_util_concurrent_ConcurrentLinkedQueue;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_animation_Animation;
static import org_allbinary_game_input_GDRGameInputProcessor;
static import org_allbinary_animation_special_SpecialAnimation;
static import org_allbinary_game_input_GameInputStrings;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_PlayerInput;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_canvas_GDSceneGlobals;
static import org_allbinary_game_canvas_GDSpecialAnimation;

class GDGameInputProcessor : JObjectBase
{
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias ConcurrentLinkedQueue = java_util_concurrent_ConcurrentLinkedQueue.ConcurrentLinkedQueue;
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias GDRGameInputProcessor = org_allbinary_game_input_GDRGameInputProcessor.GDRGameInputProcessor;
    alias SpecialAnimation = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation;
    alias GameInputStrings = org_allbinary_game_input_GameInputStrings.GameInputStrings;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias PlayerInput = org_allbinary_game_input_PlayerInput.PlayerInput;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    alias GDSpecialAnimation = org_allbinary_game_canvas_GDSpecialAnimation.GDSpecialAnimation;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private GameInputStrings gameInputStrings; alias gameInputStrings_jfield = gameInputStrings;
    private bool[] heldLetters; alias heldLetters_jfield = heldLetters;
    private ConcurrentLinkedQueue currentLetters; alias currentLetters_jfield = currentLetters;
    private GameKeyEvent[] digitEvents; alias digitEvents_jfield = digitEvents;
    private GameKeyEvent physicalSpace; alias physicalSpace_jfield = physicalSpace;
    private GameKeyEvent physicalControl; alias physicalControl_jfield = physicalControl;
    private BasicArrayList gameKeyEventList; alias gameKeyEventList_jfield = gameKeyEventList;
    private BasicArrayList removalGameKeyEventList; alias removalGameKeyEventList_jfield = removalGameKeyEventList;
    private BasicArrayList keyEventList; alias keyEventList_jfield = keyEventList;
    private BasicArrayList removalKeyEventList; alias removalKeyEventList_jfield = removalKeyEventList;
    private PlayerGameInput playerGameInput; alias playerGameInput_jfield = playerGameInput;
    private static __gshared WeakHashMap jcell_LETTER_SCENES;
    private static ref WeakHashMap LETTER_SCENES() { jclinit(); return jcell_LETTER_SCENES; }
    private static __gshared ConcurrentLinkedQueue jcell_NO_LETTERS;
    private static ref ConcurrentLinkedQueue NO_LETTERS() { jclinit(); return jcell_NO_LETTERS; }
    private static __gshared ConcurrentLinkedQueue jcell_activeLetters;
    private static ref ConcurrentLinkedQueue activeLetters() { jclinit(); return jcell_activeLetters; }
    private static __gshared int jcell_boundLetters;
    private static ref int boundLetters() { jclinit(); return jcell_boundLetters; }
    private static __gshared GDGameInputProcessor.PhysicalKey jcell_SPACE;
    private static ref GDGameInputProcessor.PhysicalKey SPACE() { jclinit(); return jcell_SPACE; }
    private static __gshared GDGameInputProcessor.PhysicalKey jcell_CONTROL;
    private static ref GDGameInputProcessor.PhysicalKey CONTROL() { jclinit(); return jcell_CONTROL; }
    private static __gshared GDGameInputProcessor.PhysicalKey jcell_RETURN;
    private static ref GDGameInputProcessor.PhysicalKey RETURN() { jclinit(); return jcell_RETURN; }
    private static __gshared GDGameInputProcessor.PhysicalKey[] jcell_DIGITS;
    private static ref GDGameInputProcessor.PhysicalKey[] DIGITS() { jclinit(); return jcell_DIGITS; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_LETTER_SCENES = new WeakHashMap();
    jcell_NO_LETTERS = new ConcurrentLinkedQueue();
    jcell_activeLetters = GDGameInputProcessor.NO_LETTERS;
    jcell_SPACE = new GDGameInputProcessor.PhysicalKey(32);
    jcell_CONTROL = new GDGameInputProcessor.PhysicalKey(17);
    jcell_RETURN = new GDGameInputProcessor.PhysicalKey(Canvas.KEY_NUM0);
    jcell_DIGITS = GDGameInputProcessor.createDigitKeys();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameInputProcessor()
{
    this.logUtil = LogUtil.getInstance();
    this.gameInputStrings = GameInputStrings.getInstance();
    this.heldLetters = new bool[](26);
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

this()
{
    this.jfields_GDGameInputProcessor();
}
    

    static bool enqueueBoundLetter(int letter, bool down)
    {
        if (letter < cast(wchar) 'A' || letter > cast(wchar) 'Z' || (GDGameInputProcessor.boundLetters & (jshl(1, (letter - cast(wchar) 'A')))) == 0) {
            return false;
        }
        return GDGameInputProcessor.enqueueLetter(letter, down);
    }
    

    static void registerLetterInput(GDSceneGlobals scene)
    {
        {
            auto jmonitor_N79312 = jlockFor(GDGameInputProcessor.LETTER_SCENES); jmonitor_N79312.enter(); scope(exit) jmonitor_N79312.leave();
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(scene)) {
                GDGameInputProcessor.LETTER_SCENES.put(scene, new ConcurrentLinkedQueue());
            }
        }
    }
    

    static bool enqueueLetter(int letter, bool down)
    {
        ConcurrentLinkedQueue events = GDGameInputProcessor.activeLetters;
        if (events is GDGameInputProcessor.NO_LETTERS || letter < cast(wchar) 'A' || letter > cast(wchar) 'Z') {
            return false;
        }
        events.offer(Integer.valueOf((down ? letter : -letter)));
        return true;
    }
    

    private void processLetters(GDSceneGlobals globals, AllBinaryLayerManager manager)
    {
        ConcurrentLinkedQueue events;
        int polled = globals.instructions.polledLetterMask();
        {
            auto jmonitor_N80006 = jlockFor(GDGameInputProcessor.LETTER_SCENES); jmonitor_N80006.enter(); scope(exit) jmonitor_N80006.leave();
            if (polled != 0 && !GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                GDGameInputProcessor.registerLetterInput(globals);
            }
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                for (int key = cast(int) (cast(wchar) 'a'); key <= cast(wchar) 'z' && key < cast(int) globals.inputProcessorArray.length; key++) {
                    if ((jcast!(GDRGameInputProcessor)(globals.inputProcessorArray[key]) !is null)) {
                        GDGameInputProcessor.registerLetterInput(globals);
                        break;
                    }
                }
            }
            events = jcast!(ConcurrentLinkedQueue)(GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS));
        }
        if (this.currentLetters !is events) {
            for (int i = 0; i < cast(int) this.heldLetters.length; i++) {
                this.heldLetters[i] = false;
            }
            this.currentLetters = events;
        }
        GDGameInputProcessor.activeLetters = events;
        if (events is GDGameInputProcessor.NO_LETTERS) {
            GDGameInputProcessor.boundLetters = 0;
            return;
        }
        Integer edge = jcast!(Integer)(events.poll());
        if (edge !is null) {
            int letter = Math.abs(edge.intValue());
            globals.instructions.key(letter, edge.intValue() > 0);
            this.heldLetters[letter - cast(wchar) 'A'] = edge.intValue() > 0;
        }
        int bindings = polled;
        for (int i = 0; i < cast(int) this.heldLetters.length; i++) {
            int code = cast(wchar) 'a' + i;
            if (code >= cast(int) globals.inputProcessorArray.length || !((jcast!(GDRGameInputProcessor)(globals.inputProcessorArray[code]) !is null))) {
                continue;
            }
            bindings |= jshl(1, i);
            bool released = edge !is null && edge.intValue() == -(cast(wchar) 'A' + i);
            if (!this.heldLetters[i] && !released) {
                continue;
            }
            GameKeyEvent key = GameKeyEvent.createEvent(this, 0, code);
            if (released) {
                globals.inputProcessorArray[code].processReleasedEvent(manager, key);
            } else {
                globals.inputProcessorArray[code].processEvent(manager, key);
            }
        }
        GDGameInputProcessor.boundLetters = bindings;
    }
    

    static GDGameInputProcessor.PhysicalKey[] createDigitKeys()
    {
        GDGameInputProcessor.PhysicalKey[] keys = new GDGameInputProcessor.PhysicalKey[](10);
        keys[0] = GDGameInputProcessor.RETURN;
        for (int digit = 1; digit < cast(int) keys.length; digit++) {
            keys[digit] = new GDGameInputProcessor.PhysicalKey(Canvas.KEY_NUM0 + digit);
        }
        return keys;
    }
    

    private GameKeyEvent[] createDigitEvents()
    {
        GameKeyEvent[] events = jnewArray!(GameKeyEvent[])(cast(int) GDGameInputProcessor.DIGITS.length);
        for (int digit = 0; digit < cast(int) events.length; digit++) {
            events[digit] = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.DIGITS[digit].code);
        }
        return events;
    }
    

    static bool enqueueDigit(int digit, bool down)
    {
        return GDGameInputProcessor.DIGITS[digit].enqueue(down);
    }
    

    static bool enqueueControl(bool down)
    {
        return GDGameInputProcessor.CONTROL.enqueue(down);
    }
    

    static bool enqueueSpace(bool down)
    {
        return GDGameInputProcessor.SPACE.enqueue(down);
    }
    

    static bool enqueueReturn(bool down)
    {
        return GDGameInputProcessor.RETURN.enqueue(down);
    }
    

    void process(AllBinaryLayerManager allbinaryLayerManager, Animation specialAnimation)
    {
        if (specialAnimation is SpecialAnimation.getInstance()) {
            return;
        }
        GDSceneGlobals globals = (jcast!(GDSpecialAnimation)(specialAnimation)).getGlobals();
        this.processLetters(globals, allbinaryLayerManager);
        GDGameInputProcessor.SPACE.process(globals, allbinaryLayerManager, this.physicalSpace);
        GDGameInputProcessor.CONTROL.process(globals, allbinaryLayerManager, this.physicalControl);
        for (int digit = 0; digit < cast(int) GDGameInputProcessor.DIGITS.length; digit++) {
            GDGameInputProcessor.DIGITS[digit].process(globals, allbinaryLayerManager, this.digitEvents[digit]);
        }
        GameKeyEvent gameKeyEvent;
        int size = this.gameKeyEventList.size();
        for (int index = 0; index < size; index++) {
            gameKeyEvent = jcast!(GameKeyEvent)(this.gameKeyEventList.get(index));
            globals.instructions.key(gameKeyEvent.getKey(), true);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent);
        }
        int size2 = this.removalGameKeyEventList.size();
        for (int index = 0; index < size2; index++) {
            gameKeyEvent = jcast!(GameKeyEvent)(this.removalGameKeyEventList.get(index));
            globals.instructions.key(gameKeyEvent.getKey(), false);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
        }
        Integer keyAsInteger;
        int size3 = this.keyEventList.size();
        if (size3 > 0) {
            keyAsInteger = jcast!(Integer)(this.keyEventList.get(0));
            globals.anyKeyProcessorArray[0].process(allbinaryLayerManager, keyAsInteger);
        }
        for (int index = 0; index < size3; index++) {
            keyAsInteger = jcast!(Integer)(this.keyEventList.get(index));
            globals.unmappedInputProcessorArray[keyAsInteger.intValue()].process(allbinaryLayerManager, keyAsInteger);
        }
        int size4 = this.removalKeyEventList.size();
        for (int index = 0; index < size4; index++) {
            keyAsInteger = jcast!(Integer)(this.removalKeyEventList.get(index));
            globals.unmappedInputProcessorArray[keyAsInteger.intValue()].processReleased(allbinaryLayerManager, keyAsInteger);
        }
        this.processInput(allbinaryLayerManager);
    }
    

    void processInput(AllBinaryLayerManager allbinaryLayerManager)
    {
        try { try {
            this.playerGameInput.update();
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT);
        }
    }
    

    PlayerGameInput getPlayerGameInput()
    {
        return this.playerGameInput;
    }
    

    BasicArrayList getGameKeyEventList()
    {
        return this.gameKeyEventList;
    }

    //Deliver physical keys to the active scene, one edge per game tick.
    static final class PhysicalKey : JObjectBase
    {
        private int code; alias code_jfield = code;
        private ConcurrentLinkedQueue edges; alias edges_jfield = edges;
        private bool bound; alias bound_jfield = bound;
        private bool held; alias held_jfield = held;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_PhysicalKey()
    {
        this.edges = new ConcurrentLinkedQueue();
    }
        

        this(int code)
        {
            this.jfields_PhysicalKey();
            this.code = code;
        }
        

        private bool enqueue(bool down)
        {
            if (!this.bound) {
                return false;
            }
            this.edges.offer(Boolean.valueOf(down));
            return true;
        }
        

        private void process(GDSceneGlobals globals, AllBinaryLayerManager manager, GameKeyEvent key)
        {
            bool hasHandler = (jcast!(GDRGameInputProcessor)(globals.inputProcessorArray[this.code]) !is null);
            if (!hasHandler && !globals.instructions.pollsPhysicalKey(this.code)) {
                if (this.bound) {
                    this.bound = false;
                    this.edges.clear();
                }
                this.held = false;
                return;
            }
            this.bound = true;
            Boolean edge = jcast!(Boolean)(this.edges.poll());
            if (edge !is null) {
                this.held = edge.booleanValue();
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
}

