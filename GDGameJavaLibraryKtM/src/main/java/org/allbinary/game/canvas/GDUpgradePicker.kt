
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import javax.microedition.lcdui.Font
import org.allbinary.game.layer.GDGameLayer
import javax.microedition.lcdui.Graphics

open class GDUpgradePicker : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDUpgradePicker = GDUpgradePicker("", "", "", 0, 0, false, false, false)

        private fun description(graphics: Graphics?, text: String?, center: Int, y: Int, width: Int) {
            val font: Font? = graphics!!.getFont()
            var start: Int = 0
            var row: Int = 0
            while (row < 3 && start < text!!.length) {
                var end: Int = text!!.length
                while (end > start + 1 && font!!.stringWidth(text!!.substring(start, end)) > width) {
                    end--
                }
                if (end < text!!.length) {
                    val space: Int = (text!! as java.lang.String).lastIndexOf(32, end)
                    if (space > start) {
                        end = space
                    }
                }
                GDSettingsDialog.center(graphics, text!!.substring(start, end), center, y + row * font!!.getHeight())
                start = end
                while (start < text!!.length && text!![start].code == 32) {
                    start++
                }
                row++
            }
        }

    }

    open class Card : java.lang.Object {
        @JvmField var id: String? = null

        @JvmField var title: String? = null

        @JvmField var description: String? = null

        @JvmField var icon: String? = null

        @JvmField var rarity: String? = null

        @JvmField var badge: String? = null

        @JvmField var stat: String? = null

        constructor(id: String?, title: String?, description: String?, icon: String?, rarity: String?, badge: String?, stat: String?) : super() {
            this.id = id
            this.title = title
            this.description = description
            this.icon = icon
            this.rarity = rarity
            this.badge = badge
            this.stat = stat
        }

        open fun color(): Int {
            if ("Legendary".equals(this.rarity, ignoreCase = true)) {
                return 16760130
            }
            if ("Epic".equals(this.rarity, ignoreCase = true)) {
                return 12880639
            }
            if ("Rare".equals(this.rarity, ignoreCase = true)) {
                return 6408703
            }
            return 8119218
        }

    }

    private val cards: ArrayList<GDUpgradePicker.Card?> = ArrayList<GDUpgradePicker.Card?>()

    private var originalTitle: String? = null

    private var originalSubtitle: String? = null

    private var originalRerollText: String? = null

    private var originalCount: Int = 0

    private var spacing: Int = 0

    private var pause: Boolean = false

    private var darken: Boolean = false

    private var escape: Boolean = false

    private var lastFrame: Long = -1L

    private var pickedFrame: Long = -1L

    private var rerollFrame: Long = -1L

    private var picked: String? = ""

    private var focused: Int = 0

    private var bounds: IntArray? = IntArray(0)

    private var opened: Boolean = false

    private var previousScale: Double = 1.0

    @JvmField var title: String? = null

    @JvmField var subtitle: String? = null

    @JvmField var rerollText: String? = null

    @JvmField var rerolls: Int = 0

    constructor(title: String?, subtitle: String?, rerollText: String?, rerolls: Int, spacing: Int, pause: Boolean, darken: Boolean, escape: Boolean) : super() {
        this.originalTitle = title
        this.originalSubtitle = subtitle
        this.originalRerollText = rerollText
        this.originalCount = Math.max(0, rerolls)
        this.spacing = Math.max(0, spacing)
        this.pause = pause
        this.darken = darken
        this.escape = escape
        this.reset()
    }

    open fun reset() {
        this.clear()
        this.title = this.originalTitle
        this.subtitle = this.originalSubtitle
        this.rerollText = this.originalRerollText
        this.rerolls = this.originalCount
        this.opened = false
        this.lastFrame = -1L
        this.pickedFrame = -1L
        this.rerollFrame = -1L
        this.picked = ""
    }

    open fun clear() {
        this.cards.clear()
        this.focused = 0
        this.bounds = IntArray(0)
    }

    open fun add(id: String?, title: String?, description: String?, icon: String?, rarity: String?, badge: String?, stat: String?) {
        this.cards.add(GDUpgradePicker.Card(id, title, description, icon, rarity, badge, stat))
    }

    open fun count(): Int {
        return this.cards.size
    }

    open fun isOpen(): Boolean {
        return this.opened
    }

    open fun rerolled(frame: Long): Boolean {
        return this.rerollFrame == frame
    }

    open fun wasPicked(frame: Long): Boolean {
        return this.pickedFrame == frame
    }

    open fun picked(frame: Long, id: String?): Boolean {
        return this.wasPicked(frame) && this.picked!!.equals(id)
    }

    open fun open(state: GDInstructionState?) {
        if (!this.opened && this.pause) {
            this.previousScale = state!!.timeScale
            state!!.timeScale = 0.0
        }
        this.opened = true
        this.lastFrame = state!!.frameIndex()
        this.focused = 0
    }

    open fun close(state: GDInstructionState?) {
        if (this.opened && this.pause) {
            state!!.timeScale = this.previousScale
        }
        this.opened = false
    }

    private fun layout(width: Int, height: Int) {
        val count: Int = this.cards.size
        val length: Int = 2 + 4 * (count + 1)
        if (this.bounds!!.size == length && this.bounds!![0] == width && this.bounds!![1] == height) {
            return
        }
        this.bounds = IntArray(length)
        this.bounds!![0] = width
        this.bounds!![1] = height
        val gap: Int = Math.min(this.spacing, width / (3 * (count + 1)))
        val cardWidth: Int = (width - (count + 1) * gap) / Math.max(1, count)
        var i: Int = 0
        while (i < count) {
            val start: Int = 2 + 4 * i
            this.bounds!![start] = gap + i * (cardWidth + gap)
            this.bounds!![start + 1] = height / 5
            this.bounds!![start + 2] = cardWidth
            this.bounds!![start + 3] = height * 3 / 5
            i++
        }
        this.bounds!![length - 4] = width / 3
        this.bounds!![length - 3] = height * 5 / 6
        this.bounds!![length - 2] = width / 3
        this.bounds!![length - 1] = height / 8
    }

    open fun input(state: GDInstructionState?, layer: GDGameLayer?) {
        val frame: Long = state!!.frameIndex()
        if (!this.opened || this.lastFrame == frame || this.cards.isEmpty() || !layer!!.isVisible()) {
            return
        }
        this.lastFrame = frame
        this.layout(layer!!.gdObject.width, layer!!.gdObject.height)
        val hit: Int = state!!.titleHit(layer, this.bounds)
        val count: Int = this.cards.size
        if (this.escape && state!!.justPressed("Escape")) {
            this.close(state)
            return
        }
        var selection: Int = hit
        if (selection < 0) {
            var i: Int = 0
            while (i < Math.min(4, count)) {
                if (state!!.justPressed("Num" + (i + 1))) {
                    selection = i
                    break
                }
                i++
            }
        }
        if (this.rerolls > 0 && (hit == count || selection < 0 && state!!.justPressed("r"))) {
            this.rerolls--
            this.rerollFrame = frame
            return
        }
        if (selection < 0) {
            if (state!!.justPressed("Right") || state!!.justPressed("d")) {
                this.focused = (this.focused + 1) % count
            } else if (state!!.justPressed("Left") || state!!.justPressed("a")) {
                this.focused = (this.focused + count - 1) % count
            }
            if (state!!.justPressed("Space") || state!!.justPressed("Return")) {
                selection = this.focused
            }
        }
        if (selection >= 0 && selection < count) {
            this.picked = this.cards.get(selection)!!.id
            this.pickedFrame = frame
            this.close(state)
        }
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int, width: Int, height: Int) {
        if (!this.opened || width <= 0 || height <= 0) {
            return
        }
        this.layout(width, height)
        val font: Font? = graphics!!.getFont()
        val color: Int = graphics!!.getColor()
        try {
            if (this.darken) {
                GDSettingsDialog.box(graphics, x, y, width, height, 1317424)
            }
            graphics!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, height / 16))!!)
            GDSettingsDialog.center(graphics, this.title, x + width / 2, y + height / 15)
            val regular: Font? = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, height / 30))
            graphics!!.setFont(regular!!)
            GDSettingsDialog.center(graphics, this.subtitle, x + width / 2, y + height / 7)
            var i: Int = 0
            while (i < this.cards.size) {
                val card: GDUpgradePicker.Card? = this.cards.get(i)
                val offset: Int = 2 + 4 * i
                val left: Int = x + this.bounds!![offset]
                val top: Int = y + this.bounds!![offset + 1]
                val w: Int = this.bounds!![offset + 2]
                val h: Int = this.bounds!![offset + 3]
                val center: Int = left + w / 2
                GDSettingsDialog.box(graphics, left, top, w, h, if (i == this.focused) 16777215 else card!!.color())
                GDSettingsDialog.box(graphics, left + 4, top + 4, w - 8, h - 8, if (i == this.focused) 3753333 else 2634323)
                GDSettingsDialog.text(graphics, "" + (i + 1) + "  " + card!!.rarity, left + 14, top + h / 10, card!!.color())
                GDSettingsDialog.center(graphics, card!!.badge, center, top + h / 4)
                graphics!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(11, Math.min(w / 10, h / 13)))!!)
                GDSettingsDialog.center(graphics, card!!.title, center, top + h * 2 / 5)
                graphics!!.setFont(regular!!)
                GDUpgradePicker.description(graphics, card!!.description, center, top + h * 11 / 20, w - 26)
                GDSettingsDialog.center(graphics, card!!.stat, center, top + h * 7 / 8)
                i++
            }
            val button: Int = this.bounds!!.size - 4
            GDSettingsDialog.box(graphics, x + this.bounds!![button], y + this.bounds!![button + 1], this.bounds!![button + 2], this.bounds!![button + 3], if (this.rerolls > 0) 3759504 else 4080467)
            GDSettingsDialog.center(graphics, this.rerollText + " (" + this.rerolls + ")", x + width / 2, y + this.bounds!![button + 1] + this.bounds!![button + 3] / 2)
        } finally {
            graphics!!.setFont(font!!)
            graphics!!.setColor(color)
        }
    }

}


