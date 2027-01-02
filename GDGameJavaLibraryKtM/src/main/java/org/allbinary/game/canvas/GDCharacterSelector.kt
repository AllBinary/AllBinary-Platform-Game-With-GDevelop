
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import javax.microedition.lcdui.Font
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layer.GDWorldImage
import javax.microedition.lcdui.Graphics

open class GDCharacterSelector : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDCharacterSelector = GDCharacterSelector(arrayOfNulls<String>(0), IntArray(0), arrayOfNulls<Array<String?>>(0))

        private fun button(g: Graphics?, bounds: IntArray?, index: Int, x: Int, y: Int, label: String?) {
            val start: Int = 2 + index * 4
            val left: Int = x + bounds!![start]
            val top: Int = y + bounds!![start + 1]
            val width: Int = bounds!![start + 2]
            val height: Int = bounds!![start + 3]
            GDSettingsDialog.box(g, left, top, width, height, 3762080)
            GDSettingsDialog.center(g, label, left + width / 2, top + height / 2)
        }

    }

    open class Card : java.lang.Object {
        @JvmField var id: String? = null

        @JvmField var name: String? = null

        @JvmField var description: String? = null

        @JvmField var animation: String? = null

        @JvmField val stats: IntArray = IntArray(3)

        @JvmField var images: Array<GDWorldImage?>? = arrayOfNulls<GDWorldImage>(0)

        @JvmField var locked: Boolean = false

        @JvmField var price: Int = 0

        constructor(id: String?, name: String?, description: String?, animation: String?) : super() {
            this.id = id
            this.name = name
            this.description = description
            this.animation = animation
        }

    }

    private val cards: ArrayList<GDCharacterSelector.Card?> = ArrayList<GDCharacterSelector.Card?>()

    private var labels: Array<String?>? = null

    private var bounds: IntArray? = null

    private var animations: Array<Array<String?>?>? = null

    private var focused: Int = 0

    private var selected: String? = ""

    private var lockedChoice: String? = ""

    private var selectedFrame: Long = -1L

    private var lockedFrame: Long = -1L

    private var inputFrame: Long = -1L

    constructor(labels: Array<String?>?, bounds: IntArray?, animations: Array<Array<String?>?>?) : super() {
        this.labels = labels
        this.bounds = bounds
        this.animations = animations
    }

    open fun reset() {
        this.cards.clear()
        this.focused = 0
        this.selected = ""
        this.lockedChoice = ""
        this.selectedFrame = -1L
        this.lockedFrame = -1L
        this.inputFrame = -1L
    }

    private fun find(id: String?): Int {
        var index: Int = 0
        while (index < this.cards.size) {
            if (id!!.equals(this.cards.get(index)!!.id)) {
                return index
            }
            index++
        }
        return -1
    }

    private fun add(state: GDInstructionState?, card: GDCharacterSelector.Card?) {
        for (frames in this.animations!!) {
            if (frames!!.size > 1 && frames!![0]!!.equals(card!!.animation)) {
                card!!.images = arrayOfNulls<GDWorldImage>(frames!!.size - 1)
                var i: Int = 1
                while (i < frames!!.size) {
                    card!!.images!![i - 1] = state!!.worldImage(frames!![i])!![0]
                    i++
                }
                break
            }
        }
        val index: Int = this.find(card!!.id)
        if (index < 0) {
            this.cards.add(card)
        } else {
            this.cards.set(index, card)
        }
    }

    private fun confirm(card: GDCharacterSelector.Card?, frame: Long) {
        if (card!!.locked) {
            this.lockedChoice = card!!.id
            this.lockedFrame = frame
        } else {
            this.selected = card!!.id
            this.selectedFrame = frame
        }
    }

    private fun input(state: GDInstructionState?, layer: GDGameLayer?) {
        val frame: Long = state!!.frameIndex()
        if (this.inputFrame == frame || this.cards.isEmpty() || !layer!!.isVisible()) {
            return
        }
        this.inputFrame = frame
        val hit: Int = state!!.titleHit(layer, this.bounds)
        if (hit == 0 || state!!.justPressed("Left") || state!!.justPressed("a")) {
            this.focused = (this.focused + this.cards.size - 1) % this.cards.size
        } else if (hit == 1 || state!!.justPressed("Right") || state!!.justPressed("d")) {
            this.focused = (this.focused + 1) % this.cards.size
        }
        if (hit == 2 || state!!.justPressed("Return") || state!!.justPressed("Space") || state!!.justPressed("NumpadReturn")) {
            this.confirm(this.cards.get(this.focused), frame)
        }
    }

    open fun process(data: GDInstruction?, layer: GDGameLayer?, operation: String?): Boolean {
        val frame: Long = data!!.state!!.frameIndex()
        if ("WasItemSelected".equals(operation) || "WasLockedItemChosen".equals(operation)) {
            this.input(data!!.state, layer)
            return if ("WasItemSelected".equals(operation)) this.selectedFrame == frame else this.lockedFrame == frame
        }
        val id: String? = data!!.text(data!!.p(1))
        if ("AddItem".equals(operation)) {
            this.add(data!!.state, GDCharacterSelector.Card(id, data!!.text(data!!.p(2)), data!!.text(data!!.p(3)), data!!.text(data!!.p(4))))
            return true
        }
        val index: Int = this.find(id)
        if (index < 0) {
            return false
        }
        val card: GDCharacterSelector.Card? = this.cards.get(index)
        when (operation!!) {
            "SetItemStats" -> {
                var i: Int = 0
                while (i < card!!.stats.size) {
                    card!!.stats[i] = Math.max(0, Math.min(100, Math.round(data!!.n(i + 2)).toInt()))
                    i++
                }
            }
            "LockItem" -> {
                card!!.locked = "yes".equals(data!!.p(2), ignoreCase = true) || "true".equals(data!!.p(2), ignoreCase = true)
                card!!.price = data!!.n(3).toInt()
            }
            "SelectItem" -> {
                this.selected = id
                this.focused = index
            }
            "FocusItem" -> {
                this.focused = index
            }
            "ChooseItem" -> {
                this.confirm(card, frame)
            }
            "IsItemLocked" -> {
                return card!!.locked
            }
            else -> {
                return false
            }
        }
        return true
    }

    open fun selected(): String? {
        return this.selected
    }

    open fun lockedChoice(): String? {
        return this.lockedChoice
    }

    open fun focused(): String? {
        return if (this.cards.isEmpty()) "" else this.cards.get(this.focused)!!.id
    }

    open fun paint(g: Graphics?, x: Int, y: Int) {
        if (this.cards.isEmpty()) {
            return
        }
        val original: Font? = g!!.getFont()
        val color: Int = g!!.getColor()
        try {
            val center: Int = x + this.bounds!![0] / 2
            GDSettingsDialog.box(g, x, y, this.bounds!![0], this.bounds!![1], 1320510)
            g!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32)!!)
            GDSettingsDialog.center(g, this.labels!![0], center, y + 66)
            var delta: Int = -1
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    delta++
                }
                if (!(delta <= 1)) {
                    break
                }
                if (Math.abs(delta) >= this.cards.size) {
                    continue
                }
                val card: GDCharacterSelector.Card? = this.cards.get(Math.floorMod(this.focused + delta, this.cards.size))
                val mid: Int = center + delta * 258
                val top: Int = y + 128 + 28 * Math.abs(delta)
                val width: Int = if (delta == 0) 268 else 190
                val height: Int = if (delta == 0) 362 else 304
                GDSettingsDialog.box(g, mid - width / 2 - 3, top - 3, width + 6, height + 6, if (delta == 0) 15319140 else 3426409)
                GDSettingsDialog.box(g, mid - width / 2, top, width, height, 2242903)
                if (card!!.images!!.size > 0) {
                    val image: GDWorldImage? = card!!.images!![(System.currentTimeMillis() / 120L % card!!.images!!.size.toLong()).toInt()]
                    val size: Int = if (delta == 0) 128 else 92
                    val imageWidth: Int = image!!.getSource()!!.getWidth()
                    val imageHeight: Int = image!!.getSource()!!.getHeight()
                    val largest: Int = Math.max(1, Math.max(imageWidth, imageHeight))
                    val w: Int = imageWidth * size / largest
                    val h: Int = imageHeight * size / largest
                    image!!.draw(g, mid - w / 2, top + 20 + (size - h) / 2, 0, w, h)
                }
                g!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21)!!)
                GDSettingsDialog.center(g, card!!.name, mid, top + height - 176)
                g!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15)!!)
                GDSettingsDialog.center(g, card!!.description, mid, top + height - 148)
                var i: Int = 0
                while (i < card!!.stats.size) {
                    val row: Int = top + height - 112 + 27 * i
                    val start: Int = mid - width / 2 + 82
                    GDSettingsDialog.center(g, this.labels!![i + 1], mid - width / 2 + 44, row)
                    GDSettingsDialog.box(g, start, row - 5, width - 100, 10, 1320510)
                    GDSettingsDialog.box(g, start, row - 5, (width - 100) * card!!.stats[i] / 100, 10, 5297852)
                    i++
                }
                if (card!!.locked || this.selected!!.equals(card!!.id)) {
                    GDSettingsDialog.center(g, if (card!!.locked) this.labels!![6] + " " + card!!.price else this.labels!![5], mid, top + height - 24)
                }
            }
            g!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23)!!)
            GDCharacterSelector.button(g, this.bounds, 0, x, y, "<")
            GDCharacterSelector.button(g, this.bounds, 1, x, y, ">")
            GDCharacterSelector.button(g, this.bounds, 2, x, y, if (this.cards.get(this.focused)!!.locked) this.labels!![6] else this.labels!![4])
        } finally {
            g!!.setFont(original!!)
            g!!.setColor(color)
        }
    }

}


