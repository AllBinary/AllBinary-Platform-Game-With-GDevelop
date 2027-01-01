/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.HashMap
import _root_.javax.microedition.lcdui.Font
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDWorldImage
import _root_.org.json.me.JSONObject

/** An in-memory inventory and dialog for game tokens, with no payment or network API. */
final class GDShopDialog(param_title : String, param_counter : Boolean, param_autoEquip : Boolean, param_bounds : Array[Int]) {
    import _root_.org.allbinary.game.canvas.GDShopDialog.{EMPTY as _, *}
    def EMPTY : GDShopDialog = _root_.org.allbinary.game.canvas.GDShopDialog.EMPTY

    private val items : ArrayList[Item] = new ArrayList()

    private val groups : ArrayList[String] = new ArrayList()

    private val byId : HashMap[String, Item] = new HashMap()

    private val equipped_GDShopDialog : HashMap[String, String] = new HashMap()

    private val balances : HashMap[String, Integer] = new HashMap()

    private val icons : HashMap[String, Array[GDWorldImage]] = new HashMap()

    private var bounds : Array[Int] = scala.compiletime.uninitialized

    private var title : String = scala.compiletime.uninitialized

    private var counter : Boolean = scala.compiletime.uninitialized

    private var autoEquip : Boolean = scala.compiletime.uninitialized

    private var page : Int = scala.compiletime.uninitialized

    private var offset : Int = scala.compiletime.uninitialized

    private var amount_GDShopDialog : Int = scala.compiletime.uninitialized

    private var last : Long = -1

    private var closed_GDShopDialog : Long = -1

    private var bought_GDShopDialog : String = ""

    private var failure_GDShopDialog : String = ""

    //Constructor
    {
        val title : String = param_title
        val counter : Boolean = param_counter
        val autoEquip : Boolean = param_autoEquip
        val bounds : Array[Int] = param_bounds
        this.title = title
        this.counter = counter
        this.autoEquip = autoEquip
        this.bounds = bounds
    }

    def icon(key : String, texture : Array[GDWorldImage]) : Unit = {
        this.icons.put(key, texture)
    }

    def money(currency : String) : Int = {
        return this.balances.getOrDefault(currency, Integer.valueOf(0))
    }

    def amount() : Int = {
        return this.amount_GDShopDialog
    }

    def count() : Int = {
        return this.items.size()
    }

    def level(id : String) : Int = {
        return (if (this.byId.containsKey(id)) this.byId.get(id).level else 0)
    }

    def image(id : String) : String = {
        return (if (this.byId.containsKey(id)) this.byId.get(id).icon else "")
    }

    def equipped(group : String) : String = {
        return this.equipped_GDShopDialog.getOrDefault(group, "")
    }

    def failure() : String = {
        return this.failure_GDShopDialog
    }

    def bought() : String = {
        return this.bought_GDShopDialog
    }

    def closed(frame : Long) : Boolean = {
        return this.closed_GDShopDialog == frame
    }

    def known(id : String) : Boolean = {
        return this.byId.containsKey(id)
    }

    def item(id : String) : Item = {
        return this.byId.get(id)
    }

    def money(currency : String, total : Int) : Unit = {
        this.balances.put(currency, Integer.valueOf(Math.max(0, total)))
    }

    def amount(total : Int) : Unit = {
        this.amount_GDShopDialog = Math.max(0, total)
    }

    def reset(layer : GDGameLayer) : Unit = {
        this.items.clear()
        this.groups.clear()
        this.byId.clear()
        this.equipped_GDShopDialog.clear()
        this.balances.clear()
        this.amount_GDShopDialog = 0
        this.closed_GDShopDialog = -1
        this.last = -1
        this.bought_GDShopDialog = ""
        this.failure_GDShopDialog = ""
        layer.setVisible(this.counter)
    }

    def add(id : String, title : String, description : String, price : Int, icon : String, category : String) : Unit = {
        if (id.isEmpty() || this.byId.containsKey(id)) {
            return
        }
        val item : Item = new Item(id, title, description, price, icon, category)
        this.items.add(item)
        this.byId.put(id, item)
        if (!this.groups.contains(category)) {
            this.groups.add(category)
        }
    }

    def equip(item : Item) : Unit = {
        if (item.equip && (item.level > 0)) {
            this.equipped_GDShopDialog.put(item.category, item.id)
        }
    }

