/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.javax.microedition.lcdui.Font
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer

/** Local queued dialogue and choices. The event sheet owns the results of each choice. */
final class GDDialogueBox(param_speed : Double, param_openOnAdd : Boolean, param_anywhere : Boolean, param_pause : Boolean, param_escape : Boolean, param_portrait : Boolean, param_closeAtEnd : Boolean, param_controls : Boolean, param_widthMode : String, param_spacing : Int, param_style : Array[Int]) {
    import _root_.org.allbinary.game.canvas.GDDialogueBox.{EMPTY as _, *}
    def EMPTY : GDDialogueBox = _root_.org.allbinary.game.canvas.GDDialogueBox.EMPTY

    private val lines : ArrayList[Line] = new ArrayList()

    private val ids : ArrayList[String] = new ArrayList()

    private val labels : ArrayList[String] = new ArrayList()

    private val starts : ArrayList[Integer] = new ArrayList()

    private val ends : ArrayList[Integer] = new ArrayList()

    private var initialSpeed : Double = scala.compiletime.uninitialized

    private var openOnAdd : Boolean = scala.compiletime.uninitialized

    private var anywhere : Boolean = scala.compiletime.uninitialized

    private var initialPause : Boolean = scala.compiletime.uninitialized

    private var escape : Boolean = scala.compiletime.uninitialized

    private var initialPortrait : Boolean = scala.compiletime.uninitialized

    private var closeAtEnd : Boolean = scala.compiletime.uninitialized

    private var controls : Boolean = scala.compiletime.uninitialized

    private var widthMode : String = scala.compiletime.uninitialized

    private var spacing : Int = scala.compiletime.uninitialized

    private var style : Array[Int] = scala.compiletime.uninitialized

    private var bounds : Array[Int] = new Array[Int](0)

    private var current : Int = scala.compiletime.uninitialized

    private var focused : Int = scala.compiletime.uninitialized

    private var speed : Double = scala.compiletime.uninitialized

    private var revealed : Double = scala.compiletime.uninitialized

    private var priorScale : Double = 1

    private var open_GDDialogueBox : Boolean = scala.compiletime.uninitialized

    private var pause : Boolean = scala.compiletime.uninitialized

    private var portrait_GDDialogueBox : Boolean = scala.compiletime.uninitialized

    private var pendingClose : Boolean = scala.compiletime.uninitialized

    private var layoutDirty : Boolean = scala.compiletime.uninitialized

    private var picked_GDDialogueBox : String = ""

    private var inputFrame : Long = -1

    private var openedFrame : Long = -1

    private var pickedFrame : Long = -1

    private var advancedFrame : Long = -1

    private var typedFrame : Long = -1

    private var finishedFrame : Long = -1

