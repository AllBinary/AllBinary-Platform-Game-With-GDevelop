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

class GDGameInputProcessor : JObjectBase
{
    LogUtil@ logUtil;
    GameInputStrings@ gameInputStrings_GDGameInputProcessor;
    bool[]@ heldLetters_GDGameInputProcessor;
    ConcurrentLinkedQueue@ currentLetters_GDGameInputProcessor;
    GameKeyEvent@[]@ digitEvents_GDGameInputProcessor;
    GameKeyEvent@ physicalSpace_GDGameInputProcessor;
    GameKeyEvent@ physicalControl_GDGameInputProcessor;
    BasicArrayList@ gameKeyEventList_GDGameInputProcessor;
    BasicArrayList@ removalGameKeyEventList_GDGameInputProcessor;
    BasicArrayList@ keyEventList_GDGameInputProcessor;
    BasicArrayList@ removalKeyEventList_GDGameInputProcessor;
    PlayerGameInput@ playerGameInput_GDGameInputProcessor;

    // Java field initializers run after the super constructor
    void jfields_GDGameInputProcessor()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.gameInputStrings_GDGameInputProcessor = GameInputStrings::getInstance();
    @this.heldLetters_GDGameInputProcessor = array<bool>(26);
    @this.currentLetters_GDGameInputProcessor = GDGameInputProcessor::NO_LETTERS;
    @this.digitEvents_GDGameInputProcessor = this.createDigitEvents();
    @this.physicalSpace_GDGameInputProcessor = GameKeyEvent::createEvent(this, 0, GDGameInputProcessor::SPACE.code_PhysicalKey);
    @this.physicalControl_GDGameInputProcessor = GameKeyEvent::createEvent(this, 0, GDGameInputProcessor::CONTROL.code_PhysicalKey);
    @this.gameKeyEventList_GDGameInputProcessor = BasicArrayListD().jinit_BasicArrayListD();
    @this.removalGameKeyEventList_GDGameInputProcessor = BasicArrayListD().jinit_BasicArrayListD();
    @this.keyEventList_GDGameInputProcessor = BasicArrayListD().jinit_BasicArrayListD();
    @this.removalKeyEventList_GDGameInputProcessor = BasicArrayListD().jinit_BasicArrayListD();
    @this.playerGameInput_GDGameInputProcessor = PlayerInput().jinit_PlayerInput(this.keyEventList_GDGameInputProcessor, this.removalKeyEventList_GDGameInputProcessor, this.gameKeyEventList_GDGameInputProcessor, this.removalGameKeyEventList_GDGameInputProcessor, 0);
    }

    GDGameInputProcessor@ jinit_GDGameInputProcessor()
    {
        this.jfields_GDGameInputProcessor();
        return this;
    }
    

    void processLetters(GDSceneGlobals@ globals, AllBinaryLayerManager@ manager)
    {
        ConcurrentLinkedQueue@ events;
        int polled = globals.instructions.polledLetterMask();
        {
            if (polled != 0 && !GDGameInputProcessor::LETTER_SCENES.containsKey(globals)) {
                GDGameInputProcessor::registerLetterInput(globals);
            }
            if (!GDGameInputProcessor::LETTER_SCENES.containsKey(globals)) {
                for (int key = int(uint16('a')); key <= uint16('z') && key < int(globals.inputProcessorArray.length()); key++) {
                    if ((cast<GDRGameInputProcessor>(globals.inputProcessorArray[key]) !is null)) {
                        GDGameInputProcessor::registerLetterInput(globals);
                        break;
                    }
                }
            }
            @events = cast<ConcurrentLinkedQueue>(GDGameInputProcessor::LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor::NO_LETTERS));
        }
        if (this.currentLetters_GDGameInputProcessor !is events) {
            for (int i = 0; i < int(this.heldLetters_GDGameInputProcessor.length()); i++) {
                this.heldLetters_GDGameInputProcessor[i] = false;
            }
            @this.currentLetters_GDGameInputProcessor = events;
        }
        @GDGameInputProcessor::activeLetters = events;
        if (events is GDGameInputProcessor::NO_LETTERS) {
            GDGameInputProcessor::boundLetters = 0;
            return;
        }
        JInteger@ edge = cast<JInteger>(events.poll());
        if (edge !is null) {
            int letter = Math::abs(edge.intValue());
            globals.instructions.key(letter, edge.intValue() > 0);
            this.heldLetters_GDGameInputProcessor[letter - int(uint16('A'))] = edge.intValue() > 0;
        }
        int bindings = polled;
        for (int i = 0; i < int(this.heldLetters_GDGameInputProcessor.length()); i++) {
            int code = int(uint16('a')) + i;
            if (code >= int(globals.inputProcessorArray.length()) || !((cast<GDRGameInputProcessor>(globals.inputProcessorArray[code]) !is null))) {
                continue;
            }
            bindings |= 1 << i;
            bool released = edge !is null && edge.intValue() == -(int(uint16('A')) + i);
            if (!this.heldLetters_GDGameInputProcessor[i] && !released) {
                continue;
            }
            GameKeyEvent@ key = GameKeyEvent::createEvent(this, 0, code);
            if (released) {
                globals.inputProcessorArray[code].processReleasedEvent(manager, key);
            } else {
                globals.inputProcessorArray[code].processEvent(manager, key);
            }
        }
        GDGameInputProcessor::boundLetters = bindings;
    }
    

    GameKeyEvent@[]@ createDigitEvents()
    {
        GameKeyEvent@[]@ events = array<GameKeyEvent@>(int(GDGameInputProcessor::DIGITS.length()));
        for (int digit = 0; digit < int(events.length()); digit++) {
            @events[digit] = GameKeyEvent::createEvent(this, 0, GDGameInputProcessor::DIGITS[digit].code_PhysicalKey);
        }
        return events;
    }
    

    void process(AllBinaryLayerManager@ allbinaryLayerManager, Animation@ specialAnimation)
    {
        if (specialAnimation is SpecialAnimation::getInstance()) {
            return;
        }
        GDSceneGlobals@ globals = (cast<GDSpecialAnimation>(specialAnimation)).getGlobals();
        this.processLetters(globals, allbinaryLayerManager);
        GDGameInputProcessor::SPACE.process(globals, allbinaryLayerManager, this.physicalSpace_GDGameInputProcessor);
        GDGameInputProcessor::CONTROL.process(globals, allbinaryLayerManager, this.physicalControl_GDGameInputProcessor);
        for (int digit = 0; digit < int(GDGameInputProcessor::DIGITS.length()); digit++) {
            GDGameInputProcessor::DIGITS[digit].process(globals, allbinaryLayerManager, this.digitEvents_GDGameInputProcessor[digit]);
        }
        GameKeyEvent@ gameKeyEvent;
        int size = this.gameKeyEventList_GDGameInputProcessor.size();
        for (int index = 0; index < size; index++) {
            @gameKeyEvent = cast<GameKeyEvent>(this.gameKeyEventList_GDGameInputProcessor.get(index));
            globals.instructions.key(gameKeyEvent.getKey(), true);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent);
        }
        int size2 = this.removalGameKeyEventList_GDGameInputProcessor.size();
        for (int index = 0; index < size2; index++) {
            @gameKeyEvent = cast<GameKeyEvent>(this.removalGameKeyEventList_GDGameInputProcessor.get(index));
            globals.instructions.key(gameKeyEvent.getKey(), false);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
        }
        JInteger@ keyAsInteger;
        int size3 = this.keyEventList_GDGameInputProcessor.size();
        if (size3 > 0) {
            @keyAsInteger = cast<JInteger>(this.keyEventList_GDGameInputProcessor.get(0));
            globals.anyKeyProcessorArray[0].process(allbinaryLayerManager, keyAsInteger);
        }
        for (int index = 0; index < size3; index++) {
            @keyAsInteger = cast<JInteger>(this.keyEventList_GDGameInputProcessor.get(index));
            globals.unmappedInputProcessorArray[keyAsInteger.intValue()].process(allbinaryLayerManager, keyAsInteger);
        }
        int size4 = this.removalKeyEventList_GDGameInputProcessor.size();
        for (int index = 0; index < size4; index++) {
            @keyAsInteger = cast<JInteger>(this.removalKeyEventList_GDGameInputProcessor.get(index));
            globals.unmappedInputProcessorArray[keyAsInteger.intValue()].processReleased(allbinaryLayerManager, keyAsInteger);
        }
        this.processInput(allbinaryLayerManager);
    }
    

    void processInput(AllBinaryLayerManager@ allbinaryLayerManager)
    {
        try {
            this.playerGameInput_GDGameInputProcessor.update();
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, this.gameInputStrings_GDGameInputProcessor.PROCESS_INPUT);
            }
            else { jthrow(jex0); }
        }
    }
    

    PlayerGameInput@ getPlayerGameInput()
    {
        return this.playerGameInput_GDGameInputProcessor;
    }
    

    BasicArrayList@ getGameKeyEventList()
    {
        return this.gameKeyEventList_GDGameInputProcessor;
    }
}

