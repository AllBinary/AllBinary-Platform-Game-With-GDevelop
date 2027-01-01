/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.HashMap
import _root_.javax.microedition.lcdui.Font
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import _root_.org.json.me.JSONObject

/** Original dialog bounds and labels, shared settings by storage name. */
final class GDSettingsDialog(param_pause : Boolean, param_freeze : Boolean, param_save : Boolean, param_closeOnEscape : Boolean, param_title : String, param_storage : String, param_resetLabel : String, param_bounds : Array[Int], param_buttons : Array[String]) {
    import _root_.org.allbinary.game.canvas.GDSettingsDialog.{EMPTY as _, *}
    def EMPTY : GDSettingsDialog = _root_.org.allbinary.game.canvas.GDSettingsDialog.EMPTY

    private var pause : Boolean = scala.compiletime.uninitialized

    private var freeze : Boolean = scala.compiletime.uninitialized

    private var save : Boolean = scala.compiletime.uninitialized

    private var closeOnEscape : Boolean = scala.compiletime.uninitialized

    private var title : String = scala.compiletime.uninitialized

    private var storage : String = scala.compiletime.uninitialized

    private var resetLabel : String = scala.compiletime.uninitialized

    private var bounds : Array[Int] = scala.compiletime.uninitialized

    private var buttons : Array[String] = scala.compiletime.uninitialized

    private val rows : ArrayList[Row] = new ArrayList()

    private val categories : ArrayList[String] = new ArrayList()

    private var page_GDSettingsDialog : Int = scala.compiletime.uninitialized

    private var selection : Int = scala.compiletime.uninitialized

    private var first : Int = scala.compiletime.uninitialized

    private var previousScale : Double = 1

    private var lastInput : Long = -1

    private var changed_GDSettingsDialog : Long = -1

    private var moved_GDSettingsDialog : Long = -1

    private var closed : Long = -1

    private var clicked_GDSettingsDialog : String = ""

