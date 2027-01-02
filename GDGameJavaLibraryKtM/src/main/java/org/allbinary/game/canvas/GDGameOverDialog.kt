
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import javax.microedition.lcdui.Font
import org.allbinary.game.layer.GDGameLayer
import javax.microedition.lcdui.Graphics

open class GDGameOverDialog : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDGameOverDialog = GDGameOverDialog("", "", "", 0, IntArray(0))

    }

    private var header: String? = null

    private var highScore: String? = null

    private var retry: String? = null

    private var maximum: Int = 0

    private var bounds: IntArray? = null

    private var ready: Boolean = false

    private var scoreLabel: String? = ""

    private var challenge: String? = ""

    constructor(header: String?, highScore: String?, retry: String?, maximum: Int, bounds: IntArray?) : super() {
        this.header = header
        this.highScore = highScore
        this.retry = retry
        this.maximum = maximum
        this.bounds = bounds
    }

    open fun reset() {
        this.ready = false
    }

    open fun setScore(score: Int) {
        this.scoreLabel = "You got " + score + " points!"
        this.challenge = if (score < this.maximum) "Can you get " + this.maximum + " points?" else this.highScore
        this.ready = true
    }

    open fun retryClicked(state: GDInstructionState?, layer: GDGameLayer?): Boolean {
        return this.ready && layer!!.isVisible() && state!!.titleHit(layer, this.bounds) == 0
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int, width: Int, height: Int) {
        if (!this.ready || width <= 0 || height <= 0 || this.bounds!![0] <= 0 || this.bounds!![1] <= 0) {
            return
        }
        val font: Font? = graphics!!.getFont()
        val color: Int = graphics!!.getColor()
        try {
            val center: Int = x + width / 2
            GDSettingsDialog.box(graphics, x, y, width, height, 2105659)
            graphics!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, height / 11))!!)
            GDSettingsDialog.center(graphics, this.header, center, y + height / 4)
            graphics!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, height / 16))!!)
            GDSettingsDialog.center(graphics, this.scoreLabel, center, y + height * 2 / 5)
            GDSettingsDialog.center(graphics, this.challenge, center, y + height * 3 / 5)
            val left: Int = x + this.bounds!![2] * width / this.bounds!![0]
            val top: Int = y + this.bounds!![3] * height / this.bounds!![1]
            val w: Int = this.bounds!![4] * width / this.bounds!![0]
            val h: Int = this.bounds!![5] * height / this.bounds!![1]
            GDSettingsDialog.box(graphics, left, top, w, h, 7879362)
            GDSettingsDialog.center(graphics, this.retry, left + w / 2, top + h / 2)
        } finally {
            graphics!!.setFont(font!!)
            graphics!!.setColor(color)
        }
    }

}


