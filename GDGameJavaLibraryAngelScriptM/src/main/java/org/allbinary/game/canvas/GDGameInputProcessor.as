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
    

    void process(AllBinaryLayerManager@ allbinaryLayerManager, Animation@ specialAnimation)
    {
        if (specialAnimation is SpecialAnimation::getInstance()) {
            return;
        }
        GDSceneGlobals@ globals = (cast<GDSpecialAnimation>(specialAnimation)).getGlobals();
        GameKeyEvent@ gameKeyEvent;
        int size = this.gameKeyEventList_GDGameInputProcessor.size();
        for (int index = 0; index < size; index++) {
            @gameKeyEvent = cast<GameKeyEvent>(this.gameKeyEventList_GDGameInputProcessor.get(index));
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent);
        }
        int size2 = this.removalGameKeyEventList_GDGameInputProcessor.size();
        for (int index = 0; index < size2; index++) {
            @gameKeyEvent = cast<GameKeyEvent>(this.removalGameKeyEventList_GDGameInputProcessor.get(index));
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