    //Constructor
    {
        val pause : Boolean = param_pause
        val freeze : Boolean = param_freeze
        val save : Boolean = param_save
        val closeOnEscape : Boolean = param_closeOnEscape
        val title : String = param_title
        val storage : String = param_storage
        val resetLabel : String = param_resetLabel
        val bounds : Array[Int] = param_bounds
        val buttons : Array[String] = param_buttons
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

    private def add(state : GDInstructionState, item : Item, caption : String, category : String) : Unit = {

        {
            val iterator_N95036 = this.rows.iterator()
            while (iterator_N95036.hasNext()) {
                val row : Row = iterator_N95036.next().asInstanceOf[Row]
                if (row.item.id.equals(item.id)) {
                    return
                }
            }
        }
        val shared : Item = state.dialogs.register(state, this, item)
        this.rows.add(new Row(shared, caption, category))
        if (!this.categories.contains(category)) {
            this.categories.add(category)
        }
    }

    def slider(state : GDInstructionState, id : String, label : String, low : Double, high : Double, initial : Double, step : Double, suffix : String, group : String) : Unit = {
        this.add(state, new Item(GDSettingsDialog.SLIDER, id, low, high, step, initial, new Array[String](0), suffix), label, group)
    }

    def toggle(state : GDInstructionState, id : String, label : String, on : Boolean, group : String) : Unit = {
        this.add(state, new Item(GDSettingsDialog.TOGGLE, id, 0, 1, 1, (if (on) 1 else 0), new Array[String](0), ""), label, group)
    }

    def choice(state : GDInstructionState, id : String, label : String, values : String, initial : Int, group : String) : Unit = {
        val options : Array[String] = values.split(",")
        this.add(state, new Item(GDSettingsDialog.CHOICE, id, 0, options.length - 1, 1, initial, options, ""), label, group)
    }

    def describe(id : String, text : String) : Unit = {

        {
            val iterator_N96545 = this.rows.iterator()
            while (iterator_N96545.hasNext()) {
                val row : Row = iterator_N96545.next().asInstanceOf[Row]
                if (row.item.id.equals(id)) {
                    row.description = text
                }
            }
        }
    }

    def reset(layer : GDGameLayer) : Unit = {
        this.rows.clear()
        this.categories.clear()
        this.lastInput = -1
        this.closed = -1
        this.moved_GDSettingsDialog = -1
        this.changed_GDSettingsDialog = -1
        this.clicked_GDSettingsDialog = ""
        layer.setVisible(false)
    }

    def open(state : GDInstructionState, layer : GDGameLayer) : Unit = {
        if (!layer.isVisible() && this.freeze) {
            this.previousScale = state.timeScale
            state.timeScale = 0
        }
        if (!this.pause) {
            state.dialogs.active = this.storage
        }
        this.page_GDSettingsDialog = 0
        this.selection = 0
        this.first = 0
        this.lastInput = state.frameIndex()
        this.closed = -1
        this.clicked_GDSettingsDialog = ""
        layer.setVisible(true)
    }

    private def close(state : GDInstructionState, layer : GDGameLayer) : Unit = {
        if (this.freeze) {
            state.timeScale = this.previousScale
        }
        this.closed = state.frameIndex()
        layer.setVisible(false)
    }

    def page() : Int = {
        return this.page_GDSettingsDialog
    }

    def rowCount() : Int = {
        return this.rows.size()
    }

    def wasClosed(frame : Long) : Boolean = {
        return this.closed == frame
    }

    def moved(frame : Long) : Boolean = {
        return this.moved_GDSettingsDialog == frame
    }

    def changed(frame : Long) : Boolean = {
        return this.changed_GDSettingsDialog == frame
    }

    def clicked(name : String) : Boolean = {
        return !name.isEmpty() && this.clicked_GDSettingsDialog.equalsIgnoreCase(name)
    }

    private def count() : Int = {
        if (this.pause) {
            return this.buttons.length
        }
        if (this.categories.isEmpty()) {
            return 0
        }
        var count : Int = 0
        val category : String = this.categories.get(this.page_GDSettingsDialog)

        {
            val iterator_N98267 = this.rows.iterator()
            while (iterator_N98267.hasNext()) {
                val row : Row = iterator_N98267.next().asInstanceOf[Row]
                if (row.category.equals(category)) {
                    count += 1
                }
            }
        }
        return count
    }

    private def row(index : Int) : Row = {
        val category : String = this.categories.get(this.page_GDSettingsDialog)
        var current : Int = 0

        {
            val iterator_N98514 = this.rows.iterator()
            while (iterator_N98514.hasNext()) {
                val row : Row = iterator_N98514.next().asInstanceOf[Row]
                if (row.category.equals(category) && ({ val value_N98568 = current; current += 1; value_N98568 } == index)) {
                    return row
                }
            }
        }
        throw new IndexOutOfBoundsException("Settings row " + index)
    }

    private def capacity() : Int = {
        if (this.pause) {
            return this.buttons.length
        }
        return Math.max(1, (this.bounds(22) + this.bounds(2)) / (this.bounds(6) + this.bounds(2)))
    }

    private def top(index : Int) : Int = {
        return this.bounds(4) + ((index - this.first) * (this.bounds(6) + this.bounds(2)))
    }

    private def adjust(state : GDInstructionState, item : Item, desired : Double) : Unit = {
        val previous : Double = item.value
        item.assign(desired)
        if (previous != item.value) {
            this.changed_GDSettingsDialog = state.frameIndex()
            state.dialogs.write(state, this, item)
        }
    }

    private def select(state : GDInstructionState, index : Int) : Unit = {
        if (this.selection != index) {
            this.moved_GDSettingsDialog = state.frameIndex()
        }
        this.selection = index
        this.first = Math.max(0, Math.min(this.first, index))
        if (index >= (this.first + this.capacity())) {
            this.first = (index - this.capacity()) + 1
        }
    }

    def input(state : GDInstructionState, layer : GDGameLayer) : Unit = {
        val frame : Long = state.frameIndex()
        if (this.lastInput == frame) {
            return
        }
        this.lastInput = frame
        this.clicked_GDSettingsDialog = ""
        if (!layer.isVisible()) {
            return
        }
        val px : Int = state.dialogCoordinate(layer, true)
        val py : Int = state.dialogCoordinate(layer, false)
        if ((this.closeOnEscape && state.justPressed("Escape")) || (!this.pause && GDSettingsDialog.contains(this.bounds, 11, px, py))) {
            this.close(state, layer)
            return
        }
        if (!this.pause) {
            if (GDSettingsDialog.contains(this.bounds, 15, px, py)) {

                {
                    val iterator_N100665 = this.rows.iterator()
                    while (iterator_N100665.hasNext()) {
                        val row : Row = iterator_N100665.next().asInstanceOf[Row]
                        this.adjust(state, row.item, row.item.initial)
                    }
                }
                return
            }
            if ((((this.categories.size() > 1) && (py >= this.bounds(8))) && (py < (this.bounds(8) + this.bounds(10)))) && (px >= this.bounds(7))) {
                val requested : Int = (px - this.bounds(7)) / (this.bounds(9) + this.bounds(2))
                if ((requested < this.categories.size()) && (requested != this.page_GDSettingsDialog)) {
                    this.page_GDSettingsDialog = requested
                    this.first = 0
                    this.selection = 0
                    this.moved_GDSettingsDialog = frame
                }
                return
            }
        }
        val count : Int = this.count()
        if (count == 0) {
            return
        }
        if (state.justPressed("Up") || state.justPressed("w")) {
            this.select(state, ((this.selection + count) - 1) % count)
        }
        if (state.justPressed("Down") || state.justPressed("s")) {
            this.select(state, (this.selection + 1) % count)
        }
        val left : Int = this.bounds(3)
        val width : Int = this.bounds(5)
        var hit : Boolean = false
        if ((px >= left) && (px < (left + width))) {

            {
                var i : Int = this.first
                scala.util.boundary { (break_N101791 : scala.util.boundary.Label[Unit]) ?=>
                    while (i < Math.min(count, this.first + this.capacity())) {
                        if ((py >= this.top(i)) && (py < (this.top(i) + this.bounds(6)))) {
                            this.select(state, i)
                            hit = true
                            scala.util.boundary.break()(using break_N101791)
                        }
                        i += 1
                    }
                }
            }
        }
        val confirm : Boolean = state.justPressed("Return") || state.justPressed("Space")
        if (this.pause) {
            if (hit || confirm) {
                this.clicked_GDSettingsDialog = this.buttons(this.selection)
                this.close(state, layer)
            }
            return
        }
        val previous : Boolean = state.justPressed("Left") || state.justPressed("a")
        val next : Boolean = state.justPressed("Right") || state.justPressed("d")
        if (((!hit && !previous) && !next) && !confirm) {
            return
        }
        val item : Item = this.row(this.selection).item
        if (item.kind == GDSettingsDialog.TOGGLE) {
            this.adjust(state, item, (if (item.value >= 0.5) 0 else 1))
        } else if (item.kind == GDSettingsDialog.CHOICE) {
            val step : Int = (if (previous || (hit && (px < (left + ((width * 3) / 5))))) -1 else 1)
            val size : Int = item.choices.length
            if (size > 0) {
                this.adjust(state, item, ((item.value.toInt + size) + step) % size)
            }
        } else if (hit) {
            val sliderLeft : Int = left + (width / 2)
            val fraction : Double = (px - sliderLeft) / Math.max(1, (width / 2) - 100).toDouble
            this.adjust(state, item, item.low + ((item.high - item.low) * Math.max(0, Math.min(1, fraction))))
        } else if (!confirm) {
            this.adjust(state, item, item.value + ((if (previous) -item.step else item.step)))
        }
    }

    def paint(graphics : Graphics, x : Int, y : Int) : Unit = {
        val original : Font = graphics.getFont()
        val color : Int = graphics.getColor()
        val width : Int = this.bounds(0)
        val height : Int = this.bounds(1)
        val accent : Int = (if (this.pause) 0x9959ba else 0x316eaf)
        try {
            GDSettingsDialog.box(graphics, x + 16, y + 16, width - 32, height - 32, 0x172640)
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30))
            GDSettingsDialog.center(graphics, this.title, x + (width / 2), y + 58)
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            if (!this.pause) {
                GDSettingsDialog.box(graphics, x + this.bounds(11), y + this.bounds(12), this.bounds(13), this.bounds(14), 0x953a64)
                GDSettingsDialog.center(graphics, "X", (x + this.bounds(11)) + (this.bounds(13) / 2), (y + this.bounds(12)) + (this.bounds(14) / 2))
                if (this.categories.size() > 1) {

                    {
                        var i : Int = 0
                        while (i < this.categories.size()) {
                            val left : Int = (x + this.bounds(7)) + (i * (this.bounds(9) + this.bounds(2)))
                            GDSettingsDialog.box(graphics, left, y + this.bounds(8), this.bounds(9), this.bounds(10), (if (i == this.page_GDSettingsDialog) accent else 0x324763))
                            GDSettingsDialog.center(graphics, this.categories.get(i), left + (this.bounds(9) / 2), (y + this.bounds(8)) + (this.bounds(10) / 2))
                            i += 1
                        }
                    }
                }
                GDSettingsDialog.box(graphics, x + this.bounds(15), y + this.bounds(16), this.bounds(17), this.bounds(18), 0x804666)
                GDSettingsDialog.center(graphics, this.resetLabel, (x + this.bounds(15)) + (this.bounds(17) / 2), (y + this.bounds(16)) + (this.bounds(18) / 2))
                if (((this.count() > 0) && !this.row(this.selection).description.isEmpty()) && (width > 700)) {
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18))
                    GDSettingsDialog.text(graphics, this.row(this.selection).description, ((x + this.bounds(15)) + this.bounds(17)) + 14, (y + this.bounds(16)) + (this.bounds(18) / 2), 0xbbcde4)
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
                }
            }
            val left : Int = x + this.bounds(3)
            val w : Int = this.bounds(5)
            val h : Int = this.bounds(6)

            {
                var i : Int = this.first
                while (i < Math.min(this.count(), this.first + this.capacity())) {
                    val top : Int = y + this.top(i)
                    val middle : Int = top + (h / 2)
                    GDSettingsDialog.box(graphics, left, top, w, h, (if (i == this.selection) accent else 0x2a415e))
                    if (this.pause) {
                        GDSettingsDialog.center(graphics, this.buttons(i), left + (w / 2), middle)
                    } else {
                        val row : Row = this.row(i)
                        val item : Item = row.item
                        GDSettingsDialog.text(graphics, row.caption, left + 16, middle, 0xffffff)
                        if (item.kind == GDSettingsDialog.SLIDER) {
                            val track : Int = left + (w / 2)
                            val range : Int = (w / 2) - 100
                            val fill : Int = Math.round((range * (item.value - item.low)) / Math.max(0.000001, item.high - item.low)).toInt
                            GDSettingsDialog.box(graphics, track, middle - 4, range, 8, 0x101c2b)
                            if (fill > 0) {
                                GDSettingsDialog.box(graphics, track, middle - 4, fill, 8, 0x88d9ed)
                            }
                            graphics.setColor(0xffffffff)
                            graphics.fillArc((track + fill) - 8, middle - 8, 16, 16, 0, 360)
                            GDSettingsDialog.center(graphics, item.label(), (left + w) - 51, middle)
                        } else if (item.kind == GDSettingsDialog.TOGGLE) {
                            GDSettingsDialog.box(graphics, (left + w) - 108, top + 14, 90, h - 28, (if (item.value >= 0.5) 0x267958 else 0x536079))
                            GDSettingsDialog.center(graphics, item.label(), (left + w) - 63, middle)
                        } else {
                            GDSettingsDialog.center(graphics, ("<  " + item.label()) + "  >", left + ((3 * w) / 4), middle)
                        }
                    }
                    i += 1
                }
            }
        } finally {
            graphics.setFont(original)
            graphics.setColor(color)
        }
    }

}

