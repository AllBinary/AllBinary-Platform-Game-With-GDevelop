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
// package org.allbinary.game.input

class PlayerInput : PlayerGameInput, DownKeyEventListenerInterface, UpKeyEventListenerInterface
{
    BasicArrayList@ keyEventList_PlayerInput;
    BasicArrayList@ removalKeyEventList_PlayerInput;
    

    PlayerInput@ jinit_PlayerInput(BasicArrayList@ keyEventList, BasicArrayList@ removalKeyEventList, BasicArrayList@ gameKeyEventList, BasicArrayList@ removalGameKeyEventList, int playerInputId)
    {
        this.jinit_PlayerGameInput(gameKeyEventList, removalGameKeyEventList, playerInputId);
        @this.keyEventList_PlayerInput = keyEventList;
        @this.removalKeyEventList_PlayerInput = removalKeyEventList;
        return this;
    }
    

    void onDownKey(JInteger@ keyInteger)
    {
        if (keyInteger.intValue() > 0) {
            this.addKey(keyInteger);
        } else {
        }
    }
    

    void onUpKeyEvent(JInteger@ keyInteger)
    {
        if (keyInteger.intValue() > 0) {
            this.addKeyForRemoval(keyInteger);
        } else {
        }
    }
    

    void addKey(JInteger@ keyInteger)
    {
        if (this.isRemoveDuplicateKeyPresses && this.keyEventList_PlayerInput.contains(keyInteger)) {
            return;
        }
        if (keyInteger !is null) {
            this.keyEventList_PlayerInput.add(keyInteger);
        } else {
            this.logUtil.putF("Danger Passed Null KeyEvent", this, this.commonStrings.ADD);
        }
    }
    

    void addKeyForRemoval(JInteger@ keyInteger)
    {
        this.removalKeyEventList_PlayerInput.add(keyInteger);
    }
    

    bool isKeyForRemoval(JInteger@ keyInteger)
    {
        return this.removalKeyEventList_PlayerInput.contains(keyInteger);
    }
    

    void clear()
    {
        PlayerGameInput::clear();
        this.keyEventList_PlayerInput.clear();
    }
    

    void removeNonAIInputGameKeyEvents()
    {
        PlayerGameInput::removeNonAIInputGameKeyEvents();
        BasicArrayList@ list = this.keyEventList_PlayerInput;
        for (int index = list.size(); --index >= 0; ) {
            list.removeAt(index);
        }
    }
    

    void update()
    {
        PlayerGameInput::update();
        BasicArrayList@ removeList = this.removalKeyEventList_PlayerInput;
        BasicArrayList@ list = this.keyEventList_PlayerInput;
        int size = removeList.size();
        for (int index = 0; index < size; index++) {
            JObject@ anyType = removeList.objectArray[index];
            for (int index2 = list.size(); --index2 >= 0; ) {
                if (list.objectArray[index2] is anyType) {
                    list.removeAt(index2);
                }
            }
        }
        removeList.clear();
    }
}

