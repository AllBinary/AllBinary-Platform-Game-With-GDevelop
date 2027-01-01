/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.graphics.GPoint

/** Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. */
final class GDRelativePointer {
    import _root_.org.allbinary.game.canvas.GDRelativePointer.{*}

    private var active_GDRelativePointer : Boolean = scala.compiletime.uninitialized

    private var contact : Boolean = scala.compiletime.uninitialized

    private var releaseWithContact : Boolean = scala.compiletime.uninitialized

    private var contactId : Int = scala.compiletime.uninitialized

    private var x : Int = scala.compiletime.uninitialized

    private var y : Int = scala.compiletime.uninitialized

    private var sampled : Boolean = scala.compiletime.uninitialized

    var dx : Double = scala.compiletime.uninitialized

    var dy : Double = scala.compiletime.uninitialized

    var touchSpeed : Double = GDRelativePointer.DEFAULT_TOUCH_SPEED

    def active() : Boolean = {
        return this.active_GDRelativePointer
    }

    def request(mouseX : Int, mouseY : Int) : Unit = {
        if (this.active_GDRelativePointer) {
            return
        }
        this.active_GDRelativePointer = true
        this.releaseWithContact = this.contact
        if (!this.contact) {
            this.x = mouseX
            this.y = mouseY
        }
        this.sampled = true
        this.dx = 0
        this.dy = 0
    }

    def exit() : Unit = {
        this.active_GDRelativePointer = false
        this.releaseWithContact = false
        this.dx = 0
        this.dy = 0
    }

    def reset() : Unit = {
        this.exit()
        this.contact = false
        this.sampled = false
        this.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED
    }

    def pressed(id : Int, point : GPoint) : Unit = {
        if (this.contact && (this.contactId != id)) {
            return
        }
        this.contact = true
        this.contactId = id
        this.x = point.getX()
        this.y = point.getY()
        this.sampled = true
    }

    def moved(id : Int, point : GPoint, ended : Boolean) : Unit = {
        if (!this.contact || (id != this.contactId)) {
            return
        }
        if (this.active_GDRelativePointer) {
            this.dx += (point.getX() - this.x) * this.touchSpeed
            this.dy += (point.getY() - this.y) * this.touchSpeed
        }
        this.x = point.getX()
        this.y = point.getY()
        this.sampled = true
        if (ended) {
            this.contact = false
            if (this.releaseWithContact) {
                this.exit()
            }
        }
    }

    // Some desktop inputs only update the last pointer position when no button is held.
    def hover(mouseX : Int, mouseY : Int) : Unit = {
        if ((!this.active_GDRelativePointer || this.contact) || this.sampled) {
            return
        }
        this.dx += mouseX - this.x
        this.dy += mouseY - this.y
        this.x = mouseX
        this.y = mouseY
        this.sampled = true
    }

    def finishFrame() : Unit = {
        this.sampled = false
        this.dx = 0
        this.dy = 0
    }

}

object GDRelativePointer {
    private val DEFAULT_TOUCH_SPEED : Double = 2

}


