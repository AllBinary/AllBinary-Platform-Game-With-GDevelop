
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.jbox2d.dynamics.Body
import org.jbox2d.dynamics.contacts.ContactEdge
import java.util.IdentityHashMap

open class GDPhysicsContacts : java.lang.Object {
    constructor() : super()

    private val previous: IdentityHashMap<Body?, Boolean?> = IdentityHashMap<Body?, Boolean?>()

    private val current: IdentityHashMap<Body?, Boolean?> = IdentityHashMap<Body?, Boolean?>()

    open fun begin(body: Body?) {
        this.previous.clear()
        var edge: ContactEdge? = body!!.getContactList()
        while (edge != null) {
            if (edge!!.contact!!.isTouching()) {
                this.previous.put(edge!!.other, java.lang.Boolean.TRUE)
            }
            edge = edge!!.next
        }
        this.current.clear()
    }

    open fun sample(body: Body?) {
        var edge: ContactEdge? = body!!.getContactList()
        while (edge != null) {
            if (edge!!.contact!!.isTouching()) {
                this.current.put(edge!!.other, java.lang.Boolean.TRUE)
            }
            edge = edge!!.next
        }
    }

    open fun touching(other: Body?, started: Boolean): Boolean {
        return this.current.containsKey(other) && (!started || !this.previous.containsKey(other))
    }

}


