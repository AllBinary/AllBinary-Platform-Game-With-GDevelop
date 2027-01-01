/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.HashSet
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject

/** Tracks the drag preview independently of the committed selection. */
final class GDRtsSelection {

    private val selected : HashSet[GDGameLayer] = new HashSet()

    private val preview : HashSet[GDGameLayer] = new HashSet()

    private var startX : Int = scala.compiletime.uninitialized

    private var startY : Int = scala.compiletime.uninitialized

    private var dragging : Boolean = scala.compiletime.uninitialized

    private var additive : Boolean = scala.compiletime.uninitialized

    private var subtractive : Boolean = scala.compiletime.uninitialized

    def reset() : Unit = {
        this.selected.clear()
        this.preview.clear()
        this.dragging = false
    }

    def contains(unit : GDGameLayer, pending : Boolean) : Boolean = {
        return ((if (pending) this.preview else this.selected)).contains(unit)
    }

    def update(state : GDInstructionState, units : ArrayList[GDGameLayer], painter : GDGameLayer, x : Int, y : Int, button : String, add : String, subtract : String, color : Int) : Unit = {
        painter.control().beginFrame()
        val pressed : Boolean = state.pointerDown(button)
        if (pressed && !this.dragging) {
            this.dragging = true
            this.startX = x
            this.startY = y
            this.additive = state.held(add)
            this.subtractive = state.held(subtract)
            if (!this.additive && !this.subtractive) {
                this.selected.clear()
            }
        }
        if (!this.dragging) {
            return
        }
        val left : Int = Math.min(this.startX, x)
        val right : Int = Math.max(this.startX, x)
        val top : Int = Math.min(this.startY, y)
        val bottom : Int = Math.max(this.startY, y)
        val box : Boolean = (left != right) && (top != bottom)
        if (pressed && box) {
            painter.control().rectangle(left, top, right, bottom, color)
        }
        this.preview.clear()

        {
            val iterator_N86850 = units.iterator()
            while (iterator_N86850.hasNext()) {
                val unit : GDGameLayer = iterator_N86850.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N86850 : scala.util.boundary.Label[Unit]) ?=>
                    if (unit.isDestroyed()) {
                        this.selected.remove(unit)
                        scala.util.boundary.break()(using continue_N86850)
                    }
                    val anyType : GDObject = unit.gdObject
                    val centerX : Int = anyType.CenterX() - unit.spriteOriginX()
                    val centerY : Int = anyType.CenterY() - unit.spriteOriginY()
                    val contains : Boolean = (if (box) (((centerX >= left) && (centerX <= right)) && (centerY >= top)) && (centerY <= bottom) else unit.pathContains(x, y))
                    if (contains) {
                        this.preview.add(unit)
                    }
                }
            }
        }
        if (!pressed) {
            if (this.subtractive) {
                this.selected.removeAll(this.preview)
            } else {
                this.selected.addAll(this.preview)
            }
            this.preview.clear()
            this.dragging = false
        }
    }

}

object GDRtsSelection {
}


