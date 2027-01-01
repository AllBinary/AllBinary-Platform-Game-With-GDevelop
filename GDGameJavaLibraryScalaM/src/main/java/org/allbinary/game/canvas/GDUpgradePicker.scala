/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.javax.microedition.lcdui.Font
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer

/** Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. */
final class GDUpgradePicker(param_title : String, param_subtitle : String, param_rerollText : String, param_rerolls : Int, param_spacing : Int, param_pause : Boolean, param_darken : Boolean, param_escape : Boolean) {
    import _root_.org.allbinary.game.canvas.GDUpgradePicker.{EMPTY as _, *}
    def EMPTY : GDUpgradePicker = _root_.org.allbinary.game.canvas.GDUpgradePicker.EMPTY

    private val cards : ArrayList[Card] = new ArrayList()

    private var originalTitle : String = scala.compiletime.uninitialized

    private var originalSubtitle : String = scala.compiletime.uninitialized

    private var originalRerollText : String = scala.compiletime.uninitialized

    private var originalCount : Int = scala.compiletime.uninitialized

    private var spacing : Int = scala.compiletime.uninitialized

    private var pause : Boolean = scala.compiletime.uninitialized

    private var darken : Boolean = scala.compiletime.uninitialized

    private var escape : Boolean = scala.compiletime.uninitialized

    private var lastFrame : Long = -1

    private var pickedFrame : Long = -1

    private var rerollFrame : Long = -1

    private var picked_GDUpgradePicker : String = ""

    private var focused : Int = scala.compiletime.uninitialized

    private var bounds : Array[Int] = new Array[Int](0)

    private var opened : Boolean = scala.compiletime.uninitialized

    private var previousScale : Double = 1

    var title : String = scala.compiletime.uninitialized

    var subtitle : String = scala.compiletime.uninitialized

    var rerollText : String = scala.compiletime.uninitialized

    var rerolls : Int = scala.compiletime.uninitialized

    //Constructor
    {
        val title : String = param_title
        val subtitle : String = param_subtitle
        val rerollText : String = param_rerollText
        val rerolls : Int = param_rerolls
        val spacing : Int = param_spacing
        val pause : Boolean = param_pause
        val darken : Boolean = param_darken
        val escape : Boolean = param_escape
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

    def reset() : Unit = {
        this.clear()
        this.title = this.originalTitle
        this.subtitle = this.originalSubtitle
        this.rerollText = this.originalRerollText
        this.rerolls = this.originalCount
        this.opened = false
        this.lastFrame = -1
        this.pickedFrame = -1
        this.rerollFrame = -1
        this.picked_GDUpgradePicker = ""
    }

    def clear() : Unit = {
        this.cards.clear()
        this.focused = 0
        this.bounds = new Array[Int](0)
    }

    def add(id : String, title : String, description : String, icon : String, rarity : String, badge : String, stat : String) : Unit = {
        this.cards.add(new Card(id, title, description, icon, rarity, badge, stat))
    }

    def count() : Int = {
        return this.cards.size()
    }

    def isOpen() : Boolean = {
        return this.opened
    }

    def rerolled(frame : Long) : Boolean = {
        return this.rerollFrame == frame
    }

    def wasPicked(frame : Long) : Boolean = {
        return this.pickedFrame == frame
    }

    def picked(frame : Long, id : String) : Boolean = {
        return this.wasPicked(frame) && this.picked_GDUpgradePicker.equals(id)
    }

    def open(state : GDInstructionState) : Unit = {
        if (!this.opened && this.pause) {
            this.previousScale = state.timeScale
            state.timeScale = 0
        }
        this.opened = true
        this.lastFrame = state.frameIndex()
        this.focused = 0
    }

    def close(state : GDInstructionState) : Unit = {
        if (this.opened && this.pause) {
            state.timeScale = this.previousScale
        }
        this.opened = false
    }

    private def layout(width : Int, height : Int) : Unit = {
        val count : Int = this.cards.size()
        val length : Int = 2 + (4 * (count + 1))
        if (((this.bounds.length == length) && (this.bounds(0) == width)) && (this.bounds(1) == height)) {
            return
        }
        this.bounds = new Array[Int](length)
        this.bounds(0) = width
        this.bounds(1) = height
        val gap : Int = Math.min(this.spacing, width / (3 * (count + 1)))
        val cardWidth : Int = (width - ((count + 1) * gap)) / Math.max(1, count)

        {
            var i : Int = 0
            while (i < count) {
                val start : Int = 2 + (4 * i)
                this.bounds(start) = gap + (i * (cardWidth + gap))
                this.bounds(start + 1) = height / 5
                this.bounds(start + 2) = cardWidth
                this.bounds(start + 3) = (height * 3) / 5
                i += 1
            }
        }
        this.bounds(length - 4) = width / 3
        this.bounds(length - 3) = (height * 5) / 6
        this.bounds(length - 2) = width / 3
        this.bounds(length - 1) = height / 8
    }

    def input(state : GDInstructionState, layer : GDGameLayer) : Unit = {
        val frame : Long = state.frameIndex()
        if (((!this.opened || (this.lastFrame == frame)) || this.cards.isEmpty()) || !layer.isVisible()) {
            return
        }
        this.lastFrame = frame
        this.layout(layer.gdObject.width, layer.gdObject.height)
        val hit : Int = state.titleHit(layer, this.bounds)
        val count : Int = this.cards.size()
        if (this.escape && state.justPressed("Escape")) {
            this.close(state)
            return
        }
        var selection : Int = hit
        if (selection < 0) {

            {
                var i : Int = 0
                scala.util.boundary { (break_N91031 : scala.util.boundary.Label[Unit]) ?=>
                    while (i < Math.min(4, count)) {
                        if (state.justPressed("Num" + (i + 1))) {
                            selection = i
                            scala.util.boundary.break()(using break_N91031)
                        }
                        i += 1
                    }
                }
            }
        }
        if ((this.rerolls > 0) && ((hit == count) || ((selection < 0) && state.justPressed("r")))) {
            this.rerolls -= 1
            this.rerollFrame = frame
            return
        }
        if (selection < 0) {
            if (state.justPressed("Right") || state.justPressed("d")) {
                this.focused = (this.focused + 1) % count
            } else if (state.justPressed("Left") || state.justPressed("a")) {
                this.focused = ((this.focused + count) - 1) % count
            }
            if (state.justPressed("Space") || state.justPressed("Return")) {
                selection = this.focused
            }
        }
        if ((selection >= 0) && (selection < count)) {
            this.picked_GDUpgradePicker = this.cards.get(selection).id
            this.pickedFrame = frame
            this.close(state)
        }
    }

    def paint(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Unit = {
        if ((!this.opened || (width <= 0)) || (height <= 0)) {
            return
        }
        this.layout(width, height)
        val font : Font = graphics.getFont()
        val color : Int = graphics.getColor()
        try {
            if (this.darken) {
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30)
            }
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, height / 16)))
            GDSettingsDialog.center(graphics, this.title, x + (width / 2), y + (height / 15))
            val regular : Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, height / 30))
            graphics.setFont(regular)
            GDSettingsDialog.center(graphics, this.subtitle, x + (width / 2), y + (height / 7))

            {
                var i : Int = 0
                while (i < this.cards.size()) {
                    val card : Card = this.cards.get(i)
                    val offset : Int = 2 + (4 * i)
                    val left : Int = x + this.bounds(offset)
                    val top : Int = y + this.bounds(offset + 1)
                    val w : Int = this.bounds(offset + 2)
                    val h : Int = this.bounds(offset + 3)
                    val center : Int = left + (w / 2)
                    GDSettingsDialog.box(graphics, left, top, w, h, (if (i == this.focused) 0xffffff else card.color()))
                    GDSettingsDialog.box(graphics, left + 4, top + 4, w - 8, h - 8, (if (i == this.focused) 0x394575 else 0x283253))
                    GDSettingsDialog.text(graphics, (String.valueOf((i + 1)) + "  ") + card.rarity, left + 14, top + (h / 10), card.color())
                    GDSettingsDialog.center(graphics, card.badge, center, top + (h / 4))
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(11, Math.min(w / 10, h / 13))))
                    GDSettingsDialog.center(graphics, card.title, center, top + ((h * 2) / 5))
                    graphics.setFont(regular)
                    GDUpgradePicker.description(graphics, card.description, center, top + ((h * 11) / 20), w - 26)
                    GDSettingsDialog.center(graphics, card.stat, center, top + ((h * 7) / 8))
                    i += 1
                }
            }
            val button : Int = this.bounds.length - 4
            GDSettingsDialog.box(graphics, x + this.bounds(button), y + this.bounds(button + 1), this.bounds(button + 2), this.bounds(button + 3), (if (this.rerolls > 0) 0x395d90 else 0x3e4353))
            GDSettingsDialog.center(graphics, ((this.rerollText + " (") + this.rerolls) + ")", x + (width / 2), (y + this.bounds(button + 1)) + (this.bounds(button + 3) / 2))
        } finally {
            graphics.setFont(font)
            graphics.setColor(color)
        }
    }

}

