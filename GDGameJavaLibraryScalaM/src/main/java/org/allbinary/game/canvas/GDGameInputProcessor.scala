/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.WeakHashMap
import _root_.java.util.concurrent.ConcurrentLinkedQueue
import _root_.javax.microedition.lcdui.Canvas
import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.game.input.GDRGameInputProcessor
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
    import _root_.org.allbinary.game.canvas.GDGameInputProcessor.{*}

    val logUtil : LogUtil = LogUtil.getInstance()

    private val gameInputStrings : GameInputStrings = GameInputStrings.getInstance()

    private val heldLetters : Array[Boolean] = new Array[Boolean](26)

    private var currentLetters : ConcurrentLinkedQueue[Integer] = GDGameInputProcessor.NO_LETTERS

    private val digitEvents : Array[GameKeyEvent] = this.createDigitEvents()

    private val physicalSpace : GameKeyEvent = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE.code)

    private val physicalControl : GameKeyEvent = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.CONTROL.code)

    //InputFeatureFactory.getInstance().isSingleKeyProcessing();
    private val gameKeyEventList : BasicArrayList = new BasicArrayListD()

    private val removalGameKeyEventList : BasicArrayList = new BasicArrayListD()

    private val keyEventList : BasicArrayList = new BasicArrayListD()

    private val removalKeyEventList : BasicArrayList = new BasicArrayListD()

    private val playerGameInput : PlayerGameInput = new PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0)

    private def processLetters(globals : GDSceneGlobals, manager : AllBinaryLayerManager) : Unit = {
        var events : ConcurrentLinkedQueue[Integer] = null
        val polled : Int = globals.instructions.polledLetterMask()
        GDGameInputProcessor.LETTER_SCENES.synchronized {
            if ((polled != 0) && !GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                GDGameInputProcessor.registerLetterInput(globals)
            }
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {

                {
                    var key : Int = 'a'
                    scala.util.boundary { (break_N78131 : scala.util.boundary.Label[Unit]) ?=>
                        while ((key <= 'z') && (key < globals.inputProcessorArray.length)) {
                            if (globals.inputProcessorArray(key).isInstanceOf[GDRGameInputProcessor]) {
                                GDGameInputProcessor.registerLetterInput(globals)
                                scala.util.boundary.break()(using break_N78131)
                            }
                            key += 1
                        }
                    }
                }
            }
            events = GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS)
        }
        if (this.currentLetters ne events) {

            {
                var i : Int = 0
                while (i < this.heldLetters.length) {
                    this.heldLetters(i) = false
                    i += 1
                }
            }
            this.currentLetters = events
        }
        GDGameInputProcessor.activeLetters = events
        if (events eq GDGameInputProcessor.NO_LETTERS) {
            GDGameInputProcessor.boundLetters = 0
            return
        }
        // the next edge so even a quick tap gets a full pressed frame.
        val edge : Integer = events.poll()
        if (edge != null) {
            val letter : Int = Math.abs(edge)
            globals.instructions.key(letter, edge > 0)
            this.heldLetters(letter - 'A') = edge > 0
        }
        // Generated KeyPressed and KeyReleased nodes use lowercase character codes.
        var bindings : Int = polled

        {
            var i : Int = 0
            while (i < this.heldLetters.length) {
                scala.util.boundary { (continue_N78994 : scala.util.boundary.Label[Unit]) ?=>
                    val code : Int = 'a' + i
                    if ((code >= globals.inputProcessorArray.length) || !(globals.inputProcessorArray(code).isInstanceOf[GDRGameInputProcessor])) {
                        scala.util.boundary.break()(using continue_N78994)
                    }
                    bindings |= 1 << i
                    val released : Boolean = (edge != null) && (edge == -('A' + i))
                    if (!this.heldLetters(i) && !released) {
                        scala.util.boundary.break()(using continue_N78994)
                    }
                    val key : GameKeyEvent = GameKeyEvent.createEvent(this, 0, code)
                    if (released) {
                        globals.inputProcessorArray(code).processReleasedEvent(manager, key)
                    } else {
                        globals.inputProcessorArray(code).processEvent(manager, key)
                    }
                }
                i += 1
            }
        }
        GDGameInputProcessor.boundLetters = bindings
    }

    private def createDigitEvents() : Array[GameKeyEvent] = {
        val events : Array[GameKeyEvent] = new Array[GameKeyEvent](GDGameInputProcessor.DIGITS.length)

        {
            var digit : Int = 0
            while (digit < events.length) {
                events(digit) = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.DIGITS(digit).code)
                digit += 1
            }
        }
        return events
    }

    def process(allbinaryLayerManager : AllBinaryLayerManager, specialAnimation : Animation) : Unit = {
        if (specialAnimation eq SpecialAnimation.getInstance()) {
            //logUtil.put("Animation is SpecialAnimation", this, gameInputStrings.PROCESS_INPUT);
            return
        }
        //        }
        val globals : GDSceneGlobals = (specialAnimation.asInstanceOf[GDSpecialAnimation]).getGlobals()
        //        }
        this.processLetters(globals, allbinaryLayerManager)
        GDGameInputProcessor.SPACE.process(globals, allbinaryLayerManager, this.physicalSpace)
        GDGameInputProcessor.CONTROL.process(globals, allbinaryLayerManager, this.physicalControl)

        {
            var digit : Int = 0
            while (digit < GDGameInputProcessor.DIGITS.length) {
                GDGameInputProcessor.DIGITS(digit).process(globals, allbinaryLayerManager, this.digitEvents(digit))
                digit += 1
            }
        }
        var gameKeyEvent : GameKeyEvent = null
        val size : Int = this.gameKeyEventList.size()
        //logUtil.put("size: " + size, this, gameInputStrings.PROCESS_INPUT);

        {
            var index : Int = 0
            while (index < size) {
                gameKeyEvent = this.gameKeyEventList.get(index).asInstanceOf[GameKeyEvent]
                //logUtil.put("press key: " + gameKeyEvent.getKey(), this, gameInputStrings.PROCESS_INPUT);
                globals.instructions.key(gameKeyEvent.getKey(), true)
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
                globals.instructions.key(gameKeyEvent.getKey(), false)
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
    private val LETTER_SCENES : WeakHashMap[GDSceneGlobals, ConcurrentLinkedQueue[Integer]] = new WeakHashMap()

    private val NO_LETTERS : ConcurrentLinkedQueue[Integer] = new ConcurrentLinkedQueue()

    @volatile
    private var activeLetters : ConcurrentLinkedQueue[Integer] = GDGameInputProcessor.NO_LETTERS

    @volatile
    private var boundLetters : Int = 0

    def enqueueBoundLetter(letter : Int, down : Boolean) : Boolean = {
        if (((letter < 'A') || (letter > 'Z')) || ((GDGameInputProcessor.boundLetters & (1 << (letter - 'A'))) == 0)) {
            return false
        }
        return GDGameInputProcessor.enqueueLetter(letter, down)
    }

    def registerLetterInput(scene : GDSceneGlobals) : Unit = {
        GDGameInputProcessor.LETTER_SCENES.synchronized {
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(scene)) {
                GDGameInputProcessor.LETTER_SCENES.put(scene, new ConcurrentLinkedQueue())
            }
        }
    }

    def enqueueLetter(letter : Int, down : Boolean) : Boolean = {
        val events : ConcurrentLinkedQueue[Integer] = GDGameInputProcessor.activeLetters
        if (((events eq GDGameInputProcessor.NO_LETTERS) || (letter < 'A')) || (letter > 'Z')) {
            return false
        }
        events.offer(Integer.valueOf((if (down) letter else -letter)))
        return true
    }

    // Deliver physical keys to the active scene, one edge per game tick.
    final class PhysicalKey private[GDGameInputProcessor](param_code : Int) {

        private[GDGameInputProcessor] var code : Int = scala.compiletime.uninitialized

        private[GDGameInputProcessor] val edges : ConcurrentLinkedQueue[_root_.java.lang.Boolean] = new ConcurrentLinkedQueue()

        @volatile
        private[GDGameInputProcessor] var bound : Boolean = scala.compiletime.uninitialized

        private[GDGameInputProcessor] var held : Boolean = scala.compiletime.uninitialized

        //Constructor
        {
            val code : Int = param_code
            this.code = code
        }

        private[GDGameInputProcessor] def enqueue(down : Boolean) : Boolean = {
            if (!this.bound) {
                return false
            }
            this.edges.offer(_root_.java.lang.Boolean.valueOf(down))
            return true
        }

        private[GDGameInputProcessor] def process(globals : GDSceneGlobals, manager : AllBinaryLayerManager, key : GameKeyEvent) : Unit = {
            val hasHandler : Boolean = globals.inputProcessorArray(this.code).isInstanceOf[GDRGameInputProcessor]
            if (!hasHandler && !globals.instructions.pollsPhysicalKey(this.code)) {
                if (this.bound) {
                    this.bound = false
                    this.edges.clear()
                }
                this.held = false
                return
            }
            this.bound = true
            // Consume one edge per tick so an immediate down/up still gets a pressed frame.
            val edge : _root_.java.lang.Boolean = this.edges.poll()
            if (edge != null) {
                this.held = edge
                globals.instructions.key(this.code, this.held)
                if (!this.held && hasHandler) {
                    globals.inputProcessorArray(this.code).processReleasedEvent(manager, key)
                }
            }
            if (this.held && hasHandler) {
                globals.inputProcessorArray(this.code).processEvent(manager, key)
            }
        }

    }

    private val SPACE : PhysicalKey = new PhysicalKey(32)

    private val CONTROL : PhysicalKey = new PhysicalKey(17)

    private val RETURN : PhysicalKey = new PhysicalKey(Canvas.KEY_NUM0)

    private val DIGITS : Array[PhysicalKey] = GDGameInputProcessor.createDigitKeys()

    private def createDigitKeys() : Array[PhysicalKey] = {
        val keys : Array[PhysicalKey] = new Array[PhysicalKey](10)
        keys(0) = GDGameInputProcessor.RETURN

        {
            var digit : Int = 1
            while (digit < keys.length) {
                keys(digit) = new PhysicalKey(Canvas.KEY_NUM0 + digit)
                digit += 1
            }
        }
        return keys
    }

    def enqueueDigit(digit : Int, down : Boolean) : Boolean = {
        return GDGameInputProcessor.DIGITS(digit).enqueue(down)
    }

    def enqueueControl(down : Boolean) : Boolean = {
        return GDGameInputProcessor.CONTROL.enqueue(down)
    }

    def enqueueSpace(down : Boolean) : Boolean = {
        return GDGameInputProcessor.SPACE.enqueue(down)
    }

    def enqueueReturn(down : Boolean) : Boolean = {
        return GDGameInputProcessor.RETURN.enqueue(down)
    }

}