    def save() : String = {
        val data : JSONObject = new JSONObject()

        {
            val iterator_N94148 = this.items.iterator()
            while (iterator_N94148.hasNext()) {
                val item : Item = iterator_N94148.next().asInstanceOf[Item]
                scala.util.boundary { (continue_N94148 : scala.util.boundary.Label[Unit]) ?=>
                    if (item.level <= 0) {
                        scala.util.boundary.break()(using continue_N94148)
                    }
                    val state : JSONObject = new JSONObject()
                    state.put("level", item.level)
                    state.put("equipped", item.id.equals(this.equipped(item.category)))
                    data.put(item.id, state)
                }
            }
        }
        return data.toString()
    }

    def load(saved : String) : Unit = {
        if (saved.isEmpty()) {
            return
        }
        val data : JSONObject = new JSONObject(saved)

        {
            val iterator_N94600 = this.items.iterator()
            while (iterator_N94600.hasNext()) {
                val item : Item = iterator_N94600.next().asInstanceOf[Item]
                scala.util.boundary { (continue_N94600 : scala.util.boundary.Label[Unit]) ?=>
                    if (!data.has(item.id)) {
                        scala.util.boundary.break()(using continue_N94600)
                    }
                    val fields : JSONObject = data.getJSONObject(item.id)
                    item.level = Math.max(0, fields.getInt("level"))
                    if (fields.getBoolean("equipped")) {
                        this.equip(item)
                    }
                }
            }
        }
    }

    def open(layer : GDGameLayer, frame : Long) : Unit = {
        this.page = 0
        this.offset = 0
        this.bought_GDShopDialog = ""
        this.failure_GDShopDialog = ""
        this.last = frame
        this.closed_GDShopDialog = -1
        layer.setVisible(true)
    }

    private def spendTokens(item : Item) : Unit = {
        if (item.locked) {
            this.failure_GDShopDialog = "Locked"
            return
        }
        if (item.maxed()) {
            if (item.equip) {
                this.equip(item)
            } else {
                this.failure_GDShopDialog = "MaxLevel"
            }
            return
        }
        val funds : Int = this.money(item.currency)
        val price : Int = item.price()
        if (funds < price) {
            this.failure_GDShopDialog = "NotEnoughMoney"
            return
        }
        this.money(item.currency, funds - price)
        item.level += 1
        if (this.autoEquip) {
            this.equip(item)
        }
        this.bought_GDShopDialog = item.id
    }

    private def current(item : Item) : Boolean = {
        return this.groups.isEmpty() || this.groups.get(this.page).equals(item.category)
    }

    private def columns() : Int = {
        return Math.max(1, this.bounds(2))
    }

    private def rowHeight() : Int = {
        return (if (this.columns() > 1) Math.min(this.bounds(8), (this.bounds(20) - this.bounds(3)) / 2) else this.bounds(8))
    }

    private def capacity() : Int = {
        return this.columns() * Math.max(1, (this.bounds(20) + this.bounds(3)) / (this.rowHeight() + this.bounds(3)))
    }

    private def left(index : Int) : Int = {
        return this.bounds(5) + ((index % this.columns()) * (this.bounds(7) + this.bounds(4)))
    }

    private def top(index : Int) : Int = {
        return this.bounds(6) + ((index / this.columns()) * (this.rowHeight() + this.bounds(3)))
    }

    private def visibleCount() : Int = {
        var size : Int = 0

        {
            val iterator_N96621 = this.items.iterator()
            while (iterator_N96621.hasNext()) {
                val item : Item = iterator_N96621.next().asInstanceOf[Item]
                if (this.current(item)) {
                    size += 1
                }
            }
        }
        return size
    }