namespace GDGameInputProcessor
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_LETTER_SCENES = WeakHashMap().jinit_WeakHashMap();
        @jcell_NO_LETTERS = ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue();
        @jcell_activeLetters = GDGameInputProcessor::NO_LETTERS;
        
        @jcell_SPACE = GDGameInputProcessor_PhysicalKey().jinit_GDGameInputProcessor_PhysicalKey(32);
        @jcell_CONTROL = GDGameInputProcessor_PhysicalKey().jinit_GDGameInputProcessor_PhysicalKey(17);
        @jcell_RETURN = GDGameInputProcessor_PhysicalKey().jinit_GDGameInputProcessor_PhysicalKey(Canvas::KEY_NUM0);
        @jcell_DIGITS = GDGameInputProcessor::createDigitKeys();
    }

    WeakHashMap@ jcell_LETTER_SCENES;
    WeakHashMap@ get_LETTER_SCENES() property { jclinit(); return jcell_LETTER_SCENES; }
    void set_LETTER_SCENES(WeakHashMap@ value) property { jclinit(); @jcell_LETTER_SCENES = value; }

    ConcurrentLinkedQueue@ jcell_NO_LETTERS;
    ConcurrentLinkedQueue@ get_NO_LETTERS() property { jclinit(); return jcell_NO_LETTERS; }
    void set_NO_LETTERS(ConcurrentLinkedQueue@ value) property { jclinit(); @jcell_NO_LETTERS = value; }

    ConcurrentLinkedQueue@ jcell_activeLetters;
    ConcurrentLinkedQueue@ get_activeLetters() property { jclinit(); return jcell_activeLetters; }
    void set_activeLetters(ConcurrentLinkedQueue@ value) property { jclinit(); @jcell_activeLetters = value; }

    int jcell_boundLetters;
    int get_boundLetters() property { jclinit(); return jcell_boundLetters; }
    void set_boundLetters(int value) property { jclinit(); jcell_boundLetters = value; }
    int jpostAdd_boundLetters(int delta) { jclinit(); int old = jcell_boundLetters; jcell_boundLetters = int(old + delta); return old; }

    GDGameInputProcessor_PhysicalKey@ jcell_SPACE;
    GDGameInputProcessor_PhysicalKey@ get_SPACE() property { jclinit(); return jcell_SPACE; }
    void set_SPACE(GDGameInputProcessor_PhysicalKey@ value) property { jclinit(); @jcell_SPACE = value; }

    GDGameInputProcessor_PhysicalKey@ jcell_CONTROL;
    GDGameInputProcessor_PhysicalKey@ get_CONTROL() property { jclinit(); return jcell_CONTROL; }
    void set_CONTROL(GDGameInputProcessor_PhysicalKey@ value) property { jclinit(); @jcell_CONTROL = value; }

    GDGameInputProcessor_PhysicalKey@ jcell_RETURN;
    GDGameInputProcessor_PhysicalKey@ get_RETURN() property { jclinit(); return jcell_RETURN; }
    void set_RETURN(GDGameInputProcessor_PhysicalKey@ value) property { jclinit(); @jcell_RETURN = value; }

    GDGameInputProcessor_PhysicalKey@[]@ jcell_DIGITS;
    GDGameInputProcessor_PhysicalKey@[]@ get_DIGITS() property { jclinit(); return jcell_DIGITS; }
    void set_DIGITS(GDGameInputProcessor_PhysicalKey@[]@ value) property { jclinit(); @jcell_DIGITS = value; }
    

    bool enqueueBoundLetter(int letter, bool down)
    {
        if (letter < uint16('A') || letter > uint16('Z') || (GDGameInputProcessor::boundLetters & (1 << (letter - int(uint16('A'))))) == 0) {
            return false;
        }
        return GDGameInputProcessor::enqueueLetter(letter, down);
    }
    

    void registerLetterInput(GDSceneGlobals@ scene)
    {
        {
            if (!GDGameInputProcessor::LETTER_SCENES.containsKey(scene)) {
                GDGameInputProcessor::LETTER_SCENES.put(scene, ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue());
            }
        }
    }
    

    bool enqueueLetter(int letter, bool down)
    {
        ConcurrentLinkedQueue@ events = GDGameInputProcessor::activeLetters;
        if (events is GDGameInputProcessor::NO_LETTERS || letter < uint16('A') || letter > uint16('Z')) {
            return false;
        }
        events.offer(Integer::valueOf((down ? letter : -letter)));
        return true;
    }
    

    GDGameInputProcessor_PhysicalKey@[]@ createDigitKeys()
    {
        GDGameInputProcessor_PhysicalKey@[]@ keys = array<GDGameInputProcessor_PhysicalKey@>(10);
        @keys[0] = GDGameInputProcessor::RETURN;
        for (int digit = 1; digit < int(keys.length()); digit++) {
            @keys[digit] = GDGameInputProcessor_PhysicalKey().jinit_GDGameInputProcessor_PhysicalKey(Canvas::KEY_NUM0 + digit);
        }
        return keys;
    }
    

    bool enqueueDigit(int digit, bool down)
    {
        return GDGameInputProcessor::DIGITS[digit].enqueue(down);
    }
    

    bool enqueueControl(bool down)
    {
        return GDGameInputProcessor::CONTROL.enqueue(down);
    }
    

    bool enqueueSpace(bool down)
    {
        return GDGameInputProcessor::SPACE.enqueue(down);
    }
    

    bool enqueueReturn(bool down)
    {
        return GDGameInputProcessor::RETURN.enqueue(down);
    }
}

