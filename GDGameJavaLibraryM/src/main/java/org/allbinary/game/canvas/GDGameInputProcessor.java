/*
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
package org.allbinary.game.canvas;

import java.util.WeakHashMap;
import java.util.concurrent.ConcurrentLinkedQueue;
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

/**
 *
 * @author User
 */
public class GDGameInputProcessor {
    protected final LogUtil logUtil = LogUtil.getInstance();


    private final GameInputStrings gameInputStrings = GameInputStrings.getInstance();

    private static final WeakHashMap<GDSceneGlobals, ConcurrentLinkedQueue<Integer>> LETTER_SCENES = new WeakHashMap<>();
    private static final ConcurrentLinkedQueue<Integer> NO_LETTERS = new ConcurrentLinkedQueue<>();
    private static volatile ConcurrentLinkedQueue<Integer> activeLetters = GDGameInputProcessor.NO_LETTERS;
    private static volatile int boundLetters;

    public static boolean enqueueBoundLetter(final int letter, final boolean down) {
        if (letter < 'A' || letter > 'Z' || (GDGameInputProcessor.boundLetters & (1 << (letter - 'A'))) == 0) {
            return false;
        }
        return GDGameInputProcessor.enqueueLetter(letter, down);
    }

    static void registerLetterInput(final GDSceneGlobals scene) {
        synchronized (GDGameInputProcessor.LETTER_SCENES) {
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(scene)) {
                GDGameInputProcessor.LETTER_SCENES.put(scene, new ConcurrentLinkedQueue<>());
            }
        }
    }

    public static boolean enqueueLetter(final int letter, final boolean down) {
        final ConcurrentLinkedQueue<Integer> events = GDGameInputProcessor.activeLetters;
        if (events == GDGameInputProcessor.NO_LETTERS || letter < 'A' || letter > 'Z') { return false; }
        events.offer(down ? letter : -letter);
        return true;
    }

    private final boolean[] heldLetters = new boolean[26];
    private ConcurrentLinkedQueue<Integer> currentLetters = GDGameInputProcessor.NO_LETTERS;

    private void processLetters(final GDSceneGlobals globals, final AllBinaryLayerManager manager) throws Exception {
        final ConcurrentLinkedQueue<Integer> events;
        final int polled = globals.instructions.polledLetterMask();
        synchronized (GDGameInputProcessor.LETTER_SCENES) {
            if (polled != 0 && !GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                GDGameInputProcessor.registerLetterInput(globals);
            }
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                for (int key = 'a'; key <= 'z' && key < globals.inputProcessorArray.length; key++) {
                    if (globals.inputProcessorArray[key] instanceof GDRGameInputProcessor) {
                        GDGameInputProcessor.registerLetterInput(globals);
                        break;
                    }
                }
            }
            events = GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS);
        }
        if (this.currentLetters != events) {
            for (int i = 0; i < this.heldLetters.length; i++) {
                this.heldLetters[i] = false;
            }
            this.currentLetters = events;
        }
        GDGameInputProcessor.activeLetters = events;
        if (events == GDGameInputProcessor.NO_LETTERS) {
            GDGameInputProcessor.boundLetters = 0;
            return;
        }
        // The polling conditions read GDInstructionState on this thread. Defer
        // the next edge so even a quick tap gets a full pressed frame.
        final Integer edge = events.poll();
        if (edge != null) {
            final int letter = Math.abs(edge);
            globals.instructions.key(letter, edge > 0);
            this.heldLetters[letter - 'A'] = edge > 0;
        }
        // Generated KeyPressed and KeyReleased nodes use lowercase character codes.
        int bindings = polled;
        for (int i = 0; i < this.heldLetters.length; i++) {
            final int code = 'a' + i;
            if (code >= globals.inputProcessorArray.length
                    || !(globals.inputProcessorArray[code] instanceof GDRGameInputProcessor)) { continue; }
            bindings |= 1 << i;
            final boolean released = edge != null && edge == -('A' + i);
            if (!this.heldLetters[i] && !released) { continue; }
            final GameKeyEvent key = GameKeyEvent.createEvent(this, 0, code);
            if (released) {
                globals.inputProcessorArray[code].processReleasedEvent(manager, key);
            } else {
                globals.inputProcessorArray[code].processEvent(manager, key);
            }
        }
        GDGameInputProcessor.boundLetters = bindings;
    }

    // Deliver physical keys to the active scene, one edge per game tick.
    private static final class PhysicalKey {
        private final int code;
        private final ConcurrentLinkedQueue<Boolean> edges = new ConcurrentLinkedQueue<>();
        private volatile boolean bound;
        private boolean held;

        private PhysicalKey(final int code) {
            this.code = code;
        }

        private boolean enqueue(final boolean down) {
            if (!this.bound) { return false; }
            this.edges.offer(down);
            return true;
        }

        private void process(final GDSceneGlobals globals, final AllBinaryLayerManager manager, final GameKeyEvent key) throws Exception {
            final boolean hasHandler = globals.inputProcessorArray[this.code] instanceof GDRGameInputProcessor;
            if (!hasHandler && !globals.instructions.pollsPhysicalKey(this.code)) {
                if (this.bound) {
                    this.bound = false;
                    this.edges.clear();
                }
                this.held = false;
                return;
            }
            this.bound = true;
            // Consume one edge per tick so an immediate down/up still gets a pressed frame.
            final Boolean edge = this.edges.poll();
            if (edge != null) {
                this.held = edge;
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

    private static final PhysicalKey SPACE = new PhysicalKey(32);
    private static final PhysicalKey CONTROL = new PhysicalKey(17);
    private static final PhysicalKey RETURN = new PhysicalKey(Canvas.KEY_NUM0);
    private static final PhysicalKey[] DIGITS = GDGameInputProcessor.createDigitKeys();
    private final GameKeyEvent[] digitEvents = this.createDigitEvents();

    private static PhysicalKey[] createDigitKeys() {
        final PhysicalKey[] keys = new PhysicalKey[10];
        keys[0] = GDGameInputProcessor.RETURN;
        for (int digit = 1; digit < keys.length; digit++) {
            keys[digit] = new PhysicalKey(Canvas.KEY_NUM0 + digit);
        }
        return keys;
    }

    private GameKeyEvent[] createDigitEvents() {
        final GameKeyEvent[] events = new GameKeyEvent[GDGameInputProcessor.DIGITS.length];
        for (int digit = 0; digit < events.length; digit++) {
            events[digit] = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.DIGITS[digit].code);
        }
        return events;
    }

    public static boolean enqueueDigit(final int digit, final boolean down) {
        return GDGameInputProcessor.DIGITS[digit].enqueue(down);
    }
    private final GameKeyEvent physicalSpace = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE.code);
    private final GameKeyEvent physicalControl = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.CONTROL.code);

    public static boolean enqueueControl(final boolean down) {
        return GDGameInputProcessor.CONTROL.enqueue(down);
    }

    public static boolean enqueueSpace(final boolean down) {
        return GDGameInputProcessor.SPACE.enqueue(down);
    }

    public static boolean enqueueReturn(final boolean down) {
        return GDGameInputProcessor.RETURN.enqueue(down);
    }
    
    //protected final boolean isSingleKeyProcessing = 
        //InputFeatureFactory.getInstance().isSingleKeyProcessing();
    
    private final BasicArrayList gameKeyEventList = new BasicArrayListD();
    private final BasicArrayList removalGameKeyEventList = new BasicArrayListD();
    private final BasicArrayList keyEventList = new BasicArrayListD();
    private final BasicArrayList removalKeyEventList = new BasicArrayListD();
    private final PlayerGameInput playerGameInput = new PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0);

    public void process(final AllBinaryLayerManager allbinaryLayerManager, final Animation specialAnimation) throws Exception {

        if(specialAnimation == SpecialAnimation.getInstance()) {
            //logUtil.put("Animation is SpecialAnimation", this, gameInputStrings.PROCESS_INPUT);
            return;
        }
        
//        if(allbinaryLayerManager == null) {
//            logUtil.put("allbinaryLayerManager is null", this, gameInputStrings.PROCESS_INPUT);
//            return;
//        }
//
//        if(specialAnimation == null) {
//            logUtil.put("specialAnimation is null", this, gameInputStrings.PROCESS_INPUT);
//            return;
//        }
        
        final GDSceneGlobals globals = ((GDSpecialAnimation) specialAnimation).getGlobals();

//        if(globals == null) {
//            logUtil.put("globals is null", this, gameInputStrings.PROCESS_INPUT);
//            return;
//        }
        
        this.processLetters(globals, allbinaryLayerManager);
        GDGameInputProcessor.SPACE.process(globals, allbinaryLayerManager, this.physicalSpace);
        GDGameInputProcessor.CONTROL.process(globals, allbinaryLayerManager, this.physicalControl);
        for (int digit = 0; digit < GDGameInputProcessor.DIGITS.length; digit++) {
            GDGameInputProcessor.DIGITS[digit].process(globals, allbinaryLayerManager, this.digitEvents[digit]);
        }

        GameKeyEvent gameKeyEvent;
        
        final int size = this.gameKeyEventList.size();
        //logUtil.put("size: " + size, this, gameInputStrings.PROCESS_INPUT);
        for(int index = 0; index < size; index++) {
            gameKeyEvent = (GameKeyEvent) this.gameKeyEventList.get(index);
            //logUtil.put("press key: " + gameKeyEvent.getKey(), this, gameInputStrings.PROCESS_INPUT);
            globals.instructions.key(gameKeyEvent.getKey(), true);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent);
        }

        final int size2 = this.removalGameKeyEventList.size();
        //logUtil.put("size: " + size, this, gameInputStrings.PROCESS_INPUT);
        for(int index = 0; index < size2; index++) {
            gameKeyEvent = (GameKeyEvent) this.removalGameKeyEventList.get(index);
            //logUtil.put("release key: " + gameKeyEvent.getKey(), this, gameInputStrings.PROCESS_INPUT);
            globals.instructions.key(gameKeyEvent.getKey(), false);
            globals.inputProcessorArray[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
        }

        Integer keyAsInteger;
        final int size3 = this.keyEventList.size();
        
        if(size3 > 0) {
            keyAsInteger = (Integer) this.keyEventList.get(0);
            globals.anyKeyProcessorArray[0].process(allbinaryLayerManager, keyAsInteger);
        }

        //logUtil.put("size: " + size, this, gameInputStrings.PROCESS_INPUT);
        for(int index = 0; index < size3; index++) {
            keyAsInteger = (Integer) this.keyEventList.get(index);
            //logUtil.put("press key: " + gameKeyEvent.getKey(), this, gameInputStrings.PROCESS_INPUT);
            globals.unmappedInputProcessorArray[keyAsInteger.intValue()].process(allbinaryLayerManager, keyAsInteger);
        }

        final int size4 = this.removalKeyEventList.size();
        //logUtil.put("size: " + size, this, gameInputStrings.PROCESS_INPUT);
        for(int index = 0; index < size4; index++) {
            keyAsInteger = (Integer) this.removalKeyEventList.get(index);
            //logUtil.put("release key: " + gameKeyEvent.getKey(), this, gameInputStrings.PROCESS_INPUT);
            globals.unmappedInputProcessorArray[keyAsInteger.intValue()].processReleased(allbinaryLayerManager, keyAsInteger);
        }
        
        this.processInput(allbinaryLayerManager);
    }
    
    public void processInput(AllBinaryLayerManager allbinaryLayerManager)
            throws Exception
    {
        try
        {
            this.playerGameInput.update();
            //this.playerGameInput.clear();
            //final int size = gameKeyEventList.size();
            //logUtil.put("size: " + size, this, gameInputStrings.PROCESS_INPUT);

//            if (isSingleKeyProcessing)
//            {
//                this.playerGameInput.clear();
//            }
//            else
//            {
//                this.playerGameInput.update();
//            }

        }
        catch (Exception e)
        {
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT);
        }
    }

    /**
     * @return the playerGameInput
     */
    public PlayerGameInput getPlayerGameInput() {
        return this.playerGameInput;
    }

    public BasicArrayList getGameKeyEventList()
    {
        return this.gameKeyEventList;
    }
    
}
