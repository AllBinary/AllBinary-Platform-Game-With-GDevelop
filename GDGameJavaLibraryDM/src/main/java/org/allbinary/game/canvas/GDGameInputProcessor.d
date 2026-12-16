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
static import org_allbinary_animation_Animation;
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
static import org_allbinary_game_canvas_GDSpecialAnimation;
static import org_allbinary_game_canvas_GDSceneGlobals;

class GDGameInputProcessor : JObjectBase
{
    alias Animation = org_allbinary_animation_Animation.Animation;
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
    alias GDSpecialAnimation = org_allbinary_game_canvas_GDSpecialAnimation.GDSpecialAnimation;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    LogUtil logUtil;
    private GameInputStrings gameInputStrings;
    private BasicArrayList gameKeyEventList;
    private BasicArrayList removalGameKeyEventList;
    private BasicArrayList keyEventList;
    private BasicArrayList removalKeyEventList;
    private PlayerGameInput playerGameInput;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameInputProcessor()
{
    this.logUtil = LogUtil.getInstance();
    this.gameInputStrings = GameInputStrings.getInstance();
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
    

    void process(AllBinaryLayerManager allbinaryLayerManager, Animation specialAnimation)
    {
        if (specialAnimation is SpecialAnimation.getInstance()) {
            return;
        }
        GDSceneGlobals globals = (jcast!(GDSpecialAnimation)(specialAnimation)).getGlobals();
        GameKeyEvent gameKeyEvent;
        int size = this.gameKeyEventList.size();
        for (int index = 0; index < size; index++) {
            gameKeyEvent = jcast!(GameKeyEvent)(this.gameKeyEventList.get(index));
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent);
        }
        int size2 = this.removalGameKeyEventList.size();
        for (int index = 0; index < size2; index++) {
            gameKeyEvent = jcast!(GameKeyEvent)(this.removalGameKeyEventList.get(index));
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
        try {
            this.playerGameInput.update();
        } catch (JException e) {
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
}

