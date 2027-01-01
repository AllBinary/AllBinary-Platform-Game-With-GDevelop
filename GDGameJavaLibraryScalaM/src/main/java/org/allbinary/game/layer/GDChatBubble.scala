/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.lcdui.Font
import _root_.javax.microedition.lcdui.Graphics

/** Screen-space speech bubble with a multiline label and optional name tag. */
final class GDChatBubble(param_background : String, param_tag : String) {
    import _root_.org.allbinary.game.layer.GDChatBubble.{NONE as _, *}
    def NONE : GDChatBubble = _root_.org.allbinary.game.layer.GDChatBubble.NONE

    private var background : Int = scala.compiletime.uninitialized

    private var tag : Int = scala.compiletime.uninitialized

    private var message : String = ""

    private var title : String = ""

    private var lines : Array[String] = new Array[String](0)

    private var x : Int = scala.compiletime.uninitialized

    private var y : Int = scala.compiletime.uninitialized

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private val style : GDRichText = new GDRichText()

    private val nameStyle : GDRichText = new GDRichText()

    private var nameLayers : Array[GDGameLayer] = new Array[GDGameLayer](0)

    private var pixels : Array[Int] = new Array[Int](0)

    private var heading : Array[Int] = new Array[Int](0)

    //Constructor
    {
        val background : String = param_background
        val tag : String = param_tag
        this.background = GDRichText.rgb(background)
        this.tag = (if (tag.isEmpty()) this.background else GDRichText.rgb(tag))
    }

    def update(x : Int, y : Int, message : String, title : String) : Unit = {
        this.x = x
        this.y = y
        this.title = title
        if (!this.message.equals(message)) {
            this.message = message
            this.lines = message.split("\n", -1)
        }
    }

    def nameLayer(layer : GDGameLayer) : Unit = {
        if ((this.nameLayers.length == 0) || (this.nameLayers(0) ne layer)) {
            this.nameLayers = Array[GDGameLayer](layer)
        }
    }

    def paint(graphics : Graphics, layer : GDGameLayer) : Unit = {
        this.style.size = (if (this.lines.length > 4) 16 else 20)
        this.style.color = 0
        val w : Int = Math.max(100, layer.gdObject.width + 48)
        val h : Int = Math.max(60, layer.gdObject.height + 36)
        val px : Int = this.x - 32
        val py : Int = (this.y - 24) - h
        if ((w != this.width) || (h != this.height)) {
            this.width = w
            this.height = h
            this.pixels = new Array[Int](w * (h + 24))

            {
                var row : Int = 0
                while (row < (h + 24)) {
                    val radius : Int = Math.max(0, 10 - Math.min(row, (h - 1) - row))
                    val inset : Int = (if (row < h) 10 - Math.sqrt(100 - (radius * radius)).toInt else 0)
                    val start : Int = (if (row < h) inset else 32)
                    val end : Int = (if (row < h) w - inset else ((32 + h) + 24) - row)

                    {
                        var col : Int = start
                        while (col < end) {
                            this.pixels((row * w) + col) = 0xff000000 | this.background
                            col += 1
                        }
                    }
                    row += 1
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, w, px, py, w, h + 24, true)
        if (!this.title.isEmpty()) {
            val labelWidth : Int = 15 + (this.title.length() * 10)
            if (this.heading.length != (labelWidth * 24)) {
                this.heading = new Array[Int](labelWidth * 24)

                {
                    var i : Int = 0
                    while (i < this.heading.length) {
                        this.heading(i) = 0xff000000 | this.tag
                        i += 1
                    }
                }
            }
            graphics.drawRGB(this.heading, 0, labelWidth, px - 3, py - 15, labelWidth, 24, true)
            if (this.nameLayers.length != 0) {
                this.nameStyle.size = 15
                this.nameStyle.color = 0xffffff
                this.nameStyle.paint(graphics, this.nameLayers(0), px + 4, py - 12)
            }
        }
        if (!this.style.paint(graphics, layer, px + 24, py + 18)) {
            this.fallback(graphics)
        }
    }

    private def fallback(graphics : Graphics) : Unit = {
        val font : Font = graphics.getFont()
        val row : Int = font.getHeight()
        var longest : Int = font.stringWidth(this.title)

        {
            val array_N82185 = this.lines
            var index_N82185 : Int = 0
            while (index_N82185 < array_N82185.length) {
                val line : String = array_N82185(index_N82185)
                index_N82185 += 1
                longest = Math.max(longest, font.stringWidth(line))
            }
        }
        val left : Int = this.x - 32
        val top : Int = (this.y - 24) - this.height
        val previous : Int = graphics.getColor()
        graphics.setColor(this.background)
        graphics.fillRoundRect(left, top, longest + 48, (row * this.lines.length) + 36, 20, 20)

        {
            var index : Int = 0
            while (index < 25) {
                graphics.drawLine(this.x, this.y - index, this.x + index, this.y - index)
                index += 1
            }
        }
        graphics.setColor(0)

        {
            var index : Int = 0
            while (index < this.lines.length) {
                graphics.drawString(this.lines(index), left + 24, (top + 18) + (index * row), Graphics.LEFT | Graphics.TOP)
                index += 1
            }
        }
        if (!this.title.isEmpty()) {
            graphics.setColor(this.tag)
            graphics.fillRoundRect(left - 3, top - (row / 2), font.stringWidth(this.title) + 16, row + 6, 10, 10)
            graphics.setColor(0xffffff)
            graphics.drawString(this.title, left + 4, (top - (row / 2)) + 3, Graphics.LEFT | Graphics.TOP)
        }
        graphics.setColor(previous)
    }

}

object GDChatBubble {
    val NONE : GDChatBubble = new GDChatBubble("255;255;255", "")

}


