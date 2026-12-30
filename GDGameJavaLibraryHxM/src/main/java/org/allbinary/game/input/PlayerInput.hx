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
package org.allbinary.game.input;

import org.allbinary.game.input.event.DownKeyEventListenerInterface;
import org.allbinary.game.input.event.UpKeyEventListenerInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

class PlayerInput extends PlayerGameInput implements DownKeyEventListenerInterface implements UpKeyEventListenerInterface {
    private final keyEventList : BasicArrayList;
    private final removalKeyEventList : BasicArrayList;
    public function new(keyEventList : BasicArrayList, removalKeyEventList : BasicArrayList, gameKeyEventList : BasicArrayList, removalGameKeyEventList : BasicArrayList, playerInputId : Int) {
        super(gameKeyEventList, removalGameKeyEventList, playerInputId);
        this.keyEventList = keyEventList;
        this.removalKeyEventList = removalKeyEventList;
    }

    // synchronized
    public override function onDownKey(keyInteger : Null<Int>) : Void {
        if (jre.lang.JavaNumber.toInt(keyInteger) > 0) {
            this.addKey(keyInteger);
        } else {
        }
    }

    // synchronized
    public override function onUpKeyEvent(keyInteger : Null<Int>) : Void {
        if (jre.lang.JavaNumber.toInt(keyInteger) > 0) {
            this.addKeyForRemoval(keyInteger);
        } else {
        }
    }

    // synchronized
    public function addKey(keyInteger : Null<Int>) : Void {
        if (this.isRemoveDuplicateKeyPresses && this.keyEventList.contains(keyInteger)) {
            return;
        }
        if (keyInteger != null) {
            this.keyEventList.add(keyInteger);
        } else {
            this.logUtil.putF("Danger Passed Null KeyEvent", this, this.commonStrings.ADD);
        }
    }

    // synchronized
    public function addKeyForRemoval(keyInteger : Null<Int>) : Void {
        this.removalKeyEventList.add(keyInteger);
    }

    // synchronized
    public function isKeyForRemoval(keyInteger : Null<Int>) : Bool {
        return this.removalKeyEventList.contains(keyInteger);
    }

    // synchronized
    public override function clear() : Void {
        super.clear();
        this.keyEventList.clear();
    }

    // synchronized
    public override function removeNonAIInputGameKeyEvents() : Void {
        super.removeNonAIInputGameKeyEvents();
        final list : BasicArrayList = this.keyEventList;
        {
            var index : Int = list.size();
            while (--index >= 0) {
            list.removeAt(index);
            }
        }
    }

    // synchronized
    public override function update() : Void {
        super.update();
        var removeList : BasicArrayList = this.removalKeyEventList;
        var list : BasicArrayList = this.keyEventList;
        var size : Int = removeList.size();
        for (index in 0...size) {
            var anyType : Any = removeList.objectArray[index];
            {
                var index2 : Int = list.size();
                while (--index2 >= 0) {
                if (list.objectArray[index2] == anyType) {
                    list.removeAt(index2);
                }
                }
            }
        }
        removeList.clear();
    }

}

