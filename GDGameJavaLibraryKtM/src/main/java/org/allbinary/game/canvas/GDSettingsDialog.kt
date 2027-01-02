
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import java.util.ArrayList
import javax.microedition.lcdui.Font
import org.allbinary.game.layer.GDGameLayer
import javax.microedition.lcdui.Graphics
import java.util.HashMap
import org.json.me.JSONObject

open class GDSettingsDialog : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDSettingsDialog = GDSettingsDialog(false, false, false, false, "", "", "", IntArray(0), arrayOfNulls<String>(0))

        private val SLIDER: Int = 0

        private val TOGGLE: Int = 1

        private val CHOICE: Int = 2

        private fun contains(bounds: IntArray?, offset: Int, x: Int, y: Int): Boolean {
            return x >= bounds!![offset] && y >= bounds!![offset + 1] && x < bounds!![offset] + bounds!![offset + 2] && y < bounds!![offset + 1] + bounds!![offset + 3]
        }

        fun box(g: Graphics?, left: Int, top: Int, w: Int, h: Int, color: Int) {
            if (w <= 0 || h <= 0) {
                return
            }
            g!!.setColor(-16777216 or color)
            if (w < 12 || h < 12) {
                g!!.fillRect(left, top, w, h)
                return
            }
            g!!.fillRect(left, top + 4, w, h - 8)
            g!!.fillRect(left + 1, top + 2, w - 2, 2)
            g!!.fillRect(left + 1, top + h - 4, w - 2, 2)
            g!!.fillRect(left + 2, top + 1, w - 4, 1)
            g!!.fillRect(left + 2, top + h - 2, w - 4, 1)
            g!!.fillRect(left + 4, top, w - 8, 1)
            g!!.fillRect(left + 4, top + h - 1, w - 8, 1)
        }

        fun text(g: Graphics?, label: String?, left: Int, middle: Int, color: Int) {
            g!!.setColor(-16777216 or color)
            g!!.drawString(label!!, left, middle - g!!.getFont()!!.getHeight() / 2, Graphics.TOP or Graphics.LEFT)
        }

        fun center(g: Graphics?, label: String?, x: Int, middle: Int) {
            GDSettingsDialog.text(g, label, x - g!!.getFont()!!.stringWidth(label) / 2, middle, 16777215)
        }

    }

    open class Values : java.lang.Object {
        constructor() : super()

        private val settings: HashMap<String?, GDSettingsDialog.Item?> = HashMap<String?, GDSettingsDialog.Item?>()

        internal var active: String? = ""

        private var client: AbeClientInformationInterface? = null

        open fun bind(client: AbeClientInformationInterface?) {
            this.client = client
        }

        open fun clear() {
            this.settings.clear()
            this.active = ""
        }

        internal fun register(state: GDInstructionState?, dialog: GDSettingsDialog?, item: GDSettingsDialog.Item?): GDSettingsDialog.Item? {
            this.active = dialog!!.storage
            val key: String = this.active + "/" + item!!.id
            if (this.settings.containsKey(key)) {
                return this.settings.get(key)
            }
            if (dialog!!.save && !this.active!!.isEmpty()) {
                val record: JSONObject? = state!!.load(this.active, this.client, true)
                if (record!!.has(item!!.id!!)) {
                    val entry: Any = record!!.get(item!!.id!!)
                    val number: Any = if (entry is JSONObject) (entry as JSONObject).get("value") else entry
                    item!!.assign(java.lang.Double.parseDouble(number.toString()))
                }
            }
            this.settings.put(key, item)
            return item
        }

        internal fun write(state: GDInstructionState?, dialog: GDSettingsDialog?, item: GDSettingsDialog.Item?) {
            this.active = dialog!!.storage
            if (dialog!!.save && !this.active!!.isEmpty()) {
                state!!.storeValue(this.active, state!!.load(this.active, this.client, false), item!!.id, item!!.value, this.client)
            }
        }

        open fun number(id: String?): Double {
            val key: String = this.active + "/" + id
            return if (this.settings.containsKey(key)) this.settings.get(key)!!.value else 0.0
        }

        open fun label(id: String?): String? {
            val key: String = this.active + "/" + id
            return if (this.settings.containsKey(key)) this.settings.get(key)!!.label() else ""
        }

    }

    open class Item : java.lang.Object {
        @JvmField var kind: Int = 0

        @JvmField var id: String? = null

        @JvmField var low: Double = 0.0

        @JvmField var high: Double = 0.0

        @JvmField var step: Double = 0.0

        @JvmField var initial: Double = 0.0

        @JvmField var choices: Array<String?>? = null

        @JvmField var suffix: String? = null

        @JvmField var value: Double = 0.0

        constructor(kind: Int, id: String?, low: Double, high: Double, step: Double, initial: Double, choices: Array<String?>?, suffix: String?) : super() {
            this.kind = kind
            this.id = id
            this.low = low
            this.high = Math.max(low, high)
            this.step = if (step > 0.0) step else 1.0
            this.initial = initial
            this.choices = choices
            this.suffix = suffix
            this.assign(initial)
        }

        open fun assign(requested: Double) {
            val snapped: Double = this.low + Math.round((requested - this.low) / this.step).toDouble() * this.step
            this.value = Math.max(this.low, Math.min(this.high, Math.round(snapped * 1000000.0).toDouble() / 1000000.0))
        }

        open fun label(): String? {
            if (this.kind == GDSettingsDialog.TOGGLE) {
                return if (this.value >= 0.5) "On" else "Off"
            }
            if (this.kind == GDSettingsDialog.CHOICE && this.choices!!.size > 0) {
                return (this.choices!![this.value.toInt()]!! as java.lang.String).trim()
            }
            return (if (this.value == this.value.toLong().toDouble()) java.lang.Long.toString(this.value.toLong()) else java.lang.Double.toString(this.value)) + this.suffix
        }

    }

    open class Row : java.lang.Object {
        @JvmField var item: GDSettingsDialog.Item? = null

        @JvmField var caption: String? = null

        @JvmField var category: String? = null

        @JvmField var description: String? = ""

        constructor(item: GDSettingsDialog.Item?, caption: String?, category: String?) : super() {
            this.item = item
            this.caption = caption
            this.category = category
        }

    }

    private var pause: Boolean = false

    private var freeze: Boolean = false

    private var save: Boolean = false

    private var closeOnEscape: Boolean = false

    private var title: String? = null

    private var storage: String? = null

    private var resetLabel: String? = null

    private var bounds: IntArray? = null

    private var buttons: Array<String?>? = null

    private val rows: ArrayList<GDSettingsDialog.Row?> = ArrayList<GDSettingsDialog.Row?>()

    private val categories: ArrayList<String?> = ArrayList<String?>()

    private var page: Int = 0

    private var selection: Int = 0

    private var first: Int = 0

    private var previousScale: Double = 1.0

    private var lastInput: Long = -1L

    private var changed: Long = -1L

    private var moved: Long = -1L

    private var closed: Long = -1L

    private var clicked: String? = ""

    constructor(pause: Boolean, freeze: Boolean, save: Boolean, closeOnEscape: Boolean, title: String?, storage: String?, resetLabel: String?, bounds: IntArray?, buttons: Array<String?>?) : super() {
        this.pause = pause
        this.freeze = freeze
        this.save = save
        this.closeOnEscape = closeOnEscape
        this.title = title
        this.storage = storage
        this.resetLabel = resetLabel
        this.bounds = bounds
        this.buttons = buttons
    }

    private fun add(state: GDInstructionState?, item: GDSettingsDialog.Item?, caption: String?, category: String?) {
        for (row in this.rows) {
            if (row!!.item!!.id!!.equals(item!!.id)) {
                return
            }
        }
        val shared: GDSettingsDialog.Item? = state!!.dialogs.register(state, this, item)
        this.rows.add(GDSettingsDialog.Row(shared, caption, category))
        if (!this.categories.contains(category)) {
            this.categories.add(category)
        }
    }

    open fun slider(state: GDInstructionState?, id: String?, label: String?, low: Double, high: Double, initial: Double, step: Double, suffix: String?, group: String?) {
        this.add(state, GDSettingsDialog.Item(GDSettingsDialog.SLIDER, id, low, high, step, initial, arrayOfNulls<String>(0), suffix), label, group)
    }

    open fun toggle(state: GDInstructionState?, id: String?, label: String?, on: Boolean, group: String?) {
        this.add(state, GDSettingsDialog.Item(GDSettingsDialog.TOGGLE, id, 0.0, 1.0, 1.0, (if (on) 1 else 0).toDouble(), arrayOfNulls<String>(0), ""), label, group)
    }

    open fun choice(state: GDInstructionState?, id: String?, label: String?, values: String?, initial: Int, group: String?) {
        val options: Array<String?> = (values!! as java.lang.String).split(",")
        this.add(state, GDSettingsDialog.Item(GDSettingsDialog.CHOICE, id, 0.0, (options.size - 1).toDouble(), 1.0, initial.toDouble(), options, ""), label, group)
    }

    open fun describe(id: String?, text: String?) {
        for (row in this.rows) {
            if (row!!.item!!.id!!.equals(id)) {
                row!!.description = text
            }
        }
    }

    open fun reset(layer: GDGameLayer?) {
        this.rows.clear()
        this.categories.clear()
        this.lastInput = -1L
        this.closed = -1L
        this.moved = -1L
        this.changed = -1L
        this.clicked = ""
        layer!!.setVisible(false)
    }

    open fun open(state: GDInstructionState?, layer: GDGameLayer?) {
        if (!layer!!.isVisible() && this.freeze) {
            this.previousScale = state!!.timeScale
            state!!.timeScale = 0.0
        }
        if (!this.pause) {
            state!!.dialogs.active = this.storage
        }
        this.page = 0
        this.selection = 0
        this.first = 0
        this.lastInput = state!!.frameIndex()
        this.closed = -1L
        this.clicked = ""
        layer!!.setVisible(true)
    }

    private fun close(state: GDInstructionState?, layer: GDGameLayer?) {
        if (this.freeze) {
            state!!.timeScale = this.previousScale
        }
        this.closed = state!!.frameIndex()
        layer!!.setVisible(false)
    }

    open fun page(): Int {
        return this.page
    }

    open fun rowCount(): Int {
        return this.rows.size
    }

    open fun wasClosed(frame: Long): Boolean {
        return this.closed == frame
    }

    open fun moved(frame: Long): Boolean {
        return this.moved == frame
    }

    open fun changed(frame: Long): Boolean {
        return this.changed == frame
    }

    open fun clicked(name: String?): Boolean {
        return !name!!.isEmpty() && this.clicked!!.equals(name, ignoreCase = true)
    }

    private fun count(): Int {
        if (this.pause) {
            return this.buttons!!.size
        }
        if (this.categories.isEmpty()) {
            return 0
        }
        var count: Int = 0
        val category: String? = this.categories.get(this.page)
        for (row in this.rows) {
            if (row!!.category!!.equals(category)) {
                count++
            }
        }
        return count
    }

    private fun row(index: Int): GDSettingsDialog.Row? {
        val category: String? = this.categories.get(this.page)
        var current: Int = 0
        for (row in this.rows) {
            if (row!!.category!!.equals(category) && current++ == index) {
                return row
            }
        }
        throw IndexOutOfBoundsException("Settings row " + index)
    }

    private fun capacity(): Int {
        if (this.pause) {
            return this.buttons!!.size
        }
        return Math.max(1, (this.bounds!![22] + this.bounds!![2]) / (this.bounds!![6] + this.bounds!![2]))
    }

    private fun top(index: Int): Int {
        return this.bounds!![4] + (index - this.first) * (this.bounds!![6] + this.bounds!![2])
    }

    private fun adjust(state: GDInstructionState?, item: GDSettingsDialog.Item?, desired: Double) {
        val previous: Double = item!!.value
        item!!.assign(desired)
        if (previous != item!!.value) {
            this.changed = state!!.frameIndex()
            state!!.dialogs.write(state, this, item)
        }
    }

    private fun select(state: GDInstructionState?, index: Int) {
        if (this.selection != index) {
            this.moved = state!!.frameIndex()
        }
        this.selection = index
        this.first = Math.max(0, Math.min(this.first, index))
        if (index >= this.first + this.capacity()) {
            this.first = index - this.capacity() + 1
        }
    }

    open fun input(state: GDInstructionState?, layer: GDGameLayer?) {
        val frame: Long = state!!.frameIndex()
        if (this.lastInput == frame) {
            return
        }
        this.lastInput = frame
        this.clicked = ""
        if (!layer!!.isVisible()) {
            return
        }
        val px: Int = state!!.dialogCoordinate(layer, true)
        val py: Int = state!!.dialogCoordinate(layer, false)
        if (this.closeOnEscape && state!!.justPressed("Escape") || !this.pause && GDSettingsDialog.contains(this.bounds, 11, px, py)) {
            this.close(state, layer)
            return
        }
        if (!this.pause) {
            if (GDSettingsDialog.contains(this.bounds, 15, px, py)) {
                for (row in this.rows) {
                    this.adjust(state, row!!.item, row!!.item!!.initial)
                }
                return
            }
            if (this.categories.size > 1 && py >= this.bounds!![8] && py < this.bounds!![8] + this.bounds!![10] && px >= this.bounds!![7]) {
                val requested: Int = (px - this.bounds!![7]) / (this.bounds!![9] + this.bounds!![2])
                if (requested < this.categories.size && requested != this.page) {
                    this.page = requested
                    this.first = 0
                    this.selection = 0
                    this.moved = frame
                }
                return
            }
        }
        val count: Int = this.count()
        if (count == 0) {
            return
        }
        if (state!!.justPressed("Up") || state!!.justPressed("w")) {
            this.select(state, (this.selection + count - 1) % count)
        }
        if (state!!.justPressed("Down") || state!!.justPressed("s")) {
            this.select(state, (this.selection + 1) % count)
        }
        val left: Int = this.bounds!![3]
        val width: Int = this.bounds!![5]
        var hit: Boolean = false
        if (px >= left && px < left + width) {
            var i: Int = this.first
            while (i < Math.min(count, this.first + this.capacity())) {
                if (py >= this.top(i) && py < this.top(i) + this.bounds!![6]) {
                    this.select(state, i)
                    hit = true
                    break
                }
                i++
            }
        }
        val confirm: Boolean = state!!.justPressed("Return") || state!!.justPressed("Space")
        if (this.pause) {
            if (hit || confirm) {
                this.clicked = this.buttons!![this.selection]
                this.close(state, layer)
            }
            return
        }
        val previous: Boolean = state!!.justPressed("Left") || state!!.justPressed("a")
        val next: Boolean = state!!.justPressed("Right") || state!!.justPressed("d")
        if (!hit && !previous && !next && !confirm) {
            return
        }
        val item: GDSettingsDialog.Item? = this.row(this.selection)!!.item
        if (item!!.kind == GDSettingsDialog.TOGGLE) {
            this.adjust(state, item, (if (item!!.value >= 0.5) 0 else 1).toDouble())
        } else if (item!!.kind == GDSettingsDialog.CHOICE) {
            val step: Int = if (previous || hit && px < left + width * 3 / 5) -1 else 1
            val size: Int = item!!.choices!!.size
            if (size > 0) {
                this.adjust(state, item, ((item!!.value.toInt() + size + step) % size).toDouble())
            }
        } else if (hit) {
            val sliderLeft: Int = left + width / 2
            val fraction: Double = (px - sliderLeft).toDouble() / Math.max(1, width / 2 - 100).toDouble()
            this.adjust(state, item, item!!.low + (item!!.high - item!!.low) * Math.max(0.0, Math.min(1.0, fraction)))
        } else if (!confirm) {
            this.adjust(state, item, item!!.value + (if (previous) -item!!.step else item!!.step))
        }
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int) {
        val original: Font? = graphics!!.getFont()
        val color: Int = graphics!!.getColor()
        val width: Int = this.bounds!![0]
        val height: Int = this.bounds!![1]
        val accent: Int = if (this.pause) 10049978 else 3239599
        try {
            GDSettingsDialog.box(graphics, x + 16, y + 16, width - 32, height - 32, 1517120)
            graphics!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30)!!)
            GDSettingsDialog.center(graphics, this.title, x + width / 2, y + 58)
            graphics!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22)!!)
            if (!this.pause) {
                GDSettingsDialog.box(graphics, x + this.bounds!![11], y + this.bounds!![12], this.bounds!![13], this.bounds!![14], 9779812)
                GDSettingsDialog.center(graphics, "X", x + this.bounds!![11] + this.bounds!![13] / 2, y + this.bounds!![12] + this.bounds!![14] / 2)
                if (this.categories.size > 1) {
                    var i: Int = 0
                    while (i < this.categories.size) {
                        val left: Int = x + this.bounds!![7] + i * (this.bounds!![9] + this.bounds!![2])
                        GDSettingsDialog.box(graphics, left, y + this.bounds!![8], this.bounds!![9], this.bounds!![10], if (i == this.page) accent else 3295075)
                        GDSettingsDialog.center(graphics, this.categories.get(i), left + this.bounds!![9] / 2, y + this.bounds!![8] + this.bounds!![10] / 2)
                        i++
                    }
                }
                GDSettingsDialog.box(graphics, x + this.bounds!![15], y + this.bounds!![16], this.bounds!![17], this.bounds!![18], 8406630)
                GDSettingsDialog.center(graphics, this.resetLabel, x + this.bounds!![15] + this.bounds!![17] / 2, y + this.bounds!![16] + this.bounds!![18] / 2)
                if (this.count() > 0 && !this.row(this.selection)!!.description!!.isEmpty() && width > 700) {
                    graphics!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18)!!)
                    GDSettingsDialog.text(graphics, this.row(this.selection)!!.description, x + this.bounds!![15] + this.bounds!![17] + 14, y + this.bounds!![16] + this.bounds!![18] / 2, 12307940)
                    graphics!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22)!!)
                }
            }
            val left_1: Int = x + this.bounds!![3]
            val w: Int = this.bounds!![5]
            val h: Int = this.bounds!![6]
            var i_1: Int = this.first
            while (i_1 < Math.min(this.count(), this.first + this.capacity())) {
                val top: Int = y + this.top(i_1)
                val middle: Int = top + h / 2
                GDSettingsDialog.box(graphics, left_1, top, w, h, if (i_1 == this.selection) accent else 2769246)
                if (this.pause) {
                    GDSettingsDialog.center(graphics, this.buttons!![i_1], left_1 + w / 2, middle)
                } else {
                    val row: GDSettingsDialog.Row? = this.row(i_1)
                    val item: GDSettingsDialog.Item? = row!!.item
                    GDSettingsDialog.text(graphics, row!!.caption, left_1 + 16, middle, 16777215)
                    if (item!!.kind == GDSettingsDialog.SLIDER) {
                        val track: Int = left_1 + w / 2
                        val range: Int = w / 2 - 100
                        val fill: Int = Math.round(range.toDouble() * (item!!.value - item!!.low) / Math.max(1.0E-6, item!!.high - item!!.low)).toInt()
                        GDSettingsDialog.box(graphics, track, middle - 4, range, 8, 1055787)
                        if (fill > 0) {
                            GDSettingsDialog.box(graphics, track, middle - 4, fill, 8, 8968685)
                        }
                        graphics!!.setColor(-1)
                        graphics!!.fillArc(track + fill - 8, middle - 8, 16, 16, 0, 360)
                        GDSettingsDialog.center(graphics, item!!.label(), left_1 + w - 51, middle)
                    } else if (item!!.kind == GDSettingsDialog.TOGGLE) {
                        GDSettingsDialog.box(graphics, left_1 + w - 108, top + 14, 90, h - 28, if (item!!.value >= 0.5) 2521432 else 5464185)
                        GDSettingsDialog.center(graphics, item!!.label(), left_1 + w - 63, middle)
                    } else {
                        GDSettingsDialog.center(graphics, "<  " + item!!.label() + "  >", left_1 + 3 * w / 4, middle)
                    }
                }
                i_1++
            }
        } finally {
            graphics!!.setFont(original!!)
            graphics!!.setColor(color)
        }
    }

}


