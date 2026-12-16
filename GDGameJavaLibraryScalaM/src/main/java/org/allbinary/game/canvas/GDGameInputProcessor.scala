/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.animation.special.SpecialAnimation
import _root_.org.allbinary.game.input.GameInputStrings
import _root_.org.allbinary.game.input.PlayerGameInput
import _root_.org.allbinary.game.input.PlayerInput
import _root_.org.allbinary.game.input.event.GameKeyEvent
import _root_.org.allbinary.layer.AllBinaryLayerManager
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

/**  *  * @author User  */
class GDGameInputProcessor {

    val logUtil : LogUtil = LogUtil.getInstance()

    private val gameInputStrings : GameInputStrings = GameInputStrings.getInstance()

    //InputFeatureFactory.getInstance().isSingleKeyProcessing();
    private val gameKeyEventList : BasicArrayList = new BasicArrayListD()

    private val removalGameKeyEventList : BasicArrayList = new BasicArrayListD()

    private val keyEventList : BasicArrayList = new BasicArrayListD()

    private val removalKeyEventList : BasicArrayList = new BasicArrayListD()

    private val playerGameInput : PlayerGameInput = new PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0)

    def process(allbinaryLayerManager : AllBinaryLayerManager, specialAnimation : Animation) : Unit = {
        if (specialAnimation eq SpecialAnimation.getInstance()) {
            //logUtil.put("Animation is SpecialAnimation", this, gameInputStrings.PROCESS_INPUT);
            return
        }
        //        }
        val globals : GDSceneGlobals = (specialAnimation.asInstanceOf[GDSpecialAnimation]).getGlobals()
        //        }
        var gameKeyEvent : GameKeyEvent = null
        val size : Int = this.gameKeyEventList.size()
        //logUtil.put("size: " + size, this, gameInputStrings.PROCESS_INPUT);

        {
            var index : Int = 0
            while (index < size) {
                gameKeyEvent = this.gameKeyEventList.get(index).asInstanceOf[GameKeyEvent]
                //logUtil.put("press key: " + gameKeyEvent.getKey(), this, gameInputStrings.PROCESS_INPUT);
                globals.inputProcessorArray(gameKeyEvent.getKey()).processEvent(allbinaryLayerManager, gameKeyEvent)
                index += 1
            }
        }
        val size2 : Int = this.removalGameKeyEventList.size()
        //logUtil.put("size: " + size, this, gameInputStrings.PROCESS_INPUT);

        {
            var index : Int = 0
            while (index < size2) {
                gameKeyEvent = this.removalGameKeyEventList.get(index).asInstanceOf[GameKeyEvent]
                //logUtil.put("release key: " + gameKeyEvent.getKey(), this, gameInputStrings.PROCESS_INPUT);
                globals.inputProcessorArray(gameKeyEvent.getKey()).processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                index += 1
            }
        }
        var keyAsInteger : Integer = null
        val size3 : Int = this.keyEventList.size()
        if (size3 > 0) {
            keyAsInteger = this.keyEventList.get(0).asInstanceOf[Integer]
            globals.anyKeyProcessorArray(0).process(allbinaryLayerManager, keyAsInteger)
        }
        //logUtil.put("size: " + size, this, gameInputStrings.PROCESS_INPUT);

        {
            var index : Int = 0
            while (index < size3) {
                keyAsInteger = this.keyEventList.get(index).asInstanceOf[Integer]
                //logUtil.put("press key: " + gameKeyEvent.getKey(), this, gameInputStrings.PROCESS_INPUT);
                globals.unmappedInputProcessorArray(keyAsInteger.intValue()).process(allbinaryLayerManager, keyAsInteger)
                index += 1
            }
        }
        val size4 : Int = this.removalKeyEventList.size()
        //logUtil.put("size: " + size, this, gameInputStrings.PROCESS_INPUT);

        {
            var index : Int = 0
            while (index < size4) {
                keyAsInteger = this.removalKeyEventList.get(index).asInstanceOf[Integer]
                //logUtil.put("release key: " + gameKeyEvent.getKey(), this, gameInputStrings.PROCESS_INPUT);
                globals.unmappedInputProcessorArray(keyAsInteger.intValue()).processReleased(allbinaryLayerManager, keyAsInteger)
                index += 1
            }
        }
        this.processInput(allbinaryLayerManager)
    }

    def processInput(allbinaryLayerManager : AllBinaryLayerManager) : Unit = {
        try {
            this.playerGameInput.update()
        } catch {
            case e : Exception => {
                val commonStrings : CommonStrings = CommonStrings.getInstance()
                this.logUtil.putF(commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT)
            }
        }
    }

    /**      * @return the playerGameInput      */
    def getPlayerGameInput() : PlayerGameInput = {
        return this.playerGameInput
    }

    def getGameKeyEventList() : BasicArrayList = {
        return this.gameKeyEventList
    }

}

object GDGameInputProcessor {
}


