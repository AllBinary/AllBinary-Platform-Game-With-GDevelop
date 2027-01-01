/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.IdentityHashMap
import _root_.org.jbox2d.dynamics.Body
import _root_.org.jbox2d.dynamics.contacts.ContactEdge

/** Preserve contacts that begin and end between two GDevelop event passes. */
final class GDPhysicsContacts {

    private val previous : IdentityHashMap[Body, _root_.java.lang.Boolean] = new IdentityHashMap[Body, _root_.java.lang.Boolean]()

    private val current : IdentityHashMap[Body, _root_.java.lang.Boolean] = new IdentityHashMap[Body, _root_.java.lang.Boolean]()

    def begin(body : Body) : Unit = {
        this.previous.clear()

        {
            var edge : ContactEdge = body.getContactList()
            while (edge != null) {
                if (edge.contact.isTouching()) {
                    this.previous.put(edge.other, _root_.java.lang.Boolean.TRUE)
                }
                edge = edge.next
            }
        }
        this.current.clear()
    }

    def sample(body : Body) : Unit = {

        {
            var edge : ContactEdge = body.getContactList()
            while (edge != null) {
                if (edge.contact.isTouching()) {
                    this.current.put(edge.other, _root_.java.lang.Boolean.TRUE)
                }
                edge = edge.next
            }
        }
    }

    def touching(other : Body, started : Boolean) : Boolean = {
        return this.current.containsKey(other) && (!started || !this.previous.containsKey(other))
    }

}

object GDPhysicsContacts {
}


