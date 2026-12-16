/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.input

import _root_.org.allbinary.game.input.event.DownKeyEventListenerInterface
import _root_.org.allbinary.game.input.event.UpKeyEventListenerInterface
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.util.BasicArrayList

/**  *  * @author User  */
class PlayerInput(param_keyEventList : BasicArrayList, param_removalKeyEventList : BasicArrayList, param_gameKeyEventList : BasicArrayList, param_removalGameKeyEventList : BasicArrayList, param_playerInputId : Int) extends PlayerGameInput(param_gameKeyEventList, param_removalGameKeyEventList, param_playerInputId) with DownKeyEventListenerInterface with UpKeyEventListenerInterface {

    private var keyEventList : BasicArrayList = scala.compiletime.uninitialized

    private var removalKeyEventList : BasicArrayList = scala.compiletime.uninitialized

    //Constructor
    {
        val keyEventList : BasicArrayList = param_keyEventList
        val removalKeyEventList : BasicArrayList = param_removalKeyEventList
        val gameKeyEventList : BasicArrayList = param_gameKeyEventList
        val removalGameKeyEventList : BasicArrayList = param_removalGameKeyEventList
        val playerInputId : Int = param_playerInputId
        this.keyEventList = keyEventList
        this.removalKeyEventList = removalKeyEventList
    }

    override def onDownKey(keyInteger : Integer) : Unit = this.synchronized {
        //PreLogUtil.put(new StringMaker().append(CommonLabels.getInstance().START_LABEL).append(keyInteger.toString()).toString(), this, "onDownKeyEvent");
        if (keyInteger.intValue() > 0) {
            this.addKey(keyInteger)
        } else {
        }
    }

    override def onUpKeyEvent(keyInteger : Integer) : Unit = this.synchronized {
        //PreLogUtil.put(new StringMaker().append(CommonLabels.getInstance().START_LABEL).append(keyInteger.toString()).toString(), this, "onUpKeyEvent");
        if (keyInteger.intValue() > 0) {
            this.addKeyForRemoval(keyInteger)
        } else {
        }
    }

    def addKey(keyInteger : Integer) : Unit = this.synchronized {
        //TODO TWB - fix all null and duplicate issue for better performance
        if (this.isRemoveDuplicateKeyPresses && this.keyEventList.contains(keyInteger)) {
            //logUtil.put("Danger Danger Danger: Duplicate GameKeyEvent", this, commonStrings.ADD);
            return
        }
        if (keyInteger != null) {
            this.keyEventList.add(keyInteger)
        } else {
            this.logUtil.putF("Danger Passed Null KeyEvent", this, this.commonStrings.ADD)
        }
    }

    def addKeyForRemoval(keyInteger : Integer) : Unit = this.synchronized {
        this.removalKeyEventList.add(keyInteger)
    }

    def isKeyForRemoval(keyInteger : Integer) : Boolean = this.synchronized {
        return this.removalKeyEventList.contains(keyInteger)
    }

    override def clear() : Unit = this.synchronized {
        super.clear()
        this.keyEventList.clear()
    }

    override def removeNonAIInputGameKeyEvents() : Unit = this.synchronized {
        super.removeNonAIInputGameKeyEvents()
        val list : BasicArrayList = this.keyEventList
        //Integer keyInteger;

        {
            var index : Int = list.size()
            while ({ index -= 1; index } >= 0) {
                //keyInteger = (Integer) list.objectArray[index];
                list.removeAt(index)
            }
        }
    }

    override def update() : Unit = this.synchronized {
        super.update()
        var removeList : BasicArrayList = this.removalKeyEventList
        var list : BasicArrayList = this.keyEventList
        var size : Int = removeList.size()

        {
            var index : Int = 0
            while (index < size) {
                var anyType : Object = removeList.objectArray(index)

                {
                    var index2 : Int = list.size()
                    while ({ index2 -= 1; index2 } >= 0) {
                        if (list.objectArray(index2) eq anyType) {
                            //logUtil.put("keyup2: " + object, this, commonStrings.PROCESS);
                            list.removeAt(index2)
                        }
                    }
                }
                index += 1
            }
        }
        //this.gameKeyEventList.remove();
        removeList.clear()
    }

}

object PlayerInput {
}


