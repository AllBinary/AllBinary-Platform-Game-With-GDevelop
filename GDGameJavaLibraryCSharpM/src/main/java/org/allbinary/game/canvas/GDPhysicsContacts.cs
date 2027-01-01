// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Body = org.jbox2d.dynamics.Body;
using ContactEdge = org.jbox2d.dynamics.contacts.ContactEdge;

namespace org.allbinary.game.canvas;

// Preserve contacts that begin and end between two GDevelop event passes. 
public class GDPhysicsContacts
{
    private readonly IdentityHashMap<Body, bool?> previous = new IdentityHashMap<Body, bool?>();
    private readonly IdentityHashMap<Body, bool?> current = new IdentityHashMap<Body, bool?>();
    public virtual void begin(Body body)
    {
        this.previous.clear();
        for (ContactEdge edge = body.getContactList(); edge != null; edge = edge.next) {
            if (edge.contact.isTouching()) {
                this.previous.put(edge.other, true);
            }
        }
        this.current.clear();
    }

    public virtual void sample(Body body)
    {
        for (ContactEdge edge = body.getContactList(); edge != null; edge = edge.next) {
            if (edge.contact.isTouching()) {
                this.current.put(edge.other, true);
            }
        }
    }

    public virtual bool touching(Body other, bool started)
    {
        return this.current.containsKey(other) && (!started || !this.previous.containsKey(other));
    }

}

