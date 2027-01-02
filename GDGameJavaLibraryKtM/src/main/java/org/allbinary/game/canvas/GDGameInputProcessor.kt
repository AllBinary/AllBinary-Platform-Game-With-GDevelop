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
package org.allbinary.game.canvas

import org.allbinary.layer.AllBinaryLayerManager
import org.allbinary.animation.Animation
import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import javax.microedition.lcdui.Canvas
import org.allbinary.string.CommonStrings
import java.util.concurrent.ConcurrentLinkedQueue
import org.allbinary.game.input.GDRGameInputProcessor
import org.allbinary.game.input.GameInputStrings
import org.allbinary.game.input.event.GameKeyEvent
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.game.input.PlayerGameInput
import org.allbinary.game.input.PlayerInput
import org.allbinary.animation.special.SpecialAnimation
import java.util.WeakHashMap

open class GDGameInputProcessor : java.lang.Object {
    companion object {
        private val LETTER_SCENES: WeakHashMap<GDSceneGlobals?, ConcurrentLinkedQueue<Int?>?> = WeakHashMap<GDSceneGlobals?, ConcurrentLinkedQueue<Int?>?>()

        private val NO_LETTERS: ConcurrentLinkedQueue<Int?> = ConcurrentLinkedQueue<Int?>()

        private var activeLetters: ConcurrentLinkedQueue<Int?>? = GDGameInputProcessor.NO_LETTERS

        private var boundLetters: Int = 0

        fun enqueueBoundLetter(letter: Int, down: Boolean): Boolean {
            if (letter < 65 || letter > 90 || GDGameInputProcessor.boundLetters and (1 shl letter - 65) == 0) {
                return false
            }
            return GDGameInputProcessor.enqueueLetter(letter, down)
        }

        fun registerLetterInput(scene: GDSceneGlobals?) {
            kotlin.synchronized(GDGameInputProcessor.LETTER_SCENES) {
                if (!GDGameInputProcessor.LETTER_SCENES.containsKey(scene)) {
                    GDGameInputProcessor.LETTER_SCENES.put(scene, ConcurrentLinkedQueue<Int?>())
                }
            }
        }

        fun enqueueLetter(letter: Int, down: Boolean): Boolean {
            val events: ConcurrentLinkedQueue<Int?>? = GDGameInputProcessor.activeLetters
            if (events === GDGameInputProcessor.NO_LETTERS || letter < 65 || letter > 90) {
                return false
            }
            events!!.offer(if (down) letter else -letter)
            return true
        }

        private val SPACE: GDGameInputProcessor.PhysicalKey = GDGameInputProcessor.PhysicalKey(32)

        private val CONTROL: GDGameInputProcessor.PhysicalKey = GDGameInputProcessor.PhysicalKey(17)

        private val RETURN: GDGameInputProcessor.PhysicalKey = GDGameInputProcessor.PhysicalKey(Canvas.KEY_NUM0)

        private val DIGITS: Array<GDGameInputProcessor.PhysicalKey?>? = GDGameInputProcessor.createDigitKeys()

        private fun createDigitKeys(): Array<GDGameInputProcessor.PhysicalKey?> {
            val keys: Array<GDGameInputProcessor.PhysicalKey?> = arrayOfNulls<GDGameInputProcessor.PhysicalKey>(10)
            keys[0] = GDGameInputProcessor.RETURN
            var digit: Int = 1
            while (digit < keys.size) {
                keys[digit] = GDGameInputProcessor.PhysicalKey(Canvas.KEY_NUM0 + digit)
                digit++
            }
            return keys
        }

        fun enqueueDigit(digit: Int, down: Boolean): Boolean {
            return GDGameInputProcessor.DIGITS!![digit]!!.enqueue(down)
        }

        fun enqueueControl(down: Boolean): Boolean {
            return GDGameInputProcessor.CONTROL.enqueue(down)
        }

        fun enqueueSpace(down: Boolean): Boolean {
            return GDGameInputProcessor.SPACE.enqueue(down)
        }

        fun enqueueReturn(down: Boolean): Boolean {
            return GDGameInputProcessor.RETURN.enqueue(down)
        }

    }

