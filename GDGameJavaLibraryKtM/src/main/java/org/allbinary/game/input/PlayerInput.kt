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

/* Generated Code Do Not Modify */
package org.allbinary.game.input

import org.allbinary.util.BasicArrayList
import org.allbinary.string.CommonStrings
import org.allbinary.game.input.event.DownKeyEventListenerInterface
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.game.input.event.UpKeyEventListenerInterface

open class PlayerInput : PlayerGameInput, DownKeyEventListenerInterface, UpKeyEventListenerInterface {
    private var keyEventList: BasicArrayList? = null

    private var removalKeyEventList: BasicArrayList? = null

    constructor(keyEventList: BasicArrayList, removalKeyEventList: BasicArrayList, gameKeyEventList: BasicArrayList, removalGameKeyEventList: BasicArrayList, playerInputId: Int) : super(gameKeyEventList, removalGameKeyEventList, playerInputId) {
        this.keyEventList = keyEventList
        this.removalKeyEventList = removalKeyEventList
    }

    @Synchronized public override fun onDownKey(keyInteger: java.lang.Integer) {
        var keyInteger: Int? = keyInteger as Int
        if (keyInteger!! > 0) {
            this.addKey(keyInteger!!)
        } else {
        }
    }

    @Synchronized public override fun onUpKeyEvent(keyInteger: java.lang.Integer) {
        var keyInteger: Int? = keyInteger as Int
        if (keyInteger!! > 0) {
            this.addKeyForRemoval(keyInteger!!)
        } else {
        }
    }

    @Synchronized open fun addKey(keyInteger: Int) {
        if (this.isRemoveDuplicateKeyPresses && this.keyEventList!!.contains(keyInteger)) {
            return
        }
        if (keyInteger != null) {
            this.keyEventList!!.add(keyInteger)
        } else {
            this.logUtil.putF("Danger Passed Null KeyEvent", this, this.commonStrings.ADD)
        }
    }

    @Synchronized open fun addKeyForRemoval(keyInteger: Int) {
        this.removalKeyEventList!!.add(keyInteger)
    }

    @Synchronized open fun isKeyForRemoval(keyInteger: Int): Boolean {
        return this.removalKeyEventList!!.contains(keyInteger)
    }

    @Synchronized public override fun clear() {
        super.clear()
        this.keyEventList!!.clear()
    }

    @Synchronized public override fun removeNonAIInputGameKeyEvents() {
        super.removeNonAIInputGameKeyEvents()
        val list: BasicArrayList? = this.keyEventList
        var index: Int = list!!.size()
        while (--index >= 0) {
            list!!.removeAt(index)
        }
    }

    @Synchronized public override fun update() {
        super.update()
        val removeList: BasicArrayList? = this.removalKeyEventList
        val list: BasicArrayList? = this.keyEventList
        val size: Int = removeList!!.size()
        var index: Int = 0
        while (index < size) {
            val anyType: Any? = removeList!!.objectArray[index]
            var index2: Int = list!!.size()
            while (--index2 >= 0) {
                if (list!!.objectArray[index2] === anyType) {
                    list!!.removeAt(index2)
                }
            }
            index++
        }
        removeList!!.clear()
    }

}