object GDUpgradePicker {
    val EMPTY : GDUpgradePicker = new GDUpgradePicker("", "", "", 0, 0, false, false, false)

    final class Card(param_id : String, param_title : String, param_description : String, param_icon : String, param_rarity : String, param_badge : String, param_stat : String) {

        var id : String = scala.compiletime.uninitialized

        var title : String = scala.compiletime.uninitialized

        var description : String = scala.compiletime.uninitialized

        var icon : String = scala.compiletime.uninitialized

        var rarity : String = scala.compiletime.uninitialized

        var badge : String = scala.compiletime.uninitialized

        var stat : String = scala.compiletime.uninitialized

        //Constructor
        {
            val id : String = param_id
            val title : String = param_title
            val description : String = param_description
            val icon : String = param_icon
            val rarity : String = param_rarity
            val badge : String = param_badge
            val stat : String = param_stat
            this.id = id
            this.title = title
            this.description = description
            this.icon = icon
            this.rarity = rarity
            this.badge = badge
            this.stat = stat
        }

        def color() : Int = {
            if ("Legendary".equalsIgnoreCase(this.rarity)) {
                return 0xffbd42
            }
            if ("Epic".equalsIgnoreCase(this.rarity)) {
                return 0xc48aff
            }
            if ("Rare".equalsIgnoreCase(this.rarity)) {
                return 0x61c9ff
            }
            return 0x7be3b2
        }

    }

    private def description(graphics : Graphics, text : String, center : Int, y : Int, width : Int) : Unit = {
        val font : Font = graphics.getFont()
        var start : Int = 0

        {
            var row : Int = 0
            while ((row < 3) && (start < text.length())) {
                var end : Int = text.length()

                {
                    while ((end > (start + 1)) && (font.stringWidth(text.substring(start, end)) > width)) {
                        end -= 1
                    }
                }
                if (end < text.length()) {
                    val space : Int = text.lastIndexOf(' ', end)
                    if (space > start) {
                        end = space
                    }
                }
                GDSettingsDialog.center(graphics, text.substring(start, end), center, y + (row * font.getHeight()))
                start = end

                {
                    while ((start < text.length()) && (text.charAt(start) == ' ')) {
                        start += 1
                    }
                }
                row += 1
            }
        }
    }

}