object GDSettingsDialog {
    val EMPTY : GDSettingsDialog = new GDSettingsDialog(false, false, false, false, "", "", "", new Array[Int](0), new Array[String](0))

    private val SLIDER : Int = 0

    private val TOGGLE : Int = 1

    private val CHOICE : Int = 2

    final class Values {

        private[GDSettingsDialog] val settings : HashMap[String, Item] = new HashMap()

        private[GDSettingsDialog] var active : String = ""

        private[GDSettingsDialog] var client : AbeClientInformationInterface = scala.compiletime.uninitialized

        def bind(client : AbeClientInformationInterface) : Unit = {
            this.client = client
        }

        def clear() : Unit = {
            this.settings.clear()
            this.active = ""
        }

        private[GDSettingsDialog] def register(state : GDInstructionState, dialog : GDSettingsDialog, item : Item) : Item = {
            this.active = dialog.storage
            val key : String = (this.active + "/") + item.id
            if (this.settings.containsKey(key)) {
                return this.settings.get(key)
            }
            if (dialog.save && !this.active.isEmpty()) {
                val record : JSONObject = state.load(this.active, this.client, true)
                if (record.has(item.id)) {
                    val entry : Object = record.get(item.id)
                    val number : Object = (if (entry.isInstanceOf[JSONObject]) (entry.asInstanceOf[JSONObject]).get("value") else entry)
                    item.assign(_root_.java.lang.Double.parseDouble(number.toString()))
                }
            }
            this.settings.put(key, item)
            return item
        }

