/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.IdentityHashMap;
import org.jbox2d.dynamics.Body;
import org.jbox2d.dynamics.contacts.ContactEdge;

/** Preserve contacts that begin and end between two GDevelop event passes. */
@groovy.transform.CompileStatic
final class GDPhysicsContacts {
    private final IdentityHashMap<Body, Boolean> previous = new IdentityHashMap<Body, Boolean>();

    private final IdentityHashMap<Body, Boolean> current = new IdentityHashMap<Body, Boolean>();

    @groovy.transform.PackageScope void begin(final Body body) {
        this.previous.clear();
        for (ContactEdge edge = body.getContactList(); edge != null; edge = edge.@next) {
            if (edge.@contact.isTouching()) {
                this.previous.put(edge.@other, Boolean.TRUE);
            }
        }
        this.current.clear();
    }

    @groovy.transform.PackageScope void sample(final Body body) {
        for (ContactEdge edge = body.getContactList(); edge != null; edge = edge.@next) {
            if (edge.@contact.isTouching()) {
                this.current.put(edge.@other, Boolean.TRUE);
            }
        }
    }

    @groovy.transform.PackageScope boolean touching(final Body other, final boolean started) {
        return this.current.containsKey(other) && (!started || !this.previous.containsKey(other));
    }

}


