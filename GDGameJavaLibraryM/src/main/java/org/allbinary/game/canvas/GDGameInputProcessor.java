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
        synchronized (GDGameInputProcessor.LETTER_SCENES) {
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
        if (events == GDGameInputProcessor.NO_LETTERS) { return; }
        // The polling conditions read GDInstructionState on this thread. Defer
        // the next edge so even a quick tap gets a full pressed frame.
        final Integer edge = events.poll();
        if (edge != null) {
            final int letter = Math.abs(edge);
            globals.instructions.key(letter, edge > 0);
            this.heldLetters[letter - 'A'] = edge > 0;
        }
        // Generated KeyPressed and KeyReleased nodes use lowercase character codes.
        for (int i = 0; i < this.heldLetters.length; i++) {
            final boolean released = edge != null && edge == -('A' + i);
            if (!this.heldLetters[i] && !released) { continue; }
            final int code = 'a' + i;
            if (code >= globals.inputProcessorArray.length
                    || !(globals.inputProcessorArray[code] instanceof GDRGameInputProcessor)) { continue; }
            final GameKeyEvent key = GameKeyEvent.createEvent(this, 0, code);
            if (released) {
                globals.inputProcessorArray[code].processReleasedEvent(manager, key);
            } else {
                globals.inputProcessorArray[code].processEvent(manager, key);
            }
        }
    }

    private static final int SPACE = 32;
    private static final ConcurrentLinkedQueue<Boolean> SPACE_EVENTS = new ConcurrentLinkedQueue<>();
    private static volatile boolean spaceBound;
    private final GameKeyEvent physicalSpace = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE);
    private boolean spaceHeld;

    // Android dispatches physical keys on the UI thread. The active scene and its
    // generated actions are owned by the game thread.
    public static boolean enqueueSpace(final boolean down) {
        if (!GDGameInputProcessor.spaceBound) { return false; }
        GDGameInputProcessor.SPACE_EVENTS.offer(down);
        return true;
    }

    private void processSpace(final GDSceneGlobals globals, final AllBinaryLayerManager manager) throws Exception {
        if (!(globals.inputProcessorArray[GDGameInputProcessor.SPACE] instanceof GDRGameInputProcessor)) {
            if (GDGameInputProcessor.spaceBound) {
                GDGameInputProcessor.spaceBound = false;
                GDGameInputProcessor.SPACE_EVENTS.clear();
            }
            this.spaceHeld = false;
            return;
        }
        GDGameInputProcessor.spaceBound = true;
        // Consume one edge per tick so an immediate down/up still gets a pressed frame.
        final Boolean edge = GDGameInputProcessor.SPACE_EVENTS.poll();
        if (edge != null) {
            this.spaceHeld = edge;
            globals.instructions.key(GDGameInputProcessor.SPACE, this.spaceHeld);
            if (!this.spaceHeld) {
                globals.inputProcessorArray[GDGameInputProcessor.SPACE].processReleasedEvent(manager, this.physicalSpace);
            }
        }
        if (this.spaceHeld) {
            globals.inputProcessorArray[GDGameInputProcessor.SPACE].processEvent(manager, this.physicalSpace);
        }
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
        this.processSpace(globals, allbinaryLayerManager);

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
