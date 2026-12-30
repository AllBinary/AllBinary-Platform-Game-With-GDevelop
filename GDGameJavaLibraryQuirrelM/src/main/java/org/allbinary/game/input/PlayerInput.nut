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

::PlayerInput <- class(::PlayerGameInput) {
    static jclassname = "PlayerInput";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " DownKeyEventListenerInterface UpKeyEventListenerInterface ";
    keyEventList = null;
    removalKeyEventList = null;

    function initFields_PlayerInput() {
        ;
        ;
    }
    

    function jinit_PlayerInput_5(keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId) {
        ::PlayerGameInput.jinit_PlayerGameInput_3.call(this, gameKeyEventList, removalGameKeyEventList, playerInputId);
        this.initFields_PlayerInput();
        this.keyEventList = keyEventList;
        this.removalKeyEventList = removalKeyEventList;
        return this;
    }
    

    function onDownKey_1(keyInteger) {
        if ((::jcall(keyInteger, "intValue_0") > 0)) {
            this.addKey_1(keyInteger);
        } else {
        }
    }
    

    function onUpKeyEvent_1(keyInteger) {
        if ((::jcall(keyInteger, "intValue_0") > 0)) {
            this.addKeyForRemoval_1(keyInteger);
        } else {
        }
    }
    

    function addKey_1(keyInteger) {
        if ((this.isRemoveDuplicateKeyPresses && ::jcall(this.keyEventList, "contains_1", keyInteger))) {
            return;
        }
        if ((keyInteger != null)) {
            this.keyEventList.add_1(keyInteger);
        } else {
            this.logUtil.putF_3("Danger Passed Null KeyEvent", this, this.commonStrings.ADD);
        }
    }
    

    function addKeyForRemoval_1(keyInteger) {
        this.removalKeyEventList.add_1(keyInteger);
    }
    

    function isKeyForRemoval_1(keyInteger) {
        return ::jcall(this.removalKeyEventList, "contains_1", keyInteger);
    }
    

    function clear_0() {
        ::PlayerGameInput.clear_0.call(this);
        this.keyEventList.clear_0();
    }
    

    function removeNonAIInputGameKeyEvents_0() {
        ::PlayerGameInput.removeNonAIInputGameKeyEvents_0.call(this);
        local list = this.keyEventList;
        for (local index = list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            list.removeAt_1(index);
        }
    }
    

    function update_0() {
        ::PlayerGameInput.update_0.call(this);
        local removeList = this.removalKeyEventList;
        local list = this.keyEventList;
        local size = removeList.size_0();
        for (local index = 0; (index < size); index++) {
            local anyType = removeList.objectArray[index];
            for (local index2 = list.size_0(); ((--index2 == -2147483649 ? (index2 += 4294967296) : index2) >= 0); ) {
                if ((list.objectArray[index2] == anyType)) {
                    list.removeAt_1(index2);
                }
            }
        }
        removeList.clear_0();
    }
}