// Deliver physical keys to the active scene, one edge per game tick.
class GDGameInputProcessor_PhysicalKey : JObjectBase
{
    int code_PhysicalKey;
    ConcurrentLinkedQueue@ edges_PhysicalKey;
    bool bound_PhysicalKey;
    bool held_PhysicalKey;

    // Java field initializers run after the super constructor
    void jfields_GDGameInputProcessor_PhysicalKey()
    {
        
        @this.edges_PhysicalKey = ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue();
        
        
    }
        

        GDGameInputProcessor_PhysicalKey@ jinit_GDGameInputProcessor_PhysicalKey(int code)
        {
            this.jfields_GDGameInputProcessor_PhysicalKey();
            this.code_PhysicalKey = code;
            return this;
        }
        

        bool enqueue(bool down)
        {
            if (!this.bound_PhysicalKey) {
                return false;
            }
            this.edges_PhysicalKey.offer(Boolean::valueOf(down));
            return true;
        }
        

        void process(GDSceneGlobals@ globals, AllBinaryLayerManager@ manager, GameKeyEvent@ key)
        {
            bool hasHandler = (cast<GDRGameInputProcessor>(globals.inputProcessorArray[this.code_PhysicalKey]) !is null);
            if (!hasHandler && !globals.instructions.pollsPhysicalKey(this.code_PhysicalKey)) {
                if (this.bound_PhysicalKey) {
                    this.bound_PhysicalKey = false;
                    this.edges_PhysicalKey.clear();
                }
                this.held_PhysicalKey = false;
                return;
            }
            this.bound_PhysicalKey = true;
            JBoolean@ edge = cast<JBoolean>(this.edges_PhysicalKey.poll());
            if (edge !is null) {
                this.held_PhysicalKey = edge.booleanValue();
                globals.instructions.key(this.code_PhysicalKey, this.held_PhysicalKey);
                if (!this.held_PhysicalKey && hasHandler) {
                    globals.inputProcessorArray[this.code_PhysicalKey].processReleasedEvent(manager, key);
                }
            }
            if (this.held_PhysicalKey && hasHandler) {
                globals.inputProcessorArray[this.code_PhysicalKey].processEvent(manager, key);
            }
        }
}

