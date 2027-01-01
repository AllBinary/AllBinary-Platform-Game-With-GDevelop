/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.javax.microedition.lcdui.Font
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDWorldImage

/** CharacterSelector carousel. The selected item is distinct from the currently focused card. */
final class GDCharacterSelector(param_labels : Array[String], param_bounds : Array[Int], param_animations : Array[Array[String]]) {
    import _root_.org.allbinary.game.canvas.GDCharacterSelector.{EMPTY as _, *}
    def EMPTY : GDCharacterSelector = _root_.org.allbinary.game.canvas.GDCharacterSelector.EMPTY

    private val cards : ArrayList[Card] = new ArrayList()

    private var labels : Array[String] = scala.compiletime.uninitialized

    private var bounds : Array[Int] = scala.compiletime.uninitialized

    private var animations : Array[Array[String]] = scala.compiletime.uninitialized

    private var focused_GDCharacterSelector : Int = scala.compiletime.uninitialized

    private var selected_GDCharacterSelector : String = ""

    private var lockedChoice_GDCharacterSelector : String = ""

    private var selectedFrame : Long = -1

    private var lockedFrame : Long = -1

    private var inputFrame : Long = -1

    //Constructor
    {
        val labels : Array[String] = param_labels
        val bounds : Array[Int] = param_bounds
        val animations : Array[Array[String]] = param_animations
        this.labels = labels
        this.bounds = bounds
        this.animations = animations
    }

    def reset() : Unit = {
        this.cards.clear()
        this.focused_GDCharacterSelector = 0
        this.selected_GDCharacterSelector = ""
        this.lockedChoice_GDCharacterSelector = ""
        this.selectedFrame = -1
        this.lockedFrame = -1
        this.inputFrame = -1
    }

    private def find(id : String) : Int = {

        {
            var index : Int = 0
            while (index < this.cards.size()) {
                if (id.equals(this.cards.get(index).id)) {
                    return index
                }
                index += 1
            }
        }
        return -1
    }

    private def add(state : GDInstructionState, card : Card) : Unit = {

        {
            val array_N91791 = this.animations
            var index_N91791 : Int = 0
            scala.util.boundary { (break_N91791 : scala.util.boundary.Label[Unit]) ?=>
                while (index_N91791 < array_N91791.length) {
                    val frames : Array[String] = array_N91791(index_N91791)
                    index_N91791 += 1
                    if ((frames.length > 1) && frames(0).equals(card.animation)) {
                        card.images = new Array[GDWorldImage](frames.length - 1)

                        {
                            var i : Int = 1
                            while (i < frames.length) {
                                card.images(i - 1) = state.worldImage(frames(i))(0)
                                i += 1
                            }
                        }
                        scala.util.boundary.break()(using break_N91791)
                    }
                }
            }
        }
        val index : Int = this.find(card.id)
        if (index < 0) {
            this.cards.add(card)
        } else {
            this.cards.set(index, card)
        }
    }

    private def confirm(card : Card, frame : Long) : Unit = {
        if (card.locked) {
            this.lockedChoice_GDCharacterSelector = card.id
            this.lockedFrame = frame
        } else {
            this.selected_GDCharacterSelector = card.id
            this.selectedFrame = frame
        }
    }

    private def input(state : GDInstructionState, layer : GDGameLayer) : Unit = {
        val frame : Long = state.frameIndex()
        if (((this.inputFrame == frame) || this.cards.isEmpty()) || !layer.isVisible()) {
            return
        }
        this.inputFrame = frame
        val hit : Int = state.titleHit(layer, this.bounds)
        if (((hit == 0) || state.justPressed("Left")) || state.justPressed("a")) {
            this.focused_GDCharacterSelector = ((this.focused_GDCharacterSelector + this.cards.size()) - 1) % this.cards.size()
        } else if (((hit == 1) || state.justPressed("Right")) || state.justPressed("d")) {
            this.focused_GDCharacterSelector = (this.focused_GDCharacterSelector + 1) % this.cards.size()
        }
        if ((((hit == 2) || state.justPressed("Return")) || state.justPressed("Space")) || state.justPressed("NumpadReturn")) {
            this.confirm(this.cards.get(this.focused_GDCharacterSelector), frame)
        }
    }