    //Constructor
    {
        val speed : Double = param_speed
        val openOnAdd : Boolean = param_openOnAdd
        val anywhere : Boolean = param_anywhere
        val pause : Boolean = param_pause
        val escape : Boolean = param_escape
        val portrait : Boolean = param_portrait
        val closeAtEnd : Boolean = param_closeAtEnd
        val controls : Boolean = param_controls
        val widthMode : String = param_widthMode
        val spacing : Int = param_spacing
        val style : Array[Int] = param_style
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

    def reset() : Unit = {
        this.clear()
        this.open_GDDialogueBox = false
        this.pause = this.initialPause
        this.portrait_GDDialogueBox = this.initialPortrait
        this.speed = this.initialSpeed
        this.inputFrame = -1
        this.openedFrame = -1
        this.pickedFrame = -1
        this.finishedFrame = -1
        this.advancedFrame = -1
        this.typedFrame = -1
        this.picked_GDDialogueBox = ""
    }

    def clear() : Unit = {
        this.lines.clear()
        this.ids.clear()
        this.labels.clear()
        this.current = 0
        this.focused = 0
        this.revealed = 0
        this.layoutDirty = true
        this.bounds = new Array[Int](0)
    }

    def setPause(state : GDInstructionState, pause : Boolean) : Unit = {
        if (this.open_GDDialogueBox && (this.pause != pause)) {
            if (pause) {
                this.priorScale = state.timeScale
                state.timeScale = 0
            } else {
                state.timeScale = this.priorScale
            }
        }
        this.pause = pause
    }

    def setPortrait(portrait : Boolean) : Unit = {
        this.portrait_GDDialogueBox = portrait
        this.layoutDirty = true
    }

    def setSpeed(speed : Double) : Unit = {
        this.speed = speed
        if (speed <= 0) {
            this.skip()
        }
    }

    def open(state : GDInstructionState) : Unit = {
        if (!this.open_GDDialogueBox && this.pause) {
            this.priorScale = state.timeScale
            state.timeScale = 0
        }
        this.open_GDDialogueBox = true
        this.openedFrame = state.frameIndex()
        this.inputFrame = this.openedFrame
        this.pendingClose = false
        this.current = 0
        this.loadLine()
    }

    def close(state : GDInstructionState) : Unit = {
        if (this.open_GDDialogueBox && this.pause) {
            state.timeScale = this.priorScale
        }
        this.open_GDDialogueBox = false
        this.pendingClose = false
    }

    def addLine(state : GDInstructionState, speaker : String, body : String, portrait : String, replace : Boolean) : Unit = {
        if (replace) {
            this.clear()
        }
        this.lines.add(new Line(speaker, body, portrait))
        this.pendingClose = false
        if (!this.open_GDDialogueBox && (this.openOnAdd || replace)) {
            this.open(state)
        } else if (this.lines.size() == 1) {
            this.loadLine()
        }
    }

    def addChoice(id : String, label : String) : Unit = {
        this.ids.add(id)
        this.labels.add(label)
        this.layoutDirty = true
    }

    private def loadLine() : Unit = {
        this.focused = 0
        this.revealed = 0
        this.layoutDirty = true
        if (this.speed <= 0) {
            this.skip()
        }
    }

    def skip() : Unit = {
        if (this.current < this.lines.size()) {
            this.revealed = this.lines.get(this.current).body.length()
        }
    }

    def typing() : Boolean = {
        return (this.open_GDDialogueBox && (this.current < this.lines.size())) && (this.revealed < this.lines.get(this.current).body.length())
    }

    def waiting() : Boolean = {
        return ((this.open_GDDialogueBox && !this.typing()) && ((this.current + 1) == this.lines.size())) && !this.ids.isEmpty()
    }

    def isOpen() : Boolean = {
        return this.open_GDDialogueBox
    }

    def finished(frame : Long) : Boolean = {
        return this.finishedFrame == frame
    }

    def advanced(frame : Long) : Boolean = {
        return this.advancedFrame == frame
    }

    def typed(frame : Long) : Boolean = {
        return this.typedFrame == frame
    }

    def chose(frame : Long) : Boolean = {
        return this.pickedFrame == frame
    }

    def picked(frame : Long) : String = {
        return (if (this.chose(frame)) this.picked_GDDialogueBox else "")
    }

    def focusedChoice() : String = {
        return (if (this.waiting()) this.ids.get(this.focused) else "")
    }

    def speaker() : String = {
        return (if (this.lines.isEmpty()) "" else this.lines.get(this.current).speaker)
    }

    def portrait() : String = {
        return (if (this.lines.isEmpty()) "" else this.lines.get(this.current).portrait)
    }

    def lineIndex() : Int = {
        return this.current
    }

    def lineCount() : Int = {
        return this.lines.size()
    }

    def advance(state : GDInstructionState) : Unit = {
        if (!this.open_GDDialogueBox || this.lines.isEmpty()) {
            return
        }
        if (this.typing()) {
            this.skip()
        } else if (this.waiting()) {
            this.picked_GDDialogueBox = this.ids.get(this.focused)
            this.pickedFrame = state.frameIndex()
            this.clear()
            this.pendingClose = this.closeAtEnd
        } else if ((this.current + 1) < this.lines.size()) {
            this.current += 1
            this.advancedFrame = state.frameIndex()
            this.loadLine()
        } else {
            this.finishedFrame = state.frameIndex()
            this.clear()
            if (this.closeAtEnd) {
                this.close(state)
            }
        }
    }

    def input(state : GDInstructionState, layer : GDGameLayer) : Unit = {
        val frame : Long = state.frameIndex()
        if (!this.open_GDDialogueBox || (this.inputFrame == frame)) {
            return
        }
        this.inputFrame = frame
        if (this.pendingClose) {
            this.close(state)
            return
        }
        if (this.typing()) {
            val before : Int = this.revealed.toInt
            this.revealed = Math.min(this.lines.get(this.current).body.length(), this.revealed + (this.speed * state.dialogueDelta))
            if (this.revealed.toInt > before) {
                this.typedFrame = frame
            }
        }
        if (((!this.controls || !layer.isVisible()) || !state.layerVisible(layer.gdObject.gdLayerName)) || ((frame - this.openedFrame) < 2)) {
            return
        }
        if (this.escape && state.justPressed("Escape")) {
            this.close(state)
            return
        }
        if (this.waiting()) {
            if (this.bounds.length != (2 + (4 * this.ids.size()))) {
                this.choiceBounds(layer.getYP(), new Array[Int](0))
            }
            val hit : Int = state.titleHit(layer, this.bounds)
            if (hit >= 0) {
                this.focused = hit
                this.advance(state)
                return
            }
            if (state.justPressed("Up") || state.justPressed("w")) {
                this.focused = ((this.focused + this.ids.size()) - 1) % this.ids.size()
            } else if (state.justPressed("Down") || state.justPressed("s")) {
                this.focused = (this.focused + 1) % this.ids.size()
            }
        } else if ((if (this.anywhere) state.hasDialogueClick() else state.clicked(layer))) {
            this.advance(state)
            return
        }
        if (state.justPressed("Space") || state.justPressed("Return")) {
            this.advance(state)
        }
    }

    private def choiceBounds(originY : Int, measured : Array[Int]) : Unit = {
        val width : Int = this.style(GDDialogueBox.WIDTH)
        val height : Int = this.style(GDDialogueBox.HEIGHT)
        val margin : Int = this.style(GDDialogueBox.SIDE_MARGIN)
        val h : Int = this.style(GDDialogueBox.BUTTON_HEIGHT)
        val stack : Int = (this.ids.size() * (h + this.spacing)) - this.spacing
        val gap : Int = this.style(GDDialogueBox.GAP)
        val top : Int = (if (originY >= ((stack + gap) + 8)) -stack - gap else height + gap)
        val shape : Array[Int] = new Array[Int](2 + (4 * this.ids.size()))
        shape(0) = width
        shape(1) = height
        var widest : Int = 0

        {
            val array_N95194 = measured
            var index_N95194 : Int = 0
            while (index_N95194 < array_N95194.length) {
                val label : Int = array_N95194(index_N95194)
                index_N95194 += 1
                widest = Math.max(widest, label)
            }
        }

        {
            var i : Int = 0
            while (i < this.ids.size()) {
                var w : Int = this.style(GDDialogueBox.BUTTON_WIDTH)
                if ((i < measured.length) && this.widthMode.startsWith("Fit to")) {
                    val text : Int = (if (this.widthMode.equals("Fit to each label")) measured(i) else widest)
                    w = Math.min(width - (2 * margin), Math.max(this.style(GDDialogueBox.MINIMUM_WIDTH), text + h))
                }
                val start : Int = 2 + (i * 4)
                shape(start) = (width - margin) - w
                shape(start + 1) = top + (i * (h + this.spacing))
                shape(start + 2) = w
                shape(start + 3) = h
                i += 1
            }
        }
        this.bounds = shape
    }

    // Keep source offsets so that revealing a word never causes preceding lines to reflow.
    private def layoutBodyText(text : String, font : Font, width : Int) : Unit = {
        this.starts.clear()
        this.ends.clear()
        var first : Int = 0

        {
            while (first < text.length()) {
                var end : Int = first
                var space : Int = -1

                {
                    scala.util.boundary { (break_N96274 : scala.util.boundary.Label[Unit]) ?=>
                        while ((end < text.length()) && (text.charAt(end) != '\n')) {
                            if ((end > first) && (font.stringWidth(text.substring(first, end + 1)) > width)) {
                                scala.util.boundary.break()(using break_N96274)
                            }
                            if (text.charAt(end) == ' ') {
                                space = end
                            }
                            end += 1
                        }
                    }
                }
                if (((end < text.length()) && (text.charAt(end) != '\n')) && (space > first)) {
                    end = space
                }
                this.starts.add(Integer.valueOf(first))
                this.ends.add(Integer.valueOf(end))
                first = end

                {
                    while ((first < text.length()) && (text.charAt(first) == ' ')) {
                        first += 1
                    }
                }
                if ((first < text.length()) && (text.charAt(first) == '\n')) {
                    first += 1
                }
            }
        }
    }

    def paint(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Unit = {
        if (((!this.open_GDDialogueBox || this.lines.isEmpty()) || (width <= 0)) || (height <= 0)) {
            return
        }
        val line : Line = this.lines.get(this.current)
        val previous : Font = graphics.getFont()
        val color : Int = graphics.getColor()
        val sx : Double = width.toDouble / this.style(GDDialogueBox.WIDTH)
        val sy : Double = height.toDouble / this.style(GDDialogueBox.HEIGHT)
        val hasPortrait : Boolean = (this.portrait_GDDialogueBox && !line.portrait.isEmpty()) && (this.style(GDDialogueBox.FULL_LEFT) < this.style(GDDialogueBox.BODY_LEFT))
        val left : Int = (if (hasPortrait) this.style(GDDialogueBox.BODY_LEFT) else this.style(GDDialogueBox.FULL_LEFT))
        val textWidth : Int = Math.max(1, (((this.style(GDDialogueBox.BODY_WIDTH) + this.style(GDDialogueBox.BODY_LEFT)) - left) * sx).toInt)
        val top : Int = y + (this.style(GDDialogueBox.BODY_TOP) * sy).toInt
        val accent : Int = (if (this.style(GDDialogueBox.WIDTH) > 800) 0x296451 else 0x246181)
        try {
            val normal : Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, height / 11))
            val bold : Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(10, height / 11))
            if (this.layoutDirty) {
                this.layoutBodyText(line.body, normal, textWidth)
                val widths : Array[Int] = new Array[Int](this.labels.size())

                {
                    var i : Int = 0
                    while (i < widths.length) {
                        widths(i) = Math.ceil(bold.stringWidth(this.labels.get(i)) / sx).toInt
                        i += 1
                    }
                }
                this.choiceBounds((y / sy).toInt, widths)
                this.layoutDirty = false
            }
            GDSettingsDialog.box(graphics, x, y + (height / 8), width, (height * 7) / 8, accent)
            GDSettingsDialog.box(graphics, x + 4, (y + (height / 8)) + 4, width - 8, ((height * 7) / 8) - 8, 0x162338)
            graphics.setFont(bold)
            if (!line.speaker.isEmpty()) {
                val plate : Int = Math.min((width * 4) / 5, Math.max(width / 4, bold.stringWidth(line.speaker) + 40))
                GDSettingsDialog.box(graphics, x + (width / 16), y, plate, height / 4, accent)
                GDSettingsDialog.center(graphics, line.speaker, (x + (width / 16)) + (plate / 2), y + (height / 8))
            }
            if (hasPortrait) {
                val inset : Int = x + (this.style(GDDialogueBox.FULL_LEFT) * sx).toInt
                val size : Int = ((left - this.style(GDDialogueBox.FULL_LEFT)) * sx).toInt - 14
                GDSettingsDialog.box(graphics, inset, top, size, size, accent)
                GDSettingsDialog.center(graphics, line.portrait, inset + (size / 2), top + (size / 2))
            }
            graphics.setFont(normal)

            {
                var i : Int = 0
                while (i < this.starts.size()) {
                    scala.util.boundary { (continue_N100033 : scala.util.boundary.Label[Unit]) ?=>
                        val start : Int = this.starts.get(i)
                        val end : Int = Math.min(this.ends.get(i), this.revealed.toInt)
                        if (end <= start) {
                            scala.util.boundary.break()(using continue_N100033)
                        }
                        GDSettingsDialog.text(graphics, line.body.substring(start, end), x + (left * sx).toInt, (top + (i * normal.getHeight())) + (normal.getHeight() / 2), 0xffffff)
                    }
                    i += 1
                }
            }
            if (this.waiting()) {
                graphics.setFont(bold)

                {
                    var i : Int = 0
                    while (i < this.ids.size()) {
                        val start : Int = 2 + (4 * i)
                        val bx : Int = x + (this.bounds(start) * sx).toInt
                        val by : Int = y + (this.bounds(start + 1) * sy).toInt
                        val w : Int = (this.bounds(start + 2) * sx).toInt
                        val h : Int = (this.bounds(start + 3) * sy).toInt
                        GDSettingsDialog.box(graphics, bx, by, w, h, (if (i == this.focused) 0x8c5b26 else accent))
                        GDSettingsDialog.center(graphics, this.labels.get(i), bx + (w / 2), by + (h / 2))
                        i += 1
                    }
                }
            } else if (!this.typing()) {
                GDSettingsDialog.text(graphics, ">", (x + width) - 46, (y + height) - 34, 0xffdc84)
            }
        } finally {
            graphics.setFont(previous)
            graphics.setColor(color)
        }
    }

}

object GDDialogueBox {
    val EMPTY : GDDialogueBox = new GDDialogueBox(0, false, false, false, false, false, false, false, "", 0, new Array[Int](0))

    final class Line(param_speaker : String, param_body : String, param_portrait : String) {

        private[GDDialogueBox] var speaker : String = scala.compiletime.uninitialized

        private[GDDialogueBox] var body : String = scala.compiletime.uninitialized

        private[GDDialogueBox] var portrait : String = scala.compiletime.uninitialized

        //Constructor
        {
            val speaker : String = param_speaker
            val body : String = param_body
            val portrait : String = param_portrait
            this.speaker = speaker
            this.body = body
            this.portrait = portrait
        }

    }

    private val WIDTH : Int = 0

    private val HEIGHT : Int = 1

    private val BODY_LEFT : Int = 2

    private val BODY_TOP : Int = 3

    private val BODY_WIDTH : Int = 4

    private val FULL_LEFT : Int = 5

    private val BUTTON_WIDTH : Int = 6

    private val BUTTON_HEIGHT : Int = 7

    private val SIDE_MARGIN : Int = 8

    private val MINIMUM_WIDTH : Int = 9

    private val GAP : Int = 10

}