    constructor() : super()

    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    private val gameInputStrings: GameInputStrings? = GameInputStrings.getInstance()

    private val heldLetters: BooleanArray = BooleanArray(26)

    private var currentLetters: ConcurrentLinkedQueue<Int?>? = GDGameInputProcessor.NO_LETTERS

    private fun processLetters(globals: GDSceneGlobals, manager: AllBinaryLayerManager) {
        var events: ConcurrentLinkedQueue<Int?>? = null
        val polled: Int = globals.instructions.polledLetterMask()
        kotlin.synchronized(GDGameInputProcessor.LETTER_SCENES) {
            if (polled != 0 && !GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                GDGameInputProcessor.registerLetterInput(globals)
            }
            if (!GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) {
                var key: Int = 97
                while (key <= 122 && key < globals.inputProcessorArray.size) {
                    if (globals.inputProcessorArray[key] is GDRGameInputProcessor) {
                        GDGameInputProcessor.registerLetterInput(globals)
                        break
                    }
                    key++
                }
            }
            events = GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS)
        }
        if (this.currentLetters !== events) {
            var i: Int = 0
            while (i < this.heldLetters.size) {
                this.heldLetters[i] = false
                i++
            }
            this.currentLetters = events
        }
        GDGameInputProcessor.activeLetters = events
        if (events === GDGameInputProcessor.NO_LETTERS) {
            GDGameInputProcessor.boundLetters = 0
            return
        }
        val edge: Int? = events!!.poll()
        if (edge != null) {
            val letter: Int = Math.abs(edge!!)
            globals.instructions.key(letter, (edge!! > 0))
            this.heldLetters[letter - 65] = edge!! > 0
        }
        var bindings: Int = polled
        var i_1: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i_1++
            }
            if (!(i_1 < this.heldLetters.size)) {
                break
            }
            val code: Int = 97 + i_1
            if (code >= globals.inputProcessorArray.size || !(globals.inputProcessorArray[code] is GDRGameInputProcessor)) {
                continue
            }
            bindings = bindings or (1 shl i_1)
            val released: Boolean = edge != null && edge!! == -(65 + i_1)
            if (!this.heldLetters[i_1] && !released) {
                continue
            }
            val key_1: GameKeyEvent = GameKeyEvent.createEvent(this, 0, code)
            if (released) {
                globals.inputProcessorArray[code]!!.processReleasedEvent(manager, key_1)
            } else {
                globals.inputProcessorArray[code]!!.processEvent(manager, key_1)
            }
        }
        GDGameInputProcessor.boundLetters = bindings
    }

    open class PhysicalKey : java.lang.Object {
        internal var code: Int = 0

        private val edges: ConcurrentLinkedQueue<Boolean?> = ConcurrentLinkedQueue<Boolean?>()

        private var bound: Boolean = false

        private var held: Boolean = false

        internal constructor(code: Int) : super() {
            this.code = code
        }

        internal fun enqueue(down: Boolean): Boolean {
            if (!this.bound) {
                return false
            }
            this.edges.offer(down)
            return true
        }

        internal fun process(globals: GDSceneGlobals, manager: AllBinaryLayerManager, key: GameKeyEvent) {
            val hasHandler: Boolean = globals.inputProcessorArray[this.code] is GDRGameInputProcessor
            if (!hasHandler && !globals.instructions.pollsPhysicalKey(this.code)) {
                if (this.bound) {
                    this.bound = false
                    this.edges.clear()
                }
                this.held = false
                return
            }
            this.bound = true
            val edge: Boolean? = this.edges.poll()
            if (edge != null) {
                this.held = edge!!
                globals.instructions.key(this.code, this.held)
                if (!this.held && hasHandler) {
                    globals.inputProcessorArray[this.code]!!.processReleasedEvent(manager, key)
                }
            }
            if (this.held && hasHandler) {
                globals.inputProcessorArray[this.code]!!.processEvent(manager, key)
            }
        }

    }

    private val digitEvents: Array<GameKeyEvent?>? = this.createDigitEvents()

    private fun createDigitEvents(): Array<GameKeyEvent?> {
        val events: Array<GameKeyEvent?> = arrayOfNulls<GameKeyEvent>(GDGameInputProcessor.DIGITS!!.size)
        var digit: Int = 0
        while (digit < events.size) {
            events[digit] = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.DIGITS!![digit]!!.code)
            digit++
        }
        return events
    }

    private val physicalSpace: GameKeyEvent? = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE.code)

    private val physicalControl: GameKeyEvent? = GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.CONTROL.code)

    private val gameKeyEventList: BasicArrayList = BasicArrayListD()

    private val removalGameKeyEventList: BasicArrayList = BasicArrayListD()

    private val keyEventList: BasicArrayList = BasicArrayListD()

    private val removalKeyEventList: BasicArrayList = BasicArrayListD()

    private val playerGameInput: PlayerGameInput = PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0)

    open fun process(allbinaryLayerManager: AllBinaryLayerManager, specialAnimation: Animation) {
        if (specialAnimation === SpecialAnimation.getInstance()) {
            return
        }
        val globals: GDSceneGlobals = (specialAnimation as GDSpecialAnimation).getGlobals()
        this.processLetters(globals, allbinaryLayerManager)
        GDGameInputProcessor.SPACE.process(globals, allbinaryLayerManager, this.physicalSpace!!)
        GDGameInputProcessor.CONTROL.process(globals, allbinaryLayerManager, this.physicalControl!!)
        var digit: Int = 0
        while (digit < GDGameInputProcessor.DIGITS!!.size) {
            GDGameInputProcessor.DIGITS!![digit]!!.process(globals, allbinaryLayerManager, this.digitEvents!![digit]!!)
            digit++
        }
        var gameKeyEvent: GameKeyEvent? = null
        val size: Int = this.gameKeyEventList.size()
        var index: Int = 0
        while (index < size) {
            gameKeyEvent = this.gameKeyEventList.get(index) as GameKeyEvent
            globals.instructions.key(gameKeyEvent!!.getKey(), true)
            globals.inputProcessorArray[gameKeyEvent!!.getKey()]!!.processEvent(allbinaryLayerManager, gameKeyEvent!!)
            index++
        }
        val size2: Int = this.removalGameKeyEventList.size()
        var index_1: Int = 0
        while (index_1 < size2) {
            gameKeyEvent = this.removalGameKeyEventList.get(index_1) as GameKeyEvent
            globals.instructions.key(gameKeyEvent!!.getKey(), false)
            globals.inputProcessorArray[gameKeyEvent!!.getKey()]!!.processReleasedEvent(allbinaryLayerManager, gameKeyEvent!!)
            index_1++
        }
        var keyAsInteger: Int? = null
        val size3: Int = this.keyEventList.size()
        if (size3 > 0) {
            keyAsInteger = this.keyEventList.get(0) as Int
            globals.anyKeyProcessorArray[0]!!.process(allbinaryLayerManager, keyAsInteger!! as java.lang.Integer)
        }
        var index_2: Int = 0
        while (index_2 < size3) {
            keyAsInteger = this.keyEventList.get(index_2) as Int
            globals.unmappedInputProcessorArray[keyAsInteger!!]!!.process(allbinaryLayerManager, keyAsInteger!! as java.lang.Integer)
            index_2++
        }
        val size4: Int = this.removalKeyEventList.size()
        var index_3: Int = 0
        while (index_3 < size4) {
            keyAsInteger = this.removalKeyEventList.get(index_3) as Int
            globals.unmappedInputProcessorArray[keyAsInteger!!]!!.processReleased(allbinaryLayerManager, keyAsInteger!! as java.lang.Integer)
            index_3++
        }
        this.processInput(allbinaryLayerManager)
    }

    open fun processInput(allbinaryLayerManager: AllBinaryLayerManager) {
        try {
            this.playerGameInput.update()
        } catch (e: Exception) {
            val commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.EXCEPTION, this, this.gameInputStrings!!.PROCESS_INPUT)
        }
    }

    open fun getPlayerGameInput(): PlayerGameInput {
        return this.playerGameInput
    }

    open fun getGameKeyEventList(): BasicArrayList {
        return this.gameKeyEventList
    }

}


