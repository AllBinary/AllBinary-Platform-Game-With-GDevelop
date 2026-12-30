// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.IdentityHashMap;
import org.jbox2d.dynamics.Body;
import org.jbox2d.dynamics.contacts.ContactEdge;

// Preserve contacts that begin and end between two GDevelop event passes. 
class GDPhysicsContacts {
    private final previous : IdentityHashMap<Body, Null<Bool>> = new IdentityHashMap<Body, Null<Bool>>();
    private final current : IdentityHashMap<Body, Null<Bool>> = new IdentityHashMap<Body, Null<Bool>>();
    public function begin(body : Body) : Void {
        this.previous.clear();
        {
            var edge : ContactEdge = body.getContactList();
            while (edge != null) {
            if (edge.contact.isTouching()) {
                this.previous.put(edge.other, true);
            }
                edge = edge.next;
            }
        }
        this.current.clear();
    }

    public function sample(body : Body) : Void {
        {
            var edge : ContactEdge = body.getContactList();
            while (edge != null) {
            if (edge.contact.isTouching()) {
                this.current.put(edge.other, true);
            }
                edge = edge.next;
            }
        }
    }

    public function touching(other : Body, started : Bool) : Bool {
        return this.current.containsKey(other) && (!started || !this.previous.containsKey(other));
    }

    public function new() {
    }
}