    def input(state : GDInstructionState, layer : GDGameLayer) : Unit = {
        if (this.counter || (this.last == state.frameIndex())) {
            return
        }
        this.last = state.frameIndex()
        this.bought_GDShopDialog = ""
        this.failure_GDShopDialog = ""
        if (!layer.isVisible()) {
            return
        }
        val x : Int = state.dialogCoordinate(layer, true)
        val y : Int = state.dialogCoordinate(layer, false)
        if (state.justPressed("Escape") || ((((x >= this.bounds(13)) && (x < (this.bounds(13) + this.bounds(15)))) && (y >= this.bounds(14))) && (y < (this.bounds(14) + this.bounds(16))))) {
            this.closed_GDShopDialog = this.last
            layer.setVisible(false)
            return
        }
        if ((((this.groups.size() > 1) && (x >= this.bounds(9))) && (y >= this.bounds(10))) && (y < (this.bounds(10) + this.bounds(12)))) {
            val tab : Int = (x - this.bounds(9)) / (this.bounds(11) + this.bounds(4))
            if (tab < this.groups.size()) {
                this.page = tab
                this.offset = 0
            }
            return
        }
        val size : Int = this.visibleCount()
        if (size > this.capacity()) {
            val edge : Boolean = ((x >= (this.bounds(0) - 66)) && (x < this.bounds(0))) && (y >= this.bounds(6))
            if (state.justPressed("Up") || (edge && (y < (this.bounds(1) / 2)))) {
                this.offset = Math.max(0, this.offset - this.columns())
                return
            }
            if (state.justPressed("Down") || edge) {
                if ((this.offset + this.capacity()) < size) {
                    this.offset += this.columns()
                }
                return
            }
        }
        if ((x < 0) || (y < 0)) {
            return
        }
        var available : Int = 0

        {
            val iterator_N98352 = this.items.iterator()
            scala.util.boundary { (break_N98352 : scala.util.boundary.Label[Unit]) ?=>
                while (iterator_N98352.hasNext()) {
                    val item : Item = iterator_N98352.next().asInstanceOf[Item]
                    scala.util.boundary { (continue_N98352 : scala.util.boundary.Label[Unit]) ?=>
                        if (!this.current(item)) {
                            scala.util.boundary.break()(using continue_N98352)
                        }
                        val index : Int = { val value_N98423 = available; available += 1; value_N98423 } - this.offset
                        if (index < 0) {
                            scala.util.boundary.break()(using continue_N98352)
                        }
                        if (index >= this.capacity()) {
                            scala.util.boundary.break()(using break_N98352)
                        }
                        val left : Int = this.left(index)
                        val top : Int = this.top(index)
                        if ((((x >= left) && (x < (left + this.bounds(7)))) && (y >= top)) && (y < (top + this.rowHeight()))) {
                            this.spendTokens(item)
                            return
                        }
                    }
                }
            }
        }
    }

    private def glyph(g : Graphics, key : String, x : Int, y : Int, size : Int) : Unit = {
        if (this.icons.containsKey(key)) {
            this.icons.get(key)(0).draw(g, x, y, 0, size, size)
        }
    }

    private def paintRow(g : Graphics, item : Item, left : Int, top : Int) : Unit = {
        val w : Int = this.bounds(7)
        val h : Int = this.rowHeight()
        GDSettingsDialog.box(g, left, top, w, h, (if (item.locked) 0x503b54 else 0x283f5e))
        val state : String = (if (item.locked) item.lockReason else (if (item.maxed()) ((if (item.id.equals(this.equipped(item.category))) "Equipped" else (if (item.equip) "Equip" else "Owned"))) else (String.valueOf(item.price()) + " ") + item.currency))
        if (this.columns() == 1) {
            this.glyph(g, item.icon, left + 14, top + ((h - 54) / 2), 54)
            GDSettingsDialog.text(g, item.title + ((if (item.max > 1) (("   " + item.level) + "/") + item.max else "")), left + 86, top + (h / 3), 0xffffff)
            GDSettingsDialog.text(g, item.description, left + 86, top + ((2 * h) / 3), 0x99c4ef)
            GDSettingsDialog.box(g, (left + w) - 177, top + 16, 158, h - 32, (if (item.locked) 0x7e4863 else 0x1b7260))
            GDSettingsDialog.center(g, state, (left + w) - 98, top + (h / 2))
        } else {
            val center : Int = left + (w / 2)
            this.glyph(g, item.icon, center - 40, top + 22, 80)
            GDSettingsDialog.center(g, item.title, center, top + 122)
            GDSettingsDialog.box(g, left + 8, (top + h) - 63, w - 16, 50, 0x1b7260)
            GDSettingsDialog.center(g, state, center, (top + h) - 38)
        }
    }

    def paint(g : Graphics, x : Int, y : Int) : Unit = {
        val original : Font = g.getFont()
        val color : Int = g.getColor()
        val width : Int = this.bounds(0)
        val height : Int = this.bounds(1)
        try {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            if (this.counter) {
                GDSettingsDialog.box(g, x + 5, y + 5, width - 10, height - 10, 0x162944)
                this.glyph(g, this.title, x + 13, y + 7, 32)
                GDSettingsDialog.text(g, Integer.toString(this.amount_GDShopDialog), x + 51, y + (height / 2), 0xffffff)
                return
            }
            GDSettingsDialog.box(g, x + 15, y + 15, width - 30, height - 30, 0x18263a)
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30))
            GDSettingsDialog.text(g, this.title, x + this.bounds(5), y + 64, 0xffffff)
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            GDSettingsDialog.text(g, (("Coins " + this.money("Coins")) + "     Gems ") + this.money("Gems"), x + (width / 2), y + 64, 0xfadb77)
            GDSettingsDialog.box(g, x + this.bounds(13), y + this.bounds(14), this.bounds(15), this.bounds(16), 0x9b4564)
            GDSettingsDialog.center(g, "X", (x + this.bounds(13)) + (this.bounds(15) / 2), (y + this.bounds(14)) + (this.bounds(16) / 2))
            if (this.groups.size() > 1) {

                {
                    var i : Int = 0
                    while (i < this.groups.size()) {
                        val tab : Int = (x + this.bounds(9)) + (i * (this.bounds(11) + this.bounds(4)))
                        GDSettingsDialog.box(g, tab, y + this.bounds(10), this.bounds(11), this.bounds(12), (if (this.page == i) 0x3574aa else 0x324763))
                        GDSettingsDialog.center(g, this.groups.get(i), tab + (this.bounds(11) / 2), (y + this.bounds(10)) + (this.bounds(12) / 2))
                        i += 1
                    }
                }
            }
            var available : Int = 0

