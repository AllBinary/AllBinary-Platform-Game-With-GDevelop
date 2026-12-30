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

::GDGameInputProcessor <- class(::JObject) {
    static jclassname = "GDGameInputProcessor";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameInputProcessor"];
    logUtil = null;
    gameInputStrings = null;
    heldLetters = null;
    currentLetters = null;
    digitEvents = null;
    physicalSpace = null;
    physicalControl = null;
    gameKeyEventList = null;
    removalGameKeyEventList = null;
    keyEventList = null;
    removalKeyEventList = null;
    playerGameInput = null;

    function initFields_GDGameInputProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.gameInputStrings = ::GameInputStrings.getInstance_0();
        this.heldLetters = ::jnewarray(26, false);
        this.currentLetters = ::GDGameInputProcessor.staticGet_NO_LETTERS();
        this.digitEvents = this.createDigitEvents_0();
        this.physicalSpace = ::GameKeyEvent.createEvent_3(this, 0, ::GDGameInputProcessor.staticGet_SPACE().code);
        this.physicalControl = ::GameKeyEvent.createEvent_3(this, 0, ::GDGameInputProcessor.staticGet_CONTROL().code);
        this.gameKeyEventList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.removalGameKeyEventList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.keyEventList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.removalKeyEventList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.playerGameInput = ::PlayerInput().jinit_PlayerInput_5(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0);
    }

    function jinit_GDGameInputProcessor_0() {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameInputProcessor();
        return this;
    }
    function staticGet_LETTER_SCENES() {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) {
            ::jclinit(::GDGameInputProcessor);
            if (!("GDGameInputProcessor.LETTER_SCENES" in ::jstatic)) {
                ::jstatic["GDGameInputProcessor.LETTER_SCENES"] <- null;
                ::jstatic["GDGameInputProcessor.LETTER_SCENES"] <- ::WeakHashMap().jinit_WeakHashMap_0();
            }
        }
        return ::jstatic["GDGameInputProcessor.LETTER_SCENES"];
    }
    function staticSet_LETTER_SCENES(value) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        ::jstatic["GDGameInputProcessor.LETTER_SCENES"] <- value;
        return value;
    };
    function staticGet_NO_LETTERS() {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) {
            ::jclinit(::GDGameInputProcessor);
            if (!("GDGameInputProcessor.NO_LETTERS" in ::jstatic)) {
                ::jstatic["GDGameInputProcessor.NO_LETTERS"] <- null;
                ::jstatic["GDGameInputProcessor.NO_LETTERS"] <- ::ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue_0();
            }
        }
        return ::jstatic["GDGameInputProcessor.NO_LETTERS"];
    }
    function staticSet_NO_LETTERS(value) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        ::jstatic["GDGameInputProcessor.NO_LETTERS"] <- value;
        return value;
    };
    function staticGet_activeLetters() {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) {
            ::jclinit(::GDGameInputProcessor);
            if (!("GDGameInputProcessor.activeLetters" in ::jstatic)) {
                ::jstatic["GDGameInputProcessor.activeLetters"] <- null;
                ::jstatic["GDGameInputProcessor.activeLetters"] <- ::GDGameInputProcessor.staticGet_NO_LETTERS();
            }
        }
        return ::jstatic["GDGameInputProcessor.activeLetters"];
    }
    function staticSet_activeLetters(value) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        ::jstatic["GDGameInputProcessor.activeLetters"] <- value;
        return value;
    };
    function staticGet_boundLetters() {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) {
            ::jclinit(::GDGameInputProcessor);
            if (!("GDGameInputProcessor.boundLetters" in ::jstatic)) {
                ::jstatic["GDGameInputProcessor.boundLetters"] <- 0;
                ::jstatic["GDGameInputProcessor.boundLetters"] <- 0;
            }
        }
        return ::jstatic["GDGameInputProcessor.boundLetters"];
    }
    function staticSet_boundLetters(value) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        ::jstatic["GDGameInputProcessor.boundLetters"] <- value;
        return value;
    };
    function staticGet_SPACE() {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) {
            ::jclinit(::GDGameInputProcessor);
            if (!("GDGameInputProcessor.SPACE" in ::jstatic)) {
                ::jstatic["GDGameInputProcessor.SPACE"] <- null;
                ::jstatic["GDGameInputProcessor.SPACE"] <- ::GDGameInputProcessor_PhysicalKey().jinit_GDGameInputProcessor_PhysicalKey_1(32);
            }
        }
        return ::jstatic["GDGameInputProcessor.SPACE"];
    }
    function staticSet_SPACE(value) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        ::jstatic["GDGameInputProcessor.SPACE"] <- value;
        return value;
    };
    function staticGet_CONTROL() {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) {
            ::jclinit(::GDGameInputProcessor);
            if (!("GDGameInputProcessor.CONTROL" in ::jstatic)) {
                ::jstatic["GDGameInputProcessor.CONTROL"] <- null;
                ::jstatic["GDGameInputProcessor.CONTROL"] <- ::GDGameInputProcessor_PhysicalKey().jinit_GDGameInputProcessor_PhysicalKey_1(17);
            }
        }
        return ::jstatic["GDGameInputProcessor.CONTROL"];
    }
    function staticSet_CONTROL(value) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        ::jstatic["GDGameInputProcessor.CONTROL"] <- value;
        return value;
    };
    function staticGet_RETURN() {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) {
            ::jclinit(::GDGameInputProcessor);
            if (!("GDGameInputProcessor.RETURN" in ::jstatic)) {
                ::jstatic["GDGameInputProcessor.RETURN"] <- null;
                ::jstatic["GDGameInputProcessor.RETURN"] <- ::GDGameInputProcessor_PhysicalKey().jinit_GDGameInputProcessor_PhysicalKey_1(::Canvas.staticGet_KEY_NUM0());
            }
        }
        return ::jstatic["GDGameInputProcessor.RETURN"];
    }
    function staticSet_RETURN(value) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        ::jstatic["GDGameInputProcessor.RETURN"] <- value;
        return value;
    };
    function staticGet_DIGITS() {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) {
            ::jclinit(::GDGameInputProcessor);
            if (!("GDGameInputProcessor.DIGITS" in ::jstatic)) {
                ::jstatic["GDGameInputProcessor.DIGITS"] <- null;
                ::jstatic["GDGameInputProcessor.DIGITS"] <- ::GDGameInputProcessor.createDigitKeys_0();
            }
        }
        return ::jstatic["GDGameInputProcessor.DIGITS"];
    }
    function staticSet_DIGITS(value) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        ::jstatic["GDGameInputProcessor.DIGITS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameInputProcessor, ["LETTER_SCENES", "NO_LETTERS", "activeLetters", "boundLetters", "SPACE", "CONTROL", "RETURN", "DIGITS"]);
    }
    

    function enqueueBoundLetter_2(letter, down) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        if ((((letter < 'A') || (letter > 'Z')) || (((::GDGameInputProcessor.staticGet_boundLetters() & (::jint(1 << ((::jint(letter - 'A')) & 31))))) == 0))) {
            return false;
        }
        return ::GDGameInputProcessor.enqueueLetter_2(letter, down);
    }
    

    function registerLetterInput_1(scene) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        {
            if (!::GDGameInputProcessor.staticGet_LETTER_SCENES().containsKey_1(scene)) {
                ::GDGameInputProcessor.staticGet_LETTER_SCENES().put_2(scene, ::ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue_0());
            }
        }
    }
    

    function enqueueLetter_2(letter, down) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        local events = ::GDGameInputProcessor.staticGet_activeLetters();
        if ((((events == ::GDGameInputProcessor.staticGet_NO_LETTERS()) || (letter < 'A')) || (letter > 'Z'))) {
            return false;
        }
        events.offer_1((down ? letter : ::jint(-letter)));
        return true;
    }
    

    function processLetters_2(globals, manager) {
        local events = null;
        local polled = globals.instructions.polledLetterMask_0();
        {
            if (((polled != 0) && !::GDGameInputProcessor.staticGet_LETTER_SCENES().containsKey_1(globals))) {
                ::GDGameInputProcessor.registerLetterInput_1(globals);
            }
            if (!::GDGameInputProcessor.staticGet_LETTER_SCENES().containsKey_1(globals)) {
                for (local key = ::jint('a'); ((key <= 'z') && (key < globals.inputProcessorArray.len())); key += (key != 2147483647 ? 1 : -4294967295)) {
                    if (::jinstanceof(globals.inputProcessorArray[key], "GDRGameInputProcessor")) {
                        ::GDGameInputProcessor.registerLetterInput_1(globals);
                        break;
                    }
                }
            }
            events = ::GDGameInputProcessor.staticGet_LETTER_SCENES().getOrDefault_2(globals, ::GDGameInputProcessor.staticGet_NO_LETTERS());
        }
        if ((this.currentLetters != events)) {
            for (local i = 0; (i < this.heldLetters.len()); i++) {
                this.heldLetters[i] = false;
            }
            this.currentLetters = events;
        }
        ::GDGameInputProcessor.staticSet_activeLetters(events);
        if ((events == ::GDGameInputProcessor.staticGet_NO_LETTERS())) {
            ::GDGameInputProcessor.staticSet_boundLetters(0);
            return;
        }
        local edge = events.poll_0();
        if ((edge != null)) {
            local letter = ::Math.abs_1(edge);
            globals.instructions.key_2(letter, (edge > 0));
            this.heldLetters[::jint(letter - 'A')] = (edge > 0);
        }
        local bindings = polled;
        for (local i = 0; (i < this.heldLetters.len()); i++) {
            local code = ::jint('a' + i);
            if (((code >= globals.inputProcessorArray.len()) || !(::jinstanceof(globals.inputProcessorArray[code], "GDRGameInputProcessor")))) {
                continue;
            }
            bindings = (bindings | ::jint(1 << (i & 31)));
            local released = ((edge != null) && (edge == ::jint(-(::jint('A' + i)))));
            if ((!this.heldLetters[i] && !released)) {
                continue;
            }
            local key = ::GameKeyEvent.createEvent_3(this, 0, code);
            if (released) {
                globals.inputProcessorArray[code].processReleasedEvent_2(manager, key);
            } else {
                globals.inputProcessorArray[code].processEvent_2(manager, key);
            }
        }
        ::GDGameInputProcessor.staticSet_boundLetters(bindings);
    }
    

    function createDigitKeys_0() {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        local keys = ::jnewarray(10, null);
        keys[0] = ::GDGameInputProcessor.staticGet_RETURN();
        for (local digit = 1; (digit < keys.len()); digit++) {
            keys[digit] = ::GDGameInputProcessor_PhysicalKey().jinit_GDGameInputProcessor_PhysicalKey_1(::jint(::Canvas.staticGet_KEY_NUM0() + digit));
        }
        return keys;
    }
    

    function createDigitEvents_0() {
        local events = ::jnewarray(::GDGameInputProcessor.staticGet_DIGITS().len(), null);
        for (local digit = 0; (digit < events.len()); digit++) {
            events[digit] = ::GameKeyEvent.createEvent_3(this, 0, ::GDGameInputProcessor.staticGet_DIGITS()[digit].code);
        }
        return events;
    }
    

    function enqueueDigit_2(digit, down) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        return ::GDGameInputProcessor.staticGet_DIGITS()[digit].enqueue_1(down);
    }
    

    function enqueueControl_1(down) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        return ::GDGameInputProcessor.staticGet_CONTROL().enqueue_1(down);
    }
    

    function enqueueSpace_1(down) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        return ::GDGameInputProcessor.staticGet_SPACE().enqueue_1(down);
    }
    

    function enqueueReturn_1(down) {
        if (::GDGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GDGameInputProcessor);
        return ::GDGameInputProcessor.staticGet_RETURN().enqueue_1(down);
    }
    

    function process_2(allbinaryLayerManager, specialAnimation) {
        if ((specialAnimation == ::SpecialAnimation.getInstance_0())) {
            return;
        }
        local globals = (specialAnimation).getGlobals_0();
        this.processLetters_2(globals, allbinaryLayerManager);
        ::GDGameInputProcessor.staticGet_SPACE().process_3(globals, allbinaryLayerManager, this.physicalSpace);
        ::GDGameInputProcessor.staticGet_CONTROL().process_3(globals, allbinaryLayerManager, this.physicalControl);
        for (local digit = 0; (digit < ::GDGameInputProcessor.staticGet_DIGITS().len()); digit++) {
            ::GDGameInputProcessor.staticGet_DIGITS()[digit].process_3(globals, allbinaryLayerManager, this.digitEvents[digit]);
        }
        local gameKeyEvent = null;
        local size = this.gameKeyEventList.size_0();
        for (local index = 0; (index < size); index++) {
            gameKeyEvent = this.gameKeyEventList.get_1(index);
            globals.instructions.key_2(gameKeyEvent.getKey_0(), true);
            globals.inputProcessorArray[gameKeyEvent.getKey_0()].processEvent_2(allbinaryLayerManager, gameKeyEvent);
        }
        local size2 = this.removalGameKeyEventList.size_0();
        for (local index = 0; (index < size2); index++) {
            gameKeyEvent = this.removalGameKeyEventList.get_1(index);
            globals.instructions.key_2(gameKeyEvent.getKey_0(), false);
            globals.inputProcessorArray[gameKeyEvent.getKey_0()].processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent);
        }
        local keyAsInteger = null;
        local size3 = this.keyEventList.size_0();
        if ((size3 > 0)) {
            keyAsInteger = this.keyEventList.get_1(0);
            globals.anyKeyProcessorArray[0].process_2(allbinaryLayerManager, keyAsInteger);
        }
        for (local index = 0; (index < size3); index++) {
            keyAsInteger = this.keyEventList.get_1(index);
            globals.unmappedInputProcessorArray[::jcall(keyAsInteger, "intValue_0")].process_2(allbinaryLayerManager, keyAsInteger);
        }
        local size4 = this.removalKeyEventList.size_0();
        for (local index = 0; (index < size4); index++) {
            keyAsInteger = this.removalKeyEventList.get_1(index);
            globals.unmappedInputProcessorArray[::jcall(keyAsInteger, "intValue_0")].processReleased_2(allbinaryLayerManager, keyAsInteger);
        }
        this.processInput_1(allbinaryLayerManager);
    }
    

    function processInput_1(allbinaryLayerManager) {
        try {
            this.playerGameInput.update_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getPlayerGameInput_0() {
        return this.playerGameInput;
    }
    

    function getGameKeyEventList_0() {
        return this.gameKeyEventList;
    }
}

// Deliver physical keys to the active scene, one edge per game tick.
::GDGameInputProcessor_PhysicalKey <- class(::JObject) {
    static jclassname = "GDGameInputProcessor_PhysicalKey";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    code = 0;
    edges = null;
    bound = false;
    held = false;

    function initFields_GDGameInputProcessor_PhysicalKey() {
            ;
            this.edges = ::ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue_0();
            ;
            ;
    }
        

        function jinit_GDGameInputProcessor_PhysicalKey_1(code) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDGameInputProcessor_PhysicalKey();
            this.code = code;
            return this;
        }
        

        function enqueue_1(down) {
            if (!this.bound) {
                return false;
            }
            this.edges.offer_1(down);
            return true;
        }
        

        function process_3(globals, manager, key) {
            local hasHandler = ::jinstanceof(globals.inputProcessorArray[this.code], "GDRGameInputProcessor");
            if ((!hasHandler && !globals.instructions.pollsPhysicalKey_1(this.code))) {
                if (this.bound) {
                    this.bound = false;
                    this.edges.clear_0();
                }
                this.held = false;
                return;
            }
            this.bound = true;
            local edge = this.edges.poll_0();
            if ((edge != null)) {
                this.held = ::junbox(edge);
                globals.instructions.key_2(this.code, this.held);
                if ((!this.held && hasHandler)) {
                    globals.inputProcessorArray[this.code].processReleasedEvent_2(manager, key);
                }
            }
            if ((this.held && hasHandler)) {
                globals.inputProcessorArray[this.code].processEvent_2(manager, key);
            }
        }
}


