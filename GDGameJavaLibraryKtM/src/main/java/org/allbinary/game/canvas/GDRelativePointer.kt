
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.graphics.GPoint

open class GDRelativePointer : java.lang.Object {
    companion object {
        private val DEFAULT_TOUCH_SPEED: Double = 2.0

    }

    constructor() : super()

    private var active: Boolean = false

    private var contact: Boolean = false

    private var releaseWithContact: Boolean = false

    private var contactId: Int = 0

    private var x: Int = 0

    private var y: Int = 0

    private var sampled: Boolean = false

    @JvmField var dx: Double = 0.0

    @JvmField var dy: Double = 0.0

    @JvmField var touchSpeed: Double = GDRelativePointer.DEFAULT_TOUCH_SPEED

    open fun active(): Boolean {
        return this.active
    }

    open fun request(mouseX: Int, mouseY: Int) {
        if (this.active) {
            return
        }
        this.active = true
        this.releaseWithContact = this.contact
        if (!this.contact) {
            this.x = mouseX
            this.y = mouseY
        }
        this.sampled = true
        this.dx = 0.0
        this.dy = 0.0
    }

    open fun exit() {
        this.active = false
        this.releaseWithContact = false
        this.dx = 0.0
        this.dy = 0.0
    }

    open fun reset() {
        this.exit()
        this.contact = false
        this.sampled = false
        this.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED
    }

    open fun pressed(id: Int, point: GPoint?) {
        if (this.contact && this.contactId != id) {
            return
        }
        this.contact = true
        this.contactId = id
        this.x = point!!.getX()
        this.y = point!!.getY()
        this.sampled = true
    }

    open fun moved(id: Int, point: GPoint?, ended: Boolean) {
        if (!this.contact || id != this.contactId) {
            return
        }
        if (this.active) {
            this.dx += (point!!.getX() - this.x).toDouble() * this.touchSpeed
            this.dy += (point!!.getY() - this.y).toDouble() * this.touchSpeed
        }
        this.x = point!!.getX()
        this.y = point!!.getY()
        this.sampled = true
        if (ended) {
            this.contact = false
            if (this.releaseWithContact) {
                this.exit()
            }
        }
    }

    open fun hover(mouseX: Int, mouseY: Int) {
        if (!this.active || this.contact || this.sampled) {
            return
        }
        this.dx += (mouseX - this.x).toDouble()
        this.dy += (mouseY - this.y).toDouble()
        this.x = mouseX
        this.y = mouseY
        this.sampled = true
    }

    open fun finishFrame() {
        this.sampled = false
        this.dx = 0.0
        this.dy = 0.0
    }

}


