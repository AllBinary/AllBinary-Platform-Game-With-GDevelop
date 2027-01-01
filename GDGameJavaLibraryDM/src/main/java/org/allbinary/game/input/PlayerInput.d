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
module org_allbinary_game_input_PlayerInput;

import jall;
static import org_allbinary_game_input_event_DownKeyEventListenerInterface;
static import org_allbinary_game_input_event_UpKeyEventListenerInterface;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_input_PlayerGameInput;

class PlayerInput : org_allbinary_game_input_PlayerGameInput.PlayerGameInput, org_allbinary_game_input_event_DownKeyEventListenerInterface.DownKeyEventListenerInterface, org_allbinary_game_input_event_UpKeyEventListenerInterface.UpKeyEventListenerInterface
{
    alias DownKeyEventListenerInterface = org_allbinary_game_input_event_DownKeyEventListenerInterface.DownKeyEventListenerInterface;
    alias UpKeyEventListenerInterface = org_allbinary_game_input_event_UpKeyEventListenerInterface.UpKeyEventListenerInterface;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    private BasicArrayList keyEventList; alias keyEventList_jfield = keyEventList;
    private BasicArrayList removalKeyEventList; alias removalKeyEventList_jfield = removalKeyEventList;
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onDownKey") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onDownKey").length > 0) alias onDownKey = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.onDownKey;
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onUpKeyEvent") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onUpKeyEvent").length > 0) alias onUpKeyEvent = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.onUpKeyEvent;
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "clear") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "clear").length > 0) alias clear = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.clear;
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "removeNonAIInputGameKeyEvents") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "removeNonAIInputGameKeyEvents").length > 0) alias removeNonAIInputGameKeyEvents = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.removeNonAIInputGameKeyEvents;
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "update") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "update").length > 0) alias update = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.update;
    mixin JForwardInherited!(org_allbinary_game_input_PlayerGameInput.PlayerGameInput, org_allbinary_game_input_event_DownKeyEventListenerInterface.DownKeyEventListenerInterface, "onDownKeyEvent");
    

    this(BasicArrayList keyEventList, BasicArrayList removalKeyEventList, BasicArrayList gameKeyEventList, BasicArrayList removalGameKeyEventList, int playerInputId)
    {
        super(gameKeyEventList, removalGameKeyEventList, playerInputId);
        this.keyEventList = keyEventList;
        this.removalKeyEventList = removalKeyEventList;
    }
    

    override void onDownKey(Integer keyInteger)
    {
        if (keyInteger.intValue() > 0) {
            this.addKey(keyInteger);
        } else {
        }
    }
    

    override void onUpKeyEvent(Integer keyInteger)
    {
        if (keyInteger.intValue() > 0) {
            this.addKeyForRemoval(keyInteger);
        } else {
        }
    }
    

    void addKey(Integer keyInteger)
    {
        if (this.isRemoveDuplicateKeyPresses && this.keyEventList.contains(keyInteger)) {
            return;
        }
        if (keyInteger !is null) {
            this.keyEventList.add(keyInteger);
        } else {
            this.logUtil.putF("Danger Passed Null KeyEvent", this, this.commonStrings.ADD);
        }
    }
    

    void addKeyForRemoval(Integer keyInteger)
    {
        this.removalKeyEventList.add(keyInteger);
    }
    

    bool isKeyForRemoval(Integer keyInteger)
    {
        return this.removalKeyEventList.contains(keyInteger);
    }
    

    override void clear()
    {
        super.clear();
        this.keyEventList.clear();
    }
    

    override void removeNonAIInputGameKeyEvents()
    {
        super.removeNonAIInputGameKeyEvents();
        BasicArrayList list = this.keyEventList;
        for (int index = list.size(); --index >= 0; ) {
            list.removeAt(index);
        }
    }
    

    override void update()
    {
        super.update();
        BasicArrayList removeList = this.removalKeyEventList;
        BasicArrayList list = this.keyEventList;
        int size = removeList.size();
        for (int index = 0; index < size; index++) {
            JObject anyType = jboxAny(removeList.objectArray[index]);
            for (int index2 = list.size(); --index2 >= 0; ) {
                if (list.objectArray[index2] is anyType) {
                    list.removeAt(index2);
                }
            }
        }
        removeList.clear();
    }
}

