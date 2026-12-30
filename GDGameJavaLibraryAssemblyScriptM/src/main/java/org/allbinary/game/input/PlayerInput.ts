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
// import org.allbinary.game.input.event.DownKeyEventListenerInterface
// import org.allbinary.game.input.event.UpKeyEventListenerInterface
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList

@global export class PlayerInput extends PlayerGameInput implements DownKeyEventListenerInterface, UpKeyEventListenerInterface {

    jclassName(): string {
        return "org.allbinary.game.input.PlayerInput";
    }
    keyEventList: BasicArrayList | null = null;
    removalKeyEventList: BasicArrayList | null = null;

    jfields_PlayerInput(): void {
    
    
    }
    

    jinit_PlayerInput_5(keyEventList: BasicArrayList | null, removalKeyEventList: BasicArrayList | null, gameKeyEventList: BasicArrayList | null, removalGameKeyEventList: BasicArrayList | null, playerInputId: i32): PlayerInput {
        if (JThrowable.pending !== null) return this;
        super.jinit_PlayerGameInput_3(gameKeyEventList, removalGameKeyEventList, playerInputId);
        this.jfields_PlayerInput();
        this.keyEventList = keyEventList;
        this.removalKeyEventList = removalKeyEventList;
        return this;
    }
    

    onDownKey(keyInteger: JInteger | null): void {
        if (JThrowable.pending !== null) return;
        if (keyInteger!.intValue() > 0) { if (JThrowable.pending !== null) return;
            this.addKey(keyInteger); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    onUpKeyEvent(keyInteger: JInteger | null): void {
        if (JThrowable.pending !== null) return;
        if (keyInteger!.intValue() > 0) { if (JThrowable.pending !== null) return;
            this.addKeyForRemoval(keyInteger); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    addKey(keyInteger: JInteger | null): void {
        if (JThrowable.pending !== null) return;
        if (this.isRemoveDuplicateKeyPresses && this.keyEventList!.contains(keyInteger)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (keyInteger != null) {
            this.keyEventList!.add(keyInteger); if (JThrowable.pending !== null) return;
        } else {
            this.logUtil!.putF("Danger Passed Null KeyEvent", this, this.commonStrings!.ADD); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    addKeyForRemoval(keyInteger: JInteger | null): void {
        if (JThrowable.pending !== null) return;
        this.removalKeyEventList!.add(keyInteger); if (JThrowable.pending !== null) return;
    }
    

    isKeyForRemoval(keyInteger: JInteger | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.removalKeyEventList!.contains(keyInteger);
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        super.clear(); if (JThrowable.pending !== null) return;
        this.keyEventList!.clear(); if (JThrowable.pending !== null) return;
    }
    

    removeNonAIInputGameKeyEvents(): void {
        if (JThrowable.pending !== null) return;
        super.removeNonAIInputGameKeyEvents(); if (JThrowable.pending !== null) return;
        let list: BasicArrayList | null = this.keyEventList;
        for (let index: i32 = list!.size(); (--index >= 0) && JThrowable.pending === null; ) {
            list!.removeAt(index); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    update(): void {
        if (JThrowable.pending !== null) return;
        super.update(); if (JThrowable.pending !== null) return;
        let removeList: BasicArrayList | null = this.removalKeyEventList;
        let list: BasicArrayList | null = this.keyEventList;
        let size: i32 = removeList!.size(); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size; index++) {
            let anyType: Object | null = JArrays.get(removeList!.objectArray, index); if (JThrowable.pending !== null) return;
            for (let index2: i32 = list!.size(); (--index2 >= 0) && JThrowable.pending === null; ) {
                if (changetype<Object | null>(JArrays.get(list!.objectArray, index2)) == anyType) { if (JThrowable.pending !== null) return;
                    list!.removeAt(index2); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        removeList!.clear(); if (JThrowable.pending !== null) return;
    }
}