            {
                val iterator_N103441 = this.items.iterator()
                scala.util.boundary { (break_N103441 : scala.util.boundary.Label[Unit]) ?=>
                    while (iterator_N103441.hasNext()) {
                        val item : Item = iterator_N103441.next().asInstanceOf[Item]
                        scala.util.boundary { (continue_N103441 : scala.util.boundary.Label[Unit]) ?=>
                            if (!this.current(item)) {
                                scala.util.boundary.break()(using continue_N103441)
                            }
                            val index : Int = { val value_N103512 = available; available += 1; value_N103512 } - this.offset
                            if (index < 0) {
                                scala.util.boundary.break()(using continue_N103441)
                            }
                            if (index >= this.capacity()) {
                                scala.util.boundary.break()(using break_N103441)
                            }
                            this.paintRow(g, item, x + this.left(index), y + this.top(index))
                        }
                    }
                }
            }
            val count : Int = this.visibleCount()
            if (count > this.capacity()) {
                val edge : Int = (x + width) - 61
                GDSettingsDialog.box(g, edge, y + this.bounds(6), 39, 50, 0x316eaf)
                GDSettingsDialog.center(g, "^", edge + 20, (y + this.bounds(6)) + 25)
                GDSettingsDialog.box(g, edge, (y + height) - 89, 39, 50, 0x316eaf)
                GDSettingsDialog.center(g, "v", edge + 20, (y + height) - 64)
                GDSettingsDialog.text(g, (((String.valueOf((this.offset + 1)) + " - ") + Math.min(count, this.offset + this.capacity())) + " / ") + count, x + this.bounds(5), y + 139, 0xb5deff)
            }
        } finally {
            g.setFont(original)
            g.setColor(color)
        }
    }

}

object GDShopDialog {
    val EMPTY : GDShopDialog = new GDShopDialog("", false, false, new Array[Int](0))

    final class Item(param_id : String, param_title : String, param_description : String, param_price : Int, param_icon : String, param_category : String) {

        var id : String = scala.compiletime.uninitialized

        var title : String = scala.compiletime.uninitialized

        var description : String = scala.compiletime.uninitialized

        var icon : String = scala.compiletime.uninitialized

        var category : String = scala.compiletime.uninitialized

        var base : Int = scala.compiletime.uninitialized

        var currency : String = "Coins"

        var lockReason : String = ""

        var multiplier : Double = 1

        var level : Int = scala.compiletime.uninitialized

        var max : Int = 1

        var equip : Boolean = scala.compiletime.uninitialized

        var locked : Boolean = scala.compiletime.uninitialized

        //Constructor
        {
            val id : String = param_id
            val title : String = param_title
            val description : String = param_description
            val price : Int = param_price
            val icon : String = param_icon
            val category : String = param_category
            this.id = id
            this.title = title
            this.description = description
            this.base = Math.max(0, price)
            this.icon = icon
            this.category = category
        }

        def price() : Int = {
            return Math.min(Integer.MAX_VALUE, Math.round(this.base * Math.pow(this.multiplier, this.level))).toInt
        }

        def maxed() : Boolean = {
            return (this.max > 0) && (this.level >= this.max)
        }

    }

    def paintNotice(g : Graphics, x : Int, y : Int, message : String) : Unit = {
        val font : Font = g.getFont()
        val color : Int = g.getColor()
        try {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26))
            val w : Int = g.getFont().stringWidth(message) + 22
            GDSettingsDialog.box(g, x - (w / 2), y - 20, w, 40, 0x18354e)
            GDSettingsDialog.center(g, message, x, y)
        } finally {
            g.setFont(font)
            g.setColor(color)
        }
    }

}


