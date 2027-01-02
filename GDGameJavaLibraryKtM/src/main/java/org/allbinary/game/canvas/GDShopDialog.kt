
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import javax.microedition.lcdui.Font
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layer.GDWorldImage
import javax.microedition.lcdui.Graphics
import java.util.HashMap
import org.json.me.JSONObject

open class GDShopDialog : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDShopDialog = GDShopDialog("", false, false, IntArray(0))

        fun paintNotice(g: Graphics?, x: Int, y: Int, message: String?) {
            val font: Font? = g!!.getFont()
            val color: Int = g!!.getColor()
            try {
                g!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26)!!)
                val w: Int = g!!.getFont()!!.stringWidth(message) + 22
                GDSettingsDialog.box(g, x - w / 2, y - 20, w, 40, 1586510)
                GDSettingsDialog.center(g, message, x, y)
            } finally {
                g!!.setFont(font!!)
                g!!.setColor(color)
            }
        }

    }

    open class Item : java.lang.Object {
        @JvmField var id: String? = null

        @JvmField var title: String? = null

        @JvmField var description: String? = null

        @JvmField var icon: String? = null

        @JvmField var category: String? = null

        @JvmField var base: Int = 0

        @JvmField var currency: String? = "Coins"

        @JvmField var lockReason: String? = ""

        @JvmField var multiplier: Double = 1.0

        @JvmField var level: Int = 0

        @JvmField var max: Int = 1

        @JvmField var equip: Boolean = false

        @JvmField var locked: Boolean = false

        constructor(id: String?, title: String?, description: String?, price: Int, icon: String?, category: String?) : super() {
            this.id = id
            this.title = title
            this.description = description
            this.base = Math.max(0, price)
            this.icon = icon
            this.category = category
        }

        open fun price(): Int {
            return Math.min(java.lang.Integer.MAX_VALUE.toLong(), Math.round(this.base.toDouble() * Math.pow(this.multiplier, this.level.toDouble()))).toInt()
        }

        open fun maxed(): Boolean {
            return this.max > 0 && this.level >= this.max
        }

    }

    private val items: ArrayList<GDShopDialog.Item?> = ArrayList<GDShopDialog.Item?>()

    private val groups: ArrayList<String?> = ArrayList<String?>()

    private val byId: HashMap<String?, GDShopDialog.Item?> = HashMap<String?, GDShopDialog.Item?>()

    private val equipped: HashMap<String?, String?> = HashMap<String?, String?>()

    private val balances: HashMap<String?, Int?> = HashMap<String?, Int?>()

    private val icons: HashMap<String?, Array<GDWorldImage?>?> = HashMap<String?, Array<GDWorldImage?>?>()

    private var bounds: IntArray? = null

    private var title: String? = null

    private var counter: Boolean = false

    private var autoEquip: Boolean = false

    private var page: Int = 0

    private var offset: Int = 0

    private var amount: Int = 0

    private var last: Long = -1L

    private var closed: Long = -1L

    private var bought: String? = ""

    private var failure: String? = ""

    constructor(title: String?, counter: Boolean, autoEquip: Boolean, bounds: IntArray?) : super() {
        this.title = title
        this.counter = counter
        this.autoEquip = autoEquip
        this.bounds = bounds
    }

    open fun icon(key: String?, texture: Array<GDWorldImage?>?) {
        this.icons.put(key, texture)
    }

    open fun money(currency: String?): Int {
        return this.balances.getOrDefault(currency, 0)!!
    }

    open fun amount(): Int {
        return this.amount
    }

    open fun count(): Int {
        return this.items.size
    }

    open fun level(id: String?): Int {
        return if (this.byId.containsKey(id)) this.byId.get(id)!!.level else 0
    }

    open fun image(id: String?): String? {
        return if (this.byId.containsKey(id)) this.byId.get(id)!!.icon else ""
    }

    open fun equipped(group: String?): String? {
        return this.equipped.getOrDefault(group, "")
    }

    open fun failure(): String? {
        return this.failure
    }

    open fun bought(): String? {
        return this.bought
    }

    open fun closed(frame: Long): Boolean {
        return this.closed == frame
    }

    open fun known(id: String?): Boolean {
        return this.byId.containsKey(id)
    }

    open fun item(id: String?): GDShopDialog.Item? {
        return this.byId.get(id)
    }

    open fun money(currency: String?, total: Int) {
        this.balances.put(currency, Math.max(0, total))
    }

    open fun amount(total: Int) {
        this.amount = Math.max(0, total)
    }

    open fun reset(layer: GDGameLayer?) {
        this.items.clear()
        this.groups.clear()
        this.byId.clear()
        this.equipped.clear()
        this.balances.clear()
        this.amount = 0
        this.closed = -1L
        this.last = -1L
        this.bought = ""
        this.failure = ""
        layer!!.setVisible(this.counter)
    }

    open fun add(id: String?, title: String?, description: String?, price: Int, icon: String?, category: String?) {
        if (id!!.isEmpty() || this.byId.containsKey(id)) {
            return
        }
        val item: GDShopDialog.Item = GDShopDialog.Item(id, title, description, price, icon, category)
        this.items.add(item)
        this.byId.put(id, item)
        if (!this.groups.contains(category)) {
            this.groups.add(category)
        }
    }

    open fun equip(item: GDShopDialog.Item?) {
        if (item!!.equip && item!!.level > 0) {
            this.equipped.put(item!!.category, item!!.id)
        }
    }

    open fun save(): String? {
        val data: JSONObject = JSONObject()
        for (item in this.items) {
            if (item!!.level <= 0) {
                continue
            }
            val state: JSONObject = JSONObject()
            state.put("level", item!!.level)
            state.put("equipped", item!!.id!!.equals(this.equipped(item!!.category)))
            data.put(item!!.id!!, state)
        }
        return data.toString()
    }

    open fun load(saved: String?) {
        if (saved!!.isEmpty()) {
            return
        }
        val data: JSONObject = JSONObject(saved!!)
        for (item in this.items) {
            if (!data.has(item!!.id!!)) {
                continue
            }
            val fields: JSONObject = data.getJSONObject(item!!.id!!)
            item!!.level = Math.max(0, fields.getInt("level"))
            if (fields.getBoolean("equipped")) {
                this.equip(item)
            }
        }
    }

    open fun open(layer: GDGameLayer?, frame: Long) {
        this.page = 0
        this.offset = 0
        this.bought = ""
        this.failure = ""
        this.last = frame
        this.closed = -1L
        layer!!.setVisible(true)
    }

    private fun spendTokens(item: GDShopDialog.Item?) {
        if (item!!.locked) {
            this.failure = "Locked"
            return
        }
        if (item!!.maxed()) {
            if (item!!.equip) {
                this.equip(item)
            } else {
                this.failure = "MaxLevel"
            }
            return
        }
        val funds: Int = this.money(item!!.currency)
        val price: Int = item!!.price()
        if (funds < price) {
            this.failure = "NotEnoughMoney"
            return
        }
        this.money(item!!.currency, funds - price)
        item!!.level++
        if (this.autoEquip) {
            this.equip(item)
        }
        this.bought = item!!.id
    }

    private fun current(item: GDShopDialog.Item?): Boolean {
        return this.groups.isEmpty() || this.groups.get(this.page)!!.equals(item!!.category)
    }

    private fun columns(): Int {
        return Math.max(1, this.bounds!![2])
    }

    private fun rowHeight(): Int {
        return if (this.columns() > 1) Math.min(this.bounds!![8], (this.bounds!![20] - this.bounds!![3]) / 2) else this.bounds!![8]
    }

    private fun capacity(): Int {
        return this.columns() * Math.max(1, (this.bounds!![20] + this.bounds!![3]) / (this.rowHeight() + this.bounds!![3]))
    }

    private fun left(index: Int): Int {
        return this.bounds!![5] + index % this.columns() * (this.bounds!![7] + this.bounds!![4])
    }

    private fun top(index: Int): Int {
        return this.bounds!![6] + index / this.columns() * (this.rowHeight() + this.bounds!![3])
    }

    private fun visibleCount(): Int {
        var size: Int = 0
        for (item in this.items) {
            if (this.current(item)) {
                size++
            }
        }
        return size
    }

    open fun input(state: GDInstructionState?, layer: GDGameLayer?) {
        if (this.counter || this.last == state!!.frameIndex()) {
            return
        }
        this.last = state!!.frameIndex()
        this.bought = ""
        this.failure = ""
        if (!layer!!.isVisible()) {
            return
        }
        val x: Int = state!!.dialogCoordinate(layer, true)
        val y: Int = state!!.dialogCoordinate(layer, false)
        if (state!!.justPressed("Escape") || x >= this.bounds!![13] && x < this.bounds!![13] + this.bounds!![15] && y >= this.bounds!![14] && y < this.bounds!![14] + this.bounds!![16]) {
            this.closed = this.last
            layer!!.setVisible(false)
            return
        }
        if (this.groups.size > 1 && x >= this.bounds!![9] && y >= this.bounds!![10] && y < this.bounds!![10] + this.bounds!![12]) {
            val tab: Int = (x - this.bounds!![9]) / (this.bounds!![11] + this.bounds!![4])
            if (tab < this.groups.size) {
                this.page = tab
                this.offset = 0
            }
            return
        }
        val size: Int = this.visibleCount()
        if (size > this.capacity()) {
            val edge: Boolean = x >= this.bounds!![0] - 66 && x < this.bounds!![0] && y >= this.bounds!![6]
            if (state!!.justPressed("Up") || edge && y < this.bounds!![1] / 2) {
                this.offset = Math.max(0, this.offset - this.columns())
                return
            }
            if (state!!.justPressed("Down") || edge) {
                if (this.offset + this.capacity() < size) {
                    this.offset += this.columns()
                }
                return
            }
        }
        if (x < 0 || y < 0) {
            return
        }
        var available: Int = 0
        for (item in this.items) {
            if (!this.current(item)) {
                continue
            }
            val index: Int = available++ - this.offset
            if (index < 0) {
                continue
            }
            if (index >= this.capacity()) {
                break
            }
            val left: Int = this.left(index)
            val top: Int = this.top(index)
            if (x >= left && x < left + this.bounds!![7] && y >= top && y < top + this.rowHeight()) {
                this.spendTokens(item)
                return
            }
        }
    }

    private fun glyph(g: Graphics?, key: String?, x: Int, y: Int, size: Int) {
        if (this.icons.containsKey(key)) {
            this.icons.get(key)!![0]!!.draw(g, x, y, 0, size, size)
        }
    }

    private fun paintRow(g: Graphics?, item: GDShopDialog.Item?, left: Int, top: Int) {
        val w: Int = this.bounds!![7]
        val h: Int = this.rowHeight()
        GDSettingsDialog.box(g, left, top, w, h, if (item!!.locked) 5258068 else 2637662)
        val state: String? = if (item!!.locked) item!!.lockReason else if (item!!.maxed()) if (item!!.id!!.equals(this.equipped(item!!.category))) "Equipped" else if (item!!.equip) "Equip" else "Owned" else "" + item!!.price() + " " + item!!.currency
        if (this.columns() == 1) {
            this.glyph(g, item!!.icon, left + 14, top + (h - 54) / 2, 54)
            GDSettingsDialog.text(g, item!!.title + (if (item!!.max > 1) "   " + item!!.level + "/" + item!!.max else ""), left + 86, top + h / 3, 16777215)
            GDSettingsDialog.text(g, item!!.description, left + 86, top + 2 * h / 3, 10077423)
            GDSettingsDialog.box(g, left + w - 177, top + 16, 158, h - 32, if (item!!.locked) 8276067 else 1798752)
            GDSettingsDialog.center(g, state, left + w - 98, top + h / 2)
        } else {
            val center: Int = left + w / 2
            this.glyph(g, item!!.icon, center - 40, top + 22, 80)
            GDSettingsDialog.center(g, item!!.title, center, top + 122)
            GDSettingsDialog.box(g, left + 8, top + h - 63, w - 16, 50, 1798752)
            GDSettingsDialog.center(g, state, center, top + h - 38)
        }
    }

    open fun paint(g: Graphics?, x: Int, y: Int) {
        val original: Font? = g!!.getFont()
        val color: Int = g!!.getColor()
        val width: Int = this.bounds!![0]
        val height: Int = this.bounds!![1]
        try {
            g!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22)!!)
            if (this.counter) {
                GDSettingsDialog.box(g, x + 5, y + 5, width - 10, height - 10, 1452356)
                this.glyph(g, this.title, x + 13, y + 7, 32)
                GDSettingsDialog.text(g, java.lang.Integer.toString(this.amount), x + 51, y + height / 2, 16777215)
                return
            }
            GDSettingsDialog.box(g, x + 15, y + 15, width - 30, height - 30, 1582650)
            g!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30)!!)
            GDSettingsDialog.text(g, this.title, x + this.bounds!![5], y + 64, 16777215)
            g!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22)!!)
            GDSettingsDialog.text(g, "Coins " + this.money("Coins") + "     Gems " + this.money("Gems"), x + width / 2, y + 64, 16440183)
            GDSettingsDialog.box(g, x + this.bounds!![13], y + this.bounds!![14], this.bounds!![15], this.bounds!![16], 10175844)
            GDSettingsDialog.center(g, "X", x + this.bounds!![13] + this.bounds!![15] / 2, y + this.bounds!![14] + this.bounds!![16] / 2)
            if (this.groups.size > 1) {
                var i: Int = 0
                while (i < this.groups.size) {
                    val tab: Int = x + this.bounds!![9] + i * (this.bounds!![11] + this.bounds!![4])
                    GDSettingsDialog.box(g, tab, y + this.bounds!![10], this.bounds!![11], this.bounds!![12], if (this.page == i) 3503274 else 3295075)
                    GDSettingsDialog.center(g, this.groups.get(i), tab + this.bounds!![11] / 2, y + this.bounds!![10] + this.bounds!![12] / 2)
                    i++
                }
            }
            var available: Int = 0
            for (item in this.items) {
                if (!this.current(item)) {
                    continue
                }
                val index: Int = available++ - this.offset
                if (index < 0) {
                    continue
                }
                if (index >= this.capacity()) {
                    break
                }
                this.paintRow(g, item, x + this.left(index), y + this.top(index))
            }
            val count: Int = this.visibleCount()
            if (count > this.capacity()) {
                val edge: Int = x + width - 61
                GDSettingsDialog.box(g, edge, y + this.bounds!![6], 39, 50, 3239599)
                GDSettingsDialog.center(g, "^", edge + 20, y + this.bounds!![6] + 25)
                GDSettingsDialog.box(g, edge, y + height - 89, 39, 50, 3239599)
                GDSettingsDialog.center(g, "v", edge + 20, y + height - 64)
                GDSettingsDialog.text(g, "" + (this.offset + 1) + " - " + Math.min(count, this.offset + this.capacity()) + " / " + count, x + this.bounds!![5], y + 139, 11919103)
            }
        } finally {
            g!!.setFont(original!!)
            g!!.setColor(color)
        }
    }

}


