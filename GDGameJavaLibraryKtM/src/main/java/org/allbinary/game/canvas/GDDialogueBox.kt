
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import javax.microedition.lcdui.Font
import org.allbinary.game.layer.GDGameLayer
import javax.microedition.lcdui.Graphics

open class GDDialogueBox : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDDialogueBox = GDDialogueBox(0.0, false, false, false, false, false, false, false, "", 0, IntArray(0))

        private val WIDTH: Int = 0

        private val HEIGHT: Int = 1

        private val BODY_LEFT: Int = 2

        private val BODY_TOP: Int = 3

        private val BODY_WIDTH: Int = 4

        private val FULL_LEFT: Int = 5

        private val BUTTON_WIDTH: Int = 6

        private val BUTTON_HEIGHT: Int = 7

        private val SIDE_MARGIN: Int = 8

        private val MINIMUM_WIDTH: Int = 9

        private val GAP: Int = 10

    }

    open class Line : java.lang.Object {
        internal var speaker: String? = null

        internal var body: String? = null

        internal var portrait: String? = null

        constructor(speaker: String?, body: String?, portrait: String?) : super() {
            this.speaker = speaker
            this.body = body
            this.portrait = portrait
        }

    }

    private val lines: ArrayList<GDDialogueBox.Line?> = ArrayList<GDDialogueBox.Line?>()

    private val ids: ArrayList<String?> = ArrayList<String?>()

    private val labels: ArrayList<String?> = ArrayList<String?>()

    private val starts: ArrayList<Int?> = ArrayList<Int?>()

    private val ends: ArrayList<Int?> = ArrayList<Int?>()

    private var initialSpeed: Double = 0.0

    private var openOnAdd: Boolean = false

    private var anywhere: Boolean = false

    private var initialPause: Boolean = false

    private var escape: Boolean = false

    private var initialPortrait: Boolean = false

    private var closeAtEnd: Boolean = false

    private var controls: Boolean = false

    private var widthMode: String? = null

    private var spacing: Int = 0

    private var style: IntArray? = null

    private var bounds: IntArray? = IntArray(0)

    private var current: Int = 0

    private var focused: Int = 0

    private var speed: Double = 0.0

    private var revealed: Double = 0.0

    private var priorScale: Double = 1.0

    private var open: Boolean = false

    private var pause: Boolean = false

    private var portrait: Boolean = false

    private var pendingClose: Boolean = false

    private var layoutDirty: Boolean = false

    private var picked: String? = ""

    private var inputFrame: Long = -1L

    private var openedFrame: Long = -1L

    private var pickedFrame: Long = -1L

    private var advancedFrame: Long = -1L

    private var typedFrame: Long = -1L

    private var finishedFrame: Long = -1L

    constructor(speed: Double, openOnAdd: Boolean, anywhere: Boolean, pause: Boolean, escape: Boolean, portrait: Boolean, closeAtEnd: Boolean, controls: Boolean, widthMode: String?, spacing: Int, style: IntArray?) : super() {
        this.initialSpeed = speed
        this.openOnAdd = openOnAdd
        this.anywhere = anywhere
        this.initialPause = pause
        this.escape = escape
        this.initialPortrait = portrait
        this.closeAtEnd = closeAtEnd
        this.controls = controls
        this.widthMode = widthMode
        this.spacing = spacing
        this.style = style
        this.reset()
    }

    open fun reset() {
        this.clear()
        this.open = false
        this.pause = this.initialPause
        this.portrait = this.initialPortrait
        this.speed = this.initialSpeed
        this.inputFrame = -1L
        this.openedFrame = -1L
        this.pickedFrame = -1L
        this.finishedFrame = -1L
        this.advancedFrame = -1L
        this.typedFrame = -1L
        this.picked = ""
    }

    open fun clear() {
        this.lines.clear()
        this.ids.clear()
        this.labels.clear()
        this.current = 0
        this.focused = 0
        this.revealed = 0.0
        this.layoutDirty = true
        this.bounds = IntArray(0)
    }

    open fun setPause(state: GDInstructionState?, pause: Boolean) {
        if (this.open && this.pause != pause) {
            if (pause) {
                this.priorScale = state!!.timeScale
                state!!.timeScale = 0.0
            } else {
                state!!.timeScale = this.priorScale
            }
        }
        this.pause = pause
    }

    open fun setPortrait(portrait: Boolean) {
        this.portrait = portrait
        this.layoutDirty = true
    }

    open fun setSpeed(speed: Double) {
        this.speed = speed
        if (speed <= 0.0) {
            this.skip()
        }
    }

    open fun open(state: GDInstructionState?) {
        if (!this.open && this.pause) {
            this.priorScale = state!!.timeScale
            state!!.timeScale = 0.0
        }
        this.open = true
        this.openedFrame = state!!.frameIndex()
        this.inputFrame = this.openedFrame
        this.pendingClose = false
        this.current = 0
        this.loadLine()
    }

    open fun close(state: GDInstructionState?) {
        if (this.open && this.pause) {
            state!!.timeScale = this.priorScale
        }
        this.open = false
        this.pendingClose = false
    }

    open fun addLine(state: GDInstructionState?, speaker: String?, body: String?, portrait: String?, replace: Boolean) {
        if (replace) {
            this.clear()
        }
        this.lines.add(GDDialogueBox.Line(speaker, body, portrait))
        this.pendingClose = false
        if (!this.open && (this.openOnAdd || replace)) {
            this.open(state)
        } else if (this.lines.size == 1) {
            this.loadLine()
        }
    }

    open fun addChoice(id: String?, label: String?) {
        this.ids.add(id)
        this.labels.add(label)
        this.layoutDirty = true
    }

    private fun loadLine() {
        this.focused = 0
        this.revealed = 0.0
        this.layoutDirty = true
        if (this.speed <= 0.0) {
            this.skip()
        }
    }

    open fun skip() {
        if (this.current < this.lines.size) {
            this.revealed = this.lines.get(this.current)!!.body!!.length.toDouble()
        }
    }

    open fun typing(): Boolean {
        return this.open && this.current < this.lines.size && this.revealed < this.lines.get(this.current)!!.body!!.length.toDouble()
    }

    open fun waiting(): Boolean {
        return this.open && !this.typing() && this.current + 1 == this.lines.size && !this.ids.isEmpty()
    }

    open fun isOpen(): Boolean {
        return this.open
    }

    open fun finished(frame: Long): Boolean {
        return this.finishedFrame == frame
    }

    open fun advanced(frame: Long): Boolean {
        return this.advancedFrame == frame
    }

    open fun typed(frame: Long): Boolean {
        return this.typedFrame == frame
    }

    open fun chose(frame: Long): Boolean {
        return this.pickedFrame == frame
    }

    open fun picked(frame: Long): String? {
        return if (this.chose(frame)) this.picked else ""
    }

    open fun focusedChoice(): String? {
        return if (this.waiting()) this.ids.get(this.focused) else ""
    }

    open fun speaker(): String? {
        return if (this.lines.isEmpty()) "" else this.lines.get(this.current)!!.speaker
    }

    open fun portrait(): String? {
        return if (this.lines.isEmpty()) "" else this.lines.get(this.current)!!.portrait
    }

    open fun lineIndex(): Int {
        return this.current
    }

    open fun lineCount(): Int {
        return this.lines.size
    }

    open fun advance(state: GDInstructionState?) {
        if (!this.open || this.lines.isEmpty()) {
            return
        }
        if (this.typing()) {
            this.skip()
        } else if (this.waiting()) {
            this.picked = this.ids.get(this.focused)
            this.pickedFrame = state!!.frameIndex()
            this.clear()
            this.pendingClose = this.closeAtEnd
        } else if (this.current + 1 < this.lines.size) {
            this.current++
            this.advancedFrame = state!!.frameIndex()
            this.loadLine()
        } else {
            this.finishedFrame = state!!.frameIndex()
            this.clear()
            if (this.closeAtEnd) {
                this.close(state)
            }
        }
    }

    open fun input(state: GDInstructionState?, layer: GDGameLayer?) {
        val frame: Long = state!!.frameIndex()
        if (!this.open || this.inputFrame == frame) {
            return
        }
        this.inputFrame = frame
        if (this.pendingClose) {
            this.close(state)
            return
        }
        if (this.typing()) {
            val before: Int = this.revealed.toInt()
            this.revealed = Math.min(this.lines.get(this.current)!!.body!!.length.toDouble(), this.revealed + this.speed * state!!.dialogueDelta)
            if (this.revealed.toInt() > before) {
                this.typedFrame = frame
            }
        }
        if (!this.controls || !layer!!.isVisible() || !state!!.layerVisible(layer!!.gdObject.gdLayerName) || frame - this.openedFrame < 2L) {
            return
        }
        if (this.escape && state!!.justPressed("Escape")) {
            this.close(state)
            return
        }
        if (this.waiting()) {
            if (this.bounds!!.size != 2 + 4 * this.ids.size) {
                this.choiceBounds(layer!!.getYP(), IntArray(0))
            }
            val hit: Int = state!!.titleHit(layer, this.bounds)
            if (hit >= 0) {
                this.focused = hit
                this.advance(state)
                return
            }
            if (state!!.justPressed("Up") || state!!.justPressed("w")) {
                this.focused = (this.focused + this.ids.size - 1) % this.ids.size
            } else if (state!!.justPressed("Down") || state!!.justPressed("s")) {
                this.focused = (this.focused + 1) % this.ids.size
            }
        } else if (if (this.anywhere) state!!.hasDialogueClick() else state!!.clicked(layer)) {
            this.advance(state)
            return
        }
        if (state!!.justPressed("Space") || state!!.justPressed("Return")) {
            this.advance(state)
        }
    }

    private fun choiceBounds(originY: Int, measured: IntArray?) {
        val width: Int = this.style!![GDDialogueBox.WIDTH]
        val height: Int = this.style!![GDDialogueBox.HEIGHT]
        val margin: Int = this.style!![GDDialogueBox.SIDE_MARGIN]
        val h: Int = this.style!![GDDialogueBox.BUTTON_HEIGHT]
        val stack: Int = this.ids.size * (h + this.spacing) - this.spacing
        val gap: Int = this.style!![GDDialogueBox.GAP]
        val top: Int = if (originY >= stack + gap + 8) -stack - gap else height + gap
        val shape: IntArray = IntArray(2 + 4 * this.ids.size)
        shape[0] = width
        shape[1] = height
        var widest: Int = 0
        for (label in measured!!) {
            widest = Math.max(widest, label)
        }
        var i: Int = 0
        while (i < this.ids.size) {
            var w: Int = this.style!![GDDialogueBox.BUTTON_WIDTH]
            if (i < measured!!.size && this.widthMode!!.startsWith("Fit to")) {
                val text: Int = if (this.widthMode!!.equals("Fit to each label")) measured!![i] else widest
                w = Math.min(width - 2 * margin, Math.max(this.style!![GDDialogueBox.MINIMUM_WIDTH], text + h))
            }
            val start: Int = 2 + i * 4
            shape[start] = width - margin - w
            shape[start + 1] = top + i * (h + this.spacing)
            shape[start + 2] = w
            shape[start + 3] = h
            i++
        }
        this.bounds = shape
    }

    private fun layoutBodyText(text: String?, font: Font?, width: Int) {
        this.starts.clear()
        this.ends.clear()
        var first: Int = 0
        while (first < text!!.length) {
            var end: Int = first
            var space: Int = -1
            while (end < text!!.length && text!![end].code != 10) {
                if (end > first && font!!.stringWidth(text!!.substring(first, end + 1)) > width) {
                    break
                }
                if (text!![end].code == 32) {
                    space = end
                }
                end++
            }
            if (end < text!!.length && text!![end].code != 10 && space > first) {
                end = space
            }
            this.starts.add(first)
            this.ends.add(end)
            first = end
            while (first < text!!.length && text!![first].code == 32) {
                first++
            }
            if (first < text!!.length && text!![first].code == 10) {
                first++
            }
        }
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int, width: Int, height: Int) {
        if (!this.open || this.lines.isEmpty() || width <= 0 || height <= 0) {
            return
        }
        val line: GDDialogueBox.Line? = this.lines.get(this.current)
        val previous: Font? = graphics!!.getFont()
        val color: Int = graphics!!.getColor()
        val sx: Double = width.toDouble() / this.style!![GDDialogueBox.WIDTH].toDouble()
        val sy: Double = height.toDouble() / this.style!![GDDialogueBox.HEIGHT].toDouble()
        val hasPortrait: Boolean = this.portrait && !line!!.portrait!!.isEmpty() && this.style!![GDDialogueBox.FULL_LEFT] < this.style!![GDDialogueBox.BODY_LEFT]
        val left: Int = if (hasPortrait) this.style!![GDDialogueBox.BODY_LEFT] else this.style!![GDDialogueBox.FULL_LEFT]
        val textWidth: Int = Math.max(1, ((this.style!![GDDialogueBox.BODY_WIDTH] + this.style!![GDDialogueBox.BODY_LEFT] - left).toDouble() * sx).toInt())
        val top: Int = y + (this.style!![GDDialogueBox.BODY_TOP].toDouble() * sy).toInt()
        val accent: Int = if (this.style!![GDDialogueBox.WIDTH] > 800) 2712657 else 2384257
        try {
            val normal: Font? = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, height / 11))
            val bold: Font? = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(10, height / 11))
            if (this.layoutDirty) {
                this.layoutBodyText(line!!.body, normal, textWidth)
                val widths: IntArray = IntArray(this.labels.size)
                var i: Int = 0
                while (i < widths.size) {
                    widths[i] = Math.ceil(bold!!.stringWidth(this.labels.get(i)).toDouble() / sx).toInt()
                    i++
                }
                this.choiceBounds((y.toDouble() / sy).toInt(), widths)
                this.layoutDirty = false
            }
            GDSettingsDialog.box(graphics, x, y + height / 8, width, height * 7 / 8, accent)
            GDSettingsDialog.box(graphics, x + 4, y + height / 8 + 4, width - 8, height * 7 / 8 - 8, 1450808)
            graphics!!.setFont(bold!!)
            if (!line!!.speaker!!.isEmpty()) {
                val plate: Int = Math.min(width * 4 / 5, Math.max(width / 4, bold!!.stringWidth(line!!.speaker) + 40))
                GDSettingsDialog.box(graphics, x + width / 16, y, plate, height / 4, accent)
                GDSettingsDialog.center(graphics, line!!.speaker, x + width / 16 + plate / 2, y + height / 8)
            }
            if (hasPortrait) {
                val inset: Int = x + (this.style!![GDDialogueBox.FULL_LEFT].toDouble() * sx).toInt()
                val size: Int = ((left - this.style!![GDDialogueBox.FULL_LEFT]).toDouble() * sx).toInt() - 14
                GDSettingsDialog.box(graphics, inset, top, size, size, accent)
                GDSettingsDialog.center(graphics, line!!.portrait, inset + size / 2, top + size / 2)
            }
            graphics!!.setFont(normal!!)
            var i_1: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i_1++
                }
                if (!(i_1 < this.starts.size)) {
                    break
                }
                val start: Int = this.starts.get(i_1)!!
                val end: Int = Math.min(this.ends.get(i_1)!!, this.revealed.toInt())
                if (end <= start) {
                    continue
                }
                GDSettingsDialog.text(graphics, line!!.body!!.substring(start, end), x + (left.toDouble() * sx).toInt(), top + i_1 * normal!!.getHeight() + normal!!.getHeight() / 2, 16777215)
            }
            if (this.waiting()) {
                graphics!!.setFont(bold!!)
                var i_2: Int = 0
                while (i_2 < this.ids.size) {
                    val start_1: Int = 2 + 4 * i_2
                    val bx: Int = x + (this.bounds!![start_1].toDouble() * sx).toInt()
                    val by: Int = y + (this.bounds!![start_1 + 1].toDouble() * sy).toInt()
                    val w: Int = (this.bounds!![start_1 + 2].toDouble() * sx).toInt()
                    val h: Int = (this.bounds!![start_1 + 3].toDouble() * sy).toInt()
                    GDSettingsDialog.box(graphics, bx, by, w, h, if (i_2 == this.focused) 9198374 else accent)
                    GDSettingsDialog.center(graphics, this.labels.get(i_2), bx + w / 2, by + h / 2)
                    i_2++
                }
            } else if (!this.typing()) {
                GDSettingsDialog.text(graphics, ">", x + width - 46, y + height - 34, 16768132)
            }
        } finally {
            graphics!!.setFont(previous!!)
            graphics!!.setColor(color)
        }
    }

}