        private[GDSettingsDialog] def write(state : GDInstructionState, dialog : GDSettingsDialog, item : Item) : Unit = {
            this.active = dialog.storage
            if (dialog.save && !this.active.isEmpty()) {
                state.storeValue(this.active, state.load(this.active, this.client, false), item.id, _root_.java.lang.Double.valueOf(item.value), this.client)
            }
        }

        def number(id : String) : Double = {
            val key : String = (this.active + "/") + id
            return (if (this.settings.containsKey(key)) this.settings.get(key).value else 0)
        }

        def label(id : String) : String = {
            val key : String = (this.active + "/") + id
            return (if (this.settings.containsKey(key)) this.settings.get(key).label() else "")
        }

    }

    final class Item(param_kind : Int, param_id : String, param_low : Double, param_high : Double, param_step : Double, param_initial : Double, param_choices : Array[String], param_suffix : String) {

        var kind : Int = scala.compiletime.uninitialized

        var id : String = scala.compiletime.uninitialized

        var low : Double = scala.compiletime.uninitialized

        var high : Double = scala.compiletime.uninitialized

        var step : Double = scala.compiletime.uninitialized

        var initial : Double = scala.compiletime.uninitialized

        var choices : Array[String] = scala.compiletime.uninitialized

        var suffix : String = scala.compiletime.uninitialized