    def process(data : GDInstruction, layer : GDGameLayer, operation : String) : Boolean = {
        val frame : Long = data.state.frameIndex()
        if ("WasItemSelected".equals(operation) || "WasLockedItemChosen".equals(operation)) {
            this.input(data.state, layer)
            return (if ("WasItemSelected".equals(operation)) this.selectedFrame == frame else this.lockedFrame == frame)
        }
        val id : String = data.text(data.p(1))
        if ("AddItem".equals(operation)) {
            this.add(data.state, new Card(id, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4))))
            return true
        }
        val index : Int = this.find(id)
        if (index < 0) {
            return false
        }
        val card : Card = this.cards.get(index)
        operation match {
            case "SetItemStats" => {

                {
                    var i : Int = 0
                    while (i < card.stats.length) {
                        card.stats(i) = Math.max(0, Math.min(100, Math.round(data.n(i + 2)).toInt))
                        i += 1
                    }
                }

            }
            case "LockItem" => {
                card.locked = "yes".equalsIgnoreCase(data.p(2)) || "true".equalsIgnoreCase(data.p(2))
                card.price = data.n(3).toInt

            }
            case "SelectItem" => {
                this.selected_GDCharacterSelector = id
                this.focused_GDCharacterSelector = index

            }
            case "FocusItem" => {
                this.focused_GDCharacterSelector = index

            }
            case "ChooseItem" => {
                this.confirm(card, frame)

            }
            case "IsItemLocked" => {
                return card.locked
            }
            case _ => {
                return false
            }
        }
        return true
    }

    def selected() : String = {
        return this.selected_GDCharacterSelector
    }

    def lockedChoice() : String = {
        return this.lockedChoice_GDCharacterSelector
    }

    def focused() : String = {
        return (if (this.cards.isEmpty()) "" else this.cards.get(this.focused_GDCharacterSelector).id)
    }

    def paint(g : Graphics, x : Int, y : Int) : Unit = {
        if (this.cards.isEmpty()) {
            return
        }
        val original : Font = g.getFont()
        val color : Int = g.getColor()
        try {
            val center : Int = x + (this.bounds(0) / 2)
            GDSettingsDialog.box(g, x, y, this.bounds(0), this.bounds(1), 0x14263e)
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32))
            GDSettingsDialog.center(g, this.labels(0), center, y + 66)

            {
                var delta : Int = -1
                while (delta <= 1) {
                    scala.util.boundary { (continue_N96288 : scala.util.boundary.Label[Unit]) ?=>
                        if (Math.abs(delta) >= this.cards.size()) {
                            scala.util.boundary.break()(using continue_N96288)
                        }
                        val card : Card = this.cards.get(Math.floorMod(this.focused_GDCharacterSelector + delta, this.cards.size()))
                        val mid : Int = center + (delta * 258)
                        val top : Int = (y + 128) + (28 * Math.abs(delta))
                        val width : Int = (if (delta == 0) 268 else 190)
                        val height : Int = (if (delta == 0) 362 else 304)
                        GDSettingsDialog.box(g, (mid - (width / 2)) - 3, top - 3, width + 6, height + 6, (if (delta == 0) 0xe9c064 else 0x344869))
                        GDSettingsDialog.box(g, mid - (width / 2), top, width, height, 0x223957)
                        if (card.images.length > 0) {
                            val image : GDWorldImage = card.images(((System.currentTimeMillis() / 120) % card.images.length).toInt)
                            val size : Int = (if (delta == 0) 128 else 92)
                            val imageWidth : Int = image.getSource().getWidth()
                            val imageHeight : Int = image.getSource().getHeight()
                            val largest : Int = Math.max(1, Math.max(imageWidth, imageHeight))
                            val w : Int = (imageWidth * size) / largest
                            val h : Int = (imageHeight * size) / largest
                            image.draw(g, mid - (w / 2), (top + 20) + ((size - h) / 2), 0, w, h)
                        }
                        g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21))
                        GDSettingsDialog.center(g, card.name, mid, (top + height) - 176)
                        g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15))
                        GDSettingsDialog.center(g, card.description, mid, (top + height) - 148)

                        {
                            var i : Int = 0
                            while (i < card.stats.length) {
                                val row : Int = ((top + height) - 112) + (27 * i)
                                val start : Int = (mid - (width / 2)) + 82
                                GDSettingsDialog.center(g, this.labels(i + 1), (mid - (width / 2)) + 44, row)
                                GDSettingsDialog.box(g, start, row - 5, width - 100, 10, 0x14263e)
                                GDSettingsDialog.box(g, start, row - 5, ((width - 100) * card.stats(i)) / 100, 10, 0x50d6bc)
                                i += 1
                            }
                        }
                        if (card.locked || this.selected_GDCharacterSelector.equals(card.id)) {
                            GDSettingsDialog.center(g, (if (card.locked) (this.labels(6) + " ") + card.price else this.labels(5)), mid, (top + height) - 24)
                        }
                    }
                    delta += 1
                }
            }
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23))
            GDCharacterSelector.button(g, this.bounds, 0, x, y, "<")
            GDCharacterSelector.button(g, this.bounds, 1, x, y, ">")
            GDCharacterSelector.button(g, this.bounds, 2, x, y, (if (this.cards.get(this.focused_GDCharacterSelector).locked) this.labels(6) else this.labels(4)))
        } finally {
            g.setFont(original)
            g.setColor(color)
        }
    }

}

object GDCharacterSelector {
    val EMPTY : GDCharacterSelector = new GDCharacterSelector(new Array[String](0), new Array[Int](0), new Array[Array[String]](0))

    final class Card(param_id : String, param_name : String, param_description : String, param_animation : String) {

        var id : String = scala.compiletime.uninitialized

        var name : String = scala.compiletime.uninitialized

        var description : String = scala.compiletime.uninitialized

        var animation : String = scala.compiletime.uninitialized

        val stats : Array[Int] = new Array[Int](3)

        var images : Array[GDWorldImage] = new Array[GDWorldImage](0)

        var locked : Boolean = scala.compiletime.uninitialized

        var price : Int = scala.compiletime.uninitialized

        //Constructor
        {
            val id : String = param_id
            val name : String = param_name
            val description : String = param_description
            val animation : String = param_animation
            this.id = id
            this.name = name
            this.description = description
            this.animation = animation
        }

    }

    private def button(g : Graphics, bounds : Array[Int], index : Int, x : Int, y : Int, label : String) : Unit = {
        val start : Int = 2 + (index * 4)
        val left : Int = x + bounds(start)
        val top : Int = y + bounds(start + 1)
        val width : Int = bounds(start + 2)
        val height : Int = bounds(start + 3)
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0)
        GDSettingsDialog.center(g, label, left + (width / 2), top + (height / 2))
    }

}