        var value : Double = scala.compiletime.uninitialized

        //Constructor
        {
            val kind : Int = param_kind
            val id : String = param_id
            val low : Double = param_low
            val high : Double = param_high
            val step : Double = param_step
            val initial : Double = param_initial
            val choices : Array[String] = param_choices
            val suffix : String = param_suffix
            this.kind = kind
            this.id = id
            this.low = low
            this.high = Math.max(low, high)
            this.step = (if (step > 0) step else 1)
            this.initial = initial
            this.choices = choices
            this.suffix = suffix
            this.assign(initial)
        }

        def assign(requested : Double) : Unit = {
            val snapped : Double = this.low + (Math.round((requested - this.low) / this.step) * this.step)
            this.value = Math.max(this.low, Math.min(this.high, Math.round(snapped * 1000000.0) / 1000000.0))
        }

        def label() : String = {
            if (this.kind == GDSettingsDialog.TOGGLE) {
                return (if (this.value >= 0.5) "On" else "Off")
            }
            if ((this.kind == GDSettingsDialog.CHOICE) && (this.choices.length > 0)) {
                return this.choices(this.value.toInt).trim()
            }
            return ((if (this.value == this.value.toLong) _root_.java.lang.Long.toString(this.value.toLong) else _root_.java.lang.Double.toString(this.value))) + this.suffix
        }

    }

    final class Row(param_item : GDSettingsDialog.Item, param_caption : String, param_category : String) {

        var item : Item = scala.compiletime.uninitialized

        var caption : String = scala.compiletime.uninitialized

        var category : String = scala.compiletime.uninitialized

        var description : String = ""

        //Constructor
        {
            val item : GDSettingsDialog.Item = param_item
            val caption : String = param_caption
            val category : String = param_category
            this.item = item
            this.caption = caption
            this.category = category
        }

    }

    private def contains(bounds : Array[Int], offset : Int, x : Int, y : Int) : Boolean = {
        return (((x >= bounds(offset)) && (y >= bounds(offset + 1))) && (x < (bounds(offset) + bounds(offset + 2)))) && (y < (bounds(offset + 1) + bounds(offset + 3)))
    }

    def box(g : Graphics, left : Int, top : Int, w : Int, h : Int, color : Int) : Unit = {
        if ((w <= 0) || (h <= 0)) {
            return
        }
        g.setColor(0xff000000 | color)
        // SWT fills rounded rectangles with the device background. These opaque strips use the selected color.
        if ((w < 12) || (h < 12)) {
            g.fillRect(left, top, w, h)
            return
        }
        g.fillRect(left, top + 4, w, h - 8)
        g.fillRect(left + 1, top + 2, w - 2, 2)
        g.fillRect(left + 1, (top + h) - 4, w - 2, 2)
        g.fillRect(left + 2, top + 1, w - 4, 1)
        g.fillRect(left + 2, (top + h) - 2, w - 4, 1)
        g.fillRect(left + 4, top, w - 8, 1)
        g.fillRect(left + 4, (top + h) - 1, w - 8, 1)
    }

    def text(g : Graphics, label : String, left : Int, middle : Int, color : Int) : Unit = {
        g.setColor(0xff000000 | color)
        g.drawString(label, left, middle - (g.getFont().getHeight() / 2), Graphics.TOP | Graphics.LEFT)
    }

    def center(g : Graphics, label : String, x : Int, middle : Int) : Unit = {
        GDSettingsDialog.text(g, label, x - (g.getFont().stringWidth(label) / 2), middle, 0xffffff)
    }

}


